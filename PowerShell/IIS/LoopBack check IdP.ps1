# Sets DisableLoopbackCheck to 1 (needed when the IdP is opened on the server itself). Run as Administrator.
$registryPath = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
$propertyName = 'DisableLoopbackCheck'
$propertyValue = 1

$current = (Get-ItemProperty -Path $registryPath -Name $propertyName -ErrorAction SilentlyContinue).$propertyName

if ($current -eq $propertyValue) {
    Write-Output "Registry value '$propertyName' is already $propertyValue. Nothing to do."
    return
}

$currentText = if ($null -eq $current) { 'does not exist' } else { "is $current" }
Write-Output "Registry value '$propertyName' $currentText. Setting it to $propertyValue..."
try {
    New-ItemProperty -Path $registryPath -Name $propertyName -Value $propertyValue -PropertyType DWord -Force -ErrorAction Stop | Out-Null
    Write-Output "Registry value '$propertyName' set to $propertyValue."
}
catch {
    Write-Warning "Could not set '$propertyName': $($_.Exception.Message) Run this script as Administrator."
}
