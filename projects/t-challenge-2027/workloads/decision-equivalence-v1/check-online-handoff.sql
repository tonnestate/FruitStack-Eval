-- Test-only observation of the complete reference-generator handoff.
-- Drive from trusted requested contexts, not emitted outcomes.
WITH requested AS (
 SELECT 201+phase AS plan_id,scenario,phase,snapshot_id,policy_id
 FROM tc_context WHERE scenario=1
), outcome AS (
 SELECT o.plan_id,COUNT(*) AS outcome_rows,MIN(o.status) AS status,MIN(o.claimed_wh) AS claimed_wh,
 SUM(CASE WHEN o.scenario=c.scenario AND o.phase=c.phase AND o.snapshot_id=c.snapshot_id AND o.policy_id=c.policy_id THEN 0 ELSE 1 END) AS bad_binding
 FROM tc_online_outcome o JOIN requested c ON c.plan_id=o.plan_id GROUP BY o.plan_id
), headers AS (
 SELECT h.plan_id,COUNT(*) AS header_rows,MIN(h.claimed_wh) AS claimed_wh,
 SUM(CASE WHEN h.scenario=c.scenario AND h.phase=c.phase AND h.snapshot_id=c.snapshot_id AND h.policy_id=c.policy_id THEN 0 ELSE 1 END) AS bad_binding
 FROM tc_submission h JOIN requested c ON c.plan_id=h.plan_id GROUP BY h.plan_id
), actions AS (
 SELECT plan_id,COUNT(*) AS action_rows FROM tc_action GROUP BY plan_id
), orphans AS (
 SELECT COUNT(*) AS orphan_rows FROM tc_action a
 LEFT JOIN tc_submission h ON h.plan_id=a.plan_id WHERE h.plan_id IS NULL
)
SELECT c.plan_id,COALESCE(o.outcome_rows,0) AS outcome_rows,
 o.status,o.claimed_wh,COALESCE(h.header_rows,0) AS header_rows,
 COALESCE(a.action_rows,0) AS action_rows,z.orphan_rows,
 COALESCE(o.bad_binding,0) AS outcome_bad_binding,
 COALESCE(h.bad_binding,0) AS header_bad_binding,
 CASE WHEN o.outcome_rows=1 AND o.status='CANDIDATE_READY' AND h.header_rows=1
 THEN CASE WHEN o.claimed_wh=h.claimed_wh THEN 0 ELSE 1 END ELSE 0 END AS header_cost_mismatch
FROM requested c LEFT JOIN outcome o ON o.plan_id=c.plan_id
LEFT JOIN headers h ON h.plan_id=c.plan_id
LEFT JOIN actions a ON a.plan_id=c.plan_id CROSS JOIN orphans z
ORDER BY c.phase;
