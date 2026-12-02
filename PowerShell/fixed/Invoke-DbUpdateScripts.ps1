# NOTES:
# Before running the script check:
# - v6.05.00 - Requires manual adjustments for script: 002, 003
#
# Runs all .sql files in this script's folder (and subfolders) against one database,
# in file name order. Already processed scripts are skipped (tracked per server + database).
# Stops at the first error.
#
# Usage:
#   Set ServerInstance and Database below, then run:
#   .\Invoke-DbUpdateScripts.ps1
#
#   (Optional) Override them from the command line:
#   .\Invoke-DbUpdateScripts.ps1 -ServerInstance "SERVER\INSTANCE" -Database "IpsSmartGridConfiguration"
#
#   (Optional) Use a SQL login instead of your Windows account.
#   The password is asked for when the script starts and is never saved:
#   .\Invoke-DbUpdateScripts.ps1 -Username "sql_login_name"

#--------------------------------------
# Script input - update before running
#--------------------------------------

param(
    [string]$ServerInstance = "RS-MATICD",
    [string]$Database = "IpsEnergy193_AVO",

    # SQL login name. Leave empty to use Windows authentication.
    [string]$Username = "",

    # Use when the SQL scripts contain $(...) text that is not a sqlcmd variable
    [switch]$DisableVariables
)

#--------------------------------------
# Script Configuration
#--------------------------------------

$SCRIPT_PATH = (Get-Variable MyInvocation).Value.MyCommand.Path
$SCRIPT_DIR = Split-Path -Parent $SCRIPT_PATH

$CONFIG = @{
    ServerInstance= $ServerInstance
    Database = $Database
    Authentication = $(if ($Username) { "SQL login ($Username)" } else { "Windows ($env:USERDOMAIN\$env:USERNAME)" })
}

# SQL login credential (filled in at startup when -Username is given)
$SqlCredential = $null

# Processed scripts are tracked per server + database
$targetName = ("{0}_{1}" -f $ServerInstance, $Database) -replace '[\\/:*?"<>|]', '_'

$LOCAL_FILES = @{
    LogFile= "$SCRIPT_DIR\_local\script.log"
    ErrorLogFile= "$SCRIPT_DIR\_local\error.log"
    ProcessedScriptsFile= "$SCRIPT_DIR\_local\processed_scripts_$targetName.log"
}

#--------------------------------------
# Functions
#--------------------------------------
function Write-Log {
    param (
        [string]$message,
        [string]$type = "INFO"
    )

    # log format
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "[$timestamp] [$type] $message"

    # write to the log file
    Add-Content -Path $LOCAL_FILES.LogFile -Value $logEntry

    # output to the console for real-time feedback
    switch ($type) {
        "ERROR" { Write-Host $logEntry -ForegroundColor Red }
        "FATAL" { Write-Host $logEntry -ForegroundColor Red }
        "SUCCESS" { Write-Host $logEntry -ForegroundColor Green }
        default { Write-Host $logEntry }
    }
}

function Test-SqlConnection {
    param (
        [string]$serverInstance,
        [string]$database
    )

    try {
        Write-Log "Test SQL connection for Server: '$serverInstance', Database: '$database'" "INFO"

        if ($SqlCredential) {
            # SQL login: password goes in as a SecureString, not in the connection string
            $connectionString = "Server=$serverInstance;Database=$database"
            $password = $SqlCredential.Password.Copy()
            $password.MakeReadOnly()
            $sqlCred = New-Object System.Data.SqlClient.SqlCredential($SqlCredential.UserName, $password)
            $connection = New-Object System.Data.SqlClient.SqlConnection($connectionString, $sqlCred)
        } else {
            $connectionString = "Server=$serverInstance;Database=$database;Integrated Security=True"
            $connection = New-Object System.Data.SqlClient.SqlConnection($connectionString)
        }
        $connection.Open()
        $connection.Close()
        $connection.Dispose()

        Write-Log "SQL connection is valid." "INFO"
        return $true
    } catch {
        Write-Log "Failed to connect to SQL Server: $($_.Exception.Message)" "ERROR"
        return $false
    }
}

function Write-ProcessedScriptLog {
    param (
        [string]$sqlFilePath
    )

    Add-Content -Path $LOCAL_FILES.ProcessedScriptsFile -Value $sqlFilePath
}

function ExecuteSqlScript {
    param (
        [string]$sqlFilePath
    )

    try {
        $startTime = Get-Date

        # execute sql command
        $sqlParams = @{
            InputFile      = $sqlFilePath
            ServerInstance = $CONFIG.ServerInstance
            Database       = $CONFIG.Database
            QueryTimeout   = 65535   # max (about 18 hours), so long scripts don't time out
            ErrorAction    = 'Stop'
        }
        # Newer SqlServer module encrypts by default; accept the server's own certificate
        if ((Get-Command Invoke-Sqlcmd).Parameters.ContainsKey('TrustServerCertificate')) {
            $sqlParams.TrustServerCertificate = $true
        }
        if ($DisableVariables) { $sqlParams.DisableVariables = $true }

        # SQL login instead of Windows authentication
        if ($SqlCredential) {
            if ((Get-Command Invoke-Sqlcmd).Parameters.ContainsKey('Credential')) {
                $sqlParams.Credential = $SqlCredential
            } else {
                # older module (SQLPS) only takes username/password
                $sqlParams.Username = $SqlCredential.UserName
                $sqlParams.Password = $SqlCredential.GetNetworkCredential().Password
            }
        }

        Invoke-Sqlcmd @sqlParams

        $endTime = Get-Date

        # calculate duration
        $duration = $endTime - $startTime

        Write-Log "Successfully executed $($sqlFilePath) in $($duration.TotalSeconds) seconds." "SUCCESS"

        # Log the full file path into the processed scripts file
        Write-ProcessedScriptLog -sqlFilePath $sqlFilePath
    }
    catch {
        # get error information
        $errorDetails = $_.Exception.Message
        $stackTraceException = $_.Exception.StackTrace

        # format error message
        $errorMessage = "Error executing $($sqlFilePath): $errorDetails"
        Write-Log $errorMessage "ERROR"

        # Log error
        $errorLogEntry = "[$(Get-Date)] [$($CONFIG.ServerInstance) / $($CONFIG.Database)] Error executing $($sqlFilePath): $errorDetails"
        $errorLogEntry += "`nStack Trace: $stackTraceException"
        Add-Content -Path $LOCAL_FILES.ErrorLogFile -Value $errorLogEntry

        Write-Log "Stopping script execution due to error in script $($sqlFilePath)." "FATAL"
        exit 1
    }
}

#--------------------------------------
# Main Script Execution
#--------------------------------------
$scriptStartTime = Get-Date

try {
    # check that Invoke-Sqlcmd is available (SqlServer module)
    if (-not (Get-Command Invoke-Sqlcmd -ErrorAction SilentlyContinue)) {
        Write-Host "[ERROR] Invoke-Sqlcmd not found. Install the SqlServer module: Install-Module SqlServer" -ForegroundColor Red
        exit 1
    }

    # SQL login: ask for the password (kept in memory only)
    if ($Username) {
        $SqlCredential = Get-Credential -UserName $Username -Message "Password for SQL login '$Username' on $ServerInstance"
        if (-not $SqlCredential) {
            Write-Host "[ERROR] No password entered. Exiting." -ForegroundColor Red
            exit 1
        }
    }

    # create local files if not exists
    $LOCAL_FILES.GetEnumerator() | ForEach-Object {
        if (-not (Test-Path $_.Value)) { New-Item -Path $_.Value -ItemType File -Force | Out-Null }
    }

    Write-Host "-------------------------------------"
    Write-Host "[INFO] *** Output Information ***"
    Write-Host "-------------------------------------"
    Write-Host "[INFO] Script                                  : $SCRIPT_PATH"
    Write-Host "[INFO] Working directory                       : $SCRIPT_DIR"
    # output configuration
    foreach ($key in $CONFIG.Keys) {
        Write-Host "[INFO] $($key.PadRight(40)): $($CONFIG[$key])"
    }
    # output local files
    foreach ($key in $LOCAL_FILES.Keys) {
        Write-Host "[INFO] $($key.PadRight(40)): $($LOCAL_FILES[$key])"
    }
    Write-Host "-------------------------------------"

    # test SQL Connection first
    if (-not (Test-SqlConnection -serverInstance $CONFIG.ServerInstance -database $CONFIG.Database)) {
        Write-Log "Invalid SQL connection. Exiting script." "ERROR"
        exit 1
    }

    # Prompt only once for confirmation on server/database
    $confirmation = Read-Host "Confirm running scripts on Server: '$($CONFIG.ServerInstance)', Database: '$($CONFIG.Database)' (Y/N)"
    if ($confirmation.ToUpper() -ne "Y") {
        Write-Log "User aborted script execution." "FATAL"
        exit 1
    }

    # Load processed scripts by full file path (lowercase, trimmed)
    $processedScripts = @()
    if (Test-Path $LOCAL_FILES.ProcessedScriptsFile) {
        $processedScripts = Get-Content $LOCAL_FILES.ProcessedScriptsFile | ForEach-Object { $_.Trim().ToLower() }
    }

    Write-Log "Processing all SQL files recursively under: $SCRIPT_DIR" "INFO"

    # Get all .sql files recursively in all subfolders
    # Sorted character by character (ordinal), so e.g. "v610.sql" runs before "v610_Master_Data.sql"
    $sqlFiles = [System.IO.FileInfo[]]@(Get-ChildItem -Path $SCRIPT_DIR -Filter "*.sql" -Recurse -File)
    [Array]::Sort($sqlFiles, [System.Comparison[System.IO.FileInfo]]{
        param($x, $y)
        [string]::CompareOrdinal($x.FullName.ToUpperInvariant(), $y.FullName.ToUpperInvariant())
    })

    foreach ($sqlFile in $sqlFiles) {
        $filePathLower = $sqlFile.FullName.Trim().ToLower()

        if ($processedScripts -contains $filePathLower) {
            Write-Log "Skipping already processed script: $($sqlFile.FullName)" "INFO"
            continue
        }

        Write-Log "Executing SQL script: $($sqlFile.FullName)" "INFO"
        ExecuteSqlScript -sqlFilePath $sqlFile.FullName
    }
}
catch
{
    $exception = $_.Exception
    Write-Host "-------------------------------------"
    Write-Log "Message               : $($exception.Message)" "ERROR"
    Write-Log "Type                  : $($exception.GetType().FullName)" "ERROR"
    Write-Log "StackTrace            : $($exception.StackTrace)" "ERROR"
}
finally
{
    $scriptEndTime = Get-Date
    $totalDuration = $scriptEndTime - $scriptStartTime
    Write-Host "-------------------------------------"
    Write-Log "Script execution completed." "INFO"
    Write-Log "Total execution time: $($totalDuration.TotalMinutes) minutes ($($totalDuration.TotalSeconds) seconds)" "INFO"
}