<#
.SYNOPSIS
    Manages HTTP.SYS SSL certificate bindings.

.DESCRIPTION
    Provides functions to view, back up, and update SSL certificate
    bindings for configured hostnames using netsh. Certificate changes
    are logged, and bindings are updated to the thumbprint you pass.

.NOTES
    - Run as Administrator.
    - This file only defines functions. Load it first, then call them:
        . .\changeServicesThumb.ps1
        Change-SSLCERT -hostname ips-energy -thumbprint <40 characters>
    - changeServicesWebApiThumb.ps1 does the same with a menu, checks and rollback.
#>

function Save-SSLCERT ($ver) {
    Start-Transcript -path "C:\ProgramData\IPS GmbH\logs\$ver`_SSLCERT.txt" -append
    netsh http show sslcert
    Stop-Transcript
    }
    
function Get-SSLCERT {
    param(
#      [parameter(position=0,mandatory=$true)]
#      [ValidateSet('ips-energy','ips-cloud')]
        [string] $hostname
    ) 
$usedssl = netsh http show sslcert | findstr $hostname 
    if ($hostname -ne $null -and $hostname.Contains('ips-energy')){
            foreach ($ssl in $usedssl) {
                 if ($ssl -ne $null -and $ssl.Contains(': ')){
                 $fqdn = $ssl.Split(':')[2]
                 $port = $ssl.Split(':')[3]
                        if ($port -ne 443){    
                            Write-Host $ssl                               
                        }
                    }
            }
    }elseif ($hostname -ne $null){
            foreach ($ssl in $usedssl) {
                 if ($ssl -ne $null -and $ssl.Contains(': ')){
                 $fqdn = $ssl.Split(':')[2]
                 $port = $ssl.Split(':')[3]
                        if ($port -ne 443){  
                            Write-Host $ssl
                        }           
                    }    
            } 
    }
}

function Change-SSLCERT {
    param(
        [parameter(position=0,mandatory=$true)]
        [ValidateSet('ips-energy','ips-cloud')]
        [string] $hostname,
        [parameter(position=1,mandatory=$true)]
        [ValidateScript({ if (Test-Path "Cert:\LocalMachine\My\$_") { $true } else { throw "Certificate $_ not found in Local Computer\Personal." } })]
        [ValidatePattern("^[0-9a-fA-F]{40}$")]
        [string] $thumbprint
    ) 
$logfile = "C:\ProgramData\IPS GmbH\logs\SSLCERT.log"
$kada = Get-Date
if (!(Test-Path $logfile -PathType leaf))
{ Write-Host "$logfile doesn't exist!"
   Add-Content $logfile $kada
   Add-Content $logfile "prvi put pokrenut..."
}      
$usedssl = netsh http show sslcert | findstr $hostname 
    if ($hostname -ne $null -and $hostname.Contains('ips-energy')){
    $stampaj = "$kada $hostname"
    Add-Content  $logfile $stampaj
            foreach ($ssl in $usedssl) {
                 if ($ssl -ne $null -and $ssl.Contains(': ')){
                 $fqdn = $ssl.Split(':')[2]
                 $port = $ssl.Split(':')[3]
                 $hostport =  $fqdn + ":" + $port
                        if ($port -ne 443){
                        $brisem = "Delete:" + $fqdn + ":" + $port
                        $hostport =  $fqdn + ":" + $port
                        Add-Content $logfile $brisem
                        Write-Host Brisem: netsh http delete sslcert hostnameport=$fqdn":"$port
                        Invoke-Expression "netsh http delete sslcert hostnameport=$hostport"
                        $dodajem = "netsh.exe http add sslcert hostnameport=" + $fqdn + ":" + $port + " certhash= " + $thumbprint + " appid=`"{00000000-0000-0000-0000-000000000000}`" certstorename=MY"
                        Write-Host Dodajem: netsh.exe http add sslcert hostnameport=$fqdn":"$port certhash= $thumbprint appid="{00000000-0000-0000-0000-000000000000}" certstorename=MY
                        Invoke-Expression "netsh http add sslcert hostnameport=$hostport certhash=$thumbprint appid=`"`{00000000-0000-0000-0000-000000000000`}`" certstorename=MY"
                        Add-Content $logfile $dodajem                                         
                        }
                  }
            }
    }elseif ($hostname -ne $null -and $hostname.Contains('ips-cloud')){
    $stampaj = "$kada $hostname"
    Add-Content  $logfile $stampaj
            foreach ($ssl in $usedssl) {
                 if ($ssl -ne $null -and $ssl.Contains(': ')){
                 $fqdn = $ssl.Split(':')[2]
                 $port = $ssl.Split(':')[3]
                 $hostport =  $fqdn + ":" + $port
                        if ($port -ne 443){
                        $brisem = "Brisem: " + $hostport
                        Add-Content $logfile $brisem
                        Write-Host Brisem: netsh http delete sslcert hostnameport=$fqdn":"$port
                        Invoke-Expression "netsh http delete sslcert hostnameport=$hostport"
                        $dodajem = "netsh.exe http add sslcert hostnameport=" + $fqdn + ":" + $port + " certhash= " + $thumbprint + " appid=`"{00000000-0000-0000-0000-000000000000}`" certstorename=MY"
                        Write-Host Dodajem: netsh.exe http add sslcert hostnameport=$fqdn":"$port certhash= $thumbprint appid="{00000000-0000-0000-0000-000000000000}" certstorename=MY
                        Invoke-Expression "netsh http add sslcert hostnameport=$hostport certhash=$thumbprint appid=`"`{00000000-0000-0000-0000-000000000000`}`" certstorename=MY"
                        Add-Content $logfile $dodajem      
                        }
                 }    
            } 
    }
}
