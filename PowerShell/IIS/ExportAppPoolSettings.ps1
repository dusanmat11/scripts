# ===============================
# Export IIS Application Pool Settings
# ===============================
# Saves the main settings of ALL application pools, one JSON file per pool.
# Passwords are never exported. Run as Administrator.

Import-Module WebAdministration -ErrorAction Stop

# --- Configuration ---
# Folder where JSON files will be saved
$exportFolder = "C:\Temp\IIS_AppPools_Export"
if (-not (Test-Path $exportFolder)) { New-Item -Path $exportFolder -ItemType Directory | Out-Null }

$count = 0
foreach ($pool in Get-ChildItem IIS:\AppPools) {

    # Only the settings listed here are written, so the identity password can't end up in the file
    $settings = [ordered]@{
        name                  = $pool.Name
        state                 = "$($pool.state)"
        managedRuntimeVersion = "$($pool.managedRuntimeVersion)"
        managedPipelineMode   = "$($pool.managedPipelineMode)"
        enable32BitAppOnWin64 = $pool.enable32BitAppOnWin64
        autoStart             = $pool.autoStart
        startMode             = "$($pool.startMode)"
        queueLength           = $pool.queueLength
        processModel          = [ordered]@{
            identityType      = "$($pool.processModel.identityType)"
            userName          = "$($pool.processModel.userName)"
            loadUserProfile   = $pool.processModel.loadUserProfile
            idleTimeout       = "$($pool.processModel.idleTimeout)"
            idleTimeoutAction = "$($pool.processModel.idleTimeoutAction)"
            maxProcesses      = $pool.processModel.maxProcesses
            pingingEnabled    = $pool.processModel.pingingEnabled
            startupTimeLimit  = "$($pool.processModel.startupTimeLimit)"
            shutdownTimeLimit = "$($pool.processModel.shutdownTimeLimit)"
        }
        recycling             = [ordered]@{
            time                        = "$($pool.recycling.periodicRestart.time)"
            requests                    = $pool.recycling.periodicRestart.requests
            memory                      = $pool.recycling.periodicRestart.memory
            privateMemory               = $pool.recycling.periodicRestart.privateMemory
            schedule                    = @($pool.recycling.periodicRestart.schedule.Collection | Where-Object { $_ } | ForEach-Object { "$($_.value)" })
            disallowOverlappingRotation = $pool.recycling.disallowOverlappingRotation
        }
        failure               = [ordered]@{
            rapidFailProtection            = $pool.failure.rapidFailProtection
            rapidFailProtectionInterval    = "$($pool.failure.rapidFailProtectionInterval)"
            rapidFailProtectionMaxCrashes  = $pool.failure.rapidFailProtectionMaxCrashes
        }
        cpu                   = [ordered]@{
            limit         = $pool.cpu.limit
            action        = "$($pool.cpu.action)"
            resetInterval = "$($pool.cpu.resetInterval)"
        }
    }

    $fileName = Join-Path $exportFolder (($pool.Name -replace '[\\/:*?"<>|]', '_') + ".json")
    $settings | ConvertTo-Json -Depth 5 | Out-File -FilePath $fileName -Encoding UTF8
    Write-Host "Exported app pool '$($pool.Name)' to $fileName"
    $count++
}

Write-Host "Export completed: $count application pool(s)."
