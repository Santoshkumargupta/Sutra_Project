  
CREATE TRIGGER DBO.trg_revInfraDepreMain_set_l_op_log   
 ON revInfraDepreMain  
  AFTER UPDATE,DELETE  
  AS  
  BEGIN  
   SET NOCOUNT ON  
   DECLARE @TRANTYPE INT=1 --1=UPDATE, 2 = DELETE  
   IF NOT EXISTS (SELECT 1 FROM INSERTED)  
   BEGIN  
    SET @TRANTYPE=2  
   END  
  
   INSERT INTO SuTRA5_log.dbo.revInfraDepreMain_l_op_log([infradepremainid], [adminid], [fyid], [infracategoryid], [infratypeid], [residuepercent], [expectedlife], [cumulativerate], [remarks], [approved], [disabled], [entrydate], [enterby],l_op_id,
   l_op_type,l_op_date,l_op_user,l_op_spid,l_op_dbname,l_op_appname,l_op_hostname)  
   SELECT [infradepremainid], [adminid], [fyid], [infracategoryid], [infratypeid], [residuepercent], [expectedlife], [cumulativerate], [remarks], [approved], [disabled], [entrydate], [enterby],dbo.newidint() as l_op_id,@TRANTYPE as l_op_type,getdate() as 
l_op_date,dbo.currentuser() as l_op_user  
   ,@@spid as l_op_spid, DB_NAME() as l_op_dbname, APP_NAME() as l_op_appname, HOST_NAME() as l_op_hostname from DELETED  
     
END  
  