# Native regression execution — consolidated test gate

Date: 2026-12-16. TC-05/TC-06. Reuse existing SQL fixtures and verifier queries, not new production components.

## Single entry point

Run from the directory containing the existing fixture files. Use an existing local RustedDuck or DuckDB executable on a fresh disposable in-memory database. The batch uses SQL-shell commands, not a pure SQL API script.

```sh
rustedduck -batch -no-init -no-agent -bail -csv -header :memory: < run-regression.sql > rustedduck-result.txt 2> rustedduck-errors.txt
duckdb -batch -bail -csv -header :memory: < run-regression.sql > duckdb-result.txt 2> duckdb-errors.txt
```

RustedDuck option and command support was inspected in current main source; native execution has not occurred. DuckDB shell invocation likewise remains untested locally. Use a clean CLI environment with no startup customization. Record exact engine revisions, feature flags, build configuration and exit status; if an option is unsupported, record it and adjust only the invocation without altering the SQL or result contract. Do not use CI. This is a correctness suite, not a timing benchmark. Do not run against production data. The commands require local binaries on PATH.

## Result contract

Match result sections by TC_BEGIN markers, ignore setup-only output before each marker, and compare the expected typed CSV values rather than byte formatting. NULL in shell output corresponds to an empty field in expected CSV. Any missing section, unexpected candidate, SQL error, truncated output or changed value is a failure; TC_END alone does not establish success.

| Section | Reference |
|---|---|
| EQUIVALENCE | expected.csv |
| FIXED_PLAN | expected-plan.csv |
| CANDIDATES | expected-candidate.csv + expected-baseline.csv + expected-online.csv, ordered by plan_id |
| BOUND | expected-bound.csv |
| BOUND_MISSING through BOUND_TRACE | expected-negative-bound.csv, one row per named mutation, omit the case field |
| BOUND_RESTORED | expected-bound.csv |

Each negative certificate mutation is isolated by BEGIN/ROLLBACK. The final restored check must return the initial valid result. This checks transaction integration in addition to certificate rejection; a stale invalidation or rollback failure must not be hidden.

## Executed auxiliary SQL checks

All nine existing SQL payloads (setup, equivalence, fixed-plan, candidate fixture, always-on and online generators, candidate verifier, bound loader and bound verifier) were checked against the Git blob IDs on main at 754c28b56bd022834fcb8a35a73bb2c5f8d368ae before recording results. The nine payloads were executed in SQLite 3.46.1 as an auxiliary SQL correctness check, using its in-memory SQL API, not the native shell batch. Existing fixture checks passed, including 16/16 candidate verdicts, six feasible and ten rejected. The previously unexecuted bound checker now returns 243 labels, 5,777 checked inequalities, zero violations, 28 checked boundary values and the exact 217,095 Wh lower bound. The five negative mutations were tested using SQLite savepoints and rollback-to-savepoint; each suppressed the lower bound (NULL). This does not establish native BEGIN/ROLLBACK or shell batch compatibility.

| Mutation | Observed rejection evidence |
|---|---|
| Missing label | One missing row |
| Inflated label | One violated Bellman inequality |
| Incorrect period offset | One boundary violation |
| Invalid initial label | Initial condition not satisfied |
| Nonperiodic demand at slot 397 | One trace mismatch |

The SQL payloads are unchanged. SQLite is not a new production database, performance baseline or implementation dependency. Native Rust/Cargo and DuckDB are not available in the local environment; no actual native runtime measurements exist. A successful native regression is the next blocking gate. The production candidate generator, full private semantic/branch audit, matched-information competitive benchmark and real energy assessment remain open.

No new production optimizer, mathematical kernel, database component, external submission, private source disclosure or CI.
