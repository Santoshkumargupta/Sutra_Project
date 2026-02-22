SELECT 
    als.namenp_mof AS Palika,
    b.*
FROM acc_epayment AS a
INNER JOIN fedrmis_vouchers AS b 
    ON a.ebpcode = b.code
INNER JOIN dbo.admin_local_level_structure AS als
    ON a.adminid = als.adminid
WHERE 
    a.fyid = 22
    AND b.pstatus = 0 AND b.code IS NOT NULL
    AND als.adminlevel = 4
ORDER BY 
    als.code



