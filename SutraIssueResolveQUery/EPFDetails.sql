



select  epm.adminid, fcgooffice as OfficeName,epfOfficeCode ,concat(contributionTypeDesc,'-',contributionType) Contribution,
totalAmount, transactionId,depositDate,depositNDate,pullDate,
verifiedDate,efd.fromMonth,efd.toMonth  
  from epf_eft_master  epm
 join epf_eft_details efd on efd.mainId = epm.transactionId
where epm.contributionType  in (8,16) and depositNDate > '2082/04/01'

order by epm.created_on desc