
 select depositdate,approved,syncstatus,amount, * from srms.dbo.bank_deposits 
 where transactionid in (6611224585,6611226505,6611227404,66112212265,66112213283,6611225946,6611226283)   

  select isbankverify,isapproved,bankverifydate, * from  sutra5.dbo.revJournalMaster
 where karobarSanketNo  in  (6611224585,6611226505,6611227404,66112212265,66112213283,6611225946,6611226283)   
 

  
   update rjm set rjm.isbankverify = 1,
                  rjm.isapproved =1,
			      rjm.bankverifydate =d.depositdate
				 
        from sutra5.dbo.revJournalMaster rjm 
	  inner join srms.dbo.bank_deposits  d on rjm.karobarSanketNo = d.transactionid 
							  where d.depositdate is not null and
							  d.transactionid  in  (6611224585,6611226505,6611227404,66112212265,66112213283,6611225946)   
 
	 update d set d.syncstatus = 2 from  srms.dbo.bank_deposits d  where 
	    d.depositdate is not null and
	   transactionid  in  (6611224585,6611226505,6611227404,66112212265,66112213283,6611225946)   


