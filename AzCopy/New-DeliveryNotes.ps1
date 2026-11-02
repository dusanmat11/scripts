<#
.SYNOPSIS
  Create the delivery release notes (.docx) from a delivery record CSV
  (the Delivery_<Client>_<date>.csv that New-Delivery.ps1 saves).

  Uses Word (must be installed). Works from a copy of ReleaseNotes-Template.docx,
  the template itself is never changed.

.EXAMPLE
  .\New-DeliveryNotes.ps1 -DeliveryCsv .\Delivery_TestClient_2026-11-02_1130.csv
  .\New-DeliveryNotes.ps1                       # picks the newest Delivery_*.csv in this folder

  Filled in automatically:
    client name, date, Document History row (with your initials), Azure Storage folder,
    number of subfolders, the delivered files list (folders + builds), PDF file name line.

  Still manual:
    Figure 1 screenshot, then save as PDF and upload it to the delivery folder.
#>
param(
    [string]$DeliveryCsv,
    [string]$Initials,
    [datetime]$Date        = (Get-Date),
    [string]$Template      = (Join-Path $PSScriptRoot 'ReleaseNotes-Template.docx'),
    [string]$OutputFolder  = (Get-Location).Path,
    [string]$DbFolderName  = '01. IPS®Systems Databases and Script'
)

$ErrorActionPreference = 'Stop'

# ---------- find the delivery record ----------
if (-not $DeliveryCsv) {
    $latest = Get-ChildItem -Path (Get-Location) -Filter 'Delivery_*.csv' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $latest) { throw "No Delivery_*.csv found here. Use -DeliveryCsv <file>." }
    $use = Read-Host "Use $($latest.Name)? (y/n)"
    if ($use -ne 'y') { Write-Host 'Cancelled.'; return }
    $DeliveryCsv = $latest.FullName
}
if (-not (Test-Path $DeliveryCsv)) { throw "File not found: $DeliveryCsv" }
if (-not (Test-Path $Template))    { throw "Template not found: $Template" }

$rows = @(Import-Csv -Path $DeliveryCsv -Encoding UTF8)
if (-not $rows) { throw "'$DeliveryCsv' is empty." }
foreach ($c in 'Client', 'Container', 'Application', 'Build', 'DeliveryFolder', 'Folder') {
    if ($c -notin $rows[0].PSObject.Properties.Name) {
        throw "'$DeliveryCsv' is missing column '$c'. Use a Delivery_*.csv saved by the latest New-Delivery.ps1."
    }
}

$Client         = $rows[0].Client.Trim()
$Container      = $rows[0].Container.Trim()
$DeliveryFolder = $rows[0].DeliveryFolder.Trim().Trim('/')

if (-not $Initials) {
    $typed = Read-Host "Your initials for Document History [DMA]"
    $Initials = if ($typed) { $typed.Trim() } else { 'DMA' }
}

# ---------- work out the list from the numbered folders ----------
$items = $rows | ForEach-Object {
    $parts = $_.Folder.Trim().Trim('/') -split '/', 2
    [pscustomobject]@{ Top = $parts[0]; Sub = if ($parts.Count -gt 1) { $parts[1] } else { '' }; Build = $_.Build.Trim() }
}
$groups = @($items | Group-Object Top | Sort-Object Name)

$firstNo = [int](($groups[0].Name -split '\.')[0])
$withDb  = $firstNo -ge 2          # numbering starts at 02 -> database folder 01 added by hand

$words = @('zero','one','two','three','four','five','six','seven','eight','nine','ten',
           'eleven','twelve','thirteen','fourteen','fifteen','sixteen','seventeen','eighteen','nineteen','twenty')
$count = $groups.Count + [int]$withDb
$countText = if ($count -lt $words.Count) { "$($words[$count]) ($count)" } else { "$count" }

$dateIso = $Date.ToString('yyyy-MM-dd')
$dateDmy = $Date.ToString('dd/MM/yyyy')

# ---------- output file (never overwrites) ----------
$outName = "IPS®SYSTEMS - $Client Delivery - $dateIso - Release Notes.docx"
$outPath = Join-Path $OutputFolder $outName
if (Test-Path $outPath) {
    $outPath = Join-Path $OutputFolder ("IPS®SYSTEMS - $Client Delivery - $dateIso - Release Notes ({0:HHmm}).docx" -f (Get-Date))
}
Copy-Item -Path $Template -Destination $outPath
$outPath = (Resolve-Path $outPath).Path

# ---------- Word helpers ----------
$wdReplaceAll = 2; $wdFindContinue = 1; $wdFindStop = 0

function Set-Token($range, [string]$token, [string]$value, [int]$wrap) {
    $value = $value.Replace('^', '^^')
    $f = $range.Find
    $f.ClearFormatting(); $f.Replacement.ClearFormatting()
    [void]$f.Execute($token, $true, $false, $false, $false, $false, $true, $wrap, $false, $value, $wdReplaceAll)
}

function Set-TokenEverywhere($doc, [string]$token, [string]$value) {
    foreach ($story in $doc.StoryRanges) {
        $r = $story
        while ($r) { Set-Token $r $token $value $wdFindContinue; $r = $r.NextStoryRange }
    }
}

function Get-TokenParagraph($doc, [string]$token) {
    $r = $doc.Content
    $f = $r.Find; $f.ClearFormatting()
    if (-not $f.Execute($token)) { throw "Template is missing $token" }
    $r.Paragraphs.Item(1).Range
}

# Copies the template line that holds $protoToken to $pos, fills its tokens, returns the position after it
function Add-FromPrototype($doc, [string]$protoToken, [int]$pos, [hashtable]$values) {
    $proto = Get-TokenParagraph $doc $protoToken
    $doc.Range($pos, $pos).FormattedText = $proto.FormattedText
    foreach ($k in $values.Keys) {
        $p = $doc.Range($pos, $pos).Paragraphs.Item(1).Range
        Set-Token $p $k $values[$k] $wdFindStop
    }
    $doc.Range($pos, $pos).Paragraphs.Item(1).Range.End
}

# ---------- fill the document ----------
Write-Host "Creating $outName ..."
$word = $null; $doc = $null
try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $word.DisplayAlerts = 0
    $doc = $word.Documents.Open($outPath)

    # Check the template lines are there
    foreach ($t in '{{DB_FOLDER}}', '{{G_FOLDER}}', '{{S_FOLDER}}', '{{A_FOLDER}}') { [void](Get-TokenParagraph $doc $t) }

    # New lines go in right before the template lines, in order
    $pos = (Get-TokenParagraph $doc '{{G_FOLDER}}').Start
    foreach ($g in $groups) {
        $subs = @($g.Group | Where-Object Sub | Sort-Object Sub)
        if ($subs) {
            $pos = Add-FromPrototype $doc '{{G_FOLDER}}' $pos @{ '{{G_FOLDER}}' = $g.Name }
            foreach ($s in $subs) {
                $pos = Add-FromPrototype $doc '{{S_FOLDER}}' $pos @{ '{{S_FOLDER}}' = $s.Sub; '{{S_BUILD}}' = $s.Build }
            }
        } else {
            $a = $g.Group[0]
            $pos = Add-FromPrototype $doc '{{A_FOLDER}}' $pos @{
                '{{A_FOLDER}}' = $g.Name
                '{{A_NAME}}'   = ($g.Name -replace '^\d+\.\s*', '')
                '{{A_BUILD}}'  = $a.Build
            }
        }
    }

    # Remove the template lines (the filled copies no longer have tokens, so these are the originals)
    foreach ($t in '{{G_FOLDER}}', '{{S_FOLDER}}', '{{A_FOLDER}}') { (Get-TokenParagraph $doc $t).Delete() }
    $db = Get-TokenParagraph $doc '{{DB_FOLDER}}'
    if ($withDb) { Set-Token $db '{{DB_FOLDER}}' $DbFolderName $wdFindStop } else { [void]$db.Delete() }

    # Everything else (body, headers, footers)
    Set-TokenEverywhere $doc '{{CLIENT}}'         $Client
    Set-TokenEverywhere $doc '{{DATE_DMY}}'       $dateDmy
    Set-TokenEverywhere $doc '{{DATE}}'           $dateIso
    Set-TokenEverywhere $doc '{{INITIALS}}'       $Initials
    Set-TokenEverywhere $doc '{{STORAGE_FOLDER}}' "$Container/$DeliveryFolder/"
    Set-TokenEverywhere $doc '{{FOLDER_COUNT}}'   $countText

    foreach ($t in $doc.TablesOfContents) { [void]$t.Update() }
    foreach ($t in $doc.TablesOfFigures)  { [void]$t.Update() }

    $doc.Save()
    Write-Host "Done: $outPath" -ForegroundColor Green
    Write-Host "Left to do: add the Figure 1 screenshot, save as PDF, upload it to $Container/$DeliveryFolder/"
}
catch {
    Write-Host "Something went wrong while filling the document: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "The half-filled copy is at $outPath (the template is untouched)."
}
finally {
    if ($doc)  { $doc.Close(0) }
    if ($word) { $word.Quit() ; [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($word) }
}
