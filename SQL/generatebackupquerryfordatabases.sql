
--initial version of script to generate backup query for all databases on the server

-- !!! Upisati putanju za backup

DECLARE @putanja NVARCHAR(255)

SET @putanja = 'D:\dusmat00\databases for new environments\' -- mora na kraju \
 
DECLARE @nl NVARCHAR(10)

SET @nl = CHAR(10) + CHAR(13)
 
SELECT 

	'BACKUP DATABASE [' + name + '] TO DISK = ''' + @putanja + name + '_' + cast(cast(getdate() as date) as nvarchar(50)) + '.bak''' + ' WITH COMPRESSION' + @nl + 'GO' + @nl

	,[name] AS DatabaseName

FROM sys.databases

WHERE database_id > 4

-- AND [name] LIKE '%stage%'



--new version of script, different date format, and different line break format, but the same functionality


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