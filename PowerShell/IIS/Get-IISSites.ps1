# FOR OLDER VERSIONS OF POWERSHELL, .\Get-IISSites.ps1 -HostnamesOnly

param(
    [switch]$HostnamesOnly  # Use -HostnamesOnly to trim output
)

Import-Module WebAdministration

Get-WebBinding | ForEach-Object {
    # ItemXPath looks like: /system.applicationHost/sites/site[@name='Default Web Site' and @id='1']
    $siteName = $_.ItemXPath -replace ".*@name='([^']+)'.*",'$1'
    $parts = $_.bindingInformation -split ':'

    # Extract IP, Port, Host safely
    if ($parts[0] -eq '*') {
        $ip = 'localhost'
    } else {
        $ip = $parts[0]
    }

    $port = $parts[1]

    if ($parts.Count -ge 3 -and $parts[2] -ne '') {
        $hostname = $parts[2]
    } else {
        $hostname = $ip
    }

    $protocol = $_.protocol

    # Build URL (omit the port only when it is the default for the protocol)
    $url = "${protocol}://${hostname}"
    if (-not (($protocol -eq 'http' -and $port -eq '80') -or ($protocol -eq 'https' -and $port -eq '443'))) {
        $url += ":$port"
    }

    # Output based on switch
    if ($HostnamesOnly) {
        [PSCustomObject]@{
            SiteName = $siteName
            Hostname = $hostname
        }
    } else {
        [PSCustomObject]@{
            SiteName = $siteName
            Protocol = $protocol
            URL      = $url
        }
    }
} | Format-Table -AutoSize
