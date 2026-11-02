SELECT
    rh.destination_database_name AS DatabaseName,
    rh.restore_date AS RestoreDate,
    rh.user_name AS RestoredBy,
    bs.backup_start_date AS BackupStartDate,
    bs.backup_finish_date AS BackupFinishDate,
    bs.database_name AS BackupDatabase
FROM msdb.dbo.restorehistory rh
LEFT JOIN msdb.dbo.backupset bs
    ON rh.backup_set_id = bs.backup_set_id
WHERE rh.destination_database_name = 'YourDatabaseName'
ORDER BY rh.restore_date DESC;