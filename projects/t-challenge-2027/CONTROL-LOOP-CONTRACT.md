# Closed-loop control contract — TC-06

Date: 2026-12-16. Public non-confidential integration specification, not an implemented controller. Governs the transition from the existing static reference tests to the timed, executable demonstrator defined in COMPETITION-CONCEPT.md.

## 1. One operational decision

For a specified service and a consistent network observation, decide the next permitted resource action; confirm its actual effect before treating the capacity as available or removed. The planning engine may propose a future sequence, but a plan is not authorization to execute the entire sequence without fresh checks.

Reuse the database's native observation and computation facilities and an operator-controlled authority, effect admission, reconciliation and receipt boundary. The public interface does not identify or require any internal development platform. A source-level review of existing project components supports that architectural separation; it is not proof of working telecom integration. No separate authority service, workflow engine, persistent ledger, optimizer, or second production database is part of this deliverable. Only the domain-specific lifecycle adapter and missing domain contracts are in scope after the private semantic audit. Implementation details and private repository identities remain outside this public document.

## 2. Logical interface

| Record | Required fields | Ownership |
|---|---|---|
| Observation | resource_id, snapshot_id, sequence, observed_at, offered demand and workload notices, state, effective_capacity, health, eligibility, latency evidence, pending effect | Existing observation adapter; authoritative database snapshot |
| Service policy | policy_id, version, required service envelope, service limit, permitted resources, protected contingency set, minimum reserve, transition restrictions, validity interval | Operator-defined; versioned by database |
| Decision request | request_id, snapshot_id, policy_version, horizon, deadline, information cutoff | Existing orchestration boundary |
| Candidate | request_id, snapshot_id, policy_version, target resource IDs, typed actions, transition assumptions, objective and bound status, validity deadline | Existing database computation path |
| Verification | candidate identity, verified observation/policy version, verdict, checked constraints, evidence and reason codes | Independent checker; no permission implied |
| Authorized effect | stable effect identity, exact target and action, expected pre-state, authorization reference, expiry | Existing effect admission boundary |
| Effect receipt | effect identity, dispatch and acknowledgement status, observed resource state and timestamp, reconciliation status | Existing execution and receipt boundary |
| Outcome | served, queued, rejected work, latency evidence, measured/model energy with boundary, resulting observation identity | Service and simulator observations |

These are logical fields, not proposed replacements for existing API types or serialization. Reuse compatible types and versioning after audit. A snapshot ID must identify its actual immutable logical content, not a mutable row label. Time uses one monotonic clock for replay and explicit units; event time and processing time are distinct. Missing evidence is represented as unknown, never as capacity zero or a successful action.

## 3. Resource lifecycle

The controller reasons about READY, STARTING, DRAINING, SLEEPING, FAILED and UNKNOWN. For the first demonstrator, every resource has a stable identity; a count-state action must be lifted into concrete identities and checked against observed state, eligibility, timers and pending effects.

| Transition | Preconditions | Capacity accounting |
|---|---|---|
| SLEEPING → STARTING | Start permitted, fresh admission, no conflicting effect | Zero until confirmed READY |
| STARTING → READY | Readiness confirmed by the simulated lifecycle interface | Confirmed capacity only |
| READY → DRAINING | Safe remaining capacity during and after drain, new assignments fenced | No new capacity promised; outstanding work tracked |
| DRAINING → SLEEPING | Outstanding work is zero; fresh safety/authorization checks; sleep confirmed | Zero |
| Any → FAILED/UNKNOWN | Fault or loss of trustworthy observation | No assumed capacity; reconcile and reassess |

A drain that cannot complete, a failed boot, or an ambiguous acknowledgement must not be interpreted as success. Recovery or cancellation is a distinct authorized transition with confirmed state. The first implementation needs explicit startup, drain and minimum dwell times, not instantaneous changes from one-hour reference slots. Duration, power, capacity and latency values must be sourced from declared simulator parameters or calibrated measurements; they are not Telekom measurements.

## 4. Decision and effect ordering

1. Read a consistent observation and service policy.
2. Compute the candidate through the existing database path, within its declared deadline and information cutoff.
3. Independently validate the full original-domain action, including capacity during transitions, workload eligibility, service/reserve requirements and protected contingencies. If the necessary timed or latency evidence is absent, return UNKNOWN rather than declaring the old static checker sufficient.
4. Bind the verification result to the exact candidate and versions. At effect admission, recheck current versions, authority, state and expiry. The version check and reservation of the right to dispatch must be atomic within the applicable authority boundary; do not rely on an earlier read alone. If the target interface cannot enforce a necessary version/fencing contract, do not claim atomic actuation.
5. Apply only the permitted effect through the existing effect interface, using a stable effect ID. A request accepted by an API is not readiness confirmation.
6. Reconcile ambiguous outcomes by observation before retrying. Do not assume exactly-once physical execution from a local ledger or an idempotency key unsupported by the target.
7. Record the observed outcome and feed it back into the authoritative database. Reassess pending actions when demand, health, policy, or state changes.

The first adapter is a deterministic local simulator, never a live network connection. A stale candidate cannot remove resources. Emergency recovery is restricted by preauthorized operator policy; no unbounded automatic override. If demand cannot be served, report infeasibility and the observed service deficit, not a fictitious safe allocation.

## 5. Service and accounting obligations

Use conservation over a measurement interval: newly submitted plus initial queued and in-transit work equals served plus rejected plus expired plus lost plus terminal queued and in-transit work. Classify each request exactly once; duplicate IDs are input errors, not additional offered work. The initial local model uses integer requests and one-second ticks. Zero demand is valid and differs from unknown demand. Track latency and throughput for served work and account for expired/dropped requests separately. No energy advantage is accepted at a materially worse service outcome. A startup delay, drain interval or failed action is part of the service trace, not excluded warm-up.

Record resource-state duration and transition energy without double-counting. Keep infrastructure model energy separate from measured decision-process resource consumption. Measure on the same trace and information horizon, including the independent checker and the adapter. A count-based offline optimum is a separate reference, not a controller with real-time readiness or a latency guarantee.

## 6. Reuse and integration gates

| Gate | Exit evidence |
|---|---|
| Native prerequisite | Existing native-check suites executed on RustedDuck and DuckDB; exact native failure recorded if blocked |
| Interface mapping | Private current main/relevant branch and caller audit; map existing canonical operations to the logical records above |
| Candidate path | Actual database-generated typed action, not the preloaded optimal reference or the test-only SQL baseline |
| Timed adapter | Only required resource lifecycle semantics; deterministic readiness, drain, fault and acknowledgement behavior |
| Safety | Existing independent verifier extended only for uncovered timed/identity/latency constraints; fresh effect admission and reconciliation confirmed |
| Demonstration | Complete observe → compute → verify → authorize → simulate → observe trace, with failures and service accounting |
| Measurement | Same service, information, operating conditions, and complete processing boundary for both candidate and conventional baseline |

The first integrated acceptance run must exercise demand change, startup not yet ready, drain, site fault, stale version, duplicate dispatch identity, and ambiguous receipt/reconciliation. These are acceptance requirements, not additional implemented fixtures or passed tests. Build the minimum uncovered adapter only after native execution and the semantic audit. Keep the existing 400-slot and scale SQL regressions unchanged; the old checker remains valid for its explicitly static model.

## 7. Status and limits

The lifecycle and interface choices are proposed engineering decisions. No native compiler or database binary was available in the evaluation environment on recheck. The existing native test runner remains unexecuted. Test-only timed lifecycle, ingress, bounded batch witness checking and local freshness-bound dispatch exist in source; they are not compiled or validated here. The native database candidate, complete timed control loop, production transactional admission and measured service guarantees remain open. This revision closes a design ambiguity, not TC-06. No new code, CI, second production component, private source disclosure, live network operation or external application.

References: [Competition concept](COMPETITION-CONCEPT.md), [native integration task](NATIVE-INTEGRATION-TASK.md), [candidate verification](workloads/decision-equivalence-v1/CANDIDATE-VALIDATION.md).

## 8. Trust and cryptographic-policy extension (V5 design)

Bind observations, candidate and verification to the exact snapshot, policy and trust-context version; record provenance, required cryptographic profile and evidence status. Security eligibility and invalidation are mandatory inputs to the feasibility decision. Unknown or invalid evidence cannot authorize a simulated effect. Security profile change, revoked or expired authority, stale or replayed input, altered data, or mismatched identity invalidates affected claims. Actual keys and confidential operational data stay outside the demo. Use standard vetted protocols and cryptographic implementations after compatibility and security review; no custom algorithms or quantum-safe certification claimed. n8n can display real outputs, not grant authority. Map acceptance to S-01–S-04 and F0–F5. This is a proposed interface constraint; no new test execution or deployment.
