
select namenp_mof,code, * from admin_local_level_structure where adminid = 100602243140863973


select  receiptno as rec,tenderamount, trantype,iscanlcel, enterby,rjournalid,* from revCollectionMaster  where fyid = 22 and 
 ccid = 80106401303 and receiptno  between 275 and 298  order by receiptno

 Update revCollectionMaster set rjournalid= 0   where fyid = 22 and 
 ccid = 80106401303 and receiptno  between 275 and 298 


