# New-Delivery.ps1 – Prerequisites

Before running `New-Delivery.ps1` for the first time, check the items below.

> The script uses the **Az.Storage** PowerShell module. It does **not** use AzCopy (AzCopy is a separate .exe tool, not needed here).

---

## 1. PowerShell version

```powershell
$PSVersionTable.PSVersion
```

- Windows PowerShell **5.1** or PowerShell **7+** both work.
- The picker windows (`Out-GridView`) need **Windows**.

---

## 2. Az.Storage module

### Check if it's installed

```powershell
Get-Module -ListAvailable Az.Storage
```

- A version is shown → installed, go to step 3.
- Nothing is shown → install it.

### Install

```powershell
Install-Module Az.Storage -Scope CurrentUser
```

If asked about an untrusted repository (PSGallery), answer **Y** (Yes).

### Update (optional)

```powershell
Update-Module Az.Storage
```

---

## 3. Az.Accounts module (login)

Installed automatically together with Az.Storage. To check:

```powershell
Get-Module -ListAvailable Az.Accounts
```

If missing:

```powershell
Install-Module Az.Accounts -Scope CurrentUser
```

---

## 4. Script execution policy

If PowerShell says *"running scripts is disabled on this system"*, check the policy:

```powershell
Get-ExecutionPolicy -Scope CurrentUser
```

If it's `Restricted` or `Undefined`, allow local scripts for your user only:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

If the script file was downloaded (e.g. from email or the browser), unblock it:

```powershell
Unblock-File .\New-Delivery.ps1
```

---

## 5. Azure login test

```powershell
Connect-AzAccount
Get-AzContext
```

`Get-AzContext` should show your account and subscription.

---

## 6. Storage access

Your Azure account needs these roles:

| Storage account           | Role needed                                   | Why                               |
| ------------------------- | --------------------------------------------- | --------------------------------- |
| `ipsshare`              | **Storage Blob Data Reader** (at least) | Read builds from `publish`      |
| `ipscustomerdeliveries` | **Storage Blob Data Contributor**       | Copy files into client containers |

Quick test (read-only, changes nothing):

```powershell
$src  = New-AzStorageContext -StorageAccountName ipsshare -UseConnectedAccount
$dest = New-AzStorageContext -StorageAccountName ipscustomerdeliveries -UseConnectedAccount

Get-AzStorageBlob -Container publish -Context $src -MaxCount 5 | Select-Object Name
Get-AzStorageContainer -Context $dest | Select-Object Name
```

- Both commands list something → access is fine.
- An authorization / 403 error → the role is missing on that storage account. Ask whoever manages Azure access to add it.

> Note: if Storage Explorer works with your login, access is most likely fine. Role changes in Azure can take a few minutes to apply.

---

## 7. Files in place

Keep these in the same folder:

- `New-Delivery.ps1`
- `apps.csv`
- `clients.csv`

CSV files must be saved as **CSV UTF-8** (because of the `®` character).

---

## Checklist

- [ ] PowerShell 5.1 or 7+ on Windows
- [ ] Az.Storage installed
- [ ] Az.Accounts installed
- [ ] Scripts allowed to run
- [ ] `Connect-AzAccount` works
- [ ] Read access on `ipsshare`
- [ ] Write access on `ipscustomerdeliveries`
- [ ] Script and CSV files in the same folder, CSVs saved as UTF-8

When all are ticked, start with a dry run:

```powershell
.\New-Delivery.ps1 -DryRun
```
