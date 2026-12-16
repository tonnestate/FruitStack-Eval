# Scaled decision-equivalence workload

Date: 2026-12-16. TC-05 extension of the existing correctness workload. No new optimizer, compression implementation, verifier or database.

The small regression is kept unchanged. This workload expands it to 64 additional independent 400-slot scenarios, using the existing setup and check.sql without modification. All scenarios have the same four-site topology; they are independent streams, not a connected 256-site network. The modular demand sequences are deterministic synthetic stress inputs, not statistically representative real telecom traffic or cryptographically random data.

## Executed correctness result

SQLite 3.46.1 executed setup.sql, scale-input.sql and the original check.sql in memory. An independent temporary arithmetic check evaluated the original five contingency conditions, caching only exact demand pairs, then compared all 66 typed output rows. Zero mismatches. The SQL files and expected CSV were identified by their Git blob IDs:

- setup.sql: 83423fb7f44bb89f263a5ff0cab9b0578bb50812
- check.sql: d97113cf9d8459c1c139c23881cf1a94096d463a
- scale-input.sql: ed2b0a0ca468f72b3b82aef526b8b0cf36602e64
- expected-scale.csv: b995df79d245302b46a5dc6981ad9e1af5cb1bb3

26,001 paired observations (64*400 + 401 original), 81 candidate states, 4,212,162 logical feasibility evaluations across both input versions. This is a workload cardinality, not a measured physical operation count. The independent check computed 4,528 distinct demand pairs; that fact alone does not establish a database runtime advantage.

| Additional workload group | Scenarios | Observations | Changed raw pairs | Changed state memberships |
|---|---:|---:|---:|---:|
| Identical replay | 16 | 6,400 | 0 | 0 |
| Equivalent demand edits | 16 | 6,400 | 6,400 | 0 |
| Threshold-crossing edits | 16 | 6,400 | 6,400 | 49,600 |
| Varied modular demand | 16 | 6,400 | 6,400 | 98,967 |

A changed state membership is an individual state/slot feasibility difference, not a count of changed optimal actions. Identical state memberships permit reuse only for the previously declared activation problem and objective-offset assumptions; actual allocation and snapshot validation remain necessary. Groups 3 and 4 cannot be treated as wholly unchanged. None of the counts proves a speedup or energy saving.

## Native execution

From this directory, execute run-scale.sql with a fresh disposable in-memory database using the CLI flags in NATIVE-EXECUTION.md. Compare the section between TC_BEGIN_SCALE and TC_END_SCALE to expected-scale.csv, checking headers, row count and every typed value. This separate suite does not execute the fixed 400-slot candidate verifier against the expanded scenarios, because its contract is intentionally restricted to scenario 1.

The native SQL shell invocation and CTAS/CTE/INSERT compatibility are still untested in RustedDuck and DuckDB. Local Rust/Cargo and DuckDB are absent. Auxiliary SQLite execution is correctness evidence only, not a competitive performance result. For subsequent measurement run both databases on identical hardware with equal build/session/durability settings and include setup, representation, query, result validation, memory, CPU and update costs; separate cold and warm runs. Do not extrapolate performance from this test's cardinality. The small native regression remains the prerequisite.

This is a fixed evaluation design choice. Realistic network topologies, coupled control at scale, native integration, the matched-information optimizer comparison and measured net benefit remain open. No CI, no additional production component, no private source disclosure or external application.

## Native syntax correction (foundation gate, 2026-12-16)

Source inspection of the current native SQL parser identified a concrete compatibility issue: a top-level WITH is parsed as a SELECT, whereas the existing INSERT query-source path accepts a WITH clause. The fixture therefore now uses INSERT INTO ... WITH ... SELECT rather than WITH ... INSERT INTO ... SELECT. No workload, formula, expected value or production implementation changed. The previous blob ed2b0a0ca468f72b3b82aef526b8b0cf36602e64 is replaced by 5536c42f703b6db36b86a00a73b1778902848a60. Both exact SQL versions were executed in SQLite 3.46.1 in fresh databases, each with 26,001 observations; all 66 typed output rows and the headers matched one another and the existing expected-scale.csv. This is a verified semantic-preserving fixture correction, not a passed native regression. Native syntax/execution still needs actual compilation and testing. Compiler and database binaries remain absent from the evaluation environment; no CI or external runtime was used. The pinned integration task's fixture revision is superseded only for this syntax correction. All other frozen payloads and expected outputs remain unchanged.
