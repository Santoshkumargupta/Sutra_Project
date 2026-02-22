--- Log into 10.100.199.148 server's SQL Database --> open New Query , and execute  Below query ----
--- Execute Below query ----
---- SRMS Transactiona Log  Shrink Method----

BACKUP LOG [srms] TO  DISK = N'Z:\srmstran.trn' WITH NOFORMAT, INIT,  NAME = N'srms-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
USE [srms]
GO
DBCC SHRINKFILE (N'srms_log' , 0, TRUNCATEONLY)

-- Log space check method --
dbcc sqlperf(logspace)




---- Sutra5 Transactiona Log Shrink Method ----

BACKUP LOG [SuTRA5] TO  DISK = N'Z:\sutratran.trn' WITH NOFORMAT, INIT,  NAME = N'SuTRA5-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
USE [SuTRA5]
GO
DBCC SHRINKFILE (N'SuTRA4_log' , 0, TRUNCATEONLY)
GO


---- taxportal Transactiona Log Shrink Method ----

BACKUP LOG [taxportal] TO  DISK = N'Z:\taxportaltran.trn' WITH NOFORMAT, INIT,  NAME = N'taxportal-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
USE [taxportal]
GO
DBCC SHRINKFILE (N'taxportal_log' , 0, TRUNCATEONLY)

dbcc sqlperf(logspace)