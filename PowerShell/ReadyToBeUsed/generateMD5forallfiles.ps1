$folder = "C:\Users\dusmat00\Downloads\_initial_installation_folder"
$log = "C:\Temp\MD5\ausnet_initial_installation.txt"

New-Item -ItemType Directory -Path (Split-Path $log) -Force | Out-Null
Clear-Content -Path $log -ErrorAction SilentlyContinue

Get-ChildItem -Path $folder -File -Recurse | ForEach-Object {
    $hash = Get-FileHash -Path $_.FullName -Algorithm MD5
    "{0} : {1}" -f $_.FullName, $hash.Hash | Out-File -FilePath $log -Append
}