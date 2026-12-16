-- Generic verifier for the fixed V7 model, not an optimizer. Input: tc_context,
-- tc_submission and tc_action; independent trusted tc_demand and tc_counts.
WITH faults AS (
 SELECT 0 AS fault UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
), expected_slots AS (
 SELECT h.plan_id,t.slot,COUNT(a.slot) AS n
 FROM tc_submission h JOIN tc_demand t ON t.scenario=h.scenario
 LEFT JOIN tc_action a ON a.plan_id=h.plan_id AND a.slot=t.slot
 GROUP BY h.plan_id,t.slot
), coverage AS (
 SELECT plan_id,COUNT(*) AS slots,
 SUM(CASE WHEN n=0 THEN 1 ELSE 0 END) AS missing,
 SUM(CASE WHEN n>1 THEN 1 ELSE 0 END) AS duplicates
 FROM expected_slots GROUP BY plan_id
), invalid_actions AS (
 SELECT h.plan_id,
 SUM(CASE WHEN t.slot IS NULL THEN 1 ELSE 0 END) AS extra,
 SUM(CASE WHEN k.a IS NULL THEN 1 ELSE 0 END) AS bad_state
 FROM tc_submission h JOIN tc_action a ON a.plan_id=h.plan_id
 LEFT JOIN tc_demand t ON t.scenario=h.scenario AND t.slot=a.slot
 LEFT JOIN tc_counts k ON k.a=a.a AND k.b=a.b AND k.c=a.c AND k.d=a.d
 GROUP BY h.plan_id
), input_quality AS (
 SELECT scenario,COUNT(*) AS demand_rows,COUNT(DISTINCT slot) AS distinct_slots,
 SUM(CASE WHEN slot<1 OR slot>400 OR slot<>CAST(slot AS INTEGER) THEN 1 ELSE 0 END) AS invalid_slots
 FROM tc_demand GROUP BY scenario
), structural AS (
 SELECT h.plan_id,h.scenario,h.phase,h.claimed_wh,
 CASE WHEN c.snapshot_id IS NULL OR c.snapshot_id<>h.snapshot_id OR c.policy_id<>h.policy_id THEN 1 ELSE 0 END AS bad_version,
 CASE WHEN q.demand_rows=400 AND q.distinct_slots=400 AND q.invalid_slots=0 THEN 0 ELSE 1 END AS bad_input,
 COALESCE(v.slots,0) AS slots,COALESCE(v.missing,0) AS missing,
 COALESCE(v.duplicates,0) AS duplicates,COALESCE(i.extra,0) AS extra,COALESCE(i.bad_state,0) AS bad_state
 FROM tc_submission h LEFT JOIN tc_context c ON c.scenario=h.scenario AND c.phase=h.phase
 LEFT JOIN input_quality q ON q.scenario=h.scenario
 LEFT JOIN coverage v ON v.plan_id=h.plan_id LEFT JOIN invalid_actions i ON i.plan_id=h.plan_id
), ready AS (
 SELECT * FROM structural WHERE bad_version=0 AND bad_input=0 AND slots=400 AND missing=0 AND duplicates=0 AND extra=0 AND bad_state=0
), actions AS (
 SELECT h.plan_id,a.slot,a.a,a.b,a.c,a.d,
 CASE WHEN h.phase=0 THEN t.east_old ELSE t.east_new END AS e,
 CASE WHEN h.phase=0 THEN t.west_old ELSE t.west_new END AS w
 FROM ready h JOIN tc_action a ON a.plan_id=h.plan_id
 JOIN tc_demand t ON t.scenario=h.scenario AND t.slot=a.slot
), objective AS (
 SELECT n.plan_id,SUM(80+90*n.a+90*n.b+65*n.c+50*n.d+n.e+n.w+
 20*ABS(n.a-COALESCE(p.a,2))+20*ABS(n.b-COALESCE(p.b,2))+
 30*ABS(n.c-COALESCE(p.c,2))+25*ABS(n.d-COALESCE(p.d,2))) AS actual_wh
 FROM actions n LEFT JOIN actions p ON p.plan_id=n.plan_id AND p.slot=n.slot-1 GROUP BY n.plan_id
), contingencies AS (
 SELECT n.plan_id,n.slot,f.fault,n.e,n.w,
 CASE WHEN f.fault=1 THEN 0 ELSE 100*n.a END AS ac,
 CASE WHEN f.fault=2 THEN 0 ELSE 100*n.b END AS bc,
 CASE WHEN f.fault=3 THEN 0 ELSE 80*n.c END AS cc,
 CASE WHEN f.fault=4 THEN 0 ELSE 60*n.d END AS dc
 FROM actions n CROSS JOIN faults f
), local_service AS (
 SELECT *,CASE WHEN e<ac THEN e ELSE ac END AS ae,CASE WHEN w<bc THEN w ELSE bc END AS bw FROM contingencies
), residual AS (
 SELECT *,e-ae AS re,w-bw AS rw FROM local_service
), shared_e AS (
 SELECT *,CASE WHEN re<cc THEN re ELSE cc END AS ce FROM residual
), allocation AS (
 SELECT *,CASE WHEN rw<cc-ce THEN rw ELSE cc-ce END AS cw FROM shared_e
), witness AS (
 SELECT *,re-ce AS de,rw-cw AS dw FROM allocation
), verdict AS (
 SELECT plan_id,CASE WHEN ae+ce+de=e AND bw+cw+dw=w AND ae>=0 AND ae<=ac AND bw>=0 AND bw<=bc
 AND ce>=0 AND cw>=0 AND ce+cw<=cc AND de>=0 AND dw>=0 AND de+dw<=dc AND re<=160 AND rw<=160 THEN 0 ELSE 1 END AS invalid
 FROM witness
), checks AS (
 SELECT plan_id,COUNT(*) AS checks,SUM(invalid) AS invalid FROM verdict GROUP BY plan_id
)
SELECT s.plan_id,s.bad_version,s.missing,s.duplicates,s.extra,s.bad_state,c.checks,c.invalid,o.actual_wh,s.claimed_wh,
 CASE WHEN s.bad_version<>0 THEN 'REJECT_VERSION'
 WHEN s.bad_input<>0 THEN 'REJECT_INPUT'
 WHEN s.slots<>400 OR s.missing<>0 OR s.duplicates<>0 OR s.extra<>0 OR s.bad_state<>0 THEN 'REJECT_STRUCTURE'
 WHEN c.checks IS NULL OR c.checks<>2000 OR c.invalid<>0 THEN 'REJECT_FEASIBILITY'
 WHEN o.actual_wh IS NULL OR o.actual_wh<>s.claimed_wh THEN 'REJECT_COST'
 ELSE 'VERIFIED_FEASIBLE' END AS status
FROM structural s LEFT JOIN checks c ON c.plan_id=s.plan_id LEFT JOIN objective o ON o.plan_id=s.plan_id ORDER BY s.plan_id;
