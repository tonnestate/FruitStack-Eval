# Database-generated baseline and integration boundary

Date: 2026-12-16. TC-05 / TC-06 first database-to-verifier connection. Public synthetic SQL fixtures only.

## Existing interface audit

The current private RustedDuck source was inspected for native database connection, batch execution, typed results, prepared statements and transaction support. The required SQL ingress/egress interfaces exist in source. No source was compiled. A ready-to-use minimum-cost scheduling operation with the required feasibility, objective and witness semantics was not established by this limited inspection. Generic algebra, graph operations and SQL execution alone are not proof of such support. Complete relevant branch and caller audit privately before implementing any missing operation. No private source or file-level inventory is included here.

## Database-generated comparison plans

The new generate-baseline.sql derives two always-on submissions and their action rows directly from trusted context, demand and count tables, via the existing ordinary SQL interface. No preloaded schedule is used for these two submissions. This policy is a deliberately simple correctness and integration reference, not the strongest performance baseline and not a new production optimizer.

Run once on a fresh disposable database in the order setup.sql, candidate-fixtures.sql, generate-baseline.sql, verify-candidate.sql. The existing candidate verifier remains unchanged. Compare plan IDs 101 and 102 to expected-baseline.csv and the original 12 plans to expected-candidate.csv.

Executed locally in SQLite 3.46.1: 800 newly generated action rows, 4,000 new contingency checks, zero invalid assignments. All 14 candidate verdicts were produced, four feasible and ten rejected. The generated plans' checked objectives are 340,000 Wh and 338,800 Wh, respectively. Their costs are higher than the certified offline optima by 122,905 Wh in each trace. The always-on policy does not demonstrate an improvement and the difference is a synthetic model comparison, not a measured energy saving.

Executed new SQL blob SHA-1: 818ea7c5b5fb233934777e96ee1a934432d40045. Executed verifier blob SHA-1: 35455a49db36ea2580619e68cb50fc616a2d373a. Expected result blob SHA-1: 9ec1a63c24bfe5bd9e4a2f686b9a0eecd97ee7b6. The existing fixture blobs match the repository.

## Next private integration gate

1. Pin the actual RustedDuck commit, build profile, CPU and features; use its existing SQL connection and transaction interface.
2. Execute the public fixture sequence unmodified, compare all output relations and record the precise failure if an unsupported SQL construct is encountered. Do not repair an unrelated engine component solely to satisfy this test if an equivalent existing interface is available.
3. Identify the existing optimization capability that can emit the same candidate relation, including the version and cost contract. If it is absent after semantic and relevant branch audit, record the exact missing operation before designing a minimal integration.
4. Bind the produced candidate to the original snapshot, submit it to independent feasibility/cost verification, and compare the admitted result with the applicable certified bound. The independent verification relation is not permission to actuate.
5. Benchmark only after the actual path is correct. Use a competent conventional optimizer with identical information and service constraints, not just always-on or offline-vs-online comparisons.

Native Rust and DuckDB tooling remain unavailable in the local environment. The SQLite execution establishes the test-side database-to-verifier connection only; neither RustedDuck integration nor performance is demonstrated. No CI, no additional production engine, no proprietary implementation or external submission.
