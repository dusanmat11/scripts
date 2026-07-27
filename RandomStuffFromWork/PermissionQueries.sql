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
);


SELECT
    u.Id AS UAT_Id,
    p.Id AS PROD_Id,
    u.Name,
    u.Path AS UAT_Path,
    p.Path AS PROD_Path
FROM dbo.Permissions_UAT u
JOIN dbo.Permissions_PROD p
    ON u.Name = p.Name
WHERE u.Id <> p.Id
ORDER BY u.Name;


SELECT
    u.Id,
    u.Name AS UAT_Name,
    p.Name AS PROD_Name,
    u.Path AS UAT_Path,
    p.Path AS PROD_Path
FROM dbo.Permissions_UAT u
JOIN dbo.Permissions_PROD p
    ON p.Id = u.Id
WHERE
    ISNULL(u.Name, '') <> ISNULL(p.Name, '')
    OR ISNULL(u.Path, '') <> ISNULL(p.Path, '')
ORDER BY u.Name;


SELECT
    u.Id,
    u.Name,
    u.Path
FROM dbo.Permissions_UAT u
LEFT JOIN dbo.Permissions_PROD p
    ON p.Id = u.Id
WHERE p.Id IS NULL
  AND u.Name NOT LIKE 'SA[_]%'
ORDER BY u.Name;


--------

SELECT *
FROM dbo.Permissions_PROD
WHERE Name NOT LIKE 'SA[_]%';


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
) AS XML);