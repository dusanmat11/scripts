#Requires -RunAsAdministrator
# ============================================
# Complete Certificate Requests and Set FriendlyName
# ============================================

# === CONFIGURATION ===
$certFolder   = "C:\Temp\Certificates"      # Folder containing .cer files
$certStore    = "LocalMachine\My"          # Local Computer → Personal\Certificates store
$logFile      = Join-Path $certFolder "CertCompletionLog.txt"  # Log file for all actions

# === FUNCTIONS ===

# Function to log messages to both console and log file with timestamp
function Write-Log($message) {
    $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $entry = "[$timestamp] $message"
    Write-Host $entry
    Add-Content -Path $logFile -Value $entry
}

# Ensure the certificate folder exists before proceeding
if (-not (Test-Path $certFolder)) {
    Write-Error "Certificate folder '$certFolder' does not exist."
    exit
}

# Step 1: Find all .cer files in the folder
$cerFiles = Get-ChildItem -Path $certFolder -Filter *.cer

# Exit if no .cer files are found
if ($cerFiles.Count -eq 0) {
    Write-Log "No .cer files found in $certFolder."
    exit
}

# Tracks whether we stopped because of an error
$failed = $false

# Step 2: Loop through each .cer file
foreach ($cer in $cerFiles) {
    $store = $null
    try {
        $cerPath = $cer.FullName
        $friendlyName = $cer.BaseName  # FriendlyName will be set to the filename without extension

        Write-Log "Processing certificate: $cerPath"

        # Read the thumbprint from the .cer file so we can find the exact cert after import
        $thumb = (New-Object System.Security.Cryptography.X509Certificates.X509Certificate2 $cerPath).Thumbprint
        Write-Log "Thumbprint: $thumb"

        # Step 3: Complete the certificate request and import it into the Local Computer → Personal store
        # -machine = use LocalMachine store, -q = quiet (no GUI pop-ups)
        certreq.exe -accept -machine -q $cerPath

        # certreq is an external exe, so it doesn't throw - check its exit code instead
        if ($LASTEXITCODE -ne 0) {
            Write-Log "ERROR: certreq failed for $($cer.Name) (exit code $LASTEXITCODE)."
            $failed = $true
            break
        }
        Write-Log "Certificate imported into Local Computer\Personal (LocalMachine\My): $cerPath"

        # Step 4: Open the Local Computer Personal store for read/write to update FriendlyName
        $store = New-Object System.Security.Cryptography.X509Certificates.X509Store("My","LocalMachine")
        $store.Open("ReadWrite")

        # Step 5: Find the imported certificate in the store by thumbprint
        $importedCert = $store.Certificates |
                        Where-Object { $_.Thumbprint -eq $thumb } |
                        Select-Object -First 1

        # Step 6: Set FriendlyName to match the certificate filename
        if ($importedCert) {
            $importedCert.FriendlyName = $friendlyName
            Write-Log "FriendlyName set to: $friendlyName"
        } else {
            Write-Log "ERROR: Could not find certificate with thumbprint $thumb in Local Computer\Personal store."
            $failed = $true
            break
        }
    }
    catch {
        Write-Log "ERROR processing $($cer.Name): $_"
        $failed = $true
        break
    }
    finally {
        # Step 7: Always close the store, even if something failed
        if ($store) { $store.Close() }
    }
}

# Step 8: Finished - report whether everything went through or we stopped early
if ($failed) {
    Write-Log "=== STOPPED on error. Certificates processed before this one are already imported. Check the log. ==="
    exit 1
}

Write-Log "=== Certificate completion finished for all certificates ==="