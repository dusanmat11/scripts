<#
.SYNOPSIS
    Generates HTTP.SYS SSL certificate binding commands.

.DESCRIPTION
    Creates `netsh http add sslcert` commands for one or more
    hostname:port combinations using either a manually entered
    certificate thumbprint or an automatically detected certificate.
    If a binding already exists for a hostname:port, a matching
    `netsh http delete sslcert` command is generated before the add.

.NOTES
    - Run as Administrator when executing the generated commands.
    - The script generates commands only; it does not apply them.
    - Generated commands are also copied to the clipboard.
#>

# Ask for comma-separated hostname:port values
$InputLine = Read-Host "Enter hostname:port values (comma-separated)"

$AllEntries = @($InputLine -split ',' |
    ForEach-Object { $_.Trim() } |
    Where-Object { $_ })

$HostnamePorts = @($AllEntries |
    Where-Object { $_ -match '^[^:\s]+:(\d{1,5})$' -and [int]$Matches[1] -ge 1 -and [int]$Matches[1] -le 65535 } |
    Select-Object -Unique)

$Skipped = @($AllEntries | Where-Object { $_ -notin $HostnamePorts })
if ($Skipped.Count -gt 0) {
    Write-Host "Skipped invalid entries: $($Skipped -join ', ')" -ForegroundColor Yellow
}

if ($HostnamePorts.Count -eq 0) {
    Write-Host "No valid hostname:port entries provided." -ForegroundColor Red
    return
}

# Certificate selection
Write-Host "`nCertificate selection:"
Write-Host "1 - Enter certificate thumbprint manually"
Write-Host "2 - Auto-detect certificate by subject"

$Choice = Read-Host "Choose option (1 or 2)"

switch ($Choice) {
    "1" {
        $Thumbprint = Read-Host "Enter certificate thumbprint"
        # Remove spaces and hidden characters (e.g. when copied from the MMC Details tab)
        $Thumbprint = ($Thumbprint -replace '[^A-Fa-f0-9]', '').ToUpper()

        if ($Thumbprint -notmatch '^[A-F0-9]{40}$') {
            Write-Host "Invalid thumbprint format." -ForegroundColor Red
            return
        }

        if (-not (Test-Path "Cert:\LocalMachine\My\$Thumbprint")) {
            Write-Host "Certificate $Thumbprint not found in LocalMachine\My." -ForegroundColor Red
            return
        }

        $Cert = Get-Item "Cert:\LocalMachine\My\$Thumbprint"
    }

    "2" {
        $CertSubject = Read-Host "Enter part of certificate Subject (e.g. ips-energy.com)"

        $Cert = Get-ChildItem Cert:\LocalMachine\My |
                Where-Object {
                    $_.Subject -like "*$CertSubject*" -and
                    $_.NotAfter -gt (Get-Date) -and
                    $_.HasPrivateKey
                } |
                Sort-Object NotAfter -Descending |
                Select-Object -First 1

        if (-not $Cert) {
            Write-Host "No valid (non-expired, with private key) certificate found." -ForegroundColor Red
            return
        }

        $Thumbprint = $Cert.Thumbprint
    }

    default {
        Write-Host "Invalid choice." -ForegroundColor Red
        return
    }
}

# Show which certificate is used
Write-Host "`nUsing certificate:" -ForegroundColor Green
Write-Host "  Subject:    $($Cert.Subject)"
Write-Host "  Thumbprint: $($Cert.Thumbprint)"
Write-Host "  Expires:    $($Cert.NotAfter)"
if ($Cert.NotAfter -lt (Get-Date)) {
    Write-Host "  WARNING: this certificate is expired." -ForegroundColor Yellow
}
if (-not $Cert.HasPrivateKey) {
    Write-Host "  WARNING: this certificate has no private key." -ForegroundColor Yellow
}

$AppId = "{00000000-0000-0000-0000-000000000000}"
$Commands = @()

foreach ($Hp in $HostnamePorts) {
    # If a binding already exists, delete it first
    $Existing = netsh.exe http show sslcert hostnameport=$Hp 2>$null
    if ($Existing -match 'Certificate Hash') {
        $Commands += "netsh.exe http delete sslcert hostnameport=$Hp"
    }

    $Commands += "netsh.exe http add sslcert hostnameport=$Hp certhash=$Thumbprint appid=`"$AppId`" certstorename=MY"
}

Write-Host "`nGenerated commands:" -ForegroundColor Green
$Commands | ForEach-Object { Write-Host $_ -ForegroundColor Cyan }

$Commands | Set-Clipboard
Write-Host "`nCommands copied to clipboard." -ForegroundColor Green