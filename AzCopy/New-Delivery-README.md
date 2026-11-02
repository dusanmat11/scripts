# New-Delivery.ps1 – Client delivery automation

## What it does

`New-Delivery.ps1` replaces the manual work in Azure Storage Explorer when creating a client delivery.

Instead of opening the `publish` container, finding the right versions by hand and copying them one by one, the script:

1. Lets you pick the **client**, the **applications** and the **build** (version) for each application.
2. Builds the **delivery folder** with the correct **numbered folders** (`02.`, `03.`, …) automatically.
3. Copies the picked builds from `ipsshare/publish` into the client's container in `ipscustomerdeliveries`.
4. Saves a record of what was delivered.

The copy happens **inside Azure** (server side). Nothing is downloaded to your PC.

---

## Safety

The script is built to be safe by default:

| Rule                                 | What it means                                                                                                       |
| ------------------------------------ | ------------------------------------------------------------------------------------------------------------------- |
| **Never deletes**              | There is no delete command anywhere in the script.                                                                  |
| **Never creates containers**   | The client container must already exist. If it doesn't, the script stops.                                           |
| **Never overwrites**           | Files already in the client container are skipped.                                                                  |
| **Read-only on publish**       | Source files in `publish` are only read, never changed or moved.                                                  |
| **Checks first, copies later** | If anything is wrong (missing build, unknown app, etc.), it stops before copying anything. No half-done deliveries. |
| **Asks before copying**        | Shows the full plan and waits for `y`.                                                                            |
| **Dry run**                    | `-DryRun` shows exactly what would happen without copying anything.                                               |

---

## Files

Keep all of these in the same folder:

| File                 | Purpose                                                                                                 |
| -------------------- | ------------------------------------------------------------------------------------------------------- |
| `New-Delivery.ps1` | The script.                                                                                             |
| `apps.csv`         | All applications: where they are in `publish` and which folder they go to in a delivery. Set up once. |
| `clients.csv`      | Which container each client uses and which applications they can receive.                               |
| `delivery.csv`     | Optional. Used for the manual CSV mode.                                                                 |

> **Important:** save CSV files as **CSV UTF-8** (in Excel: *Save As → CSV UTF-8*). Otherwise the `®` character gets broken and paths won't be found.

### apps.csv

| Column          | Meaning                                               | Example                                |
| --------------- | ----------------------------------------------------- | -------------------------------------- |
| `Application` | Name of the application (shown in the picker).        | `EAM WebApi`                         |
| `SourcePath`  | Path inside `publish` that holds the build folders. | `IPS®WebApi/IPS®EAM.WebApi/Builds` |
| `Order`       | Position of the group in the delivery.                | `4`                                  |
| `Group`       | Top folder in the delivery.                           | `IPS®WebApis`                       |
| `Subfolder`   | Folder inside the group. Empty = no subfolder.        | `IPS®EAM WebApi`                    |

Applications inside the same group are numbered in the order they appear in `apps.csv`. To change the order, just move the lines.

**Group order used:**

| Order | Group                                                                                                                            |
| ----- | -------------------------------------------------------------------------------------------------------------------------------- |
| 1     | Database (`01. IPS®Systems Databases and Script`) – added by hand                                                            |
| 2     | Windows apps – each in its own folder (`IPS®ENERGY`, `IPS®SmartGridDI`, `IPS®NMM`)                                     |
| 3     | `IPS®IAM` – IdentityProvider, SecurityAdmin, AuthorizationServer                                                             |
| 4     | `IPS®WebApis` – EAM, LAM, NIOM, NMM, OMS, DAS, MRI                                                                           |
| 5     | `IPS®Luna`                                                                                                                    |
| 6     | `IPS®AIP` – AIP Client, AIP API                                                                                              |
| 7     | `IPS®MobApp` – MobApp, AggregatorApi                                                                                         |
| 8     | Standalone: `IPS®Cort`, `IPS®Scheduler`, `IPS®Publisher`, `IPS®CimOms`, `IPS®SGDI-WEB`, `IPS®ServiceDiscovery` |

### clients.csv

| Column          | Meaning                                                                            | Example                 |
| --------------- | ---------------------------------------------------------------------------------- | ----------------------- |
| `Client`      | Just a name/label (used in the picker and file names). Same spelling on every row. | `TestClient`          |
| `Container`   | The real blob container in `ipscustomerdeliveries`.                              | `01deliverytemplates` |
| `Application` | An application this client can receive (must match `apps.csv`).                  | `Luna`                |

One row per application per client. Only applications listed here are offered in the picker for that client.

---

## How numbering works

Numbers are worked out automatically and **only count what is in this delivery**. You never type a number.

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

The build folder (for example `Build_2026-10-30_v3.109.1`) is kept, so the version is visible in the client container.

Folders don't need to be created beforehand. In blob storage a folder is just part of the file path, so it appears automatically when the files are copied.

---

## How to run it

### Before the first run

- Install the Azure module: `Install-Module Az.Storage`
- Your Azure account needs:
  - **Storage Blob Data Reader** on `ipsshare`
  - **Storage Blob Data Contributor** on `ipscustomerdeliveries`

### Option 1 – Picker (recommended)

```powershell
.\New-Delivery.ps1 -DryRun     # check first
.\New-Delivery.ps1             # real run
```

Steps:

1. **Pick the client.**
2. **Pick the applications** (Ctrl+click for multiple).
3. **Pick a build** for each application. The last 10 builds are shown, newest first.
4. **Database folder?** Answer `y` if you will add `01.` by hand (numbering starts at `02.`), `n` otherwise.
5. **Delivery folder name.** A name like `20261102_7th_Delivery` is suggested (it counts earlier deliveries in the container). Press Enter to accept or type your own.
6. **Check the plan** – application, where it goes, how many files.
7. **Confirm with `y`** to copy (not asked in dry run).

Your picks are saved as `Delivery_<Client>_<date>.csv`, so the same delivery can be rerun later with Option 2.

### Option 2 – Manual CSV

Fill a CSV like this:

```
Client,Application,Build,DeliveryFolder
TestClient,EAM WebApi,Build_2026-10-30_v3.109.1,20261102_7th_Delivery
TestClient,Luna,<exact build folder name>,20261102_7th_Delivery
```

- `Build` must be the **exact build folder name** (copy it from Storage Explorer).
- `DeliveryFolder` is optional. If it's missing, the script asks for it.
- Only one client per file.

```powershell
.\New-Delivery.ps1 -VersionsCsv .\delivery.csv -DryRun
.\New-Delivery.ps1 -VersionsCsv .\delivery.csv
```

### Useful parameters

| Parameter                       | What it does                                                                     |
| ------------------------------- | -------------------------------------------------------------------------------- |
| `-DryRun`                     | Show the plan only, copy nothing.                                                |
| `-VersionsCsv <file>`         | Use manual CSV mode instead of the picker.                                       |
| `-Client <name>`              | Skip the client picker.                                                          |
| `-DeliveryFolder <name>`      | Skip the delivery folder question.                                               |
| `-StartAt 2` / `-StartAt 1` | Skip the database question (2 = database added by hand, 1 = no database folder). |

---

## Output files

| File                             | When              | Content                                              |
| -------------------------------- | ----------------- | ---------------------------------------------------- |
| `Delivery_<Client>_<date>.csv` | Picker mode       | Your picks. Can be used again with `-VersionsCsv`. |
| `CopyLog_<Client>_<date>.csv`  | After a real copy | Every file that was copied and where it went.        |

---

## Adding things later

- **New application:** add a line to `apps.csv` (name, path, order, group, subfolder) and add it to the clients in `clients.csv`.
- **New client:** add rows to `clients.csv` with the client name, its container and the applications it can receive. Create the container yourself first.
- **Change folder names or order:** edit `apps.csv`. No script changes needed.

---

## Troubleshooting

| Message                                                    | Likely cause                                                                            |
| ---------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| `Container '...' does not exist`                         | Create the container in `ipscustomerdeliveries` first.                                |
| `Nothing found under '...'` / `No build folders found` | Wrong `SourcePath` in `apps.csv`, or the CSV wasn't saved as UTF-8 (`®` broken). |
| `Build '...' not found`                                  | Build folder name in the manual CSV doesn't match exactly.                              |
| `... is not set up for <client>`                         | Application missing for that client in `clients.csv`.                                 |
| Permission / SAS error                                     | Missing **Storage Blob Data Reader** on `ipsshare`.                             |

---

## Not covered yet

- Database folder (`01.`) – added by hand.
- Delivery release notes document – planned next (fill client, date and versions into the Word template).
- Figure 1 screenshot in the release notes – manual.
