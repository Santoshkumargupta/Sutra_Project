
sp_whoisactive

select @@SPID

kill 672
 
DECLARE @threshold_ms INT = 300000; -- 5 minutes
DECLARE @sql NVARCHAR(MAX) = N'';
-- Build dynamic KILL command
SELECT @sql = @sql + 'KILL ' + CAST(r.session_id AS NVARCHAR(10)) + ';' + CHAR(13)
FROM sys.dm_exec_requests r
JOIN sys.dm_exec_sessions s ON r.session_id = s.session_id
WHERE r.total_elapsed_time > @threshold_ms   -- longer than 5 minutes
  AND s.session_id <> @@SPID                -- don’t kill current session
  AND s.is_user_process = 1                 -- only user sessions
 

-- Review commands before running
PRINT @sql;

-- Run only if something found
IF LEN(@sql) > 0
BEGIN
    EXEC sp_executesql @sql;
    PRINT 'Long-running sessions killed successfully.';
END
ELSE
BEGIN
    PRINT 'No long-running sessions found to kill.';
END