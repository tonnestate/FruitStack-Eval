-- Test-only workload expansion; run once after setup.sql in a fresh database.
-- 64 independent scenarios, each with the existing 400-slot horizon.
-- Scenario IDs 1001..1064; original scenarios 1 and 2 are retained.
INSERT INTO tc_demand (scenario,slot,east_old,west_old,east_new,west_new)
WITH digits AS (
 SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7
), streams AS (
 SELECT 8*a.n+b.n AS stream FROM digits a CROSS JOIN digits b
), samples AS (
 SELECT 1001+s.stream AS scenario,t.slot,s.stream%4 AS kind,s.stream,
 t.east_old,t.west_old,
 (37*t.slot+17*s.stream+13*t.slot*s.stream)%161 AS x,
 (71*t.slot+29*s.stream+7*t.slot*s.stream)%161 AS y,
 (53*t.slot+31*s.stream+11*t.slot*s.stream)%161 AS z,
 (97*t.slot+19*s.stream+5*t.slot*s.stream)%161 AS v
 FROM streams s CROSS JOIN tc_demand t WHERE t.scenario=1
)
SELECT scenario,slot,
 CASE WHEN kind=3 THEN x ELSE east_old END,
 CASE WHEN kind=3 THEN y ELSE west_old END,
 CASE WHEN kind=0 THEN east_old
 WHEN kind=1 THEN east_old-(slot+stream)%4
 WHEN kind=2 THEN east_old+1+(slot+stream)%4
 ELSE z END,
 CASE WHEN kind=0 THEN west_old
 WHEN kind=1 THEN west_old-(slot+2*stream)%4
 WHEN kind=2 THEN west_old+1+(slot+2*stream)%4
 ELSE v END
FROM samples;
