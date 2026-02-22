
select   d.isbankverifid,
				d.bankverifidby,
				d.bankverifiddate,
				*
		    
		 from  dbo.revChequeBankDakhilaDetail  d 
		 inner join dbo.revChequeBankDakhilaMain m on m.cdid = d.mainid
		 inner join  srms.dbo.taxvouchers t on d.ksno = t.karobarsanket
	   where m.karobarSanketNo IN (51692213,51692222,51692235,51692253,51692271,51692266,51692283,51692291,516922103,516922111,516922121,516922136);
	   
SELECT
		 t.syncstatus 
		FROM srms.dbo.taxvouchers t
		INNER JOIN dbo.revChequeBankDakhilaDetail d ON d.ksno = t.karobarsanket
		INNER JOIN revChequeBankDakhilaMain m ON m.cdid = d.mainid
		WHERE m.karobarSanketNo IN (51692213,51692222,51692235,51692253,51692271,51692266,51692283,51692291,516922103,516922111,516922121,516922136);
	 




update  d set d.isbankverifid=1,
				d.bankverifidby=t.depositbankid,
				d.bankverifiddate= d.bankreceiveddate
		     
		 from  dbo.revChequeBankDakhilaDetail  d 
		 inner join revChequeBankDakhilaMain m on m.cdid = d.mainid
		 inner join  srms.dbo.taxvouchers t on d.ksno = t.karobarsanket
	   where m.karobarSanketNo IN (51692213,51692222,51692235,51692253,51692271,51692266,51692283,51692291,516922103,516922111,516922121,516922136);
	;
	   UPDATE t
		SET t.syncstatus = 2
		FROM srms.dbo.taxvouchers t
		INNER JOIN dbo.revChequeBankDakhilaDetail d ON d.ksno = t.karobarsanket
		INNER JOIN revChequeBankDakhilaMain m ON m.cdid = d.mainid
		WHERE m.karobarSanketNo IN (51692213,51692222,51692235,51692253,51692271,51692266,51692283,51692291,516922103,516922111,516922121,516922136);
	;


 
   select * from SuTRA5.dbo.revChequeBankDakhilaMain where karobarSanketNo=5859212481; 
   select * from SuTRA5.dbo.revChequeBankDakhilaDetail where mainid=80125508439705; 
   select * from  srms.dbo.taxvouchers t where t.karobarsanket = 58532132182
   select * from srms.dbo.chequeBankDakhilaDetail where mainid = 80125508439705
   select * from srms.dbo.chequeBankDakhilaMain where karobarSanketNo  = 5859213764