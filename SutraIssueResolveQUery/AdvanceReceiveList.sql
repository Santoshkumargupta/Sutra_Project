USE [SuTRA5]
GO

/****** Object:  UserDefinedFunction [dbo].[AdvanceReceiverList]    Script Date: 6/19/2025 1:21:07 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [dbo].[AdvanceReceiverList](@rtype numeric=0,@orgid numeric)       
returns @temptable TABLE (
                  rid varchar(24),
				  orgid numeric(18,0),
				  namenp nvarchar(500),
				  nameen varchar(500),
				  postnp nvarchar(500),
				  posten nvarchar(500),
                  isinpeski numeric,
				  isindharauti numeric,
				  rtype  varchar(500),
				  dorder numeric,
				  vatpan nvarchar(500),
				  email varchar(500),
				  [address] nvarchar(800),
                  cperson nvarchar(500),
				  mobile nvarchar(200),
				  bankid numeric(18,0),
				  banknamenp nvarchar(200),
				  banknameen nvarchar(200),
				  accountno nvarchar(200),
				  nchl4 nvarchar(20),
				  nchlcode nvarchar(20),
                  branch nvarchar(50),
				  branchcode nvarchar(50),
				  etdscode numeric(18,0),
				  irdoffice numeric(18,0),
				  approved int,[disabled] int,
				  [chequepathid]  varchar(150),
				  isEFT int,
				  isValidBankAccNo int,
				  orgcode  nvarchar(20),
				  bankcode varchar(5),
				  accountname varchar(500),
				  officetype  numeric(18,0))       
as       
begin       
		Declare @adminid numeric(18,0)
		select @adminid=adminid from admin_org_str where orgidint=@orgid

    	declare @i numeric,@x datetime,@fyid numeric,@keys varchar(500)
		if @rtype=1 -- Officials
		   insert into @temptable(isEFT,accountname,rid,rtype,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo) 
		   select isnull(b.isEFT,0),onameen,oid,1,orgid,onamenp,onameen,opnamenp,trim(opnameen),isinpeski,1,dorder,isnull(vatpan,''),o.email,'',mobileno,etdscode,o.approved ,o.[disabled],o.InternalRevenueOffice,isnull(o.bankid,0),isnull(banknamenp,''),isnull(banknameen,''),isnull(accountno,''),isnull(bb.nameen,''),isnull(bb.code,'0'),isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo
		   from com_officials as o inner join com_officials_designation as op on o.postid=op.opid
		   left join com_bank_info as b on o.bankid=b.bankid
		    left join com_bank_branch_info as bb on o.branchid=bb.branchid

		   where orgid=@orgid --and o.approved=1 and o.disabled=0
		 else if @rtype=2 -- employee
		  insert into @temptable(isEFT,accountname,rid,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo) 
		 select isnull(b.isEFT,0),trim(firstnameen)+' '+trim(lastnameen),id,@orgid,firstnamenp+' '+lastnamenp,trim(firstnameen)+' '+trim(lastnameen),isnull(postnamenp,''),postnameen,isinpeski,2,2,1,isnull(vatpanno,''),e.email,'',isnull(mobile,'') as mobile,etdscode,e.approved ,e.[disabled],e.InternalRevenueOffice,isnull(e.bankid,0),isnull(banknamenp,''),isnull(banknameen,''),isnull(accountno,'') ,isnull(bb.nameen,''),isnull(bb.code,'0'),isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo
		 from hr_employee as e left join hr_emp_post as p on e.postid=p.postid left join com_bank_info as b on e.bankid=b.bankid		  
		    left join com_bank_branch_info as bb on e.bankbranchid=bb.branchid
			where e.isEmp=0 and (e.orgid=@orgid or e.adminid=@orgid)  --and e.approved=1 and e.disabled=0
		else if @rtype=7 -- Sub Ordinat office
		  --set @keys=(select keys  from admin_org_str  as o where o.orgidint=@orgid) 
		   insert into @temptable(isEFT,accountname,rid,rtype,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,accountno,banknamenp,banknameen,nchlcode,nchl4,isValidBankAccNo) 
		   select distinct isnull(b.isEFT,0), trim(orgnameen),orgidint,7,orgidint,orgnamenp,trim(orgnameen),isnull(orgtypenp,''),isnull(orgtypeen,''),1,1,1,isnull(vatno,''),o.email,'',o.phone,0 as etdscode,o.approved ,o.[disabled],o.InternalRevenueOffice,isnull(o.obankid,'0'),isnull(o.oaccountno,'') ,isnull(b.banknamenp,''),b.banknameen,isnull(nchlcode,0),isnull(nchl4,0),o.isValidBankAccNo as isValidBankAccNo
		   from admin_org_str  as o left join admin_org_type as t on o.orgtype=t.id
		   left join com_bank_info as b on o.obankid=b.bankid
		   where (o.orgidint=@orgid) --and o.approved=1 and o.disabled=0 and isvirtual=0
		   union
		   select distinct isnull(b.isEFT,0), trim(orgnameen),orgidint,7,orgidint,orgnamenp,trim(orgnameen),isnull(orgtypenp,''),isnull(orgtypeen,''),1,1,1,isnull(vatno,''),o.email,'',o.phone,0 as etdscode,o.approved ,o.[disabled],o.InternalRevenueOffice,isnull(o.obankid,'0'),isnull(o.oaccountno,''),isnull(b.banknamenp,''),isnull(b.banknameen,''),isnull(nchlcode,0),isnull(nchl4,0),o.isValidBankAccNo as isValidBankAccNo
		   from admin_org_str  as o left join admin_org_type as t on o.orgtype=t.id
		   left join com_bank_info as b on o.obankid=b.bankid where (parentorgid=@orgid) --and o.approved=1 and o.disabled=0 and isvirtual=0

	 else if @rtype=9 -- InternalRevenueOffice
		 /* 
		   insert into @temptable(rid,rtype,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,nchlcode,nchl4,isValidBankAccNo) 
		   select id,9,id,namenp,'','','',1,1,1,'','','','',0 as etdscode,1 ,0,id,0,0,0
		   from InternalRevenueOffice --and o.approved=1 and o.disabled=0 and isvirtual=0
		   */
		   insert into @temptable(isEFT,accountname,rid,orgid,orgcode,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,bankcode,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo,officetype) 
		 select isnull(b.isEFT,0),accountname,id,@orgid,code,namenp,trim(nameen),'','',0,0,9,9,0,'','',0,0,e.approved ,e.[disabled],id,isnull(b.bankid,0) as bankid,isnull(banknamenp,''),isnull(banknameen,''),isnull(e.bankCode,'0') ,isnull(e.accountno,''),'0','0',isnull(nchlcode,0),isnull(nchl4,0),1 as isValidBankAccNo,officetype
		 from InternalRevenueOffice as e  
		 left join com_bank_info as b on e.bankCode=b.nchlcode
		where  isnull(code,'0')<>'0'  --and e.approved=1 and e.disabled=0 

		 else if @rtype=99 -- Government Bank Account
	
	     insert into @temptable(b.isEFT,accountname,rid,orgid,orgcode,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,bankcode,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo) 
		 select isnull(b.isEFT,0),e.accountnameen,id,@orgid,bat.code, e.accountnamenp +' '+ bat.code +' '+bat.accounttypenp,trim(accountnameen),'','',0,0,99,99,0,'','',0,0,e.approved ,e.[disabled],id,isnull(e.bankid,0) as bankid,isnull(banknamenp,''),isnull(banknameen,''),isnull(b.bankcode,'0') ,isnull(e.accountno,''),'0','0',isnull(nchlcode,0),isnull(nchl4,0),1 as isValidBankAccNo
		 from com_bankaccount_org as e 
		 inner join com_bank_account_type as bat on e.accounttypeid=bat.atid
		 inner join com_bank_info as b on e.bankid=b.bankid
		inner join dbo.getReturnTSA(@adminid) as bo on isnull(nullif(e.orgid,0),e.adminid)=bo.orgidint   
		 where  nullif(accountnameen,'') is not null  and e.approved=1 and e.disabled=0 
		 and atid in(3,62256361450595640 , 2673304305879601,668192575898079)


		 else  if (@rtype>=3 or @rtype<=6 or  @rtype=8 or @rtype=10 or @rtype=11) and @rtype>0 -- contractor
		 begin
		 if  @rtype=5 
		      insert into @temptable(isEFT,accountname,rid,rtype,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,dorder,vatpan,email,[address],cperson,mobile,bankid,banknamenp,banknameen,accountno,branch,branchcode,etdscode,approved ,[disabled],irdoffice,nchlcode,nchl4,isValidBankAccNo)
		   select isnull(b.isEFT,0),trim(c.nameen),cid,@rtype,orgid,trim(c.namenp),trim(c.nameen),designation,'',isinpeski,isindharauti,1,isnull(vatpan,'') as vatpan,c.email,c.[address],cpersonnp,mobile,c.bankid,isnull(b.banknamenp,''),isnull(b.banknameen,''),accountno,isnull(bb.nameen,''),isnull(bb.code,''),etdscode,c.approved ,c.[disabled] ,InternalRevenueOffice,isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo
		   from com_contractor as c 
			 left join com_bank_info as b on c.bankid=b.bankid 			 
		    left join com_bank_branch_info as bb on c.branchid=bb.branchid		   
		   where ( (adminid=@adminid or adminid=0) and (orgid=@orgid or orgid=0)) and ctype in (3,4,5,6) --and approved=1 and disabled=0
	    else
		   insert into @temptable(b.isEFT,accountname,rid,rtype,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,dorder,vatpan,email,[address],cperson,mobile,bankid,banknamenp,banknameen,accountno,branch,branchcode,etdscode,approved ,[disabled],irdoffice,nchlcode,nchl4,isValidBankAccNo)
		   select isnull(b.isEFT,0),trim(c.nameen),cid,@rtype,orgid,trim(c.namenp),trim(c.nameen),designation,'',isinpeski,isindharauti,1,isnull(vatpan,'') as vatpan,c.email,c.[address],cpersonnp,mobile,c.bankid,isnull(b.banknamenp,''),isnull(b.banknameen,''),accountno,isnull(bb.nameen,''),isnull(bb.code,''),etdscode,c.approved ,c.[disabled] ,InternalRevenueOffice,isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo
		   from com_contractor as c 
			 left join com_bank_info as b on c.bankid=b.bankid 			 
		    left join com_bank_branch_info as bb on c.branchid=bb.branchid
		   
		   where ( (adminid=@adminid or adminid=0) and (orgid=@orgid or orgid=0))  and ctype=@rtype   --and approved=1 and disabled=0

		   end
		else
		begin
       
		insert into @temptable(isEFT,accountname,rid,orgid,orgcode,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,accountno,bankcode,branch,branchcode,nchlcode,nchl4,isValidBankAccNo,officetype) 
		 select isnull(b.isEFT,0),accountname,id,@orgid,code,namenp ,trim(nameen),'','',0,0,9,9,0,'','',0,0,e.approved ,e.[disabled],id,isnull(b.bankid,0) as bankid,isnull(banknamenp,''),isnull(banknameen,''),isnull(e.accountno,'') ,isnull(e.bankCode,'0'),'0','0',isnull(nchlcode,0),isnull(nchl4,0),1 as isValidBankAccNo,officetype
		 from InternalRevenueOffice as e  
		 left join com_bank_info as b on e.bankCode=b.nchlcode
		where  isnull(code,'0')<>'0'  --and e.approved=1 and e.disabled=0  
		 
		 -- Government Bank Account
	
	     insert into @temptable(isEFT,accountname,rid,orgid,orgcode,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,bankcode,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo) 
		 select isnull(b.isEFT,0),e.accountnameen,id,@orgid,bat.code, e.accountnamenp +' '+ bat.code +' '+bat.accounttypenp,trim(accountnameen),'','',0,0,99,99,0,'','',0,0,e.approved ,e.[disabled],id,isnull(e.bankid,0) as bankid,isnull(banknamenp,''),isnull(banknameen,''),isnull(b.bankcode,'0') ,isnull(e.accountno,''),'0','0',isnull(nchlcode,0),isnull(nchl4,0),1 as isValidBankAccNo
		 from com_bankaccount_org as e 
		 inner join com_bank_account_type as bat on e.accounttypeid=bat.atid
		 inner join com_bank_info as b on e.bankid=b.bankid
		 inner join dbo.getReturnTSA(@adminid) as bo on isnull(nullif(e.orgid,0),e.adminid)=bo.orgidint   
		 where  nullif(accountnameen,'') is not null  and e.approved=1 and e.disabled=0 
		 and atid in(3,62256361450595640 , 2673304305879601,668192575898079)
 


		 insert into @temptable(isEFT,accountname,rid,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo) 
		 select isnull(b.isEFT,0),trim(onameen),oid,@orgid,onamenp,onameen,opnamenp,trim(opnameen),isinpeski,1,1,dorder,isnull(vatpan,'') as vatpan,o.email,'',mobileno,etdscode,o.approved, o.[disabled],o.InternalRevenueOffice,isnull(o.bankid,0),isnull(banknamenp,''),isnull(banknameen,''),isnull(accountno,''),isnull(bb.nameen,''),isnull(bb.code,'0'),isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo 
		 from com_officials as o inner join com_officials_designation as op on o.postid=op.opid
		  left join com_bank_info as b on o.bankid=b.bankid
		  left join com_bank_branch_info as bb on o.branchid=bb.branchid

		  where orgid=@orgid --and o.approved=1 and o.disabled=0
		
		 insert into @temptable(isEFT,accountname,rid,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,etdscode,approved ,[disabled],irdoffice,bankid,banknamenp,banknameen,accountno,branch,branchcode,nchlcode,nchl4,isValidBankAccNo) 
		 select isnull(b.isEFT,0),trim(firstnameen)+' '+trim(lastnameen),id,@orgid,firstnamenp+' '+lastnamenp,trim(firstnameen)+' '+trim(lastnameen),isnull(postnamenp,''),postnameen,isinpeski,2,2,1,isnull(vatpanno,''),e.email,'',isnull(mobile,'') as mobile,etdscode,e.approved ,e.[disabled],e.InternalRevenueOffice,isnull(e.bankid,0),isnull(banknamenp,''),isnull(banknameen,''),isnull(accountno,'') ,isnull(bb.nameen,''),isnull(bb.code,'0'),isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo
		 from hr_employee as e left join hr_emp_post as p on e.postid=p.postid left join com_bank_info as b on e.bankid=b.bankid		  
		    left join com_bank_branch_info as bb on e.bankbranchid=bb.branchid
			where e.isEmp=0 and (e.orgid=@orgid or e.adminid=@orgid) --and e.approved=1 and e.disabled=0
		 
		 insert into @temptable(isEFT,accountname,rid,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,bankid,banknamenp,banknameen,accountno ,etdscode,approved ,[disabled],irdoffice,branch,branchcode,nchlcode,nchl4,isValidBankAccNo)
		  select isnull(b.isEFT,0), trim(c.nameen),cid,@orgid,c.namenp,trim(c.nameen),designation,'',isinpeski,isindharauti,ctype,1,isnull(vatpan,'') as vatpan,c.email,cpersonnp,mobile,isnull(c.bankid,0),banknamenp,banknameen,accountno ,etdscode,c.approved ,c.[disabled],c.InternalRevenueOffice,isnull(bb.nameen,''),isnull(bb.code,'0'),isnull(nchlcode,0),isnull(nchl4,0),isValidBankAccNo
		  from com_contractor as c 
			 left join com_bank_info as b on c.bankid=b.bankid 			 
		    left join com_bank_branch_info as bb on c.branchid=bb.branchid

		  where (adminid=@adminid or adminid=0) and (orgid=@orgid or orgid=0)  --and c.approved=1 and c.disabled=0
		   
		   insert into @temptable(isEFT,accountname,rid,orgid,namenp,nameen,postnp,posten,isinpeski,isindharauti,rtype,dorder,vatpan,email,cperson,mobile,bankid,banknamenp,banknameen,accountno ,branch,branchcode,etdscode,approved ,[disabled],irdoffice,nchlcode,nchl4,isValidBankAccNo)
			select isnull(b.isEFT,0), trim(orgnameen),orgidint,orgidint,orgnamenp,trim(orgnameen),'' as postnp,'' as posten,1,0,7,7,isnull(vatno,'') as vatno,o.email,'' as cperson,isnull(o.phone,''),isnull(o.obankid,'0') as bankid,isnull(b.banknamenp,'') as banknamenp,isnull(b.banknameen,'') as banknameen,isnull(o.oaccountno,'') as accountno ,'' as branch,1 as branchcode,etdscode,o.approved ,o.[disabled],o.InternalRevenueOffice,isnull(nchlcode,0),isnull(nchl4,0),o.isValidBankAccNo as isValidBankAccNo
			from admin_org_str  as o left join admin_org_type as t on o.orgtype=t.id
			left join com_bank_info as b on o.obankid=b.bankid 
			where (o.orgidint=@orgid ) --and o.approved=1 and o.disabled=0 and isvirtual=0
			union
			select isnull(b.isEFT,0), trim(orgnameen),orgidint,orgidint,orgnamenp,orgnameen,'' as postnp,'' as posten,1,0,7,7,isnull(vatno,'') as vatno,o.email,'' as cperson,isnull(o.phone,''),isnull(o.obankid,'0') as bankid,isnull(b.banknamenp,'') as banknamenp,isnull(b.banknameen,'') as banknameen,isnull(o.oaccountno,'') as accountno ,'' as branch,1 as branchcode,etdscode,o.approved ,o.[disabled],o.InternalRevenueOffice ,isnull(nchlcode,0),isnull(nchl4,0),o.isValidBankAccNo as isValidBankAccNo
			from admin_org_str  as o left join admin_org_type as t on o.orgtype=t.id
			left join com_bank_info as b on o.obankid=b.bankid 
			where ( parentorgid=@orgid) --and o.approved=1 and o.disabled=0 and isvirtual=0
		end

		update t set t.bankid=s.bankid,t.banknamenp=s.banknamenp,t.banknameen=s.banknameen
		,t.accountno=s.accountno,t.branch=s.branch,t.branchcode=s.branchcode
		,isEFT=s.isEFT
		from @temptable as t inner join (select a.id,a.orgid,a.contractorid,b.bankid,b.bankcode,b.accountname,b.accountno
,c.banknamenp,c.banknameen,c.nchl4,c.nchlcode,0 as branch,c.branchcode,c.isEFT
from acc_eft_receiver_org as a
inner join acc_eft_receiver_accno as b on a.accountid=b.id
inner join com_bank_info as c on b.bankid=c.bankid) as s 
on t.rid=s.contractorid


		--update t set t.isEFT=s.isEFT from @temptable as t inner join com_bank_info as s on t.bankid=s.bankid

return       
end 
GO


