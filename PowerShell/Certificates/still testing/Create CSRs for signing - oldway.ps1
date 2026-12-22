<#
.SYNOPSIS
    Creates a CSR for each hostname in a list, for one company.

.DESCRIPTION
    Each CSR gets the hostname as CN and as the DNS SAN.
    An existing .csr with the same name is overwritten.

.EXAMPLE
    & ".\Create CSRs for signing - oldway.ps1" -Company DEER
    & ".\Create CSRs for signing - oldway.ps1" -Company DEO -CSRFolder "C:\temp\CSR_2027"

.NOTES
    - Run as Administrator.
    - Each CSR creates a pending request in certlm.msc > Certificate
      Enrollment Requests until the signed certificate is imported.
#>
param(
    # DEER = Distributie Energie Electrica Romania, DEO = Distributie Energie Oltenia
    [Parameter(Mandatory)][ValidateSet('DEER', 'DEO')][string]$Company,

    [string]$ListPath  = "C:\temp\csrlist.txt",   # hostnames, one per line
    [string]$CSRFolder = "C:\temp\CSR",           # where the .csr files are saved
    [string]$INFFolder = "C:\temp"                # where the .inf files are saved
)

# Subject without the CN part. Add a line here (and to ValidateSet above) for another company.
$Subjects = @{
    DEER = "OU=DICT, O=Distributie Energie Electrica Romania, L=Cluj-Napoca, S=Cluj, C=RO"
    DEO  = "OU=IT, O=Distributie Energie Oltenia S.A., L=Craiova, S=Craiova, C=RO"
}

if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "[ERROR] Please run this script as an Administrator." -ForegroundColor Red
    exit 1
}

if (-not (Test-Path $ListPath)) {
    Write-Host "[ERROR] Hostname list not found: $ListPath" -ForegroundColor Red
    exit 1
}

# Create the output folders if they don't exist
foreach ($Folder in @($CSRFolder, $INFFolder)) {
    if (-not (Test-Path $Folder)) { New-Item -Path $Folder -ItemType Directory -Force | Out-Null }
}

$Signature = '$Windows NT$'
$Failed = @()
$CertNames = @(Get-Content $ListPath | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -Unique)

foreach ($CertName in $CertNames) {
    Write-Host "Creating CSR for $CertName ($Company)"

    $FileName = $CertName.Replace('*', 'wildcard')
    $CSRPath = Join-Path $CSRFolder "$FileName.csr"
    $INFPath = Join-Path $INFFolder "$FileName.inf"

    $INF = @"
[Version]
Signature="$Signature"

[NewRequest]
Subject = "CN=$CertName, $($Subjects[$Company])"
KeySpec = 1
KeyLength = 2048
Exportable = TRUE
MachineKeySet = TRUE
SMIME = False
PrivateKeyArchive = FALSE
UserProtected = FALSE
UseExistingKeySet = FALSE
ProviderName = "Microsoft RSA SChannel Cryptographic Provider"
ProviderType = 12
RequestType = PKCS10
KeyUsage = 0xa0

[EnhancedKeyUsageExtension]
OID=1.3.6.1.5.5.7.3.1

[Extensions]
2.5.29.17 = "{text}"
_continue_ = "DNS=$CertName"
"@

    $INF | Out-File -FilePath $INFPath -Force
    # -q = no popups, -f = overwrite an existing .csr
    $Output = & certreq.exe -new -q -f $INFPath $CSRPath
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  -> $CSRPath" -ForegroundColor Green
    } else {
        Write-Host "  -> failed: $($Output -join ' ')" -ForegroundColor Red
        $Failed += $CertName
    }
}

Write-Host "Done. $($CertNames.Count - $Failed.Count) of $($CertNames.Count) CSRs created in $CSRFolder"
if ($Failed.Count -gt 0) {
    Write-Host "Failed: $($Failed -join ', ')" -ForegroundColor Red
    exit 1
}
