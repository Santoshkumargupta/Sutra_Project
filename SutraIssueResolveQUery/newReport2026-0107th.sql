WITH c3
AS (SELECT DISTINCT
           adminid,
           o.code admincode,
           o.namenp_mof AS adminname
    FROM dbo.admin_local_level_structure AS o
    WHERE adminlevel = 4),
     c1
AS (SELECT DISTINCT
           p.adminid,
           SUM(projectionamount) / 1 AS projection,
           sourcelevel AS s1,
           source AS s2,
           revenueitem AS s3,
           supporttype AS s4,
           sourcelevel1 AS s11,
           source1 AS s21,
           revenueitem1 AS s31,
           supporttype1 AS s41
    FROM awpb_revenue_projection_planning AS p
        INNER JOIN c3
            ON p.adminid = c3.adminid
    WHERE treasury = 1
          AND p.fyid =19
          AND p.sourcelevel = 4
    GROUP BY p.adminid,
             sourcelevel,
             source,
             revenueitem,
             supporttype,
             sourcelevel1,
             source1,
             revenueitem1,
             supporttype1),
     c2
AS (SELECT DISTINCT
           jm.adminid,
           SUM(cramount - dramount) / 1 AS receipts,
           sourcelevelid AS s1,
           sourceid AS s2,
           revenueitemid AS s3,
           supporttypeid AS s4,
           sourcelevelid1 AS s11,
           sourceid1 AS s21,
           revenueitemid1 AS s31,
           supporttypeid1 AS s41
    FROM acc_journalmaster_revenue (NOLOCK) AS jm
        INNER JOIN acc_journaldetail_revenue (NOLOCK) AS jd
            ON jm.jid = jd.journalid
        INNER JOIN c3
            ON jm.adminid = c3.adminid
    WHERE jm.isapproved = 1
          AND jd.accounthead = 1006
          AND jm.fyid =19
          AND jm.koshid = 1
          --AND (jm.journaldateint
          --BETWEEN 1040637 AND 1041134)
          AND jd.sourcelevelid = 4
    GROUP BY jm.adminid,
             sourcelevelid,
             sourceid,
             revenueitemid,
             supporttypeid,
             sourcelevelid1,
             sourceid1,
             revenueitemid1,
             supporttypeid1)

 , base_data  AS (
 SELECT  admincode,  adminname,
       c.Code,
       c.namenp AS names,
       ISNULL(SUM(projection), 0) AS projection,
       ISNULL(SUM(receipts), 0) AS receipts
       --ISNULL(CAST(SUM(receipts) / SUM(   (CASE
       --                                        WHEN projection = 0 THEN
       --                                            1
       --                                        ELSE
       --                                            projection
       --                                    END
       --                                   )
       --                               ) * 100 AS NUMERIC(18, 2)),
       --       0
       --      ) AS recper,
       --ISNULL(SUM(projection - receipts), 0) AS balance
FROM
(
    SELECT DISTINCT
           ISNULL(c1.adminid, c2.adminid) AS adminid,
           ISNULL(c1.s3, c2.s3) AS s3,
           ISNULL(SUM(projection), 0) AS projection,
           ISNULL(SUM(receipts), 0) AS receipts
    FROM c1
        FULL OUTER JOIN c2
            ON c1.adminid = c2.adminid
               AND c1.s1 = c2.s1
               AND c1.s2 = c2.s2
               AND c1.s3 = c2.s3
               AND c1.s4 = c2.s4
               AND c1.s11 = c2.s11
               AND c1.s21 = c2.s21
               AND c1.s31 = c2.s31
               AND c1.s41 = c2.s41
    GROUP BY c1.adminid,
             c2.adminid,
             c1.s3,
             c2.s3
) AS v
    INNER JOIN c3
        ON c3.adminid = v.adminid
    INNER JOIN coa_final AS c
        ON c.ID = v.s3
GROUP BY admincode,
         adminname,
         Code,                       
         namenp
--ORDER BY admincode,
--         Code
 
  )
 , receipts_pivot AS
(
    SELECT *
    FROM base_data
    PIVOT
    (
        SUM(receipts)
        FOR Code IN (
            [11131],[11313],[11314],[11317],[11318],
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
            [33143]
        )
    ) p
),
 projection_pivot AS
(
    SELECT *
    FROM base_data
    PIVOT
    (
        SUM(projection)
        FOR Code IN (
            [11131],[11313],[11314],[11317],[11318],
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
            [33143]
        )
    ) p
)

SELECT
    r.admincode,
    r.adminname,

   -- Receipts (r_) and Projection (p_) columns
r.[11131] AS r_11131,  p.[11131] AS p_11131,
r.[11313] AS r_11313,  p.[11313] AS p_11313,
r.[11314] AS r_11314,  p.[11314] AS p_11314,
r.[11317] AS r_11317,  p.[11317] AS p_11317,
r.[11318] AS r_11318,  p.[11318] AS p_11318,

r.[11451] AS r_11451,  p.[11451] AS p_11451,
r.[11452] AS r_11452,  p.[11452] AS p_11452,
r.[11479] AS r_11479,  p.[11479] AS p_11479,

r.[11611] AS r_11611,  p.[11611] AS p_11611,
r.[11621] AS r_11621,  p.[11621] AS p_11621,
r.[11631] AS r_11631,  p.[11631] AS p_11631,
r.[11632] AS r_11632,  p.[11632] AS p_11632,
r.[11691] AS r_11691,  p.[11691] AS p_11691,

r.[13411] AS r_13411,  p.[13411] AS p_13411,
r.[13412] AS r_13412,  p.[13412] AS p_13412,

r.[14111] AS r_14111,  p.[14111] AS p_14111,
r.[14112] AS r_14112,  p.[14112] AS p_14112,
r.[14113] AS r_14113,  p.[14113] AS p_14113,
r.[14114] AS r_14114,  p.[14114] AS p_14114,
r.[14119] AS r_14119,  p.[14119] AS p_14119,

r.[14121] AS r_14121,  p.[14121] AS p_14121,
r.[14122] AS r_14122,  p.[14122] AS p_14122,
r.[14123] AS r_14123,  p.[14123] AS p_14123,
r.[14124] AS r_14124,  p.[14124] AS p_14124,
r.[14129] AS r_14129,  p.[14129] AS p_14129,

r.[14151] AS r_14151,  p.[14151] AS p_14151,
r.[14159] AS r_14159,  p.[14159] AS p_14159,

r.[14191] AS r_14191,  p.[14191] AS p_14191,
r.[14192] AS r_14192,  p.[14192] AS p_14192,

r.[14211] AS r_14211,  p.[14211] AS p_14211,
r.[14212] AS r_14212,  p.[14212] AS p_14212,
r.[14213] AS r_14213,  p.[14213] AS p_14213,
r.[14216] AS r_14216,  p.[14216] AS p_14216,
r.[14217] AS r_14217,  p.[14217] AS p_14217,
r.[14218] AS r_14218,  p.[14218] AS p_14218,
r.[14219] AS r_14219,  p.[14219] AS p_14219,

r.[14221] AS r_14221,  p.[14221] AS p_14221,
r.[14223] AS r_14223,  p.[14223] AS p_14223,
r.[14224] AS r_14224,  p.[14224] AS p_14224,
r.[14225] AS r_14225,  p.[14225] AS p_14225,
r.[14229] AS r_14229,  p.[14229] AS p_14229,

r.[14241] AS r_14241,  p.[14241] AS p_14241,
r.[14242] AS r_14242,  p.[14242] AS p_14242,
r.[14243] AS r_14243,  p.[14243] AS p_14243,
r.[14244] AS r_14244,  p.[14244] AS p_14244,
r.[14245] AS r_14245,  p.[14245] AS p_14245,
r.[14249] AS r_14249,  p.[14249] AS p_14249,

r.[14253] AS r_14253,  p.[14253] AS p_14253,
r.[14254] AS r_14254,  p.[14254] AS p_14254,
r.[14262] AS r_14262,  p.[14262] AS p_14262,
r.[14263] AS r_14263,  p.[14263] AS p_14263,
r.[14265] AS r_14265,  p.[14265] AS p_14265,

r.[14311] AS r_14311,  p.[14311] AS p_14311,
r.[14312] AS r_14312,  p.[14312] AS p_14312,
r.[14313] AS r_14313,  p.[14313] AS p_14313,

r.[14411] AS r_14411,  p.[14411] AS p_14411,
r.[14421] AS r_14421,  p.[14421] AS p_14421,

r.[14511] AS r_14511,  p.[14511] AS p_14511,
r.[14521] AS r_14521,  p.[14521] AS p_14521,
r.[14529] AS r_14529,  p.[14529] AS p_14529,
r.[14531] AS r_14531,  p.[14531] AS p_14531,

r.[14611] AS r_14611,  p.[14611] AS p_14611,

r.[15111] AS r_15111,  p.[15111] AS p_15111,
r.[15112] AS r_15112,  p.[15112] AS p_15112,
r.[15113] AS r_15113,  p.[15113] AS p_15113,

r.[32121] AS r_32121,  p.[32121] AS p_32121,
r.[32122] AS r_32122,  p.[32122] AS p_32122,
r.[32149] AS r_32149,  p.[32149] AS p_32149,

r.[33143] AS r_33143,  p.[33143] AS p_33143

    -- continue same pattern for remaining codes
FROM receipts_pivot r
INNER JOIN projection_pivot p
    ON r.admincode = p.admincode
   AND r.adminname = p.adminname
ORDER BY r.admincode;

   