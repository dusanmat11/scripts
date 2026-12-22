# Installs IIS and the needed features on Windows Server. Run as Administrator.
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "[ERROR] Please run this script as an Administrator." -ForegroundColor Red
    exit 1
}

Import-Module ServerManager -ErrorAction Stop

# Ensure log folder exists
$logFolder = "C:\Temp"
if (-not (Test-Path $logFolder)) {
    New-Item -Path $logFolder -ItemType Directory | Out-Null
}

# Create log file with timestamp
$logFile = Join-Path $logFolder ("IIS_Install_{0}.log" -f (Get-Date -Format "yyyyMMdd_HHmmss"))

# Start logging
Start-Transcript -Path $logFile -Append | Out-Null

Write-Host "Checking IIS installation status..." -ForegroundColor Cyan

# Define all required IIS and related features
$requiredFeatures = @(
    "Web-Server",
    "Web-Common-Http",
    "Web-Health",
    "Web-Performance",
    "Web-Security",
    "Web-App-Dev",
    "Web-Mgmt-Console",
    "Web-Mgmt-Compat",
    "Web-Scripting-Tools",
    "NET-Framework-Features",
    "NET-WCF-Services45"
)

# Define features that should be uninstalled
$featuresToRemove = @(
    "Web-DAV-Publishing",
    "Web-IP-Security",
    "Web-Includes",
    "Web-WebSockets",
    "NET-Non-HTTP-Activ",
    "NET-WCF-MSMQ-Activation45"
)

# Tracking results
$installedList = @()
$skippedList = @()
$removedList = @()
$failedList = @()

$restartNeeded = $false

# Returns the feature and everything below it that is not installed yet,
# leaving out the features we don't want
function Get-MissingFeatures([string]$name) {
    if ($name -in $featuresToRemove) { return }
    $feature = Get-WindowsFeature -Name $name
    if (-not $feature) { return }
    if (-not $feature.Installed) { $feature.Name }
    # Web-Server itself also contains FTP etc. Its needed parts are listed separately above.
    if ($name -ne "Web-Server") {
        foreach ($sub in $feature.SubFeatures) { Get-MissingFeatures $sub }
    }
}

# Install missing required features
if ((Get-WindowsFeature -Name Web-Server).Installed) {
    Write-Host "IIS is already installed. Checking for missing components..." -ForegroundColor Yellow
} else {
    Write-Host "IIS is not installed. Installing now..." -ForegroundColor Yellow
    try {
        $result = Install-WindowsFeature -Name Web-Server -IncludeAllSubFeature -ErrorAction Stop
        if ("$($result.RestartNeeded)" -eq 'Yes') { $restartNeeded = $true }
        $installedList += "Web-Server"
    } catch {
        Write-Host "Error installing Web-Server: $_" -ForegroundColor Red
    }
}

foreach ($featureName in $requiredFeatures) {
    $missing = @(Get-MissingFeatures $featureName)
    if ($missing.Count -eq 0) {
        $skippedList += $featureName
        continue
    }
    Write-Host "Installing: $($missing -join ', ')" -ForegroundColor Yellow
    try {
        $result = Install-WindowsFeature -Name $missing -ErrorAction Stop
        if ("$($result.RestartNeeded)" -eq 'Yes') { $restartNeeded = $true }
        $installedList += $missing
    } catch {
        Write-Host "Error installing ${featureName}: $_" -ForegroundColor Red
    }
}

# Remove unwanted features
foreach ($removeFeature in $featuresToRemove) {
    $feature = Get-WindowsFeature -Name $removeFeature
    if ($feature -and $feature.Installed) {
        Write-Host "Removing unwanted feature: $removeFeature" -ForegroundColor DarkYellow
        try {
            Uninstall-WindowsFeature -Name $removeFeature -ErrorAction Stop | Out-Null
            $removedList += $removeFeature
        } catch {
            Write-Host ("Error removing feature ${removeFeature}: $_") -ForegroundColor Red
            $failedList += $removeFeature
        }
    }
}

# Verify everything, not only Web-Server
$stillMissing = @($requiredFeatures | ForEach-Object { Get-MissingFeatures $_ } | Select-Object -Unique)
$failedList = @(@($failedList) + $stillMissing | Select-Object -Unique)
if ($stillMissing.Count -eq 0) {
    Write-Host "IIS and all required components are installed and verified." -ForegroundColor Green
} else {
    Write-Host "Still missing: $($stillMissing -join ', ')" -ForegroundColor Red
}

# Print summary
Write-Host "`n-----------------------------"
Write-Host "Installation Summary"
Write-Host "-----------------------------"
Write-Host ("Installed features: " + ($installedList -join ", ")) -ForegroundColor Green
Write-Host ("Skipped (already installed): " + ($skippedList -join ", ")) -ForegroundColor Cyan
Write-Host ("Removed features: " + ($removedList -join ", ")) -ForegroundColor DarkYellow
if ($failedList.Count -gt 0) {
    Write-Host ("Failed actions: " + ($failedList -join ", ")) -ForegroundColor Red
} else {
    Write-Host "No failures detected." -ForegroundColor Green
}

Write-Host "`nLog saved to: $logFile" -ForegroundColor Cyan
if ($restartNeeded) { Write-Host "A restart is needed to finish the installation." -ForegroundColor Yellow }

# Stop logging
Stop-Transcript | Out-Null

if ($failedList.Count -gt 0) { exit 1 }
