WITH temp1 AS (
    -- First SELECT: taxvouchers
    SELECT 
        1 AS type,
        CAST(a.profileid AS VARCHAR(50)) AS pid,
        CAST(a.id AS VARCHAR(50)) AS id,
        CAST(a.createdon AS DATE) AS created_at,
        a.karobarsanket,
        CAST(a.lgid AS VARCHAR(50)) AS lgid,
        a.amountcr AS amount,
        a.taxpayername,
        a.paymentstatus AS status,
        b.namenp AS district,
        c.namenp AS palika,
        d.namenp AS palikatype,
        ba.id AS bank_id,
        ba.nameen AS bank_name
    FROM taxvouchers a
    INNER JOIN admin_local_level_structure c ON c.vcid = a.lgid
    INNER JOIN admin_district b ON c.districtid = b.districtid
    INNER JOIN admin_local_level_structure_type d ON c.types = d.ltypeid
    INNER JOIN bankinfo ba ON a.bankid = ba.id
    WHERE 
        a.createdon BETWEEN '2025-08-15' AND '2025-10-08'
        AND a.paymentstatus = 0

    UNION ALL

    -- Second SELECT: taxpaymentown
    SELECT 
        2 AS type,
        CAST(a.profileid AS VARCHAR(50)) AS pid,
        CAST(a.id AS VARCHAR(50)) AS id,
        CAST(a.created_at AS DATE) AS created_at,
        a.karobarsanket,
        CAST(a.lgid AS VARCHAR(50)) AS lgid,
        a.amount,
        ISNULL(a.taxpayername, '') + ISNULL(l.fullnamenp, '') AS taxpayername,
        a.status,
        b.namenp AS district,
        c.namenp AS palika,
        d.namenp AS palikatype,
        ba.id AS bank_id,
        ba.nameen AS bank_name
    FROM taxpaymentown a
    LEFT JOIN revLinkedAccount l ON l.accountid = a.accountid
    LEFT JOIN admin_local_level_structure c ON c.vcid = a.lgid
    LEFT JOIN admin_district b ON c.districtid = b.districtid
    LEFT JOIN admin_local_level_structure_type d ON c.types = d.ltypeid
    LEFT JOIN bankinfo ba ON a.bankid = ba.id
    WHERE 
        a.created_at BETWEEN '2025-08-15' AND '2025-10-08'
        AND a.status = 0
)

-- Final selection
SELECT  top 10 *
FROM temp1 where  bank_id = 3
ORDER BY created_at DESC;