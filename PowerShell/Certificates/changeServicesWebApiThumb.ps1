# ============================================
# SSL Certificate Management Script (Refactored)
# ============================================
# View, save and change the certificates of HTTP.SYS bindings (used by the WebApi services).
# When changing a certificate, the old one is put back if the new one can't be added.
# Run as Administrator.

if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "[ERROR] Please run this script as an Administrator." -ForegroundColor Red
    exit 1
}

# Configuration
$logFolder = "C:\ProgramData\IPS GmbH\logs"
if (-not (Test-Path $logFolder)) {
    Write-Host "Creating log folder: $logFolder" -ForegroundColor Yellow
    New-Item -Path $logFolder -ItemType Directory | Out-Null
}
$logFile = Join-Path $logFolder "SSLCERT_$(Get-Date -Format 'yyyyMMdd_HHmmss').log"

# --- Centralized Logging Function ---
function Write-Log {
    param(
        [string]$Message,
        [string]$Type = "INFO"   # INFO, WARNING, ERROR
    )
    $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $entry = "[$timestamp] [$Type] $Message"
    Add-Content -Path $logFile -Value $entry

    switch ($Type) {
        "INFO" { Write-Host $Message -ForegroundColor Green }
        "WARNING" { Write-Host "WARNING: $Message" -ForegroundColor Yellow }
        "ERROR" { Write-Host "ERROR: $Message" -ForegroundColor Red }
        default { Write-Host $Message }
    }
}

# --- Helper Function: Robustly parse netsh output into PowerShell objects ---
function Get-NetshSSLBindings {
    Write-Log "Reading all existing SSL bindings from netsh..." -Type "INFO"
    $netshOutput = netsh http show sslcert

    $bindings = @()
    $currentBinding = $null

    foreach ($line in $netshOutput) {
        $line = "$line".Trim()

        if ($line -match '^(?<Kind>IP|Hostname):port\s+:\s+(?<Binding>.+)$') {
            # Start of a new binding entry
            if ($currentBinding) { $bindings += $currentBinding }
            $currentBinding = [PSCustomObject]@{
                Binding    = $Matches.Binding.Trim()
                # netsh needs a different parameter for each kind of binding
                Parameter  = if ($Matches.Kind -eq 'IP') { 'ipport' } else { 'hostnameport' }
                Hash       = $null
                AppId      = $null
                Store      = $null
                ClientCert = $false
            }
        }
        elseif ($currentBinding) {
            if ($line -match '^Certificate Hash\s+:\s+(?<Value>.+)$') { $currentBinding.Hash = $Matches.Value.Trim() }
            elseif ($line -match '^Application ID\s+:\s+(?<Value>.+)$') { $currentBinding.AppId = $Matches.Value.Trim() }
            elseif ($line -match '^Certificate Store Name\s+:\s+(?<Value>.+)$') { $currentBinding.Store = $Matches.Value.Trim() }
            elseif ($line -match '^Negotiate Client Certificate\s+:\s+Enabled') { $currentBinding.ClientCert = $true }
        }
    }
    # Add the last processed binding
    if ($currentBinding) { $bindings += $currentBinding }

    return $bindings
}

# --- Helper Function: add a binding, returns $true when it worked ---
function Add-NetshSSLBinding {
    param($Binding, [string]$Hash, [string]$Store)

    # netsh shows the Application ID with its braces already
    $appId = if ($Binding.AppId -match '^\{[0-9a-fA-F-]{36}\}$') { $Binding.AppId } else { '{00000000-0000-0000-0000-000000000000}' }
    $netshArgs = @('http', 'add', 'sslcert', "$($Binding.Parameter)=$($Binding.Binding)", "certhash=$Hash", "appid=$appId", "certstorename=$Store")
    if ($Binding.ClientCert) { $netshArgs += 'clientcertnegotiation=enable' }

    $output = netsh @netshArgs
    if ($LASTEXITCODE -eq 0) { return $true }
    Write-Log "netsh add failed for $($Binding.Binding): $(($output -join ' ').Trim())" "ERROR"
    return $false
}

# --- Function to save all SSL bindings ---
function Save-SSLCERT {
    $ver = Read-Host "Enter a label for this SSL log (e.g., 'PreChange_2025')"
    if ([string]::IsNullOrWhiteSpace($ver)) { $ver = "ManualSave" }
    
    $savePath = Join-Path $logFolder "$ver`_SSLCERT.txt"
    
    # Use Out-File instead of Transcript for cleaner data (Transcript adds timestamps/metadata)
    netsh http show sslcert | Out-File -FilePath $savePath -Encoding UTF8
    
    Write-Log "All SSL bindings saved to $savePath"
}

# --- Function to view SSL bindings for a hostname ---
function Get-SSLCERT {
    $hostname = Read-Host "Enter the hostname to check (e.g., myserver.local)"
    if ([string]::IsNullOrWhiteSpace($hostname)) {
        Write-Log "Hostname cannot be empty" "ERROR"
        return
    }
    
    $allBindings = Get-NetshSSLBindings
    $matchingBindings = $allBindings | Where-Object { $_.Binding -like "*$hostname*" }

    if (-not $matchingBindings) {
        Write-Log "No SSL bindings found containing '$hostname'" "WARNING"
        return
    }

    Write-Log "SSL bindings found for '$hostname':"
    
    $matchingBindings | Format-Table -AutoSize
    
    Write-Log "Displayed details for all matching bindings."
}

# --- Function to backup current SSL bindings (reused the original logic) ---
function Backup-SSL {
    $backupFile = Join-Path $logFolder "SSLBackup_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    netsh http show sslcert > $backupFile
    Write-Log "SSL bindings backed up to $backupFile"
    return $backupFile
}

# --- Function to change SSL certificate for a hostname (flexible and safe) ---
function Change-SSLCERT {
    $hostname = Read-Host "Enter the hostname to change SSL cert (e.g., myserver.local)"
    if ([string]::IsNullOrWhiteSpace($hostname)) {
        Write-Log "Hostname cannot be empty" "ERROR"
        return
    }

    $thumbprint = Read-Host "Enter the new certificate thumbprint (Hash) to bind for $hostname"
    # Remove spaces and hidden characters (e.g. when copied from the certificate Details tab)
    $thumbprint = $thumbprint -replace '[^0-9a-fA-F]', ''
    if ($thumbprint -notmatch '^[0-9a-fA-F]{40}$') {
        Write-Log "Invalid thumbprint format. Must be a 40-character hexadecimal string." "ERROR"
        return
    }

    # Check the new certificate BEFORE any binding is deleted
    $cert = Get-Item "Cert:\LocalMachine\My\$thumbprint" -ErrorAction SilentlyContinue
    if (-not $cert) {
        Write-Log "Certificate $thumbprint not found in Local Computer\Personal. Nothing was changed." "ERROR"
        return
    }
    if (-not $cert.HasPrivateKey) {
        Write-Log "Certificate $thumbprint has no private key. Nothing was changed." "ERROR"
        return
    }
    if ($cert.NotAfter -lt (Get-Date)) {
        Write-Log "Certificate $thumbprint expired on $($cert.NotAfter). Nothing was changed." "ERROR"
        return
    }

    $bindingsToChange = @(Get-NetshSSLBindings | Where-Object { $_.Binding -like "*$hostname*" })

    if ($bindingsToChange.Count -eq 0) {
        Write-Log "No SSL bindings found containing '$hostname' to modify." "WARNING"
        return
    }

    # Backup current SSL bindings before changes
    $backupFile = Backup-SSL

    Write-Log "New certificate: $($cert.Subject), expires $($cert.NotAfter)"
    Write-Log "The following SSL bindings will be modified for '$hostname':"
    $bindingsToChange | Format-Table -Property Binding, Hash, AppId -AutoSize | Out-Host

    $confirm = Read-Host "Do you want to apply these changes? (Y/N)"
    if ($confirm -ne 'Y') {
        Write-Log "Operation cancelled by user." "WARNING"
        return
    }

    $changed = 0
    $failed = @()
    foreach ($binding in $bindingsToChange) {
        $name = $binding.Binding

        # 1. Delete existing binding
        $output = netsh http delete sslcert "$($binding.Parameter)=$name"
        if ($LASTEXITCODE -ne 0) {
            Write-Log "Failed to delete existing binding for ${name}: $(($output -join ' ').Trim())" "ERROR"
            $failed += $name
            continue
        }

        # 2. Add new binding
        if (Add-NetshSSLBinding -Binding $binding -Hash $thumbprint -Store 'MY') {
            Write-Log "Changed $name to $thumbprint"
            $changed++
            continue
        }

        # 3. Adding failed: put the old certificate back
        $failed += $name
        $oldStore = if ($binding.Store -and $binding.Store -ne '(null)') { $binding.Store } else { 'MY' }
        if (Add-NetshSSLBinding -Binding $binding -Hash $binding.Hash -Store $oldStore) {
            Write-Log "Old certificate was put back for $name" "WARNING"
        } else {
            Write-Log "$name has NO certificate now. Bind it manually, old hash: $($binding.Hash)" "ERROR"
        }
    }

    Write-Log "Finished: $changed changed, $($failed.Count) failed. Previous bindings are in $backupFile"
    if ($failed.Count -gt 0) { Write-Log "Failed: $($failed -join ', ')" "ERROR" }
}

# --- Main menu ---
function Show-Menu {
    Write-Log "Script started. Log file is at $logFile" -Type "INFO"
    do {
        Write-Host "`n==========================================" -ForegroundColor Magenta
        Write-Host "SSL Certificate Management Menu" -ForegroundColor Magenta
        Write-Host "==========================================" -ForegroundColor Magenta
        Write-Host "1. Save ALL SSL bindings to log file (Reference)"
        Write-Host "2. View specific SSL bindings by hostname"
        Write-Host "3. Change SSL certificate for a hostname (Delete/Add)"
        Write-Host "4. Exit"
        Write-Host "------------------------------------------"
        $choice = Read-Host "Enter your choice (1-4)"
        switch ($choice) {
            "1" { Save-SSLCERT }
            "2" { Get-SSLCERT }
            "3" { Change-SSLCERT }
            "4" { Write-Log "Exiting script."; return }   # return, because break only leaves the switch
            default { Write-Log "Invalid choice. Please select 1-4." "WARNING" }
        }
    } while ($true)
}

# Start the menu
Show-Menu
