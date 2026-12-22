# Copy this file, name it after the customer (e.g. environment.customer.psd1) and fill it in.
# Hostnames only: no https://, no port, no path. Do not put passwords in this file.
# Leave a value empty ('') if it is unknown or not installed: those fields stay as delivered
# and are listed in the report.
@{
    SqlServer = 'SQLSERVER01'          # or 'SERVER\INSTANCE' or 'SERVER,1433'

    Databases = @{
        Energy     = 'IpsEnergy193'
        Services   = 'IpsEnergyServices_REST'
        Cache      = 'IpsEnergyCache'
        Sgdi       = 'IpsSmartGridDI'
        SgdiConfig = 'IpsSmartGridConfiguration'
        Idp        = 'IpsIdentityProvider'
        Cort       = 'IpsCort'
    }

    Hosts = @{
        Services         = 'services.example.com'      # EAM, LAM, NIOM, NMM, OMS, MRI, Analysis WebApis
        Idp              = 'idp.example.com'           # Identity Provider
        SecurityAdmin    = 'sa.example.com'
        AuthServer       = ''                          # IPS Authorization Server
        Luna             = 'luna.example.com'
        Publisher        = 'pub.example.com'
        Scheduler        = 'sch.example.com'
        Aip              = 'aip.example.com'           # AIP client
        AipApi           = 'aipapi.example.com'
        MobApp           = 'mobapp.example.com'
        MobApi           = 'mobapi.example.com'        # Aggregator API
        Cort             = 'cort.example.com'          # Cort client
        CortApi          = 'cortapi.example.com'
        CimOms           = 'cimoms.example.com'
        SgdiService      = 'sgdiservice.example.com'   # SmartGridDIWebService.svc
        SgdiWeb          = 'sgdiweb.example.com'       # SGDI web client
        GeamApi          = 'gmapi.example.com'
        GeamApp          = 'gmapp.example.com'
        GeamWaterApp     = 'gmappw.example.com'
        Integration      = 'integration.example.com'
        ServiceDiscovery = 'servicediscovery.example.com'
    }
}
