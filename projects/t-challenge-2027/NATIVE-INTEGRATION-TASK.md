# TC-05 / TC-06 — Native execution and integration task

Date: 2026-12-16. Status: READY FOR LOCAL NATIVE EXECUTION; blocked in the current evaluation environment. English execution brief for the developer agent. Non-confidential public test instructions only.

## Objective

Close the native execution gap using the existing RustedDuck build and existing competition workload. Deliver actual reproducible results, not additional concept versions or predicted acceleration. RustedDuck is the single central mathematical data/processing engine. DuckDB is a comparison engine only. Do not build another production scheduler, codec, cache, database or JIT.

## Frozen inputs

Use the decision-equivalence-v1 workload as committed at FruitStack-Eval revision 2f2e9aa072c90cc1ccac39e909d4a0f91a8d7c3f, including native-check.rs and all existing SQL and expected CSV files. Keep the fixtures unchanged unless an independently established fixture defect requires a separately documented correction. Use the current main version of the workload including documented CTE-placement, literal UPDATE, incomplete-candidate and handoff regression corrections; the original numeric reference outputs are unchanged. See NATIVE-CHECK.md for the three handoff sections, including the binding corruption control, and the independently reproduced malformed-horizon verifier correction.

Latest auxiliary execution (2026-12-16): the exact SQL payloads were rerun in SQLite 3.46.1. The original source-blob identities were checked locally.

- Equivalence: (400 slots, 375 changed, 12,100 / 12,100 memberships, 0 membership changes, -1,200 Wh offset); threshold control: 49 / 40, 9 changes.
- Fixed plan: 2 matching rows.
- Candidate verifier: 16 rows, 6 feasible and 10 rejected.
- Bound: 243 labels, 5,777 inequalities, 0 violations, 28 period boundary checks, 217,095 Wh.
- Five negative certificates suppressed the lower bound.
- Scale: all 66 typed rows exactly matched expected-scale.csv.

These results are auxiliary correctness evidence, not native RustedDuck/DuckDB validation. Current environment checks found no rustc, cargo, DuckDB CLI or DuckDB Python package. No available release/build artifact was found in the authorized source-repository queries. A direct compiler-download endpoint could not be resolved. Do not report a native test as passed until it actually runs.

## Execution

1. Inspect current source main and relevant other branches before any implementation. Identify existing SQL shell, query, prepared/batch, transaction, optimization, compressed-domain and cache paths. Check semantic contracts and current integrated call sites, not just filenames. Reuse or integrate existing work; document a genuinely uncovered operation if any. Record private branch and implementation details in the owner-controlled repository only.
2. Pin the actual existing RustedDuck build revision, Rust compiler, target, flags and release profile. Record CPU, memory, OS and available native SIMD/assembly/JIT feature status. Use an existing local optimized build, or build locally with the project's established configuration. No CI, no paid cloud, no public source upload.
3. In the workload directory, compile the existing standalone test runner:
   `rustc --edition=2021 native-check.rs -o native-check`
   Run:
   `./native-check rustedduck /absolute/path/to/rustedduck . rd-run`
   `./native-check duckdb /absolute/path/to/duckdb . duck-run`
   Each output directory must be new. Use equivalent executable names on Windows as necessary. Do not substitute SQLite for either target.
4. Confirm the regression suite has 14 sections and 34 data rows and the scale suite has 1 section and 66 data rows, with every field matching. Capture exit status, stdout, stderr and the first exact failure. Test the runner itself against a missing section, wrong numeric value, wrong header and truncated output; all must fail. These runner checks are required work, not completed results.
5. If native SQL fails, determine whether the failure is invocation, SQL support, implementation defect, arithmetic, resource limit or semantic mismatch. Reproduce the smallest failure in the existing code path and inspect relevant branch implementations first. Prefer reuse/integration and targeted correction. Do not silently relax the expected values, skip an unsupported query or introduce an unrelated parallel implementation.
6. Only after correctness, identify the existing operation capable of emitting a versioned candidate (scenario, phase, snapshot/policy IDs, claimed integer objective, one activation tuple per slot). Feed actual output into the existing independent verifier. Distinguish the existing test-only always-on and myopic SQL generators from production optimization. If no compatible minimum-cost/witness operation exists, stop at the exact missing contract and report it for the next scoped decision.
7. For native performance, use a separate measurement step after the regression passes. Measure the unmodified integrated path first; predeclare hardware, equal input, logical output, thread count, durability, cache state, matched information and measurement boundary. Report cold/warm runs and full setup, execution, conversion, materialization, verification, memory and update costs. Do not time the test runner and label that result database-kernel performance. Do not infer energy savings from cardinality or theoretical reductions.

## Required return

- Exact revisions and executable configuration.
- Native runner compilation status.
- Actual result for each engine and each suite (PASS / FAIL / BLOCKED, never inferred).
- Captured first failing statement or mismatched output and reproducible evidence, if any.
- Private semantic inventory with any relevant existing implementation, integration opportunity or genuine missing contract.
- Minimal integration change only when needed and justified by evidence; tests and local results.
- Clear next gate. Do not claim production readiness, superiority over DuckDB or physical energy savings without supporting measurements.

## Stop conditions

No new synthetic scenarios until a native result or a specific reproducible native blocker is recorded. No duplicate production implementation. No CI. No release, external application, disclosure of private source or rights commitment. The first-stage submission and IP clarification remain separate gates.

References: [Competition concept](COMPETITION-CONCEPT.md), [native checker](workloads/decision-equivalence-v1/NATIVE-CHECK.md), [existing candidate admission](workloads/decision-equivalence-v1/CANDIDATE-VALIDATION.md), [optimality reference](workloads/decision-equivalence-v1/OPTIMALITY.md).
