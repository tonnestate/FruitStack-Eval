# Decision equivalence V1 — frozen correctness workload

Work package TC-04 / first slice of TC-05. Public synthetic data and ordinary SQL test queries only; no proprietary algorithm, production solver or duplicate database component.

## Files

- `setup.sql`: 401 paired observations (400-slot positive control plus threshold-crossing negative control) and all 81 count tuples.
- `check.sql`: database-native query for exact activation-membership equivalence, using the public V12 capacity conditions. The query checks all per-state memberships, not only cardinalities.
- `expected.csv`: exact expected result independently calculated by evaluating the normal state and four complete site-loss contingencies. All 64,962 original/revised feasibility results were cross-checked against the simplified predicate with zero disagreements (401*81*2).

## Run contract

Use a fresh disposable database on each engine. Execute setup and check in the same database/session, enable machine-readable CSV with headers and fail on SQL errors. Compare the returned relation (column names and numeric values; do not rely on physical byte encoding) against expected.csv. The RustedDuck native SQL shell exists in the inspected source; its .read, .mode csv, .headers and .bail commands are present. Example interactive sequence from this directory: `.bail on`, `.mode csv`, `.headers on`, `.read setup.sql`, `.read check.sql`. Capture only the result relation, not shell/setup messages. DuckDB may use equivalent SQL commands. A local Rust compiler and DuckDB executable were not available during authoring. Actual query execution in either engine, CTE/operator compatibility, and performance are unverified. No CI.

## Model and interpretation

Fixed V7/V12 topology, integer demand, one-hour slots, four sites, two exchangeable servers per site, no startup delay, four single-site contingencies, no real network. Scenario 1 changes 375 raw observations but must change no activation membership. Scenario 2 changes one observation from (60,60) to (61,60); nine state memberships must change. The state-independent objective offset is measured in Wh for this specific model. It is not an energy-efficiency gain. The result does not itself compute an activation schedule or validate workload allocation witnesses.

This first slice is a correctness gate for the actual native database path, not a performance competition. Before benchmarking, inspect existing supported execution paths and relevant branches privately. Do not add a new implementation just to support this query. If the engine rejects the SQL, record the exact unsupported construct and use an equivalent existing native interface with the same input/output contract. Keep the same test data, expected results and original semantics. Run the existing integrated path first; separately measure setup and repeated checks under equal durability and workload conditions. The full decision/verification and matched-information benchmark remain open. No external submission or IP disclosure.
