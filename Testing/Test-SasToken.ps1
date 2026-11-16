<#
  Tests the SAS token for ipsshare/publish on one file. Read-only, changes nothing.
  Writes the result to SasTest.log next to this script (the token signature is never written).
  Run:  .\Test-SasToken.ps1
#>
$ErrorActionPreference = 'Stop'
$logFile = Join-Path $PSScriptRoot 'SasTest.log'
$log = @("SAS test $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')", "PowerShell $($PSVersionTable.PSVersion)")

function Write-Log([string]$text) {
    $script:log += $text
    Write-Host $text
}

try {
    if (-not (Get-AzContext)) { Connect-AzAccount | Out-Null }
    $ctx = New-AzStorageContext -StorageAccountName ipsshare -UseConnectedAccount

    # Collect first, then pick (piping Get-AzStorageBlob straight into Select-Object -First stops the script in PS 5.1)
    $all = @(Get-AzStorageBlob -Container publish -Context $ctx -MaxCount 200)
    $b   = @($all | Where-Object { $_.Length -gt 0 -and -not $_.Name.EndsWith('/') })[0]
    if (-not $b) { Write-Log "No file found in publish to test with."; return }
    Write-Log "Test file: $($b.Name)"
    $path = ($b.Name -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'

    # Read the token from the clipboard (line breaks and spaces from e-mails are removed). Nothing is saved.
    [void](Read-Host "Copy the SAS token (or the full SAS URL) to the clipboard, then press Enter here")
    $sas = ((Get-Clipboard) -join '') -replace '\s', ''
    if ($sas -match '\?') { $sas = $sas.Substring($sas.IndexOf('?') + 1) }   # full URL copied -> keep only the token
    Write-Log "Token (signature hidden): $($sas -replace 'sig=[^&]+', 'sig=***')"
    Write-Log "Token has sig=: $($sas -match 'sig=.+')   Token length: $($sas.Length)"
    if (-not $sas) { Write-Log "Clipboard was empty."; return }

    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    try {
        $r = Invoke-WebRequest -Uri "https://ipsshare.blob.core.windows.net/publish/$path`?$sas" -Method Head -UseBasicParsing
        Write-Log "RESULT: Works! Status $($r.StatusCode)"
    } catch {
        Write-Log "RESULT: Error: $($_.Exception.Message)"
        $resp = $_.Exception.Response
        if ($resp) {
            Write-Log "HTTP status: $([int]$resp.StatusCode) $($resp.StatusDescription)"
            Write-Log "Azure error code: $($resp.Headers['x-ms-error-code'])"
        }
        if ($_.Exception.InnerException) { Write-Log "Inner error: $($_.Exception.InnerException.Message)" }
    }
}
catch {
    Write-Log "Script error: $($_.Exception.Message)"
}
finally {
    $log | Out-File -FilePath $logFile -Encoding UTF8
    Write-Host "`nLog saved to $logFile" -ForegroundColor Cyan
}