<#
.SYNOPSIS
  Finds appsettings.json and config.js files and replaces "devpcic" with "prodpcic".

.EXAMPLE
  # Preview only (nothing is changed)
  .\Replace-hostname.ps1 -Path "C:\inetpub\wwwroot"

.EXAMPLE
  # Actually make the changes (a .bak backup is created for each file)
  .\Replace-hostname.ps1 -Path "C:\inetpub\wwwroot" -Apply
#>
param(
    [Parameter(Mandatory)][string]$Path,
    [string]$Find    = 'devpcic',
    [string]$Replace = 'prodpcic',
    [string[]]$FileNames = @('appsettings.json', 'config.js'),
    [switch]$Apply
)

$pattern = [regex]::Escape($Find)
$stamp   = Get-Date -Format 'yyyyMMdd_HHmmss'

$files = Get-ChildItem -Path $Path -Recurse -File -Include $FileNames -ErrorAction SilentlyContinue

if (-not $files) {
    Write-Host "No matching files found under $Path" -ForegroundColor Yellow
    return
}

foreach ($file in $files) {
    $text  = [IO.File]::ReadAllText($file.FullName)
    $count = [regex]::Matches($text, $pattern, 'IgnoreCase').Count
    if ($count -eq 0) { continue }

    Write-Host "`n$($file.FullName)  ($count match(es))" -ForegroundColor Cyan
    Select-String -Path $file.FullName -Pattern $pattern | ForEach-Object {
        Write-Host ("  line {0}: {1}" -f $_.LineNumber, $_.Line.Trim())
    }

    if ($Apply) {
        # keep the original encoding (with or without BOM)
        $bytes  = [IO.File]::ReadAllBytes($file.FullName)
        $hasBom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF

        Copy-Item $file.FullName "$($file.FullName).bak_$stamp"
        $newText = [regex]::Replace($text, $pattern, $Replace, 'IgnoreCase')
        [IO.File]::WriteAllText($file.FullName, $newText, (New-Object Text.UTF8Encoding($hasBom)))
        Write-Host "  -> changed (backup: $($file.Name).bak_$stamp)" -ForegroundColor Green
    }
}

if (-not $Apply) {
    Write-Host "`nPreview only. Run again with -Apply to make the changes." -ForegroundColor Yellow
}