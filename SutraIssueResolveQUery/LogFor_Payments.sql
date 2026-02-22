
UPDATE SuTRA5.dbo.revCollectionMasterTemp
SET hascollection  = 0,
    collectiondate = null,
    isbankverify   = 0,
    bankverifydate = null,
    paymentlock    = 0,
    lockeddate     = null,
    lockedby       = null,
    sessionid      = null
WHERE karobarsanketNo = 47632213245;

UPDATE srms.dbo.bank_deposits
SET syncstatus = 0,
    usestatus  = 0,
    approved   = 0
WHERE transactionid = 47632213245;


select syncstatus,usestatus,approved,  
* from srms.dbo.bank_deposits where transactionid =47632213245

 select paymentlock,hascollection,collectiondate,isbankverify,bankverifydate, tenderamount,
  * from SuTRA5.dbo.revCollectionMasterTemp WHERE karobarsanketNo = 47632213245;
