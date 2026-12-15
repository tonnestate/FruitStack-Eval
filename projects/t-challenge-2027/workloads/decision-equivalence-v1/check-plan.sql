-- Public reference witness; no production optimizer. Run after setup.sql.
WITH plans AS (
  SELECT 1 AS plan_id UNION ALL SELECT 2
), faults AS (
  SELECT 0 AS fault UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
), phases AS (
  SELECT 0 AS phase UNION ALL SELECT 1
), candidates AS (
  SELECT p.plan_id, t.slot, t.east_old, t.west_old, t.east_new, t.west_new,
    CASE WHEN (t.slot-1)%4=0 OR (p.plan_id=2 AND t.slot=2) THEN 0 ELSE 1 END AS a,
    CASE WHEN p.plan_id=2 AND t.slot=2 THEN 0 ELSE 1 END AS b,
    CASE WHEN p.plan_id=2 AND t.slot=2 THEN 2 ELSE 1 END AS c,
    CASE WHEN p.plan_id=2 AND t.slot=2 THEN 2 ELSE 1 END AS d
  FROM tc_demand t CROSS JOIN plans p WHERE t.scenario=1
), costs AS (
  SELECT n.plan_id, n.slot,
    80+90*n.a+90*n.b+65*n.c+50*n.d AS fixed_wh,
    20*ABS(n.a-COALESCE(p.a,2))+20*ABS(n.b-COALESCE(p.b,2))+
    30*ABS(n.c-COALESCE(p.c,2))+25*ABS(n.d-COALESCE(p.d,2)) AS switching_wh,
    n.east_old,n.west_old,n.east_new,n.west_new
  FROM candidates n LEFT JOIN candidates p ON p.plan_id=n.plan_id AND p.slot=n.slot-1
), objectives AS (
  SELECT plan_id, COUNT(*) AS slots, SUM(switching_wh) AS switching_wh,
    SUM(fixed_wh+east_old+west_old+switching_wh) AS old_wh,
    SUM(fixed_wh+east_new+west_new+switching_wh) AS new_wh
  FROM costs GROUP BY plan_id
), contingencies AS (
  SELECT n.plan_id,n.slot,f.fault,h.phase,
    CASE WHEN h.phase=0 THEN n.east_old ELSE n.east_new END AS e,
    CASE WHEN h.phase=0 THEN n.west_old ELSE n.west_new END AS w,
    CASE WHEN f.fault=1 THEN 0 ELSE 100*n.a END AS ac,
    CASE WHEN f.fault=2 THEN 0 ELSE 100*n.b END AS bc,
    CASE WHEN f.fault=3 THEN 0 ELSE 80*n.c END AS cc,
    CASE WHEN f.fault=4 THEN 0 ELSE 60*n.d END AS dc
  FROM candidates n CROSS JOIN faults f CROSS JOIN phases h
), local_service AS (
  SELECT *, CASE WHEN e<ac THEN e ELSE ac END AS ae,
    CASE WHEN w<bc THEN w ELSE bc END AS bw FROM contingencies
), residual AS (
  SELECT *,e-ae AS re,w-bw AS rw FROM local_service
), shared_e AS (
  SELECT *,CASE WHEN re<cc THEN re ELSE cc END AS ce FROM residual
), allocation AS (
  SELECT *,CASE WHEN rw<cc-ce THEN rw ELSE cc-ce END AS cw FROM shared_e
), witness AS (
  SELECT *,re-ce AS de,rw-cw AS dw FROM allocation
), verdict AS (
  SELECT plan_id,phase,
    CASE WHEN ae+ce+de=e AND bw+cw+dw=w AND ae>=0 AND ae<=ac AND bw>=0 AND bw<=bc
      AND ce>=0 AND cw>=0 AND ce+cw<=cc AND de>=0 AND dw>=0 AND de+dw<=dc
      AND re<=160 AND rw<=160 THEN 0 ELSE 1 END AS invalid
  FROM witness
), counts AS (
  SELECT plan_id,COUNT(*) AS checks,
    SUM(CASE WHEN phase=0 THEN invalid ELSE 0 END) AS old_invalid,
    SUM(CASE WHEN phase=1 THEN invalid ELSE 0 END) AS new_invalid
  FROM verdict GROUP BY plan_id
)
SELECT o.plan_id,o.slots,c.checks,c.old_invalid,c.new_invalid,o.switching_wh,o.old_wh,o.new_wh
FROM objectives o JOIN counts c ON o.plan_id=c.plan_id ORDER BY o.plan_id;
