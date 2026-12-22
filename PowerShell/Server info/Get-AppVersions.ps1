# Lists the versions of everything installed on this server. Read-only, changes nothing.
#
# 1. IIS applications (all sites and apps, read from IIS configuration). Version comes from:
#    - web.config -> the main .dll/.exe it starts (e.g. arguments=".\IpsEnergy.Publisher.dll") -> file version
#    - version.json in the app folder ("version": "8.47.51")   (front-end apps)
#    - otherwise "not found" (e.g. Luna has no version file)
# 2. Installed MSI products from the publisher (default "IPS GmbH"), e.g. the WebApis and NMM app.
#    Read from Windows Installer, same as Install-Msis.ps1.
#
# The result is shown on screen and saved to a .txt file.
#
# Usage (run as Administrator, needed to read the IIS configuration):
#   .\Get-AppVersions.ps1
#   .\Get-AppVersions.ps1 -OutputDir "D:\Reports"

param(
    # Folder for the .txt report
    [string]$OutputDir = "C:\Temp",

    # Installed MSI products are listed for this publisher (wildcards allowed)
    [string]$Publisher = "IPS GmbH",

    # IIS configuration file (only change for testing)
    [string]$ApplicationHostConfig = ""
)

#--------------------------------------
# Script Configuration
#--------------------------------------

if (-not $ApplicationHostConfig) {
    # a 32-bit PowerShell sees SysWOW64 instead of System32; Sysnative reaches the real one
    $systemDir = if ([Environment]::Is64BitOperatingSystem -and -not [Environment]::Is64BitProcess) { "$env:windir\Sysnative" } else { "$env:windir\System32" }
    $ApplicationHostConfig = "$systemDir\inetsrv\config\applicationHost.config"
}

#--------------------------------------
# Functions
#--------------------------------------

# Version of a .dll/.exe, without the "+commit hash" part some builds add
function Get-FileVersionText {
    param ([string]$filePath)
    $info = (Get-Item -LiteralPath $filePath).VersionInfo
    $version = if ($info.ProductVersion) { $info.ProductVersion } else { $info.FileVersion }
    if ($version) { return ($version -split '\+')[0].Trim() }
    return $null
}

# Finds the version of the application in a folder. Returns @{ Version; Source }
function Get-FolderVersion {
    param ([string]$folder)

    if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
        return @{ Version = "-"; Source = "folder not found" }
    }

    # 1. web.config -> the .dll or .exe it starts (ASP.NET Core)
    $webConfig = Join-Path $folder "web.config"
    if (Test-Path -LiteralPath $webConfig) {
        $text = Get-Content -LiteralPath $webConfig -Raw
        $candidates = @()
        if ($text -match '<aspNetCore[^>]*\sarguments="([^"]*)"') {
            # first .dll in the arguments, e.g. ".\IpsAip.WebApi.dll"
            if ($matches[1] -match '([^\s"]+\.dll)') { $candidates += $matches[1] }
        }
        if ($text -match '<aspNetCore[^>]*\sprocessPath="([^"]*\.exe)"') { $candidates += $matches[1] }

        foreach ($candidate in $candidates) {
            $filePath = Join-Path $folder ($candidate -replace '^\.[\\/]', '')
            if (Test-Path -LiteralPath $filePath) {
                $version = Get-FileVersionText -filePath $filePath
                if ($version) { return @{ Version = $version; Source = Split-Path $filePath -Leaf } }
            }
        }
    }

    # 2. version.json (front-end apps)
    $versionJson = Join-Path $folder "version.json"
    if (Test-Path -LiteralPath $versionJson) {
        try {
            $json = Get-Content -LiteralPath $versionJson -Raw | ConvertFrom-Json
            if ($json.version) { return @{ Version = [string]$json.version; Source = "version.json" } }
        } catch { }
    }

    return @{ Version = "-"; Source = "not found" }
}

# All IIS sites/applications with their folder and app pool
function Get-IisApplications {
    [xml]$config = Get-Content -LiteralPath $ApplicationHostConfig -Raw -ErrorAction Stop
    $sites = $config.configuration.'system.applicationHost'.sites

    # app pool defaults: sites level -> site level -> application
    $defaultPool = if ($sites.applicationDefaults.applicationPool) { $sites.applicationDefaults.applicationPool } else { "DefaultAppPool" }

    foreach ($site in $sites.site) {
        $sitePool = if ($site.applicationDefaults.applicationPool) { $site.applicationDefaults.applicationPool } else { $defaultPool }
        foreach ($app in $site.application) {
            $rootDir = $app.virtualDirectory | Where-Object { $_.path -eq "/" } | Select-Object -First 1
            if (-not $rootDir) { continue }
            [pscustomobject]@{
                Site    = $site.name
                App     = $app.path
                Folder  = [Environment]::ExpandEnvironmentVariables($rootDir.physicalPath)
                AppPool = if ($app.applicationPool) { $app.applicationPool } else { $sitePool }
            }
        }
    }
}

# Installed MSI products of one publisher, from Windows Installer
function Get-InstalledMsiProducts {
    param ([string]$publisherFilter)

    $installer = New-Object -ComObject WindowsInstaller.Installer
    try {
        $products = $installer.GetType().InvokeMember("Products", "GetProperty", $null, $installer, $null)
        foreach ($code in $products) {
            $code = [string]$code   # plain text, otherwise COM calls fail with "Type mismatch"
            $info = { param($name) try { [string]$installer.GetType().InvokeMember("ProductInfo", "GetProperty", $null, $installer, @($code, $name)) } catch { "" } }
            $productPublisher = & $info "Publisher"
            if ($productPublisher -notlike $publisherFilter) { continue }

            $installDate = & $info "InstallDate"   # yyyyMMdd
            [pscustomobject]@{
                Product     = & $info "InstalledProductName"
                Version     = & $info "VersionString"
                InstallDate = if ($installDate -match '^(\d{4})(\d{2})(\d{2})$') { "$($matches[1])-$($matches[2])-$($matches[3])" } else { $installDate }
                Folder      = & $info "InstallLocation"
            }
        }
    }
    finally {
        [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($installer)
    }
}

#--------------------------------------
# Main Script Execution
#--------------------------------------

$report = @()
$report += "Application versions on $env:COMPUTERNAME - $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
$report += ""

# 1. IIS applications
$report += "===== IIS applications ====="
if (-not (Test-Path -LiteralPath $ApplicationHostConfig)) {
    $report += "IIS configuration not found ($ApplicationHostConfig) - is IIS installed?"
} else {
    try {
        $apps = @(Get-IisApplications | ForEach-Object {
            $found = Get-FolderVersion -folder $_.Folder
            [pscustomobject]@{
                Site    = $_.Site
                App     = $_.App
                Version = $found.Version
                From    = $found.Source
                AppPool = $_.AppPool
                Folder  = $_.Folder
            }
        } | Sort-Object Site, App)

        if ($apps.Count -eq 0) {
            $report += "No IIS applications found."
        } else {
            $report += ($apps | Format-Table -AutoSize | Out-String -Width 400).TrimEnd()
        }
    } catch [System.UnauthorizedAccessException] {
        $report += "Access denied reading $ApplicationHostConfig - run this script as Administrator."
    } catch {
        $report += "Could not read IIS configuration: $($_.Exception.Message)"
    }
}
$report += ""

# 2. Installed MSI products
$report += "===== Installed MSI products (publisher: $Publisher) ====="
try {
    $msiProducts = @(Get-InstalledMsiProducts -publisherFilter $Publisher | Sort-Object Product)
    if ($msiProducts.Count -eq 0) {
        $report += "No installed products from '$Publisher'."
    } else {
        $report += ($msiProducts | Format-Table -AutoSize | Out-String -Width 400).TrimEnd()
    }
} catch {
    $report += "Could not read installed products: $($_.Exception.Message)"
}

# Show and save
$report | ForEach-Object { Write-Host $_ }

try {
    if (-not (Test-Path -LiteralPath $OutputDir)) { New-Item -Path $OutputDir -ItemType Directory -Force | Out-Null }
    $outputFile = Join-Path $OutputDir ("AppVersions_{0}_{1}.txt" -f $env:COMPUTERNAME, (Get-Date -Format 'yyyyMMdd_HHmmss'))
    $report | Out-File -FilePath $outputFile -Encoding UTF8
    Write-Host "`nSaved to $outputFile" -ForegroundColor Green
} catch {
    Write-Warning "Could not save the report to ${OutputDir}: $($_.Exception.Message)"
}
