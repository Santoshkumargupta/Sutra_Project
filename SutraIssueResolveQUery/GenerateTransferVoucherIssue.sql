SELECT
    dbo.newidint() AS newidint,
    CONCAT(
        CAST(sourcelevel   AS VARCHAR(50)), ':',
        CAST(source        AS VARCHAR(50)), ':',
        CAST(revenueitem   AS VARCHAR(50)), ':',
        CAST(supporttype   AS VARCHAR(50)), ':',
        CAST(sourcelevel1  AS VARCHAR(50)), ':',
        CAST(source1       AS VARCHAR(50)), ':',
        CAST(revenueitem1  AS VARCHAR(50)), ':',
        CAST(supporttype1  AS VARCHAR(50))
    ) AS ids,
    s.*
FROM dbo.[SourceWiseIncomeTransfer](22, 100642250757589540, 9, 'np') AS s
ORDER BY
    sourcelevel,
    source,
    revenueitem,
    supporttype,
    sourcelevel1,
    source1,
    revenueitem1,
    supporttype1;


    sp_helptext'dbo.[SourceWiseIncomeTransfer]'


select  * from acc_journalmaster_revenue where fyid = 22 and orgid =100642250757589540
select revenueitemidexp,revenueitemid1, * from acc_journaldetail_revenue jd where jd.journaldetailid= 10161042564611296


update acc_journaldetail_revenue  set revenueitemidexp =10010,revenueitemid1=0,revenueitemid1exp=10010 
where journaldetailid= 10161042564611296

ENABLE TRIGGER ALL
ON acc_journaldetail_revenue;

SELECT  jd.journaldetailid,
         sourcelevelidexp
		,jd.sourceidexp
		,revenueitemidexp
		,supporttypeidexp
		,sourcelevelid1exp
		,sourceid1exp
		,revenueitemid1exp
		,supporttypeid1exp
		,sum(CASE 
				WHEN accounthead IN (
						1006
						,2006
						,1012
						)
					THEN cramount - dramount
				ELSE 0
				END) AS incomeAmount
		,sum(CASE 
				WHEN accounthead = 1009
					THEN Dramount - Cramount
				ELSE 0
				END) AS transferAmount
		,
		--sum(case when accounthead=1002 then Dramount-Cramount else 0 end) as balance  
		sum(cramount - dramount) AS balnce
		,sum(cramount - dramount) AS bankbalanceAmount
		,0 AS cashbalanceAmount
	FROM acc_journalmaster_revenue AS jm WITH (NOLOCK)
	INNER JOIN acc_journaldetail_revenue AS jd WITH (NOLOCK) ON jm.jid = jd.journalid
	--where jm.isapproved=1 and adminid=@adminid  and fyid=@vfyid and jm.journaltype=@vjournaltype  and accounthead in(1009,1006)  
	WHERE adminid = 100642250757589540
		AND fyid = 22
		AND jm.journaltype = 9
		AND (
			(
				accounthead IN (
					1006
					,2006
					,1012
					)
				AND jm.isapproved = 1
				)
			OR accounthead IN (1009)
			) and revenueitemidexp =0
	GROUP BY jd.journaldetailid, sourcelevelidexp
		,sourceidexp
		,revenueitemidexp
		,supporttypeidexp
		,sourcelevelid1exp
		,sourceid1exp
		,revenueitemid1exp
		,supporttypeid1exp