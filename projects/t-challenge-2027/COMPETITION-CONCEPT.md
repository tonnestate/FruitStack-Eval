# T Challenge 2027 — integrated solution concept V4 (owner review draft)

Date: 2026-12-16. Public non-confidential working concept. Revision replaces the earlier competition concept as the authoritative scope; historical V1–V12 and the validated reference workloads remain supporting evidence. Not an application or authorization to disclose.

## 1. Product and problem

**RustedDuck — Energy-Adaptive Edge Control through Mathematical Data Processing**

Primary track: Energy-Adaptable Networks. Direct fit: energy-proportional network and compute orchestration; energy-adaptable data centers and telco cloud. One contribution, not a second AI product or a generic database benchmark.

The operator needs an answer to a concrete operational question: which edge compute resources should remain ready, start, drain or enter a lower-power state now, while delivering the required service and surviving the designated failures? The answer must change as service demand, resource health, capacity, network eligibility or power conditions change. A controller that continually reconstructs the same decision problem can itself consume unnecessary CPU, memory, bandwidth and energy.

RustedDuck is the central authoritative data and mathematical processing engine. The proposed product reduces avoidable work in both the controlled infrastructure and its decision loop. FruitStack coordinates policy, independent safety verification and controlled execution. A mathematical database is not by itself a network controller; the controller is the operational demonstration of the database's value.

## 1.1 Complete focus-area coverage and scope boundary

The organizer welcomes proposals addressing one or more energy-adaptation capabilities. We select a single coherent contribution, not ten separate developments. The mapping below covers all ten published capability areas, paraphrased from the official focus page reviewed 16 December 2026.

| Capability area | Scope decision | Intended evidence |
|---|---|---|
| Demand-responsive resource use | Core | Same service workload under idle, rising, sustained high and falling demand; valid changes in readiness and placement |
| Lower idle and low-load energy | Core | Explicit low-power state and reserve floor; paired energy accounting including transitions |
| Cross-layer coordination | Bounded | Edge compute decisions respect regional ingress constraints; no RAN, transport configuration or core-network controller |
| Anticipation | Integration boundary | Forecasts may enter the same information contract, with uncertainty; no new forecasting engine required |
| Infrastructure-level intelligence | Bounded | Existing mathematical execution can reduce decision work; no new silicon, hardware or physical-layer research |
| Data-center power adaptation | Core at edge scale | Workload placement and compute activation; cooling and accelerator-specific behavior outside first model |
| Service preservation | Mandatory internal gate | Throughput, deadline compliance, protected failure cases, lost/rejected/pending work and recovery limitations |
| Existing network integration | Core design | Read-only telemetry, versioned intent, independently verified action and existing management adapter; operator control |
| Scale | Core evaluation | Existing scale reference, then measured resource and workload scaling; no extrapolated million-component claim |
| Quantified value | Core | Equivalent service, modeled infrastructure energy, measured decision cost and explicit TCO assumptions |

The primary area is network/compute orchestration and the closely related telco cloud use case. The official page separately identifies eight areas of particular interest: 1 and 6 are our direct targets; 5 and 7 are possible later application contexts (not deliverables); 2, 3, 4 and 8 remain outside this entry. The ten capability rows above are not eight additional projects or mandatory eligibility conditions. The organizer's success criterion is adaptive operation over changing demand, not merely a one-off efficiency percentage. Adaptive core, radio access, 6G signaling, new hardware and distributed AI training are not independent deliverables. Collaboration with existing systems is part of the design, not proof of multi-vendor deployment. The other competition tracks are outside this entry; structured intent and autonomous adaptation support the selected energy track without requiring a second AI contribution.

## 1.2 Historical reference and methodological position

[HISTORICAL-CONTRIBUTIONS.md](HISTORICAL-CONTRIBUTIONS.md) reviews the 12 finalists of 2026, the 2025 and 2024 award recipients and relevant public interviews. The 2026 Stanford approach is especially instructive: a database-supported relevance mechanism addresses redundant communications in a bounded setting. Daisytuner and Hiverge show that foundational execution and algorithmic technologies can be applied to telecom without becoming an entire network stack. CUBIG, zTouch and ValueGrid emphasize trust, intent and resilience. These are public descriptions, not access to private applications or evidence of our superiority.

The proposed method is to start from an existing core capability, formulate one explicit operator problem, define the mathematical and operational contracts, compare the complete result against the existing alternative, and show a reproducible live workflow. In this concept, RustedDuck is the core product; the initial edge-control service demonstrates it. The focus is not restricted to the toy fixture or a specific native implementation. The joint owner review may revise the use case or extend the architecture while retaining the official requirement mapping.

## 2. Concrete first deployment scenario

Use a regional multi-access edge computing (MEC) environment with several local and shared compute sites hosting a latency-sensitive, horizontally scalable stateless service. The initial service has an explicit per-instance capacity and response-time budget; work can be allocated to eligible sites. A CPU-executable synthetic service/load replay is sufficient for the first demonstration. AI inference is a relevant later service class, not a mandatory GPU, external model, or a claim that inference has been tested. RAN radio control, transport routing configuration and complete OSS/BSS replacement are out of scope.

The operator supplies structured service intent: permitted sites, minimum throughput, latency limit, availability and contingency requirements, minimum ready reserve, permitted resource transitions, cost priorities and operator overrides. Observed offered demand and any workload notice are time-versioned observations, not mutable policy fields; policy may instead prescribe a minimum service envelope. The edge management system provides observed service demand, health, available capacity, measured or calibrated power, transition readiness, and network eligibility/latency. The proposed controller returns an admissible capacity and placement plan, not an unrestricted command to power off hardware.

The existing four-site fixture (two local, two shared) is a deliberately simplified capacity and site-loss regression. It is not a real MEC deployment. Its one-hour steps, instantaneous transitions, pooled shared links and absence of latency distributions are unsuitable for demonstrating timed service guarantees. Extend that model only after the native correctness gate, with explicit latency, readiness, drain, boot and measured workload behavior rather than adding arbitrary larger toy cases.

## 2.1 Functional baseline and operator acceptance

The following sequence is the complete minimal operational story. It must use one actual database candidate path and the same policy and observation contracts throughout. It is an acceptance design, not a claim that the current simulator already supports all stages.

| Step | Given | Expected observable behavior |
|---|---|---|
| B01 Initialize | Valid resource inventory, current health, initial demand and policy | Consistent snapshot; missing or inconsistent required input produces UNKNOWN |
| B02 Low demand | Demand below currently ready capacity | Propose a permitted reduction or explain why reserve, service limits or transition cost prevent it |
| B03 Execute | Independently verified and currently authorized action | Drain and confirm sleep through simulated lifecycle; keep existing work accounted for |
| B04 Higher demand | New observation increases required service capacity | Recompute or explicitly retain a still-admissible action; start needed resources and wait for readiness |
| B05 Peak and idle | Required service approaches capacity, or becomes zero | Preserve feasible service at peak; at idle preserve only required standby/reserve and account for unavoidable energy |
| B06 Fault | Site or ingress link becomes unavailable | Invalidate stale proposals; reassess capacity; report actual deficit if no feasible allocation exists |
| B07 Repeat | New feedback from the previous action | Same path produces next action/no-change/unknown, with no fixture-injected production decision |
| B08 Evaluate | Candidate and reference receive identical offered workload and constraints | Compare service, modeled energy, utilization and measured processing costs; report limitations and negative results |

Readiness, drain and sleep are distinct. A start acknowledgement is not proof of serving capacity; the full loop must observe the resulting state. The supplied forecast, if any, is not future truth. A sufficiently large unexpected load spike or a simultaneous fault can exceed available capacity; such cases are measured and reported instead of hidden behind a safety claim.

## 2.2 Freeze the first complete operational acceptance case

Reuse the existing timed adapter's three-resource fixture parameters; this section specifies the missing end-to-end acceptance story, not a new simulator or executable fixture. It is intentionally smaller than the existing four-site, 400-slot static regression. Both have separate roles. The static workload tests mathematical data correctness; the timed case tests closed-loop behavior.

Synthetic parameters, taken from the existing batch checker test: three identical resources at distinct sites, one ingress region with one directed link to each site; two integer requests per resource and link per tick; one tick is one second; ingress delay two ticks, boot two ticks, drain at least one tick, minimum ready dwell one tick, minimum sleep dwell zero. Initial state is all READY at tick 0. State powers are SLEEPING 10 W, STARTING 80 W, READY 100 W, DRAINING 90 W, FAILED 0 W. No additional transport or transition energy is specified in this narrow model. No real network parameters or physical energy measurements are implied.

Acceptance policy: preserve two confirmed ready sites in the healthy low-load state, and be able to serve the declared batch after any one site or ingress-link outage known before admission. Batch completion deadline is arrival tick plus three. With capacity two per site, a two-request batch needs two eligible ready sites under single failure, and a four-request batch needs three. All eligible links must satisfy ingress capacity and latency. A failure during flight is a distinct adverse outcome, not covered by the pre-admission capacity proof. After a fault the degraded policy explicitly states whether another fault is protected; the normal single-fault guarantee must not silently become a promise to withstand a second concurrent fault. At zero demand the policy still requires standby capacity; zero is a valid observation, not missing data.

The replay exposes observations causally. At tick 6, both the conventional controller and candidate receive an identical, explicit notice that the four-request batch is due at tick 8. This is a declared workload notice for the test, not a perfect-forecast claim. A surprise without adequate boot lead time is an adverse case. The reference witness below is one feasible normal-operation trajectory, not a mandated output, optimality claim, or substitute for database-generated decisions.

| Tick | Observation / offered work | Illustrative permitted behavior |
|---|---|---|
| 0 | Three ready resources; initialize | Observe inventory and policy; retain safe state |
| 1 | Two requests arrive, due at 4 | Drain one resource after verified allocation; admit work to another eligible ready resource |
| 4 | Low batch completes; no pending work | Observe service result; independently recheck and authorize SLEEP for drained resource |
| 6 | Notice of four requests at tick 8 | Verify and authorize START; count starting capacity as zero |
| 8 | Four requests arrive, due at 11 | Confirm third resource READY first; admit four using a checked allocation |
| 11 | High batch completes; no offered work | Reassess, retain required two-site reserve, verify and authorize one drain |
| 12 | Drain dwell elapsed, no outstanding work | Fresh verification and authorization for sleep |
| 14 | End of declared observation interval | Report actual terminal state, work balance, energy and all decision results |

Expected service for the fault-free reference witness: six submitted, six completed within three ticks of their submission, zero rejected, expired, lost or pending. A candidate may choose other admissible actions; it must not be forced to reproduce this witness to pass correctness. No terminal-state equality is imposed in this simple horizon; terminal state must be reported and transition costs accounted for in longer comparisons.

For arithmetic orientation only: the illustrative state intervals consume 300 + 870 + 420 + 560 + 900 + 290 + 420 = 3,760 modeled J over 14 seconds; always-ready consumes 4,200 modeled J. The difference is 440 modeled J under the specified state powers. This is a hand-calculated feasibility example, not an executed result, an optimized decision, net physical energy saving, or competitive advantage. A conventional controller may do at least as well. F5 requires the actual fair comparison and full declared accounting.

Replay checks: every action comes from the actual database path; independently check the full request/constraint binding and actual outcome, not just the predicted count. At the same healthy snapshot evaluate normal and all single site/link fault witnesses; replay known pre-admission faults separately using their respective allocation, with explicit policy and matched inputs. Negative cases are stale policy/snapshot, infeasible capacity, too-late activation, unexpected demand, mid-flight loss and ambiguous acknowledgement. For the latter cases report actual loss or unresolved effect instead of promising no loss. The reference witness is a design/acceptance case only; no new tests are claimed executed or authorized before the existing native gate.

### Required gaps exposed by this concrete case

The existing test adapter already expresses start/dwell/queue/transport and verifies a proposed drain for one nonempty ingress batch. It cannot yet serve as a full controller: zero-demand/no-change, a general verified allocation without a drain, start and sleep admission, pre-admission fault replay, and feedback-driven database decisions are not established. These are precisely scoped missing paths for F2–F4, not a request for a new production optimizer or unrelated features. Implement only after the native prerequisite and reuse audit. The control contract and the foundation gate remain authoritative.

## 2.3 Minimum mathematical specification

This section states the public operational model only. Proprietary execution, representations, optimizer internals and unpublished proofs are outside the public concept.

Use a finite set of resources i, regions r, decision intervals t, and declared contingency cases f. Let y(i,t) indicate confirmed availability, c(i,t) be usable service capacity, d(r,t) be offered work, and x(r,i,t,f) be a proposed nonnegative allocation in an allowed contingency. In the static capacity slice, a feasible allocation obeys:

- For every region, time and contingency: sum over eligible resources of x(r,i,t,f) equals the required work d(r,t).
- For every resource, time and contingency: sum over regions of x(r,i,t,f) is at most c(i,t) times y(i,t); failed resources have zero usable capacity.
- For every ingress link, time and contingency: the sum of allocations using that link is at most its available capacity; disconnected paths carry no work.
- Capacity reserves, eligibility and permitted state transitions must satisfy the current service policy; starting resources cannot count as ready.
- In the timed model, admission, transit, queued work, actual completion and expiry are checked against the declared deadlines and transition schedule. A static feasible allocation is not sufficient to certify timed service.

For an interval of duration dt seconds, define modeled infrastructure energy in joules as the sum of power P(i,state,t) times dt, plus separately specified transition and transport energy only when not already included in P. Minimize the declared energy objective over admissible actions, subject to service and resilience constraints; no weighted energy penalty may buy permission to violate hard constraints. Where demand is impossible, the result must be INFEASIBLE or UNKNOWN with an explicit reason, not a falsely feasible optimum. A feasible but unproven optimal result is labeled FEASIBLE, with an objective and bound status if available.

Decision statuses are independent of execution statuses. In particular, OPTIMAL requires a valid optimality proof in the declared finite model; FEASIBLE requires an admissible witness; INFEASIBLE requires proof rather than an exhausted time budget; UNKNOWN records missing evidence, unsupported input or a deadline without a proof. A NO_CHANGE action can be valid if its constraints are checked. Distinct authorization and observed outcome records are required after computation.

The existing four-site finite reference gives exact baseline objectives and an independently checked bound. The generic mathematical capability inventory and current source audit identify potential implementation paths; they do not prove that the deployed database can solve the entire operational model. Start with the existing finite model and bounded batch, using the existing database operations where verified. Extend beyond it only when a foundation requirement cannot otherwise be met.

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

## 3.1 Information contract and failure handling

| Record | Essential contents | Acceptance condition |
|---|---|---|
| Inventory | Stable resource/site IDs, capacities, permitted lifecycle operations, connectivity, time and power units | Valid domains and unambiguous ownership |
| Service intent | Version, required service, deadline, reserve, fault set, eligible resources, approved action types | Explicit hard constraints; no invented defaults |
| Observation | Immutable logical snapshot identity, measurement time, demand, health, confirmed state, queue/transit status, link status | Consistent, fresh and complete for the requested decision |
| Candidate | Request identity, exact snapshot/policy versions, target and action, allocation witness, objective/bound status, valid-until | Independently checkable; explicit unsupported/no-change/infeasible status |
| Verification | Candidate binding, original-model verdict, constraint evidence, reason and freshness | Never grant authority merely because the objective is small |
| Effect and feedback | Existing authority reference, stable effect identity, expected state, dispatch/ack status, actual observed state and service counters | Reconcile uncertainty; no duplicate external effect by assumption |

Use CONTROL-LOOP-CONTRACT.md as the detailed boundary. Reject invalid input before execution. If an observation expires, policy changes, a candidate fails verification, a deadline is exceeded or acknowledgement is ambiguous, block removal, reconcile current state and return a reason. Escalate when protected service is no longer feasible. Do not retry unknown external outcomes blindly. Manual operator authority and permitted recovery remain distinct from computational feasibility. The initial local simulation has no live-network privileges; the existing production authority and execution boundary must be reused for a later deployment.

## 4. Mathematical advantage and its limits

The research hypothesis is that the same logical decision need not require the same amount of representation, intermediate computation or recomputation.

* Reuse existing mathematical storage/representation and direct analytical processing to avoid unnecessary expansion.
* Use proven task-specific equivalence or admissible bounds to eliminate irrelevant constraint and objective work.
* Preserve coupling and multiplicities when factorizing intermediate computation; do not assume that counting or summation kernels solve minimum-cost decisions.
* Reuse prior artifacts only when all relevant dependencies, policies, costs, topology and snapshot validity are established. Refresh original-domain allocation evidence after changed observations.
* Use existing native residual execution for necessary work, including any verified vectorization or machine-code kernels, only where profiling justifies it.

The four-site reference demonstrates one concrete property: changes in raw demand can preserve the feasible activation sets and add the same objective offset to every feasible trajectory. The exact activation optimum can then be reused under the fixed model assumptions. It does not establish that all changed telemetry is irrelevant, that raw inputs can be discarded, or that real-network latency or allocation witnesses are preserved. Threshold-crossing and varied-demand controls test this boundary.

RustedDuck owns the production data representation, mathematical execution and reusable state. FruitStack owns coordination and permission, not a duplicate codec, cache, database or production optimizer. A separate verifier and small exact reference are intentional test/safety boundaries. The production min-cost/witness operation and compatibility with existing compressed execution remain to be established through the private main-and-branch semantic audit. No second implementation is authorized merely to fill a conceptual box.

## 4.1 Unified mathematical data-to-decision method

Three connected questions organize the existing research, rather than introducing independent technology projects. First, what data and intermediate state must be represented to answer the operator's question correctly? Second, when can equivalent or bounded representations avoid repeated work while preserving feasible decisions and objective ordering? Third, what original-domain evidence certifies the returned decision and what changes invalidate it? A database-centered design makes these questions part of the same logical computation path.

Existing public research references V1–V12 and the private implementation candidates are retained. The mathematical method families include admissible representation reduction, dependency-aware reuse, exact factorization where semantics permit, admissible bounds, and native residual execution. A private audit must identify each actual operator and its call site before applying it. Counting or summation operations do not automatically provide minimization or a witness. Any newly proposed method must state domain, input, output, assumptions, preserved invariant, invalidation condition, verification method and end-to-end measurement. No private algorithm, source or unpublished proof is disclosed here.

For a fixed policy and relevant dependencies, let a decision problem have feasible set F and objective c. If a changed observation preserves F and changes c by the same additive constant on F, all minimizers are preserved. The finite reference illustrates this sufficient condition. The production hypothesis is to exploit such proven relationships without losing traceability, not to assume every changed input is irrelevant. Reconstruct or reverify affected witnesses, charge the equivalence check and storage overhead, and return UNKNOWN when assumptions cannot be established. Compare against conventional incremental processing and a competent same-information controller. This separates mathematical correctness, system efficiency and commercial impact.

## 5. End-to-end energy argument

Keep three quantities distinct: controlled-infrastructure energy, decision-pipeline energy, and delivered service. Over the same measured interval, the total attributable energy is infrastructure operation plus decision processing plus relevant transfer/transition energy not already included in the other terms. Define non-overlapping accounting boundaries. For a service-equivalent paired run, net improvement equals conventional total minus candidate total. Include the cost of representation, metadata, cache construction/invalidation, verifier, action interface, actual transition and recovery. Do not count switching energy twice.

In the simulator, integrate calibrated or explicitly synthetic state-power and transition costs over time; label all modeled quantities. Measure actual host CPU time, wall-clock latency, peak live memory, bytes and storage separately; physical host joules require suitable instrumentation. Do not convert CPU time, operation counts or state count into invented joules. Lower offered demand is not improved efficiency at equivalent delivered work. Reject any energy claim achieved by dropping work, violating latency, omitting failed decisions, or moving cost outside the boundary.

The operator value hypothesis is fewer unnecessary active resources and less decision overhead, not merely faster SQL. In a bounded pilot, an economic estimate would multiply measured energy differences by a stated tariff, then include implementation, operation and control overhead. No assumed fleet size, electricity price, customer commitment or ROI is claimed.

## 5.1 Operator and economic acceptance

For the fixed replay interval report offered, completed, rejected, expired, lost and pending requests, completion-latency distribution (or explicitly limited available statistics), throughput, and availability/contingency outcomes. Completion-only latency must never hide unsuccessful work. Compare all outcomes at identical demand and policy. Report ready capacity, actual utilized capacity, time in each state, activation/drain counts and unavailable intervals. Power at zero offered load may remain nonzero due to reserve, management and other unavoidable overhead; the aim is reducing avoidable idle draw, not promising literal zero watts.

For a matched service experiment define:

- E_base and E_candidate: infrastructure model energy over the identical interval.
- C_base and C_candidate: measured decision processing resource metrics; do not express them in energy units unless directly measured or calibrated.
- Modeled energy difference: E_base minus E_candidate, and relative difference only when E_base is positive.
- Net physical energy difference: report only when the complete relevant energy boundary can be measured or defensibly calibrated.
- Economic assessment: annual energy difference in kWh times the actual tariff, plus attributable capacity/operations savings where evidenced, minus integration, maintenance, control overhead and any extra hardware or licensing costs. Distinguish recurring from one-time costs and avoid double counting.

A future tariff and annual duty cycle must be explicit scenario inputs. The first demonstrator does not justify a commercial savings figure or guaranteed ROI. Report absolute values and negative results as well as ratios. Service-equivalence failure invalidates a claimed energy improvement. A commercially meaningful adoption decision requires operator-confirmed cost and performance thresholds, which are not yet available.

## 6. Fair demonstration

Freeze the existing correctness workload and run the already prepared native checker against the current RustedDuck and DuckDB builds. It is a blocking prerequisite, not the final performance test.

Next evaluate a real closed-loop replay with a fixed service request trace and policy, a simulator with timed readiness and action acknowledgement, and the same original-domain verifier on every run. Compare:
1. always-on as a simple sanity reference, not the competitive baseline;
2. tuned reactive or forecast-aware conventional control, with equal forecasts, current state, service constraints and decision deadline;
3. conventional analytical database with appropriate compression, incremental reuse and competent optimization (DuckDB where suitable);
4. unmodified and then justified integrated RustedDuck paths;
5. offline exact oracle on tractable instances, labeled separately from online policies.

Separate the controller-policy comparison from the database-engine comparison: hold policy/solver semantics fixed when isolating execution costs, and hold the engine and information contract fixed when evaluating decision quality. Include cache miss, relevant update, invalidation, fault, stale telemetry and failed-action controls. No manual replacement of difficult input, no benchmark against intentionally inefficient baselines, no inferred speedup.

Demonstrate the operator flow visibly: load and policy; current resource status; proposed actions and why they are permitted; changed observation; reused versus recomputed work; independent verdict; simulated acknowledgement; service and resource metrics. Use a versioned machine-readable trace as the authoritative evidence and n8n as the proposed visual presentation and workflow integration layer. The visual workflow must consume actual engine and verifier outputs rather than fabricated values or precomputed decision screenshots. Any actual live interface comes only after a shadow-mode read-only pilot and explicit operator approval.

## 7. Interfaces and deployment boundary

Observe via existing operator telemetry and inventory interfaces; expose a versioned decision request/response containing snapshot and policy identifiers, deadline, resource identity and action, validity horizon, objective and bound status, and verifier verdict. Map accepted actions to the operator's existing lifecycle/management interface; use a simulator adapter first. Separate the control-plane management interface from the workload data path. No assumption of direct access to Telekom networks or proprietary infrastructure.

ETSI MEC provides a useful architectural context for distributed edge computing and application management. The proposal is not an ETSI-conformance claim or a completed integration with a specific vendor. The mentor can identify applicable real telemetry fields and lifecycle interfaces without requiring a redesign of the database core.

## 7.1 Minimal deployment and operational ownership

The foundation runs locally using a native RustedDuck build, a deterministic test adapter, independent verification and the existing controlled execution boundaries. All new programming is Rust. No GPU, paid cloud, second production database or additional orchestration framework is required. The initial acceptance artifacts are reproducible inputs, versioned engine/adapter build, invocation instructions, machine-readable result trace, verifier outcomes and measured comparison. The existing public SQL/SQLite references are an auxiliary correctness baseline, not the production backend.

The deployment progression is local replay, then an operator-approved read-only shadow assessment, then a bounded action pilot only after explicit authorization and reconciliation mechanisms are validated. Shadow comparison uses real observations only with permission and cleared data handling. No public release of private source, operational telemetry, credentials, or operator-confidential information. Real interfaces, metrics, power measurements, resource granularity and acceptable latency are agreed with the operator; no specific vendor compatibility or conformity is asserted. Data-plane traffic remains with the operator's service infrastructure.

## 7.2 Proposed n8n presentation and workflow integration

Owner direction: n8n is the future visible workflow interface. RustedDuck remains the mathematical data/decision engine. FruitStack retains the existing permission, effect and reconciliation responsibility. n8n is not a competing scheduler, decision authority, mathematical verifier or new analytical storage system. Its own application metadata/execution persistence is infrastructure for the UI, not a second source of operational truth. Do not attempt to replace n8n's supported internal storage with RustedDuck without evidence and a separate approved requirement.

| Visible workflow stage | What the operator/jury sees | Source of truth |
|---|---|---|
| Trigger / observe | Scenario, timestamp, current demand and resource status | Approved replay or telemetry adapter |
| Define intent | Service policy, permitted actions, protection and deadline | Versioned operator policy |
| Request mathematical decision | Native request identity and snapshot, computed/reused work, objective and bound status | RustedDuck |
| Independent verification | Feasible/rejected/unknown, original constraints and reason codes | Independent checker |
| Admission | Permitted or denied effect, exact binding, pending/expiry state | FruitStack authority boundary |
| Simulate / observe | Actual start/drain/readiness, fault or unresolved acknowledgement | Simulator and recorded feedback |
| Compare / report | Matched reference and candidate service, modeled energy, processing costs, evidence limitations | Versioned evaluation trace |

Use normal n8n nodes and an existing authenticated local API where supported; HTTP Request is an established generic integration mechanism. No custom JavaScript/TypeScript node or additional implementation is necessary to specify this interface. Any missing application backend functionality is Rust and must first be audited against existing implementations. Keep the core usable without n8n. The exact deployed API, workflow schema, credentials, data-retention and version compatibility are open validation points; no endpoint is claimed to exist solely because it appears in this architecture. The proposed n8n demonstration is local, owner-controlled, with synthetic or expressly cleared data. Default to read-only evidence and separately authorized simulated actions. n8n retries never bypass the backend's version and idempotency/reconciliation checks. Do not send sensitive telemetry, secrets or proprietary mathematics to external services.

The first live presentation should expose the same causal low-load → higher demand → low-load sequence and a fault/stale case. A viewer can follow the decision and its reason from visible workflow inputs through the native result to actual simulated feedback, then compare both controller and database evidence. If a step is blocked, show its reason. Execution history is a presentation aid, not the independent proof or production ledger. The owner can later change the visual layout and orchestration without changing the mathematical acceptance contracts.

Licensing gate: n8n's source-available Sustainable Use License restricts use, and its commercial/embedding terms require separate review. Check the precise installed edition and use case before operating even the competition demonstration; do not assume commercial redistribution, hosting for customers, embedding or externally accessible editors are covered by a free self-hosted installation. No paid cloud or commercial license purchase authorized. A local owner-operated presentation is the proposed scope, subject to licensing confirmation. References: [n8n docs](https://docs.n8n.io/), [official license](https://github.com/n8n-io/n8n/blob/master/LICENSE.md), [license help](https://support.n8n.io/article/can-i-use-your-license-for-my-use-case). No n8n deployment or integration is claimed.

## 8. Evidence and gaps

| Evidence | Status |
|---|---|
| Requirements, scope, public application outline | Drafted, updated to this architecture |
| Finite four-site capacity and objective model | Exact arithmetic reference under explicit assumptions |
| Candidate admission | 16 expected verdicts matched in auxiliary SQLite tests |
| Optimality certificate | 243 labels, 5,777 inequalities, 5 corrupted-certificate rejection controls checked |
| Scale regression | 26,001 paired observations, 66 result rows, exact auxiliary reference agreement |
| Native regression | Standalone Rust runner and SQL suites prepared; parser compatibility corrections for CTE placement and literal negative controls committed; runner not compiled, native engines not executed in evaluation environment |
| Existing production mathematical capabilities | Source candidates identified, complete semantic and branch audit open |
| Closed loop and service/latency simulation | Test-only Rust lifecycle, ingress, latency/accounting, bounded independent witness checker, freshness-bound drain and verified normal-batch dispatch implemented in source; 23 specified tests uncompiled and unexecuted; no native database candidate or production authority integration |
| Competitive benefit, physical energy, real network integration | Not established |

The existing 400-slot original trace optimum is 217095 Wh in its synthetic model; the revised demand trace's lower objective is not an efficiency saving. The offline optimum must not be used as evidence of superiority over a causal controller.

## 8.1 Foundation acceptance and evidence traceability

The acceptance register in REQUIREMENTS.md is authoritative. Each gate must have a concrete artifact and an observed result. A written concept, fixture source or manually calculated expectation cannot substitute for execution evidence.

| Gate | Requirements covered | Acceptance artifact and test | Status |
|---|---|---|---|
| F0 Build | Technical reproducibility | Compile and execute existing native runner and timed tests; record toolchain, versions and first error | Blocked in current evaluation environment |
| F1 Data | E-01, E-02, E-04 | Native engines reproduce frozen fixed, candidate, bound and scale output; same expectations as auxiliary SQL | SQLite reference evidence documented; native open |
| F2 Decision | A-01, E-01 | Database-derived action/witness, explicit feasible/no-change and impossible/unknown outcomes | Open; reuse audit partial |
| F3 Verification | E-02 | Independent original-model checks for actual candidate; stale, bad cost, infeasible and malformed negative controls | Static auxiliary checks documented; native candidate and timed integration open |
| F4 Feedback | A-02, E-01, E-02, E-04 | Trace showing B01–B07, fresh verification, authorized simulated action, readiness/outcome feedback and next actual decision | Test adapter source available; integrated run open |
| F5 Benefit | E-03, E-04 | B08 matched comparison with service, energy, processing, utilization and scaling evidence, plus transparent cost assumptions | Synthetic references available; native comparative measurement open |

C-01 through C-04 and I-01 remain the separate submission and rights gates. The first application can describe the development plan without claiming that F0–F5 have passed. Final-stage readiness requires the demonstrated result and the organizer's agreed presentation conditions.

## 8.2 Principal risks and closure

| Risk | Required mitigation or stop condition |
|---|---|
| No native toolchain in evaluation environment | Execute existing acceptance task on a developer environment; record real results; never relabel SQLite as native |
| Candidate operation is absent or not compatible | Semantic audit of main and relevant branches before new code; identify exact uncovered contract; no parallel optimizer by default |
| Compression or incremental work changes decisions | Original-domain witness and relevant invalidation tests; stop unsupported fast path, retain correct semantics |
| Delayed startup or fault causes service deficit | Explicit readiness, capacity reserve and observed outcomes; block unsafe removal and report infeasibility |
| Energy or performance advantage disappears | Same-information full-path comparison; disclose negative result, remove unsupported advantage claim |
| Scale/legacy integration uncertain | Measure existing bounded workload and interface limits; no unmeasured extrapolation |
| Rights or confidentiality conflict | Resolve submission/black-box demonstration conditions and owner approval; no unauthorized disclosure |

The consolidated [GAP-ANALYSIS.md](GAP-ANALYSIS.md) names the remaining P0 submission blockers, P1 qualification/design evidence, P2 development gates and conditional finalist obligations. The proposed n8n integration and historical comparison close design/documentation gaps only. Read them together at the owner review.

## 9. Delivery and stop gates

| Work package | Exit condition | Status |
|---|---|---|
| TC-01 Concept | One coherent use case, product, loop, energy boundary and evaluation | Complete bounded technical design for the initial proposal; native implementation and operator confirmation remain separate |
| TC-02 Eligibility / IP | Owner review and written clarification as required before submission | Open |
| TC-03 Reuse audit | Canonical existing operations and uncovered contracts identified privately | Partial |
| TC-04 Reference correctness | Existing fixed and scale suites with original-domain checks | Auxiliary regression complete; native gate open |
| TC-05 Native baseline | Existing native builds run, outputs match, first failures documented | Blocked in current evaluation environment |
| TC-06 Closed-loop MVP | Native database candidate, versioned verifier, timed simulator and action acknowledgement | Open |
| TC-07 Comparative validation | Equivalent service, information and full-path measurement | Open |
| TC-08 Economic / integration case | Explicit deployable interfaces and evidence-based energy and cost case | Architecture defined, evidence open |
| TC-09 Application | Concise non-confidential outline, actual portal fields, eligibility and owner approval | Draft; not submitted |
| TC-10 Finalist delivery | Controlled demonstration, mentor-tailored requirements and approved disclosure | Conditional |

Immediate technical priority: execute NATIVE-INTEGRATION-TASK.md, resolve native failures using existing source and branches, and connect an actual candidate producer to the existing checker. Then connect the existing smallest timed test adapter to the actual database candidate, independent checker and controlled effect interface; complete only uncovered mandatory behaviors. Stop extending artificial fixtures without a specific failure or requirement. No CI, no paid cloud, no GPU requirement, no duplicate database or optimization implementation. New programming in Rust. Initial submission preparation may proceed independently of full MVP completion.

## 10. Competition and IP boundary

Official Energy-Adaptable Networks guidance explicitly includes workload placement, dynamic activation, resource consolidation and service-preserving adaptation; AI is not mandatory. Official first-stage deadline previously confirmed: 9 January 2027, 23:59 CET. The initial outline precedes the finalist development phase. Follow the actual portal and organizer rules; no claim of qualification.

The demonstration boundary is an owner-controlled executable and cleared synthetic inputs/aggregate outputs, not proprietary source handover. This is a proposed condition, not an organizer-approved exemption. Rules, existing IP, conditional licensing/first refusal, third-party rights, eligibility and final disclosure remain separate mandatory review gates. No submission or external communication authorized by this revision.

Official sources: https://t-challenge.com/ (focus reviewed 16 December 2026); https://t-challenge.com/rules/ ; https://www.etsi.org/technical-groups/mec/ (architectural context). 
Internal references: [Application](APPLICATION-DRAFT.md), [native integration](NATIVE-INTEGRATION-TASK.md), [readiness](SUBMISSION-READINESS.md), [V11](CONCEPT-V11.md), [V12](CONCEPT-V12.md), [native test runner](workloads/decision-equivalence-v1/NATIVE-CHECK.md), [scale validation](workloads/decision-equivalence-v1/SCALE-VALIDATION.md).

The selected service, single-contingency first model, scope mapping, functional sequence B01–B08, hard-constraint objective, accounting boundaries and pilot sequence are proposed engineering decisions, not additional organizer requirements or completed implementation. The scope is conceptually covered by a concrete acceptance case and mapped requirements; technical acceptance, actual application fields, organizer-approved disclosure conditions and real deployment parameters are still open. SQLite is the documented auxiliary reference engine. No new test execution, private algorithm disclosure, code changes, CI, measured runtime, physical energy result or legal commitment in this revision.

V4 review status: proposed presentation layer, historical method synthesis and priority closure plan are ready for joint owner review. Technical choices remain changeable. Native benefits, concrete operator parameters, n8n license/compatibility, applicant declarations and official IP/portal clearance are open. No new implementation, native or SQLite execution, disclosure of private methods, or submission in this revision.
