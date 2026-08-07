 --Run this first to get the schema_id for the schema you want to drop objects from.  
 
IF EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'web')
BEGIN
    SELECT
        name AS SchemaName,
        schema_id AS SchemaID
    FROM sys.schemas
    WHERE name = N'web';
END
ELSE
BEGIN
    PRINT 'Schema [web] does not exist.';
END

--Then replace the schema_id in the next query with the schema_id you want to drop objects from.  
--This will generate a list of DROP statements for all objects in that schema.  
--You can then copy and paste those statements into a new query window and execute them to drop the objects.
/*
select distinct [type], [type_desc]
from sys.objects
where schema_id = 7
order by [type]
 */
 
SELECT
    CASE 
		WHEN o.type = 'U'  THEN 'DROP TABLE '
		WHEN o.type = 'V'  THEN 'DROP VIEW '
		WHEN o.type = 'P'  THEN 'DROP PROCEDURE '
		WHEN o.type = 'FN' THEN 'DROP FUNCTION '
		WHEN o.type = 'IF' THEN 'DROP FUNCTION '
		WHEN o.type = 'TF' THEN 'DROP FUNCTION '
		WHEN o.type = 'TR' THEN 'DROP TRIGGER '
		WHEN o.type = 'SN' THEN 'DROP SYNONYM '
        ELSE 'UNKNOWN ' 
    END
    + QUOTENAME(s.name) 
	+ '.' + QUOTENAME(o.name) + ';' AS DropStatement
FROM sys.objects o
JOIN sys.schemas s
     ON o.schema_id = s.schema_id
WHERE 1=1 
	AND o.schema_id = 7
	AND o.[type]  IN 
		(
			'U', 'V', 'P', 'FN', 'IF', 'TF', 'TR', 'SN'		
		)
ORDER BY
    CASE o.type
        WHEN 'V' THEN 1
        WHEN 'P' THEN 2
        WHEN 'FN' THEN 3
        WHEN 'IF' THEN 3
        WHEN 'TF' THEN 3
        WHEN 'TR' THEN 4
        WHEN 'U' THEN 5
        ELSE 6
    END,
    o.name;