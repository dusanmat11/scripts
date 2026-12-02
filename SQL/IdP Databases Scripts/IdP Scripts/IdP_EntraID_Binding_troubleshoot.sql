/* =====================================================================
   IPS®IdentityProvider - Entra ID binding troubleshooting
   Symptom: binding a Windows user to Entra ID fails with "there was an error"
   Log shows: "Unexpected error occurred adding external login for user with ID '...'"
   Usual cause: the Entra login is already linked to another (often auto-created) user.
   Run against the identity provider database.
   ===================================================================== */


/* 1. Find the right tables (confirms schema / that you are in the right DB) */
SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%Login%' OR TABLE_NAME LIKE '%User%';


/* 2. Confirm the user from the error exists (if empty -> wrong database,
      check the connection string in appsettings.json) */
SELECT Id, UserName
FROM AspNetUsers
WHERE Id = '<USER_ID_FROM_ERROR>';


/* 3. List all external logins and the users they belong to.
      Look for an OIDC login on a user whose UserName equals the ProviderKey
      (= auto-created user that is blocking the bind). */
SELECT u.UserName, u.Id, l.LoginProvider, l.ProviderKey, l.ProviderDisplayName
FROM AspNetUserLogins l
JOIN AspNetUsers u ON u.Id = l.UserId
ORDER BY l.LoginProvider, u.UserName;


/* 4. Check whether the auto-created user has anything attached
      (both 0 = empty leftover, safe to clean up) */
SELECT 'Roles' AS What, COUNT(*) AS Cnt FROM AspNetUserRoles  WHERE UserId = '<AUTO_CREATED_USER_ID>'
UNION ALL
SELECT 'Claims',        COUNT(*)        FROM AspNetUserClaims WHERE UserId = '<AUTO_CREATED_USER_ID>';


/* 5. FIX - remove the Entra (OIDC) link from the auto-created user,
      then do the bind again in the app.
      Take a backup / check with the team first. Commented out on purpose. */
-- DELETE FROM AspNetUserLogins
-- WHERE UserId = '<AUTO_CREATED_USER_ID>'
--   AND LoginProvider = 'OIDC';
