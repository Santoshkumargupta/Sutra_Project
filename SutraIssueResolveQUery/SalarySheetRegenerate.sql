

Select * from tbl_salarysheet_approve where orgid = '100642250759677480'

and ssgroupid = '28557458496688127' and fyid = 21

UPDATE tbl_salarysheet_approve
SET isvouchergen='0'
where months ='5' and ssgroupid = '28557458496688127' and orgid= '100642250759677480';

update  tsa set tsa.isvouchergen = '0' from  tbl_salarysheet_approve tsa  where approveid =2556594701068117