


WITH TempORG aS (
       select  DISTINCT adminid,code admincode,namenp_mof as adminname  from admin_local_level_structure
         
           where adminlevel=4   and provinceid= 1
     ),
 awbpProgram as(
 
select programid as pid from awpb_program as p 
inner join TempORG as t on p.adminid=t.adminid  where adminlevel=4 and koshid in(select id from dbo.getformalkosh()) 
 ),
 activityRevenuItem As (
 
 select adminid, revenueitem,sum(budget) as budget,sum(expenditure) as expenditure from (
 select adminid,said,id,revenueitem,sum(budget) as budget from ( select a.adminid,a.said,b.id,(case when revenueitem=13316 then 13317 else revenueitem end) as revenueitem,sum(tb)/1 as budget 
 from awpb_sub_activity  as a   WITH (NOLOCK)  
 inner join  awpb_sub_activity_detail as b   WITH (NOLOCK)  on a.said=b.said 
 inner join TempORG as o on a.adminid=o.adminid 
 where a.fyid=21 and costcentertype=1 and treasury=1    and sourcelevel=1 
 group by a.adminid,a.said,b.id,revenueitem ) as v group by adminid,said,id,revenueitem  	) as a left join (
 select  subactivityid,subactivitydid,sum(dramount-cramount)/1 as expenditure from acc_journalmaster as a   WITH (NOLOCK) 
 inner join acc_journaldetail as b  WITH (NOLOCK)  on a.jid=b.journalid   
 where  a.fyid=21 and isapproved=1 and treasury=1 and b.accounthead in(1001,1013,1014,1026,1027)
 group by subactivityid,subactivitydid) as b on a.said=b.subactivityid and a.id=b.subactivitydid group by adminid,revenueitem

 ),
tblRPT AS(
          
      select o.adminid,o.admincode,o.adminname,ar.revenueitem,isnull(sum(ar.budget),0) as budget ,isnull(sum(ar.expenditure),0) as expenditure 
        from TempORG o left join activityRevenuItem ar on o.adminid= ar.adminid group by o.adminid,admincode,adminname,revenueitem
 ),
 c1 as (  select  adminid,admincode,adminname,revenueitem,sum(budget) as budget ,sum(expenditure) as expenditure from  tblRPT
          group by revenueitem,adminid,admincode,adminname
 ), 
 c2 as (select distinct x.adminname,x.admincode, revenueitem as ritem, (case when revenueitem1=13316 then 13317 else revenueitem1 end) 
 as revenueitem,sum(lmbisbudget)/1 as lmbisbudget,sum(b.fqr)/1 as fqr ,sum(sqr)/1 as sqr,sum(tqr)/1 as tqr,sum(b.currentreturn)/1 as currentreturn,
 sum(b.prevreturn)/1 as prevreturn ,/*STRING_AGG(b.remarks,',')*/'' as remarks
 from annual_report_grants as a 
 inner join annual_report_grants_detail as b on a.id=b.mid 
 inner join TempORG as x on x.adminid=a.orgid   
 where fyid=21 and sourcelevel=1  group by  x.adminname,x.admincode, (case when revenueitem1=13316 then 13317 else revenueitem1 end),revenueitem 
 ),

 c3 as ( select adminname,admincode, revenueitemid,sum(release) as release from ( 
               select  tmo.adminname,tmo.admincode, (case when b.revenueitemid=13316 then 13317 else b.revenueitemid end) as revenueitemid ,
               sum(cramount-dramount)/1 as release from acc_journalmaster_sanchitkosh as a  WITH (NOLOCK)
               inner join acc_journaldetail_sanchitkosh as b  WITH (NOLOCK)  on a.jid=b.journalid
               inner join  TempORG as tmo on tmo.adminid=a.adminid
               where  a.isapproved=1  and revenueitemid in (13311,13312,13313,13314,13315,13316,13317,13318,13319) 
               and accounthead in(1008,1019) and a.fyid=21 and sourcelevelid=1 
               group by b.revenueitemid  ,tmo.adminname,tmo.admincode) as v  group by revenueitemid ,adminname,admincode 
               
       ),
mainresult as (
   select  c1.adminname,c1.admincode, c1.revenueitem,c2.ritem,
           isnull(sum(c1.budget),0) as budget ,
           isnull(sum(c3.release),0) as release
           --isnull(sum(c1.expenditure),0) as expenditure , 
           --isnull(sum(c2.lmbisbudget),0) as lmbisbudget,
           --isnull(sum(c2.fqr),0) as fqr,isnull(sum(sqr),0) as sqr,
           --isnull(sum(c2.tqr),0) as tqr, 
           --isnull(sum(c2.fqr+ c2.sqr+ c2.tqr),0) as tr,
           --isnull(sum(c2.lmbisbudget-c1.budget),0) as bdiff,
           --isnull(sum(c2.fqr+ c2.sqr +c2.tqr-c3.release),0) as rdiff,
           --isnull(sum(c2.fqr+ c2.sqr+ c2.tqr-isnull(c1.expenditure,0)),0) as tref,
           --isnull(sum(c2.currentreturn),0) as currentreturn,
           --isnull(sum(c2.prevreturn),0) as prevreturn,
           --STRING_AGG(c2.remarks,',') as remarks 
           from c1 
         left join c2 on c1.admincode=c2.admincode and (c1.revenueitem = c2.revenueitem)
         left join c3 on c1.admincode=c3.admincode and (c1.revenueitem=c3.revenueitemid )
           where c1.revenueitem is not null or c1.revenueitem<>'0' 
           group by c1.adminname,c1.admincode, c1.revenueitem,c2.ritem 

   ) 
   
   
   -- select * from mainresult  
   
   
   ,
b AS (
    SELECT *
    FROM (
        SELECT adminname, admincode, ritem, budget
        FROM mainresult
    ) s
    PIVOT (
        SUM(budget)
        FOR ritem IN (
            [26331],[26332],[26333],[26334],[26335],
            [26336],[26337],[2633300],[2633700]
        )
    ) p
),
r AS (
    SELECT *
    FROM (
        SELECT adminname, admincode, ritem, release
        FROM mainresult
    ) s
    PIVOT (
        SUM(release)
        FOR ritem IN (
            [26331],[26332],[26333],[26334],[26335],
            [26336],[26337],[2633300],[2633700]
        )
    ) p
),

k as(
SELECT
    b.adminname,
    b.admincode,
    
    -- Budget columns
    b.[26331] AS Budget_26331,
    b.[26332] AS Budget_26332,
    b.[26333] AS Budget_26333,
    b.[26334] AS Budget_26334,
    b.[26335] AS Budget_26335,
    b.[26336] AS Budget_26336,
    b.[26337] AS Budget_26337,
    b.[2633300] AS Budget_2633300,
    b.[2633700] AS Budget_2633700,
    
    -- Release columns
    r.[26331] AS Release_26331,
    r.[26332] AS Release_26332,
    r.[26333] AS Release_26333,
    r.[26334] AS Release_26334,
    r.[26335] AS Release_26335,
    r.[26336] AS Release_26336,
    r.[26337] AS Release_26337,
    r.[2633300] AS Release_2633300,
    r.[2633700] AS Release_2633700

FROM b
JOIN r
    ON b.admincode = r.admincode
)

select * from k  order by k.admincode 

