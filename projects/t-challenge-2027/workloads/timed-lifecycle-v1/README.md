# Timed infrastructure adapter V1 — test-only

16 December 2026. TC-06 preliminary simulator component, not a native integration or production controller. Current main and selected relevant integration branches of the evaluation repository and existing database tree were inspected for a matching simulator; no matching timed edge adapter was identified. Existing orchestration and effect/authority mechanisms remain their canonical owners. The broader private semantic/caller audit is still open.

This isolated Rust standard-library module models physical resource behavior only. It accepts explicit test actions, not autonomous scheduling decisions. It cannot authorize or dispatch real effects, has no external interfaces, no additional database, no persistence, no cache and no optimizer. It is an executable specification for the domain gap in CONTROL-LOOP-CONTRACT.md. Native regression and complete reuse audit remain prerequisites for production integration; this test-only adapter does not bypass them.

The synthetic model uses one-second ticks, integer requests and capacity, FIFO service, inclusive completion deadlines and integer state energy (watts * seconds). During startup the assignable capacity is zero, and draining rejects new assignments but can finish existing queued work. Sleep requires the queue to be empty and the minimum drain interval to have elapsed. Site loss discards pending work as explicitly counted lost requests. Failures are irreversible within this first isolated adapter. All submitted work is conserved as served + rejected + expired + lost + queued. Duplicate request IDs are input errors, not new demand. All power values in tests are arbitrary synthetic constants, not measured Telekom values. No additional switching energy is modeled. This deliberately does not model geographic routing, measured service latency, unknown observations, real recovery, effect identity or authority, dispatch ambiguity or reconciliation. Those remain integration requirements, not claimed tests.

Compile/run locally:
```sh
rustc --edition=2021 --test lifecycle.rs -o lifecycle-test
./lifecycle-test
```

Four Rust tests are written: boot/drain/dwell plus workload and energy accounting (450 J), whole-site fault isolation (100 J), deadline expiry/duplicate input accounting (100 J), and minimum sleep dwell/fault during boot (90 J). These are manually derived expected values, not observed test results. Rust compiler/Cargo/DuckDB remain unavailable in the current evaluation environment, so compilation and execution are OPEN. Source review is not test execution. No CI. No native database integration, production readiness, service-quality guarantee or physical energy claim. Next: compile and run the test module alongside the frozen native regression, then connect the actual database candidate and existing effect admission/checker interfaces before extending the model. Do not copy test fixtures into production.
