-- Test-only causal myopic baseline; run once after setup.sql and candidate-fixtures.sql.
-- Current demand and previous activation only. No future-demand access in choice rule.
-- The transition lookup is built in batch for replay; it is not an online timing measurement.
CREATE TABLE tc_online_choice AS
WITH observations AS (
 SELECT DISTINCT east_old AS e,west_old AS w FROM tc_demand WHERE scenario=1
 UNION SELECT DISTINCT east_new AS e,west_new AS w FROM tc_demand WHERE scenario=1
), residuals AS (
 SELECT o.e,o.w,k.a,k.b,k.c,k.d,80*k.c+60*k.d AS shared_cap,
 CASE WHEN 80*k.c<60*k.d THEN 80*k.c ELSE 60*k.d END AS survivor_cap,
 CASE WHEN o.e>100*k.a THEN o.e-100*k.a ELSE 0 END AS re,
 CASE WHEN o.w>100*k.b THEN o.w-100*k.b ELSE 0 END AS rw
 FROM observations o CROSS JOIN tc_counts k
), admissible AS (
 SELECT * FROM residuals WHERE e<=160 AND w<=160 AND e+rw<=shared_cap
 AND w+re<=shared_cap AND re+rw<=survivor_cap
), transitions AS (
 SELECT k.e,k.w,p.a AS pa,p.b AS pb,p.c AS pc,p.d AS pd,k.a,k.b,k.c,k.d,
 80+90*k.a+90*k.b+65*k.c+50*k.d+k.e+k.w+
 20*ABS(k.a-p.a)+20*ABS(k.b-p.b)+30*ABS(k.c-p.c)+25*ABS(k.d-p.d) AS step_wh
 FROM admissible k CROSS JOIN tc_counts p
), ranked AS (
 SELECT *,ROW_NUMBER() OVER (PARTITION BY e,w,pa,pb,pc,pd ORDER BY step_wh,a,b,c,d) AS rn
 FROM transitions
)
SELECT e,w,pa,pb,pc,pd,a,b,c,d,step_wh FROM ranked WHERE rn=1;

CREATE TABLE tc_online_plan AS
WITH RECURSIVE observations AS (
 SELECT c.phase,t.slot,CASE WHEN c.phase=0 THEN t.east_old ELSE t.east_new END AS e,
 CASE WHEN c.phase=0 THEN t.west_old ELSE t.west_new END AS w
 FROM tc_context c JOIN tc_demand t ON t.scenario=c.scenario WHERE c.scenario=1
), replay(phase,slot,a,b,c,d,total_wh) AS (
 SELECT phase,0,2,2,2,2,CAST(0 AS BIGINT) FROM tc_context WHERE scenario=1
 UNION ALL
 SELECT p.phase,o.slot,k.a,k.b,k.c,k.d,p.total_wh+k.step_wh
 FROM replay p JOIN observations o ON o.phase=p.phase AND o.slot=p.slot+1
 JOIN tc_online_choice k ON k.e=o.e AND k.w=o.w AND k.pa=p.a AND k.pb=p.b AND k.pc=p.c AND k.pd=p.d
)
SELECT * FROM replay WHERE slot>0;

-- Every requested context has an explicit generation outcome. A missing
-- terminal row proves only that this generator did not complete a plan.
CREATE TABLE tc_online_outcome AS
SELECT 201+c.phase AS plan_id,c.scenario,c.phase,c.snapshot_id,c.policy_id,
 p.total_wh AS claimed_wh,
 CASE WHEN p.slot IS NULL THEN 'NO_COMPLETE_CANDIDATE'
 ELSE 'CANDIDATE_READY' END AS status
FROM tc_context c LEFT JOIN tc_online_plan p ON p.phase=c.phase AND p.slot=400
WHERE c.scenario=1;

INSERT INTO tc_submission
SELECT plan_id,scenario,phase,snapshot_id,policy_id,claimed_wh
FROM tc_online_outcome WHERE status='CANDIDATE_READY';
INSERT INTO tc_action
SELECT o.plan_id,p.slot,p.a,p.b,p.c,p.d FROM tc_online_plan p
JOIN tc_online_outcome o ON o.phase=p.phase WHERE o.status='CANDIDATE_READY';
