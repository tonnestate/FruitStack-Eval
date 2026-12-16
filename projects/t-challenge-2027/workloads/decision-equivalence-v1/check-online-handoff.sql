-- Test-only observation of the complete reference-generator handoff.
-- Drive from trusted requested contexts, not emitted outcomes.
WITH outcome AS (
 SELECT plan_id,COUNT(*) AS outcome_rows,MIN(status) AS status,MIN(claimed_wh) AS claimed_wh
 FROM tc_online_outcome GROUP BY plan_id
), headers AS (
 SELECT plan_id,COUNT(*) AS header_rows FROM tc_submission GROUP BY plan_id
), actions AS (
 SELECT plan_id,COUNT(*) AS action_rows FROM tc_action GROUP BY plan_id
), orphans AS (
 SELECT COUNT(*) AS orphan_rows FROM tc_action a
 LEFT JOIN tc_submission h ON h.plan_id=a.plan_id WHERE h.plan_id IS NULL
)
SELECT 201+c.phase AS plan_id,COALESCE(o.outcome_rows,0) AS outcome_rows,
 o.status,o.claimed_wh,COALESCE(h.header_rows,0) AS header_rows,
 COALESCE(a.action_rows,0) AS action_rows,z.orphan_rows
FROM tc_context c LEFT JOIN outcome o ON o.plan_id=201+c.phase
LEFT JOIN headers h ON h.plan_id=201+c.phase
LEFT JOIN actions a ON a.plan_id=201+c.phase CROSS JOIN orphans z
WHERE c.scenario=1 ORDER BY c.phase;
