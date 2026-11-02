
--query to list all Aramco assets with their HTTP properties and load status

select
    @@SERVERNAME as SqlServer,
    DB_NAME() as CurrentDatabase;

with AramcoProperties as
(
    select
        pv.ObjectID as AssetId,
        max(case
            when pd.Name = 'ARAMCO_HTTP_PT_IP_Address'
            then pv.PropValue
        end) as HttpIpAddress,
        max(case
            when pd.Name = 'ARAMCO_HTTP_PT_ID'
            then pv.PropValue
        end) as HttpTransformerName,
        max(case
            when pd.Name = 'ARAMCO_HTTP_PT_UserName'
            then pv.PropValue
        end) as HttpUserName,
        max(case
            when pd.Name = 'ARAMCO_HTTP_PT_Password'
            then pv.PropValue
        end) as HttpPassword
    from dbo.MntPropValue pv
    inner join dbo.MntPropDef pd
        on pd.MntPropDefID = pv.MntPropDefID
       and pd.Deleted is null
    where pv.Deleted is null
      and pd.Name in
      (
          'ARAMCO_HTTP_PT_IP_Address',
          'ARAMCO_HTTP_PT_ID',
          'ARAMCO_HTTP_PT_UserName',
          'ARAMCO_HTTP_PT_Password'
      )
    group by pv.ObjectID
)
select
    a.AssetId,
    a.Name as AssetName,
    a.InternalRefNumber,
    p.HttpIpAddress,
    p.HttpTransformerName,
    p.HttpUserName,
    case
        when nullif(ltrim(rtrim(p.HttpPassword)), '') is null then 0
        else 1
    end as HasPassword,
    case
        when nullif(ltrim(rtrim(p.HttpIpAddress)), '') is null
            then 'MISSING IP'
        when nullif(ltrim(rtrim(p.HttpTransformerName)), '') is null
            then 'MISSING TRANSFORMER ID'
        else 'WILL BE LOADED'
    end as LoadStatus
from dbo.MntAsset a
inner join AramcoProperties p
    on p.AssetId = a.AssetId
where a.Deleted is null
order by
    LoadStatus,
    a.Name;




--query to list all Aramco assets with their HTTP properties and load status, including historical import information

    use IpsEnergy193_ARM;
go

with ConfTransformers as
(
    select TransformerName
    from
    (
        values
            (N'T1'),
            (N'T508'),
            (N'T507')
    ) v(TransformerName)
),
AramcoProperties as
(
    select
        pv.ObjectID as AssetId,
        max(case
            when pd.Name = 'ARAMCO_HTTP_PT_ID'
            then pv.PropValue
        end) as HttpTransformerName,
        max(case
            when pd.Name = 'ARAMCO_HTTP_PT_IP_Address'
            then pv.PropValue
        end) as HttpIpAddress
    from dbo.MntPropValue pv
    inner join dbo.MntPropDef pd
        on pd.MntPropDefID = pv.MntPropDefID
       and pd.Deleted is null
    where pv.Deleted is null
      and pd.Name in
      (
          'ARAMCO_HTTP_PT_ID',
          'ARAMCO_HTTP_PT_IP_Address'
      )
    group by pv.ObjectID
),
AssetMapping as
(
    select
        a.AssetId,
        a.Name as AssetName,
        a.InternalRefNumber,
        p.HttpTransformerName,
        p.HttpIpAddress
    from dbo.MntAsset a
    inner join AramcoProperties p
        on p.AssetId = a.AssetId
    where a.Deleted is null
),
ImportHistory as
(
    select
        HttpAssetId,
        count_big(*) as TotalRows,
        sum(case when IpsStatus = 1 then 1 else 0 end) as SuccessfulRows,
        sum(case when IpsStatus = 0 then 1 else 0 end) as ErrorRows,
        min(ImportDate) as FirstImportDate,
        max(ImportDate) as LastImportDate,
        max(case when IpsStatus = 1 then ImportDate end) as LastSuccessfulImportDate,
        max(case when IpsStatus = 0 then ImportDate end) as LastErrorImportDate
    from IpsSmartGridDI_ARM.cmARM.HttpMeasuring
    group by HttpAssetId
)
select
    c.TransformerName as ConfTransformerName,

    m.AssetId,
    m.AssetName,
    m.InternalRefNumber,
    m.HttpIpAddress,

    case
        when m.AssetId is null then 'NOT MAPPED IN IPS ENERGY'
        when nullif(ltrim(rtrim(m.HttpIpAddress)), '') is null then 'MAPPED, BUT IP IS MISSING'
        else 'READY'
    end as MappingStatus,

    coalesce(h.TotalRows, 0) as HistoricalRows,
    coalesce(h.SuccessfulRows, 0) as SuccessfulRows,
    coalesce(h.ErrorRows, 0) as ErrorRows,

    h.FirstImportDate,
    h.LastImportDate,
    h.LastSuccessfulImportDate,
    h.LastErrorImportDate,

    case
        when h.TotalRows is null then 'NEVER PROCESSED'
        else 'PROCESSED BEFORE'
    end as ProcessingStatus

from ConfTransformers c
left join AssetMapping m
    on m.HttpTransformerName collate database_default =
       c.TransformerName collate database_default
left join ImportHistory h
    on h.HttpAssetId collate database_default =
       c.TransformerName collate database_default
order by c.TransformerName;
 