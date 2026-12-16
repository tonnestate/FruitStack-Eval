# Native regression gate — automated result comparison

Date: 2026-12-16. TC-05 correctness prerequisite; no production implementation.

The existing fixture SQL and all expected CSV files remain unchanged. The two shell entry points now explicitly delimit every result relation to avoid treating setup or transaction messages as result rows. native-check.rs is a standalone standard-library Rust test runner that starts each suite on a fresh in-memory engine, captures stdout and stderr separately, requires successful exit and empty stderr, checks marker order and completeness, and compares headers and every expected typed field. Output folders must not exist before a run. It fails closed on malformed/truncated output or any discrepancy. The runner is deliberately restricted to the public fixtures' CSV domain, not a general CSV library. It is not a new database, verifier of network mathematics or optimizer.

## Run locally (no CI)

From the workload directory, with a Rust compiler and existing native database builds:
```sh
rustc --edition=2021 native-check.rs -o native-check
./native-check rustedduck /absolute/path/to/rustedduck . rd-run
./native-check duckdb /absolute/path/to/duckdb . duck-run
```

Record binary version, exact source revision, target architecture, release profile, feature flags, thread setting and hardware separately. Use clean CLI environments. No native build is created or downloaded by the runner. A failure is an integration finding, not grounds for silently changing the fixture. The checker stops after the first failed suite and preserves the captured files for diagnosis.

Expected successful suites: regression 13 sections / 33 result rows; scale 1 section / 66 result rows. These counts are expectations, not native execution results. Runtime measurement is a separate subsequent gate; this runner launches a new process per suite and captures output, so its elapsed time is not a controlled benchmark.

## Evidence and blockers

Local availability was checked again: neither rustc, cargo nor DuckDB CLI nor Python DuckDB is available. The private RustedDuck GitHub repository currently exposes no releases or Actions artifacts through the authorized API. No CI was triggered. The new Rust runner could not be compiled or executed here. CLI syntax was inspected in current RustedDuck source. Native compatibility and runner compilation must be verified before relying on its results.

Existing certificate queries were rerun in SQLite 3.46.1: valid bound 217095 Wh; all five corrupt certificates suppressed the bound; 16 candidate result rows; all 66 scale rows matched the expected CSV. This verifies the existing auxiliary SQL outputs, not the new native runner. The next step is executing the exact same suite on the already available developer builds; do not extend synthetic scenarios further until this gate provides concrete diagnostics. No proprietary source, new production algorithm, external submission, or CI.

## Foundation compatibility correction: literal negative-control assignments

2026-12-16. Source inspection of the current native SQL statement parser shows that ordinary UPDATE assignment values follow its literal-input path. The frozen regression script previously used three arithmetic assignment expressions. The test targets are fixed by load-bound.sql: slot 1 state (0,0,2,2) has 510; slot 8 state (1,1,1,1) has 4435; the initial row has 0. The equivalent literal mutations are 10510, 4434 and 1. No expected output, mathematical certificate, database implementation, or fault case changed.

Actual SQLite 3.46.1 verification: fresh in-memory databases, original and revised mutations, identical headers and typed rows in all 10 result sections (27 rows), all five corrupted bounds rejected, restored bound 217095 Wh. Revised scale fixture: 66 rows exactly match the existing expected CSV, 26001 observations. Eleven local SQL/CSV blob identities matched the repository revision. These executions use the auxiliary SQLite SQL API, not the native Rust runner. The previous scale CTE placement correction and this literal assignment correction supersede only the two affected fixture scripts in the existing native execution task. Native compilation and execution remain blocked locally; no native pass, performance measurement, additional algorithm, new fixture, or CI claimed. The next gate is actual native execution and diagnosis of its first failure.

## Explicit generator handoff regression

The existing regression now requires HANDOFF and HANDOFF_INCOMPLETE sections. The query starts from trusted requested contexts, not generated headers, so a missing outcome cannot disappear from the result. It reports outcome count, status, claimed cost, header count, action count and orphan actions. After the original bound controls, the already documented slot-2 demand mutation is replayed with the existing generator; no new model or optimizer. SQLite 3.46.1 execution confirmed the two normal rows, the two incomplete-case rows, and all 16 unchanged candidate verdicts. For plan 202 in the negative case there is one NO_COMPLETE_CANDIDATE result, NULL cost, zero headers/actions and zero orphan actions. Plan 201 remains complete with 400 actions. The expected CSVs and SQL query were generated from the executed local checks (query blob 67c7936da342ca982644ac17691608359aefc086; normal CSV 40b6b811260b6543182b52295ef8f4d889f9dc0a; negative CSV 99f9aaaa5abfabf68a40fc9d9168e018dbb7d613). The modified complete Rust shell runner has not been compiled or executed; the full native suite remains open. This test observes the handoff contract, not production admission or the mathematical validity of a candidate. The existing independent verifier remains responsible for that. No CI.

## Verify decision context and downstream header binding

The prior handoff query returned identical rows after an outcome's policy_id was changed. This was reproduced in SQLite 3.46.1 against the repository-matching fixture bytes. The existing query now compares scenario, phase, snapshot and policy against the requested context independently for the outcome and submission header. It also compares the two claimed costs for a complete one-to-one handoff. These diagnostics supplement, not replace, the mathematical verifier and do not constitute production authorization or cryptographic snapshot integrity. The regression adds a transactional corruption control: plan 201 has a changed outcome policy; plan 202 has a changed submission snapshot and cost. The three diagnostics report (1,0,0) and (0,1,1), respectively. A rollback restores the original rows. The normal and incomplete cases have zero binding/cost violations; the existing 16 candidate results were checked unchanged. These SQL checks were actually executed in SQLite 3.46.1. The revised query and three expected CSVs have local Git blob identities 4376c48546801b379dd2bb971fdf0fe89be5dfea, cae301f678bca43fee71d53fb4d646bf69595c6e, 1ba0efa5617b47f7845ee53d862976b851772cf0 and 3a709519ad11df456a20e88fbbd21fa296589b3b (query, normal, corruption, incomplete). The complete modified Rust runner remains unexecuted and the native suite is still open; 13 sections/33 regression rows and 66 scale rows are expected, not a native pass. No change to the decision algorithm or mathematical verifier, no CI.
