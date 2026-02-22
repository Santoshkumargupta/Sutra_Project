
select p.id as ppid, p.name,cast(p.userid as varchar) as userid,p.code,p.qricon
from revPaymentPartners p
    join revmerchantcode r on p.id=r.ppid
where p.disabled=0 and p.isqr=1 and r.mtype=1 and r.approved=1 and  r.bankorgid=20122478702918915   
order by code

select * from revPaymentPartners where id =43919399246748174



  select * from revmerchantcode where bankorgid = 20122478702918915

  update revmerchantcode set mtype = 1 where bankorgid = 20122478702918915

  select * from com_bank_org where id = 20122478702918915
  select * from admin_local_level_structure

