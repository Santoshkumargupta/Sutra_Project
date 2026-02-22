 
 
 SELECT  rjournalid,* FROM  revCollectionMaster where rcid =  694691842757518
 
  update revCollectionMaster set rjournalid =0 where  rcid =  694691842757518
 
 -- AFTER UPDATING  THEN IT SHOULD  CHECKED FROM AAMDANI VAOUCHAR BANAUNE OF PRABISTI 
 
 select * from  SuTRA5_log.dbo.revCollectionMaster_l_op_log where rcid =  694691842757518
 
 
 
 select rjournalid, * from revCollectionMaster as jm 
where jm.iscanlcel = 0
  and JM.trantype = 9
  AND jm.orgid = 100692250348348493
  and jm.enterby = '30548518781467818'
  and jm.ccid = '100692250348348493'
  and jm.fyid = 22
  and jm.rjournalid = 0



select * from dbo.admin_org_Str
select * from  dbo.revCollectionMaster
select  rev.rjournalid,rev.cancelReason,rev.rcid,rev.karobarsanketno,a.orgnameen,a.orgnamenp,rev.receiptno,rev.tenderamount from dbo.revCollectionMaster  as rev
inner join dbo.admin_org_Str a on rev.orgId = a.orgidint 
where rev.rjournalid <0 and rev.entrydate >'2025-10-18' and  rev.entrydate<'2025-11-16'

 order by rev.receiptno 


 select COUNT(rev.rjournalid) CountRjournalId ,a.orgnameen from dbo.revCollectionMaster  as rev
inner join dbo.admin_org_Str a on rev.orgId = a.orgidint 
where rev.rjournalid <0 and rev.entrydate >'2025-10-18' and  rev.entrydate<'2025-11-16'
 group by a.orgnameen  order by CountRjournalId desc

select SUM(rev.tenderamount) amt  from dbo.revCollectionMaster  as rev
inner join dbo.admin_org_Str a on rev.orgId = a.orgidint 
where rev.rjournalid <0 and a.orgnameen like 'NAMOBUDDHA%'

update rev set rev.rjournalid=0 from dbo.revCollectionMaster  as rev
inner join dbo.admin_org_Str a on rev.orgId = a.orgidint 
where rev.rjournalid <0 and rev.entrydate >'2025-10-18' and  rev.entrydate<'2025-11-16'
 and  a.orgnameen like 'NAMOBUDDHA%'

NAMOBUDDHA MUNICIPALITY

