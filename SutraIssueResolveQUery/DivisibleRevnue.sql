

WITH TempORG aS (
       select  DISTINCT adminid,code admincode,namenp_mof as adminname  from admin_local_level_structure
         
           where adminlevel=4
     )
     


select  v.adminname, v.admincode,code, namenp, income, transfer, (income - transfer) as balance
from (select t.admincode,t.adminname, budgetno,
             isnull(sum(case when accounthead in (1006, 2006, 1012) then cramount - dramount else 0 end), 0) as income,
             isnull(sum(case when accounthead in (1009) then dramount - cramount else 0 end), 0)             as transfer
      from acc_journalmaster_revenue as jm
               inner join acc_journaldetail_revenue as jd on jm.jid = jd.journalid
               inner join TempORG t on jm.adminid =t.adminid 
      where jm.isapproved = 1
        and accounthead in (1006, 2006, 1009, 1012)
        and jm.fyid = 21
        and jm.koshid = 2
--         and (jm.orgid = 100562250746118560 or jm.adminid = 100562250746118560)
        and (jm.journaldateint between 1040637 and 1041134)
      group by  t.admincode,t.adminname,budgetno) as v
         inner join coa_final as c on v.budgetno = c.id where c.Code in (11691,
14219,
14229,
14243,
15111,
32121,
32122,
33342)
order by code


