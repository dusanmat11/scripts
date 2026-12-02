-- Script to retrieve all role permissions with their corresponding role and permission details

SELECT
    r.Id AS RoleId,
    r.Name AS RoleName,
    p.Id AS PermissionId,
    p.Name AS PermissionName,
    p.Path AS PermissionPath
FROM dbo.RolePermissions rp
JOIN dbo.Roles r
    ON r.Id = rp.RoleId
JOIN dbo.Permissions p
    ON p.Id = rp.PermissionId
ORDER BY
    r.Name,
    p.Name;


--Select all permissions that are assigned to at least one role
    SELECT
    p.Id AS PermissionId,
    p.Name AS PermissionName,
    p.Path AS PermissionPath
FROM dbo.Permissions p
WHERE p.Id IN (
    SELECT DISTINCT PermissionId
    FROM dbo.RolePermissions
)
ORDER BY p.Name;


--Select which roles have each permissions
SELECT
    p.Id AS PermissionId,
    p.Name AS PermissionName,
    p.Path AS PermissionPath,
    STRING_AGG(r.Name, ', ') AS Roles
FROM dbo.RolePermissions rp
JOIN dbo.Permissions p
    ON p.Id = rp.PermissionId
JOIN dbo.Roles r
    ON r.Id = rp.RoleId
GROUP BY
    p.Id,
    p.Name,
    p.Path
ORDER BY
    p.Id;