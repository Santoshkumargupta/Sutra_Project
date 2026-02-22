
//insert query for EFT table old query

insert into EFT_SUTRA.tsa_debtors_bank_detail (ID,nchl_debtor_bank_code,nchl_debtor_branch_code,tsa_bank_account_no,tsa_bank_code)
VALUES(239965,'0701','265','26550739280166','26550739280166');


new query of oracle for whitelist 
insert into eft_sutra.Bank_account_whitelist(Account_id,bank_id,account_name,bank_name,branch_id,rcre_time,status,updated_at)
 values('3020100302011124','0201',N'GA 2.1 BUDGET EXP OY WARD 24 POKHARA MA NA PA','Rastriya Banijya Bank Limited','302',TO_CHAR(SYSTIMESTAMP AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.FF3'),'ACCEPTED',(CAST(SYSTIMESTAMP  AT TIME ZONE 'UTC' AS DATE) - DATE '1970-01-01') * 86400000);
 


select * from EFT_SUTRA.tsa_debtors_bank_detail  
 where tsa_bank_account_no = '26550739280166' ;
 
 select * from EFT_SUTRA.tsa_debtors_bank_detail   order by 1 desc


//insert query for Sutra_EFT

insert into NCHLWhiteList(userid,bankid,branchid,accountnumber,accountname,status,accountholdername,accountholderid,adminid,orgid) 
values('FCGOSUTRA@999','1801','95','55510003968','GOKULGANGA GAUNPALIKA GA 2.1 BUDGET KHARCHA KHATA BIJOR','ACCEPTED',NULL,NULL,0,0),






