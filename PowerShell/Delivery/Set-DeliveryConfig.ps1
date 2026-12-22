<#
.SYNOPSIS
    Fills hostnames, SQL Server name and database names into the config files of an IPS delivery.

.DESCRIPTION
    Reads one settings file per customer and writes filled copies of the config files to a new
    output folder, with the same folder structure. The delivery itself is never changed.

    Changed:     host part of active URLs, SQL Server name, database names, empty Luna URLs
                 and the empty Publisher authority.
    Not changed: ports and paths that are already there, scopes, client IDs, tenant IDs,
                 logins, passwords, secrets and commented-out lines.

    ConfigReport.csv in the output folder lists every field. Status:
      Changed         old and new value are shown
      Already correct the field already had the right value
      No value set    empty in the settings file, so the field was left as delivered
      Check by hand   the script does not fill this field, could not fill it, or does not know the file
      File not found  the delivery has no file for this rule
      Field not found the delivery no longer has this field: the script needs an update

    When a new delivery adds or renames fields, change the $rules list below.

.PARAMETER DeliveryPath
    Folder of the delivery.

.PARAMETER SettingsPath
    Settings file, see environment.example.psd1.

.PARAMETER OutputPath
    New folder for the filled configs. Default: the delivery folder name + "_configs".

.PARAMETER Preview
    Show what would change without writing anything.

.EXAMPLE
    .\Set-DeliveryConfig.ps1 -DeliveryPath C:\Temp\Delivery -SettingsPath .\environment.customer.psd1 -Preview

.EXAMPLE
    .\Set-DeliveryConfig.ps1 -DeliveryPath C:\Temp\Delivery -SettingsPath .\environment.customer.psd1
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$DeliveryPath,
    [Parameter(Mandatory)][string]$SettingsPath,
    [string]$OutputPath,
    [switch]$Preview
)

$ErrorActionPreference = 'Stop'

# ---------------------------------------------------------------- rules
# File pattern (first match wins) and what goes into each field:
#   host:X        replace the host in the existing URL with Hosts.X
#   host:X|rest   same, and if the field is empty write https://<X><rest>
#   sql:X         connection string: SQL Server name and Databases.X
#   sql:          connection string: SQL Server name only
#   db:X          field that holds just a database name
$webApi = @{
    serviceEndpoint            = 'host:Services'
    identityServerBaseAddress  = 'host:Idp|/'
    servicesDbConnectionString = 'sql:Services'
    energyDbConnectionString   = 'sql:Energy'
    cacheDbConnectionString    = 'sql:Cache'
}

$rules = @(
    @{ File = '*IdentityProvider*\appsettings.json'; Fields = @{
        'ConnectionStrings.DefaultConnection' = 'sql:Idp' } }
    @{ File = '*SecurityAdmin*\appsettings.json'; Fields = @{
        'ConnectionStrings.DefaultConnection' = 'sql:Idp' } }
    @{ File = '*IpsAnalysis.WebApi.service.instances.config'; Fields = $webApi + @{
        sgdiDbConnectionString              = 'sql:Sgdi'
        sgdiConfigurationDbConnectionString = 'sql:SgdiConfig' } }
    @{ File = '*.service.instances.config'; Fields = $webApi }
    @{ File = '*IpsMRI.WebApi.appsettings.json'; Fields = @{
        'Instances..ServiceEndpoint'                       = 'host:Services'
        'Instances..IdentityProvider.Url'                  = 'host:Idp'
        'Instances..ConnectionStrings.IpsEnergyDb'         = 'sql:Energy'
        'Instances..ConnectionStrings.IpsEnergyCacheDb'    = 'sql:Cache'
        'Instances..ConnectionStrings.IpsEnergyServicesDb' = 'sql:Services' } }
    @{ File = '*Luna*\config\config.js'; Fields = @{
        REACT_APP_URL                   = 'host:Luna|'
        REACT_APP_AUTHORITY             = 'host:Idp|/'
        REACT_APP_ODATA_API_URL         = 'host:Services|:7762/IpsEnergy/'
        REACT_APP_ODATA_API_ROOT_URL    = 'host:Services|:7762/mgmt'
        REACT_APP_NIOM_API_URL          = 'host:Services|:7777/niom/'
        REACT_APP_NIOM_API_ROOT_URL     = 'host:Services|:7777/mgmt'
        REACT_APP_OMS_API_URL           = 'host:Services|:7779/oms/'
        REACT_APP_OMS_API_ROOT_URL      = 'host:Services|:7779/mgmt'
        REACT_APP_MRI_API_URL           = 'host:Services|:7778/mri/'
        REACT_APP_MRI_API_ROOT_URL      = 'host:Services|:7778/mgmt'
        REACT_APP_NMM_API_URL           = 'host:Services|:7770/nmm/'
        REACT_APP_NMM_API_ROOT_URL      = 'host:Services|:7770/mgmt'
        REACT_APP_LAM_API_URL           = 'host:Services|:7781/lam/'
        REACT_APP_LAM_API_ROOT_URL      = 'host:Services|:7781/mgmt'
        REACT_APP_DAS_API_URL           = 'host:Services|:7790/das/'
        REACT_APP_SMARTGRID_API_URL     = 'host:SgdiService|/SmartGridDIWebService.svc'
        REACT_APP_SCH_API_URL           = 'host:Scheduler|/'
        REACT_APP_SCHEDULER_LINK        = 'host:Scheduler|/'
        REACT_APP_AIP_APM_URL           = 'host:MobApi|/aip/odata/'
        REACT_APP_AIP_URL               = 'host:Aip|/'
        REACT_APP_CORT_URL              = 'host:Cort|/'
        REACT_APP_MOB_APP_URL           = 'host:MobApp|/'
        REACT_APP_SA_URL                = 'host:SecurityAdmin|/'
        REACT_APP_PUBLISHER_LINK        = 'host:Publisher|/'
        REACT_APP_CIM_URL               = 'host:CimOms|'
        REACT_APP_INTEGRATION_API       = 'host:Integration|/'
        REACT_APP_IPS2_DEV_API_ROOT_URL = 'host:Luna|/luna_api/api/' } }
    @{ File = '*AIP Client*\config.js'; Fields = @{
        IPS_AIP_APP_URL               = 'host:Aip'
        IPS_AIP_AUTHORITY             = 'host:Idp'
        IPS_PROXY_URL                 = 'host:MobApi'
        IPS_ENERGY_2_URL              = 'host:Luna'
        IPS_PUBLISHER_IFRAME_BASE_URL = 'host:Publisher'
        IPS_SGDI_WEB_URL              = 'host:SgdiWeb'
        IPS_SCHEDULER_URL             = 'host:Scheduler'
        IPS_CORT_URL                  = 'host:Cort' } }
    @{ File = '*AIP API*\appsettings.json'; Fields = @{
        'ConnectionStrings.DefaultConnection' = 'sql:Energy'
        'CacheDB'                             = 'db:Cache'
        'IpsEnergyDB'                         = 'db:Energy'
        'IdentityProvider.Url'                = 'host:Idp'
        'IpsAuthorizationServer.Url'          = 'host:AuthServer' } }
    @{ File = '*MobApp\*\build\config.js'; Fields = @{
        IPS_MOBAPPS_WEB_APP_URL   = 'host:MobApp'
        IPS_MOBAPPS_WEB_AUTHORITY = 'host:Idp'
        IPS_MOBAPPS_WEB_SDS_URL   = 'host:ServiceDiscovery'
        IPS_ENERGY_2_URL          = 'host:Luna' } }
    @{ File = '*AggregatorApi*\appsettings.json'; Fields = @{
        'Connectors[odata].Url'                         = 'host:Services'
        'Connectors[odata_de].Url'                      = 'host:Services'
        'Connectors[mri].Url'                           = 'host:Services'
        'Connectors[mxm].Url'                           = 'host:Services'
        'Connectors[oms].Url'                           = 'host:Services'
        'Connectors[das].Url'                           = 'host:Services'
        'Connectors[sgdi].Url'                          = 'host:SgdiService'
        'Connectors[cort].Url'                          = 'host:CortApi'
        'Connectors[aip].Url'                           = 'host:AipApi'
        'Connectors[rcm].Url'                           = 'host:Luna'
        'Clients[GO TO MOBAPP].Url'                     = 'host:MobApp'
        'IdentityProvider.Url'                          = 'host:Idp'
        'ConnectionStrings.IpsEnergyDb'                 = 'sql:Energy'
        'ConnectionStrings.IpsSmartGridDb'              = 'sql:Sgdi'
        'ConnectionStrings.IpsSmartGridConfigurationDb' = 'sql:SgdiConfig' } }
    @{ File = '*Scheduler\*\config.js'; Fields = @{
        IPS_SCHEDULER_APP_URL         = 'host:Scheduler'
        IPS_SCHEDULER_AUTHORITY       = 'host:Idp'
        IPS_PROXY_URL                 = 'host:MobApi'
        IPS_ENERGY_2_URL              = 'host:Luna'
        IPS_PUBLISHER_IFRAME_BASE_URL = 'host:Publisher' } }
    # It is not clear which database ExtraReportConnectionString needs, so only the server is set.
    @{ File = '*Publisher\*\appsettings.json'; Fields = @{
        'ConnectionStrings.IpsEnergyEntities'           = 'sql:Energy'
        'ConnectionStrings.IpsSmartGridConfiguration'   = 'sql:SgdiConfig'
        'ConnectionStrings.IpsSmartGridDI'              = 'sql:Sgdi'
        'ConnectionStrings.cacheDbConnectionString'     = 'sql:Cache'
        'ConnectionStrings.ExtraReportConnectionString' = 'sql:'
        'OpenIdConnect.Authority'                       = 'host:Idp|' } }
    @{ File = '*CimOms*\appsettings*.json'; Fields = @{
        'Auth.Authority'              = 'host:Idp'
        'Auth.ClientDomain'           = 'host:CimOms'
        'Integrations.Apis.NmmWebApi' = 'host:Services'
        'Integrations.Apis.OmsWebApi' = 'host:Services'
        'Integrations.LunaDomain'     = 'host:Luna' } }
    @{ File = '*SGDI-WEB\*\config.js'; Fields = @{
        APP_URL                       = 'host:SgdiWeb'
        IPS_AUTHORITY                 = 'host:Idp'
        IPS_PROXY_URL                 = 'host:MobApi'
        IPS_PUBLISHER_IFRAME_BASE_URL = 'host:Publisher' } }
    @{ File = '*Ips Cort\appsettings.json'; Fields = @{
        'ConnectionStrings.DefaultConnection' = 'sql:Cort'
        'IdentityProvider.Url'                = 'host:Idp' } }
    @{ File = '*Ips Geam Api\Web.config'; Fields = @{
        CorsOrigins                       = 'host:GeamApp'
        IdentityServerBaseAddress         = 'host:Idp'
        IpsEnergyEntities                 = 'sql:Energy'
        IpsSmartGridDIEntities            = 'sql:Sgdi'
        IpsSmartGridConfigurationEntities = 'sql:SgdiConfig' } }
    @{ File = '*Ips Geam Client\config.js'; Fields = @{
        API_URL       = 'host:GeamApi'
        LUNA_APP_URL  = 'host:Luna'
        ANALYTIC_URL  = 'host:Publisher'
        APP_URL       = 'host:GeamApp'
        APP_CORS_URL  = 'host:GeamApp'
        APP_AUTHORITY = 'host:Idp'
        CIM_OMS_URL   = 'host:CimOms' } }
    @{ File = '*Ips Geam Water Client\config.js'; Fields = @{
        API_URL       = 'host:GeamApi'
        LUNA_APP_URL  = 'host:Luna'
        ANALYTIC_URL  = 'host:Publisher'
        APP_URL       = 'host:GeamWaterApp'
        APP_CORS_URL  = 'host:GeamWaterApp'
        APP_AUTHORITY = 'host:Idp'
        CIM_OMS_URL   = 'host:CimOms' } }
    @{ File = '*Ips ServiceDiscovery\appsettings.json'; Fields = @{
        'Environments[0].ApiUrl'           = 'host:MobApi'
        'Environments[0].IdentityProvider' = 'host:Idp'
        'Environments[0].LunaUrl'          = 'host:Luna' } }
    @{ File = '*Ips SGDIWeb Service\Web.config'; Fields = @{
        IpsSmartGridConfigurationEntities = 'sql:SgdiConfig'
        IpsSmartGridDIEntities            = 'sql:Sgdi'
        EllipseSQLConnection              = 'sql:Sgdi' } }
)

# ---------------------------------------------------------------- reading fields
# Each reader returns the active (not commented-out) text values with their position in the file.

function New-Field($Name, $Start, $Value) {
    [pscustomobject]@{ Name = $Name; Start = $Start; Value = $Value }
}

function Get-JsField([string]$Text) {
    foreach ($m in [regex]::Matches($Text, '(?m)^[ \t]*const\s+(\w+)\s*=\s*([''"])(.*?)\2')) {
        New-Field $m.Groups[1].Value $m.Groups[3].Index $m.Groups[3].Value
    }
}

function Get-XmlField([string]$Text) {
    # Blank out comments but keep the positions
    $clean = [regex]::Replace($Text, '<!--[\s\S]*?-->', { param($c) ' ' * $c.Length })
    foreach ($m in [regex]::Matches($clean, '<add\s+(?:key|name)="([^"]*)"\s+(?:value|connectionString)="([^"]*)"')) {
        New-Field $m.Groups[1].Value $m.Groups[2].Index $m.Groups[2].Value
    }
    foreach ($tag in [regex]::Matches($clean, '<(?:namedInstance|endpoint)\s[^>]*>')) {
        foreach ($m in [regex]::Matches($tag.Value, '([\w.]+)="([^"]*)"')) {
            New-Field $m.Groups[1].Value ($tag.Index + $m.Groups[2].Index) $m.Groups[2].Value
        }
    }
}

function Get-JsonField([string]$Text) {
    # Small reader instead of ConvertFrom-Json, because these files contain comments that must stay
    $fields = New-Object System.Collections.ArrayList
    $stack = New-Object System.Collections.Stack
    $names = @{}
    $pattern = '//[^\n]*|/\*[\s\S]*?\*/|"(?:\\.|[^"\\])*"|[{}\[\],:]'
    foreach ($t in [regex]::Matches($Text, $pattern)) {
        if ($t.Value[0] -eq '/') { continue }
        $top = if ($stack.Count) { $stack.Peek() } else { $null }
        $path = ''
        if ($top) {
            if ($top.IsArray) { $path = "$($top.Path)[$($top.Index)]" }
            elseif ($top.Path) { $path = "$($top.Path).$($top.Key)" }
            else { $path = $top.Key }
        }
        switch ($t.Value) {
            '{' { $stack.Push(@{ IsArray = $false; Path = $path; Key = $null; WantKey = $true }); break }
            '[' { $stack.Push(@{ IsArray = $true; Path = $path; Index = 0 }); break }
            { $_ -in '}', ']' } { [void]$stack.Pop(); break }
            ',' { if ($top.IsArray) { $top.Index++ } else { $top.WantKey = $true }; break }
            ':' { $top.WantKey = $false; break }
            default {
                $value = $t.Value.Substring(1, $t.Length - 2)
                if (-not $top.IsArray -and $top.WantKey) { $top.Key = $value; break }
                [void]$fields.Add((New-Field $path ($t.Index + 1) $value))
                if ($path -match '^(.*)\[\d+\]\.Name$') { $names[$path -replace '\.Name$'] = "$($Matches[1])[$value]" }
            }
        }
    }
    # Connectors[0].Url -> Connectors[odata].Url
    foreach ($f in $fields) {
        if ($f.Name -match '^(.*\[\d+\])\.' -and $names.ContainsKey($Matches[1])) {
            $f.Name = $names[$Matches[1]] + $f.Name.Substring($Matches[1].Length)
        }
        $f
    }
}

function Get-ConfigField([string]$Path, [string]$Text) {
    switch ([IO.Path]::GetExtension($Path)) {
        '.js'     { Get-JsField $Text }
        '.json'   { Get-JsonField $Text }
        '.config' { Get-XmlField $Text }
    }
}

# ---------------------------------------------------------------- new values

function Set-UrlHost([string]$Url, [string]$HostName) {
    if ($Url -notmatch '^(https?)://(?:https?://)*([^/:]+)(:\d+)?(.*)$') { return $Url }
    $scheme, $old, $port, $rest = $Matches[1], $Matches[2], $Matches[3], $Matches[4]
    if ($old -eq '+') { return $Url }
    if ($old -in 'localhost', '127.0.0.1') { $scheme = 'https'; $port = '' }   # developer default
    "${scheme}://$HostName$port$rest"
}

function Set-SqlPart([string]$ConnectionString, [string]$Keyword, [string]$NewValue) {
    $m = [regex]::Match($ConnectionString, "(?i)(?<=^|;)\s*(?:$Keyword)\s*=\s*'?([^;'&]*)")
    if (-not $m.Success) { return $ConnectionString }
    $g = $m.Groups[1]
    $ConnectionString.Remove($g.Index, $g.Length).Insert($g.Index, $NewValue)
}

$serverWords = 'server|data source'
$databaseWords = 'database|initial catalog'

function Get-SqlSummary([string]$ConnectionString) {
    $parts = foreach ($words in $serverWords, $databaseWords) {
        [regex]::Match($ConnectionString, "(?i)(?<=^|;)\s*(?:$words)\s*=\s*'?([^;'&]*)").Groups[1].Value
    }
    "Server=$($parts[0]); Database=$($parts[1])"
}

function Hide-Secret([string]$Value) {
    $Value -replace '(?i)\b(password|pwd|code|key|sig|token|secret)(\s*=\s*)[^;&"]+', '$1$2***'
}

# ---------------------------------------------------------------- settings

$DeliveryPath = (Resolve-Path -LiteralPath $DeliveryPath).ProviderPath.TrimEnd('\')
$settings = Import-PowerShellDataFile -LiteralPath (Resolve-Path -LiteralPath $SettingsPath).ProviderPath
if (-not $OutputPath) { $OutputPath = "${DeliveryPath}_configs" }
$OutputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath).TrimEnd('\')

$usedHosts = @(); $usedDbs = @()
foreach ($action in $rules.Fields.Values) {
    if ($action -match '^host:(\w+)') { $usedHosts += $Matches[1] }
    if ($action -match '^(?:sql|db):(\w+)') { $usedDbs += $Matches[1] }
}
$problems = @()
foreach ($k in $settings.Hosts.Keys) {
    if ($k -notin $usedHosts) { $problems += "Hosts.$k is not a known name" }
    if ($settings.Hosts[$k] -and $settings.Hosts[$k] -notmatch '^[A-Za-z0-9.-]+$') {
        $problems += "Hosts.$k = '$($settings.Hosts[$k])': only the hostname, without https://, port or path"
    }
}
foreach ($k in $settings.Databases.Keys) {
    if ($k -notin $usedDbs) { $problems += "Databases.$k is not a known name" }
    if ($settings.Databases[$k] -and $settings.Databases[$k] -notmatch '^[\w.\- ]+$') { $problems += "Databases.$k has characters that are not allowed" }
}
if ($settings.SqlServer -and $settings.SqlServer -notmatch '^[A-Za-z0-9_.\\,-]+$') { $problems += 'SqlServer has characters that are not allowed' }
if ($problems) { throw "Please fix the settings file:`n  " + ($problems -join "`n  ") }

if (-not $Preview) {
    if ("$OutputPath\".StartsWith("$DeliveryPath\", [StringComparison]::OrdinalIgnoreCase)) {
        throw 'The output folder must be outside the delivery folder.'
    }
    if ((Test-Path -LiteralPath $OutputPath) -and (Get-ChildItem -LiteralPath $OutputPath -Force | Select-Object -First 1)) {
        throw "The output folder is not empty: $OutputPath. Use another -OutputPath, so files you edited by hand are not overwritten."
    }
}

# ---------------------------------------------------------------- run

$report = New-Object System.Collections.ArrayList
function Add-Row($File, $Field, $Status, $Old, $New) {
    [void]$report.Add([pscustomobject]@{ Status = $Status; File = $File; Field = $Field; Old = $Old; New = $New })
}

# One byte = one character, so everything we do not touch is written back exactly as it was
$latin1 = [Text.Encoding]::GetEncoding(28591)
$ignoredUrls = 'schemas\.|www\.w3\.org|go\.microsoft\.com'
$files = Get-ChildItem -LiteralPath $DeliveryPath -Recurse -File |
    Where-Object { $_.Name -eq 'config.js' -or $_.Name -like '*appsettings*.json' -or $_.Extension -eq '.config' }
$matched = @{}
$written = 0

foreach ($file in $files) {
    $relative = $file.FullName.Substring($DeliveryPath.Length + 1)
    $rule = $rules | Where-Object { "\$relative" -like $_.File } | Select-Object -First 1
    $text = $latin1.GetString([IO.File]::ReadAllBytes($file.FullName))

    if (-not $rule) {
        $urls = [regex]::Matches($text, 'https?://[\w.-]+') | Where-Object { $_.Value -notmatch $ignoredUrls }
        if ($relative -notlike '*\bin\*' -and ($urls -or $text -match '(?i)(data source|server)\s*=\s*[\w.]')) {
            Add-Row $relative '(whole file)' 'Check by hand' 'File is not known to the script' ''
        }
        continue
    }
    $matched[$rule.File] = $true
    $fields = @(Get-ConfigField $file.FullName $text)

    foreach ($name in $rule.Fields.Keys) {
        if ($name -notin $fields.Name) { Add-Row $relative $name 'Field not found' '' '' }
    }

    # From the end of the file to the start, so earlier positions stay valid
    foreach ($f in ($fields | Sort-Object Start -Descending)) {
        $action = $rule.Fields[$f.Name]
        if ($null -eq $action) {
            $isUrl = $f.Value -match 'https?://' -and $f.Value -notmatch $ignoredUrls
            $isEmptyUrl = $f.Value -eq '' -and $f.Name -match '(url|link|authority|_api|server)$'
            if ($isUrl -or $isEmptyUrl) { Add-Row $relative $f.Name 'Check by hand' (Hide-Secret $f.Value) '' }
            continue
        }

        $kind, $key = $action -split ':', 2
        $new = $f.Value
        $missing = $false
        if ($kind -eq 'host') {
            $key, $rest = $key -split '\|', 2
            $hostName = $settings.Hosts[$key]
            if (-not $hostName) { $missing = $true }
            elseif ($f.Value) { $new = Set-UrlHost $f.Value $hostName }
            elseif ($null -ne $rest) { $new = "https://$hostName$rest" }
        }
        elseif ($kind -eq 'db') {
            if ($settings.Databases[$key]) { $new = "[$($settings.Databases[$key])]" } else { $missing = $true }
        }
        else {
            if ($settings.SqlServer) {
                $server = $settings.SqlServer
                if ($file.Extension -eq '.json') { $server = $server.Replace('\', '\\') }
                $new = Set-SqlPart $new $serverWords $server
            } else { $missing = $true }
            if ($key -and $settings.Databases[$key]) { $new = Set-SqlPart $new $databaseWords $settings.Databases[$key] }
            else { $missing = $true }
        }

        $old = $f.Value
        if ($new -cne $old) { $text = $text.Remove($f.Start, $old.Length).Insert($f.Start, $new) }
        $showOld, $showNew = if ($kind -eq 'sql') { (Get-SqlSummary $old), (Get-SqlSummary $new) } else { $old, $new }
        if ($new -cne $old) { Add-Row $relative $f.Name 'Changed' $showOld $showNew }
        if ($missing) { Add-Row $relative $f.Name 'No value set' $showNew '' }
        elseif ($new -ceq $old) {
            # Unchanged is only correct if our value is really in there (not e.g. empty or http://+:7790/)
            $isCorrect = switch ($kind) {
                'host' { $new -match ('//' + [regex]::Escape($hostName) + '([:/]|$)') }
                'sql'  { $showNew -eq "Server=$server; Database=$($settings.Databases[$key])" }
                'db'   { $true }
            }
            $status = if ($isCorrect) { 'Already correct' } else { 'Check by hand' }
            Add-Row $relative $f.Name $status $showOld ''
        }
    }

    if (-not $Preview) {
        $target = Join-Path $OutputPath $relative
        [void][IO.Directory]::CreateDirectory((Split-Path $target))
        [IO.File]::WriteAllBytes($target, $latin1.GetBytes($text))
        $written++
    }
}

foreach ($rule in $rules) {
    if (-not $matched[$rule.File]) { Add-Row $rule.File '(whole file)' 'File not found' 'Not in this delivery' '' }
}

# ---------------------------------------------------------------- report

$sorted = $report | Sort-Object File, Status, Field
foreach ($group in ($sorted | Group-Object File)) {
    Write-Host "`n$($group.Name)" -ForegroundColor Cyan
    foreach ($r in $group.Group) {
        $color = switch ($r.Status) { 'Changed' { 'Green' } 'Already correct' { 'Gray' } default { 'Yellow' } }
        $line = "  {0,-15} {1}: {2}" -f $r.Status, $r.Field, $r.Old
        if ($r.Status -eq 'Changed') { $line += " -> $($r.New)" }
        Write-Host $line -ForegroundColor $color
    }
}
Write-Host ''
$report | Group-Object Status | Sort-Object Name | ForEach-Object { Write-Host ("{0,-16} {1}" -f $_.Name, $_.Count) }

if ($Preview) {
    Write-Host "`nPreview only: nothing was written." -ForegroundColor Yellow
} else {
    $csv = Join-Path $OutputPath 'ConfigReport.csv'
    [void][IO.Directory]::CreateDirectory($OutputPath)
    $sorted | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
    Write-Host "`n$written config files written to $OutputPath"
    Write-Host "Report: $csv"
}
