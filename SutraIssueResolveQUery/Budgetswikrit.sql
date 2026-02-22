

  -- select * from awpb_conditional_grant
select  i.namenp as activity,d.*
from awpb_conditional_grant as i
         inner join awpb_conditional_grant_swbudget as d on i.cgsaid = d.cgsaid
where i.fyid =22
  and i.orgid = 100612242658438307
  and i.subprogramid = 80114302511 and budget =2018000;

 select tb,fqb,sqb,tqb,source,* from  awpb_sub_activity_igreceive_detail 
          where orgid1 = 100612242658438307 andfyid1=22 and tb =2018000  

delete from awpb_sub_activity_igreceive_detail where id = 13925702465294084


select subprogramid,
       dbo.getProgramCodeById(subprogramid)                          as code,
       dbo.getprogramnamebyid(subprogramid, 'Np'),
      tb,
       0                                                             as approved,
       programid,
       dbo.getreceivedbudgetbyprogramid(lmorgid, fyid, subprogramid) as b2
from (select *
      from (select lmorgid,
                   fyid,
                   programid,
                   fromadminlevel,
                   fromadminid,
                   fromorgid,
                   subprogramid,
                   lineitemid,
                   totaltarget,
                   fqt,
                   sqt,
                   tqt,
                   tb,
                   b.fqb,
                   b.sqb,
                   b.tqb,
                   a.said,
                   b.sourcelevel,
                   b.source,
                   b.revenueitem,
                   b.supporttype,
                   b.sourcelevel1,
                   b.source1,
                   b.revenueitem1,
                   b.supporttype1
            from awpb_sub_activity_igreceive as a
                     left join awpb_sub_activity_igreceive_detail as b on a.said = b.said
            where lmorgid = 100612242658438307
              and fyid = 22
            except
            select lmorgid,
                   fyid,
                   programid,
                   fromadminlevel,
                   fromadminid,
                   fromorgid,
                   subprogramid,
                   lineitemid,
                   totaltarget,
                   fqt,
                   sqt,
                   tqt,
                   tb,
                   b.fqb,
                   b.sqb,
                   b.tqb,
                   a.said,
                   b.sourcelevel,
                   b.source,
                   b.revenueitem,
                   b.supporttype,
                   b.sourcelevel1,
                   b.source1,
                   b.revenueitem1,
                   b.supporttype1
            from awpb_sub_activity_planning as a
                     left join awpb_sub_activity_planning_detail as b on a.said = b.said
            where lmorgid = 100612242658438307
              and fyid = 22
              and costcentertype = 2
              and igsaid > 0) as u1
      Union
      select *
      from (select lmorgid,
                   fyid,
                   programid,
                   fromadminlevel,
                   fromadminid,
                   fromorgid,
                   subprogramid,
                   lineitemid,
                   totaltarget,
                   fqt,
                   sqt,
                   tqt,
                   tb,
                   b.fqb,
                   b.sqb,
                   b.tqb,
                   a.said,
                   b.sourcelevel,
                   b.source,
                   b.revenueitem,
                   b.supporttype,
                   b.sourcelevel1,
                   b.source1,
                   b.revenueitem1,
                   b.supporttype1
            from awpb_sub_activity_planning as a
                     left join awpb_sub_activity_planning_detail as b on a.said = b.said
            where lmorgid = 100612242658438307
              and fyid = 22
              and costcentertype = 2
              and igsaid > 0
            except
            select lmorgid,
                   fyid,
                   programid,
                   fromadminlevel,
                   fromadminid,
                   fromorgid,
                   subprogramid,
                   lineitemid,
                   totaltarget,
                   fqt,
                   sqt,
                   tqt,
                   tb,
                   b.fqb,
                   b.sqb,
                   b.tqb,
                   a.said,
                   b.sourcelevel,
                   b.source,
                   b.revenueitem,
                   b.supporttype,
                   b.sourcelevel1,
                   b.source1,
                   b.revenueitem1,
                   b.supporttype1
            from awpb_sub_activity_igreceive as a
                     left join awpb_sub_activity_igreceive_detail as b on a.said = b.said
            where lmorgid = 100612242658438307
              and fyid = 22) as u2) as x




select isnull(sum(tb), 0)
from awpb_sub_activity_igreceive_detail as a
         right join (select said
                     from awpb_sub_activity_igreceive
                     where fyid = 22
                       and lmorgid = 100612242658438307
                       and subprogramid = 80220407511) as b
                    on a.said = b.said;


