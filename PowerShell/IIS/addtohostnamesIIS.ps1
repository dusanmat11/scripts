<#
.SYNOPSIS
    Changes the start of https hostnames in IIS (e.g. enx... -> enxu...).

.DESCRIPTION
    The new binding is added with the same certificate and SNI setting, and only
    then is the old one removed. Hostnames that already start with the new prefix
    are skipped, so the script can be run again safely.
    Without -Apply the script only shows what it would change.

.EXAMPLE
    .\addtohostnamesIIS.ps1            # preview only
    .\addtohostnamesIIS.ps1 -Apply     # make the changes

.NOTES
    Run as Administrator. To replace text elsewhere in the hostname, use
    changeinsiteofshostname.ps1.
#>
param(
    [string]$Prefix    = 'enx',
    [string]$NewPrefix = 'enxu',
    [switch]$Apply
)

Import-Module WebAdministration -ErrorAction Stop

$Changed = 0
$Failed  = @()

foreach ($Binding in @(Get-WebBinding -Protocol https)) {

    # bindingInformation = IP:Port:HostHeader (IP can be IPv6, so match from the end)
    if ($Binding.bindingInformation -notmatch '^(.*):(\d+):(.*)$') { continue }
    $IP      = $Matches[1]
    $Port    = $Matches[2]
    $OldHost = $Matches[3]

    if (-not $OldHost.StartsWith($Prefix, 'OrdinalIgnoreCase')) { continue }
    if ($NewPrefix.StartsWith($Prefix, 'OrdinalIgnoreCase') -and $OldHost.StartsWith($NewPrefix, 'OrdinalIgnoreCase')) {
        Write-Host "Skipping $OldHost (already starts with '$NewPrefix')"
        continue
    }

    $NewHost    = $NewPrefix + $OldHost.Substring($Prefix.Length)
    $SiteName   = ($Binding.ItemXPath -split "'")[1]
    $SslFlags   = [int]$Binding.sslFlags
    $Thumbprint = $Binding.certificateHash
    $Store      = if ($Binding.certificateStoreName) { $Binding.certificateStoreName } else { 'My' }

    Write-Host "[$SiteName] $OldHost -> $NewHost" -ForegroundColor Yellow
    if (-not $Apply) { continue }

    try {
        # Add the new binding first, so the site keeps working if something fails
        New-WebBinding -Name $SiteName -Protocol https -IPAddress $IP -Port $Port -HostHeader $NewHost -SslFlags $SslFlags -ErrorAction Stop

        if ($Thumbprint) {
            $NewBinding = Get-WebBinding -Name $SiteName -Protocol https -Port $Port -HostHeader $NewHost
            $NewBinding.AddSslCertificate($Thumbprint, $Store)
        } else {
            Write-Warning "$NewHost has no certificate (the old binding had none). Bind it manually."
        }

        Remove-WebBinding -Name $SiteName -Protocol https -BindingInformation "${IP}:${Port}:$OldHost" -ErrorAction Stop

        # Remove the old hostname's SNI certificate entry from HTTP.SYS
        if ($SslFlags -band 1) { netsh http delete sslcert "hostnameport=${OldHost}:$Port" | Out-Null }

        Write-Host "  -> changed" -ForegroundColor Green
        $Changed++
    }
    catch {
        Write-Warning "$OldHost failed: $($_.Exception.Message) - check both bindings in IIS Manager."
        $Failed += $OldHost
    }
}

if (-not $Apply) {
    Write-Host "Preview only. Run again with -Apply to make the changes." -ForegroundColor Yellow
} else {
    Write-Host "Changed $Changed binding(s), $($Failed.Count) failed."
    if ($Failed.Count -gt 0) { exit 1 }
}
