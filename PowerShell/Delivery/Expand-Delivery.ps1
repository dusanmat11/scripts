<#
.SYNOPSIS
    Unzips all archives inside an IPS delivery folder. Run it before Set-DeliveryConfig.ps1.

.DESCRIPTION
    Every .zip and .7z is unpacked next to the archive, into a folder with the archive's name:
    build.zip -> build\. Archives inside archives are unpacked too.

    An archive is skipped if its folder already exists and has files in it, so running the script
    again is safe and nothing is overwritten. The archives themselves are kept.

    .zip needs nothing extra. .7z uses 7-Zip if it is installed, otherwise the tar.exe of Windows,
    which can open .7z only on newer Windows versions.

.PARAMETER DeliveryPath
    Folder of the delivery.

.PARAMETER Preview
    Show what would be unzipped without doing it. Archives inside archives are not visible yet.

.EXAMPLE
    .\Expand-Delivery.ps1 -DeliveryPath C:\Temp\Delivery -Preview

.EXAMPLE
    .\Expand-Delivery.ps1 -DeliveryPath C:\Temp\Delivery
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$DeliveryPath,
    [switch]$Preview
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$DeliveryPath = (Resolve-Path -LiteralPath $DeliveryPath).ProviderPath.TrimEnd('\')
$sevenZip = @("$env:ProgramFiles\7-Zip\7z.exe", "${env:ProgramFiles(x86)}\7-Zip\7z.exe") |
    Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1

# Bar for the current archive. Drawn at most 5 times a second, because drawing it is slow.
$barTimer = [Diagnostics.Stopwatch]::StartNew()
function Show-FileProgress([int]$Number, [int]$Total) {
    if ($script:barTimer.ElapsedMilliseconds -lt 200 -or -not $Total) { return }
    $script:barTimer.Restart()
    $percent = [math]::Min(100, [int](100 * $Number / $Total))
    Write-Progress -Id 2 -ParentId 1 -Activity 'Current archive' -Status "File $Number of $Total ($percent%)" -PercentComplete $percent
}

function Expand-Zip([string]$Archive, [string]$Folder) {
    [void][IO.Directory]::CreateDirectory($Folder)
    $zip = [IO.Compression.ZipFile]::OpenRead($Archive)
    try {
        $number = 0
        foreach ($entry in $zip.Entries) {
            $path = [IO.Path]::GetFullPath((Join-Path $Folder $entry.FullName.Replace('/', '\')))
            if (-not "$path\".StartsWith("$Folder\", [StringComparison]::OrdinalIgnoreCase)) {
                throw "The archive tries to write outside its folder: $($entry.FullName)"
            }
            if ($entry.FullName -match '[\\/]$') { [void][IO.Directory]::CreateDirectory($path) }
            else {
                [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($path))
                [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $path)
            }
            $number++
            Show-FileProgress $number $zip.Entries.Count
        }
    } finally { $zip.Dispose() }
}

# Antivirus often still scans the new files, which blocks the rename for a moment: try for a minute
function Move-Folder([string]$From, [string]$To) {
    for ($try = 1; ; $try++) {
        try { [IO.Directory]::Move($From, $To); return }
        catch {
            if ($try -ge 60) { throw }
            Write-Progress -Id 2 -ParentId 1 -Activity 'Current archive' -Status 'Waiting until Windows releases the files...'
            Start-Sleep -Seconds 1
        }
    }
}

function Expand-One([string]$Archive, [string]$Target) {
    # Unpack under a temporary name first, so a failed archive never looks finished
    $temp = "$Target~"
    if (Test-Path -LiteralPath $temp) { throw "Leftover folder from an earlier run, please check and delete it: $temp" }
    try {
        if ([IO.Path]::GetExtension($Archive) -eq '.zip') {
            Expand-Zip $Archive $temp
        } else {
            [void][IO.Directory]::CreateDirectory($temp)
            if ($sevenZip) {
                $total = @(& $sevenZip l -ba $Archive).Count
                $number = 0
                # -bb1 prints one line "- name" per file
                & $sevenZip x $Archive "-o$temp" -y -bb1 | Where-Object { $_ -like '- *' } | ForEach-Object {
                    $number++
                    Show-FileProgress $number $total
                }
            }
            else { & "$env:SystemRoot\System32\tar.exe" -xf $Archive -C $temp }
            if ($LASTEXITCODE -ne 0) { throw "Could not open the .7z file (exit code $LASTEXITCODE). Installing 7-Zip may help." }
        }

        # An existing but empty folder is in the way of the rename
        if (Test-Path -LiteralPath $Target) { [IO.Directory]::Delete($Target) }

        # 8.44.52.zip that contains only a folder 8.44.52: do not create 8.44.52\8.44.52
        $items = @(Get-ChildItem -LiteralPath $temp -Force)
        if ($items.Count -eq 1 -and $items[0].PSIsContainer -and $items[0].Name -eq (Split-Path $Target -Leaf)) {
            Move-Folder $items[0].FullName $Target
            [IO.Directory]::Delete($temp)
        } else {
            Move-Folder $temp $Target
        }
    } catch {
        $message = $_.Exception.GetBaseException().Message.Trim()
        if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue }
        throw $message
    }
}

$done = @{}
$doneBytes = 0
$count = [ordered]@{ Unzipped = 0; Skipped = 0; Failed = 0 }

# Repeat until no new archives appear, to catch archives inside archives
do {
    $archives = @(Get-ChildItem -LiteralPath $DeliveryPath -Recurse -File |
        Where-Object { $_.Extension -in '.zip', '.7z', '.rar' -and -not $done[$_.FullName] })

    $totalBytes = [math]::Max(1, $doneBytes + ($archives | Measure-Object Length -Sum).Sum)
    $totalArchives = $done.Count + $archives.Count

    foreach ($a in $archives) {
        $done[$a.FullName] = $true
        $relative = $a.FullName.Substring($DeliveryPath.Length + 1)
        $target = Join-Path $a.DirectoryName $a.BaseName
        Write-Progress -Id 1 -Activity "Unzipping archive $($done.Count) of $totalArchives" -Status $relative -PercentComplete ([int](100 * $doneBytes / $totalBytes))
        $doneBytes += $a.Length

        if ((Test-Path -LiteralPath $target) -and (Get-ChildItem -LiteralPath $target -Force | Select-Object -First 1)) {
            Write-Host "Skipped   $relative (folder already there)" -ForegroundColor Gray
            $count.Skipped++
        }
        elseif ($a.Extension -eq '.rar') {
            Write-Host "Failed    $relative : .rar is not supported, please unpack it by hand" -ForegroundColor Red
            $count.Failed++
        }
        elseif ($Preview) {
            Write-Host "Would unzip $relative" -ForegroundColor Green
        }
        else {
            try {
                Expand-One $a.FullName $target
                Write-Progress -Id 2 -ParentId 1 -Activity 'Current archive' -Completed
                Write-Host "Unzipped  $relative" -ForegroundColor Green
                $count.Unzipped++
            } catch {
                Write-Host "Failed    $relative : $($_.Exception.Message)" -ForegroundColor Red
                $count.Failed++
            }
        }
    }
} while ($archives.Count -and -not $Preview)
Write-Progress -Id 2 -Activity 'Current archive' -Completed
Write-Progress -Id 1 -Activity 'Unzipping' -Completed

Write-Host ''
if ($Preview) { Write-Host 'Preview only: nothing was unzipped.' -ForegroundColor Yellow }
else {
    Write-Host "Unzipped $($count.Unzipped), skipped $($count.Skipped), failed $($count.Failed)"
    if ($count.Failed) { Write-Host 'If a path is too long, move the delivery to a short folder such as C:\Temp\D and run again.' -ForegroundColor Yellow }
}
