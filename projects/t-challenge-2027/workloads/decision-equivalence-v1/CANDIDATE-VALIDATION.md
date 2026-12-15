# Candidate admission — executable correctness gate

Date: 2026-12-16. TC-04 / TC-06 reference verifier, restricted to the public V7 400-slot fixture. No new production algorithm.

## Interface

The previous check-plan.sql is a historical fixed-plan regression. The new verifier reuses its constructive allocation method but separates candidate input from checking. A candidate generator need only supply tc_submission (plan identity, scenario, trace phase, snapshot and policy identifiers, claimed energy in Wh) and tc_action (one count tuple per slot). The trusted fixture context, demand and count-domain tables are supplied independently. The current fixture has exactly 400 slots, two authorized trace versions and five contingency states. The verifier does not optimize the submitted schedule.

Run setup.sql, candidate-fixtures.sql and verify-candidate.sql in one fresh disposable database. Compare the result relation with expected-candidate.csv (empty fields represent NULL, not zero). The previous check.sql and check-plan.sql remain unchanged and were rerun successfully.

## Executed results

SQLite 3.46.1 executed the new fixture and verifier. All 12 predeclared expected verdicts matched: two valid submissions admitted, ten invalid submissions rejected. Four structurally admissible submissions underwent 2,000 constructive capacity checks each, giving 8,000 checks total, of which two exposed a failed site-loss constraint in plan 3. The invalid cost claim in plan 8 was rejected even though its allocations were feasible.

| Plan | Expected and observed verdict | Reason |
|---|---|---|
| 1 | VERIFIED_FEASIBLE | Original schedule and 217095 Wh |
| 2 | VERIFIED_FEASIBLE | Revised schedule and 215895 Wh |
| 3 | REJECT_FEASIBILITY | Two failed site-loss checks |
| 4 | REJECT_STRUCTURE | Missing slot |
| 5 | REJECT_STRUCTURE | Duplicate slot |
| 6 | REJECT_STRUCTURE | Ready count outside domain |
| 7 | REJECT_VERSION | Stale snapshot |
| 8 | REJECT_COST | Claimed cost differs by 1 Wh |
| 9 | REJECT_STRUCTURE | Extra slot |
| 10 | REJECT_VERSION | Wrong policy |
| 11 | REJECT_STRUCTURE | Empty schedule |
| 12 | REJECT_VERSION | Unsupported trace phase |

Local Git blob IDs of executed new files: candidate-fixtures.sql 7245c28ee449fe58760906e4724a28ae8574bb70; verify-candidate.sql 35455a49db36ea2580619e68cb50fc616a2d373a; expected-candidate.csv 8591ca0a58de3dba018028846771dd5d7b4dbe10.

## Scope and next integration gate

VERIFIED_FEASIBLE means feasibility and stated cost checked for this finite model only. It is not a certificate of optimality, physical routing, timed failover or permission to actuate. Trusted input tables are assumed immutable, complete and unique within this test. Unknown plan IDs in action rows are not separately reported; only declared submissions receive verdicts. The version check compares against the fixed trusted fixture context, not a live atomic execution guard. Production needs transactional snapshot binding, current authorization and the independently maintained checker. The reference verifier is test infrastructure, not an additional production optimization layer.

The next gate is to load a candidate produced by the existing RustedDuck execution path into these tables and check its result. The test deliberately contains no such generator. Rust compiler, DuckDB executable and DuckDB Python package are absent locally. Actual execution on RustedDuck and DuckDB, measurement, full branch/capability integration and physical energy validation remain open. No CI, external submission, proprietary source or novel internal mathematics published. Synthetic test versions and negative cases are internal evaluation choices.
