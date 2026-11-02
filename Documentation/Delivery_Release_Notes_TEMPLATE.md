# IPS®SYSTEMS – Delivery and release notes – {{DELIVERY_DATE}} – for {{CUSTOMER}}

<!--
HOW TO USE THIS TEMPLATE
1. Replace every {{PLACEHOLDER}} with the value for this delivery.
   - {{DELIVERY_DATE}}        e.g. 2026-10-30   (yyyy-mm-dd)
   - {{DELIVERY_DATE_DOTS}}   e.g. 30.10.2026   (dd.mm.yyyy, for Document History)
   - {{DELIVERY_FOLDER}}      e.g. 20261030_7th_Delivery
   - {{AUTHOR}}               e.g. DMA
   - {{CUSTOMER}}             e.g. AEP
   - {{..._VERSION}}          version of each delivered component
   - {{..._FOLDER}}           delivery subfolder of each component, e.g. 03. IPS®Luna
2. Delete the lines / sections of components that are NOT in this delivery
   (Delivered Files list, chapter 3.x and chapter 4.x).
3. Keep the order of components the same as the folder order in Figure 1,
   then renumber chapters 3.x / 4.x.
4. [SCREENSHOT: ...] marks where a screenshot goes.
-->

## Document History

| Version | Date (dd/mm/yyyy) | Chapter and Changes | Name |
|---|---|---|---|
| 1.0 | {{DELIVERY_DATE_DOTS}} | Initial version | {{AUTHOR}} |

---

## 1 Prerequisites

This delivery is a common delivery for all projects.

The database update scripts are common and generated based on previous delivered IPS®ENERGY database update.

> **IMPORTANT** It is strongly recommended to create a database backup before and after the script executions.

---

## 2 Delivered Files

The files delivered are located on Azure Storage site as shown below.

Azure Storage folder: `{{CUSTOMER}}/_delivery/{{DELIVERY_FOLDER}}/`

[SCREENSHOT: delivery root folder]
*Figure 1: IPS Delivery folder content*

The delivered items are in the root and subfolders:

- **IPS®ENERGY Database Scripts** folder contains the database update scripts.
- **IPS®ENERGY** contains installation files for the IPS®ENERGY desktop application version {{IPSENERGY_VERSION}}
- **IPS®IdentityProvider** contains installation files for IPS®Identity Provider version {{IDP_VERSION}} and IPS®SecurityAdmin version {{SECURITYADMIN_VERSION}}
- **IPS® WebApis** contains installation files for:
  - IPS®EAMWebApi version {{EAM_VERSION}}
  - IPS®MRIWebApi version {{MRI_VERSION}}
  - IPS®NMMWebApi version {{NMM_VERSION}}
  - IPS®OMSWebApi version {{OMS_VERSION}}
  - IPS®NIOMWebApi version {{NIOM_VERSION}}
  - IPS®AnalysisWebApi (DAS) version {{DAS_VERSION}}
- **IPS®LUNA** contains installation files for IPS®LUNA client application version {{LUNA_VERSION}}
- **IPS®CimOms** contains installation files for IPS®CimOms version {{CIMOMS_VERSION}}
- **IPS®Publisher** contains installation files for IPS®Publisher version {{PUBLISHER_VERSION}} (Release {{PUBLISHER_RELEASE}})
- **IPS®SmartGridDI** contains installation files for IPS®SmartGridDI version {{SGDI_VERSION}}
- **IPS®SmartGridDI WebService** contains installation files for IPS®SmartGridDI WebService version {{SGDI_WS_VERSION}}
- **IPS®SmartGridDI Web Client** contains installation files for IPS®SmartGridDI Web Client version {{SGDI_WEBCLIENT_VERSION}}
- **IPS®ServiceDiscovery** contains installation files for IPS®ServiceDiscovery version {{SERVICEDISCOVERY_VERSION}}
- **IPS®AggregatorApi-MobApi** contains installation files for IPS®AggregatorApi version {{AGGREGATOR_VERSION}}
- **IPS®MobApp** contains installation files for IPS®MobApp version {{MOBAPP_VERSION}}
- **IPS®Scheduler** contains installation files for IPS®Scheduler version {{SCHEDULER_VERSION}}
- **IPS®CORT** contains installation files for IPS®CORT Web API version {{CORT_VERSION}}
- **IPS®AIP** contains installation files for:
  - IPS®AIP Web API version {{AIP_API_VERSION}}
  - IPS®AIP Client version {{AIP_CLIENT_VERSION}}
- **IPS®GEAM** contains installation files for:
  - IPS®GEAM API version {{GEAM_API_VERSION}}
  - IPS®GEAM Client version {{GEAM_CLIENT_VERSION}}
- **IPS®SYSTEMS - {{CUSTOMER}} Delivery - {{DELIVERY_DATE}} - Release Notes.pdf** file in the root is this document.

---

## 3 Database Update Scripts

The database upgrade scripts are in the **01. IPS®Systems Databases and Script/** folder, split into subfolders:

[SCREENSHOT: database scripts folder]
*Figure 2: Database scripts folders*

### 3.x IPS®Energy

Scripts for the IpsEnergy database. Run them in this order: **01.DBO UL's**, **02.SCH UL's**, **03.WEB UL's**, **04.CustomScripts**.

[SCREENSHOT: IPS®Energy folder]
*Figure x: IPS®Energy script folders*

### 3.x IPS®SmartGridConfiguration

Scripts for the IpsSmartGridConfiguration database: **{{SGC_SCRIPT_FOLDER}}**.

[SCREENSHOT: IPS®SmartGridConfiguration folder]
*Figure x: IPS®SmartGridConfiguration script folder*

### 3.x IPS®SmartGridDI

Script for the IpsSmartGridDI database: **{{SGDI_SCRIPT}}**. Check the success message after running it.

[SCREENSHOT: IPS®SmartGridDI folder]
*Figure x: IPS®SmartGridDI script folder*

### 3.x IPS®Identity Provider

Scripts for the Identity Provider database: **{{IDP_SCRIPT_FOLDER}}**.

[SCREENSHOT: IPS®Identity Provider folder]
*Figure x: IPS®Identity Provider script folder*

---

## 4 INSTALLATION OF NEW VERSIONS

Install the new versions in this order: database update first, then the Windows services, then the IIS applications. Stop all IPS services before you start, including the ones that are not upgraded.

<!-- ===================== DESKTOP APPLICATIONS ===================== -->

### 4.x IPS®ENERGY (Desktop Application)

Installation files: **{{IPSENERGY_FOLDER}}**

1. Back up `IpsEnergy.exe.config` from the current installation folder.
2. Uninstall the previous version in Programs and Features.
3. Run the IPS-Energy x64 MSI from the delivery and click through the wizard.
4. Copy the backed-up `IpsEnergy.exe.config` into the new installation folder.
5. Start IPS-Energy and check that you can log in.

### 4.x IPS®SmartGridDI (Desktop Application and Services)

Installation files: **{{SGDI_FOLDER}}**

1. Uninstall the current IPS®SmartGridDI in Programs and Features.
2. Run the SmartGridDI MSI from the delivery as administrator.
3. Set the configuration database (**IpsSmartGridConfiguration**) and the DI database (**IpsSmartGridDI**), click **Test Connection**, then finish the installation.
4. Set the application to always run as administrator: right-click it → **Properties** → **Compatibility** → **Run this program as an administrator**.
5. In Services, set **IPS.TriggerService** to Automatic (Delayed Start), set its Log On account if needed, and start it.

<!-- ======================= WINDOWS SERVICES ======================= -->

### 4.x IPS®EAMWebApi (Windows Service)

Installation files: **{{WEBAPIS_FOLDER}}**

1. In Services, note the Log On account and Startup type of **IPS®EAM Web API**. The installer resets them to the defaults.
2. Uninstall the current IPS®EAMWebApi in Programs and Features.
3. Run the MSI from the delivery as administrator and click through the wizard. Keep the default installation folder.
4. Restore the Log On account and Startup type noted in step 1.
5. Start **IPS®EAM Web API**, wait about one minute, refresh and check that it is still running.
6. Open the service base URL in a browser. The message *Authorization failed. Missing or incorrect token* means the service is up.

### 4.x IPS®MRIWebApi (Windows Service)

Installation files: **{{WEBAPIS_FOLDER}}**

1. In Services, note the Log On account and Startup type of **MRIv2 Windows Service**. The installer resets them to the defaults.
2. Uninstall the current IPS®MRIWebApi in Programs and Features.
3. Run the MSI from the delivery as administrator and click through the wizard. Keep the default installation folder.
4. Restore the Log On account and Startup type noted in step 1.
5. Start **MRIv2 Windows Service**, wait about one minute, refresh and check that it is still running.
6. Open the service base URL in a browser. The message *Authorization failed. Missing or incorrect token* means the service is up.

### 4.x IPS®NMMWebApi (Windows Service)

Installation files: **{{WEBAPIS_FOLDER}}**

1. In Services, note the Log On account and Startup type of **IPS®NMM Web API**. The installer resets them to the defaults.
2. Uninstall the current IPS®NMMWebApi in Programs and Features.
3. Run the MSI from the delivery as administrator and click through the wizard. Keep the default installation folder.
4. Restore the Log On account and Startup type noted in step 1.
5. Start **IPS®NMM Web API**, wait about one minute, refresh and check that it is still running.
6. Open the service base URL in a browser. The message *Authorization failed. Missing or incorrect token* means the service is up.

### 4.x IPS®OMSWebApi (Windows Service)

Installation files: **{{WEBAPIS_FOLDER}}**

1. In Services, note the Log On account and Startup type of **IPS®OMS Web API**. The installer resets them to the defaults.
2. Uninstall the current IPS®OMSWebApi in Programs and Features.
3. Run the MSI from the delivery as administrator and click through the wizard. Keep the default installation folder.
4. Restore the Log On account and Startup type noted in step 1.
5. Start **IPS®OMS Web API**, wait about one minute, refresh and check that it is still running.
6. Open the service base URL in a browser. The message *Authorization failed. Missing or incorrect token* means the service is up.

### 4.x IPS®NIOMWebApi (Windows Service)

Installation files: **{{WEBAPIS_FOLDER}}**

1. In Services, note the Log On account and Startup type of **IPS®NIOM Web API**. The installer resets them to the defaults.
2. Uninstall the current IPS®NIOMWebApi in Programs and Features.
3. Run the MSI from the delivery as administrator and click through the wizard. Keep the default installation folder.
4. Restore the Log On account and Startup type noted in step 1.
5. Start **IPS®NIOM Web API**, wait about one minute, refresh and check that it is still running.
6. Open the service base URL in a browser. The message *Authorization failed. Missing or incorrect token* means the service is up.

### 4.x IPS®AnalysisWebApi – DAS (Windows Service)

Installation files: **{{WEBAPIS_FOLDER}}**

1. In Services, note the Log On account and Startup type of **IPS-Analysis™ Web API**. The installer resets them to the defaults.
2. Uninstall the current IPS®AnalysisWebApi in Programs and Features.
3. Run the MSI from the delivery as administrator and click through the wizard. Keep the default installation folder.
4. Restore the Log On account and Startup type noted in step 1.
5. Start **IPS-Analysis™ Web API**, wait about one minute, refresh and check that it is still running.
6. Open the service base URL in a browser. The message *Authorization failed. Missing or incorrect token* means the service is up.

<!-- ======================= IIS APPLICATIONS ======================= -->

### 4.x IPS®Identity Provider and IPS®SecurityAdmin (IIS)

Installation files: **{{IDP_FOLDER}}**

Do these steps for both sites (Identity Provider and SecurityAdmin).

1. In IIS Manager, stop the site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `appsettings.json` or `web.config`; skip them when copying.
4. Start the application pool and the site, open the URL and sign in.

### 4.x IPS®LUNA (IIS)

Installation files: **{{LUNA_FOLDER}}**

1. In IIS Manager, stop the IPS®LUNA site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `config\config.js`, `dashboard-cards.js` or `web.config`; skip them when copying.
4. Start the application pool and the site, open the application, press Ctrl+F5 and check the version (cog icon → Version Info).

### 4.x IPS®CimOms (IIS)

Installation files: **{{CIMOMS_FOLDER}}**

1. In IIS Manager, stop the IPS®CimOms site and its application pool.
2. Copy the whole application folder (including `appsettings.json`, `web.config` and `Logs`) to a backup location (_bck folder).
3. Copy the content of the new delivery into the application folder. Never replace `appsettings.json` or `web.config`; skip them when copying. Keep the `Logs` folder and its permissions.
4. Start the application pool and the site, press Ctrl+F5 and check the version, the map and the diagram.

### 4.x IPS®Publisher (IIS)

Installation files: **{{PUBLISHER_FOLDER}}**

1. In IIS Manager, stop the IPS®Publisher site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `appsettings.json` or `web.config`; skip them when copying.
4. Start the application pool and the site, open the application, press Ctrl+F5 and sign in.

### 4.x IPS®SmartGridDI WebService (IIS)

Installation files: **{{SGDI_WS_FOLDER}}**

1. In IIS Manager, stop the IPS®SmartGridDI WebService site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `web.config`; skip it when copying.
4. Start the application pool and the site, then select the site → **Browse** to check it.

### 4.x IPS®SmartGridDI Web Client (IIS)

Installation files: **{{SGDI_WEBCLIENT_FOLDER}}**

1. In IIS Manager, stop the IPS®SmartGridDI Web Client site.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `config.js` or `web.config`; skip them when copying.
4. Start the site, open the application, press Ctrl+F5 and check the version.

### 4.x IPS®ServiceDiscovery (IIS)

Installation files: **{{SERVICEDISCOVERY_FOLDER}}**

1. In IIS Manager, stop the IPS®ServiceDiscovery site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `appsettings.json` or `web.config`; skip them when copying.
4. Start the application pool and the site, then open `<ServiceDiscovery URL>/api/discovery/<AppCode>` and check that it returns JSON.

### 4.x IPS®AggregatorApi (IIS)

Installation files: **{{AGGREGATOR_FOLDER}}**

1. In IIS Manager, stop the IPS®AggregatorApi site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `appsettings.json` or `web.config`; skip them when copying.
4. Start the application pool and the site, open the application, press Ctrl+F5 and check that MobApp and Scheduler still work.

### 4.x IPS®MobApp (IIS)

Installation files: **{{MOBAPP_FOLDER}}**

1. In IIS Manager, stop the IPS®MobApp site.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `config.js` or `web.config`; skip them when copying.
4. Start the site, open the application, press Ctrl+F5 and check the version.

### 4.x IPS®Scheduler (IIS)

Installation files: **{{SCHEDULER_FOLDER}}**

1. In IIS Manager, stop the IPS®Scheduler site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `config.js`; skip it when copying. `Web.config` is replaced with the one from the delivery.
4. Start the application pool and the site, open the application, press Ctrl+F5 and check the version.

### 4.x IPS®CORT Web API (IIS)

Installation files: **{{CORT_FOLDER}}**

1. In IIS Manager, stop the IPS®CORT Web API site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `appsettings.json` or `web.config`; skip them when copying.
4. Start the application pool and the site and check that the API responds.

### 4.x IPS®AIP Web API (IIS)

Installation files: **{{AIP_FOLDER}}**

1. In IIS Manager, stop the IPS®AIP Web API site and its application pool.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `appsettings.json` or `web.config`; skip them when copying.
4. Start the application pool and the site, then open `<AIP URL>/probe` and `<AIP URL>/probe-db` to check the API and the database access.

### 4.x IPS®AIP Client (IIS)

Installation files: **{{AIP_FOLDER}}**

1. In IIS Manager, stop the IPS®AIP Client site.
2. Copy the site folder to a backup location (_bck folder).
3. Copy the content of the new delivery into the site folder. Never replace `config.js` or `web.config`; skip them when copying.
4. Start the site, open the application, press Ctrl+F5 and check the version.

### 4.x IPS®GEAM API (IIS)

Installation files: **{{GEAM_FOLDER}}**

1. In IIS Manager, stop the IPS®GEAM API site and its application pool.
2. Copy the site folder to a backup location (_bck folder) and keep the old `Web.config` at hand.
3. Copy the whole content of the new delivery into the site folder, including the new `Web.config`.
4. Set the database connection strings and the Identity Provider settings in the new `Web.config` to the values from the old one.
5. Start the application pool and the site and check that the API responds.

### 4.x IPS®GEAM Client (IIS)

Installation files: **{{GEAM_FOLDER}}**

1. In IIS Manager, stop the IPS®GEAM Client site.
2. Copy the site folder to a backup location (_bck folder) and keep the old `config.js` and `Web.config` at hand.
3. Copy the whole content of the new delivery into the site folder, including the new `config.js` and `Web.config`.
4. Set the application URL, client ID, Identity Provider URL and GEAM API URL in the new `config.js` to the values from the old one.
5. Start the site, open the application, press Ctrl+F5 and check the version.
