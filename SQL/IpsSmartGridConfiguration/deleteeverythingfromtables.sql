-- This script generates SQL statements to delete all records from all user-defined tables in the database.
DECLARE @sql NVARCHAR(MAX) = N'';

SELECT @sql += 
    N'DELETE FROM ' + QUOTENAME(SCHEMA_NAME(t.schema_id)) + N'.' + QUOTENAME(t.name) + N';' + CHAR(13)
FROM sys.tables t
WHERE t.is_ms_shipped = 0
ORDER BY t.schema_id, t.name;

SELECT CAST ( @sql AS xml);