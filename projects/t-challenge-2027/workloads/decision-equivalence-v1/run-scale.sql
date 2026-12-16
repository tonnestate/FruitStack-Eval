-- Test-only SQL shell batch; separate from the small regression suite.
.bail on
.mode csv
.headers on
.read setup.sql
.read scale-input.sql
.print TC_BEGIN_SCALE
.read check.sql
.print TC_END_SCALE
.print TC_END
