<#
.SYNOPSIS
  Create a client delivery: copy picked application builds from 'publish' (ipsshare)
  into a delivery folder in the client's container (ipscustomerdeliveries),
  with numbered folders (01., 02., ...) worked out automatically.

  Two ways to use it:

  1) PICKER (no CSV): pick client -> pick apps -> pick a build per app (last 10 shown)
       .\New-Delivery.ps1 -DryRun
       .\New-Delivery.ps1

  2) MANUAL CSV: Client, Application, Build (exact build folder name),
     optional DeliveryFolder column
       .\New-Delivery.ps1 -VersionsCsv .\delivery.csv -DryRun
       .\New-Delivery.ps1 -VersionsCsv .\delivery.csv

  Setup files (next to this script, save as CSV UTF-8 because of the ®):
    apps.csv     Application,SourcePath,Order,Group,Subfolder
                   Order     = position of the group (1 = database, done by hand)
                   Group     = top folder, e.g. IPS®WebApis
                   Subfolder = folder inside the group (empty = no subfolder)
                   Apps inside a group are numbered in the order they appear in apps.csv.
    clients.csv  Client,Container  -> one line per client; every client can get every app in apps.csv

  Result example:
    <container>/20261102_7th_Delivery/02. IPS®IAM/01. IPS®SecurityAdmin/<Build>/<files>
    <container>/20261102_7th_Delivery/03. IPS®Luna/<Build>/<files>

  Numbers only count what is in this delivery. Folder 01 (database) is added by hand,
  the script asks whether to start at 01 or 02.

  ACCESS: reading 'publish' and listing use your Azure login. The copy reads the source
          files with a read-only SAS token for 'publish' (container SAS, read), taken from
          the clipboard before copying. The token is only kept in memory, never saved.

  SAFETY: this script never deletes anything, never creates containers,
          never overwrites (files already in the client container are skipped).
#>
param(
    [string]$Client,                # optional, skips the client picker
    [string]$VersionsCsv,           # optional, use manual CSV instead of picker
    [string]$DeliveryFolder,        # optional, otherwise you are asked (with a suggestion)
    [ValidateRange(1, 2)] [int]$StartAt = 0,   # optional: 2 = database folder 01 added by hand, 1 = no database folder
    [string]$AppsCsv            = (Join-Path $PSScriptRoot 'apps.csv'),
    [string]$ClientsCsv         = (Join-Path $PSScriptRoot 'clients.csv'),
    [string]$StorageAccount     = 'ipsshare',
    [string]$SourceContainer    = 'publish',
    [string]$DestStorageAccount = 'ipscustomerdeliveries',
    [int]$BuildsToShow          = 10,
    [switch]$DryRun,                # only show what would be copied
    [securestring]$SourceSas        # optional: read SAS for 'publish' (sr=c, read). If not given, it is read from the clipboard.
)

$ErrorActionPreference = 'Stop'

# ---------- helpers ----------
function Read-CsvFile([string]$Path, [string[]]$Columns) {
    if (-not (Test-Path $Path)) { throw "File not found: $Path" }
    $rows = @(Import-Csv -Path $Path -Encoding UTF8)
    if (-not $rows) { throw "File is empty: $Path" }
    foreach ($c in $Columns) {
        if ($c -notin $rows[0].PSObject.Properties.Name) { throw "'$Path' is missing column '$c'." }
    }
    foreach ($r in $rows) { foreach ($p in $r.PSObject.Properties) { if ($p.Value -is [string]) { $p.Value = $p.Value.Trim() } } }
    $rows
}

function Get-SourceBlobs([string]$Prefix) {
    @(Get-AzStorageBlob -Container $SourceContainer -Prefix $Prefix -Context $srcCtx |
      Where-Object { -not $_.Name.EndsWith('/') })
}

function Invoke-ReleaseNotes([string]$RecordCsv) {
    $notes = Join-Path $PSScriptRoot 'New-DeliveryNotes.ps1'
    if (-not (Test-Path $notes)) { return }
    $mk = Read-Host "`nCreate the release notes document now? (y/n)"
    if ($mk -eq 'y') { & $notes -DeliveryCsv $RecordCsv }
}

function Get-Ordinal([int]$n) {
    if (($n % 100) -in 11..13) { return "${n}th" }
    switch ($n % 10) { 1 { "${n}st" } 2 { "${n}nd" } 3 { "${n}rd" } default { "${n}th" } }
}

# ---------- read setup files ----------
$apps    = @(Read-CsvFile $AppsCsv    @('Application', 'SourcePath', 'Order', 'Group', 'Subfolder'))
$clients = @(Read-CsvFile $ClientsCsv @('Client', 'Container'))

$appLookup = @{}
$row = 0
foreach ($a in $apps) {
    $row++
    $order = 0
    if (-not [int]::TryParse($a.Order, [ref]$order)) { throw "apps.csv: Order for '$($a.Application)' is not a number." }
    if (-not $a.Group) { throw "apps.csv: Group is empty for '$($a.Application)'." }
    $appLookup[$a.Application] = [pscustomobject]@{
        Application = $a.Application
        SourcePath  = $a.SourcePath.Trim('/')
        Order       = $order
        Group       = $a.Group.Trim('/')
        Subfolder   = $a.Subfolder.Trim('/')
        Row         = $row
    }
}

# ---------- manual CSV: read it first so we know the client ----------
$selection = @()
if ($VersionsCsv) {
    $rows = @(Read-CsvFile $VersionsCsv @('Client', 'Application', 'Build'))
    $csvClients = @($rows.Client | Sort-Object -Unique)
    if ($csvClients.Count -ne 1) { throw "'$VersionsCsv' must contain exactly one client (found: $($csvClients -join ', '))." }
    $Client    = $csvClients[0]
    $selection = @($rows | ForEach-Object { [pscustomobject]@{ Application = $_.Application; Build = $_.Build.Trim('/') } })

    if (-not $DeliveryFolder -and 'DeliveryFolder' -in $rows[0].PSObject.Properties.Name) {
        $folders = @($rows.DeliveryFolder | Where-Object { $_ } | Sort-Object -Unique)
        if ($folders.Count -gt 1) { throw "'$VersionsCsv' has more than one DeliveryFolder." }
        if ($folders) { $DeliveryFolder = $folders[0] }
    }
}

# ---------- login ----------
if (-not (Get-AzContext)) { Connect-AzAccount | Out-Null }
$srcCtx  = New-AzStorageContext -StorageAccountName $StorageAccount     -UseConnectedAccount
$destCtx = New-AzStorageContext -StorageAccountName $DestStorageAccount -UseConnectedAccount

# ---------- pick client ----------
if (-not $Client) {
    $clientList = $clients | Group-Object Client | ForEach-Object {
        [pscustomobject]@{ Client = $_.Name; Container = $_.Group[0].Container }
    }
    $picked = $clientList | Out-GridView -Title 'Pick the client, then OK' -OutputMode Single
    if (-not $picked) { Write-Host 'Nothing picked, stopping.'; return }
    $Client = $picked.Client
}

$clientRows = @($clients | Where-Object Client -eq $Client)
if (-not $clientRows) { throw "Client '$Client' is not in clients.csv." }

$containers = @($clientRows.Container | Sort-Object -Unique)
if ($containers.Count -ne 1) { throw "Client '$Client' has more than one container in clients.csv: $($containers -join ', ')" }
$DestContainer = $containers[0]


# ---------- destination container must already exist (NEVER created here) ----------
$destContainerObj = Get-AzStorageContainer -Name $DestContainer -Context $destCtx -ErrorAction SilentlyContinue
if (-not $destContainerObj) {
    throw "Container '$DestContainer' does not exist in '$DestStorageAccount'. Create it yourself first, then run again."
}

# ---------- picker: apps, then a build per app ----------
if (-not $VersionsCsv) {
    # Every client can get every app in apps.csv
    $appChoices = $appLookup.Values |
        Sort-Object Order, Row |
        Select-Object Application, Group, Subfolder, SourcePath

    $pickedApps = @($appChoices | Out-GridView -Title "$Client - pick applications (Ctrl+click for multiple), then OK" -PassThru)
    if (-not $pickedApps) { Write-Host 'No applications picked, stopping.'; return }

    foreach ($a in $pickedApps) {
        $src = $a.SourcePath
        Write-Host "Reading builds for $($a.Application) ..."
        $blobs = Get-SourceBlobs "$src/"

        # Folders directly under the app path, newest first (by newest file inside)
        $builds = @($blobs |
            Where-Object { $_.Name.Substring($src.Length + 1).Contains('/') } |
            Group-Object { $_.Name.Substring($src.Length + 1).Split('/')[0] } |
            ForEach-Object {
                $newest = ($_.Group | Sort-Object LastModified -Descending | Select-Object -First 1).LastModified
                [pscustomobject]@{
                    Build  = $_.Name
                    Date   = $newest.LocalDateTime
                    Files  = $_.Count
                    SizeMB = [math]::Round(($_.Group | Measure-Object -Property Length -Sum).Sum / 1MB, 1)
                }
            } |
            Sort-Object Date -Descending |
            Select-Object -First $BuildsToShow)

        if (-not $builds) { throw "No build folders found under '$src' for $($a.Application)." }

        $b = $builds | Out-GridView -Title "$($a.Application) - pick a build (newest first), then OK" -OutputMode Single
        if (-not $b) { Write-Host "No build picked for $($a.Application), cancelled. Nothing copied."; return }

        $selection += [pscustomobject]@{ Application = $a.Application; Build = $b.Build }
    }
}

# ---------- check the picks before asking anything else ----------
$problems = @()
$dupes = @($selection | Group-Object Application | Where-Object Count -gt 1)
foreach ($d in $dupes) { $problems += "'$($d.Name)' is listed more than once." }
foreach ($s in $selection) {
    if (-not $appLookup.ContainsKey($s.Application)) { $problems += "'$($s.Application)' is not in apps.csv." }
}
if ($problems) {
    Write-Host "`nStopped, nothing was copied. Fix these first:" -ForegroundColor Red
    $problems | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    return
}

# ---------- database folder 01 by hand? ----------
if (-not $StartAt) {
    $db = Read-Host "Will you add the database folder (01.) by hand? (y/n)"
    $StartAt = if ($db -eq 'y') { 2 } else { 1 }
}

# ---------- delivery folder name ----------
if (-not $DeliveryFolder) {
    # Suggest <yyyyMMdd>_<n>th_Delivery, counting the deliveries already in the container
    $next = 1
    try {
        $tops = @($destContainerObj.BlobContainerClient.GetBlobsByHierarchy(
                    [Azure.Storage.Blobs.Models.BlobTraits]::None,
                    [Azure.Storage.Blobs.Models.BlobStates]::None, '/', $null) |
                  Where-Object IsPrefix | ForEach-Object { $_.Prefix.TrimEnd('/') })
        $nums = @($tops | ForEach-Object { if ($_ -match '_(\d+)(st|nd|rd|th)_Delivery$') { [int]$Matches[1] } })
        if ($nums) { $next = ($nums | Measure-Object -Maximum).Maximum + 1 }
    } catch {
        Write-Host "(Couldn't count earlier deliveries, suggestion starts at 1st.)" -ForegroundColor Yellow
    }
    $suggest = "{0:yyyyMMdd}_{1}_Delivery" -f (Get-Date), (Get-Ordinal $next)
    $typed = Read-Host "Delivery folder name [$suggest]"
    $DeliveryFolder = if ($typed) { $typed } else { $suggest }
}
$DeliveryFolder = $DeliveryFolder.Trim().Trim('/')
if (-not $DeliveryFolder) { throw "Delivery folder name is empty." }

# Warn if that delivery folder is already there
$already = Get-AzStorageBlob -Container $DestContainer -Prefix "$DeliveryFolder/" -MaxCount 1 -Context $destCtx -ErrorAction SilentlyContinue
if ($already) {
    $go = Read-Host "Folder '$DeliveryFolder' already exists in '$DestContainer'. Files already there are skipped. Continue? (y/n)"
    if ($go -ne 'y') { Write-Host 'Cancelled.'; return }
}

# ---------- work out the numbered folders ----------
$pickedInfo = $selection | ForEach-Object {
    $info = $appLookup[$_.Application]
    [pscustomobject]@{
        Application = $info.Application
        Build       = $_.Build
        SourcePath  = $info.SourcePath
        Order       = $info.Order
        Group       = $info.Group
        Subfolder   = $info.Subfolder
        Row         = $info.Row
        DestFolder  = $null
    }
}

$groupNo = $StartAt
$pickedInfo | Group-Object Group |
    Sort-Object { $_.Group[0].Order }, { ($_.Group | Measure-Object -Property Row -Minimum).Minimum } |
    ForEach-Object {
        $groupName = "{0:D2}. {1}" -f $groupNo, $_.Name
        $groupNo++
        $subNo = 1
        foreach ($app in ($_.Group | Sort-Object Row)) {
            if ($app.Subfolder) {
                $app.DestFolder = "$DeliveryFolder/$groupName/" + ("{0:D2}. {1}" -f $subNo, $app.Subfolder)
                $subNo++
            } else {
                $app.DestFolder = "$DeliveryFolder/$groupName"
            }
        }
    }

# ---------- work out exactly what to copy ----------
$plan = @()
foreach ($app in $pickedInfo) {
    $buildPrefix = "$($app.SourcePath)/$($app.Build)/"
    $files       = Get-SourceBlobs $buildPrefix
    if (-not $files) { $problems += "Build '$($app.Build)' not found (or empty) for $($app.Application) in '$($app.SourcePath)'."; continue }

    $target = "$($app.DestFolder)/$($app.Build)"

    # What's already in the client container for this build
    $existing = @{}
    Get-AzStorageBlob -Container $DestContainer -Prefix "$target/" -Context $destCtx -ErrorAction SilentlyContinue |
        ForEach-Object { $existing[$_.Name] = $true }

    foreach ($f in $files) {
        $destName = "$target/" + $f.Name.Substring($buildPrefix.Length)
        $plan += [pscustomobject]@{
            Application = $app.Application
            Build       = $app.Build
            GoesTo      = $target
            Source      = $f.Name
            Destination = $destName
            Status      = if ($existing.ContainsKey($destName)) { 'skip (already there)' } else { 'copy' }
        }
    }
}

# ---------- any problem = stop, nothing is copied ----------
if ($problems) {
    Write-Host "`nStopped, nothing was copied. Fix these first:" -ForegroundColor Red
    $problems | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    return
}

# ---------- save the delivery record (rerun with -VersionsCsv, and used for the release notes) ----------
$stamp = Get-Date -Format 'yyyy-MM-dd_HHmm'
$picksFile = "Delivery_{0}_{1}.csv" -f $Client, $stamp
$pickedInfo | Sort-Object DestFolder | Select-Object `
    @{ n = 'Client';         e = { $Client } },
    @{ n = 'Container';      e = { $DestContainer } },
    Application, Build,
    @{ n = 'DeliveryFolder'; e = { $DeliveryFolder } },
    @{ n = 'Folder';         e = { $_.DestFolder.Substring($DeliveryFolder.Length + 1) } } |
    Export-Csv $picksFile -NoTypeInformation -Encoding UTF8
Write-Host "Delivery record saved in $picksFile (rerun with -VersionsCsv $picksFile)"

# ---------- show the plan ----------
Write-Host "`nDelivery for $Client -> '$DestStorageAccount/$DestContainer':"
$plan | Group-Object GoesTo | Sort-Object Name | ForEach-Object {
    $first = $_.Group[0]
    [pscustomobject]@{
        Application = $first.Application
        GoesTo      = $first.GoesTo
        Files       = $_.Count
        ToCopy      = @($_.Group | Where-Object Status -eq 'copy').Count
        Skipped     = @($_.Group | Where-Object Status -ne 'copy').Count
    }
} | Format-Table -AutoSize -Wrap

if ($DryRun) {
    Write-Host "Dry run only, nothing copied. Full file list:"
    $plan | Format-Table Destination, Status -AutoSize
    Invoke-ReleaseNotes $picksFile
    return
}

$toCopy = @($plan | Where-Object Status -eq 'copy')
if (-not $toCopy) { Write-Host "Nothing new to copy."; return }

# ---------- read SAS for 'publish' (only kept in memory, never saved) ----------
if ($SourceSas) {
    $sas = [System.Net.NetworkCredential]::new('', $SourceSas).Password
} else {
    # Read the token from the clipboard (pasting into a prompt can drop it when it has line breaks)
    [void](Read-Host "Copy the SAS token (or the full SAS URL) for '$StorageAccount/$SourceContainer' to the clipboard, then press Enter here")
    $sas = (Get-Clipboard) -join ''
}
$sas = $sas -replace '\s', ''                                            # remove line breaks and spaces from e-mails
if ($sas -match '\?') { $sas = $sas.Substring($sas.IndexOf('?') + 1) }   # full URL -> keep only the token
if (-not $sas) { Write-Host "No SAS token found on the clipboard, stopping. Nothing copied." -ForegroundColor Red; return }
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

# Builds the full link to a file in publish, with the SAS on the end
function Get-SourceUri([string]$BlobName) {
    $base = $srcCtx.BlobEndPoint.TrimEnd('/')
    $path = ($BlobName -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
    "$base/$SourceContainer/$path`?$sas"
}

# Test the token on the first file before copying anything (read-only check)
try {
    Invoke-WebRequest -Uri (Get-SourceUri $toCopy[0].Source) -Method Head -UseBasicParsing | Out-Null
} catch {
    Write-Host "The SAS token doesn't work for '$SourceContainer' (expired, wrong container or missing read). Nothing copied." -ForegroundColor Red
    return
}

$answer = Read-Host "Copy $($toCopy.Count) file(s)? (y/n)"
if ($answer -ne 'y') { Write-Host "Cancelled."; return }

# ---------- copy (server side between the two accounts, nothing goes through your PC) ----------
# Each file is written to the log right after it's done, so the log is there even if the run stops.
# The first failed copy stops the run: the rest is not copied.
$logFile = "CopyLog_{0}_{1}.csv" -f $Client, $stamp
$failed  = $null
$i = 0
foreach ($item in $toCopy) {
    $i++
    Write-Host "[$i/$($toCopy.Count)] $($item.Destination)"

    $result = 'Success'
    try {
        $state = Start-AzStorageBlobCopy -AbsoluteUri (Get-SourceUri $item.Source) `
                                         -DestContainer $DestContainer -DestBlob $item.Destination `
                                         -DestContext $destCtx |
                 Get-AzStorageBlobCopyState -WaitForComplete
        if ("$($state.Status)" -ne 'Success') {
            $result = "$($state.Status) $($state.StatusDescription)".Trim()
        }
    } catch {
        $result = "Error: $($_.Exception.Message)"
    }

    $item | Select-Object Application, Build, Source, Destination, @{ n = 'Result'; e = { $result } } |
        Export-Csv $logFile -NoTypeInformation -Encoding UTF8 -Append

    if ($result -ne 'Success') { $failed = $item; break }
}

if ($failed) {
    Write-Host "`nCopy FAILED for: $($failed.Destination)" -ForegroundColor Red
    Write-Host "Reason: $result" -ForegroundColor Red
    Write-Host "Stopped after $($i - 1) of $($toCopy.Count) file(s) copied. Log saved to $logFile" -ForegroundColor Red
    Write-Host "A broken file may now be in '$DestContainer' at that path. A rerun would skip it as 'already there'," -ForegroundColor Yellow
    Write-Host "so delete that one file by hand (Storage Explorer) before you run the delivery again." -ForegroundColor Yellow
    return
}

Write-Host "Done. All $($toCopy.Count) file(s) copied. Log saved to $logFile"

Invoke-ReleaseNotes $picksFile