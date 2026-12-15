-- Test-only database-generated always-on baseline, not a production solver.
-- Run after setup.sql and candidate-fixtures.sql. Reserve IDs 101 and 102.
INSERT INTO tc_submission
SELECT 101+c.phase,c.scenario,c.phase,c.snapshot_id,c.policy_id,
 SUM(80+90*k.a+90*k.b+65*k.c+50*k.d+
 CASE WHEN c.phase=0 THEN t.east_old+t.west_old ELSE t.east_new+t.west_new END)
FROM tc_context c JOIN tc_demand t ON t.scenario=c.scenario
CROSS JOIN tc_counts k
WHERE c.scenario=1 AND k.a=2 AND k.b=2 AND k.c=2 AND k.d=2
GROUP BY c.scenario,c.phase,c.snapshot_id,c.policy_id;
INSERT INTO tc_action
SELECT h.plan_id,t.slot,k.a,k.b,k.c,k.d
FROM tc_submission h JOIN tc_demand t ON t.scenario=h.scenario
CROSS JOIN tc_counts k
WHERE h.plan_id IN (101,102) AND k.a=2 AND k.b=2 AND k.c=2 AND k.d=2;
