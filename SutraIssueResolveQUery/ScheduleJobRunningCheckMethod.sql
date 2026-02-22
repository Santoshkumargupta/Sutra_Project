
USE msdb;
GO

SELECT 
    j.name AS JobName,
    s.name AS ScheduleName,
    CASE s.freq_type
        WHEN 1 THEN 'One Time'
        WHEN 4 THEN 'Daily'
        WHEN 8 THEN 'Weekly'
        WHEN 16 THEN 'Monthly'
        WHEN 32 THEN 'Monthly Relative'
        WHEN 64 THEN 'When SQL Agent Starts'
        WHEN 128 THEN 'Start when CPU idle'
        ELSE 'Other'
    END AS Frequency,
    s.active_start_time AS StartTime_HHMMSS,
    s.active_start_date AS StartDate_YYYYMMDD,
    CONVERT(VARCHAR(10), h.run_date) AS LastRunDate,
    STUFF(STUFF(RIGHT('000000' + CAST(h.run_time AS VARCHAR(6)), 6), 3, 0, ':'), 6, 0, ':') AS LastRunTime,
    h.run_status AS LastRunStatus
FROM 
    sysjobs j
JOIN 
    sysjobschedules js ON j.job_id = js.job_id
JOIN 
    sysschedules s ON js.schedule_id = s.schedule_id
OUTER APPLY
(
    SELECT TOP 1 run_date, run_time, run_status
    FROM sysjobhistory
    WHERE job_id = j.job_id AND step_id = 0
    ORDER BY run_date DESC, run_time DESC
) h
ORDER BY 
    j.name;