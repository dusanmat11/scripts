# New-Delivery – Changes

## 2026-11-06 – All apps for every client

**Changed**
- `clients.csv` is now **one row per client** (`Client,Container`). Every client can get every application in `apps.csv`; new apps are available to all clients right away.
- Clients added: **Landsnet** (`landsnet`), **AEP** (`aep`).

**Fixed**
- **Failed copies went unnoticed.** Each copy's result is now checked. The first failed file stops the run with a red message (which file, why) and a hint to delete that one broken file by hand before rerunning.
- **Copy log** is written file by file with a new `Result` column, so it exists even if the run stops halfway.
- Release notes: removed a stray number printed to the console when the template lines are deleted.

---

## 2026-11-05 – First successful delivery copy

**Fixed**
- **SAS token was dropped when pasted.** The hidden prompt (`Read-Host -AsSecureString`) only reads one line; tokens copied from e-mails often contain a line break, so the token arrived empty or cut off and the token test failed.
  The token is now **read from the clipboard**: copy it, press Enter. Line breaks and spaces are removed automatically.
- **TLS 1.2** is switched on before the token test (Windows PowerShell 5.1 doesn't always use it by default).

**Added**
- A **full SAS URL** can be used too – only the part after `?` is kept.
- `Test-SasToken.ps1`: read-only check of the SAS token on one file, result in `SasTest.log` (signature hidden).

**Tested**
- First real copy from `ipsshare/publish` to the test container `01deliverytemplates` – all selected builds transferred. No empty folder entries in the client container.

---

## 2026-11-04 – Update Guide in the release notes

**Added**
- Optional **Update Guide** chapter in the release notes: *"Insert update guides for the delivered items? (y/n)"*. For each delivered app, its update steps are copied from the installation guide.
  - Apps sharing the same steps (IAM, all WebApis) get them once.
  - Each block shows **"Installation files: <numbered folder>"**.
  - Each block's step numbering starts at 1.
- `apps.csv`: new columns `GuideSection` and `GuideSubsection`.
- The installation guide is found automatically (any `.docx` with *Installation*, *Deployment* and *Guide* in the name).
- Clear messages when the Update Guide is skipped, and for apps without update steps.

**Changed**
- Switched to the new guide `IPS_SYSTEMS_Installation_and_Deployment_Guides_ENU_DRAFT.docx` (IPS template, apps as Heading 1, steps as Heading 2). The script works with any heading level.
- Guide (copy): chapter 6 now covers **IPS® Authorization Server** (title, intro, 6.1, Update), two text references updated.
- Guide (copy): new chapter **IPS®NMM Desktop Application → Update**.
- Guide (copy): MobApp Web Client headings changed from Heading 3 to Heading 2.
- Release notes template: *Release Notes* heading uses automatic numbering (was typed "3"), so the new chapter becomes 4.
- WebApis incl. **MRI** use *Upgrade Procedure → Reinstall the Upgraded Components*.

**Fixed**
- `Â®` instead of `®` in the generated document: scripts are now saved as **UTF-8 with BOM**.

---

## 2026-11-02 – Release notes and SAS token

**Added**
- `New-DeliveryNotes.ps1` + `ReleaseNotes-Template.docx`: creates the release notes (.docx) with Word – client, date, Document History with **initials**, Azure Storage folder, number of subfolders, delivered files list, PDF line, TOC.
- At the end of a dry run or real copy: *"Create the release notes document now? (y/n)"*.
- Delivery record `Delivery_<Client>_<date>.csv` is saved on **every** run (also manual CSV mode) and now includes `Container` and the numbered `Folder`.

**Changed**
- Copy step: the script no longer creates its own SAS (failed with *403 AuthorizationPermissionMismatch* – missing permission to create user delegation keys). It now uses a **read-only SAS token from IT**, tested on one file before copying.

**Notes**
- Az.Storage install conflict with the old AzureRM module → install with `-AllowClobber`.
- First dry run successful.

---

## 2026-10-30 – First version

**Added**
- `New-Delivery.ps1`: copies selected builds from `ipsshare/publish` to client containers in `ipscustomerdeliveries`, server side, with your Azure login.
- **Picker mode:** client → applications → build (last 10, newest first).
- **Manual CSV mode** (`-VersionsCsv`), rerun from a saved delivery.
- `apps.csv` (source paths, group, order, subfolder) and `clients.csv` (container, allowed apps per client).
- **Automatic numbering** of folders per delivery (`02. IPS®IAM/01. IPS®SecurityAdmin`), only counting what's delivered.
- Database folder question (`01.` added by hand).
- **Delivery folder** name suggestion (`yyyyMMdd_<n>th_Delivery`).
- Safety: no deletes, no container creation, no overwrites, full check before copying, `-DryRun`, y/n confirmation, copy log.
- `New-Delivery-README.md` and `New-Delivery-Prerequisites.md`.
