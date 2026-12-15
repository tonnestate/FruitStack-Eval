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
