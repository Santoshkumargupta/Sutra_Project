


CREATE function [dbo].[revRevenueActivityFN](@adminid numeric(18,0))  
returns @t table(id numeric(18,0),parentid numeric(18,0),adminlevel numeric(18,0),adminid numeric(18,0),orgid numeric(18,0),coatype numeric(18,0),lineitemid numeric(18,0),code varchar(20),nameen varchar(250)  
,namenp nvarchar(400),revenueCategory numeric(18,0),frequency numeric(18,0),lagati numeric(18,0),isalias int,ispartialpayment int,isadvancepayment int,iscomposite int,isvirtual int,vname varchar(50),approved int,[disabled] int  
,isCentral int,centralNameNp nvarchar(400)  
)  
as  
begin  
  
--declare @adminid numeric(18,0)=100672250353704810  
insert into @t(id,parentid,adminlevel,adminid,orgid,coatype,lineitemid,code,nameen,namenp,revenueCategory,frequency,lagati,isalias,ispartialpayment,isadvancepayment,iscomposite,isvirtual,vname,approved,[disabled],[isCentral],[centralNameNp])  
select id,a.parentid,a.adminlevel,a.adminid,a.orgid  
,coatype,lineitemid,isnull(nullif(b.code,''),a.code) as code  
,nameen,isnull(nullif(b.aliasname,''),a.namenp) as namenp  
--,isnull(nullif(b.revCategory,0),a.revenueCategory) as revenueCategory  
,isnull(b.revCategory,a.revenueCategory) as revenueCategory  
,isnull(nullif(frequency,0),1) as frequency  
--,isnull(nullif(b.islagati,0),a.lagati) as lagati  
,isnull(b.islagati,a.lagati) as lagati  
,isalias  
--,isnull(nullif(b.partialpayment,0),a.ispartialpayment) as ispartialpayment  
,isnull(b.partialpayment,a.ispartialpayment) as ispartialpayment  
--,isnull(nullif(b.advancepayment,0),a.isadvancepayment) as isadvancepayment  
,isnull(b.advancepayment,a.isadvancepayment) as isadvancepayment  
--,(case when isnull(nullif(b.islagati,0),a.lagati)=1 then a.iscomposite else 0 end) as iscomposite  
,(case when isnull(b.islagati,a.lagati)=1 then a.iscomposite else 0 end) as iscomposite  
,0 as isvirtual  
,'' as vname  
,approved,[disabled]  
,case when a.adminid=0 then 1 else 0 end as isCentral  
,case when a.adminid=0 then a.namenp else '' end as centralNameNp  
from revRevenueActivity as a  
left join (select * from revRevenueActivityLgCode where adminid=@adminid) as b  
on a.id=b.ractivityid where (a.adminid=0 or a.adminid=@adminid) order by code  
   
 update t set t.isvirtual=1 from @t as t inner join (  
 select distinct virtualactivityid from revCompositeActivity as a  
 inner join @t as b on a.compositeactivityid=b.id where b.iscomposite=1  
 and a.adminid=@adminid) as s on t.id=s.virtualactivityid and t.lagati=1  
   
 update @t set ispartialpayment=0,isadvancepayment=0 where lagati=0  
 update @t set revenueCategory=999 where revenueCategory not in (3,4,5,6,7,98)  
 update t set t.vname=s.vname from @t as t  
 inner join revCompositeVariable as s on t.adminid=s.adminid and t.id=s.revenueactivity and t.iscomposite>0  
return  
end  
  
  