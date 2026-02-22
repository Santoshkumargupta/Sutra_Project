

    
    select kattirefid, * from acc_epayment where eftno in ( '83270382830001030','83270382830001037')
    select * from epf_eft_master where transactionId in ('83270382830001037','83270382830001030')
    select * from epf_eft_details where   mainid in ('83270382830001037','83270382830001030')


     select *from tbl_salary_kattimain t
 
     where t.kattirefid in  ('37631622586782971' ,'3988343982606998')
     group by t.kattirefid


     update t set t.tstatus =0   from tbl_salary_kattimain t
   --   inner join tbl_salary_kattidetail td on t.kattirefid = td.mainid
     where t.kattirefid in  ('37631622586782971' ,'3988343982606998')

