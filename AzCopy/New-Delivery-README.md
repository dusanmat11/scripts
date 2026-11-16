# New-Delivery – Client delivery automation

## What it does

This replaces the manual work in Azure Storage Explorer when creating a client delivery.

Instead of opening the `publish` container, finding the right versions by hand and copying them one by one, `New-Delivery.ps1`:

1. Lets you pick the **client**, the **applications** and the **build** (version) for each application.
2. Builds the **delivery folder** with the correct **numbered folders** (`02.`, `03.`, …) automatically.
3. Copies the picked builds from `ipsshare/publish` into the client's container in `ipscustomerdeliveries`.
4. Saves a **delivery record** (CSV) of what was delivered.
5. Offers to create the **release notes** document (`New-DeliveryNotes.ps1`), optionally with an **Update Guide** chapter.

The copy happens **inside Azure** (server side). Nothing is downloaded to your PC.

---

## Safety

| Rule | What it means |
| --- | --- |
| **Never deletes** | There is no delete command anywhere in the scripts. |
| **Never creates containers** | The client container must already exist. If it doesn't, the script stops. |
| **Never overwrites** | Files already in the client container are skipped. |
| **Read-only on publish** | Source files are only read. The SAS token is read-only too. |
| **Checks first, copies later** | If anything is wrong (missing build, unknown app, bad token), it stops before copying anything. No half-done deliveries. |
| **Asks before copying** | Shows the full plan and waits for `y`. |
| **Dry run** | `-DryRun` shows exactly what would happen without copying anything. |
| **Token never saved** | The SAS token is only kept in memory while the script runs. |
| **Templates and guide untouched** | The release notes are made from a copy of the template; the installation guide is only read. |

---

## Files

Keep all of these in the same folder:

| File | Purpose |
| --- | --- |
| `New-Delivery.ps1` | Copies the delivery. |
| `New-DeliveryNotes.ps1` | Creates the release notes (.docx) from a delivery record. |
| `Test-SasToken.ps1` | Checks the SAS token on one file (read-only). Only needed for troubleshooting. |
| `apps.csv` | All applications: where they are in `publish`, which folder they go to, and which update steps belong to them. |
| `clients.csv` | Which container each client uses. |
| `ReleaseNotes-Template.docx` | Release notes template with placeholders (`{{CLIENT}}`, `{{DATE}}`, …). |
| `IPS_SYSTEMS_Installation_and_Deployment_Guides_ENU_DRAFT.docx` | Installation guide, used for the Update Guide chapter. Any `.docx` with *Installation*, *Deployment* and *Guide* in the name is found. Keep only one in the folder. |

> **Encoding:**
> - Save CSV files as **CSV UTF-8** (in Excel: *Save As → CSV UTF-8*), otherwise the `®` character breaks and paths aren't found.
> - Save `.ps1` files as **UTF-8 with BOM** (Notepad: *Save As → Encoding: UTF-8 with BOM*), otherwise `®` shows up as `Â®` in the generated document.

### apps.csv

| Column | Meaning | Example |
| --- | --- | --- |
| `Application` | Name of the application (shown in the picker). | `EAM WebApi` |
| `SourcePath` | Path inside `publish` that holds the build folders. | `IPS®WebApi/IPS®EAM.WebApi/Builds` |
| `Order` | Position of the group in the delivery. | `4` |
| `Group` | Top folder in the delivery. | `IPS®WebApis` |
| `Subfolder` | Folder inside the group. Empty = no subfolder. | `IPS®EAM WebApi` |
| `GuideSection` | Chapter in the installation guide for this app. Empty = no update steps. | `Upgrade Procedure` |
| `GuideSubsection` | Heading inside that chapter with the update steps. | `Reinstall the Upgraded Components` |

Applications inside the same group are numbered in the order they appear in `apps.csv`. To change the order, move the lines.

**Group order used:**

| Order | Group |
| --- | --- |
| 1 | Database (`01. IPS®Systems Databases and Script`) – added by hand |
| 2 | Windows apps – each in its own folder (`IPS®ENERGY`, `IPS®SmartGridDI`, `IPS®NMM`) |
| 3 | `IPS®IAM` – IdentityProvider, SecurityAdmin, AuthorizationServer |
| 4 | `IPS®WebApis` – EAM, LAM, NIOM, NMM, OMS, DAS, MRI |
| 5 | `IPS®Luna` |
| 6 | `IPS®AIP` – AIP Client, AIP API |
| 7 | `IPS®MobApp` – MobApp, AggregatorApi |
| 8 | Standalone: `IPS®Cort`, `IPS®Scheduler`, `IPS®Publisher`, `IPS®CimOms`, `IPS®SGDI-WEB`, `IPS®ServiceDiscovery` |

### clients.csv

| Column | Meaning | Example |
| --- | --- | --- |
| `Client` | Name of the client (picker, file names, release notes). | `AEP` |
| `Container` | The real blob container in `ipscustomerdeliveries`. | `aep` |

One row per client. Every client can receive every application in `apps.csv`.

---

## How numbering works

Numbers are worked out automatically and **only count what is in this delivery**.

Example: you pick SecurityAdmin, EAM WebApi and Luna, and you add the database folder by hand:

```
20261102_7th_Delivery/
  01. IPS®Systems Databases and Script      ← you add this by hand
  02. IPS®IAM/
        01. IPS®SecurityAdmin/<Build>/...
  03. IPS®WebApis/
        01. IPS®EAM WebApi/<Build>/...
  04. IPS®Luna/<Build>/...
```

The build folder (for example `Build_2026-10-30_v3.109.1`) is kept, so the version is visible in the client container. Folders don't need to be created beforehand: in blob storage a folder is just part of the file path.

---

## How to run it

See **New-Delivery-Prerequisites.md** before the first run.

### Option 1 – Picker (recommended)

```powershell
.\New-Delivery.ps1 -DryRun     # check first
.\New-Delivery.ps1             # real run
```

1. **Pick the client.**
2. **Pick the applications** (Ctrl+click for multiple; type in *Filter* to search).
3. **Pick a build** for each application. The last 10 builds are shown, newest first.
4. **Database folder?** `y` if you add `01.` by hand (numbering starts at `02.`), `n` otherwise.
5. **Delivery folder name.** A name like `20261102_7th_Delivery` is suggested (it counts earlier deliveries). Press Enter to accept or type your own.
6. **Check the plan** – application, where it goes, how many files. The delivery record is saved now.
7. *Dry run stops here* (and offers the release notes).
8. **SAS token:** copy the token (or the full SAS URL) from the e-mail, then press **Enter** when asked. It's read from the clipboard; line breaks and spaces are removed automatically.
9. The token is **tested on one file**. If it fails, the script stops and nothing is copied.
10. **Confirm with `y`** to copy.
11. After copying: **Create the release notes document now? (y/n)**

### Option 2 – Manual CSV

```
Client,Application,Build,DeliveryFolder
TestClient,EAM WebApi,Build_2026-10-30_v3.109.1,20261102_7th_Delivery
TestClient,Luna,<exact build folder name>,20261102_7th_Delivery
```

- `Build` must be the **exact build folder name** (copy it from Storage Explorer).
- `DeliveryFolder` is optional. If it's missing, the script asks for it.
- Only one client per file.
- A saved delivery record (`Delivery_<Client>_<date>.csv`) can be used here to rerun a delivery.

```powershell
.\New-Delivery.ps1 -VersionsCsv .\delivery.csv -DryRun
.\New-Delivery.ps1 -VersionsCsv .\delivery.csv
```

### New-Delivery.ps1 parameters

| Parameter | What it does |
| --- | --- |
| `-DryRun` | Show the plan only, copy nothing. |
| `-VersionsCsv <file>` | Manual CSV mode instead of the picker. |
| `-Client <name>` | Skip the client picker. |
| `-DeliveryFolder <name>` | Skip the delivery folder question. |
| `-StartAt 2` / `-StartAt 1` | Skip the database question (2 = database added by hand, 1 = no database folder). |
| `-BuildsToShow <n>` | How many builds the picker shows (default 10). |
| `-SourceSas <securestring>` | Give the token directly instead of the clipboard. |

---

## Release notes (New-DeliveryNotes.ps1)

Offered automatically at the end of a dry run or a real copy. Can also be run on its own:

```powershell
.\New-DeliveryNotes.ps1                                          # uses the newest Delivery_*.csv here
.\New-DeliveryNotes.ps1 -DeliveryCsv .\Delivery_TestClient_2026-11-05_1830.csv
```

Needs **Word** installed. It asks for your **initials** (Enter = `DMA`) and whether to **insert update guides**.

**Filled in automatically:**

- client name and date (title page, header, text, file name)
- Document History row (`1.0 | date | Initial version | initials`)
- Azure Storage folder (`<container>/<delivery folder>/`)
- number of subfolders ("four (4)"), including the database folder when numbering starts at `02.`
- the delivered files list, with folders and builds
- the PDF file name line and the Release Notes line
- table of contents

**Update Guide chapter (optional):** for each delivered app, the update steps are copied from the installation guide into a new chapter *4 Update Guide*:

```
4 Update Guide
  4.1 IPS®NMM
      Installation files: 02. IPS®NMM
      1. Back up IpsNmm.dll.config ...
  4.2 IPS®IdentityProvider, IPS®SecurityAdmin, IPS®AuthorizationServer
      Installation files: 03. IPS®IAM/01. ..., 03. IPS®IAM/02. ..., 03. IPS®IAM/03. ...
      1. Stop the site and its application pool.
      ...
```

- Apps that share the same steps (IAM, all WebApis) get them **once**.
- Each block starts its numbering at 1.
- Which steps belong to which app is set in `apps.csv` (`GuideSection` / `GuideSubsection`). If a heading in the guide is renamed, update it there too, otherwise that block is skipped (with a message).
- Apps without update steps are listed in the console. Currently: **SmartGridDI Windows App**.
- WebApis (incl. MRI) use *Upgrade Procedure → Reinstall the Upgraded Components*.

| Parameter | What it does |
| --- | --- |
| `-DeliveryCsv <file>` | Delivery record to use. |
| `-Initials <xx>` | Skip the initials question. |
| `-Date <date>` | Delivery date (default today). |
| `-Guides ask\|yes\|no` | Update Guide chapter: ask (default), always, never. |
| `-GuideDocx <file>` | Use a specific installation guide. |
| `-OutputFolder <folder>` | Where the .docx is saved (default current folder). |

**Still manual:** the Figure 1 screenshot, then save as PDF and upload it to the delivery folder root.

---

## Output files

| File | When | Content |
| --- | --- | --- |
| `Delivery_<Client>_<date>.csv` | Every run (also dry run) | Delivery record: client, container, app, build, delivery folder, numbered folder. Used for rerun and release notes. |
| `CopyLog_<Client>_<date>.csv` | After a real copy | Every file that was copied, where it went, and the `Result` (`Success` or why it failed). Written file by file, so it's there even if the run stops. |
| `IPS®SYSTEMS - <Client> Delivery - <date> - Release Notes.docx` | When you create release notes | The release notes. Never overwritten (a time is added if the name exists). |
| `SasTest.log` | `Test-SasToken.ps1` | Token test result (signature hidden). |

---

## Adding things later

- **New application:** add a line to `apps.csv` (name, path, order, group, subfolder, guide section). All clients get it right away.
- **New client:** add one row to `clients.csv` (name, container). Create the container yourself first.
- **Change folder names or order:** edit `apps.csv`. No script changes needed.
- **Update steps for an app:** add an *Update* heading under the app's chapter in the guide and fill `GuideSection` / `GuideSubsection`.

---

## Troubleshooting

| Message | Likely cause |
| --- | --- |
| `Container '...' does not exist` | Create the container in `ipscustomerdeliveries` first. |
| `Nothing found under '...'` / `No build folders found` | Wrong `SourcePath` in `apps.csv`, or CSV not saved as UTF-8. |
| `Build '...' not found` | Build folder name in the manual CSV doesn't match exactly. |
| `Client '...' is not in clients.csv` | Add a row for that client to `clients.csv`. |
| `The SAS token doesn't work for 'publish'` | Token not on the clipboard, expired, or wrong container. Run `.\Test-SasToken.ps1` and check `SasTest.log`. |
| `No SAS token found on the clipboard` | Copy the token first, then press Enter. |
| `Â®` instead of `®` in the document | Script not saved as UTF-8 with BOM. |
| No Update Guide question | Guide `.docx` not in the folder, or none of the delivered apps have update steps (the script says which). |
| Step numbering continues (6, 7, 8…) in the Update Guide | Right-click the number → *Restart at 1*. The script shows a message if it couldn't fix it. |
| `Copy FAILED for: ...` | The copy stops at the first failed file; the reason is shown and in the copy log. A broken file may be left at that path – delete that one file in Storage Explorer before rerunning, otherwise the rerun skips it as "already there". |
| `Copy FAILED` with 403 (after the token test) | Missing **Storage Blob Data Contributor** on `ipscustomerdeliveries`. |

---

## Not covered yet

- Database folder (`01.`) – added by hand.
- Figure 1 screenshot, PDF export and upload of the release notes.
- GEAM API, GEAM Client and SmartGridDI Web Service – not in `apps.csv` yet.
- Update steps for the SmartGridDI Windows app.
- WebApis have no own *Update* section in the guide yet (they reuse the general reinstall steps).
