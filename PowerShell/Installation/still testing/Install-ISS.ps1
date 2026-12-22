# Installs IIS on Windows 10/11 (client Windows). For Windows Server use IIS-Install-New.ps1.
# Run as Administrator.

if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "[ERROR] Please run this script as an Administrator." -ForegroundColor Red
    exit 1
}
if ((Get-CimInstance Win32_OperatingSystem).ProductType -ne 1) {
    Write-Host "[ERROR] This is Windows Server. Use IIS-Install-New.ps1 instead." -ForegroundColor Red
    exit 1
}

# -All below only adds parent features, so every needed feature is listed
$enable = @(
    # Common HTTP Features
    "IIS-StaticContent", "IIS-DefaultDocument", "IIS-DirectoryBrowsing", "IIS-HttpErrors", "IIS-HttpRedirect"
    # Health and Diagnostics
    "IIS-HttpLogging", "IIS-LoggingLibraries", "IIS-RequestMonitor", "IIS-HttpTracing", "IIS-CustomLogging", "IIS-ODBCLogging"
    # Performance
    "IIS-HttpCompressionStatic", "IIS-HttpCompressionDynamic"
    # Security
    "IIS-RequestFiltering", "IIS-BasicAuthentication", "IIS-WindowsAuthentication", "IIS-DigestAuthentication"
    "IIS-ClientCertificateMappingAuthentication", "IIS-IISCertificateMappingAuthentication", "IIS-URLAuthorization", "IIS-CertProvider"
    # Application Development
    "NetFx4Extended-ASPNET45", "IIS-NetFxExtensibility45", "IIS-ASPNET45", "IIS-ISAPIExtensions", "IIS-ISAPIFilter"
    "IIS-ApplicationInit", "IIS-ASP", "IIS-CGI"
    # Management Tools
    "IIS-ManagementConsole", "IIS-ManagementScriptingTools", "IIS-IIS6ManagementCompatibility", "IIS-Metabase"
    # WCF Services
    "WCF-Services45", "WCF-HTTP-Activation45", "WCF-TCP-PortSharing45"
)

# Same features the server script removes
$disable = @("IIS-WebDAV", "IIS-IPSecurity", "IIS-ServerSideIncludes", "IIS-WebSockets", "WCF-NonHTTP-Activation", "WCF-MSMQ-Activation45")

$failed = @()
$restart = $false

foreach ($name in $enable) {
    if ((Get-WindowsOptionalFeature -Online -FeatureName $name).State -eq 'Enabled') { continue }
    Write-Host "Enabling $name" -ForegroundColor Yellow
    try {
        $result = Enable-WindowsOptionalFeature -Online -FeatureName $name -All -NoRestart -ErrorAction Stop
        if ($result.RestartNeeded) { $restart = $true }
    } catch {
        Write-Host "  failed: $($_.Exception.Message)" -ForegroundColor Red
        $failed += $name
    }
}

foreach ($name in $disable) {
    if ((Get-WindowsOptionalFeature -Online -FeatureName $name).State -ne 'Enabled') { continue }
    Write-Host "Disabling $name" -ForegroundColor DarkYellow
    try {
        $result = Disable-WindowsOptionalFeature -Online -FeatureName $name -NoRestart -ErrorAction Stop
        if ($result.RestartNeeded) { $restart = $true }
    } catch {
        Write-Host "  failed: $($_.Exception.Message)" -ForegroundColor Red
        $failed += $name
    }
}

if ($restart) { Write-Host "A restart is needed to finish." -ForegroundColor Yellow }
if ($failed.Count -gt 0) {
    Write-Host "Finished with failures: $($failed -join ', ')" -ForegroundColor Red
    exit 1
}
Write-Host "IIS is installed." -ForegroundColor Green
