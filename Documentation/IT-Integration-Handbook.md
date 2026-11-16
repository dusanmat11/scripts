# IT Integration Handbook

> **Status:** Draft — work in progress. Sections marked **TODO** are still to be completed.

| Version | Date       | Author | Changes |
|---------|------------|--------|---------|
| 0.1     | 2026-10-19 | DM     | Initial draft (Initial Environment Deployment Procedure) |
| 0.2     | 2026-10-22 | DM     | Restructured as IT Integration Handbook; added IIS install, IdP scripts, synonyms, certificate import |

---

## 1. Overview

This handbook collects the procedures and scripts used for integration and deployment work in one place: servers, databases, certificates, IAM, services, applications and configuration.

### 1.1 First environment deployment — checklist

Order to follow when deploying a new (empty) environment:

1. [ ] Prerequisites installed by IT — [2.1](#21-prerequisites-handled-by-it)
2. [ ] IIS installed (if not done by IT) — [2.2](#22-iis-installation-if-not-installed-by-it)
3. [ ] Databases restored / attached, security, synonyms, IdP scripts — [3](#3-databases)
4. [ ] .NET Hosting Bundles + IIS URL Rewrite — [2.3](#23-net-hosting-bundles--iis-url-rewrite)
5. [ ] SSL certificate imported (before IAM) — [4.1](#41-certificate-import-provided-by-it)
6. [ ] IAM — [5](#5-iam-identity-provider)
7. [ ] Services — [6](#6-services)
8. [ ] Applications — [7](#7-applications)
9. [ ] Config find & replace (if needed) — [8](#8-configuration--find--replace-in-config-files)
10. [ ] Final check — server info — [9](#9-final-check--server-info)

---

## 2. Server

### 2.1 Prerequisites (handled by IT)

- [ ] IIS
- [ ] SQL Server
  - **Development environment:** SQL Server Developer Edition (free)
  - **Production environment:** licensed (paid) SQL Server edition — Standard or Enterprise, depending on the environment
- [ ] SQL Server Management Studio (SSMS)

### 2.2 IIS installation (if not installed by IT)

If IIS was not installed by IT, install it with the IIS install script (see [Appendix A](#appendix-a--iis-install-script)). Run PowerShell as Administrator and use the part that matches the operating system:

- **Windows Server 2012 / 2016 / 2019:** `Add-WindowsFeature` section
- **Windows 10 / 11:** `Enable-WindowsOptionalFeature` section

The script installs the IIS Web Server with Common HTTP Features, Health and Diagnostics, Performance, Security, Application Development, Management Tools, .NET Framework features and WCF Services, and leaves out WebDAV Publishing, IP Security, Server Side Includes, WebSockets, Non-HTTP Activation and MSMQ Activation.

### 2.3 .NET Hosting Bundles + IIS URL Rewrite

**Script:** .NET install script (see [Appendix B](#appendix-b--net-hosting-bundle--url-rewrite-install-script))

**What it does:**

- Installs the **.NET 8, .NET 9 and .NET 10 Hosting Bundles** and **IIS URL Rewrite 2.1**
- Skips anything already installed, updates older Hosting Bundle versions, and repairs the ASP.NET Core Module if it is missing
- Restarts IIS at the end if anything was installed, and reports if a reboot is required

**Requirements:**

- Run as Administrator (Windows PowerShell 5.1 or PowerShell 7)
- IIS must already be installed
- Internet access

**Updating to newer .NET patches:** change only `Version`, `Url` and `File` in the `$Packages` section of the script.

### 2.4 Check which domain the server is joined to

```powershell
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
```

If `PartOfDomain` is `False` (or Domain shows `WORKGROUP`), the server is not domain-joined.

### 2.5 IIS — change hostnames in site bindings

**Script:** `Update-IisHostHeaders.ps1` (see [Appendix C](#appendix-c--update-iishostheadersps1))

Used when hostnames change inside an environment, e.g. `-arm.` → `-lan.`. It goes through all http/https bindings on all IIS sites and replaces part of the hostname.

```powershell
# 1. Preview only — nothing is changed
.\Update-IisHostHeaders.ps1 -Find "-arm." -Replace "-lan."

# 2. Apply the changes
.\Update-IisHostHeaders.ps1 -Find "-arm." -Replace "-lan." -Apply
```

- Run as Administrator.
- For https bindings it keeps the certificate and the SNI setting, and removes the old hostname's SNI certificate entry.
- Only the IIS bindings are changed — hostnames inside config files are a separate step (see the find & replace script).

---

## 3. Databases

### 3.1 Databases in scope

| Database                  | Default method       |
|---------------------------|----------------------|
| IpsCort                   | Restore from `.bak`  |
| IpsEnergy193              | Restore from `.bak`  |
| IpsEnergyCache            | Attach `.mdf` + `.ldf` |
| IpsEnergyServices         | Attach `.mdf` + `.ldf` |
| IpsIdentityProvider       | Restore from `.bak`  |
| IpsSmartGridConfiguration | Restore from `.bak`  |
| IpsSmartGridDI            | Restore from `.bak`  |

> Databases are restored from `.bak` by default, unless the delivery states otherwise.

### 3.2 Restore / attach

- **Restore (`.bak`):** SSMS → right-click **Databases** → **Restore Database…** → select the backup file.
- **Attach (`.mdf` + `.ldf`):** SSMS → right-click **Databases** → **Attach…** → add the `.mdf` file (the `.ldf` is picked up with it).

### 3.3 Security (done manually in SSMS)

- Create the required users and user groups and grant them **`db_owner`** on the databases.
- **If the application server is on a separate machine:** add its computer account as a login on SQL Server:
  - Login name: `DOMAIN\APPSERVERHOSTNAME$` (the `$` marks a computer account)
  - If the server is on our network, the computer account is given the **`sysadmin`** server role.

> **Note:** `sysadmin` gives the application server full control over the whole SQL Server instance. If the applications work with `db_owner` on the seven databases, that is the more restrictive option.

### 3.4 Synonyms (IpsEnergy193 and IpsSmartGridDI)

**IpsEnergy193** and **IpsSmartGridDI** contain synonyms that reference other databases by name. After the restore, the synonyms must be recreated so they point to the correct database names in the new environment.

- **IpsEnergy193:** synonyms usually point to **IpsSmartGridDI**.
- **IpsSmartGridDI:** synonyms can point to several (or all) of the other databases.

This is done **manually in SSMS**, because the synonyms can differ from one environment to another.

**Check query (read-only):** run it in IpsEnergy193 and in IpsSmartGridDI to list every synonym, what it points to, and whether the target database exists on this server. Anything marked `MISSING` still points to an old database name and needs to be recreated. Run it again afterwards to confirm everything shows `OK`.

```sql
SELECT
    SCHEMA_NAME(schema_id)            AS SynonymSchema,
    name                              AS SynonymName,
    base_object_name                  AS PointsTo,
    PARSENAME(base_object_name, 3)    AS TargetDatabase,
    CASE WHEN DB_ID(PARSENAME(base_object_name, 3)) IS NULL
         THEN 'MISSING' ELSE 'OK' END AS TargetStatus
FROM sys.synonyms
ORDER BY TargetStatus, TargetDatabase, SynonymName;
```

### 3.5 IpsIdentityProvider — post-restore scripts

After **IpsIdentityProvider** is restored, run these two scripts against it in SSMS, in this order.

#### 3.5.1 Settings defaults

**Script:** Settings defaults script (see [Appendix D](#appendix-d--ipsidentityprovider-settings-defaults-script))

- Fills the `dbo.Settings` table with the default settings for IdP, Security Admin, email, password/lockout rules and LDAP.
- Missing settings are **added**.
- Existing settings are **not changed** (the update part of the `MERGE` is commented out).
- Settings that are not in the script's list are **deleted**.

Before running, review the values in the `SELECT` part and adjust them for the environment where needed, mainly:

- `IdpConfiguration:URL` (default `https://localhost:5443`)
- Email server settings
- LDAP settings (`BindDn`, `SearchBase`, `Url`)

#### 3.5.2 Security Admin client URLs

**Script:** Security Admin client URL script (see [Appendix E](#appendix-e--security-admin-client-url-script))

Points the Security Admin client (`sadmin`) to its URL in the new environment.

1. Set `@url` to the Security Admin site URL, e.g. `https://sadmin-prod.ips-energy.com` — **no trailing `/`**, otherwise the URLs end up with a double slash.
2. Run the script. It updates:
   - Back-channel logout → `@url/logout`
   - Redirect after login → `@url/signin-oidc`
   - Redirect after logout → `@url/signout-callback-oidc`
3. Check the result in the three `SELECT` outputs at the end of the script.

### 3.6 IpsIdentityProvider — unlock a locked-out user

When a user enters a wrong password too many times, they get locked out. Run this in **IpsIdentityProvider** to unlock them, with the user's `Id` from the `AspNetUsers` table:

```sql
 update AspNetUsers
  set LockoutEnd = NULL
  where id = 'user_id here'
```

### 3.7 Backup all databases (generate backup commands)

**Script:** Backup command generator (see [Appendix F](#appendix-f--backup-command-generator-script))

Generates a `BACKUP DATABASE ... WITH COMPRESSION` command for every user database on the server (system databases are skipped). It does **not** run the backups — it only builds the commands.

1. Set the backup folder in `@path`. The path **must end with `\`**.
2. Optional: uncomment the `AND [name] LIKE '%stage%'` line to back up only databases matching a name.
3. Run the script, copy the commands from the result column and run them in a new query window.

Backup file name format: `<DatabaseName>_<yyyy-MM-dd>.bak`.

### 3.8 IpsEnergy193 — copy users and related tables

**Script:** IpsEnergy193 user tables copy script (see [Appendix G](#appendix-g--ipsenergy193-user-tables-copy-script))

Used when **delivering full databases to a client**. The new IpsEnergy193 replaces the client's existing one, so the client's users, groups, permissions, tickets and employee/team data are copied from their old database into the new one.

**Before running the script:**

1. Back up the client's existing IpsEnergy193 database (see [3.7](#37-backup-all-databases-generate-backup-commands)).
2. Restore that backup as a separate database, named with the backup date, e.g. `IpsEnergy193_SLAN_20260622`. This is the **source** (`StaraBaza`).
3. Restore the newly delivered IpsEnergy193. This is the **target** (`NovaBaza`).

**Tables copied:**

- `UsrTickets`, `UsrUsersTickets`, `UsrMachines`
- `UsrUsers`, `UsrGroups`, `UsrUsersGroups`, `UsrFunctionsGroups`, `UsrInvisibleObjects`
- `sch.Company`, `sch.Employee`, `sch.Team`, `sch.EmployeeTeam`

**Steps:**

1. In SSMS, turn on **SQLCMD Mode** (**Query → SQLCMD Mode**) — the script uses `:SETVAR`, which only works in that mode.
2. Set the two variables at the top:
   - `NovaBaza` → target (new) database
   - `StaraBaza` → source (old) database
3. Run the script. It empties each table in the target, copies the rows from the source, and turns the constraints off during the copy and back on (with a check) at the end.

> Both databases must be on the same SQL Server instance, and the tables must have the same columns in the same order (the script uses `SELECT *`).

**Check afterwards (read-only):** run this in the **target** database to find rows that point to users, groups or functions that don't exist. Every query should return **no rows**.

```sql
SELECT  * FROM UsrUsersGroups WHERE UserId NOT IN (SELECT  UserId FROM UsrUsers )

SELECT  * FROM UsrUsersGroups WHERE GroupID NOT IN (SELECT GroupID FROM UsrGroups)

SELECT  * FROM UsrFunctionsGroups WHERE  GroupID NOT IN (SELECT GroupID FROM UsrGroups)

SELECT  * FROM UsrFunctionsGroups WHERE  FunctionID NOT IN (SELECT FunctionID FROM UsrFunctions)

SELECT * FROM UsrInvisibleObjects WHERE  GroupID NOT IN (SELECT GroupID FROM UsrGroups)
```

If a query returns rows and they should be removed, change `SELECT *` to `DELETE` in that query and run it again (e.g. `DELETE FROM UsrUsersGroups WHERE UserId NOT IN (SELECT UserId FROM UsrUsers)`).

### 3.9 Check database schema versions

Quick check of which schema / update level the databases are on. Each query shows the latest 2 entries.

```sql
select top 2 * from UpdateIps order by 4 desc

select top 2 * from sch.DBVersion order by 3 desc

select top 2 * from aip.__EFMigrationsHistory order by 1 desc

select top 2 * from [IpsSmartGridConfiguration].dbo.DbVersion order by id desc
```

- The first three queries run in **IpsEnergy193**.
- The last one reads **IpsSmartGridConfiguration** by name, so change `IpsSmartGridConfiguration` to the database name in the current environment.

### 3.10 IpsSmartGridConfiguration — copy datasources and system settings

**Script:** IpsSmartGridConfiguration settings copy script (see [Appendix H](#appendix-h--ipssmartgridconfiguration-settings-copy-script))

Used when **delivering full databases to a client**, same idea as [3.8](#38-ipsenergy193--copy-users-and-related-tables): the client's datasource connections and system settings are copied from their old IpsSmartGridConfiguration into the new one.

**Before running the script:**

1. Back up the client's existing IpsSmartGridConfiguration database (see [3.7](#37-backup-all-databases-generate-backup-commands)).
2. Restore that backup as a separate database, named with the backup date. This is the **old** database (source).
3. Restore the newly delivered IpsSmartGridConfiguration. This is the **new** database (target).

**Steps:**

1. Replace the database names in the script: `IpsSmartGridConfiguration_DP_QA` → new database, `IpsSmartGridConfiguration_DP_QA_ZaBrisanje` → old database.
2. Run the `SELECT`s first and compare the old and new values.
3. **Datasource:** uncomment the `UPDATE` block and run it. It copies `DatabaseName` and `ServerName` from the old database to the new one, matched by `DatasourceId`.
4. **SystemSetting:** uncomment the `UPDATE` block and run it. It copies `SettingValue` from the old database wherever it differs, matched by `SystemSettingID`.

> **Datasource authentication must be changed manually** — the script doesn't copy it.

### 3.11 Run SQL update scripts (IpsEnergy193, IpsSmartGridConfiguration)

**Script:** `Invoke-DbUpdateScripts.ps1` (see [Appendix I](#appendix-i--invoke-dbupdatescriptsps1))

General script for running a set of SQL update scripts against one database. Used for **IpsEnergy193** and **IpsSmartGridConfiguration**.

1. Put the script in the folder with the `.sql` files (subfolders are included).
2. Check the notes at the top of the script — some versions need manual adjustments in specific SQL scripts before running.
3. Set `ServerInstance` and `Database` in the `param(...)` block at the top of the script.
4. Run as Administrator:

```powershell
.\Invoke-DbUpdateScripts.ps1
```

5. Check the server and database shown, and confirm with `Y`.

(Optional: `-ServerInstance` / `-Database` on the command line override the values in the script.)

- Scripts run in **file name order** (full path, character by character), so version numbers must have the same number of digits (`v602` … `v617`). For the same version, the upgrade runs before the master data (`v610.sql` → `v610_Master_Data.sql`).
- Already processed scripts are **skipped** on the next run. This is tracked per server + database in `_local\processed_scripts_<server>_<database>.log`, so the same folder can be run against different databases.
- Stops at the **first error**. Details are in `_local\error.log`, full log in `_local\script.log`. Fix the problem and run again — it continues from the failed script.
- Needs the **SqlServer** PowerShell module (`Install-Module SqlServer`).
- Add `-DisableVariables` if the SQL scripts contain `$(...)` text that isn't a sqlcmd variable.

---

## 4. Certificates

### 4.1 Certificate import (provided by IT)

Install the certificate **before IAM**, since the IAM sites and applications need it for their https bindings.

IT provides the certificate as a **`.pfx` file with a password**.

1. Open **certlm.msc** (Local Computer certificates) as Administrator.
2. Right-click **Personal → Certificates** → **All Tasks → Import…**
3. Select the `.pfx` file and enter the password provided by IT.
4. Store: **Personal** (Local Computer).
5. Check that the certificate shows a key icon (it has a private key) and the expiry date is correct.

### 4.2 Certificate bindings

**Script:** `New-SslCertBindingCommands.ps1` (see [Appendix J](#appendix-j--new-sslcertbindingcommandsps1))

Generates `netsh http add sslcert` commands for one or more `hostname:port` entries. It does **not** apply them — the commands are shown on screen and copied to the clipboard.

1. Run the script on the server where the bindings will be created.
2. Enter the `hostname:port` values, comma-separated.
3. Choose the certificate: enter the thumbprint manually, or auto-detect by subject (picks the newest valid certificate with a private key).
4. Check the certificate details shown, then run the generated commands as Administrator.

If a binding already exists for a `hostname:port`, a matching `netsh http delete sslcert` command is generated before the add.

### 4.3 Certificate renewal (CSR generation)

**Script:** `New-ExpiringCertCSRs.ps1` (see [Appendix K](#appendix-k--new-expiringcertcsrsps1)) — **not yet tested**

Finds IIS-bound certificates that are expired or expiring within 30 days (configurable) and generates matching CSRs, keeping the original subject, key size and SAN entries. CSRs and logs are saved to `C:\Temp\CSRRenewals`.

> Each run creates a pending request in **certlm.msc → Certificate Enrollment Requests**. Delete any requests that are not completed.

### 4.4 Generate CSRs from a hostname list

**Script:** `New-CSRFromList.ps1` (see [Appendix L](#appendix-l--new-csrfromlistps1))

Generates a CSR for signing for each hostname in a list. Each CSR gets the hostname as CN and as the DNS SAN.

1. Put the hostnames in `C:\temp\csrlist.txt`, one per line.
2. Check the settings at the top of the script: `$ListPath` (hostname list), `$CSRFolder` (where the `.csr` files go — update the dated folder name each round) and `$INFFolder`. Missing folders are created.
3. **Adjust the `Subject` line (OU, O, L, S, C) for the environment** — the values in the script are only an example from one environment and must be changed every time.
4. Run as Administrator. Send the generated `.csr` files for signing.

> Each CSR creates a pending request in **certlm.msc → Certificate Enrollment Requests** until the signed certificate is imported.

---

## 5. IAM (Identity Provider)

**Source:** zip file from Azure Storage Explorer.

The zip contains three applications:

| Application         | IIS setup                         |
|---------------------|-----------------------------------|
| IdentityProvider    | Own IIS site, own hostname        |
| SecurityAdmin       | Own IIS site, own hostname        |
| AuthorizationServer | Own IIS site, own hostname        |

### 5.1 IIS setup (for each application)

1. Extract the application to its folder. **TODO: confirm folder path**
2. Create a separate IIS site with its own hostname binding.
3. Application pool: **.NET CLR version → No Managed Code**.

### 5.2 Configuration (for each application)

**`appsettings.json`:**

- Connection strings → point to the database
- Links → point to the IdP and the Authorization Server

**`web.config`:** enable logging on the `aspNetCore` element:

```xml
<aspNetCore ... stdoutLogEnabled="true" ... />
```

---

## 6. Services

**Source:** MSI installers. Once installed, the services appear in **Windows Services** (`services.msc`).

- **TODO:** list of services
- **TODO:** post-install steps (config files, service account, startup type, etc.)

> **Ports and reserved routes:** by default the services run on their own ports (7762, etc.) and that's fine. When a service is set up to use port **443** instead, its route **cannot** be one of the names below — they are reserved:
>
> | Name        | Route  |
> |-------------|--------|
> | IpsOMS      | `oms`  |
> | IpsNIOM     | `niom` |
> | IpsRCM      | `rcm`  |
> | IpsAnalysis | `das`  |
> | IpsLAM      | `lam`  |
> | IpsCAPE     | `cape` |

### 6.1 Manage services script

**Script:** Manage services script (see [Appendix M](#appendix-m--manage-services-script))

Used after the services are installed. Interactive menu for the services whose name matches `*WebApiService*` or `*WebApi193Service*`:

1. List all matching services (name, display name, status, executable path)
2. Start all stopped matching services
3. Stop all running matching services
4. Export service details (incl. executable version) to a txt file in `C:\Temp`
5. Check status of services (choose how many to show)
6. Change startup type (Automatic, Automatic (Delayed Start), Manual, Disabled) for selected services
7. Exit

- Run as Administrator (needed for start/stop and startup type).
- To manage other services, change the patterns in `$patterns` at the top of the script.

---

## 7. Applications

**Source:** zip files from Azure Storage Explorer.

- **TODO:** list of applications
- **TODO:** folder location, IIS setup, configuration

---

## 8. Configuration — find & replace in config files

**Script:** `Replace-ConfigValue.ps1` (see [Appendix N](#appendix-n--replace-configvalueps1))

Searches a folder and all its child folders for `appsettings.json` and `config.js` files and replaces one text with another, e.g. a hostname part like `old` → `new` (`idp-old.ips-energy.com` → `idp-new.ips-energy.com`). The values to find and replace are set with `-Find` and `-Replace`.

```powershell
# 1. Preview only — nothing is changed
.\Replace-ConfigValue.ps1 -Path "C:\path\to\apps" -Find "oldvalue" -Replace "newvalue"

# 2. Apply the changes (a .bak_<timestamp> backup is created next to each file)
.\Replace-ConfigValue.ps1 -Path "C:\path\to\apps" -Find "oldvalue" -Replace "newvalue" -Apply
```

- Without `-Find` / `-Replace`, the defaults are `old` → `new`.
- Matching is case-insensitive and also matches inside longer words, so always check the preview first.
- Once the applications are confirmed working, the `.bak_...` files can be deleted.

---

## 9. Final check — server info

**Script:** `Get-AppServerInfo.ps1` (see [Appendix O](#appendix-o--get-appserverinfops1))

Run at the end, once everything is installed, as a final check. It's **read-only**: it collects info about the app server and saves it to a text file.

```powershell
.\Get-AppServerInfo.ps1
.\Get-AppServerInfo.ps1 -OutFile C:\Temp\serverinfo.txt
```

- Run as Administrator on the app server (needed for the IIS info).
- Default output: `C:\Temp\ServerInfo_<HOSTNAME>_<yyyyMMdd_HHmm>.txt`
- Collects: machine and domain, IP addresses, DNS servers, disks, IIS sites + bindings, IIS applications, app pools, certificates (LocalMachine\My), .NET Framework and .NET runtimes, and services whose name starts with `Ips`.

---

## 10. Verification

**TODO**

---

## 11. Rollback

**TODO**

---

## 12. Script Reference

| Script                                 | Purpose                                        | Section |
|----------------------------------------|------------------------------------------------|---------|
| IIS install script                     | Install IIS if not installed by IT             | 2.2     |
| .NET install script                    | .NET 8/9/10 Hosting Bundles + IIS URL Rewrite  | 2.3     |
| `Update-IisHostHeaders.ps1`            | Change hostnames in IIS site bindings          | 2.5     |
| Settings defaults script (SQL)         | Default settings in IpsIdentityProvider        | 3.5.1   |
| Security Admin client URL script (SQL) | Security Admin URLs in IpsIdentityProvider     | 3.5.2   |
| Backup command generator (SQL)         | Generate backup commands for all user databases | 3.7     |
| IpsEnergy193 user tables copy (SQL)    | Copy users and related tables from old DB      | 3.8     |
| IpsSmartGridConfiguration settings copy (SQL) | Copy datasources and system settings from old DB | 3.10 |
| `Invoke-DbUpdateScripts.ps1`           | Run SQL update scripts against a database      | 3.11    |
| `New-SslCertBindingCommands.ps1`       | Generate SSL binding commands                  | 4.2     |
| `New-ExpiringCertCSRs.ps1`             | Generate CSRs for expiring certificates        | 4.3     |
| `New-CSRFromList.ps1`                  | Generate CSRs for a list of hostnames          | 4.4     |
| Manage services script                 | Manage installed services (start/stop/startup type) | 6.1 |
| `Replace-ConfigValue.ps1`                | Find & replace values in config files          | 8       |
| `Get-AppServerInfo.ps1`                | Final check — collect server info              | 9       |

---

## Appendix A — IIS install script

```powershell
#Windows Server 2012/2016/2019
Import-Module ServerManager

Add-WindowsFeature Web-Server
#Common HTTP Features
Add-WindowsFeature Web-Common-Http -IncludeAllSubFeature
Uninstall-WindowsFeature Web-DAV-Publishing
#Health and Diagnostics
Add-WindowsFeature Web-Health -IncludeAllSubFeature
#Performance
Add-WindowsFeature Web-Performance -IncludeAllSubFeature
#Security
Add-WindowsFeature Web-Security -IncludeAllSubFeature
Uninstall-WindowsFeature Web-IP-Security
#Application Development
Add-WindowsFeature Web-App-Dev -IncludeAllSubFeature
Uninstall-WindowsFeature Web-Includes,Web-WebSockets
#Management tools
Add-WindowsFeature Web-Mgmt-Console,Web-Mgmt-Compat,Web-Scripting-Tools
#WCF Services
Add-WindowsFeature NET-Framework-Features -IncludeAllSubFeature
Uninstall-WindowsFeature NET-Non-HTTP-Activ
Add-WindowsFeature NET-WCF-Services45 -IncludeAllSubFeature
Uninstall-WindowsFeature NET-WCF-MSMQ-Activation45



# Windows 10/11

# Enable IIS (Web Server)
Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServerRole -All

# Common HTTP Features
Enable-WindowsOptionalFeature -Online -FeatureName IIS-CommonHttpFeatures -All
Disable-WindowsOptionalFeature -Online -FeatureName IIS-WebDAV

# Health and Diagnostics
Enable-WindowsOptionalFeature -Online -FeatureName IIS-HealthAndDiagnostics -All

# Performance
Enable-WindowsOptionalFeature -Online -FeatureName IIS-Performance -All

# Security
Enable-WindowsOptionalFeature -Online -FeatureName IIS-Security -All
Disable-WindowsOptionalFeature -Online -FeatureName IIS-IPSecurity

# Application Development
Enable-WindowsOptionalFeature -Online -FeatureName IIS-ApplicationDevelopment -All
Disable-WindowsOptionalFeature -Online -FeatureName IIS-Includes
Disable-WindowsOptionalFeature -Online -FeatureName IIS-WebSockets

# Management Tools
Enable-WindowsOptionalFeature -Online -FeatureName IIS-ManagementConsole
Enable-WindowsOptionalFeature -Online -FeatureName IIS-ManagementScriptingTools

# .NET Framework Features
Enable-WindowsOptionalFeature -Online -FeatureName NetFx4 -All

# WCF Services (subset available on client Windows)
Enable-WindowsOptionalFeature -Online -FeatureName WCF-Services45 -All
Disable-WindowsOptionalFeature -Online -FeatureName WCF-NonHTTP-Activation45
Disable-WindowsOptionalFeature -Online -FeatureName WCF-MSMQ-Activation45
```

---

## Appendix B — .NET Hosting Bundle + URL Rewrite install script

```powershell
<#
.SYNOPSIS
    Installs .NET Hosting Bundles and IIS URL Rewrite on an IIS server.

.DESCRIPTION
    Installs the .NET 8, .NET 9 and .NET 10 Hosting Bundles and IIS URL Rewrite 2.1
    when they are missing, or when an installed Hosting Bundle is older than the
    configured version.

    Hosting Bundles are detected through their "Windows Server Hosting" uninstall
    entries and the ASP.NET Core Module (ANCM), not through dotnet --list-runtimes.
    The ASP.NET Core runtime alone (or an SDK) does not include the IIS module, so
    the runtime list is not a reliable check.

    To move to newer .NET patches, update only Version, Url and File in $Packages.

.NOTES
    - Run as Administrator, in Windows PowerShell 5.1 or PowerShell 7.
    - IIS must already be installed. Hosting Bundles installed before IIS do not
      register the ASP.NET Core Module.
    - Internet access is required.
    - IIS is restarted only if at least one installation succeeded.
    - Exit code: 0 = success, 1 = one or more steps failed.
      A required reboot is reported at the end.
#>

#Requires -RunAsAdministrator

# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------

$DownloadFolder = "C:\Temp"

# Update only Version, Url and File when newer .NET patches are required.
# Version is the minimum acceptable version; older installs are updated.
$Packages = @(
    @{
        Name    = ".NET 8 Hosting Bundle"
        Type    = "HostingBundle"
        Version = "8.0.28"
        Url     = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.28/dotnet-hosting-8.0.28-win.exe"
        File    = "dotnet-hosting-8.exe"
    },
    @{
        Name    = ".NET 9 Hosting Bundle"
        Type    = "HostingBundle"
        Version = "9.0.17"
        Url     = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/9.0.17/dotnet-hosting-9.0.17-win.exe"
        File    = "dotnet-hosting-9.exe"
    },
    @{
        Name    = ".NET 10 Hosting Bundle"
        Type    = "HostingBundle"
        Version = "10.0.9"
        Url     = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.9/dotnet-hosting-10.0.9-win.exe"
        File    = "dotnet-hosting-10.exe"
    },
    @{
        Name = "IIS URL Rewrite 2.1"
        Type = "MSI"
        Url  = "https://download.microsoft.com/download/1/2/8/128E2E22-C1B9-44A4-BE2A-5859ED1D4592/rewrite_amd64_en-US.msi"
        File = "rewrite_amd64_en-US.msi"
    }
)

# ------------------------------------------------------------
# Session settings
# ------------------------------------------------------------

# Older servers may not offer TLS 1.2 to .NET by default; Microsoft's CDN requires it.
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

# The progress bar makes Invoke-WebRequest very slow in Windows PowerShell 5.1.
$ProgressPreference = 'SilentlyContinue'

$UninstallKeys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)

$AncmPath = "$env:ProgramFiles\IIS\Asp.Net Core Module\V2\aspnetcorev2.dll"

$RestartIIS     = $false
$RebootRequired = $false
$Failures       = @()

# ------------------------------------------------------------
# Helper functions
# ------------------------------------------------------------

function Get-InstalledHostingBundleVersion {
    # Returns the highest installed Hosting Bundle version for a major version, or $null.
    param([int]$Major)

    Get-ItemProperty $UninstallKeys -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName -like '*Windows Server Hosting*' } |
        ForEach-Object {
            if ($_.DisplayName -match '\d+\.\d+\.\d+') { [version]$Matches[0] }
        } |
        Where-Object { $_.Major -eq $Major } |
        Sort-Object -Descending |
        Select-Object -First 1
}

function Test-UrlRewriteInstalled {
    [bool](Get-ItemProperty $UninstallKeys -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName -like '*IIS URL Rewrite*' })
}

function Find-DotnetExe {
    foreach ($Path in @("$env:ProgramFiles\dotnet\dotnet.exe", "${env:ProgramFiles(x86)}\dotnet\dotnet.exe")) {
        if ($Path -and (Test-Path $Path)) { return $Path }
    }

    $Command = Get-Command dotnet.exe -ErrorAction SilentlyContinue
    if ($Command) { return $Command.Source }

    return $null
}

# ------------------------------------------------------------
# Pre-checks
# ------------------------------------------------------------

if (-not (Get-Service -Name W3SVC -ErrorAction SilentlyContinue)) {
    Write-Host "IIS (W3SVC) is not installed. Install IIS first, then run this script again." -ForegroundColor Red
    exit 1
}

if (-not (Test-Path $DownloadFolder)) {
    New-Item -ItemType Directory -Path $DownloadFolder -Force | Out-Null
}

# ------------------------------------------------------------
# Process packages
# ------------------------------------------------------------

foreach ($Package in $Packages) {

    Write-Host ""
    Write-Host "============================================================" -ForegroundColor DarkGray
    Write-Host "Checking $($Package.Name)" -ForegroundColor Cyan
    Write-Host "============================================================" -ForegroundColor DarkGray

    $InstallMode = '/install'

    # --------------------------------------------------------
    # Check .NET Hosting Bundle
    # --------------------------------------------------------

    if ($Package.Type -eq "HostingBundle") {

        $Required = [version]$Package.Version
        $Current  = Get-InstalledHostingBundleVersion -Major $Required.Major

        if ($Current -and $Current -ge $Required) {

            if ((Test-Path $AncmPath) -or $Current -gt $Required) {
                Write-Host "$($Package.Name) is already installed ($Current)." -ForegroundColor Yellow
                continue
            }

            # Same version installed but the IIS module is missing (usually IIS was added later).
            Write-Host "$($Package.Name) $Current is installed, but the ASP.NET Core Module is missing. Repairing." -ForegroundColor Yellow
            $InstallMode = '/repair'
        }
        elseif ($Current) {
            Write-Host "Installed version $Current is older than $Required. Updating." -ForegroundColor Yellow
        }
        else {
            Write-Host "$($Package.Name) is not installed." -ForegroundColor Yellow
        }
    }

    # --------------------------------------------------------
    # Check IIS URL Rewrite
    # --------------------------------------------------------

    elseif ($Package.Type -eq "MSI") {

        if (Test-UrlRewriteInstalled) {
            Write-Host "$($Package.Name) is already installed." -ForegroundColor Yellow
            continue
        }
    }

    # --------------------------------------------------------
    # Download, verify, install
    # --------------------------------------------------------

    $Installer = Join-Path $DownloadFolder $Package.File

    try {

        Write-Host ""
        Write-Host "Downloading $($Package.Name)..." -ForegroundColor Cyan
        Write-Host "  $($Package.Url)" -ForegroundColor Gray

        Invoke-WebRequest -Uri $Package.Url -OutFile $Installer -UseBasicParsing -ErrorAction Stop

        $Signature = Get-AuthenticodeSignature -FilePath $Installer

        if ($Signature.Status -ne 'Valid' -or
            $Signature.SignerCertificate.Subject -notlike '*O=Microsoft Corporation*') {
            throw "Signature check failed (Status: $($Signature.Status), Signer: $($Signature.SignerCertificate.Subject))"
        }

        Write-Host ""
        Write-Host "Installing $($Package.Name)..." -ForegroundColor Green

        if ($Package.Type -eq "HostingBundle") {

            $Process = Start-Process `
                -FilePath $Installer `
                -ArgumentList "$InstallMode /quiet /norestart" `
                -Wait `
                -PassThru
        }
        else {

            $MsiLog = Join-Path $DownloadFolder "$($Package.File).log"

            $Process = Start-Process `
                -FilePath "msiexec.exe" `
                -ArgumentList "/i `"$Installer`" /qn /norestart /l*v `"$MsiLog`"" `
                -Wait `
                -PassThru
        }

        switch ($Process.ExitCode) {

            0 {
                Write-Host "$($Package.Name) installed successfully." -ForegroundColor Green
                $RestartIIS = $true
            }

            { $_ -in 3010, 1641 } {
                Write-Host "$($Package.Name) installed successfully. A reboot is required." -ForegroundColor Green
                $RestartIIS     = $true
                $RebootRequired = $true
            }

            default {
                Write-Warning "$($Package.Name) installation failed with exit code $($Process.ExitCode)."
                if ($Package.Type -eq "MSI") { Write-Warning "MSI log: $MsiLog" }
                $Failures += $Package.Name
            }
        }
    }
    catch {

        Write-Warning "$($Package.Name) failed: $($_.Exception.Message)"
        $Failures += $Package.Name
    }
    finally {

        Remove-Item $Installer -Force -ErrorAction SilentlyContinue
    }
}

# ------------------------------------------------------------
# Verify ASP.NET Core Module
# ------------------------------------------------------------

if (($Packages | Where-Object { $_.Type -eq "HostingBundle" }) -and -not (Test-Path $AncmPath)) {
    Write-Warning "ASP.NET Core Module V2 not found at $AncmPath. ASP.NET Core apps will not run in IIS."
    Write-Warning "Repair the newest installed Hosting Bundle (dotnet-hosting-<version>-win.exe /repair)."
    $Failures += "ASP.NET Core Module"
}

# ------------------------------------------------------------
# Restart IIS
# ------------------------------------------------------------

if ($RestartIIS) {

    Write-Host ""
    Write-Host "Restarting IIS..." -ForegroundColor Cyan

    iisreset

    if ($LASTEXITCODE -eq 0) {
        Write-Host "IIS restarted successfully." -ForegroundColor Green
    }
    else {
        Write-Warning "IIS restart returned exit code $LASTEXITCODE."
        $Failures += "IIS restart"
    }
}

# ------------------------------------------------------------
# Display installed runtimes
# ------------------------------------------------------------

Write-Host ""
Write-Host "============================================================" -ForegroundColor DarkGray
Write-Host "Installed .NET runtimes" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor DarkGray

$DotnetExe = Find-DotnetExe

if ($DotnetExe) {
    & $DotnetExe --list-runtimes
}
else {
    Write-Warning "dotnet.exe could not be found. Expected location: $env:ProgramFiles\dotnet\dotnet.exe"
}

# ------------------------------------------------------------
# Summary
# ------------------------------------------------------------

Write-Host ""

if ($RebootRequired) {
    Write-Warning "A reboot is required to complete the installation."
}

if ($Failures.Count -gt 0) {
    Write-Host "Completed with failures: $($Failures -join ', ')" -ForegroundColor Red
    exit 1
}

Write-Host "Installation completed successfully." -ForegroundColor Green
exit 0
```

---

## Appendix C — Update-IisHostHeaders.ps1

```powershell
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
```

---

## Appendix D — IpsIdentityProvider settings defaults script

```sql
/*
==================================================================
Object:			Table [dbo].[Settings]
Created:		08/03/2022
Last Update:	05/16/2025
Version:		v.9
Author:			Ivan Satmenic
Description:	This script sets the application setting defaults.
Note:			Update default values based on your environment.
==================================================================
*/

DECLARE 
-- Email Configuration
	@EmailConfigurationServer NVARCHAR(MAX),
	@EmailConfigurationPort NVARCHAR(MAX),
	@EmailConfigurationEnableSsl NVARCHAR(MAX),
	@EmailConfigurationUsername NVARCHAR(MAX),
	@EmailConfigurationPassword NVARCHAR(MAX),
	@EmailConfigurationSenderAddress NVARCHAR(MAX),
	@EmailConfigurationSenderName NVARCHAR(MAX),
	@EmailConfigurationEmailServiceType NVARCHAR(MAX),
-- Identity Configuration (Password Recepis, Account Lockout)
	@IdentityConfigurationLockoutAllowedForNewUsers NVARCHAR(MAX),
	@IdentityConfigurationLockoutDefaultLockoutTimeSpan NVARCHAR(MAX),
	@IdentityConfigurationLockoutMaxFailedAccessAttempts NVARCHAR(MAX),
	@IdentityConfigurationPasswordRequireDigit NVARCHAR(MAX),
	@IdentityConfigurationPasswordRequiredLength NVARCHAR(MAX),
	@IdentityConfigurationPasswordRequiredUniqueChars NVARCHAR(MAX),
	@IdentityConfigurationPasswordRequireLowercase NVARCHAR(MAX),
	@IdentityConfigurationPasswordRequireNonAlphanumeric NVARCHAR(MAX),
	@IdentityConfigurationPasswordRequireUppercase NVARCHAR(MAX),
	@IdentityConfigurationUserAllowedUserNameCharacters NVARCHAR(MAX),
	@IdentityConfigurationUserRequireUniqueEmail NVARCHAR(MAX),
-- IPS Identity Provider Configuration
	@IdpConfigurationAllowLocalLogin NVARCHAR(MAX),
	@IdpConfigurationAllowRegistration NVARCHAR(MAX),
	@IdpConfigurationAllowRememberLogin NVARCHAR(MAX),
	@IdpConfigurationAutomaticRedirectAfterSignOut NVARCHAR(MAX),
	@IdpConfigurationAutoProvisioningSG NVARCHAR(MAX),
	@IdpConfigurationAutoProvisioningProviders NVARCHAR(MAX),
	@IdpConfigurationCSPFrameAncestors NVARCHAR(MAX),
	@IdpConfigurationDisclaimer NVARCHAR(MAX),
	@IdpConfigurationDPCertThumbprint NVARCHAR(MAX),
	@IdpConfigurationDPUncShare NVARCHAR(MAX),
	@IdpConfigurationExpireTimeSpan NVARCHAR(MAX),
	@IdpConfigurationExternalLoginRoleClaimsPrefix NVARCHAR(MAX),
	@IdpConfigurationGoogleClientId NVARCHAR(MAX),
	@IdpConfigurationGoogleClientSecret NVARCHAR(MAX),
	@IdpConfigurationGoogleProxyServer NVARCHAR(MAX),
	@IdpConfigurationIncludeWindowsGroups NVARCHAR(MAX),
	@IdpConfigurationInvalidCredentialsErrorMessage NVARCHAR(MAX),
	@IdpConfigurationIssuerUri NVARCHAR(MAX),
	@IdpConfigurationKeyMgmtDeleteRetiredKeys NVARCHAR(MAX),
	@IdpConfigurationKeyMgmtPropagationTime NVARCHAR(MAX),
	@IdpConfigurationKeyMgmtRetentionDuration NVARCHAR(MAX),
	@IdpConfigurationKeyMgmtRotationInterval NVARCHAR(MAX),
	@IdpConfigurationOIDCAuthority NVARCHAR(MAX),
	@IdpConfigurationOIDCClientId NVARCHAR(MAX),
	@IdpConfigurationOIDCClientSecret NVARCHAR(MAX),
	@IdpConfigurationOIDCDisplayName NVARCHAR(MAX),
	@IdpConfigurationOIDCGetClaimsFromUserInfoEndpoint NVARCHAR(MAX),
	@IdpConfigurationOIDCProvider NVARCHAR(MAX),
	@IdpConfigurationOIDCResponseType NVARCHAR(MAX),
	@IdpConfigurationOIDCUsePkce NVARCHAR(MAX),
	@IdpConfigurationOIDCSaveTokens NVARCHAR(MAX),
	@IdpConfigurationOIDCScopes NVARCHAR(MAX),
	@IdpConfigurationOIDCProxyServer NVARCHAR(MAX),
	@IdpConfigurationProxyServer NVARCHAR(MAX),
	@IdpConfigurationProxyServerAddresses NVARCHAR(MAX),
	@IdpConfigurationProxyServerNetworks NVARCHAR(MAX),
	@IdpConfigurationProxyServerNumber NVARCHAR(MAX),
	@IdpConfigurationRaiseErrorEvents NVARCHAR(MAX),
	@IdpConfigurationRaiseFailureEvents NVARCHAR(MAX),
	@IdpConfigurationRaiseInformationEvents NVARCHAR(MAX),
	@IdpConfigurationRaiseSuccessEvents NVARCHAR(MAX),
	@IdpConfigurationRememberMeLoginDuration NVARCHAR(MAX),
	@IdpConfigurationShowLogoutPrompt NVARCHAR(MAX),
	@IdpConfigurationSlidingExpiration NVARCHAR(MAX),
	@IdpConfigurationURL NVARCHAR(MAX),
	@IdpConfigurationWindowsAuthenticationSchemeName NVARCHAR(MAX),
	@IdpConfigurationWsFederationDisplayButton NVARCHAR(MAX),
	@IdpConfigurationWsFederationMetadata NVARCHAR(MAX),
	@IdpConfigurationWsFederationWtrealm NVARCHAR(MAX),
	@IdpConfigurationWsFederationProxyServer NVARCHAR(MAX),
-- LDAP Quering Configuration
	@LdapConfigurationBindCredentials NVARCHAR(MAX),
	@LdapConfigurationBindDn NVARCHAR(MAX),
	@LdapConfigurationSearchBase NVARCHAR(MAX),
	@LdapConfigurationSSL NVARCHAR(MAX),
	@LdapConfigurationUrl NVARCHAR(MAX),
-- IPS Security Admin Configuration
	@sAdminConfigurationExpireTimeSpan NVARCHAR(MAX),
	@sAdminConfigurationRaiseErrorEvents NVARCHAR(MAX),
	@sAdminConfigurationRaiseFailureEvents NVARCHAR(MAX),
	@sAdminConfigurationRaiseInformationEvents NVARCHAR(MAX),
	@sAdminConfigurationRaiseSuccessEvents NVARCHAR(MAX),
	@sAdminConfigurationSlidingExpiration NVARCHAR(MAX)

SELECT
-- Email Configuration
	@EmailConfigurationServer = 'ipsenergy-com0i.mail.protection.outlook.com',
	@EmailConfigurationPort = '25',
	@EmailConfigurationEnableSsl = 'false',
	@EmailConfigurationUsername = NULL,
	@EmailConfigurationPassword = NULL,
	@EmailConfigurationSenderAddress = NULL,
	@EmailConfigurationSenderName = NULL,
	@EmailConfigurationEmailServiceType = 'SMTP',
-- Identity Configuration (Password Recepis, Account Lockout)
	@IdentityConfigurationLockoutAllowedForNewUsers = 'true',
	@IdentityConfigurationLockoutDefaultLockoutTimeSpan = '5',
	@IdentityConfigurationLockoutMaxFailedAccessAttempts = '5',
	@IdentityConfigurationPasswordRequireDigit = 'true',
	@IdentityConfigurationPasswordRequiredLength = '8',
	@IdentityConfigurationPasswordRequiredUniqueChars = '0',
	@IdentityConfigurationPasswordRequireLowercase = 'true',
	@IdentityConfigurationPasswordRequireNonAlphanumeric = 'true',
	@IdentityConfigurationPasswordRequireUppercase = 'true',
	@IdentityConfigurationUserAllowedUserNameCharacters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._@+\',
	@IdentityConfigurationUserRequireUniqueEmail = 'false',
-- IPS Identity Provider Configuration
	@IdpConfigurationAllowLocalLogin = 'true',
	@IdpConfigurationAllowRegistration = 'false',
	@IdpConfigurationAllowRememberLogin = 'true',
	@IdpConfigurationAutomaticRedirectAfterSignOut = 'true',
	@IdpConfigurationAutoProvisioningSG = 'IPS_IdP_USERS',
	@IdpConfigurationAutoProvisioningProviders = 'Google OIDC WsFederation Windows',
	@IdpConfigurationCSPFrameAncestors = NULL,
	@IdpConfigurationDisclaimer = NULL,
	@IdpConfigurationDPCertThumbprint = NULL,
	@IdpConfigurationDPUncShare = NULL,
	@IdpConfigurationExpireTimeSpan = '24',
	@IdpConfigurationExternalLoginRoleClaimsPrefix = 'IPS_',
	@IdpConfigurationGoogleClientId = NULL,
	@IdpConfigurationGoogleClientSecret = NULL,
	@IdpConfigurationGoogleProxyServer = NULL,
	@IdpConfigurationIncludeWindowsGroups = 'true',
	@IdpConfigurationInvalidCredentialsErrorMessage = 'Oops, something went wrong!',
	@IdpConfigurationIssuerUri = NULL,
	@IdpConfigurationKeyMgmtDeleteRetiredKeys = 'false',
	@IdpConfigurationKeyMgmtPropagationTime = '2',
	@IdpConfigurationKeyMgmtRetentionDuration = '7',
	@IdpConfigurationKeyMgmtRotationInterval = '30',
	@IdpConfigurationOIDCAuthority = NULL,
	@IdpConfigurationOIDCClientId = NULL,
	@IdpConfigurationOIDCClientSecret = NULL,
	@IdpConfigurationOIDCDisplayName = NULL,
	@IdpConfigurationOIDCGetClaimsFromUserInfoEndpoint = NULL,
	@IdpConfigurationOIDCProvider = NULL,
	@IdpConfigurationOIDCResponseType = NULL,
	@IdpConfigurationOIDCUsePkce = NULL,
	@IdpConfigurationOIDCSaveTokens = NULL,
	@IdpConfigurationOIDCScopes = NULL,
	@IdpConfigurationOIDCProxyServer = NULL,
	@IdpConfigurationProxyServer = 'false',
	@IdpConfigurationProxyServerAddresses = NULL,
	@IdpConfigurationProxyServerNetworks = NULL,
	@IdpConfigurationProxyServerNumber = '1',
	@IdpConfigurationRaiseErrorEvents = 'true',
	@IdpConfigurationRaiseFailureEvents = 'true',
	@IdpConfigurationRaiseInformationEvents = 'true',
	@IdpConfigurationRaiseSuccessEvents = 'true',
	@IdpConfigurationRememberMeLoginDuration = '30',
	@IdpConfigurationShowLogoutPrompt = 'true',
	@IdpConfigurationSlidingExpiration = 'true',
	@IdpConfigurationURL = 'https://localhost:5443',
	@IdpConfigurationWindowsAuthenticationSchemeName = 'Windows',
	@IdpConfigurationWsFederationDisplayButton = NULL,
	@IdpConfigurationWsFederationMetadata = NULL,
	@IdpConfigurationWsFederationWtrealm = NULL,
	@IdpConfigurationWsFederationProxyServer = NULL,
-- LDAP Quering Configuration
	@LdapConfigurationBindCredentials = NULL,
	@LdapConfigurationBindDn = 'ldap01',
	@LdapConfigurationSearchBase = 'OU=IPS,DC=IPSHQ,DC=com',
	@LdapConfigurationSSL = 'true',
	@LdapConfigurationUrl = 'srvpdc01.ipshq.com',
-- IPS Security Admin Configuration
	@sAdminConfigurationExpireTimeSpan = '24',
	@sAdminConfigurationRaiseErrorEvents = 'true',
	@sAdminConfigurationRaiseFailureEvents = 'true',
	@sAdminConfigurationRaiseInformationEvents = 'true',
	@sAdminConfigurationRaiseSuccessEvents = 'true',
	@sAdminConfigurationSlidingExpiration = 'true'

BEGIN TRANSACTION;

WITH DefaultSettings AS (
	SELECT * FROM (VALUES
		-- Email Configuration
		('EmailConfiguration:Server', @EmailConfigurationServer),
		('EmailConfiguration:Port', @EmailConfigurationPort),
		('EmailConfiguration:EnableSsl', @EmailConfigurationEnableSsl),
		('EmailConfiguration:Username', @EmailConfigurationUsername),
		('EmailConfiguration:Password', @EmailConfigurationPassword),
		('EmailConfiguration:SenderAddress', @EmailConfigurationSenderAddress),
		('EmailConfiguration:SenderName', @EmailConfigurationSenderName),
		('EmailConfiguration:EmailServiceType', @EmailConfigurationEmailServiceType),
		-- Identity Configuration (Password Recepis, Account Lockout)
		('IdentityConfiguration:LockoutAllowedForNewUsers', @IdentityConfigurationLockoutAllowedForNewUsers),
		('IdentityConfiguration:LockoutDefaultLockoutTimeSpan', @IdentityConfigurationLockoutDefaultLockoutTimeSpan),
		('IdentityConfiguration:LockoutMaxFailedAccessAttempts', @IdentityConfigurationLockoutMaxFailedAccessAttempts),
		('IdentityConfiguration:PasswordRequireDigit', @IdentityConfigurationPasswordRequireDigit),
		('IdentityConfiguration:PasswordRequiredLength', @IdentityConfigurationPasswordRequiredLength),
		('IdentityConfiguration:PasswordRequiredUniqueChars', @IdentityConfigurationPasswordRequiredUniqueChars),
		('IdentityConfiguration:PasswordRequireLowercase', @IdentityConfigurationPasswordRequireLowercase),
		('IdentityConfiguration:PasswordRequireNonAlphanumeric', @IdentityConfigurationPasswordRequireNonAlphanumeric),
		('IdentityConfiguration:PasswordRequireUppercase', @IdentityConfigurationPasswordRequireUppercase),
		('IdentityConfiguration:UserAllowedUserNameCharacters', @IdentityConfigurationUserAllowedUserNameCharacters),
		('IdentityConfiguration:UserRequireUniqueEmail', @IdentityConfigurationUserRequireUniqueEmail),
		-- IPS Identity Provider Configuration
		('IdpConfiguration:AllowLocalLogin', @IdpConfigurationAllowLocalLogin),
		('IdpConfiguration:AllowRegistration', @IdpConfigurationAllowRegistration),
		('IdpConfiguration:AllowRememberLogin', @IdpConfigurationAllowRememberLogin),
		('IdpConfiguration:AutomaticRedirectAfterSignOut', @IdpConfigurationAutomaticRedirectAfterSignOut),
		('IdpConfiguration:AutoProvisioningSG', @IdpConfigurationAutoProvisioningSG),
		('IdpConfiguration:AutoProvisioningProviders', @IdpConfigurationAutoProvisioningProviders),
		('IdpConfiguration:CSPFrameAncestors', @IdpConfigurationCSPFrameAncestors),
		('IdpConfiguration:Disclaimer', @IdpConfigurationDisclaimer),
		('IdpConfiguration:DPCertThumbprint', @IdpConfigurationDPCertThumbprint),
		('IdpConfiguration:DPUncShare', @IdpConfigurationDPUncShare),
		('IdpConfiguration:ExpireTimeSpan', @IdpConfigurationExpireTimeSpan),
		('IdpConfiguration:ExternalLoginRoleClaimsPrefix', @IdpConfigurationExternalLoginRoleClaimsPrefix),
		('IdpConfiguration:GoogleClientId', @IdpConfigurationGoogleClientId),
		('IdpConfiguration:GoogleClientSecret', @IdpConfigurationGoogleClientSecret),
		('IdpConfiguration:GoogleProxyServer', @IdpConfigurationGoogleProxyServer),
		('IdpConfiguration:IncludeWindowsGroups', @IdpConfigurationIncludeWindowsGroups),
		('IdpConfiguration:InvalidCredentialsErrorMessage', @IdpConfigurationInvalidCredentialsErrorMessage),
		('IdpConfiguration:IssuerUri', @IdpConfigurationIssuerUri),
		('IdpConfiguration:KeyMgmtDeleteRetiredKeys', @IdpConfigurationKeyMgmtDeleteRetiredKeys),
		('IdpConfiguration:KeyMgmtPropagationTime', @IdpConfigurationKeyMgmtPropagationTime),
		('IdpConfiguration:KeyMgmtRetentionDuration', @IdpConfigurationKeyMgmtRetentionDuration),
		('IdpConfiguration:KeyMgmtRotationInterval', @IdpConfigurationKeyMgmtRotationInterval),
		('IdpConfiguration:OIDCAuthority', @IdpConfigurationOIDCAuthority),
		('IdpConfiguration:OIDCClientId', @IdpConfigurationOIDCClientId),
		('IdpConfiguration:OIDCClientSecret', @IdpConfigurationOIDCClientSecret),
		('IdpConfiguration:OIDCDisplayName', @IdpConfigurationOIDCDisplayName),
		('IdpConfiguration:OIDCGetClaimsFromUserInfoEndpoint', @IdpConfigurationOIDCGetClaimsFromUserInfoEndpoint),
		('IdpConfiguration:OIDCProvider', @IdpConfigurationOIDCProvider),
		('IdpConfiguration:OIDCResponseType', @IdpConfigurationOIDCResponseType),
		('IdpConfiguration:OIDCUsePkce', @IdpConfigurationOIDCUsePkce),
		('IdpConfiguration:OIDCSaveTokens', @IdpConfigurationOIDCSaveTokens),
		('IdpConfiguration:OIDCScopes', @IdpConfigurationOIDCScopes),
		('IdpConfiguration:OIDCProxyServer', @IdpConfigurationOIDCProxyServer),
		('IdpConfiguration:ProxyServer', @IdpConfigurationProxyServer),
		('IdpConfiguration:ProxyServerAddresses', @IdpConfigurationProxyServerAddresses),
		('IdpConfiguration:ProxyServerNetworks', @IdpConfigurationProxyServerNetworks),
		('IdpConfiguration:ProxyServerNumber', @IdpConfigurationProxyServerNumber),
		('IdpConfiguration:RaiseErrorEvents', @IdpConfigurationRaiseErrorEvents),
		('IdpConfiguration:RaiseFailureEvents', @IdpConfigurationRaiseFailureEvents),
		('IdpConfiguration:RaiseInformationEvents', @IdpConfigurationRaiseInformationEvents),
		('IdpConfiguration:RaiseSuccessEvents', @IdpConfigurationRaiseSuccessEvents),
		('IdpConfiguration:RememberMeLoginDuration', @IdpConfigurationRememberMeLoginDuration),
		('IdpConfiguration:ShowLogoutPrompt', @IdpConfigurationShowLogoutPrompt),
		('IdpConfiguration:SlidingExpiration', @IdpConfigurationSlidingExpiration),
		('IdpConfiguration:URL', @IdpConfigurationURL),
		('IdpConfiguration:WindowsAuthenticationSchemeName', @IdpConfigurationWindowsAuthenticationSchemeName),
		('IdpConfiguration:WsFederationDisplayButton', @IdpConfigurationWsFederationDisplayButton),
		('IdpConfiguration:WsFederationMetadata', @IdpConfigurationWsFederationMetadata),
		('IdpConfiguration:WsFederationWtrealm', @IdpConfigurationWsFederationWtrealm),
		('IdpConfiguration:WsFederationProxyServer', @IdpConfigurationWsFederationProxyServer),
		-- LDAP Quering Configuration
		('LdapConfiguration:BindCredentials', @LdapConfigurationBindCredentials),
		('LdapConfiguration:BindDn', @LdapConfigurationBindDn),
		('LdapConfiguration:SearchBase', @LdapConfigurationSearchBase),
		('LdapConfiguration:SSL', @LdapConfigurationSSL),
		('LdapConfiguration:Url', @LdapConfigurationUrl),
	-- IPS Security Admin Configuration
		('sAdminConfiguration:ExpireTimeSpan', @sAdminConfigurationExpireTimeSpan),
		('sAdminConfiguration:RaiseErrorEvents', @sAdminConfigurationRaiseErrorEvents),
		('sAdminConfiguration:RaiseFailureEvents', @sAdminConfigurationRaiseFailureEvents),
		('sAdminConfiguration:RaiseInformationEvents', @sAdminConfigurationRaiseInformationEvents),
		('sAdminConfiguration:RaiseSuccessEvents', @sAdminConfigurationRaiseSuccessEvents),
		('sAdminConfiguration:SlidingExpiration', @sAdminConfigurationSlidingExpiration)
) AS TempSettings ([Id], [Value]))

	MERGE INTO dbo.Settings AS Target
	USING DefaultSettings AS Source
	  ON Target.Id = Source.Id
	--WHEN MATCHED 
	--	THEN UPDATE 
	--		 SET Target.[Value] = Source.[Value]
	WHEN NOT MATCHED BY TARGET
		THEN INSERT ([Id], [Value])
			 VALUES (Source.[Id], Source.[Value])
	WHEN NOT MATCHED BY SOURCE
		THEN DELETE;

COMMIT;
```

---

## Appendix E — Security Admin client URL script

```sql
DECLARE @client NVARCHAR(200)
SET @client = 'sadmin'

DECLARE @url NVARCHAR(2000)
SET @url = 'https://localhost:5444' /* Update @url with IPS Seucirty Admin URL in your environment. */

UPDATE [dbo].[Clients]
   SET [BackChannelLogoutUri] = @url + '/logout'
   WHERE [ClientId] = @client

UPDATE [dbo].[ClientRedirectUris]
   SET [RedirectUri] = @url + '/signin-oidc'
   WHERE [ClientId] = (SELECT Id FROM [dbo].[Clients] WHERE [ClientId] = @client)

UPDATE [dbo].[ClientPostLogoutRedirectUris]
   SET [PostLogoutRedirectUri] = @url + '/signout-callback-oidc'
   WHERE [ClientId] = (SELECT Id FROM [dbo].[Clients] WHERE [ClientId] = @client)
GO

SELECT Id, ClientId, BackChannelLogoutUri FROM Clients
SELECT * FROM ClientRedirectUris
SELECT * FROM ClientPostLogoutRedirectUris
```

---

## Appendix F — Backup command generator script

```sql
DECLARE @path NVARCHAR(255);

SET @path = 'D:\dusmat00\databases for new environments\'; -- must end with \

DECLARE @nl NVARCHAR(10);

SET @nl = CHAR(13) + CHAR(10);

SELECT 
    'BACKUP DATABASE [' + name + '] TO DISK = ''' 
    + @path 
    + name 
    + '_' 
    + CONVERT(char(10), GETDATE(), 23) 
    + '.bak'' WITH COMPRESSION' 
    + @nl 
    + 'GO' 
    + @nl AS BackupCommand,
    
    [name] AS DatabaseName

FROM sys.databases
WHERE database_id > 4
-- AND [name] LIKE '%stage%'
ORDER BY name;
```

---

## Appendix G — IpsEnergy193 user tables copy script

```sql
-- =======================================================
-- Database variables
-- =======================================================
:SETVAR NovaBaza "IpsEnergy193_SLAN"        -- Target Database
:SETVAR StaraBaza "IpsEnergy193_SLAN_20260622" -- Source Database

-- =======================================================
-- Ips Tables
-- =======================================================

-- UsrTickets
TRUNCATE TABLE [$(NovaBaza)]..UsrTickets;
GO
INSERT INTO [$(NovaBaza)]..UsrTickets
SELECT * FROM [$(StaraBaza)]..UsrTickets;
GO

-- UsrUsersTickets
TRUNCATE TABLE [$(NovaBaza)]..UsrUsersTickets;
GO
INSERT INTO [$(NovaBaza)]..UsrUsersTickets
SELECT * FROM [$(StaraBaza)]..UsrUsersTickets;
GO

-- UsrMachines
TRUNCATE TABLE [$(NovaBaza)]..UsrMachines;
GO
INSERT INTO [$(NovaBaza)]..UsrMachines
SELECT * FROM [$(StaraBaza)]..UsrMachines;
GO

-- =======================================================
-- Disable constraints
-- =======================================================
ALTER TABLE [$(NovaBaza)]..UsrUsers            NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrGroups           NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrUsersGroups      NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrFunctionsGroups  NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].sch.EmployeeTeam		NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].sch.Employee         NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].sch.Team             NOCHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].dbo.UsrInvisibleObjects NOCHECK CONSTRAINT ALL;
GO

-- =======================================================
-- Delete and Insert data
-- =======================================================

-- UsrUsers
DELETE FROM [$(NovaBaza)]..UsrUsers;
GO
INSERT INTO [$(NovaBaza)]..UsrUsers
SELECT * FROM [$(StaraBaza)]..UsrUsers;
GO

-- UsrGroups
DELETE FROM [$(NovaBaza)]..UsrGroups;
GO
INSERT INTO [$(NovaBaza)]..UsrGroups
SELECT * FROM [$(StaraBaza)]..UsrGroups;
GO

-- UsrUsersGroups
DELETE FROM [$(NovaBaza)]..UsrUsersGroups;
GO
INSERT INTO [$(NovaBaza)]..UsrUsersGroups
SELECT * FROM [$(StaraBaza)]..UsrUsersGroups;
GO

-- UsrFunctionsGroups
DELETE FROM [$(NovaBaza)]..UsrFunctionsGroups;
GO
INSERT INTO [$(NovaBaza)]..UsrFunctionsGroups
SELECT * FROM [$(StaraBaza)]..UsrFunctionsGroups;
GO

-- Company
DELETE FROM [$(NovaBaza)].sch.Company;
GO
INSERT INTO [$(NovaBaza)].sch.Company
SELECT * FROM [$(StaraBaza)].sch.Company;
GO

-- EmployeeTeam
DELETE FROM [$(NovaBaza)].sch.EmployeeTeam;
GO
INSERT INTO [$(NovaBaza)].sch.EmployeeTeam
SELECT * FROM [$(StaraBaza)].sch.EmployeeTeam;
GO

-- Employee
DELETE FROM [$(NovaBaza)].sch.Employee;
GO
INSERT INTO [$(NovaBaza)].sch.Employee
SELECT * FROM [$(StaraBaza)].sch.Employee;
GO

-- Team
DELETE FROM [$(NovaBaza)].sch.Team;
GO
INSERT INTO [$(NovaBaza)].sch.Team 
SELECT * FROM [$(StaraBaza)].sch.Team;
GO

-- UsrInvisibleObjects
DELETE FROM [$(NovaBaza)].dbo.UsrInvisibleObjects;
GO
INSERT INTO [$(NovaBaza)].dbo.UsrInvisibleObjects
SELECT * FROM [$(StaraBaza)].dbo.UsrInvisibleObjects;
GO

-- =======================================================
-- Re-enable constraints
-- =======================================================
ALTER TABLE [$(NovaBaza)]..UsrUsers            WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrGroups           WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrUsersGroups      WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrFunctionsGroups  WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].sch.EmployeeTeam		WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].sch.Employee         WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)].sch.Team             WITH CHECK CHECK CONSTRAINT ALL;
GO
ALTER TABLE [$(NovaBaza)]..UsrInvisibleObjects WITH CHECK CHECK CONSTRAINT ALL;
GO
```

---

## Appendix H — IpsSmartGridConfiguration settings copy script

```sql
-- Config baza
-- Configuration Datasource connections, SystemSetting 
-- Datasouces authentification must be MANUALLY changed!!!


SELECT * FROM [IpsSmartGridConfiguration_DP_QA]..Datasource
SELECT * FROM [IpsSmartGridConfiguration_DP_QA_ZaBrisanje]..Datasource


/* -- Datasource

UPDATE dsnew
SET dsnew.DatabaseName = dsold.DatabaseName, dsnew.ServerName = dsold.ServerName
-- SELECT dsnew.DatasourceId, dsnew.DatabaseName, dsold.DatasourceId, dsold.DatabaseName
FROM [IpsSmartGridConfiguration_DP_QA]..Datasource dsnew
JOIN [IpsSmartGridConfiguration_DP_QA_ZaBrisanje]..Datasource dsold on dsnew.DatasourceId = dsold.DatasourceId
GO
*/



SELECT * FROM [IpsSmartGridConfiguration_DP_QA]..SystemSetting
SELECT * FROM [IpsSmartGridConfiguration_DP_QA_ZaBrisanje]..SystemSetting

/* -- SystemSetting

UPDATE ssnew
SET ssnew.SettingValue = ssold.SettingValue
---- prvo malo proveriti pa onda update
--SELECT ssnew.SystemSettingID, ssnew.SettingName, ssnew.SettingValue, ssnew.SettingGroup, ssnew.Visible, ssnew.[ReadOnly]
--	  ,ssold.SystemSettingID, ssold.SettingName, ssold.SettingValue, ssold.SettingGroup, ssold.Visible, ssold.[ReadOnly]
FROM [IpsSmartGridConfiguration_DP_QA]..SystemSetting ssnew
FULL JOIN [IpsSmartGridConfiguration_DP_QA_ZaBrisanje]..SystemSetting ssold on ssnew.SystemSettingID = ssold.SystemSettingID
WHERE ssnew.SettingValue <> ssold.SettingValue
-- OR BINARY_CHECKSUM(ssnew.SettingName, ssnew.SettingValue, ssnew.SettingGroup, ssnew.Visible, ssnew.[ReadOnly]) <> BINARY_CHECKSUM(ssold.SettingName, ssold.SettingValue, ssold.SettingGroup, ssold.Visible, ssold.[ReadOnly])
GO

*/
```

---

## Appendix I — Invoke-DbUpdateScripts.ps1

```powershell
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

#--------------------------------------
# Script input - update before running
#--------------------------------------

param(
    [string]$ServerInstance = "RS-MATICD",
    [string]$Database = "IpsEnergy193_AVO",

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
}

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

        $connectionString = "Server=$serverInstance;Database=$database;Integrated Security=True"
        $connection = New-Object System.Data.SqlClient.SqlConnection($connectionString)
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
    # check administrator privileges
    if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
        Write-Host "[ERROR] Please run this script as an Administrator." -ForegroundColor Red
        exit 1
    }

    # check that Invoke-Sqlcmd is available (SqlServer module)
    if (-not (Get-Command Invoke-Sqlcmd -ErrorAction SilentlyContinue)) {
        Write-Host "[ERROR] Invoke-Sqlcmd not found. Install the SqlServer module: Install-Module SqlServer" -ForegroundColor Red
        exit 1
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
```

---

## Appendix J — New-SslCertBindingCommands.ps1

```powershell
<#
.SYNOPSIS
    Generates HTTP.SYS SSL certificate binding commands.

.DESCRIPTION
    Creates `netsh http add sslcert` commands for one or more
    hostname:port combinations using either a manually entered
    certificate thumbprint or an automatically detected certificate.
    If a binding already exists for a hostname:port, a matching
    `netsh http delete sslcert` command is generated before the add.

.NOTES
    - Run as Administrator when executing the generated commands.
    - The script generates commands only; it does not apply them.
    - Generated commands are also copied to the clipboard.
#>

# Ask for comma-separated hostname:port values
$InputLine = Read-Host "Enter hostname:port values (comma-separated)"

$AllEntries = @($InputLine -split ',' |
    ForEach-Object { $_.Trim() } |
    Where-Object { $_ })

$HostnamePorts = @($AllEntries |
    Where-Object { $_ -match '^[^:\s]+:(\d{1,5})$' -and [int]$Matches[1] -ge 1 -and [int]$Matches[1] -le 65535 } |
    Select-Object -Unique)

$Skipped = @($AllEntries | Where-Object { $_ -notin $HostnamePorts })
if ($Skipped.Count -gt 0) {
    Write-Host "Skipped invalid entries: $($Skipped -join ', ')" -ForegroundColor Yellow
}

if ($HostnamePorts.Count -eq 0) {
    Write-Host "No valid hostname:port entries provided." -ForegroundColor Red
    return
}

# Certificate selection
Write-Host "`nCertificate selection:"
Write-Host "1 - Enter certificate thumbprint manually"
Write-Host "2 - Auto-detect certificate by subject"

$Choice = Read-Host "Choose option (1 or 2)"

switch ($Choice) {
    "1" {
        $Thumbprint = Read-Host "Enter certificate thumbprint"
        # Remove spaces and hidden characters (e.g. when copied from the MMC Details tab)
        $Thumbprint = ($Thumbprint -replace '[^A-Fa-f0-9]', '').ToUpper()

        if ($Thumbprint -notmatch '^[A-F0-9]{40}$') {
            Write-Host "Invalid thumbprint format." -ForegroundColor Red
            return
        }

        if (-not (Test-Path "Cert:\LocalMachine\My\$Thumbprint")) {
            Write-Host "Certificate $Thumbprint not found in LocalMachine\My." -ForegroundColor Red
            return
        }

        $Cert = Get-Item "Cert:\LocalMachine\My\$Thumbprint"
    }

    "2" {
        $CertSubject = Read-Host "Enter part of certificate Subject (e.g. ips-energy.com)"

        $Cert = Get-ChildItem Cert:\LocalMachine\My |
                Where-Object {
                    $_.Subject -like "*$CertSubject*" -and
                    $_.NotAfter -gt (Get-Date) -and
                    $_.HasPrivateKey
                } |
                Sort-Object NotAfter -Descending |
                Select-Object -First 1

        if (-not $Cert) {
            Write-Host "No valid (non-expired, with private key) certificate found." -ForegroundColor Red
            return
        }

        $Thumbprint = $Cert.Thumbprint
    }

    default {
        Write-Host "Invalid choice." -ForegroundColor Red
        return
    }
}

# Show which certificate is used
Write-Host "`nUsing certificate:" -ForegroundColor Green
Write-Host "  Subject:    $($Cert.Subject)"
Write-Host "  Thumbprint: $($Cert.Thumbprint)"
Write-Host "  Expires:    $($Cert.NotAfter)"
if ($Cert.NotAfter -lt (Get-Date)) {
    Write-Host "  WARNING: this certificate is expired." -ForegroundColor Yellow
}
if (-not $Cert.HasPrivateKey) {
    Write-Host "  WARNING: this certificate has no private key." -ForegroundColor Yellow
}

$AppId = "{00000000-0000-0000-0000-000000000000}"
$Commands = @()

foreach ($Hp in $HostnamePorts) {
    # If a binding already exists, delete it first
    $Existing = netsh.exe http show sslcert hostnameport=$Hp 2>$null
    if ($Existing -match 'Certificate Hash') {
        $Commands += "netsh.exe http delete sslcert hostnameport=$Hp"
    }

    $Commands += "netsh.exe http add sslcert hostnameport=$Hp certhash=$Thumbprint appid=`"$AppId`" certstorename=MY"
}

Write-Host "`nGenerated commands:" -ForegroundColor Green
$Commands | ForEach-Object { Write-Host $_ -ForegroundColor Cyan }

$Commands | Set-Clipboard
Write-Host "`nCommands copied to clipboard." -ForegroundColor Green
```

---

## Appendix K — New-ExpiringCertCSRs.ps1

```powershell
<#
.SYNOPSIS
    Generates CSRs for expiring IIS SSL certificates.

.DESCRIPTION
    Finds IIS-bound SSL certificates that are expired or expiring within
    the configured number of days and generates matching Certificate
    Signing Requests (CSRs), preserving the original subject, key size
    and SAN entries (DNS and IP).

.NOTES
    - Run as Administrator.
    - CSR files and logs are saved to the configured output folder.
    - Each run creates a pending request + private key in
      certlm.msc > Certificate Enrollment Requests. Delete any you
      don't complete.
#>

# -----------------------------
# Verify Administrator (before anything else)
# -----------------------------
$currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal   = New-Object Security.Principal.WindowsPrincipal($currentUser)

if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "ERROR: Script must be run as Administrator." -ForegroundColor Red
    exit 1
}

Import-Module WebAdministration

# -----------------------------
# Configuration
# -----------------------------
$outputPath      = "C:\Temp\CSRRenewals"
$daysUntilExpire = 30

# Set to $true to ONLY process IIS-bound certs
$onlyIISBound = $true

# Stores to scan when $onlyIISBound = $false
$certStores = @("My", "WebHosting")

# Private key exportable? ($true if you move certs between servers)
$exportableKey = $true

# Minimum RSA key size (original key size is kept if larger)
$minKeyLength = 2048

# -----------------------------
# Prepare output folder
# -----------------------------
if (-not (Test-Path $outputPath)) {
    New-Item -Path $outputPath -ItemType Directory | Out-Null
}

# -----------------------------
# Logging
# -----------------------------
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$logFile   = Join-Path $outputPath "CSR_GenerationLog_$timestamp.txt"

function Write-Log {
    param([string]$Message)

    $time  = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $entry = "[$time] $Message"

    Write-Host $entry
    Add-Content -Path $logFile -Value $entry
}

Write-Log "=== Starting CSR generation process ==="

# -----------------------------
# Find expiring certificates
# -----------------------------
$cutoff = (Get-Date).AddDays($daysUntilExpire)
$certs  = @()

if ($onlyIISBound) {

    # Collect thumbprint + store from each https binding
    $bindings = Get-WebBinding | Where-Object { $_.protocol -eq 'https' -and $_.certificateHash }

    $bound = foreach ($binding in $bindings) {

        if ($binding.certificateHash -is [byte[]]) {
            $thumbprint = [System.BitConverter]::ToString($binding.certificateHash).Replace('-', '')
        }
        else {
            $thumbprint = $binding.certificateHash.ToString()
        }

        $store = if ($binding.certificateStoreName) { $binding.certificateStoreName } else { "My" }

        [PSCustomObject]@{
            Thumbprint = $thumbprint.Replace(' ', '').ToUpper()
            Store      = $store
        }
    }

    $bound = @($bound | Sort-Object Thumbprint, Store -Unique)

    foreach ($b in $bound) {
        $path = "Cert:\LocalMachine\$($b.Store)\$($b.Thumbprint)"

        if (Test-Path $path) {
            $c = Get-Item $path
            if ($c.NotAfter -lt $cutoff) { $certs += $c }
        }
        else {
            Write-Log "WARNING: Bound certificate $($b.Thumbprint) not found in store '$($b.Store)'."
        }
    }
}
else {

    foreach ($storeName in $certStores) {
        $path = "Cert:\LocalMachine\$storeName"
        if (Test-Path $path) {
            $certs += Get-ChildItem $path | Where-Object { $_.NotAfter -lt $cutoff }
        }
    }
}

$certs = @($certs | Sort-Object Thumbprint -Unique)

if ($certs.Count -eq 0) {
    Write-Log "No expiring certificates found."
    exit
}

Write-Log "Found $($certs.Count) expiring certificate(s)."

# -----------------------------
# Process certificates
# -----------------------------
foreach ($cert in $certs) {

    try {

        Write-Log "Processing certificate: $($cert.Subject) (expires $($cert.NotAfter))"

        # -----------------------------
        # Safe filename
        # -----------------------------
        $safeName = $cert.GetNameInfo(
            [System.Security.Cryptography.X509Certificates.X509NameType]::DnsName,
            $false
        )

        if ([string]::IsNullOrWhiteSpace($safeName)) {
            $safeName = $cert.Thumbprint.Substring(0, 8)
        }

        # Handle wildcard certs
        $safeName = $safeName.Replace('*', 'wildcard')

        # Remove invalid filename chars
        $safeName = $safeName -replace '[\\/:?"<>|]', '_'

        # Use expiry date instead of thumbprint
        $expiryDate = $cert.NotAfter.ToString("yyyyMMdd")
        $uniqueName = "$safeName-$expiryDate"

        $infPath = Join-Path $outputPath "$uniqueName.inf"
        $csrPath = Join-Path $outputPath "$uniqueName.csr"

        # -----------------------------
        # Extract SANs (by OID, not by language-dependent name)
        # -----------------------------
        $sanEntries = @()

        foreach ($extension in $cert.Extensions) {

            if ($extension.Oid.Value -eq '2.5.29.17') {

                $entries = $extension.Format($true) -split "`r?`n"

                foreach ($entry in $entries) {

                    if ($entry -match '^\s*DNS Name=(.+)$') {
                        $sanEntries += "DNS=$($matches[1].Trim())"
                    }
                    elseif ($entry -match '^\s*IP Address=(.+)$') {
                        $sanEntries += "IPAddress=$($matches[1].Trim())"
                    }
                }
            }
        }

        $sanEntries = @($sanEntries | Select-Object -Unique)

        if ($sanEntries.Count -gt 0) {
            Write-Log "Found SANs: $($sanEntries -join ', ')"
        }
        else {
            Write-Log "No SANs found."
        }

        # -----------------------------
        # Key size (keep original if larger than minimum)
        # -----------------------------
        $keyLength = $minKeyLength

        if ($cert.PublicKey.Oid.Value -eq '1.2.840.113549.1.1.1') {   # RSA
            $origSize = $cert.PublicKey.Key.KeySize
            if ($origSize -gt $keyLength) { $keyLength = $origSize }
        }
        else {
            Write-Log "WARNING: Original key is not RSA ($($cert.PublicKey.Oid.FriendlyName)). New CSR will use RSA $keyLength."
        }

        # -----------------------------
        # Build INF content
        # -----------------------------
        $subjectEscaped = $cert.Subject -replace '"', '""'
        $exportableText = if ($exportableKey) { "TRUE" } else { "FALSE" }

        $infContent = @"
[Version]
Signature="`$Windows NT`$"

[NewRequest]
Subject = "$subjectEscaped"
KeyAlgorithm = RSA
KeyLength = $keyLength
Exportable = $exportableText
MachineKeySet = TRUE
SMIME = FALSE
PrivateKeyArchive = FALSE
UserProtected = FALSE
UseExistingKeySet = FALSE
ProviderName = "Microsoft Software Key Storage Provider"
RequestType = PKCS10
KeyUsage = 0xa0
HashAlgorithm = SHA256
"@

        # -----------------------------
        # Add SANs
        # -----------------------------
        if ($sanEntries.Count -gt 0) {
            $infContent += "`r`n[Extensions]`r`n"
            $infContent += '2.5.29.17 = "{text}"' + "`r`n"
            $infContent += '_continue_ = "' + ($sanEntries -join '&') + '"' + "`r`n"
        }

        # -----------------------------
        # Write INF
        # -----------------------------
        Set-Content -Path $infPath -Value $infContent -Encoding ASCII
        Write-Log "INF file created: $infPath"

        # -----------------------------
        # Generate CSR
        #   -q = no popups, -f = overwrite existing files
        # -----------------------------
        $certreqOutput = & certreq.exe -new -q -f "$infPath" "$csrPath" 2>&1
        $exitCode = $LASTEXITCODE

        if ($exitCode -eq 0 -and (Test-Path $csrPath)) {
            Write-Log "CSR successfully generated: $csrPath"
        }
        else {
            Write-Log "ERROR: certreq.exe failed for $($cert.Subject). ExitCode=$exitCode"
            foreach ($line in $certreqOutput) {
                if ("$line".Trim()) { Write-Log "  certreq: $line" }
            }
        }
    }
    catch {
        Write-Log "ERROR processing certificate $($cert.Subject): $($_.Exception.Message)"
    }
}

Write-Log "=== CSR generation process completed ==="
Write-Log "Log file saved to: $logFile"

Write-Host ""
Write-Host "CSR generation completed."
Write-Host "Log file: $logFile"
```

---

## Appendix L — New-CSRFromList.ps1

```powershell
# -----------------------------
# Settings - update before running
# -----------------------------
$ListPath  = "C:\temp\csrlist.txt"            # hostnames, one per line
$CSRFolder = "C:\install\CSR\202310_CSR"      # where the .csr files are saved
$INFFolder = "C:\temp"                        # where the .inf files are saved

# Create the output folders if they don't exist
foreach ($Folder in @($CSRFolder, $INFFolder)) {
    if (-not (Test-Path $Folder)) { New-Item -Path $Folder -ItemType Directory -Force | Out-Null }
}

$CSRlist = Get-Content $ListPath

foreach ($CSR in $CSRlist) {
    Write-Host "Creating CertificateRequest (CSR) for $CSR `r "

    Invoke-Command -ScriptBlock {
        $CertName = $CSR
        $CSRPath = "$CSRFolder\$($CertName).csr"
        $INFPath = "$INFFolder\$($CertName).inf"
        $Signature = '$Windows NT$'

        $AlternativeNames = "$CSR"  # Add your desired Alternative Names here

        $INF = @"
[Version]
Signature="$Signature"

[NewRequest]
Subject = "CN=$CertName, OU=DICT, O=Distributie Energie Electrica Romania, L=Cluj-Napoca, S=Cluj, C=RO"
KeySpec = 1
KeyLength = 2048
Exportable = TRUE
MachineKeySet = TRUE
SMIME = False
PrivateKeyArchive = FALSE
UserProtected = FALSE
UseExistingKeySet = FALSE
ProviderName = "Microsoft RSA SChannel Cryptographic Provider"
ProviderType = 12
RequestType = PKCS10
KeyUsage = 0xa0

[EnhancedKeyUsageExtension]
OID=1.3.6.1.5.5.7.3.1

[Extensions]
2.5.29.17 = "{text}"
_continue_ = "DNS=$($AlternativeNames -join ', DNS=')"
"@

        Write-Host "Certificate Request is being generated `r "
        $INF | Out-File -FilePath $INFPath -Force
        # -q = no popups, -f = overwrite an existing .csr
        certreq -new -q -f $INFPath $CSRPath
    }

    Write-Output "Certificate Request has been generated"
}
```

---

## Appendix M — Manage services script

```powershell
# Define the patterns to match service names
$patterns = @("*WebApiService*", "*WebApi193Service*")

# Define the output directory and ensure it exists
$outputDir = "C:\Temp"    # Change if needed
if (-not (Test-Path -Path $outputDir)) {
    Write-Output "Creating directory $outputDir..."
    New-Item -Path $outputDir -ItemType Directory -Force | Out-Null
}

function Get-MatchingServices {
    param([string[]]$patterns)
    Get-CimInstance -ClassName Win32_Service | Where-Object {
        foreach ($pattern in $patterns) {
            if ($_.Name -like $pattern) { return $true }
        }
        return $false
    } | Sort-Object Name
}

function Get-ServiceExecutablePath {
    param ([string]$serviceName)
    try {
        $service = Get-CimInstance -ClassName Win32_Service -Filter "Name='$serviceName'"
        if ($service) {
            # Clean executable path: remove arguments and quotes
            $exe = $service.PathName
            if ($exe.StartsWith('"')) {
                # Extract quoted part only
                if ($exe -match '^"([^"]+)"') { $exe = $matches[1] }
            } else {
                # Unquoted path: take everything up to .exe (the path itself may contain spaces)
                if ($exe -match '^(.+?\.exe)') {
                    $exe = $matches[1]
                } else {
                    $exe = $exe.Split(' ')[0]
                }
            }
            return $exe
        } else {
            return "Service not found."
        }
    } catch {
        return "Error retrieving path: $_"
    }
}

function List-Services {
    param(
        [switch]$ShowOutput = $true
    )
    $services = Get-MatchingServices -patterns $patterns
    if ($services.Count -eq 0) {
        Write-Warning "No services found matching the patterns."
        return $null
    }

    $serviceDetails = @()
    if ($ShowOutput) {
        Write-Host "Services matching the patterns:`n" -ForegroundColor Cyan
    }

    for ($i = 0; $i -lt $services.Count; $i++) {
        $svc = $services[$i]
        $exePath = Get-ServiceExecutablePath -serviceName $svc.Name

        if ($ShowOutput) {
            Write-Host "$($i+1). Service Name: $($svc.Name)" -ForegroundColor Green
            Write-Host "   Display Name: $($svc.DisplayName)"
            Write-Host "   Status: $($svc.State)"
            Write-Host "   Executable Path: $exePath"
            Write-Host ("-" * 40)
        }

        $serviceDetails += [pscustomobject]@{
            "Index"          = $i + 1
            "Service Name"   = $svc.Name
            "Display Name"   = $svc.DisplayName
            "Status"         = $svc.State
            "Executable Path"= $exePath
        }
    }

    return $serviceDetails
}

function Start-Services {
    param (
        [Parameter(Mandatory=$true)]
        [array]$services
    )
    foreach ($service in $services) {
        if ($service.Status -ne 'Running') {
            if ([string]::IsNullOrWhiteSpace($service.'Service Name')) {
                Write-Warning "Service name is null or empty. Skipping..."
                continue
            }
            Write-Host "Starting service '$($service.'Service Name')'..." -ForegroundColor Cyan
            try {
                Start-Service -Name $service.'Service Name' -ErrorAction Stop
                Write-Host "Service '$($service.'Service Name')' started successfully." -ForegroundColor Green
            } catch {
                Write-Warning "Failed to start service '$($service.'Service Name')': $_"
            }
        } else {
            Write-Host "Service '$($service.'Service Name')' is already running." -ForegroundColor Yellow
        }
    }
}

function Stop-Services {
    param (
        [Parameter(Mandatory=$true)]
        [array]$services
    )
    foreach ($service in $services) {
        if ($service.Status -ne 'Stopped') {
            if ([string]::IsNullOrWhiteSpace($service.'Service Name')) {
                Write-Warning "Service name is null or empty. Skipping..."
                continue
            }
            Write-Host "Stopping service '$($service.'Service Name')'..." -ForegroundColor Cyan
            try {
                Stop-Service -Name $service.'Service Name' -ErrorAction Stop
                Write-Host "Service '$($service.'Service Name')' stopped successfully." -ForegroundColor Green
            } catch {
                Write-Warning "Failed to stop service '$($service.'Service Name')': $_"
            }
        } else {
            Write-Host "Service '$($service.'Service Name')' is already stopped." -ForegroundColor Yellow
        }
    }
}

function Export-ServiceDetails {
    param (
        [Parameter(Mandatory=$true)]
        [array]$services
    )
    $timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $outputFile = Join-Path -Path $outputDir -ChildPath "ServiceDetails_$timestamp.txt"

    try {
        $content = @()
        foreach ($svc in $services) {
            # Get executable path
            $exePath = $svc.'Executable Path'
            $version = "N/A"

            # Try to get version info if executable exists
            if ($exePath -and (Test-Path -Path $exePath)) {
                try {
                    $fileVersionInfo = (Get-Item $exePath).VersionInfo
                    $version = $fileVersionInfo.FileVersion
                } catch {
                    $version = "Error retrieving version"
                }
            }

            $content += "Service Name   : $($svc.'Service Name')"
            $content += "Display Name   : $($svc.'Display Name')"
            $content += "Status         : $($svc.Status)"
            $content += "Executable Path: $exePath"
            $content += "Version        : $version"
            $content += "-" * 40
        }
        $content | Out-File -FilePath $outputFile -Encoding UTF8
        Write-Host "Service details exported to $outputFile" -ForegroundColor Green
    } catch {
        Write-Warning "Failed to export service details: $_"
    }
}

function Check-ServiceStatus {
    param (
        [Parameter(Mandatory=$true)]
        [array]$services
    )
    if (-not $services) { return }

    do {
        $answer = Read-Host "Enter the number of services to display (type 'all' or press Enter for all)"
        if ([string]::IsNullOrWhiteSpace($answer) -or $answer.ToLower() -eq 'all') {
            $limit = $services.Count
            break
        }
        elseif ([int]::TryParse($answer, [ref]$limit)) {
            if ($limit -gt 0 -and $limit -le $services.Count) {
                break
            } else {
                Write-Host "Please enter a positive number up to $($services.Count), or 'all'." -ForegroundColor Yellow
            }
        }
        else {
            Write-Host "Invalid input. Please enter a valid number or 'all'." -ForegroundColor Yellow
        }
    } while ($true)

    Write-Host "`nCurrent status of services (showing $limit):" -ForegroundColor Cyan
    $services |
        Select-Object -First $limit |
        ForEach-Object {
            Write-Host "Service Name: $($_.'Service Name')"
            Write-Host "Status: $($_.Status)"
            Write-Host ("-" * 40)
        }
}

function Get-ServiceStartupDisplay {
    param ($ServiceName)
    try {
        $service = Get-CimInstance -ClassName Win32_Service -Filter "Name='$ServiceName'"
        if (-not $service) { return "Not Found" }

        $delayed = 0
        try {
            $delayed = (Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\$ServiceName" -Name "DelayedAutostart" -ErrorAction Stop).DelayedAutostart
        } catch { }

        if ($service.StartMode -eq "Auto" -and $delayed -eq 1) {
            return "Automatic (Delayed Start)"
        }
        elseif ($service.StartMode -eq "Auto") {
            return "Automatic"
        }
        else {
            return $service.StartMode
        }
    }
    catch {
        return "Error checking"
    }
}

function Change-StartupType {
    param (
        [Parameter(Mandatory=$true)]
        [array]$Services
    )

    Write-Host "`nFound $($Services.Count) matching service(s):`n" -ForegroundColor Cyan
    for ($i = 0; $i -lt $Services.Count; $i++) {
        $svc = $Services[$i]
        $displayType = Get-ServiceStartupDisplay -ServiceName $svc.Name
        Write-Host "$($i+1). $($svc.Name) (Current: $displayType)"
    }

    $selectedIndices = Read-Host "`nEnter the numbers of services to configure (comma-separated, or 'all')"
    if ($selectedIndices.ToLower() -eq "all") {
        $selectedServices = $Services
    } else {
        $indices = $selectedIndices -split ',' | ForEach-Object { $_.Trim() }
        $selectedServices = @()
        foreach ($i in $indices) {
            if ($i -match '^\d+$' -and [int]$i -ge 1 -and [int]$i -le $Services.Count) {
                $selectedServices += $Services[[int]$i - 1]
            } else {
                Write-Warning "Invalid selection: $i"
            }
        }
    }

    if ($selectedServices.Count -eq 0) {
        Write-Warning "No valid services selected. Exiting."
        return
    }

    Write-Host "`nSelect startup type:"
    Write-Host "1. Automatic"
    Write-Host "2. Automatic (Delayed Start)"
    Write-Host "3. Manual"
    Write-Host "4. Disabled"
    $startupChoice = Read-Host "Enter your choice (1-4)"

    $startupConfig = switch ($startupChoice) {
        "1" { @{Type = "Automatic"; StartMode = "Automatic"; Delayed = $false} }
        "2" { @{Type = "Automatic (Delayed Start)"; StartMode = "Automatic"; Delayed = $true} }
        "3" { @{Type = "Manual"; StartMode = "Manual"; Delayed = $false} }
        "4" { @{Type = "Disabled"; StartMode = "Disabled"; Delayed = $false} }
        default {
            Write-Warning "Invalid choice. Operation cancelled."
            return
        }
    }

    $confirm = Read-Host "Confirm setting startup type '$($startupConfig.Type)' for $($selectedServices.Count) service(s)? (Y/N)"
    if ($confirm.ToUpper() -ne 'Y') {
        Write-Host "Operation cancelled." -ForegroundColor Yellow
        return
    }

    foreach ($svc in $selectedServices) {
        Write-Host "Setting startup type of service '$($svc.Name)' to $($startupConfig.Type)..." -ForegroundColor Cyan
        try {
            Set-Service -Name $svc.Name -StartupType $startupConfig.StartMode -ErrorAction Stop
            $regPath = "HKLM:\SYSTEM\CurrentControlSet\Services\$($svc.Name)"
            if ($startupConfig.StartMode -eq "Automatic") {
                Set-ItemProperty -Path $regPath -Name DelayedAutostart -Value ([int]$startupConfig.Delayed) -ErrorAction Stop
            } else {
                if (Get-ItemProperty -Path $regPath -Name DelayedAutostart -ErrorAction SilentlyContinue) {
                    Remove-ItemProperty -Path $regPath -Name DelayedAutostart -ErrorAction SilentlyContinue
                }
            }
            Write-Host "Startup type set successfully." -ForegroundColor Green
        } catch {
            Write-Warning "Failed to set startup type for service '$($svc.Name)': $_"
        }
    }
}

function Show-Menu {
    do {
        Write-Host "`n===== Manage Services Menu =====" -ForegroundColor Cyan
        Write-Host "1. List all matching services"
        Write-Host "2. Start all stopped matching services"
        Write-Host "3. Stop all running matching services"
        Write-Host "4. Export matching services details to txt"
        Write-Host "5. Check status of services (limited display)"
        Write-Host "6. Change startup type of matching services"
        Write-Host "7. Exit"
        $choice = Read-Host "Enter your choice (1-7)"

        $services = Get-MatchingServices -patterns $patterns
        if (-not $services -or $services.Count -eq 0) {
            Write-Warning "No matching services found."
            if ($choice -ne "7") { continue }
        }

        switch ($choice) {
            "1" {
                # Out-Null: the formatted list is already shown, don't print the returned objects again
                List-Services -ShowOutput | Out-Null
            }
            "2" {
                $details = List-Services -ShowOutput:$false
                if ($details) { Start-Services -services $details }
            }
            "3" {
                $details = List-Services -ShowOutput:$false
                if ($details) { Stop-Services -services $details }
            }
            "4" {
                $details = List-Services -ShowOutput:$false
                if ($details) { Export-ServiceDetails -services $details }
            }
            "5" {
                $details = List-Services -ShowOutput:$false
                if ($details) { Check-ServiceStatus -services $details }
            }
            "6" {
                if ($services.Count -gt 0) {
                    Change-StartupType -Services $services
                } else {
                    Write-Warning "No matching services found."
                }
            }
            "7" {
                Write-Host "Exiting script..." -ForegroundColor Cyan
                # return (not break): break only leaves the switch, not the menu loop
                return
            }
            default {
                Write-Warning "Invalid choice. Please select a valid option (1-7)."
            }
        }
    } while ($true)
}

# Start the menu loop
Show-Menu
```

---

## Appendix N — Replace-ConfigValue.ps1

```powershell
<#
.SYNOPSIS
  Finds appsettings.json and config.js files and replaces "old" with "new" by default.

.EXAMPLE
  # Preview only (nothing is changed)
  .\Replace-ConfigValue.ps1 -Path "C:\inetpub\wwwroot"

.EXAMPLE
  # Actually make the changes (a .bak backup is created for each file)
  .\Replace-ConfigValue.ps1 -Path "C:\inetpub\wwwroot" -Apply
#>
param(
    [Parameter(Mandatory)][string]$Path,
    [string]$Find    = 'old',
    [string]$Replace = 'new',
    [string[]]$FileNames = @('appsettings.json', 'config.js'),
    [switch]$Apply
)

$pattern = [regex]::Escape($Find)
$stamp   = Get-Date -Format 'yyyyMMdd_HHmmss'

$files = Get-ChildItem -Path $Path -Recurse -File -Include $FileNames -ErrorAction SilentlyContinue

if (-not $files) {
    Write-Host "No matching files found under $Path" -ForegroundColor Yellow
    return
}

foreach ($file in $files) {
    $text  = [IO.File]::ReadAllText($file.FullName)
    $count = [regex]::Matches($text, $pattern, 'IgnoreCase').Count
    if ($count -eq 0) { continue }

    Write-Host "`n$($file.FullName)  ($count match(es))" -ForegroundColor Cyan
    Select-String -Path $file.FullName -Pattern $pattern | ForEach-Object {
        Write-Host ("  line {0}: {1}" -f $_.LineNumber, $_.Line.Trim())
    }

    if ($Apply) {
        # keep the original encoding (with or without BOM)
        $bytes  = [IO.File]::ReadAllBytes($file.FullName)
        $hasBom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF

        Copy-Item $file.FullName "$($file.FullName).bak_$stamp"
        $newText = [regex]::Replace($text, $pattern, $Replace, 'IgnoreCase')
        [IO.File]::WriteAllText($file.FullName, $newText, (New-Object Text.UTF8Encoding($hasBom)))
        Write-Host "  -> changed (backup: $($file.Name).bak_$stamp)" -ForegroundColor Green
    }
}

if (-not $Apply) {
    Write-Host "`nPreview only. Run again with -Apply to make the changes." -ForegroundColor Yellow
}
```

---

## Appendix O — Get-AppServerInfo.ps1

```powershell
<#
    Get-AppServerInfo.ps1
    Read-only: collects info about an app server and saves it to a text file.
    Run as Administrator on the app server (needed for IIS info).
    Usage:  .\Get-AppServerInfo.ps1
            .\Get-AppServerInfo.ps1 -OutFile C:\Temp\serverinfo.txt
#>
param(
    [string]$OutFile = "C:\Temp\ServerInfo_$($env:COMPUTERNAME)_$(Get-Date -Format yyyyMMdd_HHmm).txt"
)

# Make sure the output folder exists
$outDir = Split-Path $OutFile -Parent
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir -Force | Out-Null }

$report = New-Object System.Collections.Generic.List[string]
function Add-Section($title, $data) {
    $report.Add("")
    $report.Add("===== $title =====")
    if ($data) { $report.Add(($data | Out-String).TrimEnd()) } else { $report.Add("(nothing found)") }
}

# --- Basic machine / domain ---
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$fqdn = [System.Net.Dns]::GetHostEntry($env:COMPUTERNAME).HostName

Add-Section "MACHINE" ([pscustomobject]@{
    Hostname     = $env:COMPUTERNAME
    FQDN         = $fqdn
    Domain       = $cs.Domain
    PartOfDomain = $cs.PartOfDomain
    OS           = $os.Caption
    OSVersion    = $os.Version
    LastBoot     = $os.LastBootUpTime
    RAM_GB       = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
    CPUs         = $cs.NumberOfLogicalProcessors
} | Format-List)

# --- Network ---
Add-Section "IP ADDRESSES" (Get-NetIPAddress -AddressFamily IPv4 |
    Where-Object { $_.IPAddress -ne '127.0.0.1' } |
    Select-Object InterfaceAlias, IPAddress, PrefixLength | Format-Table -AutoSize)

Add-Section "DNS SERVERS" (Get-DnsClientServerAddress -AddressFamily IPv4 |
    Where-Object { $_.ServerAddresses } |
    Select-Object InterfaceAlias, ServerAddresses | Format-Table -AutoSize)

# --- Disks ---
Add-Section "DISKS" (Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{n='Size_GB';e={[math]::Round($_.Size/1GB,1)}},
        @{n='Free_GB';e={[math]::Round($_.FreeSpace/1GB,1)}} | Format-Table -AutoSize)

# --- IIS (only if installed) ---
if (Get-Module -ListAvailable -Name WebAdministration) {
    Import-Module WebAdministration

    Add-Section "IIS SITES + BINDINGS" (Get-Website | ForEach-Object {
        $site = $_
        $site.Bindings.Collection | ForEach-Object {
            [pscustomobject]@{
                Site     = $site.Name
                State    = $site.State
                Protocol = $_.protocol
                Binding  = $_.bindingInformation
                Path     = $site.PhysicalPath
            }
        }
    } | Format-Table -AutoSize)

    Add-Section "IIS APPLICATIONS" (Get-WebApplication | Select-Object @{n='Site';e={$_.GetParentElement().Attributes['name'].Value}}, Path, ApplicationPool, PhysicalPath | Format-Table -AutoSize)

    Add-Section "IIS APP POOLS" (Get-ChildItem IIS:\AppPools | Select-Object Name, State,
        managedRuntimeVersion,
        @{n='Identity';e={$_.processModel.identityType}},
        @{n='User';e={$_.processModel.userName}} | Format-Table -AutoSize)
} else {
    Add-Section "IIS" "IIS / WebAdministration module not found on this server"
}

# --- Certificates ---
Add-Section "CERTIFICATES (LocalMachine\My)" (Get-ChildItem Cert:\LocalMachine\My |
    Select-Object Subject, Thumbprint, NotAfter | Format-Table -AutoSize -Wrap)

# --- .NET ---
$netRelease = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue).Release
Add-Section ".NET FRAMEWORK 4.x RELEASE KEY" $netRelease
Add-Section ".NET (CORE) RUNTIMES" (& { try { dotnet --list-runtimes 2>$null } catch {} })

# --- App services (names starting with Ips) ---
Add-Section "IPS SERVICES" (Get-CimInstance Win32_Service |
    Where-Object { $_.Name -clike 'Ips*' -or $_.DisplayName -clike 'Ips*' } |
    Select-Object Name, DisplayName, State, StartMode, StartName, PathName | Format-Table -AutoSize -Wrap)

# --- Save ---
$report | Out-File -FilePath $OutFile -Encoding UTF8
Write-Host "Done. Saved to $OutFile" -ForegroundColor Green
```
