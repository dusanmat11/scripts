-- ==========================================================
-- Generate INSERT statements for missing permissions
-- ==========================================================
-- Creates INSERT statements for permissions that exist in
-- Permissions_source but not in Permissions_atlas.
-- Existing permissions are not modified.
-- ==========================================================

SELECT
    'IF NOT EXISTS (SELECT 1 FROM dbo.Permissions_atlas WHERE Id = '''
    + REPLACE(s.Id, '''', '''''') + ''')
BEGIN
    INSERT INTO dbo.Permissions_atlas (Id, Name, Path)
    VALUES ('''
    + REPLACE(s.Id, '''', '''''') + ''', '''
    + REPLACE(s.Name, '''', '''''') + ''', '
    + CASE
        WHEN s.Path IS NULL THEN 'NULL'
        ELSE '''' + REPLACE(s.Path, '''', '''''') + ''''
      END
    + ');
END'
FROM dbo.Permissions_source s
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Permissions_atlas a
    WHERE a.Id = s.Id
)



-- ==========================================================
-- Generate DELETE statements for obsolete permissions
-- ==========================================================
-- Creates DELETE statements for permissions that exist in
-- Permissions_atlas but not in Permissions_source.
-- Review the generated statements before executing them.
-- ==========================================================

SELECT
    'DELETE FROM dbo.Permissions_atlas
WHERE Id = '''
    + REPLACE(a.Id, '''', '''''') + ''';'
FROM dbo.Permissions_atlas a
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Permissions_source s
    WHERE s.Id = a.Id
)



--Check for missing permissions in dbo.Permissions that exist in dbo.UsrFunctions
SELECT
    uf.FunctionID AS Id,
    uf.ShortName AS Name,
    NULL AS Path
FROM [IpsEnergy193Demo].dbo.UsrFunctions uf
WHERE NOT EXISTS
(
    SELECT 1
    FROM [IpsIdentityProviderDemo].dbo.Permissions p
    WHERE p.Id = uf.FunctionID
       OR p.Name = uf.ShortName
)
ORDER BY uf.ShortName


--Check if there are any mismatches between dbo.Permissions and dbo.UsrFunctions, same Id but different Name
SELECT
    p.Id,
    p.Name AS PermissionName,
    uf.FunctionID AS FunctionName,
    uf.ShortName AS FunctionName
FROM [IpsIdentityProviderDemo].dbo.Permissions p
JOIN [IpsEnergy193Demo].dbo.UsrFunctions uf
    ON p.Id = uf.FunctionID
WHERE p.Name <> uf.ShortName

/*
--Insert missing permissions into dbo.Permissions that exist in dbo.UsrFunctions

INSERT INTO dbo.Permissions (Id, Name, Path)
SELECT
    uf.FunctionID,
    uf.ShortName,
    NULL
FROM dbo.UsrFunctions uf
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Permissions p
    WHERE p.Id = uf.FunctionID
       OR p.Name = uf.ShortName
)
*/



--FINAL IdP permissons and IpsEnergy usrfunctions 

-- ==========================================================
-- Preview rows that will be inserted into Permissions
-- ==========================================================
SELECT
    uf.FunctionID AS Id,
    uf.ShortName AS Name,
    NULL AS Path
FROM [IpsEnergy193Demo].dbo.UsrFunctions uf
WHERE NOT EXISTS
(
    SELECT 1
    FROM [IpsIdentityProviderDemo].dbo.Permissions p
    WHERE p.Id = uf.FunctionID
       OR p.Name = uf.ShortName
)
ORDER BY uf.ShortName



-- ==========================================================
-- Check for matching IDs with different names
-- ==========================================================
SELECT
    p.Id,
    p.Name AS PermissionName,
    uf.ShortName AS FunctionName
FROM [IpsIdentityProviderDemo].dbo.Permissions p
JOIN [IpsEnergy193Demo].dbo.UsrFunctions uf
    ON p.Id = uf.FunctionID
WHERE p.Name <> uf.ShortName



-- ==========================================================
-- Insert missing functions into Permissions
-- ==========================================================
INSERT INTO [IpsIdentityProviderDemo].dbo.Permissions
(
    Id,
    Name,
    Path
)
SELECT
    uf.FunctionID,
    uf.ShortName,
    NULL
FROM [IpsEnergy193Demo].dbo.UsrFunctions uf
WHERE NOT EXISTS
(
    SELECT 1
    FROM [IpsIdentityProviderDemo].dbo.Permissions p
    WHERE p.Id = uf.FunctionID
       OR p.Name = uf.ShortName
)



select * from

[IpsIdentityProviderDemo].dbo.Permissions 
where id = 'DB302BA3-7AB0-4B21-95AE-95388BE69050'

Update dbo.Permissions
set Name = '/WEB/ServiceEnabled/Publisher/ImageMapping'
where ID = 'DB302BA3-7AB0-4B21-95AE-95388BE69050'