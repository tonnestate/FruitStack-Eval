-- Verify a finite periodic lower-bound certificate; no optimization performed.
-- Trusted fixture: V7 topology, costs, initial state and 400-slot trace.
WITH faults AS (
 SELECT 0 AS fault UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
), model AS (
 SELECT t.slot,k.a,k.b,k.c,k.d,t.east_old AS e,t.west_old AS w,
  80+90*k.a+90*k.b+65*k.c+50*k.d+t.east_old+t.west_old AS state_wh
 FROM tc_demand t CROSS JOIN tc_counts k WHERE t.scenario=1 AND t.slot<=8
), residual AS (
 SELECT m.*,f.fault,
 CASE WHEN e>CASE WHEN f.fault=1 THEN 0 ELSE 100*a END THEN e-CASE WHEN f.fault=1 THEN 0 ELSE 100*a END ELSE 0 END AS re,
 CASE WHEN w>CASE WHEN f.fault=2 THEN 0 ELSE 100*b END THEN w-CASE WHEN f.fault=2 THEN 0 ELSE 100*b END ELSE 0 END AS rw,
 CASE WHEN f.fault=3 THEN 0 ELSE 80*c END + CASE WHEN f.fault=4 THEN 0 ELSE 60*d END AS cap
 FROM model m CROSS JOIN faults f
), feasible AS (
 SELECT slot,a,b,c,d,state_wh FROM residual GROUP BY slot,a,b,c,d,state_wh
 HAVING SUM(CASE WHEN re<=160 AND rw<=160 AND re+rw<=cap THEN 0 ELSE 1 END)=0
), domain AS (
 SELECT slot,a,b,c,d,state_wh FROM feasible
 UNION ALL SELECT 0,2,2,2,2,0
), missing AS (
 SELECT COUNT(*) AS n FROM domain m LEFT JOIN tc_bound b ON b.slot=m.slot AND b.a=m.a AND b.b=m.b AND b.c=m.c AND b.d=m.d WHERE b.slot IS NULL
), extra AS (
 SELECT COUNT(*) AS n FROM tc_bound b LEFT JOIN domain m ON b.slot=m.slot AND b.a=m.a AND b.b=m.b AND b.c=m.c AND b.d=m.d WHERE m.slot IS NULL
), edges AS (
 SELECT COUNT(*) AS n,COALESCE(SUM(CASE WHEN q.lower_wh>p.lower_wh+m.state_wh+
  20*ABS(q.a-p.a)+20*ABS(q.b-p.b)+30*ABS(q.c-p.c)+25*ABS(q.d-p.d) THEN 1 ELSE 0 END),0) AS bad
 FROM domain m JOIN tc_bound q ON q.slot=m.slot AND q.a=m.a AND q.b=m.b AND q.c=m.c AND q.d=m.d
 JOIN tc_bound p ON p.slot=q.slot-1 WHERE q.slot>0
), periodic AS (
 SELECT COUNT(*) AS n,COALESCE(SUM(CASE WHEN q.lower_wh<>p.lower_wh+2170 THEN 1 ELSE 0 END),0) AS bad
 FROM tc_bound p JOIN tc_bound q ON p.a=q.a AND p.b=q.b AND p.c=q.c AND p.d=q.d WHERE p.slot=4 AND q.slot=8
), period_support AS (
 SELECT COUNT(*) AS n FROM domain p LEFT JOIN domain q ON p.a=q.a AND p.b=q.b AND p.c=q.c AND p.d=q.d AND q.slot=8 WHERE p.slot=4 AND q.slot IS NULL
), period_support_reverse AS (
 SELECT COUNT(*) AS n FROM domain p LEFT JOIN domain q ON p.a=q.a AND p.b=q.b AND p.c=q.c AND p.d=q.d AND q.slot=4 WHERE p.slot=8 AND q.slot IS NULL
), demand_checks AS (
 SELECT COUNT(*) AS slots,
 SUM(CASE WHEN east_old<>CASE (slot-1)%4 WHEN 0 THEN 60 WHEN 1 THEN 140 WHEN 2 THEN 60 ELSE 100 END
 OR west_old<>CASE (slot-1)%4 WHEN 0 THEN 60 WHEN 1 THEN 60 WHEN 2 THEN 140 ELSE 100 END THEN 1 ELSE 0 END) AS bad_trace,
 SUM(east_new+west_new-east_old-west_old) AS offset_wh
 FROM tc_demand WHERE scenario=1
), terminal AS (
 SELECT MIN(lower_wh) AS first_min FROM tc_bound WHERE slot=4
), initial AS (
 SELECT COUNT(*) AS n FROM tc_bound WHERE slot=0 AND a=2 AND b=2 AND c=2 AND d=2 AND lower_wh=0
)
SELECT (SELECT COUNT(*) FROM tc_bound) AS certificate_rows,
 missing.n AS missing_rows,extra.n AS extra_rows,edges.n AS edge_checks,edges.bad AS edge_violations,
 periodic.n AS boundary_checks,periodic.bad+period_support.n+period_support_reverse.n AS boundary_violations,
 demand_checks.bad_trace,initial.n AS initial_ok,
 CASE WHEN missing.n=0 AND extra.n=0 AND edges.bad=0 AND periodic.bad=0 AND periodic.n=28
 AND period_support.n=0 AND period_support_reverse.n=0 AND demand_checks.slots=400 AND demand_checks.bad_trace=0 AND initial.n=1
 THEN terminal.first_min+99*2170 ELSE NULL END AS old_lower_wh
 FROM missing CROSS JOIN extra CROSS JOIN edges CROSS JOIN periodic CROSS JOIN period_support CROSS JOIN period_support_reverse
 CROSS JOIN demand_checks CROSS JOIN terminal CROSS JOIN initial;
