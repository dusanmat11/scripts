<#
.SYNOPSIS
    Replaces expired IIS SSL certificates with valid replacements.

.DESCRIPTION
    Scans the local certificate store for expired certificates that have
    newer valid certificates with the same subject, previews the IIS
    bindings to be updated, and replaces the bindings after confirmation.

.NOTES
    - Run as Administrator.
    - Existing certificates are not removed.
    - All actions (including the preview) are logged to C:\Temp.
#>

# --- Admin check ---
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "Please run this script as Administrator." -ForegroundColor Red
    exit 1
}

Import-Module WebAdministration -ErrorAction Stop

# --- Logging Setup ---
$logFolder = "C:\Temp"
if (-not (Test-Path $logFolder)) {
    New-Item -Path $logFolder -ItemType Directory | Out-Null
}

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$logFile = Join-Path $logFolder "CertUpdateLog_$timestamp.txt"

function Write-Log {
    param ([string]$message)
    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $entry = "[$time] $message"
    Write-Host $entry
    Add-Content -Path $logFile -Value $entry
}

# Returns the http.sys endpoint of a binding, written the way netsh shows it:
# SNI bindings are "hostname:port"; non-SNI ones share one entry per "IP:port".
function Get-EndpointKey($binding) {
    if ("$($binding.bindingInformation)" -notmatch '^(.*):(\d+):(.*)$') { return }
    $ip = $matches[1]; $port = $matches[2]; $hostHeader = $matches[3]
    if (([int]$binding.sslFlags -band 1) -eq 1) { return "${hostHeader}:$port" }
    if ($ip -eq '*' -or $ip -eq '') { $ip = '0.0.0.0' }
    return "${ip}:$port"
}

# Reads http.sys SSL entries (netsh) so we can spot certs bound outside IIS
function Get-HttpSysSslEntries {
    $entries = @()
    $endpoint = $null
    foreach ($line in (netsh http show sslcert)) {
        if ($line -match '^\s*(IP:port|Hostname:port|Central Certificate Store)\s*:\s*(.+)$') {
            $endpoint = $matches[2].Trim()
        }
        elseif ($line -match '^\s*Certificate Hash\s*:\s*([0-9a-fA-F]+)') {
            $entries += [PSCustomObject]@{ Endpoint = $endpoint; Hash = $matches[1].Trim() }
        }
    }
    return $entries
}

Write-Log "=== Starting IIS Certificate Replacement Script ==="

$now = Get-Date

# --- Load certificates ---
$allCerts = Get-ChildItem Cert:\LocalMachine\My
$groupedCerts = $allCerts | Group-Object Subject

# Store pairs to process later
$pairs = @()

foreach ($group in $groupedCerts) {
    $subject = $group.Name
    $certs = $group.Group

    # Newest usable replacement: currently valid (NotBefore/NotAfter) and has a private key
    $valid = $certs | Where-Object {
        $_.NotAfter -gt $now -and $_.NotBefore -lt $now -and $_.HasPrivateKey
    } | Sort-Object NotAfter -Descending | Select-Object -First 1

    if (-not $valid) { continue }

    # ALL expired certs for this subject (not just the newest one)
    $expiredList = $certs | Where-Object { $_.NotAfter -lt $now }

    foreach ($expired in $expiredList) {
        # Check the new cert covers the same hostnames (SANs) as the old one
        $oldNames = @($expired.DnsNameList | ForEach-Object { $_.Unicode })
        $newNames = @($valid.DnsNameList   | ForEach-Object { $_.Unicode })
        $missing  = @($oldNames | Where-Object { $_ -notin $newNames })

        $pairs += [PSCustomObject]@{
            Subject       = $subject
            OldThumbprint = $expired.Thumbprint
            OldExpiry     = $expired.NotAfter
            NewThumbprint = $valid.Thumbprint
            NewExpiry     = $valid.NotAfter
            MissingNames  = $missing
        }
    }
}

if (-not $pairs) {
    Write-Log "No expired certificates with valid replacements found. Exiting."
    exit
}

$httpSysEntries = Get-HttpSysSslEntries
$allBindings = Get-WebBinding

# --- Preview (shown on screen and written to the log) ---
Write-Log "==============================="
Write-Log "PREVIEW: Certificates to be updated"
Write-Log "==============================="
foreach ($p in $pairs) {
    Write-Log ""
    Write-Log "Subject: $($p.Subject)"
    Write-Log " Old (expired): $($p.OldThumbprint) [Expired $($p.OldExpiry)]"
    Write-Log " New (valid):   $($p.NewThumbprint) [Expires $($p.NewExpiry)]"

    if ($p.MissingNames.Count -gt 0) {
        Write-Log " WARNING: New cert does NOT cover these hostnames from the old cert: $($p.MissingNames -join ', ')"
    }

    $bindings = $allBindings | Where-Object { $_.certificateHash -eq $p.OldThumbprint }
    if ($bindings) {
        Write-Log " IIS Bindings to be updated:"
        foreach ($b in $bindings) {
            Write-Log "   - $($b.bindingInformation)"
        }
    } else {
        Write-Log " No IIS bindings found for this certificate."
    }

    # http.sys entries using the old cert that are NOT IIS bindings (e.g. self-hosted services)
    $iisKeys = @($bindings | ForEach-Object { Get-EndpointKey $_ })
    $nonIis = $httpSysEntries | Where-Object {
        $_.Hash -eq $p.OldThumbprint -and $_.Endpoint -notin $iisKeys
    }
    foreach ($n in $nonIis) {
        Write-Log " NOTE: http.sys endpoint $($n.Endpoint) also uses the old cert but is not an IIS binding - will NOT be updated."
    }
}

# --- Ask for confirmation ---
Write-Host "`n"
$confirm = Read-Host "Proceed with updating these bindings? (Y/N)"

if ($confirm -notin @("Y", "y")) {
    Write-Log "User cancelled the operation. No changes were made."
    Write-Host "Operation cancelled."
    exit
}
Write-Log "User confirmed. Starting updates."

# --- Perform updates ---
$updatedEndpoints = @{}

foreach ($p in $pairs) {
    Write-Log "Updating certificates for: $($p.Subject)"
    $bindings = Get-WebBinding | Where-Object { $_.certificateHash -eq $p.OldThumbprint }

    foreach ($binding in $bindings) {
        $key = Get-EndpointKey $binding

        # Shared IP:port already done by an earlier binding - no need to touch it again
        if ($updatedEndpoints.ContainsKey($key)) {
            Write-Log "Binding $($binding.bindingInformation) shares endpoint $key, already updated. Skipping."
            continue
        }

        Write-Log "Updating IIS binding: $($binding.bindingInformation)"
        try {
            $binding.RemoveSslCertificate()
            $binding.AddSslCertificate($p.NewThumbprint, "My")
            $updatedEndpoints[$key] = $true
            Write-Log "Updated successfully."
        }
        catch {
            Write-Log "Failed to update binding for $($binding.bindingInformation): $_"
            # Try to put the old cert back so the site isn't left without a cert
            try {
                $binding.AddSslCertificate($p.OldThumbprint, "My")
                Write-Log "Rolled back to old certificate for $($binding.bindingInformation)."
            }
            catch {
                Write-Log "ROLLBACK FAILED for $($binding.bindingInformation): $_ - check this binding manually!"
            }
        }
    }
}

Write-Log "=== Certificate replacement process completed ==="
Write-Log "Log file saved to: $logFile"
Write-Host "`nScript completed. Log saved to: $logFile"
