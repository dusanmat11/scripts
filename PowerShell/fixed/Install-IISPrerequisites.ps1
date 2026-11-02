<#
.SYNOPSIS
    Installs .NET Hosting Bundles and IIS URL Rewrite on an IIS server.

.DESCRIPTION
    Installs the .NET 8, .NET 9 and .NET 10 Hosting Bundles and IIS URL Rewrite 2.1
    when they are missing, or when an installed Hosting Bundle is older than the
    configured version.

    Hosting Bundles are detected through their "Windows Server Hosting" uninstall
    entries and the ASP.NET Core Module (ANCM), not through dotnet --list-runtimes.
    The ASP.NET Core runtime alone (or an SDK) does not include the IIS module, so
    the runtime list is not a reliable check.

    To move to newer .NET patches, update only Version, Url and File in $Packages.

.NOTES
    - Run as Administrator, in Windows PowerShell 5.1 or PowerShell 7.
    - IIS must already be installed. Hosting Bundles installed before IIS do not
      register the ASP.NET Core Module.
    - Internet access is required.
    - IIS is restarted only if at least one installation succeeded.
    - Exit code: 0 = success, 1 = one or more steps failed.
      A required reboot is reported at the end.
#>

#Requires -RunAsAdministrator

# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------

$DownloadFolder = "C:\Temp"

# Update only Version, Url and File when newer .NET patches are required.
# Version is the minimum acceptable version; older installs are updated.
$Packages = @(
    @{
        Name    = ".NET 8 Hosting Bundle"
        Type    = "HostingBundle"
        Version = "8.0.28"
        Url     = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.28/dotnet-hosting-8.0.28-win.exe"
        File    = "dotnet-hosting-8.exe"
    },
    @{
        Name    = ".NET 9 Hosting Bundle"
        Type    = "HostingBundle"
        Version = "9.0.17"
        Url     = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.17/dotnet-hosting-9.0.17-win.exe"
        File    = "dotnet-hosting-9.exe"
    },
    @{
        Name    = ".NET 10 Hosting Bundle"
        Type    = "HostingBundle"
        Version = "10.0.9"
        Url     = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.9/dotnet-hosting-10.0.9-win.exe"
        File    = "dotnet-hosting-10.exe"
    },
    @{
        Name = "IIS URL Rewrite 2.1"
        Type = "MSI"
        Url  = "https://download.microsoft.com/download/1/2/8/128E2E22-C1B9-44A4-BE2A-5859ED1D4592/rewrite_amd64_en-US.msi"
        File = "rewrite_amd64_en-US.msi"
    }
)

# ------------------------------------------------------------
# Session settings
# ------------------------------------------------------------

# Older servers may not offer TLS 1.2 to .NET by default; Microsoft's CDN requires it.
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

# The progress bar makes Invoke-WebRequest very slow in Windows PowerShell 5.1.
$ProgressPreference = 'SilentlyContinue'

$UninstallKeys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)

$AncmPath = "$env:ProgramFiles\IIS\Asp.Net Core Module\V2\aspnetcorev2.dll"

$RestartIIS     = $false
$RebootRequired = $false
$Failures       = @()

# ------------------------------------------------------------
# Helper functions
# ------------------------------------------------------------

function Get-InstalledHostingBundleVersion {
    # Returns the highest installed Hosting Bundle version for a major version, or $null.
    param([int]$Major)

    Get-ItemProperty $UninstallKeys -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName -like '*Windows Server Hosting*' } |
        ForEach-Object {
            if ($_.DisplayName -match '\d+\.\d+\.\d+') { [version]$Matches[0] }
        } |
        Where-Object { $_.Major -eq $Major } |
        Sort-Object -Descending |
        Select-Object -First 1
}

function Test-UrlRewriteInstalled {
    [bool](Get-ItemProperty $UninstallKeys -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName -like '*IIS URL Rewrite*' })
}

function Find-DotnetExe {
    foreach ($Path in @("$env:ProgramFiles\dotnet\dotnet.exe", "${env:ProgramFiles(x86)}\dotnet\dotnet.exe")) {
        if ($Path -and (Test-Path $Path)) { return $Path }
    }

    $Command = Get-Command dotnet.exe -ErrorAction SilentlyContinue
    if ($Command) { return $Command.Source }

    return $null
}

# ------------------------------------------------------------
# Pre-checks
# ------------------------------------------------------------

if (-not (Get-Service -Name W3SVC -ErrorAction SilentlyContinue)) {
    Write-Host "IIS (W3SVC) is not installed. Install IIS first, then run this script again." -ForegroundColor Red
    exit 1
}

if (-not (Test-Path $DownloadFolder)) {
    New-Item -ItemType Directory -Path $DownloadFolder -Force | Out-Null
}

# ------------------------------------------------------------
# Process packages
# ------------------------------------------------------------

foreach ($Package in $Packages) {

    Write-Host ""
    Write-Host "============================================================" -ForegroundColor DarkGray
    Write-Host "Checking $($Package.Name)" -ForegroundColor Cyan
    Write-Host "============================================================" -ForegroundColor DarkGray

    $InstallMode = '/install'

    # --------------------------------------------------------
    # Check .NET Hosting Bundle
    # --------------------------------------------------------

    if ($Package.Type -eq "HostingBundle") {

        $Required = [version]$Package.Version
        $Current  = Get-InstalledHostingBundleVersion -Major $Required.Major

        if ($Current -and $Current -ge $Required) {

            if ((Test-Path $AncmPath) -or $Current -gt $Required) {
                Write-Host "$($Package.Name) is already installed ($Current)." -ForegroundColor Yellow
                continue
            }

            # Same version installed but the IIS module is missing (usually IIS was added later).
            Write-Host "$($Package.Name) $Current is installed, but the ASP.NET Core Module is missing. Repairing." -ForegroundColor Yellow
            $InstallMode = '/repair'
        }
        elseif ($Current) {
            Write-Host "Installed version $Current is older than $Required. Updating." -ForegroundColor Yellow
        }
        else {
            Write-Host "$($Package.Name) is not installed." -ForegroundColor Yellow
        }
    }

    # --------------------------------------------------------
    # Check IIS URL Rewrite
    # --------------------------------------------------------

    elseif ($Package.Type -eq "MSI") {

        if (Test-UrlRewriteInstalled) {
            Write-Host "$($Package.Name) is already installed." -ForegroundColor Yellow
            continue
        }
    }

    # --------------------------------------------------------
    # Download, verify, install
    # --------------------------------------------------------

    $Installer = Join-Path $DownloadFolder $Package.File

    try {

        Write-Host ""
        Write-Host "Downloading $($Package.Name)..." -ForegroundColor Cyan
        Write-Host "  $($Package.Url)" -ForegroundColor Gray

        Invoke-WebRequest -Uri $Package.Url -OutFile $Installer -UseBasicParsing -ErrorAction Stop

        $Signature = Get-AuthenticodeSignature -FilePath $Installer

        if ($Signature.Status -ne 'Valid' -or
            $Signature.SignerCertificate.Subject -notlike '*O=Microsoft Corporation*') {
            throw "Signature check failed (Status: $($Signature.Status), Signer: $($Signature.SignerCertificate.Subject))"
        }

        Write-Host ""
        Write-Host "Installing $($Package.Name)..." -ForegroundColor Green

        if ($Package.Type -eq "HostingBundle") {

            $Process = Start-Process `
                -FilePath $Installer `
                -ArgumentList "$InstallMode /quiet /norestart" `
                -Wait `
                -PassThru
        }
        else {

            $MsiLog = Join-Path $DownloadFolder "$($Package.File).log"

            $Process = Start-Process `
                -FilePath "msiexec.exe" `
                -ArgumentList "/i `"$Installer`" /qn /norestart /l*v `"$MsiLog`"" `
                -Wait `
                -PassThru
        }

        switch ($Process.ExitCode) {

            0 {
                Write-Host "$($Package.Name) installed successfully." -ForegroundColor Green
                $RestartIIS = $true
            }

            { $_ -in 3010, 1641 } {
                Write-Host "$($Package.Name) installed successfully. A reboot is required." -ForegroundColor Green
                $RestartIIS     = $true
                $RebootRequired = $true
            }

            default {
                Write-Warning "$($Package.Name) installation failed with exit code $($Process.ExitCode)."
                if ($Package.Type -eq "MSI") { Write-Warning "MSI log: $MsiLog" }
                $Failures += $Package.Name
            }
        }
    }
    catch {

        Write-Warning "$($Package.Name) failed: $($_.Exception.Message)"
        $Failures += $Package.Name
    }
    finally {

        Remove-Item $Installer -Force -ErrorAction SilentlyContinue
    }
}

# ------------------------------------------------------------
# Verify ASP.NET Core Module
# ------------------------------------------------------------

if (($Packages | Where-Object { $_.Type -eq "HostingBundle" }) -and -not (Test-Path $AncmPath)) {
    Write-Warning "ASP.NET Core Module V2 not found at $AncmPath. ASP.NET Core apps will not run in IIS."
    Write-Warning "Repair the newest installed Hosting Bundle (dotnet-hosting-<version>-win.exe /repair)."
    $Failures += "ASP.NET Core Module"
}

# ------------------------------------------------------------
# Restart IIS
# ------------------------------------------------------------

if ($RestartIIS) {

    Write-Host ""
    Write-Host "Restarting IIS..." -ForegroundColor Cyan

    iisreset

    if ($LASTEXITCODE -eq 0) {
        Write-Host "IIS restarted successfully." -ForegroundColor Green
    }
    else {
        Write-Warning "IIS restart returned exit code $LASTEXITCODE."
        $Failures += "IIS restart"
    }
}

# ------------------------------------------------------------
# Display installed runtimes
# ------------------------------------------------------------

Write-Host ""
Write-Host "============================================================" -ForegroundColor DarkGray
Write-Host "Installed .NET runtimes" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor DarkGray

$DotnetExe = Find-DotnetExe

if ($DotnetExe) {
    & $DotnetExe --list-runtimes
}
else {
    Write-Warning "dotnet.exe could not be found. Expected location: $env:ProgramFiles\dotnet\dotnet.exe"
}

# ------------------------------------------------------------
# Summary
# ------------------------------------------------------------

Write-Host ""

if ($RebootRequired) {
    Write-Warning "A reboot is required to complete the installation."
}

if ($Failures.Count -gt 0) {
    Write-Host "Completed with failures: $($Failures -join ', ')" -ForegroundColor Red
    exit 1
}

Write-Host "Installation completed successfully." -ForegroundColor Green
exit 0
