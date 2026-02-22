
select   * from admin_local_level_structure  where code = 80217505



select orgidint as orgid, orgidint,orgnamenp,orgnameen,isnull(officecode,'') as officecode,isnull(b.isvalid,0) as isvalid,locked   
				 from admin_org_str as a left join admin_org_katti as b on a.orgidint=b.orgid and b.kattiid=  16 
				 where  a.approved=1 and a.disabled=0 and a.adminid=  100632250745892197
				 order by a.code,orgnamenp   


select officecode, * from admin_org_katti  where adminid =100642242638315663 and kattiid = 16

update a set a.officecode=1126020 from admin_org_katti  a 
where a.adminid =100642242638315663 and a.kattiid = 16