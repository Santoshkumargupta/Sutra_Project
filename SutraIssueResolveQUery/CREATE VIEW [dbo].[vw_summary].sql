CREATE VIEW [dbo].[vw_summary1]
AS
/*  
11 samanikaran  समानिकरण अनुदान  
12 sasharta  सशर्त अनुदान  
13 samapurak समपुरक अनुदान  
14 bishes  बिशेष अनुदान  
15 sojhai सोझै भुक्तानी  
16 bastugat बस्तुगत सहायता  
17 anya  अन्य अनुदान  
  
  
26332 सशर्त अनुदान (चालु)  
26333 विशेष अनुदान (चालु)  
26334 समपुरक अनुदान  
26335 अन्य अनुदान  
26336 शसर्त अनुदान (पुँजीगत)  
26337 विशेष अनुदान (पुँजीगत)  
26331  समानिकरण  
  
*/
/*  
select igsaid,BudYear,AgencyCode,AgencyName,AccountCode,AccountName,EconomicCode,  
ActivityCode,ActivityName,SourceLevel,PriDonorCode,PriDonorName,PriSourceTypeCode,  
PriSourceTypeName,SecEconomicCode,SecEconomicName,  
(case when EconomicCode in (26332,26336) and SecDonorCode=1100001 then 12 else  
case when EconomicCode in (26333,26337) and SecDonorCode=1100001 then 14 else   
case when EconomicCode in (26334) and SecDonorCode=1100001 then 13 else   
case when EconomicCode in (26331) and SecDonorCode=1100001 then 11 else   
case when EconomicCode in (26335) and SecDonorCode=1100001 then 17 else   
 SecSourceCode  
 end  
end  
end  
end  
end) as   SecSourceCode  
,(case when EconomicCode in (26332,26336) and SecDonorCode=1100001 then N'सशर्त अनुदान' else  
case when EconomicCode in (26333,26337) and SecDonorCode=1100001 then N'बिशेष अनुदान' else   
case when EconomicCode in (26334) and SecDonorCode=1100001 then N'समपुरक अनुदान' else   
case when EconomicCode in (26331) and SecDonorCode=1100001 then N'समानिकरण अनुदान' else   
case when EconomicCode in (26335) and SecDonorCode=1100001 then N'अन्य अनुदान' else   
 SecSourceName  
 end  
end  
end  
end  
end) as  SecSourceName  
,SecDonorCode,SecDonorName,Budget,PlanBudget,Expenditure,  
RemainingBudget from (*/
SELECT a.igsaid
	,f.fy AS BudYear
	,b.lmbiscode AS AgencyCode
	,b.lgname AS AgencyName
	,m.budgetsubhead AS AccountCode
	,m.programname AS AccountName
	,b1.grantlineitem AS EconomicCode
	,a.refactivitycode AS ActivityCode
	,a.activityname AS ActivityName
	,c.sourcelevelname AS SourceLevel
	,d.code AS PriDonorCode
	,d.sourcename AS PriDonorName
	,e.code AS PriSourceTypeCode
	,e.soupporttypename AS PriSourceTypeName
	,b1.lineitemid AS SecEconomicCode
	,(
		SELECT Lineitemname
		FROM tbllineitem
		WHERE lineitemid = b1.lineitemid
		) AS SecEconomicName
	,(
		SELECT code
		FROM dbo.tblsupporttype
		WHERE (
				supporttypeid = (
					CASE 
						WHEN a.supporttypeid1 = 2
							THEN 1
						ELSE a.supporttypeid1
						END
					)
				)
		) AS SecSourceCode
	,(
		SELECT soupporttypename
		FROM dbo.tblsupporttype
		WHERE (
				supporttypeid = (
					CASE 
						WHEN a.supporttypeid1 = 2
							THEN 1
						ELSE a.supporttypeid1
						END
					)
				)
		) AS SecSourceName
	,(
		SELECT (
				CASE 
					WHEN code IN (
							1400015
							,1000001
							)
						THEN 1100001
					ELSE code
					END
				)
		FROM dbo.tblsource
		WHERE (sourceid = a.sourceid1)
		) AS SecDonorCode
	,(
		SELECT sourcename
		FROM dbo.tblsource
		WHERE (sourceid = a.sourceid1)
		) AS SecDonorName
	,a.budget AS Budget
	,b1.budget AS PlanBudget
	,b1.expenditure AS Expenditure
	,a.budget - b1.expenditure AS RemainingBudget
	,isnull((
			SELECT isnull(code, 0)
			FROM tblcomponent AS tc
			WHERE tc.componentid = a.component
			), 0) AS componentcode
	,isnull((
			SELECT isnull(namenp, N'नभएको')
			FROM tblcomponent AS tc
			WHERE tc.componentid = a.component
			), N'नभएको') AS componentname
FROM dbo.tblgrant AS a
INNER JOIN dbo.tbladminlist AS b ON a.toadminid = b.adminid
INNER JOIN dbo.tblsourcelevel AS c ON a.sourcelevelid = c.sourcelevelid
INNER JOIN dbo.tblsource AS d ON a.sourceid = d.sourceid
INNER JOIN dbo.tblsupporttype AS e ON a.supporttypeid = e.supporttypeid
INNER JOIN dbo.tblfylist AS f ON a.fyid = f.fyid
INNER JOIN (
	SELECT x.igsaid
		,x.grantBudgetSubHead
		,x.grantlineitem
		,y.lineitemid
		,SUM(y.totalBudget) AS budget
		,SUM(ISNULL(z.expenditure, 0)) AS expenditure
	FROM dbo.tblgrant AS x
	INNER JOIN dbo.tblbudget AS y ON x.igsaid = y.grantid
	LEFT JOIN dbo.tblexpenditure AS z ON y.subactivitydid = z.subactivitydid
	GROUP BY x.igsaid
		,x.grantBudgetSubHead
		,x.grantlineitem
		,y.lineitemid
	) AS b1 ON a.igsaid = b1.igsaid
LEFT JOIN dbo.tblprogramlist AS m ON a.grantBudgetSubHead = m.programid
	/*  ) as vtable*/
