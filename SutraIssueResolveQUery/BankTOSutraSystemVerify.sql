CREATE PROCEDURE BankTOSutraSystemVerify(@Fyid NUMERIC(5,0))

AS

BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
 BEGIN TRAN;
SELECT
    b.transactionid,
    b.depositdate
INTO #temp_transactions
FROM srms.dbo.bank_deposits b
INNER JOIN SuTRA5.dbo.revJournalMaster rjm
    ON b.transactionid = rjm.karobarSanketNo
WHERE b.fyid = @Fyid
  AND b.depositdate IS NOT NULL AND (b.approved =0 OR b.syncstatus = 0)
  AND SUBSTRING(CAST(b.transactionid AS VARCHAR(50)), 4, 1) = '1';

 UPDATE rjm
SET
    rjm.isbankverify = 1,
    rjm.isapproved = 1,
    rjm.bankverifydate = t.depositdate
FROM SuTRA5.dbo.revJournalMaster rjm
INNER JOIN #temp_transactions t
    ON rjm.karobarSanketNo = t.transactionid;


UPDATE d
SET d.syncstatus = 2
FROM srms.dbo.bank_deposits d
INNER JOIN #temp_transactions t
    ON d.transactionid = t.transactionid;

DROP TABLE #temp_transactions;
    COMMIT TRAN;
END


 -- EXECUTE BankTOSutraSystemVerify @Fyid=22