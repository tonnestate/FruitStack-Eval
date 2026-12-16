-- Test-only shell batch. Run from this workload directory on a fresh database.
.bail on
.mode csv
.headers on
.nullvalue NULL
.read setup.sql
.print TC_BEGIN_EQUIVALENCE
.read check.sql
.print TC_END_EQUIVALENCE
.print TC_BEGIN_FIXED_PLAN
.read check-plan.sql
.print TC_END_FIXED_PLAN
.read candidate-fixtures.sql
.read generate-baseline.sql
.read generate-online.sql
.print TC_BEGIN_HANDOFF
.read check-online-handoff.sql
.print TC_END_HANDOFF
-- Isolate corruption of the outcome and the downstream header.
BEGIN;
UPDATE tc_online_outcome SET policy_id=2 WHERE plan_id=201;
UPDATE tc_submission SET snapshot_id=10, claimed_wh=229861 WHERE plan_id=202;
.print TC_BEGIN_HANDOFF_BINDING
.read check-online-handoff.sql
.print TC_END_HANDOFF_BINDING
ROLLBACK;
.print TC_BEGIN_CANDIDATES
.read verify-candidate.sql
.print TC_END_CANDIDATES
-- Reproduce the malformed horizon accepted by the former verifier.
-- Isolate plan 1, move the last slot in both inputs, and adjust its cost.
BEGIN;
DELETE FROM tc_action WHERE plan_id<>1;
DELETE FROM tc_submission WHERE plan_id<>1;
UPDATE tc_demand SET slot=401 WHERE scenario=1 AND slot=400;
UPDATE tc_action SET slot=401 WHERE plan_id=1 AND slot=400;
UPDATE tc_submission SET claimed_wh=217190 WHERE plan_id=1;
.print TC_BEGIN_CANDIDATE_HORIZON
.read verify-candidate.sql
.print TC_END_CANDIDATE_HORIZON
ROLLBACK;
.read load-bound.sql
.print TC_BEGIN_BOUND
.read verify-bound.sql
.print TC_END_BOUND
BEGIN;
DELETE FROM tc_bound WHERE slot=1 AND a=0 AND b=0 AND c=2 AND d=2;
.print TC_BEGIN_BOUND_MISSING
.read verify-bound.sql
.print TC_END_BOUND_MISSING
ROLLBACK;
-- Frozen certificate values: 510 -> 10510, 4435 -> 4434, 0 -> 1.
-- Literal assignments preserve the same negative controls on native SQL.
BEGIN;
UPDATE tc_bound SET lower_wh=10510 WHERE slot=1 AND a=0 AND b=0 AND c=2 AND d=2;
.print TC_BEGIN_BOUND_INFLATED
.read verify-bound.sql
.print TC_END_BOUND_INFLATED
ROLLBACK;
BEGIN;
UPDATE tc_bound SET lower_wh=4434 WHERE slot=8 AND a=1 AND b=1 AND c=1 AND d=1;
.print TC_BEGIN_BOUND_BOUNDARY
.read verify-bound.sql
.print TC_END_BOUND_BOUNDARY
ROLLBACK;
BEGIN;
UPDATE tc_bound SET lower_wh=1 WHERE slot=0;
.print TC_BEGIN_BOUND_INITIAL
.read verify-bound.sql
.print TC_END_BOUND_INITIAL
ROLLBACK;
BEGIN;
UPDATE tc_demand SET east_old=61 WHERE scenario=1 AND slot=397;
.print TC_BEGIN_BOUND_TRACE
.read verify-bound.sql
.print TC_END_BOUND_TRACE
ROLLBACK;
.print TC_BEGIN_BOUND_RESTORED
.read verify-bound.sql
.print TC_END_BOUND_RESTORED
-- Reproduce the previously observed incomplete-candidate defect after all
-- frozen bound controls. Fresh in-memory database for each suite.
DELETE FROM tc_action WHERE plan_id IN (201,202);
DELETE FROM tc_submission WHERE plan_id IN (201,202);
DROP TABLE tc_online_outcome;
DROP TABLE tc_online_plan;
DROP TABLE tc_online_choice;
UPDATE tc_demand SET east_new=161 WHERE scenario=1 AND slot=2;
.read generate-online.sql
.print TC_BEGIN_HANDOFF_INCOMPLETE
.read check-online-handoff.sql
.print TC_END_HANDOFF_INCOMPLETE
.print TC_END
