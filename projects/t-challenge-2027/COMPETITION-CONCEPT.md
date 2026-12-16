# T Challenge 2027 — integrated solution and delivery baseline

Date: 2026-12-16. Public non-confidential working concept. Revision replaces the earlier competition concept as the authoritative scope; historical V1–V12 and the validated reference workloads remain supporting evidence. Not an application or authorization to disclose.

## 1. Product and problem

**RustedDuck — Energy-Adaptive Edge Control through Mathematical Data Processing**

Primary track: Energy-Adaptable Networks. Direct fit: energy-proportional network and compute orchestration; energy-adaptable data centers and telco cloud. One contribution, not a second AI product or a generic database benchmark.

The operator needs an answer to a concrete operational question: which edge compute resources should remain ready, start, drain or enter a lower-power state now, while delivering the required service and surviving the designated failures? The answer must change as service demand, resource health, capacity, network eligibility or power conditions change. A controller that continually reconstructs the same decision problem can itself consume unnecessary CPU, memory, bandwidth and energy.

RustedDuck is the central authoritative data and mathematical processing engine. The proposed product reduces avoidable work in both the controlled infrastructure and its decision loop. FruitStack coordinates policy, independent safety verification and controlled execution. A mathematical database is not by itself a network controller; the controller is the operational demonstration of the database's value.

## 2. Concrete first deployment scenario

Use a regional multi-access edge computing (MEC) environment with several local and shared compute sites hosting a latency-sensitive, horizontally scalable stateless service. The initial service has an explicit per-instance capacity and response-time budget; work can be allocated to eligible sites. A CPU-executable synthetic service/load replay is sufficient for the first demonstration. AI inference is a relevant later service class, not a mandatory GPU, external model, or a claim that inference has been tested. RAN radio control, transport routing configuration and complete OSS/BSS replacement are out of scope.

The operator supplies structured service intent: permitted sites, minimum throughput, latency limit, availability and contingency requirements, minimum ready reserve, permitted resource transitions, cost priorities and operator overrides. The edge management system provides observed service demand, health, available capacity, measured or calibrated power, transition readiness, and network eligibility/latency. The proposed controller returns an admissible capacity and placement plan, not an unrestricted command to power off hardware.

The existing four-site fixture (two local, two shared) is a deliberately simplified capacity and site-loss regression. It is not a real MEC deployment. Its one-hour steps, instantaneous transitions, pooled shared links and absence of latency distributions are unsuitable for demonstrating timed service guarantees. Extend that model only after the native correctness gate, with explicit latency, readiness, drain, boot and measured workload behavior rather than adding arbitrary larger toy cases.

## 3. Closed control loop

| Stage | Responsibility | Required output |
|---|---|---|
| Observe | Existing telemetry interfaces / FruitStack adapter | Versioned observations, event time, missing-data and health indicators |
| Represent | RustedDuck | One consistent logical snapshot and admitted mathematical representations; raw evidence remains accessible |
| Determine relevance | RustedDuck | Changed constraints, relevant objective terms, dependency and invalidation evidence |
| Compute | RustedDuck | Proposed resource/placement action and cost/quality evidence; exact or explicitly bounded result |
| Verify | Independent verifier | Original-domain service, feasibility, cost and freshness verdict; UNKNOWN or REJECTED if evidence is missing |
| Authorize | FruitStack policy gate / operator | Action permission bound to current snapshot, policy and permitted resource transitions |
| Apply | Simulator first; existing management adapter later | Idempotent action, acknowledgement, observed actual readiness and service state |
| Observe again | Existing telemetry interfaces | Measured outcome, unexpected effects, refreshed snapshot and next decision |

Every step is an actual integration contract, not an assertion that it is already implemented. The first closed loop is local and simulated. The candidate must not mark a resource READY before acknowledgement. A stale snapshot, unknown capacity, failed verification, unavailable action interface or deadline overrun cannot authorize resource removal. Retain the last verified safe allocation only if it is still safe under current conditions; otherwise enter a conservative escalation/scale-up path or report infeasibility to the operator. Do not promise that a safe state always exists. No silent acceptance of invalid actions.

## 4. Mathematical advantage and its limits

The research hypothesis is that the same logical decision need not require the same amount of representation, intermediate computation or recomputation.

* Reuse existing mathematical storage/representation and direct analytical processing to avoid unnecessary expansion.
* Use proven task-specific equivalence or admissible bounds to eliminate irrelevant constraint and objective work.
* Preserve coupling and multiplicities when factorizing intermediate computation; do not assume that counting or summation kernels solve minimum-cost decisions.
* Reuse prior artifacts only when all relevant dependencies, policies, costs, topology and snapshot validity are established. Refresh original-domain allocation evidence after changed observations.
* Use existing native residual execution for necessary work, including any verified vectorization or machine-code kernels, only where profiling justifies it.

The four-site reference demonstrates one concrete property: changes in raw demand can preserve the feasible activation sets and add the same objective offset to every feasible trajectory. The exact activation optimum can then be reused under the fixed model assumptions. It does not establish that all changed telemetry is irrelevant, that raw inputs can be discarded, or that real-network latency or allocation witnesses are preserved. Threshold-crossing and varied-demand controls test this boundary.

RustedDuck owns the production data representation, mathematical execution and reusable state. FruitStack owns coordination and permission, not a duplicate codec, cache, database or production optimizer. A separate verifier and small exact reference are intentional test/safety boundaries. The production min-cost/witness operation and compatibility with existing compressed execution remain to be established through the private main-and-branch semantic audit. No second implementation is authorized merely to fill a conceptual box.

## 5. End-to-end energy argument

Keep three quantities distinct: controlled-infrastructure energy, decision-pipeline energy, and delivered service. Over the same measured interval, the total attributable energy is infrastructure operation plus decision processing plus relevant transfer/transition energy not already included in the other terms. Define non-overlapping accounting boundaries. For a service-equivalent paired run, net improvement equals conventional total minus candidate total. Include the cost of representation, metadata, cache construction/invalidation, verifier, action interface, actual transition and recovery. Do not count switching energy twice.

In the simulator, integrate calibrated or explicitly synthetic state-power and transition costs over time; label all modeled quantities. Measure actual host CPU time, wall-clock latency, peak live memory, bytes and storage separately; physical host joules require suitable instrumentation. Do not convert CPU time, operation counts or state count into invented joules. Lower offered demand is not improved efficiency at equivalent delivered work. Reject any energy claim achieved by dropping work, violating latency, omitting failed decisions, or moving cost outside the boundary.

The operator value hypothesis is fewer unnecessary active resources and less decision overhead, not merely faster SQL. In a bounded pilot, an economic estimate would multiply measured energy differences by a stated tariff, then include implementation, operation and control overhead. No assumed fleet size, electricity price, customer commitment or ROI is claimed.

## 6. Fair demonstration

Freeze the existing correctness workload and run the already prepared native checker against the current RustedDuck and DuckDB builds. It is a blocking prerequisite, not the final performance test.

Next evaluate a real closed-loop replay with a fixed service request trace and policy, a simulator with timed readiness and action acknowledgement, and the same original-domain verifier on every run. Compare:
1. always-on as a simple sanity reference, not the competitive baseline;
2. tuned reactive or forecast-aware conventional control, with equal forecasts, current state, service constraints and decision deadline;
3. conventional analytical database with appropriate compression, incremental reuse and competent optimization (DuckDB where suitable);
4. unmodified and then justified integrated RustedDuck paths;
5. offline exact oracle on tractable instances, labeled separately from online policies.

Separate the controller-policy comparison from the database-engine comparison: hold policy/solver semantics fixed when isolating execution costs, and hold the engine and information contract fixed when evaluating decision quality. Include cache miss, relevant update, invalidation, fault, stale telemetry and failed-action controls. No manual replacement of difficult input, no benchmark against intentionally inefficient baselines, no inferred speedup.

Demonstrate the operator flow visibly: load and policy; current resource status; proposed actions and why they are permitted; changed observation; reused versus recomputed work; independent verdict; simulated acknowledgement; service and resource metrics. Use a simple machine-readable trace and summary first, not an unrelated UI development project. Any actual live interface comes only after a shadow-mode read-only pilot and explicit operator approval.

## 7. Interfaces and deployment boundary

Observe via existing operator telemetry and inventory interfaces; expose a versioned decision request/response containing snapshot and policy identifiers, deadline, resource identity and action, validity horizon, objective and bound status, and verifier verdict. Map accepted actions to the operator's existing lifecycle/management interface; use a simulator adapter first. Separate the control-plane management interface from the workload data path. No assumption of direct access to Telekom networks or proprietary infrastructure.

ETSI MEC provides a useful architectural context for distributed edge computing and application management. The proposal is not an ETSI-conformance claim or a completed integration with a specific vendor. The mentor can identify applicable real telemetry fields and lifecycle interfaces without requiring a redesign of the database core.

## 8. Evidence and gaps

| Evidence | Status |
|---|---|
| Requirements, scope, public application outline | Drafted, updated to this architecture |
| Finite four-site capacity and objective model | Exact arithmetic reference under explicit assumptions |
| Candidate admission | 16 expected verdicts matched in auxiliary SQLite tests |
| Optimality certificate | 243 labels, 5,777 inequalities, 5 corrupted-certificate rejection controls checked |
| Scale regression | 26,001 paired observations, 66 result rows, exact auxiliary reference agreement |
| Native regression | Standalone Rust runner and SQL suites prepared; runner not compiled, native engines not executed in evaluation environment |
| Existing production mathematical capabilities | Source candidates identified, complete semantic and branch audit open |
| Closed loop and service/latency simulation | Defined here; not implemented or validated |
| Competitive benefit, physical energy, real network integration | Not established |

The existing 400-slot original trace optimum is 217095 Wh in its synthetic model; the revised demand trace's lower objective is not an efficiency saving. The offline optimum must not be used as evidence of superiority over a causal controller.

## 9. Delivery and stop gates

| Work package | Exit condition | Status |
|---|---|---|
| TC-01 Concept | One coherent use case, product, loop, energy boundary and evaluation | Revised working baseline |
| TC-02 Eligibility / IP | Owner review and written clarification as required before submission | Open |
| TC-03 Reuse audit | Canonical existing operations and uncovered contracts identified privately | Partial |
| TC-04 Reference correctness | Existing fixed and scale suites with original-domain checks | Auxiliary regression complete; native gate open |
| TC-05 Native baseline | Existing native builds run, outputs match, first failures documented | Blocked in current evaluation environment |
| TC-06 Closed-loop MVP | Native database candidate, versioned verifier, timed simulator and action acknowledgement | Open |
| TC-07 Comparative validation | Equivalent service, information and full-path measurement | Open |
| TC-08 Economic / integration case | Explicit deployable interfaces and evidence-based energy and cost case | Architecture defined, evidence open |
| TC-09 Application | Concise non-confidential outline, actual portal fields, eligibility and owner approval | Draft; not submitted |
| TC-10 Finalist delivery | Controlled demonstration, mentor-tailored requirements and approved disclosure | Conditional |

Immediate technical priority: execute NATIVE-INTEGRATION-TASK.md, resolve native failures using existing source and branches, and connect an actual candidate producer to the existing checker. Then build the smallest timed closed-loop simulator adapter needed to demonstrate real control behavior. Stop extending artificial fixtures without a specific failure or requirement. No CI, no paid cloud, no GPU requirement, no duplicate database or optimization implementation. New programming in Rust. Initial submission preparation may proceed independently of full MVP completion.

## 10. Competition and IP boundary

Official Energy-Adaptable Networks guidance explicitly includes workload placement, dynamic activation, resource consolidation and service-preserving adaptation; AI is not mandatory. Official first-stage deadline previously confirmed: 9 January 2027, 23:59 CET. The initial outline precedes the finalist development phase. Follow the actual portal and organizer rules; no claim of qualification.

The demonstration boundary is an owner-controlled executable and cleared synthetic inputs/aggregate outputs, not proprietary source handover. This is a proposed condition, not an organizer-approved exemption. Rules, existing IP, conditional licensing/first refusal, third-party rights, eligibility and final disclosure remain separate mandatory review gates. No submission or external communication authorized by this revision.

Official sources: https://t-challenge.com/ (focus reviewed 16 December 2026); https://t-challenge.com/rules/ ; https://www.etsi.org/technical-groups/mec/ (architectural context). 
Internal references: [Application](APPLICATION-DRAFT.md), [native integration](NATIVE-INTEGRATION-TASK.md), [readiness](SUBMISSION-READINESS.md), [V11](CONCEPT-V11.md), [V12](CONCEPT-V12.md), [native test runner](workloads/decision-equivalence-v1/NATIVE-CHECK.md), [scale validation](workloads/decision-equivalence-v1/SCALE-VALIDATION.md).

The selected service, control loop, accounting boundaries and pilot sequence are proposed engineering decisions, not organizer requirements or completed implementation. No private algorithms, source changes, CI, measured runtime, physical energy result or legal commitment in this revision.
