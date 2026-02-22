with temp1 as( 
 select o.orgnameen as PalikName, eftno ,sum(acceq.paidamount) As TotalAmt  from acc_epayment_resendlog  acc
      inner join acc_journalcheque acceq on acc.rjournalid = acceq.journalid
      inner join admin_org_str o on   acceq.orgid = o.orgidint 
    where acc.entrydate between '2025-07-20'  and '2025-12-02'
   -- and acc.fremarks like 'Debit Failure. TIME OUT%'
     group by  o.orgnameen,eftno
     )

     select * from temp1 ep where ep.eftno not in (select eftno from acc_epayment )