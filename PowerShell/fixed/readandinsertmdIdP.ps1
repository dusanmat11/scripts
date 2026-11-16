<#
.SYNOPSIS
    Reads markdown permission tables (| Id | Name | Path |) and builds a SQL
    script that imports them into dbo.Permissions.

.PARAMETER Path
    A single .md file or a folder with .md files (searched recursively).

.PARAMETER OutFile
    Where to write the .sql file. Default: Permissions_Import.sql next to the script.

.EXAMPLE
    .\New-PermissionsImportSql.ps1 -Path .\Permissions.md
    .\New-PermissionsImportSql.ps1 -Path C:\Docs\Permissions -OutFile C:\Temp\import.sql
#>
param(
    [Parameter(Mandatory)] [string] $Path,
    [string] $OutFile = (Join-Path $PSScriptRoot 'Permissions_Import.sql')
)

$files = if (Test-Path $Path -PathType Container) {
    Get-ChildItem $Path -Filter *.md -Recurse -File
} else {
    Get-Item $Path
}

$rows    = [System.Collections.Generic.List[object]]::new()
$seenIds = @{}
$skipped = 0

foreach ($file in $files) {
    $lineNo = 0
    foreach ($line in Get-Content $file.FullName -Encoding UTF8) {
        $lineNo++
        if ($line.Trim() -notmatch '^\|') { continue }          # only table rows

        $cells = $line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() }
        if ($cells.Count -lt 3) { continue }

        $id, $name, $pathVal = $cells[0], $cells[1], $cells[2]

        if ($id -eq 'Id' -or $id -match '^-+$') { continue }   # header / separator

        $guid = [guid]::Empty
        if (-not [guid]::TryParse($id, [ref]$guid)) {
            Write-Warning "$($file.Name):$lineNo - not a valid GUID '$id', skipped"
            $skipped++; continue
        }

        $key = $guid.ToString()
        if ($seenIds.ContainsKey($key)) {
            Write-Warning "$($file.Name):$lineNo - duplicate Id $key ($name), already seen at $($seenIds[$key]), skipped"
            $skipped++; continue
        }
        $seenIds[$key] = "$($file.Name):$lineNo"

        $rows.Add([pscustomobject]@{
            Id   = $key
            Name = $name
            Path = if ($pathVal -eq '' -or $pathVal -eq 'NULL') { $null } else { $pathVal }
        })
    }
}

function SqlStr($v) { if ($null -eq $v) { 'NULL' } else { "N'" + $v.Replace("'", "''") + "'" } }

$sb = [System.Text.StringBuilder]::new()
[void]$sb.AppendLine("-- Generated $(Get-Date -Format 'yyyy-MM-dd HH:mm') from: $($files.Name -join ', ')")
[void]$sb.AppendLine("-- Rows: $($rows.Count). Existing Ids in dbo.Permissions are left untouched.")
[void]$sb.AppendLine("SET NOCOUNT ON;")
[void]$sb.AppendLine("BEGIN TRAN;")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("CREATE TABLE #Import (Id uniqueidentifier NOT NULL PRIMARY KEY, Name nvarchar(400) NOT NULL, Path nvarchar(400) NULL);")
[void]$sb.AppendLine("")

# INSERT ... VALUES allows max 1000 rows per statement
for ($i = 0; $i -lt $rows.Count; $i += 1000) {
    $chunk = $rows[$i..([Math]::Min($i + 999, $rows.Count - 1))]
    [void]$sb.AppendLine("INSERT INTO #Import (Id, Name, Path) VALUES")
    $values = $chunk | ForEach-Object { "    ('$($_.Id)', $(SqlStr $_.Name), $(SqlStr $_.Path))" }
    [void]$sb.AppendLine(($values -join ",`r`n") + ";")
    [void]$sb.AppendLine("")
}

[void]$sb.AppendLine(@"
-- List rows that already exist (these will be skipped)
SELECT 'SKIPPED - already exists' AS Status, i.Id, i.Name, i.Path
FROM #Import i
WHERE EXISTS (SELECT 1 FROM dbo.Permissions p WHERE p.Id = i.Id)
ORDER BY i.Name;

INSERT INTO dbo.Permissions (Id, Name, Path)
SELECT i.Id, i.Name, i.Path
FROM #Import i
WHERE NOT EXISTS (SELECT 1 FROM dbo.Permissions p WHERE p.Id = i.Id);

DECLARE @Inserted int = @@ROWCOUNT;
DECLARE @Total int = (SELECT COUNT(*) FROM #Import);
PRINT CONCAT('Inserted: ', @Inserted, ' of ', @Total);

DROP TABLE #Import;
COMMIT TRAN;
"@)

Set-Content -Path $OutFile -Value $sb.ToString() -Encoding UTF8
Write-Host "Done. $($rows.Count) rows written to $OutFile ($skipped skipped)." -ForegroundColor Green