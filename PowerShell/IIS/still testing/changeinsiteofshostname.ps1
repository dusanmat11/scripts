<#
.SYNOPSIS
    Replaces part of the hostname in IIS site bindings (e.g. '-arm.' -> '-lan.').

.DESCRIPTION
    Scans all http/https bindings on all IIS sites and changes the hostname
    by replacing the -Find text with the -Replace text. Matching bindings are
    removed and recreated with the new hostname.

    For https bindings the SSL settings are kept:
      - the certificate is attached to the new binding again
      - the SNI setting (Require Server Name Indication) is kept
      - the old hostname's SNI certificate entry in HTTP.SYS is removed

    Without -Apply the script only shows what it would change.

.EXAMPLE
    # Preview only (nothing is changed)
    .\Update-IisHostHeaders.ps1 -Find "-arm." -Replace "-lan."

.EXAMPLE
    # Make the changes
    .\Update-IisHostHeaders.ps1 -Find "-arm." -Replace "-lan." -Apply

.NOTES
    - Run as Administrator.
    - Only http and https bindings that contain the -Find text are changed.
    - Matching is case-insensitive.
#>
param(
    [Parameter(Mandatory)][string]$Find,
    [Parameter(Mandatory)][string]$Replace,
    [switch]$Apply
)

Import-Module WebAdministration

$pattern  = [regex]::Escape($Find)
$changed  = 0
$failures = @()

foreach ($site in Get-ChildItem IIS:\Sites) {

    $bindings = @(Get-WebBinding -Name $site.Name | Where-Object { $_.protocol -in 'http', 'https' })

    foreach ($binding in $bindings) {

        # bindingInformation = IP:Port:HostHeader (IP can be IPv6, so match from the end)
        if ($binding.bindingInformation -notmatch '^(.*):(\d+):(.*)$') { continue }
        $ip         = $Matches[1]
        $port       = $Matches[2]
        $hostHeader = $Matches[3]

        if ($hostHeader -notmatch $pattern) { continue }

        $newHostHeader = $hostHeader -replace $pattern, $Replace
        $protocol      = $binding.protocol
        $sslFlags      = [int]$binding.sslFlags
        $certHash      = $binding.certificateHash
        $certStore     = if ($binding.certificateStoreName) { $binding.certificateStoreName } else { 'My' }

        Write-Host "[$($site.Name)] $protocol  $hostHeader -> $newHostHeader" -ForegroundColor Yellow

        if (-not $Apply) { continue }

        try {
            # Remove the old binding
            Remove-WebBinding -Name $site.Name -Protocol $protocol -BindingInformation "$($ip):$($port):$hostHeader" -ErrorAction Stop

            # Remove the old hostname's SNI certificate entry from HTTP.SYS
            if ($protocol -eq 'https' -and ($sslFlags -band 1)) {
                netsh.exe http delete sslcert hostnameport="$($hostHeader):$port" | Out-Null
            }

            # Add the new binding (keep the SNI setting)
            $params = @{
                Name        = $site.Name
                Protocol    = $protocol
                Port        = $port
                IPAddress   = $ip
                HostHeader  = $newHostHeader
                ErrorAction = 'Stop'
            }
            if ($protocol -eq 'https') { $params.SslFlags = $sslFlags }
            New-WebBinding @params

            # Attach the certificate again
            if ($protocol -eq 'https' -and $certHash) {
                $newBinding = Get-WebBinding -Name $site.Name -Protocol https -Port $port -HostHeader $newHostHeader
                $newBinding.AddSslCertificate($certHash, $certStore)
            }
            elseif ($protocol -eq 'https') {
                Write-Warning "[$($site.Name)] $newHostHeader has no certificate attached (the old binding had none). Bind it manually."
            }

            Write-Host "  -> changed" -ForegroundColor Green
            $changed++
        }
        catch {
            Write-Warning "[$($site.Name)] $hostHeader failed: $($_.Exception.Message)"
            $failures += "$($site.Name): $hostHeader"
        }
    }
}

Write-Host ""

if (-not $Apply) {
    Write-Host "Preview only. Run again with -Apply to make the changes." -ForegroundColor Yellow
}
elseif ($failures.Count -gt 0) {
    Write-Host "Changed $changed binding(s). Failed: $($failures -join ', ')" -ForegroundColor Red
}
else {
    Write-Host "Changed $changed binding(s)." -ForegroundColor Green
}