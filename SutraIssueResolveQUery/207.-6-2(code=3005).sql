
WITH TempORG aS (
       select  DISTINCT adminid,code admincode,namenp_mof as adminname  from admin_local_level_structure
         
           where adminlevel=4  
     )

     
 select o.adminname,o.admincode, jm.fyid,particular ,codetype, budgetno,jm.journalno,jd.entrydate, cramount , dramount 

from acc_journalmaster_deposit as jm WITH (NOLOCK)
         inner join acc_journaldetail_deposit as jd WITH (NOLOCK) on jm.jid = jd.journalid
         inner join TempORG as o on jm.adminid = o.adminid
where jm.isapproved = 1
  and codetype = 3005
  and (jm.fyid = 21)      order by entrydate














WITH TempORG aS (
       select  DISTINCT adminid,code admincode,namenp_mof as adminname  from admin_local_level_structure
         
           where adminlevel=4   
     ),
tblrev as(
select  o.adminname,o.admincode,
       'sanchitkosh' as ktypes,
       jm.fyid,
       journaltype,
       accounthead,
       sum(dramount) as dramount,
       sum(cramount) as cramount

from acc_journalmaster_revenue as jm WITH (NOLOCK)
         inner join acc_journaldetail_revenue as jd WITH (NOLOCK) on jm.jid = jd.journalid
         inner join TempORG as o on jm.adminid = o.adminid
where jm.isapproved = 1
  and accounthead in (1012, 1006, 2006, 1018, 1009, 1019, 1023)
  and ((jm.fyid = 21 and 21 - 18 > 0) or (20.0 - 18 > 0 and jm.fyid = 20.0) or koshid = 2)
group by  o.adminname,o.admincode,jm.fyid, accounthead, journaltype

 )
   ,
 tblRevReport as(
 select adminname,admincode, 
       b.code,
       b.accounttypenp,
       isnull(sum(case when fyid = 21 and (accounthead = 1012) then cramount - dramount else 0 end), 0) as cy_opbalance,
       isnull(sum(case when fyid = 21 and accounthead in (1006, 2006) then cramount - dramount else 0 end),
              0)                                                                                        as cy_recived,
       case
           when journaltype = 9 then 0 + isnull(
                   sum(case when fyid = 21 and accounthead in (1009, 1018, 1019) then cramount - dramount else 0 end),
                   0)
           else isnull(
                   sum(case when fyid = 21 and accounthead in (1009, 1018, 1019) then cramount - dramount else 0 end),
                   0) end                                                                               as cy_refund,
       case
           when journaltype = 9 then 0 + isnull(sum(case
                                                        when fyid = 21 and accounthead in (1012, 1006, 2006, 1018, 1009, 1019)
                                                            then cramount - dramount
                                                        else 0 end), 0)
           else isnull(sum(case
                               when fyid = 21 and accounthead in (1012, 1006, 2006, 1018, 1009, 1019)
                                   then cramount - dramount
                               else 0 end),
                       0) end                                                                           as cy_balance,
       isnull(sum(case when fyid = 21 and (accounthead = 1023) then dramount - cramount else 0 end),
              0)                                                                                        as cy_cashbalance,
       isnull(sum(case when fyid = 20.0 and (accounthead = 1012) then cramount - dramount else 0 end),
              0)                                                                                        as py_opbalance,
       case
           when journaltype = 9 then -3168.00 + isnull(
                   sum(case when fyid = 20.0 and accounthead in (1009, 1018, 1019) then cramount - dramount else 0 end),
                   0)
           else isnull(
                   sum(case when fyid = 20.0 and accounthead in (1009, 1018, 1019) then cramount - dramount else 0 end),
                   0) end                                                                               as py_recived,
       case
           when journaltype = 9 then -3168.00 + isnull(sum(case
                                                               when fyid = 20.0 and accounthead in (1012, 1006, 2006, 1018, 1009, 1019)
                                                                   then cramount - dramount
                                                               else 0 end), 0)
           else isnull(sum(case
                               when fyid = 20.0 and accounthead in (1012, 1006, 2006, 1018, 1009, 1019)
                                   then cramount - dramount
                               else 0 end),
                       0) end                                                                           as py_refund,
       isnull(sum(case
                      when fyid = 20.0 and accounthead in (1012, 1006, 2006, 1018, 1009, 1019) then cramount - dramount
                      else 0 end),
              0)                                                                                        as py_balance,
       isnull(sum(case when fyid = 20.0 and (accounthead = 1023) then (dramount - cramount) * (0) else 0 end),
              0)                                                                                        as py_cashbalance
from tblrev as jm
         inner join com_bank_account_type as b on jm.journaltype = b.atid
group by  adminname,admincode, b.code, b.accounttypenp, journaltype

)


,



--select sum(transfer_sk - nikasa) as balance
--from (select sum(jd.dramount - jd.cramount) as transfer_sk, cast(0 as numeric(18, 2)) as nikasa
--      from acc_journalmaster_sanchitkosh as jm
--               inner join acc_journaldetail_sanchitkosh as jd on jm.jid = jd.journalid
--               inner join ##tblorg25122561736468154068459050538691123 as o on jm.adminid = o.adminid
--      where jm.isapproved = 1
--        and accounthead in (1009, 1018)
--        and jm.fyid = 20.0
--      union
--      select 0 as transfer_sk, sum(jd.cramount - jd.dramount) as nikasa
--      from acc_journalmaster as jm
--               inner join acc_journaldetail as jd on jm.jid = jd.journalid
--               inner join ##tblorg25122561736468154068459050538691123 as o on jm.adminid = o.adminid
--      where jm.isapproved = 1
--        and jm.treasury = 1
--        and accounthead in (1007, 1018)
--        and jm.fyid = 20.0) as v;



tblsk As(

select 'sanchitkosh' as ktypes,jm.adminid, jm.fyid, accounthead, sum(dramount) as dramount, sum(cramount) as cramount
 
from acc_journalmaster_sanchitkosh as jm WITH (NOLOCK)
         inner join acc_journaldetail_sanchitkosh as jd WITH (NOLOCK) on jm.jid = jd.journalid
         inner join TempORG as o on jm.adminid = o.adminid
where jm.isapproved = 1
  and accounthead in (1012, 1008, 1018, 1009, 1019)
  and (jm.fyid = 21 or jm.fyid = 20.0)
group by jm.adminid,jm.fyid, accounthead
)
,


tblskReport as (

select
      o.adminname,o.admincode, N'ग ४.१'code,N'स्थानीय तह सञ्चित कोष खाता' accounttypenp,
       isnull(sum(case when fyid = 21 and (accounthead = 1012) then cramount - dramount else 0 end), 0) as cy_opbalance,
       isnull(sum(case when fyid = 21 and accounthead = 1008 then cramount - dramount else 0 end),
              0)                                                                                        as cy_recived,
       isnull(sum(case when fyid = 21 and accounthead in (1009, 1018, 1019) then dramount - cramount else 0 end),
              0)                                                                                        as cy_refund,
       isnull(sum(case
                      when fyid = 21 and accounthead in (1012, 1008, 1018, 1009, 1019) then cramount - dramount
                      else 0 end),
              0)                                                                                        as cy_balance,
       isnull(sum(case when fyid = 20.0 and (accounthead = 1012) then cramount - dramount else 0 end),
              0)                                                                                        as py_opbalance,
       isnull(sum(case when fyid = 20.0 and accounthead = 1008 then cramount - dramount else 0 end),
              0)                                                                                        as py_recived,
       isnull(sum(case when fyid = 20.0 and accounthead in (1009, 1018, 1019) then dramount - cramount else 0 end),
              0)                                                                                        as py_refund,
       isnull(sum(case
                      when fyid = 20.0 and accounthead in (1012, 1008, 1018, 1009, 1019) then cramount - dramount
                      else 0 end),
              0)                                                                                        as py_balance
from tblsk as jm
 inner join TempORG o on jm.adminid = o.adminid
 group by o.adminname,o.admincode

),

tbldharauti As (
select 'Dharauti' as ktypes,jm.adminid, jm.fyid, codetype, budgetno, sum(dramount) as dramount, sum(cramount) as cramount

from acc_journalmaster_deposit as jm WITH (NOLOCK)
         inner join acc_journaldetail_deposit as jd WITH (NOLOCK) on jm.jid = jd.journalid
         inner join TempORG as o on jm.adminid = o.adminid
where jm.isapproved = 1
  and codetype = 1010
  and (jm.fyid = 21 or jm.fyid = 20.0)
group by jm.adminid,jm.fyid, codetype, budgetno
 )  

 ,

 tbldharautiReport As (
 
 select  
        o.adminname,o.admincode,N'ग ३.१'code,N'स्धानीय तह धरौटी खाता' accounttypenp,
       isnull(sum(case when fyid = 21 and (budgetno = 3004) then cramount - dramount else 0 end), 0) as cy_opbalance,
       isnull(sum(case when fyid = 21 and budgetno = 3001 then cramount - dramount else 0 end),
              0)                                                                                     as cy_recived,
       isnull(sum(case when fyid = 21 and budgetno in (3002, 3003) then dramount - cramount else 0 end),
              0)                                                                                     as cy_refund,
       isnull(sum(case when fyid = 21 and budgetno in (3001, 3002, 3003, 3004) then cramount - dramount else 0 end),
              0)                                                                                     as cy_balance,
       isnull(sum(case when fyid = 20.0 and (budgetno = 3004) then cramount - dramount else 0 end),
              0)                                                                                     as py_opbalance,
       isnull(sum(case when fyid = 20.0 and budgetno = 3001 then cramount - dramount else 0 end),
              0)                                                                                     as py_recived,
       isnull(sum(case when fyid = 20.0 and budgetno in (3002, 3003) then dramount - cramount else 0 end),
              0)                                                                                     as py_refund,
       isnull(sum(case when fyid = 20.0 and budgetno in (3001, 3002, 3003, 3004) then cramount - dramount else 0 end),
              0)                                                                                     as py_balance
from tbldharauti as jm
 inner join TempORG as o on jm.adminid = o.adminid
  group by o.adminname,o.admincode
 )
select * from tbldharautiReport


  ,
   c2 as (select adminid,treasury,
                   fyid,
                   koshid,
                   accounthead,
                   revenueitemidincome,
                   sum(dramount) as dramount,
                   sum(cramount) as cramount,
                   ft,
                   oddeven
            from (select jm.adminid,
                         jm.treasury,
                         jm.fyid,
                         jm.koshid,
                         accounthead,
                         revenueitemidincome,
                         dramount,
                         cramount,
                         (case when jm.koshid = 100692492055460893 then jm.fundtypeid else 9 end)     as ft,
                         (case when jm.koshid = 100692492055460893 then (jm.fyid + 1) % 2 else 0 end) as oddeven
                  from acc_journalmaster as jm WITH (NOLOCK)
                           inner join acc_journaldetail as jd WITH (NOLOCK) on jm.jid = jd.journalid
                           inner join TempORG as o on jm.adminid = o.adminid
                  where jm.isapproved = 1
                    and accounthead in (1007, 1018, 1008, 1012, 1001, 1013, 1014, 1027, 1026)
                    and (jm.fyid = 21 or jm.fyid = 20.0)) as a
            group by adminid, treasury, fyid, koshid, accounthead, revenueitemidincome, ft, oddeven),

C2Report As(

select o.adminname,
       o.admincode,
       code,
       accounttypenp,
       isnull(sum(case
                      when fyid = 21 and (accounthead = 1012 or (revenueitemidincome in (32121, 32122)))
                          then cramount - dramount
                      else 0 end), 0) as cy_opbalance,
       isnull(sum(case
                      when fyid = 21 and ((accounthead in (1007, 1008, 1018) and
                                           (revenueitemidincome not in (32121, 32122) or treasury = 1))
                          or (accounthead in (1001, 1013, 1014, 1026, 1027))) then cramount - dramount
                      else 0 end), 0) as cy_recived,
       0                              as cy_refund,
       isnull(sum(case
                      when fyid = 21 and ( /*1*/(accounthead = 1012 or revenueitemidincome in (32121, 32122))
                          Or (accounthead in (1007, 1008, 1018) and
                              (revenueitemidincome not in (32121, 32122) or treasury = 1))
                          or (accounthead in (1001, 1013, 1014, 1026, 1027))) then cramount - dramount
                      else 0 end), 0) as cy_balance,
       isnull(sum(case
                      when fyid = 20.0 and (accounthead = 1012 or (revenueitemidincome in (32121, 32122)))
                          then cramount - dramount
                      else 0 end), 0) as py_opbalance,
       isnull(sum(case
                      when fyid = 20.0 and ((accounthead in (1007, 1008, 1018) and
                                             (revenueitemidincome not in (32121, 32122) or treasury = 1))
                          or (accounthead in (1001, 1013, 1014, 1026, 1027))) then cramount - dramount
                      else 0 end), 0) as py_recived,
       0                              as py_refund,
       isnull(sum(case
                      when fyid = 20.0 and ( /*1*/(accounthead = 1012 or revenueitemidincome in (32121, 32122))
                          Or (accounthead in (1007, 1008, 1018) and
                              (revenueitemidincome not in (32121, 32122) or treasury = 1))
                          or (accounthead in (1001, 1013, 1014, 1026, 1027))) then cramount - dramount
                      else 0 end), 0) as py_balance
from c2
         inner join (select distinct k.atid,
                                     act.code,
                                     act.accounttypenp,
                                     k.koshid              as kid,
                                     isnull(fundtypeid, 9) as ft1,
                                     isnull(ft.oddeven, 0) as oddeven
                     from (select distinct koshid, atid from com_accounttype_kosh) as k
                              inner join com_bank_account_type as act on act.atid = k.atid
                              left join AccountType_FundType as ft on k.atid = ft.atid) as k
                    on c2.koshid = k.kid and c2.ft = k.ft1 and c2.oddeven = k.oddeven
            inner join TempORG o on c2.adminid = o.adminid
                    
group by  o.adminname,
       o.admincode,code, accounttypenp, ft, c2.oddeven
       )

SELECT
    adminname,
    admincode,
    code,
    accounttypenp,
    cy_opbalance,
    cy_recived,
    cy_refund,
    cy_balance,
    cy_cashbalance,
    py_opbalance,
    py_recived,
    py_refund,
    py_balance,
    py_cashbalance
FROM tblRevReport

UNION ALL

SELECT
    adminname,
    admincode,
    code,
    accounttypenp,
    cy_opbalance,
    cy_recived,
    cy_refund,
    cy_balance,
    0 AS cy_cashbalance,
    py_opbalance,
    py_recived,
    py_refund,
    py_balance,
    0 AS py_cashbalance
FROM tblskReport

UNION ALL

SELECT
    adminname,
    admincode,
    code,
    accounttypenp,
    cy_opbalance,
    cy_recived,
    cy_refund,
    cy_balance,
    0 AS cy_cashbalance,
    py_opbalance,
    py_recived,
    py_refund,
    py_balance,
    0 AS py_cashbalance
FROM tbldharautiReport

UNION ALL

SELECT
    adminname,
    admincode,
    code,
    accounttypenp,
    cy_opbalance,
    cy_recived,
    cy_refund,
    cy_balance,
    0 AS cy_cashbalance,
    py_opbalance,
    py_recived,
    py_refund,
    py_balance,
    0 AS py_cashbalance
FROM C2Report
ORDER BY admincode, code;







 