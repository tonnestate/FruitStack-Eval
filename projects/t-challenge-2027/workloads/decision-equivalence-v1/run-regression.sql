-- Test-only shell batch. Run from this workload directory on a fresh database.
.bail on
.mode csv
.headers on
.nullvalue NULL
.read setup.sql
.print TC_BEGIN_EQUIVALENCE
.read check.sql
.print TC_BEGIN_FIXED_PLAN
.read check-plan.sql
.read candidate-fixtures.sql
.read generate-baseline.sql
.read generate-online.sql
.print TC_BEGIN_CANDIDATES
.read verify-candidate.sql
.read load-bound.sql
.print TC_BEGIN_BOUND
.read verify-bound.sql
.print TC_BEGIN_BOUND_MISSING
BEGIN;
DELETE FROM tc_bound WHERE slot=1 AND a=0 AND b=0 AND c=2 AND d=2;
.read verify-bound.sql
ROLLBACK;
.print TC_BEGIN_BOUND_INFLATED
BEGIN;
UPDATE tc_bound SET lower_wh=lower_wh+10000 WHERE slot=1 AND a=0 AND b=0 AND c=2 AND d=2;
.read verify-bound.sql
ROLLBACK;
.print TC_BEGIN_BOUND_BOUNDARY
BEGIN;
UPDATE tc_bound SET lower_wh=lower_wh-1 WHERE slot=8 AND a=1 AND b=1 AND c=1 AND d=1;
.read verify-bound.sql
ROLLBACK;
.print TC_BEGIN_BOUND_INITIAL
BEGIN;
UPDATE tc_bound SET lower_wh=lower_wh+1 WHERE slot=0;
.read verify-bound.sql
ROLLBACK;
.print TC_BEGIN_BOUND_TRACE
BEGIN;
UPDATE tc_demand SET east_old=61 WHERE scenario=1 AND slot=397;
.read verify-bound.sql
ROLLBACK;
.print TC_BEGIN_BOUND_RESTORED
.read verify-bound.sql
.print TC_END
