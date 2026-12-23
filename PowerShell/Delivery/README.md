# Fill the config files of a delivery

`Set-DeliveryConfig.ps1` fills hostnames, the SQL Server name and database names into the
config files of an IPS delivery. It writes filled **copies** to a new folder. It never changes
the delivery folder or anything that is installed.

## Where to run it

On any Windows machine that has the delivery folder: your PC or the server.
Do not point it at `wwwroot` or `ProgramData`. You copy the finished files there yourself (step 5).

## Before you start: unzip the delivery

The config script reads only normal folders, not archives. `Expand-Delivery.ps1` unzips every
`.zip` and `.7z` in the delivery, also archives inside archives:

```powershell
.\Expand-Delivery.ps1 -DeliveryPath "C:\Temp\Delivery" -Preview
.\Expand-Delivery.ps1 -DeliveryPath "C:\Temp\Delivery"
```

- `build.zip` becomes the folder `build` next to it. The archives are kept.
- If that folder already exists with files in it, the archive is skipped. Nothing is overwritten.
- `.7z` files (Publisher) may need 7-Zip installed, especially on older servers.
- Unzip by hand: `.rar` files and archives with a password.
- MobApp's zip must be called `build.zip`, otherwise the config script does not find its config.
- Progress bars show the whole delivery and the current archive. Without 7-Zip there is no bar for
  the files inside a `.7z`.
- Use a short folder such as `C:\Temp\Delivery`, because Windows limits the length of paths.

## Before you start: WebApi configs

Usually the configs of the WebApis (EAM, LAM, NIOM, NMM, OMS, MRI, Analysis) are not in the
delivery. They are created when you install the WebApi, so:

1. Install the WebApis first.
2. Copy the configs they created from `ProgramData` into the delivery folder, for example into a
   new subfolder `Installed WebApis`. The originals stay where they are and are your backup.
3. Check the file names. The script looks for names ending in `.service.instances.config`, and for
   `IpsMRI.WebApi.appsettings.json`. If the delivery has a file with the same name, use the
   installed one.

If you skip this, the report shows `File not found` for the WebApis.

## Steps

### 1. Make a settings file for the customer

Copy `environment.example.psd1`, for example to `environment.customer.psd1`, and fill it in:

- `SqlServer`: server name, `SERVER\INSTANCE` or `SERVER,1433`
- `Databases`: the database names on that server
- `Hosts`: only the hostname, such as `luna.customer.com`. No `https://`, port or path.

Leave a value empty (`''`) if you don't know it or the app is not installed. Those fields stay
as delivered and are listed in the report. Never put passwords in this file.

### 2. Preview

Shows every old and new value, writes nothing:

```powershell
.\Set-DeliveryConfig.ps1 -DeliveryPath "C:\Temp\Delivery" -SettingsPath .\environment.customer.psd1 -Preview
```

If Windows blocks the script, run this first (it only affects the current window):

```powershell
Set-ExecutionPolicy -Scope Process Bypass
```

### 3. Real run

```powershell
.\Set-DeliveryConfig.ps1 -DeliveryPath "C:\Temp\Delivery" -SettingsPath .\environment.customer.psd1
```

The result is in `C:\Temp\Delivery_configs`, with the same folders as the delivery. Use
`-OutputPath` for another folder. The script stops if the output folder already has files in it,
so your manual edits are never overwritten.

### 4. Check the report and finish by hand

Open `ConfigReport.csv` in the output folder.

| Status | Meaning |
|---|---|
| Changed | Filled in. Check the new value. |
| Already correct | Nothing to do. |
| No value set | Empty in your settings file. May still point to an old environment. |
| Check by hand | The script does not fill this field or file, or could not (for example `http://+:7790/`). |
| File not found | The delivery has no such file. Fine if the app is not part of it. |
| Field not found | The field is gone or renamed in this version. The script needs an update. |

Always by hand:

- scopes, client IDs, tenant IDs and app codes
- SQL logins, passwords, client secrets and API keys. The copies still contain the ones from the
  delivery, so treat the output folder as confidential.
- ports, if the customer does not use the delivered ones. In the Aggregator API check 7763 and
  7788: the WebApis in the delivery use 7762 (EAM) and 7778 (MRI).
- the database of `ExtraReportConnectionString` in Publisher
- other Luna settings: environment name, currency, query IDs, `CIM` or `ASSET`

### 5. Copy the files to where the apps read them

Back up the existing config first, every time.

**Web apps (IIS):** deploy the app, then copy its filled config over the one in the app's folder
in `wwwroot`.

**WebApis:** copy each filled config back to the place in `ProgramData` you took it from, then
restart its service.

**CimOms:** the delivery only has `appsettings.demo.json`. For an upgrade keep the existing
`appsettings.json` and follow the notes in the CimOms delivery folder. Use the filled demo file
only as an example.

## When a new delivery is different

If the report shows `Field not found`, or an unexpected `File not found`, change the `$rules`
list at the top of the script. Each line there is a field name and the setting that goes into it.
