<#
    Get-AppServerInfo.ps1
    Read-only: collects info about an app server and saves it to a text file.
    Run as Administrator on the app server (needed for IIS info).
    Usage:  .\Get-AppServerInfo.ps1
            .\Get-AppServerInfo.ps1 -OutFile C:\Temp\serverinfo.txt
#>
param(
    [string]$OutFile = "C:\Temp\ServerInfo_$($env:COMPUTERNAME)_$(Get-Date -Format yyyyMMdd_HHmm).txt"
)

# Make sure the output folder exists
$outDir = Split-Path $OutFile -Parent
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir -Force | Out-Null }

$report = New-Object System.Collections.Generic.List[string]
function Add-Section($title, $data) {
    $report.Add("")
    $report.Add("===== $title =====")
    if ($data) { $report.Add(($data | Out-String).TrimEnd()) } else { $report.Add("(nothing found)") }
}

# --- Basic machine / domain ---
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$fqdn = [System.Net.Dns]::GetHostEntry($env:COMPUTERNAME).HostName

Add-Section "MACHINE" ([pscustomobject]@{
    Hostname     = $env:COMPUTERNAME
    FQDN         = $fqdn
    Domain       = $cs.Domain
    PartOfDomain = $cs.PartOfDomain
    OS           = $os.Caption
    OSVersion    = $os.Version
    LastBoot     = $os.LastBootUpTime
    RAM_GB       = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
    CPUs         = $cs.NumberOfLogicalProcessors
} | Format-List)

# --- Network ---
Add-Section "IP ADDRESSES" (Get-NetIPAddress -AddressFamily IPv4 |
    Where-Object { $_.IPAddress -ne '127.0.0.1' } |
    Select-Object InterfaceAlias, IPAddress, PrefixLength | Format-Table -AutoSize)

Add-Section "DNS SERVERS" (Get-DnsClientServerAddress -AddressFamily IPv4 |
    Where-Object { $_.ServerAddresses } |
    Select-Object InterfaceAlias, ServerAddresses | Format-Table -AutoSize)

# --- Disks ---
Add-Section "DISKS" (Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{n='Size_GB';e={[math]::Round($_.Size/1GB,1)}},
        @{n='Free_GB';e={[math]::Round($_.FreeSpace/1GB,1)}} | Format-Table -AutoSize)

# --- IIS (only if installed) ---
if (Get-Module -ListAvailable -Name WebAdministration) {
    Import-Module WebAdministration

    Add-Section "IIS SITES + BINDINGS" (Get-Website | ForEach-Object {
        $site = $_
        $site.Bindings.Collection | ForEach-Object {
            [pscustomobject]@{
                Site     = $site.Name
                State    = $site.State
                Protocol = $_.protocol
                Binding  = $_.bindingInformation
                Path     = $site.PhysicalPath
            }
        }
    } | Format-Table -AutoSize)

    Add-Section "IIS APPLICATIONS" (Get-WebApplication | Select-Object @{n='Site';e={$_.GetParentElement().Attributes['name'].Value}}, Path, ApplicationPool, PhysicalPath | Format-Table -AutoSize)

    Add-Section "IIS APP POOLS" (Get-ChildItem IIS:\AppPools | Select-Object Name, State,
        managedRuntimeVersion,
        @{n='Identity';e={$_.processModel.identityType}},
        @{n='User';e={$_.processModel.userName}} | Format-Table -AutoSize)
} else {
    Add-Section "IIS" "IIS / WebAdministration module not found on this server"
}

# --- Certificates ---
Add-Section "CERTIFICATES (LocalMachine\My)" (Get-ChildItem Cert:\LocalMachine\My |
    Select-Object Subject, Thumbprint, NotAfter | Format-Table -AutoSize -Wrap)

# --- .NET ---
$netRelease = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue).Release
Add-Section ".NET FRAMEWORK 4.x RELEASE KEY" $netRelease
Add-Section ".NET (CORE) RUNTIMES" (& { try { dotnet --list-runtimes 2>$null } catch {} })

# --- App services (names starting with Ips) ---
Add-Section "IPS SERVICES" (Get-CimInstance Win32_Service |
    Where-Object { $_.Name -clike 'Ips*' -or $_.DisplayName -clike 'Ips*' } |
    Select-Object Name, DisplayName, State, StartMode, StartName, PathName | Format-Table -AutoSize -Wrap)

# --- Save ---
$report | Out-File -FilePath $OutFile -Encoding UTF8
Write-Host "Done. Saved to $OutFile" -ForegroundColor Green