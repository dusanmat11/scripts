--- This script removes duplicate rows from the Permissions table based on the Name column. Id may wary if someone adds Permissions by hand through SecurityAdmin


WITH Duplicates AS
(
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Name
               ORDER BY Id
           ) AS rn
    FROM [dbo].[Permissions]
)
DELETE FROM Duplicates
WHERE rn > 1