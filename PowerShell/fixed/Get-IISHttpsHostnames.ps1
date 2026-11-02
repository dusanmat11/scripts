#Just Pull DNS-es https ONLY

Import-Module WebAdministration

Get-WebBinding | ForEach-Object {
    $parts = $_.bindingInformation -split ':'

    if ($_.protocol -eq 'https' -and $parts.Count -ge 3 -and $parts[2] -ne '') {
        $hostname = $parts[2]
        Write-Output $hostname
    }
} | Sort-Object -Unique
