select * from Permissions_PROD

select * from Permissions_UAT

SELECT
    u.Id,
    u.Name,
    u.Path
FROM dbo.Permissions_UAT u
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Permissions_PROD p
    WHERE p.Id = u.Id
)



-- ============================================================
-- Generate INSERT script for missing permissions
-- ============================================================
-- This script generates INSERT statements for permissions that:
--   - Exist in Permissions_UAT
--   - Do NOT exist in Permissions_PROD by Id or Name
--   - Do NOT have names starting with 'SA_'
--
-- The output is returned as XML so that SSMS preserves the
-- formatting, line breaks, and GO batch separators when copied.
-- No data is inserted by this script; it only generates the
-- SQL statements that can be reviewed and executed separately.
-- ============================================================

SELECT CAST((
    SELECT
        'INSERT INTO dbo.Permissions_PROD (Id, Name, Path) VALUES ('''
        + REPLACE(u.Id, '''', '''''') + ''', '''
        + REPLACE(u.Name, '''', '''''') + ''', '
        + CASE
            WHEN u.Path IS NULL THEN 'NULL'
            ELSE '''' + REPLACE(u.Path, '''', '''''') + ''''
          END
        + ');'
        + CHAR(13) + CHAR(10)
        + 'GO'
        + CHAR(13) + CHAR(10)
    FROM dbo.Permissions_UAT u
    WHERE u.Name NOT LIKE 'SA[_]%'
      AND NOT EXISTS
      (
          SELECT 1
          FROM dbo.Permissions_PROD p
          WHERE p.Id = u.Id
             OR p.Name = u.Name
      )
    ORDER BY u.Name
    FOR XML PATH(''), TYPE
) AS XML)