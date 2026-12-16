# Causal reference policy — database-generated decision replay

Date: 2026-12-16. TC-05 correctness baseline. Public synthetic test, not a production optimizer.

The previous always-on baseline does not provide a meaningful adaptive comparison. This additional baseline selects the feasible ready-count state with minimum current slot energy plus switching energy from the previous state. Ties are resolved lexicographically by (a,b,c,d). The rule depends solely on the current demand and previous state. It has no forecast and does not use later demand to choose an action. The transition lookup is precomputed in batch from all distinct observations for deterministic replay, which is not an online latency or memory benchmark. A real streaming implementation must charge preparation, updates and cache misses and cannot assume advance knowledge of future observation keys.

The reference uses the existing public V12 capacity conditions; the independent candidate verifier checks constructive allocations under the original contingencies. This is a deliberately bounded test policy, not a second production scheduling engine. It does not claim optimality. A forecast-aware baseline with equal information and a comparable resource budget is still required for any candidate performance claim.

## Executed regression

Using SQLite 3.46.1 in a fresh in-memory database, run setup.sql, candidate-fixtures.sql, generate-baseline.sql, generate-online.sql, and verify-candidate.sql. The execution produced 1,539 lookup rows and 800 additional action rows, comprising 400 decisions for each trace. Both new submissions passed all 2,000 constructive checks each. The combined verifier returned all 16 expected verdicts: 6 feasible and 10 rejected. No verifier changes were required.

| Trace | Always-on Wh | Causal myopic Wh | Certified offline optimum Wh | Myopic gap Wh |
|---|---:|---:|---:|---:|
| Original | 340000 | 231060 | 217095 | 13965 |
| Revised | 338800 | 229860 | 215895 | 13965 |

All quantities are synthetic model objectives, not measured physical energy. The difference to the offline optimum is not evidence that a causal online optimizer can reach that optimum, since the information sets differ. The database-native test produces decisions rather than loading an optimal plan. This strengthens the integration regression without demonstrating proprietary differentiation.

Executed generator Git blob SHA-1: e939b4915d7c5d4302a78e1670092c40d632e470. Executed independent verifier blob SHA-1: 35455a49db36ea2580619e68cb50fc616a2d373a.

## Execution and next gate

The original 12 expected results are in expected-candidate.csv, the two always-on results in expected-baseline.csv, and the two new results in expected-online.csv. Compare by plan ID and typed result values; empty CSV fields represent NULL. Use a fresh database for every replay.

The local environment was rechecked: rustc, cargo and DuckDB are not available; installation of the DuckDB Python package returned no matching distribution. No RustedDuck or DuckDB execution was possible. SQLite is an auxiliary SQL correctness check, not a production dependency or the chosen competitive baseline. The new SQL requires CTAS, window ranking and recursive CTE execution; native compatibility is not yet demonstrated.

Next: execute the frozen workload on existing native database builds, inspect actual operator support and measurements, and complete the private branch and call-site audit before adding any Rust implementation. Do not equate reference SQL with a production optimizer. No CI, external submission, proprietary source or novel mathematical method disclosed.

## Candidate completion contract — 2026-12-16

A concrete defect in the existing reference generator was reproduced in SQLite 3.46.1: setting the revised east demand to 161 at slot 2 (above the 160-link bound) leaves one partial replay action for phase 1 but emits no submission header or explicit outcome. The candidate verifier therefore sees no plan 202. The generation-to-verification handoff now records one status per requested context in tc_online_outcome. CANDIDATE_READY means a complete terminal replay exists, not verified or optimal. NO_COMPLETE_CANDIDATE means generation did not complete, not a proof of infeasibility. Missing candidates have NULL cost and no submitted actions or header. Partial replay rows remain available for diagnosis only. The existing choice rule, independent verifier and fixed expected CSV files are unchanged.

Actual local SQLite execution, fresh database per case: all 16 original verifier rows match the three repository expected CSV files exactly; plan costs 231060 and 229860 Wh unchanged. Separate mutations of slot 2 and slot 1 to 161 revised east demand each produce the explicit NO_COMPLETE_CANDIDATE outcome for plan 202, NULL cost, no submitted plan/action rows, and zero orphan actions. Plan 201 remains CANDIDATE_READY at 231060 Wh; the diagnostic partial plan has one row and zero rows respectively. These are targeted negative controls for an observed failure, not new workload scenarios or a production optimization path.

Reproduce by loading setup.sql and candidate-fixtures.sql into fresh memory, optionally executing UPDATE tc_demand SET east_new=161 WHERE scenario=1 AND slot=2 (or slot=1), then loading generate-baseline.sql and generate-online.sql. SELECT plan_id,claimed_wh,status FROM tc_online_outcome ORDER BY plan_id; SELECT COUNT(*) FROM tc_action a LEFT JOIN tc_submission s ON a.plan_id=s.plan_id WHERE s.plan_id IS NULL; run verify-candidate.sql as usual. On the unchanged input the two outcomes are CANDIDATE_READY and the 16 expected rows remain valid. On either mutation the second outcome is NO_COMPLETE_CANDIDATE and the orphan count is zero. Corrected generator blob SHA-1: 4a24b37b6f9cab3610689cb10ffef2f95c4a1c65. Native execution remains blocked; this does not close F0–F2 or establish a production candidate generator. No CI or additional optimizer.
