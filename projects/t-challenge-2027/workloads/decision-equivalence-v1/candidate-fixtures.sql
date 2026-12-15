-- Public test-only candidate input contract. Run after setup.sql.
CREATE TABLE tc_context (scenario INTEGER NOT NULL, phase INTEGER NOT NULL, snapshot_id INTEGER NOT NULL, policy_id INTEGER NOT NULL, PRIMARY KEY (scenario,phase));
INSERT INTO tc_context VALUES (1,0,10,1),(1,1,11,1);
CREATE TABLE tc_submission (plan_id INTEGER PRIMARY KEY, scenario INTEGER NOT NULL, phase INTEGER NOT NULL, snapshot_id INTEGER NOT NULL, policy_id INTEGER NOT NULL, claimed_wh BIGINT NOT NULL);
CREATE TABLE tc_action (plan_id INTEGER NOT NULL, slot INTEGER NOT NULL, a INTEGER NOT NULL, b INTEGER NOT NULL, c INTEGER NOT NULL, d INTEGER NOT NULL);
INSERT INTO tc_submission VALUES
(1,1,0,10,1,217095),(2,1,1,11,1,215895),(3,1,1,11,1,215980),
(4,1,1,11,1,215895),(5,1,1,11,1,215895),(6,1,1,11,1,215895),
(7,1,1,10,1,215895),(8,1,1,11,1,215894),(9,1,1,11,1,215895),
(10,1,1,11,2,215895),(11,1,1,11,1,215895),(12,1,2,11,1,215895);
INSERT INTO tc_action
SELECT h.plan_id,t.slot,
 CASE WHEN (t.slot-1)%4=0 OR (h.plan_id=3 AND t.slot=2) THEN 0 ELSE 1 END,
 CASE WHEN h.plan_id=3 AND t.slot=2 THEN 0 ELSE 1 END,
 CASE WHEN h.plan_id=6 AND t.slot=2 THEN 3 WHEN h.plan_id=3 AND t.slot=2 THEN 2 ELSE 1 END,
 CASE WHEN h.plan_id=3 AND t.slot=2 THEN 2 ELSE 1 END
FROM tc_submission h CROSS JOIN tc_demand t
WHERE t.scenario=1 AND h.plan_id<>11 AND NOT (h.plan_id=4 AND t.slot=2);
INSERT INTO tc_action VALUES (5,2,1,1,1,1),(9,401,1,1,1,1);
