# New-Delivery – Prerequisites

Check these before running `New-Delivery.ps1` for the first time.

> The scripts use the **Az.Storage** PowerShell module. They do **not** use AzCopy.

---

## 1. PowerShell and Windows

```powershell
$PSVersionTable.PSVersion
```

- Windows PowerShell **5.1** or PowerShell **7+**.
- **Windows** is needed (picker windows use `Out-GridView`).
- **Microsoft Word** is needed for the release notes (`New-DeliveryNotes.ps1`).

---

## 2. Az.Storage module

### Check

```powershell
Get-Module -ListAvailable Az.Storage, Az.Accounts
```

### Install

```powershell
Install-Module Az.Storage -Scope CurrentUser
```

If asked about an untrusted repository (PSGallery), answer **Y**.

### If you get "The following commands are already available ... use -AllowClobber"

This means the old **AzureRM** module is installed. Install alongside it:

```powershell
Install-Module Az.Storage -Scope CurrentUser -AllowClobber
```

AzureRM and Az can't be loaded in the same PowerShell window. Run the scripts in a fresh window and make sure your profile doesn't load AzureRM. (AzureRM is retired; remove it if nothing else on the PC uses it.)

---

## 3. Script execution policy

If PowerShell says *"running scripts is disabled on this system"*:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
Unblock-File .\New-Delivery.ps1, .\New-DeliveryNotes.ps1, .\Test-SasToken.ps1
```

---

## 4. Azure login

```powershell
Connect-AzAccount
Get-AzContext
```

The scripts also open the login themselves if you're not signed in.

---

## 5. Access

### Your Azure account

| Storage account | Role | Scope | Why |
| --- | --- | --- | --- |
| `ipsshare` | **Storage Blob Data Reader** (at least) | storage account or `publish` | List the builds in `publish` |
| `ipscustomerdeliveries` | **Storage Blob Data Contributor** | storage account | Write files into the client containers |

Check in the Azure portal: storage account → **Access control (IAM)** → **Check access** → **View my access**. Scope *"This resource"* on the storage account = all containers.

> Roles like **Owner**, **Contributor** or **Reader** manage the storage account but don't give data access with your login. Storage Explorer may still work with those (it can use the account key), the scripts won't.

### SAS token for `ipsshare/publish`

The copy runs Azure to Azure, so Azure needs a read link to the source files. Ask IT for:

| Setting | Value |
| --- | --- |
| Storage account | `ipsshare` |
| Type | **Container SAS** (`sr=c`) for `publish` – direct (`sp=r`) or via a stored access policy (`si=...`) |
| Permissions | **Read** only |
| Protocol | HTTPS only |
| Allowed IP addresses | **none** (the read comes from Azure's servers, not your PC) |
| Expiry | a few months |

The token is **not** stored anywhere. Keep it in the e-mail (or a password manager) and copy it to the clipboard when the script asks.

*Alternative:* the **Storage Blob Delegator** role on `ipsshare` lets the script create its own short-lived links instead (would need a small script change back).

### Test the token

```powershell
.\Test-SasToken.ps1
```

Copy the token (or full SAS URL), press Enter when asked. It reads one file's details (read-only) and writes the result to `SasTest.log` (signature hidden). **"Works!"** = ready to copy.

---

## 6. Files in place

In one folder:

- `New-Delivery.ps1`, `New-DeliveryNotes.ps1`, `Test-SasToken.ps1`
- `apps.csv`, `clients.csv`
- `ReleaseNotes-Template.docx`
- the installation guide `.docx` (only one)

Encoding:

- CSV files: **CSV UTF-8**
- `.ps1` files: **UTF-8 with BOM** (otherwise `®` becomes `Â®` in the document)

---

## Checklist

- [ ] Windows, PowerShell 5.1 or 7+, Word installed
- [ ] Az.Storage and Az.Accounts installed
- [ ] Scripts allowed to run
- [ ] `Connect-AzAccount` works
- [ ] Storage Blob Data Reader on `ipsshare`
- [ ] Storage Blob Data Contributor on `ipscustomerdeliveries`
- [ ] SAS token for `ipsshare/publish` – `Test-SasToken.ps1` says **Works!**
- [ ] All files in one folder, CSVs UTF-8, scripts UTF-8 with BOM

Then start with a dry run:

```powershell
.\New-Delivery.ps1 -DryRun
```
