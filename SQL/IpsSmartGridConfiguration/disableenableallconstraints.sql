--generate the SQL statements to disable all foreign key constraints in the database

DECLARE @sql NVARCHAR(MAX);

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
SELECT
    N'ALTER TABLE '
    + QUOTENAME(OBJECT_SCHEMA_NAME(fk.parent_object_id))
    + N'.'
    + QUOTENAME(OBJECT_NAME(fk.parent_object_id))
    + N' NOCHECK CONSTRAINT '
    + QUOTENAME(fk.name)
    + N';'
FROM sys.foreign_keys fk;

OPEN cur;

FETCH NEXT FROM cur INTO @sql;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @sql;

    FETCH NEXT FROM cur INTO @sql;
END

CLOSE cur;
DEALLOCATE cur;


---generate the SQL statements to enable all foreign key constraints in the database

DECLARE @sql NVARCHAR(MAX) = N'';

SELECT @sql +=
    N'ALTER TABLE '
    + QUOTENAME(OBJECT_SCHEMA_NAME(parent_object_id))
    + N'.'
    + QUOTENAME(OBJECT_NAME(parent_object_id))
    + N' WITH CHECK CHECK CONSTRAINT '
    + QUOTENAME(name)
    + N';' + CHAR(13)
FROM sys.foreign_keys;

SELECT CAST(@sql as xml)