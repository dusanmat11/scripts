<#
.SYNOPSIS
    Generates CSRs for expiring IIS SSL certificates.

.DESCRIPTION
    Finds IIS-bound SSL certificates that are expired or expiring within
    the configured number of days and generates matching Certificate
    Signing Requests (CSRs), preserving the original subject, key size
    and SAN entries (DNS and IP).

.NOTES
    - Run as Administrator.
    - CSR files and logs are saved to the configured output folder.
    - Each run creates a pending request + private key in
      certlm.msc > Certificate Enrollment Requests. Delete any you
      don't complete.
#>

# -----------------------------
# Verify Administrator (before anything else)
# -----------------------------
$currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal   = New-Object Security.Principal.WindowsPrincipal($currentUser)

if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "ERROR: Script must be run as Administrator." -ForegroundColor Red
    exit 1
}

Import-Module WebAdministration

# -----------------------------
# Configuration
# -----------------------------
$outputPath      = "C:\Temp\CSRRenewals"
$daysUntilExpire = 30

# Set to $true to ONLY process IIS-bound certs
$onlyIISBound = $true

# Stores to scan when $onlyIISBound = $false
$certStores = @("My", "WebHosting")

# Private key exportable? ($true if you move certs between servers)
$exportableKey = $true

# Minimum RSA key size (original key size is kept if larger)
$minKeyLength = 2048

# -----------------------------
# Prepare output folder
# -----------------------------
if (-not (Test-Path $outputPath)) {
    New-Item -Path $outputPath -ItemType Directory | Out-Null
}

# -----------------------------
# Logging
# -----------------------------
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$logFile   = Join-Path $outputPath "CSR_GenerationLog_$timestamp.txt"

function Write-Log {
    param([string]$Message)

    $time  = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $entry = "[$time] $Message"

    Write-Host $entry
    Add-Content -Path $logFile -Value $entry
}

Write-Log "=== Starting CSR generation process ==="

# -----------------------------
# Find expiring certificates
# -----------------------------
$cutoff = (Get-Date).AddDays($daysUntilExpire)
$certs  = @()

if ($onlyIISBound) {

    # Collect thumbprint + store from each https binding
    $bindings = Get-WebBinding | Where-Object { $_.protocol -eq 'https' -and $_.certificateHash }

    $bound = foreach ($binding in $bindings) {

        if ($binding.certificateHash -is [byte[]]) {
            $thumbprint = [System.BitConverter]::ToString($binding.certificateHash).Replace('-', '')
        }
        else {
            $thumbprint = $binding.certificateHash.ToString()
        }

        $store = if ($binding.certificateStoreName) { $binding.certificateStoreName } else { "My" }

        [PSCustomObject]@{
            Thumbprint = $thumbprint.Replace(' ', '').ToUpper()
            Store      = $store
        }
    }

    $bound = @($bound | Sort-Object Thumbprint, Store -Unique)

    foreach ($b in $bound) {
        $path = "Cert:\LocalMachine\$($b.Store)\$($b.Thumbprint)"

        if (Test-Path $path) {
            $c = Get-Item $path
            if ($c.NotAfter -lt $cutoff) { $certs += $c }
        }
        else {
            Write-Log "WARNING: Bound certificate $($b.Thumbprint) not found in store '$($b.Store)'."
        }
    }
}
else {

    foreach ($storeName in $certStores) {
        $path = "Cert:\LocalMachine\$storeName"
        if (Test-Path $path) {
            $certs += Get-ChildItem $path | Where-Object { $_.NotAfter -lt $cutoff }
        }
    }
}

$certs = @($certs | Sort-Object Thumbprint -Unique)

if ($certs.Count -eq 0) {
    Write-Log "No expiring certificates found."
    exit
}

Write-Log "Found $($certs.Count) expiring certificate(s)."

# -----------------------------
# Process certificates
# -----------------------------
foreach ($cert in $certs) {

    try {

        Write-Log "Processing certificate: $($cert.Subject) (expires $($cert.NotAfter))"

        # -----------------------------
        # Safe filename
        # -----------------------------
        $safeName = $cert.GetNameInfo(
            [System.Security.Cryptography.X509Certificates.X509NameType]::DnsName,
            $false
        )

        if ([string]::IsNullOrWhiteSpace($safeName)) {
            $safeName = $cert.Thumbprint.Substring(0, 8)
        }

        # Handle wildcard certs
        $safeName = $safeName.Replace('*', 'wildcard')

        # Remove invalid filename chars
        $safeName = $safeName -replace '[\\/:?"<>|]', '_'

        # Use expiry date instead of thumbprint
        $expiryDate = $cert.NotAfter.ToString("yyyyMMdd")
        $uniqueName = "$safeName-$expiryDate"

        $infPath = Join-Path $outputPath "$uniqueName.inf"
        $csrPath = Join-Path $outputPath "$uniqueName.csr"

        # -----------------------------
        # Extract SANs (by OID, not by language-dependent name)
        # -----------------------------
        $sanEntries = @()

        foreach ($extension in $cert.Extensions) {

            if ($extension.Oid.Value -eq '2.5.29.17') {

                $entries = $extension.Format($true) -split "`r?`n"

                foreach ($entry in $entries) {

                    if ($entry -match '^\s*DNS Name=(.+)$') {
                        $sanEntries += "DNS=$($matches[1].Trim())"
                    }
                    elseif ($entry -match '^\s*IP Address=(.+)$') {
                        $sanEntries += "IPAddress=$($matches[1].Trim())"
                    }
                }
            }
        }

        $sanEntries = @($sanEntries | Select-Object -Unique)

        if ($sanEntries.Count -gt 0) {
            Write-Log "Found SANs: $($sanEntries -join ', ')"
        }
        else {
            Write-Log "No SANs found."
        }

        # -----------------------------
        # Key size (keep original if larger than minimum)
        # -----------------------------
        $keyLength = $minKeyLength

        if ($cert.PublicKey.Oid.Value -eq '1.2.840.113549.1.1.1') {   # RSA
            $origSize = $cert.PublicKey.Key.KeySize
            if ($origSize -gt $keyLength) { $keyLength = $origSize }
        }
        else {
            Write-Log "WARNING: Original key is not RSA ($($cert.PublicKey.Oid.FriendlyName)). New CSR will use RSA $keyLength."
        }

        # -----------------------------
        # Build INF content
        # -----------------------------
        $subjectEscaped = $cert.Subject -replace '"', '""'
        $exportableText = if ($exportableKey) { "TRUE" } else { "FALSE" }

        $infContent = @"
[Version]
Signature="`$Windows NT`$"

[NewRequest]
Subject = "$subjectEscaped"
KeyAlgorithm = RSA
KeyLength = $keyLength
Exportable = $exportableText
MachineKeySet = TRUE
SMIME = FALSE
PrivateKeyArchive = FALSE
UserProtected = FALSE
UseExistingKeySet = FALSE
ProviderName = "Microsoft Software Key Storage Provider"
RequestType = PKCS10
KeyUsage = 0xa0
HashAlgorithm = SHA256
"@

        # -----------------------------
        # Add SANs
        # -----------------------------
        if ($sanEntries.Count -gt 0) {
            $infContent += "`r`n[Extensions]`r`n"
            $infContent += '2.5.29.17 = "{text}"' + "`r`n"
            $infContent += '_continue_ = "' + ($sanEntries -join '&') + '"' + "`r`n"
        }

        # -----------------------------
        # Write INF
        # -----------------------------
        Set-Content -Path $infPath -Value $infContent -Encoding ASCII
        Write-Log "INF file created: $infPath"

        # -----------------------------
        # Generate CSR
        #   -q = no popups, -f = overwrite existing files
        # -----------------------------
        $certreqOutput = & certreq.exe -new -q -f "$infPath" "$csrPath" 2>&1
        $exitCode = $LASTEXITCODE

        if ($exitCode -eq 0 -and (Test-Path $csrPath)) {
            Write-Log "CSR successfully generated: $csrPath"
        }
        else {
            Write-Log "ERROR: certreq.exe failed for $($cert.Subject). ExitCode=$exitCode"
            foreach ($line in $certreqOutput) {
                if ("$line".Trim()) { Write-Log "  certreq: $line" }
            }
        }
    }
    catch {
        Write-Log "ERROR processing certificate $($cert.Subject): $($_.Exception.Message)"
    }
}

Write-Log "=== CSR generation process completed ==="
Write-Log "Log file saved to: $logFile"

Write-Host ""
Write-Host "CSR generation completed."
Write-Host "Log file: $logFile"
