USE master;
SELECT session_id, login_name, host_name, program_name
FROM sys.dm_exec_sessions
WHERE database_id = DB_ID('IpsEnergy193_SLAN');



KILL 83;  -- put the session_id from step 1 here
ALTER DATABASE [IpsEnergy193_SLAN] SET MULTI_USER WITH ROLLBACK IMMEDIATE;