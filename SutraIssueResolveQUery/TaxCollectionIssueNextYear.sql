
 select calculationid,sum(dramount-cramount) as balance 
 from  revLagat  where  adminid=100632250740832520 
      and (taxpayerid=38382357220272534 or isnull(taxpayerid1,taxpayerid)=38382357220272534)
	  and fyid=22 
	  group by calculationId having sum(dramount-cramount)>0

select calculationId, dramount,cramount,(dramount-cramount)netAmt, * from revLagat where adminid =100632250740832520
 and taxpayerid=38382357220272534
 and fyid=22

 update revLagat set dramount = 2850.00 where lagatId=60999667884776493