# Installs all MSIs found under a root folder, silently, with default settings.
#
# Expected layout:
#   <Root>\<App folder>\<Build number>\<file>.msi
#   (the MSI may also sit in a subfolder of the build folder)
#
# For each MSI the script checks what is already installed on this machine:
#   - not installed          -> install
#   - older version          -> uninstall the old version first, then install
#   - same version           -> skip
#   - newer version          -> skip (with a warning)
# Apps are processed alphabetically by app folder. Stops at the first failed install.
#
# Usage:
#   .\Install-Msis.ps1 -Path "D:\Install\Release"
#
#   Only show what would happen, install nothing (no Administrator needed):
#   .\Install-Msis.ps1 -Path "D:\Install\Release" -PlanOnly

param(
    [Parameter(Mandatory = $true)]
    [string]$Path,

    # Show the plan only, don't install anything
    [switch]$PlanOnly
)

#--------------------------------------
# Script Configuration
#--------------------------------------

$SCRIPT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path
$LOG_DIR    = Join-Path $SCRIPT_DIR "_local\msi-logs"
$RUN_STAMP  = Get-Date -Format "yyyyMMdd_HHmmss"
$RUN_LOG    = Join-Path $LOG_DIR "Install-Msis_$RUN_STAMP.log"

# Common msiexec exit codes, for readable messages
$MSI_EXIT_CODES = @{
    0    = "Success"
    1602 = "Cancelled by user"
    1603 = "Fatal error during installation (see the MSI log)"
    1618 = "Another installation is already in progress - wait and try again"
    1619 = "MSI file could not be opened"
    1625 = "Installation is blocked by system policy"
    1638 = "Another version of this product is already installed and this MSI cannot upgrade it - uninstall the old version first"
    1641 = "Success - a restart was started"
    3010 = "Success - restart required"
}

#--------------------------------------
# Functions
#--------------------------------------

function Write-Log {
    param (
        [string]$message,
        [string]$type = "INFO"
    )
    $logEntry = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] [$type] $message"
    if (-not $PlanOnly) { Add-Content -Path $RUN_LOG -Value $logEntry }

    switch ($type) {
        "ERROR"   { Write-Host $logEntry -ForegroundColor Red }
        "WARN"    { Write-Host $logEntry -ForegroundColor Yellow }
        "SUCCESS" { Write-Host $logEntry -ForegroundColor Green }
        default   { Write-Host $logEntry }
    }
}

# Reads ProductName, ProductVersion, ProductCode and UpgradeCode from an .msi file
function Get-MsiInfo {
    param ([string]$msiPath)

    $installer = New-Object -ComObject WindowsInstaller.Installer
    $database = $null
    try {
        # 0 = open read-only
        $database = $installer.GetType().InvokeMember("OpenDatabase", "InvokeMethod", $null, $installer, @($msiPath, 0))

        $info = @{}
        foreach ($property in "ProductName", "ProductVersion", "ProductCode", "UpgradeCode") {
            $view = $database.GetType().InvokeMember("OpenView", "InvokeMethod", $null, $database,
                @("SELECT Value FROM Property WHERE Property = '$property'"))
            $view.GetType().InvokeMember("Execute", "InvokeMethod", $null, $view, $null) | Out-Null
            $record = $view.GetType().InvokeMember("Fetch", "InvokeMethod", $null, $view, $null)
            $info[$property] = if ($record) { $record.GetType().InvokeMember("StringData", "GetProperty", $null, $record, 1) } else { "" }
            $view.GetType().InvokeMember("Close", "InvokeMethod", $null, $view, $null) | Out-Null
            [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($view)
        }
        return [pscustomobject]$info
    }
    finally {
        # release the file so it isn't locked
        if ($database) { [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($database) }
        [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($installer)
    }
}

# Returns the installed versions of this product (same ProductCode or same UpgradeCode):
# a list of @{ Code; Name; Version }, empty when not installed
function Get-InstalledProducts {
    param ($msiInfo)

    $installer = New-Object -ComObject WindowsInstaller.Installer
    try {
        $codes = @()

        # same product code installed? (5 = installed)
        $state = $installer.GetType().InvokeMember("ProductState", "GetProperty", $null, $installer, @($msiInfo.ProductCode))
        if ($state -eq 5) { $codes += $msiInfo.ProductCode }

        # other versions of the same product family (same UpgradeCode)
        if ($msiInfo.UpgradeCode) {
            $related = $installer.GetType().InvokeMember("RelatedProducts", "GetProperty", $null, $installer, @($msiInfo.UpgradeCode))
            # [string]: plain text, otherwise the COM call fails with "Type mismatch"
            foreach ($code in $related) { $codes += [string]$code }
        }

        $products = foreach ($code in ($codes | Select-Object -Unique)) {
            [pscustomobject]@{
                Code    = [string]$code
                Name    = $installer.GetType().InvokeMember("ProductInfo", "GetProperty", $null, $installer, @([string]$code, "ProductName"))
                Version = $installer.GetType().InvokeMember("ProductInfo", "GetProperty", $null, $installer, @([string]$code, "VersionString"))
            }
        }
        return @($products)
    }
    finally {
        [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($installer)
    }
}

function ConvertTo-Version {
    param ([string]$text)
    $v = $null
    if ([version]::TryParse($text, [ref]$v)) { return $v }
    return [version]"0.0"
}

#--------------------------------------
# Main Script Execution
#--------------------------------------

if (-not $PlanOnly) {
    if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
        Write-Host "[ERROR] Please run this script as an Administrator (or use -PlanOnly to only see the plan)." -ForegroundColor Red
        exit 1
    }
}

if (-not (Test-Path -Path $Path -PathType Container)) {
    Write-Host "[ERROR] Folder not found: $Path" -ForegroundColor Red
    exit 1
}

if (-not $PlanOnly -and -not (Test-Path $LOG_DIR)) {
    New-Item -Path $LOG_DIR -ItemType Directory -Force | Out-Null
}

# Find MSIs: <Root>\<App>\<Build>\*.msi
$plan = @()
$appFolders = Get-ChildItem -Path $Path -Directory | Sort-Object Name
foreach ($app in $appFolders) {
    $buildFolders = @(Get-ChildItem -Path $app.FullName -Directory)
    if ($buildFolders.Count -eq 0) {
        Write-Log "No build folder in '$($app.Name)', skipping." "WARN"
        continue
    }
    if ($buildFolders.Count -gt 1) {
        Write-Log "'$($app.Name)' has $($buildFolders.Count) build folders, skipping it. Leave only the build you want to install." "WARN"
        continue
    }
    $build = $buildFolders[0]

    # -Recurse: some builds keep the MSI one level deeper (e.g. <Build>\IPS-MRI\IPS-MRI.msi)
    $msis = @(Get-ChildItem -Path $build.FullName -Filter "*.msi" -File -Recurse | Sort-Object FullName)
    if ($msis.Count -eq 0) {
        Write-Log "No .msi in '$($app.Name)\$($build.Name)', skipping." "WARN"
        continue
    }

    foreach ($msi in $msis) {
        try {
            $info = Get-MsiInfo -msiPath $msi.FullName
        } catch {
            Write-Log "Could not read '$($msi.FullName)': $($_.Exception.Message)" "ERROR"
            exit 1
        }

        $installedProducts = Get-InstalledProducts -msiInfo $info
        $newVersion = ConvertTo-Version $info.ProductVersion
        $toUninstall = @()
        $installed = $null
        if ($installedProducts.Count -eq 0) {
            $action = "Install"
        } else {
            $installed = ($installedProducts | Sort-Object { ConvertTo-Version $_.Version } | Select-Object -Last 1).Version
            $cmp = $newVersion.CompareTo((ConvertTo-Version $installed))
            if ($cmp -gt 0) {
                $action = "Uninstall old + install"
                # every installed version older than the new MSI gets removed first
                $toUninstall = @($installedProducts | Where-Object { (ConvertTo-Version $_.Version) -lt $newVersion })
            } elseif ($cmp -eq 0) {
                $action = "Skip (same version)"
            } else {
                $action = "Skip (newer installed)"
            }
        }

        $plan += [pscustomobject]@{
            App       = $app.Name
            Build     = $build.Name
            Msi       = $msi.Name
            Product   = $info.ProductName
            Version   = $info.ProductVersion
            Installed = $(if ($installed) { $installed } else { "-" })
            Action    = $action
            FullPath  = $msi.FullName
            Uninstall = $toUninstall
        }
    }
}

if ($plan.Count -eq 0) {
    Write-Log "No MSIs found under $Path." "WARN"
    exit 0
}

Write-Host "`n===== Plan for $Path =====" -ForegroundColor Cyan
$plan | Format-Table App, Build, Msi, Product, Version, Installed, Action -AutoSize | Out-Host

foreach ($item in $plan | Where-Object { $_.Action -eq "Skip (newer installed)" }) {
    Write-Log "$($item.Product): installed version $($item.Installed) is newer than $($item.Version) in the folder." "WARN"
}

$toInstall = @($plan | Where-Object { $_.Action -in "Install", "Uninstall old + install" })

# show exactly what will be uninstalled
$uninstallList = @($toInstall | ForEach-Object { $_.Uninstall })
if ($uninstallList.Count -gt 0) {
    Write-Host "These old versions will be UNINSTALLED first:" -ForegroundColor Yellow
    foreach ($old in $uninstallList) { Write-Host "  - $($old.Name) $($old.Version)  $($old.Code)" -ForegroundColor Yellow }
    Write-Host ""
}
if ($toInstall.Count -eq 0) {
    Write-Log "Nothing to install, everything is up to date." "SUCCESS"
    exit 0
}

if ($PlanOnly) {
    Write-Host "Plan only: $($toInstall.Count) MSI(s) would be installed. Nothing was changed." -ForegroundColor Cyan
    exit 0
}

$confirmation = Read-Host "Install $($toInstall.Count) MSI(s) on $env:COMPUTERNAME? (Y/N)"
if ($confirmation.ToUpper() -ne "Y") {
    Write-Log "User aborted." "WARN"
    exit 1
}

# Install
$rebootNeeded = $false
$results = @()
$startTime = Get-Date
$failed = $false
foreach ($item in $toInstall) {
    # 1. uninstall older versions
    foreach ($old in $item.Uninstall) {
        $uninstallLog = Join-Path $LOG_DIR ("{0}_{1}_uninstall_{2}.log" -f $RUN_STAMP, $item.App, $old.Version)
        Write-Log "Uninstalling: $($old.Name) $($old.Version) $($old.Code)"
        $process = Start-Process -FilePath "msiexec.exe" -ArgumentList "/x $($old.Code) /qn /norestart /l*v `"$uninstallLog`"" -Wait -PassThru
        $code = $process.ExitCode
        # 1605 = not installed (anymore), fine
        if ($code -in 0, 1605, 1641, 3010) {
            if ($code -in 1641, 3010) { $rebootNeeded = $true }
            Write-Log "Uninstalled $($old.Name) $($old.Version)." "SUCCESS"
        } else {
            $message = if ($MSI_EXIT_CODES.ContainsKey($code)) { $MSI_EXIT_CODES[$code] } else { "Failed" }
            $results += [pscustomobject]@{ App = $item.App; Product = "$($old.Name) (uninstall)"; Version = $old.Version; ExitCode = $code; Result = $message }
            Write-Log "Uninstall of $($old.Name) $($old.Version) failed with exit code ${code}: $message" "ERROR"
            Write-Log "MSI log: $uninstallLog" "ERROR"
            $failed = $true
            break
        }
    }
    if ($failed) {
        Write-Log "Stopping, remaining MSIs were not installed." "ERROR"
        break
    }

    # 2. install the new version
    $msiLog = Join-Path $LOG_DIR ("{0}_{1}_{2}.log" -f $RUN_STAMP, $item.App, [IO.Path]::GetFileNameWithoutExtension($item.Msi))
    Write-Log "Installing: $($item.Product) $($item.Version) ($($item.App)\$($item.Build)\$($item.Msi))"

    $arguments = "/i `"$($item.FullPath)`" /qn /norestart /l*v `"$msiLog`""
    $process = Start-Process -FilePath "msiexec.exe" -ArgumentList $arguments -Wait -PassThru
    $code = $process.ExitCode
    $message = if ($MSI_EXIT_CODES.ContainsKey($code)) { $MSI_EXIT_CODES[$code] } else { "Failed" }

    $results += [pscustomobject]@{ App = $item.App; Product = $item.Product; Version = $item.Version; ExitCode = $code; Result = $message }

    if ($code -in 0, 1641, 3010) {
        if ($code -in 1641, 3010) { $rebootNeeded = $true }
        Write-Log "$($item.Product): $message" "SUCCESS"
    } else {
        Write-Log "$($item.Product) failed with exit code ${code}: $message" "ERROR"
        Write-Log "MSI log: $msiLog" "ERROR"
        Write-Log "Stopping, remaining MSIs were not installed." "ERROR"
        break
    }
}

# Summary
$duration = (Get-Date) - $startTime
Write-Host "`n===== Summary =====" -ForegroundColor Cyan
$results | Format-Table -AutoSize | Out-Host
Write-Log ("Finished in {0:N1} minutes. Logs: {1}" -f $duration.TotalMinutes, $LOG_DIR)
if ($rebootNeeded) { Write-Log "A restart is required to finish the installation." "WARN" }

if ($results | Where-Object { $_.ExitCode -notin 0, 1641, 3010 }) { exit 1 }
exit 0
