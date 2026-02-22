WITH admin_list AS
(
    SELECT
        adminid,
        o.code AS admincode,
        o.namenp_mof AS adminname
    FROM dbo.admin_local_level_structure o
    WHERE o.adminlevel = 4
),
c1 AS
(
    SELECT
        p.adminid,
        p.revenueitem AS code,
        SUM(p.projectionamount) AS projection
    FROM awpb_revenue_projection_planning p
    WHERE p.treasury = 1
      AND p.fyid = 19
      AND p.sourcelevel = 4
    GROUP BY
        p.adminid,
        p.revenueitem
),
c2 AS
(
    SELECT
        jm.adminid,
        jd.revenueitemid AS code,
        SUM(jd.cramount - jd.dramount) AS receipts
    FROM acc_journalmaster_revenue jm WITH (NOLOCK)
    JOIN acc_journaldetail_revenue jd WITH (NOLOCK)
        ON jm.jid = jd.journalid
    WHERE jm.isapproved = 1
      AND jm.fyid = 19
      AND jm.koshid = 1
      AND jd.accounthead = 1006
      AND jd.sourcelevelid = 4
    GROUP BY
        jm.adminid,
        jd.revenueitemid
),
base_data AS
(
    SELECT
        a.admincode,
        a.adminname,
        c.Code,
        ISNULL(c1.projection,0) AS projection,
        ISNULL(c2.receipts,0) AS receipts
    FROM admin_list a
    LEFT JOIN c1
        ON c1.adminid = a.adminid
    LEFT JOIN c2
        ON c2.adminid = a.adminid
       AND c2.code = c1.code
    JOIN coa_final c
        ON c.ID = ISNULL(c1.code, c2.code)
),
receipts_pivot AS
(
    SELECT *
    FROM base_data
    PIVOT
    (
        SUM(receipts)
        FOR Code IN ( [11131],[11313],[11314],[11317],[11318],
            [11451],[11452],[11479],
            [11611],[11621],[11631],[11632],[11691],
            [13411],[13412],
            [14111],[14112],[14113],[14114],[14119],
            [14121],[14122],[14123],[14124],[14129],
            [14151],[14159],[14191],[14192],
            [14211],[14212],[14213],[14216],[14217],[14218],[14219],
            [14221],[14223],[14224],[14225],[14229],
            [14241],[14242],[14243],[14244],[14245],[14249],
            [14253],[14254],[14262],[14263],[14265],
            [14311],[14312],[14313],
            [14411],[14421],
            [14511],[14521],[14529],[14531],
            [14611],
            [15111],[15112],[15113],
            [32121],[32122],[32149],
            [33143])
    ) r
),
projection_pivot AS
(
    SELECT *
    FROM base_data
    PIVOT
    (
        SUM(projection)
        FOR Code IN ( [11131],[11313],[11314],[11317],[11318],
            [11451],[11452],[11479],
            [11611],[11621],[11631],[11632],[11691],
            [13411],[13412],
            [14111],[14112],[14113],[14114],[14119],
            [14121],[14122],[14123],[14124],[14129],
            [14151],[14159],[14191],[14192],
            [14211],[14212],[14213],[14216],[14217],[14218],[14219],
            [14221],[14223],[14224],[14225],[14229],
            [14241],[14242],[14243],[14244],[14245],[14249],
            [14253],[14254],[14262],[14263],[14265],
            [14311],[14312],[14313],
            [14411],[14421],
            [14511],[14521],[14529],[14531],
            [14611],
            [15111],[15112],[15113],
            [32121],[32122],[32149],
            [33143])
    ) p
)

SELECT
    a.admincode,
    MAX(a.adminname) AS adminname,

    SUM(ISNULL(r.[11131],0)) AS r_11131,  SUM(ISNULL(p.[11131],0)) AS p_11131,
SUM(ISNULL(r.[11313],0)) AS r_11313,  SUM(ISNULL(p.[11313],0)) AS p_11313,
SUM(ISNULL(r.[11314],0)) AS r_11314,  SUM(ISNULL(p.[11314],0)) AS p_11314,
SUM(ISNULL(r.[11317],0)) AS r_11317,  SUM(ISNULL(p.[11317],0)) AS p_11317,
SUM(ISNULL(r.[11318],0)) AS r_11318,  SUM(ISNULL(p.[11318],0)) AS p_11318,

SUM(ISNULL(r.[11451],0)) AS r_11451,  SUM(ISNULL(p.[11451],0)) AS p_11451,
SUM(ISNULL(r.[11452],0)) AS r_11452,  SUM(ISNULL(p.[11452],0)) AS p_11452,
SUM(ISNULL(r.[11479],0)) AS r_11479,  SUM(ISNULL(p.[11479],0)) AS p_11479,

SUM(ISNULL(r.[11611],0)) AS r_11611,  SUM(ISNULL(p.[11611],0)) AS p_11611,
SUM(ISNULL(r.[11621],0)) AS r_11621,  SUM(ISNULL(p.[11621],0)) AS p_11621,
SUM(ISNULL(r.[11631],0)) AS r_11631,  SUM(ISNULL(p.[11631],0)) AS p_11631,
SUM(ISNULL(r.[11632],0)) AS r_11632,  SUM(ISNULL(p.[11632],0)) AS p_11632,
SUM(ISNULL(r.[11691],0)) AS r_11691,  SUM(ISNULL(p.[11691],0)) AS p_11691,

SUM(ISNULL(r.[13411],0)) AS r_13411,  SUM(ISNULL(p.[13411],0)) AS p_13411,
SUM(ISNULL(r.[13412],0)) AS r_13412,  SUM(ISNULL(p.[13412],0)) AS p_13412,

SUM(ISNULL(r.[14111],0)) AS r_14111,  SUM(ISNULL(p.[14111],0)) AS p_14111,
SUM(ISNULL(r.[14112],0)) AS r_14112,  SUM(ISNULL(p.[14112],0)) AS p_14112,
SUM(ISNULL(r.[14113],0)) AS r_14113,  SUM(ISNULL(p.[14113],0)) AS p_14113,
SUM(ISNULL(r.[14114],0)) AS r_14114,  SUM(ISNULL(p.[14114],0)) AS p_14114,
SUM(ISNULL(r.[14119],0)) AS r_14119,  SUM(ISNULL(p.[14119],0)) AS p_14119,

SUM(ISNULL(r.[14121],0)) AS r_14121,  SUM(ISNULL(p.[14121],0)) AS p_14121,
SUM(ISNULL(r.[14122],0)) AS r_14122,  SUM(ISNULL(p.[14122],0)) AS p_14122,
SUM(ISNULL(r.[14123],0)) AS r_14123,  SUM(ISNULL(p.[14123],0)) AS p_14123,
SUM(ISNULL(r.[14124],0)) AS r_14124,  SUM(ISNULL(p.[14124],0)) AS p_14124,
SUM(ISNULL(r.[14129],0)) AS r_14129,  SUM(ISNULL(p.[14129],0)) AS p_14129,

SUM(ISNULL(r.[14151],0)) AS r_14151,  SUM(ISNULL(p.[14151],0)) AS p_14151,
SUM(ISNULL(r.[14159],0)) AS r_14159,  SUM(ISNULL(p.[14159],0)) AS p_14159,

SUM(ISNULL(r.[14191],0)) AS r_14191,  SUM(ISNULL(p.[14191],0)) AS p_14191,
SUM(ISNULL(r.[14192],0)) AS r_14192,  SUM(ISNULL(p.[14192],0)) AS p_14192,

SUM(ISNULL(r.[14211],0)) AS r_14211,  SUM(ISNULL(p.[14211],0)) AS p_14211,
SUM(ISNULL(r.[14212],0)) AS r_14212,  SUM(ISNULL(p.[14212],0)) AS p_14212,
SUM(ISNULL(r.[14213],0)) AS r_14213,  SUM(ISNULL(p.[14213],0)) AS p_14213,
SUM(ISNULL(r.[14216],0)) AS r_14216,  SUM(ISNULL(p.[14216],0)) AS p_14216,
SUM(ISNULL(r.[14217],0)) AS r_14217,  SUM(ISNULL(p.[14217],0)) AS p_14217,
SUM(ISNULL(r.[14218],0)) AS r_14218,  SUM(ISNULL(p.[14218],0)) AS p_14218,
SUM(ISNULL(r.[14219],0)) AS r_14219,  SUM(ISNULL(p.[14219],0)) AS p_14219,

SUM(ISNULL(r.[14221],0)) AS r_14221,  SUM(ISNULL(p.[14221],0)) AS p_14221,
SUM(ISNULL(r.[14223],0)) AS r_14223,  SUM(ISNULL(p.[14223],0)) AS p_14223,
SUM(ISNULL(r.[14224],0)) AS r_14224,  SUM(ISNULL(p.[14224],0)) AS p_14224,
SUM(ISNULL(r.[14225],0)) AS r_14225,  SUM(ISNULL(p.[14225],0)) AS p_14225,
SUM(ISNULL(r.[14229],0)) AS r_14229,  SUM(ISNULL(p.[14229],0)) AS p_14229,

SUM(ISNULL(r.[14241],0)) AS r_14241,  SUM(ISNULL(p.[14241],0)) AS p_14241,
SUM(ISNULL(r.[14242],0)) AS r_14242,  SUM(ISNULL(p.[14242],0)) AS p_14242,
SUM(ISNULL(r.[14243],0)) AS r_14243,  SUM(ISNULL(p.[14243],0)) AS p_14243,
SUM(ISNULL(r.[14244],0)) AS r_14244,  SUM(ISNULL(p.[14244],0)) AS p_14244,
SUM(ISNULL(r.[14245],0)) AS r_14245,  SUM(ISNULL(p.[14245],0)) AS p_14245,
SUM(ISNULL(r.[14249],0)) AS r_14249,  SUM(ISNULL(p.[14249],0)) AS p_14249,

SUM(ISNULL(r.[14253],0)) AS r_14253,  SUM(ISNULL(p.[14253],0)) AS p_14253,
SUM(ISNULL(r.[14254],0)) AS r_14254,  SUM(ISNULL(p.[14254],0)) AS p_14254,
SUM(ISNULL(r.[14262],0)) AS r_14262,  SUM(ISNULL(p.[14262],0)) AS p_14262,
SUM(ISNULL(r.[14263],0)) AS r_14263,  SUM(ISNULL(p.[14263],0)) AS p_14263,
SUM(ISNULL(r.[14265],0)) AS r_14265,  SUM(ISNULL(p.[14265],0)) AS p_14265,

SUM(ISNULL(r.[14311],0)) AS r_14311,  SUM(ISNULL(p.[14311],0)) AS p_14311,
SUM(ISNULL(r.[14312],0)) AS r_14312,  SUM(ISNULL(p.[14312],0)) AS p_14312,
SUM(ISNULL(r.[14313],0)) AS r_14313,  SUM(ISNULL(p.[14313],0)) AS p_14313,

SUM(ISNULL(r.[14411],0)) AS r_14411,  SUM(ISNULL(p.[14411],0)) AS p_14411,
SUM(ISNULL(r.[14421],0)) AS r_14421,  SUM(ISNULL(p.[14421],0)) AS p_14421,

SUM(ISNULL(r.[14511],0)) AS r_14511,  SUM(ISNULL(p.[14511],0)) AS p_14511,
SUM(ISNULL(r.[14521],0)) AS r_14521,  SUM(ISNULL(p.[14521],0)) AS p_14521,
SUM(ISNULL(r.[14529],0)) AS r_14529,  SUM(ISNULL(p.[14529],0)) AS p_14529,
SUM(ISNULL(r.[14531],0)) AS r_14531,  SUM(ISNULL(p.[14531],0)) AS p_14531,

SUM(ISNULL(r.[14611],0)) AS r_14611,  SUM(ISNULL(p.[14611],0)) AS p_14611,

SUM(ISNULL(r.[15111],0)) AS r_15111,  SUM(ISNULL(p.[15111],0)) AS p_15111,
SUM(ISNULL(r.[15112],0)) AS r_15112,  SUM(ISNULL(p.[15112],0)) AS p_15112,
SUM(ISNULL(r.[15113],0)) AS r_15113,  SUM(ISNULL(p.[15113],0)) AS p_15113,

SUM(ISNULL(r.[32121],0)) AS r_32121,  SUM(ISNULL(p.[32121],0)) AS p_32121,
SUM(ISNULL(r.[32122],0)) AS r_32122,  SUM(ISNULL(p.[32122],0)) AS p_32122,
SUM(ISNULL(r.[32149],0)) AS r_32149,  SUM(ISNULL(p.[32149],0)) AS p_32149,

SUM(ISNULL(r.[33143],0)) AS r_33143,  SUM(ISNULL(p.[33143],0)) AS p_33143

FROM admin_list a
LEFT JOIN receipts_pivot r
    ON r.admincode = a.admincode
LEFT JOIN projection_pivot p
    ON p.admincode = a.admincode

GROUP BY
    a.admincode

ORDER BY
    a.admincode;
