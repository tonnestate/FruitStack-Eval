# Concept V8 — FruitStack: Energy-Adaptive Telco Edge

Date: 2026-12-16 | Status: incremental decision-computation and exact reuse draft for scope review | Public, non-confidential evaluation outline

## 1. Executive summary

Evaluate a software control plane for energy-adaptive telecom edge computing. The target is to deliver a defined connectivity and compute service with the least necessary active capacity, while maintaining service-level requirements and responding to failures. The same demonstrator addresses adaptive energy consumption and autonomous network operations; no complete telecom network is required for the proposed evaluation.

Primary competition fit: Energy-Adaptable Networks (energy-proportional orchestration). Secondary fit: AI-Native & Resilient Networks (intent-driven infrastructure). The first is the proposed submission focus, not a confirmed organizer decision.

## 2. Problem and hypothesis

Peak-provisioned resources can consume power during low-load periods. Simple load thresholds can react too late, oscillate, or neglect dependencies and resilience. Hypothesis: an adaptive controller can reduce total energy compared with competent conventional controllers at equivalent service quality by coordinating resource placement, capacity changes and service constraints. This is a hypothesis, not a claimed result or a claim of novelty.

## 3. Concrete use case

A telecom edge cluster serves regional latency-sensitive application requests and general compute traffic. Workload varies over the day, then a burst and a node failure occur. The operator specifies service constraints rather than machine-level commands. The controller proposes capacity and workload-placement changes, validates feasibility, applies only authorized changes in an isolated test environment, observes the outcome and re-evaluates when conditions change.

## 4. Functional scope and boundaries

| Function | V1 scope | Requirement |
|---|---|---|
| Input | Structured service intent, resource inventory, load and health telemetry | A-01, E-01 |
| Planning | Select active resources and eligible workload placements | E-01 |
| Safety | Enforce service constraints, capacity and reserve; reject unsafe actions | A-02, E-02 |
| Execution | Apply changes to simulated infrastructure only; retain safe fallback | A-02 |
| Evidence | Record decisions, outcomes, energy and service metrics | E-03 |
| Integration | Document boundary interfaces to future network/cloud adapters | E-04 |
| IP | Black-box output and non-confidential evaluation only | I-01 |

Out of scope: live Telekom infrastructure changes, radio hardware or signaling design, training a foundation model, full OSS/BSS replacement, production readiness, and claims of complete Level-5 autonomy.

## 5. Role of AI and mathematics

AI may translate operator goals, interpret telemetry, or propose actions. An independent deterministic constraint check must not rely on the AI's assertion that an action is safe. Structured intent is sufficient for the initial experiment; an AI-enabled path will be evaluated against the same test protocol, including an ablation without AI. AI is justified only if it improves measurable outcomes relative to conventional control when its overhead is included.

Public mathematical specification: minimize cumulative infrastructure plus controller energy, including transition overhead, subject to service demand, capacity, latency, availability and recovery requirements. An infeasible state must be reported rather than silently relaxing constraints. This is a standard constrained-control objective, not disclosure of a proprietary algorithm.

## 6. Proposed MVP

A local, reproducible closed-loop demonstration with a synthetic edge-cluster workload and a simulator that models capacity, idle and active power, activation delay, transition cost and failures. Candidate implementation in Rust, reusing existing verified components where possible. No mandatory GPU or paid cloud.

The demonstrator receives a workload trace and service policy; returns resource states, accepted/rejected decisions, delivered service, and energy accounting. A CLI and machine-readable results are sufficient for internal evaluation. An external demonstration format requires organizer confirmation.

## 7. Experimental design

Use identical workloads, hardware/power assumptions, initial state and service constraints across:
- B0: always-on provisioned capacity (reference, not the sole competitor).
- B1: threshold-based reactive autoscaling with hysteresis and reserve.
- B2: conventional forecast-aware or constrained scheduler with comparable information and computation budget.
- C: candidate adaptive controller, plus an AI-disabled ablation.
- O: exact or exhaustive reference for small instances where feasible, to quantify the optimality gap.

Scenarios: idle/low load, gradual increase and decrease, abrupt burst, sustained peak, single-node outage, delayed or invalid telemetry, conflicting or infeasible intents. Compare identical seeded traces; include held-out traces and sensitivity to startup delay, idle power and forecast error. Simulator outputs must be labeled modeled, not measured hardware energy. Where feasible, separately measure local controller execution overhead; without calibrated hardware data no physical network savings claim is permitted.

| Metric | Proposed acceptance rule (internal) |
|---|---|
| Total modeled energy (J) | Lower than a tuned competent baseline on relevant workloads, with uncertainty reported |
| Energy per completed request (J/request) | Compare at equivalent service delivery |
| SLA violations, throughput and p95/p99 latency | Respect predeclared service constraints; report all violations, even on infeasible traces |
| Unsafe accepted actions | Zero in the specified test set; not a universal proof |
| Recovery time (s), rejected actions | Report by failure and overload scenario |
| Control overhead, decision time, switching count | Include in comparative results |
| Scalability and cost | Runtime/memory scaling; conditional cost estimate with documented assumptions |

Do not choose numerical savings targets before calibrating the baseline. A negative result is an admissible evaluation outcome. Stop or revise the scope if there is no robust advantage over a competent baseline.

## 8. Proposed reuse and verification

FruitStack is a candidate for policy, orchestration, validation and audit functions; RustedDuck is a candidate for telemetry and analytical computation. These are intended responsibilities only. Repository/branch inventory and executable capability checks must precede architecture decisions. No claim that a component is complete, faster, safer or already integrated is made here. Keep proprietary implementation details and unpublished inventions outside this public repository.

## 9. Integration and commercial relevance

Potential deployment boundary: read-only resource and service telemetry input, policy input, proposed actions, authorized execution adapters and auditable results. Real integration requires operator-approved interfaces, authorization and operational safety assessment. Shadow-mode evaluation precedes any live control. The intended benefit is lower electricity and capacity operating cost at equivalent service quality; a business case must include controller overhead, integration, and operational costs. No confirmed Telekom customer or procurement commitment.

## 10. Deliverables and gates

Initial application: concise non-confidential problem, innovation hypothesis, validation plan and expected operator benefit; deadline 2027-01-09 23:59 CET. If selected: demonstrable tailored result, reproducible evidence, integration outline, mentor collaboration and final pitch. Proposed internal MVP is stricter than the general eligibility clause, which also allows a tangible design or concept.

G1: confirm eligibility (including contractor/affiliate and third-party rights), submission and final demonstration requirements, and IP terms in writing.
G2: assess existing capabilities and comparable techniques; confirm scope and distinct research contribution.
G3: freeze test protocol, baseline, service constraints and budget.
G4: obtain explicit application approval before submission.
G5: if selected and approved, implement missing capabilities and execute validation.

No code handover, repository invitation, licensing commitment or external submission authorized by this document. The public rules permit similar idea development and contain conditional licensing/first-refusal provisions; a black-box-only arrangement has not been approved by the organizer.

## 11. Sources and traceability

- Official focus areas: https://t-challenge.com/
- Official rules (Scope, Eligibility, Application Content, Right of Use, evaluation criteria): https://t-challenge.com/rules/
- Official launch announcement (2026-10-15): https://t-challenge.com/t-challenge-2027-applications-now-open/
- Internal register: [REQUIREMENTS.md](REQUIREMENTS.md), [DELIVERABLES.md](DELIVERABLES.md), [IP-PROTECTION.md](IP-PROTECTION.md), [GAP-ANALYSIS.md](GAP-ANALYSIS.md), [PROJECT-PLAN.md](PROJECT-PLAN.md).

Open: technical differentiation and prior-art review; baseline and data availability; exact MVP and demo conditions; legal and IP clearance; scope approval. No implementation or CI changes.

## 12. Prior art and novelty gate

Energy-aware scheduling is an established field. Neither resource consolidation, predictive sleep scheduling, nor AI-assisted orchestration alone constitutes a defensible novelty claim.

| Reference | Existing capability | Consequence for evaluation |
|---|---|---|
| O-RAN Alliance, Potential Energy Savings Features in O-RAN (2025) | O-Cloud workload management, radio power modes, intelligent control | Compare against capable conventional orchestration, not only always-on infrastructure |
| ITU-T L.1390 (2022) | RAN energy-saving technologies and deployment principles | Distinguish edge computing from radio energy management |
| A development and validation framework for AI/ML-driven rApps in open RAN (2026), DOI 10.1186/s13638-026-02601-0 | Executable energy-saving control and auditable interface interactions | Require closed-loop evidence, not merely an AI prediction score |
| Intelligent Load-Aware gNB Optimization for Energy Saving in 5G via NWDAF-Orchestrated Agent Framework (2026), DOI 10.1016/j.jnca.2026.104482 | Multi-agent, feasibility-aware RAN control | Multi-agent design and feasibility checks alone do not establish novelty |

The research question is whether an existing, independently checked decision engine can provide measurable net benefit over strong baselines under changing demand, failure and compute-budget constraints. The answer is unknown. A distinct proprietary contribution must be assessed privately before public disclosure.

References:
- https://www.o-ran.org/o-ran-resources/potential-energy-savings-features-in-o-ran
- https://www.itu.int/epublications/publication/itu-t-l-1390-2022-08-energy-saving-technologies-and-best-practices-for-5g-radio-access-network-ran-equipment
- https://doi.org/10.1186/s13638-026-02601-0
- https://doi.org/10.1016/j.jnca.2026.104482

## 13. Public experimental model (standard formulation)

Discrete time slots of length dt seconds. For resource i and slot t, let a[i,t] be 1 only when the node is healthy and ready; q[i,k,t] be completed work rate of class k (requests/s); C[i] be available capacity; w[k] be resource cost per request; D[k,t] be arrivals per second. States: OFF, STARTING, READY, FAILED; model transition durations and energy explicitly. A starting node cannot serve requests.

Capacity constraint: sum_k w[k] * q[i,k,t] <= C[i] * a[i,t].
Work conservation per class: previous backlog + arrivals = completed requests + new backlog + explicit drops, in requests. Never count dropped or late work as a saving. Model request deadlines with age cohorts or event timestamps, not only a utilization proxy.

For each slot, account for E = dt * sum_i P[i,state,utilization] + E_transition + E_migration + E_controller, all in joules. Transition or migration terms count only energy not already included in state power; avoid double counting. If network transport is modeled, include its marginal energy in all methods consistently.

Reserve feasibility: in normal conditions, for each stipulated single failure f, eligible remaining ready capacity must support the protected demand bound, subject to location and compatibility constraints. Aggregate capacity alone is necessary but not sufficient with heterogeneous placement. At peak load or when the declared fault set cannot be tolerated, report infeasibility and use a defined best-effort safe policy rather than claiming guaranteed SLA compliance.

Online decisions may use only observations available at decision time. Offline optimization sees the full trace and is a lower-bound/reference comparison, not a deployable competitor. Use a standard mixed-integer or enumeration reference on small instances; do not disclose the candidate's internal solving algorithm.

## 14. Analytical sanity check (illustrative, not measured)

Four identical nodes; each has 100 requests/s capacity, active power P(u)=100+100u watts and sleep power 10 W. Offered load 100 requests/s for one hour, balanced across ready nodes, with a policy requiring tolerance of one node failure in the simplified capacity-only model.

Always-on: four nodes at 25% utilization, total 500 W, 0.500 kWh.
Consolidated: two nodes at 50% utilization, two sleeping, total 320 W, 0.320 kWh.
Gross illustrative saving: 180 W, 0.180 kWh or 36% during this fixed low-load interval.
After a single ready node fails, remaining capacity is exactly 100 requests/s; this does not prove latency compliance, failover timing or additional reserve. If service requires headroom, two nodes may be inadmissible. The calculation excludes control and switching energy and assumes stable load and instantaneous redistribution. It demonstrates only an arithmetic opportunity against the always-on reference.

If combined incremental transition and control energy is 2,000 J, the constant-power break-even duration is 2000/180 = 11.11 seconds, ignoring startup delay and migration effects. A real decision must satisfy the service constraints over that interval and account for dynamic overhead. No claim of 36% savings against a tuned autoscaler or any physical network.

## 15. Test fixtures and independent verification

Proposed deterministic fixtures (synthetic parameters, not Telekom operational data):
- F01: stable low demand, check minimum feasible capacity and arithmetic accounting.
- F02: rising demand with nonzero boot delay, detect late scale-up.
- F03: step increase beyond feasible capacity, explicitly count unserved/late requests.
- F04: oscillatory demand, include switching costs and evaluate hysteresis.
- F05: single resource failure during low-load and peak periods, distinguish feasible and infeasible recovery.
- F06: heterogeneous resource/location eligibility, reject assignments that aggregate capacity would incorrectly permit.
- F07: missing or stale telemetry, enforce a conservative policy; no fabricated measurements.
- F08: repeated/conflicting intents, reject invalid inputs and retain policy version.
- F09: fixed workload with AI enabled and disabled, account for inference latency and energy.
- F10: controller timeout, reject unfinished/invalid decisions and use the prevalidated fallback when feasible.
- F11: large inventory, measure runtime and memory without asserting carrier-scale deployment.
- F12: small exhaustive oracle, cross-check objective and feasibility independently.

Suggested evaluation sizes: 4, 16, 64, 256, 1024 resources; keep exact reference restricted to tractable instances. Use fixed seeds, repeat independent stochastic runs, report paired differences and uncertainty, retain failed runs. Proposed sizes are test-design defaults pending review, not external requirements.

Evidence schema: run ID, version, workload hash, seed, resource model hash, policy version, baseline configuration, observed demand, completed work, dropped and late work, energy categories, decision latency, state transitions, safety violations, failure and recovery timestamps. Record provenance without disclosing candidate internals. Verify unit conversions and energy accounting by independent recomputation.

## 16. Work packages and decision gates

| WP | Output | Exit condition |
|---|---|---|
| WP0 | Organizer requirements and IP assessment | Written clarification of demo, access and licensing scope; no submission if unresolved |
| WP1 | Existing capability and branch inventory | Evidence-backed reuse/gap matrix, no duplicate implementation |
| WP2 | Frozen model and baseline protocol | Independent review of units, feasibility, workload and baselines |
| WP3 | Minimal Rust test environment (conditional) | Deterministic fixtures and oracle checks pass |
| WP4 | Candidate integration (conditional) | Public interface only; private implementation stays under owner control |
| WP5 | Comparative experiments (conditional) | Reproducible, complete results including negative outcomes |
| WP6 | Business and integration assessment | Net benefit, limitations, cost and deployment risks quantified |
| WP7 | Application/finalist evidence package (conditional) | Owner approval and IP clearance before any external submission |

No paid cloud, GPU purchase, CI or production rollout authorized by this plan. No estimate of implementation effort until WP1.

## 17. Evaluation against organizer criteria

The official rules identify innovation, feasibility and commercial/economic relevance among the selection factors. No scoring weights are assumed. The public focus statement additionally emphasizes energy impact, safe operation, scaling and integration.

| Criterion | Proposed evidence |
|---|---|
| Innovation | Prior-art comparison and isolated contribution, privately reviewed |
| Feasibility | Executable MVP and fault scenarios, subject to organizer agreement |
| Energy impact | Paired net-energy results, clearly labeled modeled or measured |
| Service quality | Full latency/throughput/drop/recovery accounting |
| Scaling | Runtime and memory growth with inventory size |
| Commercial relevance | Net operating-cost model, not an unsupported savings claim |
| Integration | Interface contract and staged shadow-mode plan |

Business model for evaluation: annual net benefit = measured or calibrated annual avoided kWh * applicable energy tariff - incremental annual operating costs - annualized integration costs. Do not extrapolate a toy fixture to Telekom's estate or invent electricity prices, number of nodes or customer commitments.

## 18. Black-box delivery boundary and acceptance

Public documentation and synthetic evidence can explain what is being tested. Candidate source, repository access, proprietary algorithms, unpublished inventions, and private component data are excluded from public deliverables. Before applying, confirm with challenge@telekom.de whether controlled demonstration and reproducible output are sufficient, and whether background IP and independently developed technology can be expressly excluded from license and first-refusal obligations. The public rules retain ownership but impose certain rights relating to submitted protectable solutions; participation is not automatically compatible with internal IP restrictions. Do not publish a novel technical solution here merely to prove priority.

Go: robust advantage over a tuned baseline at equivalent service, a credible differentiated contribution, manageable cost, and approved disclosure terms.
No-go: no advantage, unsafe or unverifiable outcomes, unmanageable integration, or incompatible/unresolved IP conditions.

V2 is a specification and test plan, not an implementation, patent novelty opinion, scientific result or application. V1 remains unchanged for traceability.


## 19. V3 mathematical augmentation: application-level specification

The V3 research hypothesis is that a controller can reduce its own decision cost by exploiting exact mathematical structure in the state and constraint model before invoking a general optimizer or an AI model. The intended contribution is not just demand-aware scaling but energy-aware decision computation, with independently checkable output and explicit applicability boundaries.

This public document describes standard mathematical interfaces and evaluation questions only. It does not disclose unpublished results, internal solver construction, private source files, implementation limits or proprietary research identifiers. A separate owner-controlled evidence inventory is required for implementation selection. No claim of novel mathematics, general tractability or verified performance is made.

### 19.1 Mathematical candidate families

| ID | Candidate family | Telco edge application | Required precondition and evidence |
|---|---|---|---|
| M01 | Exact support and constraint reduction | Remove impossible node/workload assignments before search | Prove feasible solutions preserved, reconstruct witness; compare against original constraints |
| M02 | Separator-based factorization and aggregate contraction | Compose regional workload/capacity decisions without materializing every combination | All shared constraints represented at interfaces; verify exact objective and feasibility against small exhaustive oracle |
| M03 | State-space quotient and symmetry reduction | Group operationally interchangeable resources | Preserve relevant cost, capacity, transition delay, fault-domain and eligibility attributes; lift aggregate decision to valid physical actions |
| M04 | Incremental algebraic updates and rank certificates | Reuse unchanged telemetry and constraint structure after local load or topology change | Validate dependency version and update certificate; compare to complete recalculation |
| M05 | Finite-field constraint processing | Check genuinely binary parity and linear consistency constraints | Use only for valid finite-field encodings; never replace real-valued capacity, inequality or objective constraints by parity |
| M06 | Exact moments and polynomial-segment aggregation | Calculate cumulative workload/energy quantities over admissible structured telemetry | Validate segment representation and arithmetic range; compare with direct samples |
| M07 | Certified reduced transition-model evaluation | Evaluate repeated fixed-policy transitions over a finite rational model | Exact closure on relevant input/observable subspace; compare with direct powering; no guarantee for arbitrary switching, nonlinear dynamics or stale transition matrices |
| M08 | Certified lower and upper objective bounds | Quantify quality of feasible candidate configurations; terminate search within compute budget | Lower bound valid for the original problem and upper bound from feasible lifted witness; report unresolved gap rather than claim optimality |

M01–M04 and M08 are proposed primary evaluation candidates. M05–M07 are restricted research candidates, not mandatory dependencies. Prioritize a family only after confirming an existing implementation and sufficient applicability. This ranking is an internal proposal, not an organizer requirement.

### 19.2 Standard mathematical interface for the controller

Let x be a discrete resource activation/placement plan, S the feasible set of the original model and J(x) the energy objective including relevant controller overhead. A reduction produces a representation R and a lifting operation L. Exactness for a given instance requires both:
- every lifted admitted solution belongs to S;
- the optimum is preserved (or a quantified approximation bound is supplied).

For an exact decomposition, every original feasible plan must be represented or an objective-preserving substitute justified. Shared fault, latency and reserve constraints must be retained. No hidden relaxation is permitted.

Given a certified feasible plan x and a valid lower bound l, the objective gap is bounded by J(x)-l. For positive J(x), report the normalized gap (J(x)-l)/J(x); for zero objective report the absolute gap. A timeout does not establish infeasibility or optimality. A failed certificate invalidates the affected result and triggers safe handling.

A proposed reduction/update must be rejected when its preconditions fail. Any fallback must be accounted for in runtime and energy measurements. No universal polynomial-time claim is made for combinatorial scheduling.

### 19.3 Illustrative symmetry example (not a proprietary algorithm)

Consider 32 identical resources with identical readiness state, power law, cost, capacity, eligibility and fault-domain behavior for the modeled decision; assume that only the number of active resources affects the objective and constraints, and no per-resource transition or identity effects exist. The labeled activation space contains 2^32 = 4,294,967,296 subsets, while active-resource count has 33 possible values. Exactly 16 active resources corresponds to 601,080,390 labeled subsets.

The count model is exact only under those assumptions. If initial readiness, activation history, fault domains or placement eligibility differ, a count alone does not determine feasibility or transition cost; separate classes or identity-aware constraints are required. Reconstruction of a concrete action must be verified against the original inventory. This illustrates representational compression, not a measured runtime speedup or a claim that real networks have only 33 feasible configurations.

### 19.4 Controller energy budget and decision escalation

Evaluate the least expensive valid decision path first; use richer optimization or AI only when required by the modeled task. Define the observed net energy benefit against a competent baseline over the same horizon as:

net benefit = baseline infrastructure energy - candidate infrastructure energy - (candidate controller energy - baseline controller energy).

Infrastructure accounting includes switching and migration effects consistently. Positive net benefit is not sufficient if service constraints are violated. A richer decision path is admissible only within the predeclared latency and compute budget. In physical measurements, controller energy is measured separately or estimated with a calibrated method and uncertainty; CPU time alone is not joules. If physical energy is unavailable, report controller overhead and modeled energy separately.

The AI path may interpret an intent or produce a candidate plan. It is not the final authority on mathematical validity. Evaluate deterministic-only and AI-assisted variants with identical information, constraints and costs; do not assume AI is beneficial. The checker uses original constraints, not only the reduced representation or an AI confidence score.

### 19.5 Comparative mathematical experiments

| ID | Question | Comparison | Pass condition |
|---|---|---|---|
| MX01 | Support elimination correct? | Reduced vs full feasible set on small instances | No lost optimal solution, no invalid lifted witness |
| MX02 | Factorization correct? | Factorized vs materialized computation with cross-region dependencies | Exact agreement for supported cases; reject unsupported separators |
| MX03 | Symmetry reduction correct? | Grouped vs labeled state search | Same optimum and valid reconstruction; heterogeneous/fault-domain counterexamples detected |
| MX04 | Local changes cheaper? | Incremental vs complete recomputation | Identical result or certified equivalent objective; report net overhead and cache invalidations |
| MX05 | Finite-field scope correct? | Exact parity equations and counterexamples involving ordinary capacity | Never admit a false physical constraint interpretation |
| MX06 | Structured telemetry aggregates correct? | Moment-based vs direct aggregation | Exact on supported integer/rational samples, checked overflow and rejection cases |
| MX07 | Transition reduction justified? | Reduced vs direct finite-model transition evaluation | Exact agreement on certified subspace, invalidate on transition changes |
| MX08 | Bounds and timeout sound? | Candidate certificates vs exact small-instance optimum | Every feasible witness valid and every bound sound, including infeasible and timeout cases |
| MX09 | Integration adds value? | Competent baseline, candidate controller, candidate with each family disabled in turn | Compare paired energy/service/runtime/memory outcomes; report negative results |
| MX10 | AI adds value? | Deterministic controller vs identical controller with AI path | Improved net outcome at equivalent service after including inference costs, or retain deterministic path |

Measure both number of evaluated states and wall-clock/runtime memory; do not equate state-space compression with runtime or energy speedup. Stress structural worst cases with no symmetry, dense coupling, stale data and adversarially selected updates. Publish only synthetic inputs and cleared aggregate results.

## 20. V3 decision and deliverables

The proposed MVP is a local mathematical decision engine demonstrated in a controlled telecom edge environment, not a full network product. Its differentiating hypothesis is structure-sensitive, verifiable and resource-budgeted decision computation. The evidence package must show which mathematical families help, which fail, and the boundary of each applicable result. Existing code inventory, implementation reuse and branch review precede any Rust development.

V3 does not authorize publication of internal source, proofs, unpublished operators, private repository links or implementation details. The organizer's acceptance of a closed-source demonstration and terms remains unresolved. No implementation, benchmark or submission was performed in this concept revision.


## 21. V4: End-to-end decision architecture

The proposed system is a bounded decision engine, not a replacement for the network management stack. The controlled object in the MVP is a telecom edge service with compute capacity, regional connectivity constraints and modeled network delays. Radio sleep modes, baseband control and carrier-grade integration are explicitly excluded until a separate use case is validated.

The differentiating hypothesis from V3 remains unchanged: reduce both infrastructure energy and decision-computation energy by exploiting certifiable mathematical structure. V4 converts that hypothesis into an interface contract and a testable closed-loop process.

| Stage | Input | Output | Required property |
|---|---|---|---|
| 1. Observe | Versioned inventory, telemetry, service policy | Consistent snapshot with freshness metadata | Unknown values remain unknown |
| 2. Normalize | Snapshot and structured intent | Original constraint model and cost definition | Units, identities and policy version retained |
| 3. Analyze | Original model | Applicable reduction families, work budget | Preconditions checked, not assumed |
| 4. Solve | Original or valid reduced model | Candidate plan, bound if available, status | Explicit time and resource limits |
| 5. Lift and verify | Candidate, model and snapshot | Accepted action or rejection reason | Independent validation on original variables |
| 6. Authorize | Accepted action, policy, current version | Authorized state transition | Deny stale and unauthorized actions |
| 7. Apply and observe | Authorized transition | Result, updated state, side-effect accounting | Simulation only in MVP |
| 8. Evaluate | Outcomes and independent reference | Reproducible service, energy and controller metrics | All failures and costs retained |

No public repository access, AI call, optimizer or certificate is by itself an authorization to change infrastructure. The executor must verify the snapshot/policy version before applying an action. A changed state invalidates the previously checked plan unless an explicit new check succeeds.

## 22. Unified mathematical problem definition

Consider finite resources i, service classes k, time slots t, and an eligible resource/service relationship A. Extend with explicit network links and fault domains where they constrain service. A resource has a discrete operational state z[i,t], readiness r[i,t], processing capacity C[i], idle/active power model P[i], activation delay and transition energy. Workloads have arrivals, deadline or service targets, resource eligibility and processing requirements.

Decision variables:
- z[i,t]: OFF, STARTING, READY, FAILED; controlled transitions restricted by a transition table, with failures exogenous.
- q[i,k,t]: completed work in requests per slot; zero if the resource is not READY or is ineligible.
- b[k,t], d[k,t]: backlog and explicitly dropped work in requests.
- Optional path/placement variables for network-constrained workloads. No claim of network routing feasibility without such a model.

For each slot, enforce sum_k w[k] q[i,k,t] <= C[i] dt r[i,t] with C[i] expressed in work units/s and w[k] in work units/request. Demand conservation: b[k,t] = b[k,t-1] + arrivals[k,t] - sum_i q[i,k,t] - d[k,t]. Backlog, completion and drops are nonnegative. Enforce service deadlines using age cohorts or timestamps; total backlog alone does not establish a latency distribution.

Model each fault scenario with a separately feasible assignment and a recovery deadline; do not assume normal capacity is sufficient for failover. If link capacities matter, enforce flow conservation and shared link limits with consistent traffic units. An exact quotient or factorization must preserve the relevant constraints, including shared links, startup state and fault domains.

For a fixed horizon, use a constrained objective rather than a weighted penalty that permits arbitrary SLA degradation:
- Hard constraints: feasibility, authority, resource/placement eligibility and declared protected service limits.
- Objective among admissible plans: infrastructure energy + switching/migration energy not already included in power states + controller energy.
- Tie-breakers: fewer changes and deterministic ordering, if identical energy and service.

An infeasible hard-constraint model has no optimum to report. Use a separately specified degraded-mode policy, explicitly reporting unmet service and distinguishing that policy from normal feasible operation.

For the MVP all coefficients, units, service limits, fault assumptions, horizon and terminal conditions must be fixed in a versioned test policy before comparing controllers. Physical energy estimates require calibrated measurements or a documented model; mathematical feasibility does not itself establish physical reliability.

## 23. Integration of mathematical families and decision budget

The M01–M08 families from V3 are assigned to model-processing stages, rather than treated as independent product features.

| Family | Stage | Benefit hypothesis | Rejection condition |
|---|---|---|---|
| M01 support reduction | Normalize/analyze | Fewer impossible assignments enter optimization | No sound witness or optimum preservation |
| M02 separator factorization | Analyze/solve | Avoid Cartesian products across weakly coupled regions | Shared constraints cannot be represented within the chosen interface |
| M03 quotient reduction | Analyze/solve | Avoid identity permutations of equivalent resources | Different readiness, costs, topology or fault exposure |
| M04 incremental updates | Observe/analyze/solve | Reuse unaffected mathematical structure | Version mismatch, invalid dependency or changed applicability |
| M05 finite-field constraints | Analyze/verify | Cheap exact parity checks where the model contains such equations | Ordinary capacity or inequality encoded as parity without a valid reduction |
| M06 exact moments | Observe/evaluate | Reduce aggregation work for structured telemetry | Uncertified segment representation or arithmetic overflow |
| M07 reduced transition evaluation | Solve/evaluate | Repeated transitions without full expansion | Closure absent, changed transition model or unsupported nonlinear dynamics |
| M08 objective bounds | Solve/verify | Stop with a quantified quality guarantee | Invalid lower bound or infeasible upper-bound witness |

The decision budget is allocated across observation, mathematical processing, solver execution, optional AI, independent verification and dispatch. A controller must reserve time for verification before spending its remaining budget on search. Timeouts, unsupported reductions and unknowns are not proofs of infeasibility.

Acceptance is defined for the original problem, not merely a compressed representation. Compare a reduction with direct execution before admitting it into the decision path. Record reduction size, reconstruction cost, invalidation count, solver work, verification work, actual time and memory. Establish whether the additional processing is worthwhile at the scale and coupling of the instance. Cases with no useful structure are mandatory negative controls.

AI may interpret intent, propose hypotheses or generate candidate actions, but cannot override deterministic admission. Its output is untrusted until checked. The no-AI version must remain a fully evaluable reference; whether AI adds value is an experimental question, not a prerequisite for the mathematical MVP.

## 24. Independent verification and fail-safe behavior

Define a small verifier against the versioned original model, independent of the candidate's optimization result. It checks:
- original resource IDs, state transitions and readiness;
- workload conservation, capacity, eligibility and declared fault constraints;
- objective arithmetic, units and any asserted valid bound;
- policy authorization, model freshness and consistency of the action with the current state.

Certificate validity is scoped to the supplied model and stated assumptions. A certificate of algebraic rank is not a certificate of physical service availability. An infeasibility claim must be established by the reference method or independently validated evidence; otherwise label it UNKNOWN.

| Status | Meaning | Permitted action |
|---|---|---|
| VERIFIED_FEASIBLE | Original constraints satisfied for the stated model | Execute in simulator after policy and version check |
| VERIFIED_OPTIMAL | Feasible plus a sound matching lower bound | Same; optimality applies only to the stated instance |
| FEASIBLE_WITH_GAP | Feasible plus valid nonzero gap | Execute only under the declared policy |
| INFEASIBLE_CERTIFIED | No admissible plan under the stated model | Enter defined degraded mode, report reason |
| UNKNOWN / TIMEOUT | No conclusive result | No unverified transition; attempt prevalidated fallback |
| STALE / REJECTED | Invalid input, certificate or authorization | Reobserve or escalate; record rejection |

A fallback is not automatically safe under changed conditions. It must be checked against the current snapshot; if no action is known to satisfy the policy, report that fact and escalate. In the simulated MVP, no external infrastructure action is allowed.

## 25. Exact reference fixture: four-slot energy scheduling

This is a deliberately simplified arithmetic fixture, not a network benchmark, proprietary algorithm or claimed competitive result.

Four identical healthy servers, each supporting 100 requests/s; all four initially ready. Each one-hour slot has constant load D = [100, 100, 300, 100] requests/s. The simplified policy requires enough capacity after any one ready-server failure, i.e. (n[t]-1)*100 >= D[t]. Work can be instantly redistributed, transitions are instantaneous with energy cost 10 Wh per changed server, and the final readiness is unrestricted. No queueing, link or latency model is included. This is an offline reference, with the entire demand trace known.

Power model: a ready server consumes 100 + 100u W at utilization u, a sleeping server 10 W. Consequently P(t) = 40 + 90 n[t] + D[t] W, with D measured in requests/s and the load coefficient implicitly 1 W/(request/s). The total for the four one-hour slots is sum_t [40 + 90 n[t] + D[t] + 10 abs(n[t]-n[t-1])] Wh, with n[0]=4.

| Slot | Demand (requests/s) | Minimum ready count | Reference optimum ready count | State power (W) | Transition energy (Wh) |
|---|---:|---:|---:|---:|---:|
| 1 | 100 | 2 | 2 | 320 | 20 |
| 2 | 100 | 2 | 2 | 320 | 0 |
| 3 | 300 | 4 | 4 | 700 | 20 |
| 4 | 100 | 2 | 2 | 320 | 20 |
| Total | — | — | — | 1660 Wh over four slots | 60 |

Enumerating the 27 feasible count trajectories (3 * 3 * 1 * 3) gives a unique minimum of 1,720 Wh for [2,2,4,2]; the next-best trajectory [2,2,4,3] costs 1,800 Wh. Always-on [4,4,4,4] costs 2,200 Wh. Illustrative reduction is 480 Wh or 21.81818% relative to always-on. This calculation was checked by enumeration at concept creation; no Rust engine or physical experiment was run.

This fixture establishes a known expected answer for the future MVP test. A competent baseline may attain exactly the same result. It demonstrates neither novelty nor a performance advantage over autoscaling. Controller energy is excluded here; it must be included in the eventual comparative experiment. Startup delay, time-dependent reserve, fault recovery and causality are separate fixtures. If return to initial state is required, the objective and expected answer must be recomputed.

## 26. MVP interface and experiment contract

Define a language-independent public data contract, with a Rust implementation proposed only after the inventory and IP gate.

| Record | Minimum fields |
|---|---|
| Inventory | Stable resource ID, region, fault domain, capabilities, modeled power parameters, readiness, activation delay |
| Demand trace | Trace ID, slot/timestamp, class, arrival count or rate with units, eligibility and deadlines |
| Policy | Version, horizon, allowed transitions, service limits, recovery target, reserve and decision budget |
| Observation | Snapshot/version, timestamp, health, available capacity, telemetry freshness |
| Candidate decision | Snapshot and policy version, actions, claimed objective and optional bound, solver status |
| Verification | Accepted/rejected, independent result, violated constraint IDs, objective and gap if valid |
| Outcome | Executed simulated action, observed service, errors, energy categories and timings |
| Experiment manifest | Schema version, test ID, workload/fixture hashes, seed, controller configuration, environment, units |

Record whether energy is modeled, measured or calibrated; never mix the categories without labeling assumptions. Costs of model construction, telemetry processing, reduction, reconstruction, AI, verification, retries and rejected actions belong in controller accounting where applicable. No private implementation identifier is required in public output; a stable version/hash can support reproducibility subject to owner approval.

The prototype must be locally executable against synthetic data and expose a controlled CLI or equivalent black-box interface. No UI, production API, cloud deployment, proprietary source publication or live Telekom connection is required by this internal MVP design. Organizer acceptance remains open.

## 27. Test and acceptance matrix

The tests from sections 15 and 19 are retained. The following cross-cutting gates determine whether the concept progresses. Numerical workload and SLA parameters in the frozen protocol are internal test conditions, not organizer promises.

| Gate | Mandatory internal evidence | Failure disposition |
|---|---|---|
| AC01 Model correctness | Independent work/energy conservation checks; consistent units | Fix model before comparing controllers |
| AC02 Reference correctness | Exact fixture in section 25 plus small-instance oracles; all expected results match | Reject affected implementation |
| AC03 Reduction soundness | Original-model witness checks and counterexamples for every admitted family | Disable unsupported family |
| AC04 Operational safety | Zero invalid accepted actions across the specified feasible, stale, invalid and fault fixtures | Reject candidate release; not a universal safety guarantee |
| AC05 Service comparison | Predeclared SLA and completed-work checks on common feasible traces; infeasible traces reported separately | No savings claim through dropped/late service |
| AC06 Energy value | Positive net benefit over a tuned competent baseline on declared target workloads, with paired uncertainty analysis | No competitive benefit claim if absent |
| AC07 Decision computation | End-to-end timing and resource consumption including verification, retries and optional AI | Narrow scope if overhead exceeds budget |
| AC08 Robustness | No-symmetry, dense coupling, heterogeneous eligibility, delayed observation and fault scenarios | State limits; reject unsupported operation |
| AC09 Reproducibility | Frozen traces, configuration, units and full run manifests; independent reproduction of public evidence | No externally asserted result |
| AC10 IP clearance | Owner approval, third-party rights check and organizer clarification of black-box demo and terms | No external submission |

Statistical analysis: predeclare primary comparisons and workloads before candidate tuning; tune baselines with equal information and comparable budget; keep independent held-out traces. Report paired per-trace differences and dispersion or confidence intervals as appropriate; do not infer general superiority from one toy trace. Report failures, unknowns, timeouts and unfavorable comparisons. No numerical advantage target is imposed until baseline and measurement uncertainty are established.

## 28. Demonstration script and evidence package

A proposed short finalist demonstration, conditional on actual measured results and organizer approval:
1. Show an initial service policy and synthetic load trace, including fault and demand changes.
2. Run a tuned conventional baseline and the candidate on the same input.
3. Show accepted and rejected decisions, capacity, delivered work, energy and controller overhead.
4. Illustrate one mathematically verified reduction and its applicability boundary using a cleared synthetic example.
5. Introduce a change invalidating an equivalence or certificate; show rejection/recomputation rather than an unsafe action.
6. Present the paired experimental results, limitations, and integration boundary.

This sequence is an internal presentation proposal, not an official time limit or deliverable requirement. Do not expose source code, internal solver logic, unpublished mathematics or private traces during the demonstration. No claim of superiority or savings beyond demonstrated conditions is authorized.

## 29. Implementation readiness and outstanding decisions

| Item | Status |
|---|---|
| Problem definition and proposed scope | Draft ready for owner review |
| Mathematical candidate mapping and verifier concept | Draft ready for capability review |
| Small arithmetic reference fixture | Checked by exhaustive count-trajectory enumeration only |
| Full existing implementation and branch inventory | Open; must precede new development |
| Prior-art differentiation and protected IP review | Open |
| Realistic workload and power calibration | Open |
| Final acceptance thresholds and experiment budget | Open |
| Organizer confirmation of deliverables, eligibility and IP terms | Open |
| Rust MVP, comparative benchmarks, physical network validation | Not performed |
| Application or external disclosure | Not authorized |

V4 is the proposed concept baseline for subsequent requirements traceability, capability inventory and feasibility assessment. It is not a frozen specification, measured benchmark, scientific proof of novelty or commitment to participate. It supersedes any inconsistent V1–V3 experimental wording while retaining the historical concept sections. The public file contains standard formulations, synthetic examples and non-confidential evaluation contracts only. Implementation details and private research evidence must remain outside the public repository.


## 30. V5: Mathematical feasibility and reference problem hierarchy

V5 narrows the proposed MVP to a certifiable finite-horizon resource activation and workload allocation problem. The research question is whether structural mathematical processing reduces the total cost of obtaining independently verified decisions under a fixed service policy. The initial evaluation is intentionally restricted to synthetic telecom edge workloads. It does not claim general telecom network optimization.

Separate three problem classes:
- P0: homogeneous resources, count state, deterministic demand trace, instantaneous state changes, additive power and linear switching energy. Exact finite-horizon optimum available.
- P1: multiple exchangeable resource classes, finite startup states, eligibility and fault-domain constraints. Exact reference for small cases, potentially useful structural reduction, no general efficient solution claim.
- P2: heterogeneous network-coupled online scheduling with uncertain demand and failures. Candidate investigation only after P0/P1 correctness. Report bounded results, unknowns and feasibility limits.

P0 is the first mandatory correctness fixture, not the primary evidence of novelty. A competent conventional controller can solve this class efficiently. P1 is the proposed first meaningful differentiation test; P2 is not a requirement for initial application.

## 31. Exact standard reference solver for P0

Let N be the resource count, n[t] the ready count, m[t] the smallest admissible ready count, and n[0] fixed. For a homogeneous class with capacity C and one-ready-resource failure reserve, m[t] = 1 + ceil(D[t]/C) when the policy explicitly requires one ready spare even at zero demand. For other policies derive m[t] separately. If m[t] > N, report infeasibility. No latency or startup guarantee follows from this capacity-only rule.

For each slot, let g[t,k] be its service-feasible state energy in Wh, set to +infinity for disallowed counts. Let s_up and s_down be nonnegative Wh per resource switched on or off. Define:

F[0,j] = 0 if j = n[0], otherwise +infinity.

F[t,k] = g[t,k] + min over j in [0,N] of
(F[t-1,j] + s_up max(k-j,0) + s_down max(j-k,0)).

Terminal objective: min over allowed final k of F[T,k]. Store minimizing predecessors to reconstruct the count trajectory and verify all original constraints. An infinite terminal value means the stated finite model has no feasible path, assuming exact evaluation. This is a standard dynamic-programming reference, not a proprietary result.

Proof of recurrence: partition every admissible t-slot path by its predecessor j at t-1. Additive transition and state costs depend only on j and k; replacing the prefix by its minimum-cost prefix preserves all P0 constraints. Induction yields the exact optimum. When constraints depend on earlier history, the state must include sufficient history; otherwise the recurrence is not valid.

Direct evaluation takes O(T(N+1)^2) arithmetic comparisons. For this particular switching law, the predecessor minimization can also be evaluated with two standard linear sweeps:

L[k] = min over j <= k of (F[t-1,j] - s_up*j);
R[k] = min over j >= k of (F[t-1,j] + s_down*j).

F[t,k] = g[t,k] + min(s_up*k + L[k], R[k] - s_down*k).

Compute L by a prefix minimum and R by a suffix minimum, retaining the minimizing indices. This gives O(T(N+1)) arithmetic operations and O(N+1) rolling objective storage; ordinary predecessor reconstruction uses O(T(N+1)) storage. Use checked signed integer or rational arithmetic as required; infinity is a tagged value, not an overflowing sentinel. The complexity assumes bounded-cost arithmetic and does not apply to P1/P2 or arbitrary transition penalties.

Verification evidence for P0: independently check the complete Bellman table or recompute the recurrence, validate the reconstructed path and sum the objective in original units. Merely providing the minimum table entry does not prove optimality.

## 32. Second exact reference fixture: myopic decisions and switching costs

Retain the four identical servers and one-hour slots from section 25, with initial count 4 and unrestricted terminal count. Change demand to [100,100,100,300] requests/s and switching cost to 100 Wh per changed server, in either direction. All transitions remain instantaneous. The minimum admissible counts are [2,2,2,4]. The final count is necessarily 4.

Always on costs 3*500 + 700 = 2200 Wh. A one-slot energy-minimizing policy that includes its immediate switching cost retains all four at each low-load slot: switching off one saves 90 Wh in that slot but costs 100 Wh immediately.

The offline optimal trajectory [2,2,2,4] has state energy 3*320 + 700 = 1660 Wh and switching energy 400 Wh, total 2060 Wh. Exact improvement over the stated myopic policy is 140 Wh (6.363636%). Both deliver the same modeled workload and satisfy the stated capacity reserve.

Optimality proof in this fixture: each of the two potentially deactivated resources can save at most 3*90 = 270 Wh over the three low-load slots, and any deactivation must incur at least 200 Wh round-trip cost because the initial and final counts are 4. Each resource yields at most 70 Wh net saving; both can attain that bound by remaining inactive for all three low-load slots. Therefore total savings cannot exceed 140 Wh, achieved by the trajectory above. Repeated switching or shorter sleep intervals cannot improve it.

This fixture establishes the importance of horizon-aware decisions and transition energy, not an advantage over a tuned forecast-aware controller. Offline use of the future trace is permitted only for reference evaluation. Online controllers must receive only the common observation/forecast stream. No execution benchmark or physical measurement is asserted.

## 33. Structural decomposition and lower-bound strategy for P1

A feasible resource schedule must include original identities, eligibility, fault protection, readiness delays and shared bottlenecks. For each resource class, group only states whose costs, dynamics and relevant constraints are invariant under permutations of their identities. If shared constraints distinguish two identities, the equivalence class must be refined.

For classes of sizes N[c], independent binary activation permits a count representation of size product_c (N[c]+1), compared with 2^(sum_c N[c]) labeled binary states. Additional readiness stages, policy history and network constraints can enlarge the state. This is an upper bound on the number of count tuples for this simplified binary representation, not the number of feasible schedules or a runtime guarantee.

For regional decomposition, use a boundary variable b that captures all cross-region constraints and shared costs. If conditional feasible sets truly separate at fixed b and the objective is additive apart from a boundary-only term h(b), the optimum is:

min_b [h(b) + sum_r min over local feasible x[r] conditional on b of J[r](x[r],b)].

If any conditional local set is empty, the corresponding boundary is infeasible. Reconstruction must assemble the local witnesses and validate the original global constraints. If a global energy budget, link constraint or shared failover dependency is missing from b, the equality need not hold.

A useful conservative lower bound is obtained by relaxing selected coupling constraints while retaining all cost terms or replacing them by valid lower bounds. The relaxed optimum cannot exceed the original optimum if every original feasible plan remains admitted and no objective is increased. A feasible reconstructed schedule gives an upper bound. The interval [lower,upper] is meaningful only if both are independently validated for the same model, horizon and accounting convention.

For nonnegative separable switching costs, dropping those costs yields a lower bound, but not a feasible or executable schedule. Do not mix a bound excluding controller overhead with a claimed optimum that includes an unmodeled, algorithm-dependent overhead. For fair evaluation, distinguish the fixed infrastructure scheduling objective from measured end-to-end net energy; the latter includes each controller's actual costs. A solver may optimize a documented overhead proxy, but the experimental result uses measured/calibrated overhead when available.

## 34. Existing mathematical capability assessment and reuse gates

A limited source inspection of existing private research software has confirmed the presence of candidate implementations for exact relational/affine support inference, factor-graph separator contraction, profile quotienting, incremental algebraic work, rank certification, structured moments and reduced transition evaluation. These observations establish existence of candidate primitives, not telecom suitability, public interface stability, complete branch integration, or a finished scheduling solver.

| Family | Current evidence class | Required gap closure |
|---|---|---|
| M01 support reduction | Relevant algebraic primitives identified | Map scheduling constraints to supported domains; prove solution preservation and lifting |
| M02 separator factorization | Relevant exact contraction primitives identified | Verify optimization/min-cost semantics, shared constraints and reconstruction; a count result alone is insufficient |
| M03 quotient reduction | Relevant profile-reduction primitives identified | Establish identity-aware scheduling equivalence and action reconstruction |
| M04 incremental updates | Relevant update/certificate primitives identified | Connect to versioned scheduling state and verify stale-result rejection |
| M05 finite-field constraints | Relevant parity primitives identified | Admit only if an actual parity constraint arises; not needed in first MVP |
| M06 moments | Relevant aggregation primitives identified | Verify energy/load representation, units and overflow behavior |
| M07 reduced transitions | Relevant finite-model primitives identified | Verify closure and fixed-model assumptions; defer if scheduling model is unsuitable |
| M08 bounds | Required capability, integration unverified | Establish independently valid lower/upper bounds and certificates for this optimization problem |

Do not equate exact COUNT or weighted sum contraction with min-cost optimization. The transformation from the original objective and feasible set to any supported algebra must preserve the quantity being optimized, and a feasible physical witness must be recoverable. An existing kernel can be reused only after checking its actual semiring, arithmetic, input limits and witness semantics. Private code locations, unpublished operators, branch names and implementation details are not part of this public document.

Before new Rust implementation, inspect relevant branches for existing scheduling, witness reconstruction, bounds and verification facilities; compare with main and prefer integration over duplicated logic. Initial branch discovery has been performed, but branch-by-branch semantic audit and executable tests remain open. No existing component is deemed missing solely because a file name did not appear in a tree search.

## 35. Minimum executable scope and staged test strategy

P0 reference: versioned synthetic fixture parser, exact reference solver, independent feasibility/objective checker and deterministic output. First verify sections 25 and 32, including recurrence and exhaustive agreement for small N/T. This is a correctness harness and conventional baseline, not the proposed proprietary innovation.

P1 research candidate: add two or more resource classes, eligibility, shared constraints, startup delays and explicit failure scenarios. Enable M01/M02/M03/M04 only when their applicability and integration are verified; M08 must quantify optimization quality where a full oracle is impractical. Add other mathematical families only if justified by actual workload structure.

Online evaluation: frozen traces with common causal observation and forecast input. Compare against tuned hysteresis and forecast-aware or constrained scheduling baselines, plus offline optimum where tractable. Separate controller computation, verification, simulation and data-generation time; only costs on the relevant deployed decision path count in operational net-benefit estimation. Report measurement uncertainty and modeled versus measured energy separately.

Stop rules:
- Stop any mathematical family that cannot preserve feasibility/objective or reconstruct a witness.
- Do not claim a differentiated result if an ordinary reference method achieves equivalent benefit with equal or lower end-to-end cost.
- Stop or narrow the scope if the required coupling makes the proposed reduction ineffective on the predeclared target workloads.
- Keep infeasible traces and negative results; do not silently select favorable cases.

## 36. Requirements traceability and decision before implementation

| Requirement | V5 evidence design | Status |
|---|---|---|
| A-01 | Versioned structured service intent and original-model validation | Specified, untested |
| A-02 | Fault, stale-data and state-change scenarios; independently verified transition | Specified, untested |
| E-01 | Exact P0 reference and proposed P1 activation model | Reference arithmetic checked in concept; implementation untested |
| E-02 | Capacity, eligibility, service delivery and explicit fault/deadline checks | Specified; physical calibration pending |
| E-03 | Equal-input comparative experiment including decision overhead | Protocol drafted, no results |
| E-04 | Black-box interface and staged integration assessment | Draft, organizer confirmation pending |
| I-01 | Disclosure gate and private implementation boundary | Open; blocks external application |

V5 proposes P0 as a mandatory correctness oracle and P1 as the first target for mathematical differentiation. This is a scope choice for review, not a final product requirement. The main research claim remains a falsifiable hypothesis about net decision and infrastructure efficiency; the two reference calculations are not proof of superiority of our research software. No Rust MVP, comparative benchmark, hardware validation, CI run or external submission has been performed.

Outstanding before implementation: full relevant branch/capability audit; selection of a concrete P1 workload and conventional baseline; policy, measurement and resource-budget freeze; private IP review. Outstanding before external submission: organizer eligibility, demo and IP conditions, owner approval.


## 37. V6: Heterogeneous reference model P1a

The first heterogeneous evaluation isolates three interactions: unequal resource capability and power, shared regional demand, and single-server failure protection. This is a deliberately bounded, deterministic offline fixture. Startup delay, migration, network latency, simultaneous failures, and online uncertainty are not included. They are separate later extensions, not capabilities demonstrated by P1a.

Six resources, initially ready, are divided into three classes of two:

| Class | Eligible demand | Capacity per server (requests/s) | Ready power at utilization u (W) | Sleep power (W) | Transition cost (Wh per changed server), fixture A |
|---|---|---:|---|---:|---:|
| A | East only | 100 | 100 + 100u | 10 | 20 |
| B | West only | 100 | 100 + 100u | 10 | 20 |
| C | East and West, shared capacity | 80 | 75 + 80u | 10 | 30 |

All servers within a class are exchangeable under this fixture's assumptions. Every one-hour slot admits instantaneous count changes and redispatch. Terminal readiness is unrestricted. A single ready-server failure must leave sufficient capacity to serve both regional loads simultaneously, but this is a capacity feasibility test, not a measured failover or latency guarantee.

Demand by slot, in requests/s: (60,60), (140,60), (60,140), (60,60).

Write the ready counts as (a,b,c), each in {0,1,2}. With demand (e,w), normal operation admits a feasible allocation if and only if

e <= 100a + 80c,
w <= 100b + 80c,
e + w <= 100(a+b) + 80c.

Necessity follows from eligibility and total capacity. For sufficiency, allocate each region as much as possible to its own eligible local class. The remaining requests require max(0,e-100a) + max(0,w-100b) units of shared capacity. The three inequalities imply that this sum is at most 80c: if both residuals are positive use the total inequality, if only one is positive use that region's inequality, and if neither is positive the claim is trivial. Requests are modeled as divisible rates, or integer rates with integer capacities. No placement-level indivisibility is assumed.

For failure protection, enforce the same three inequalities on the original counts and every distinct state resulting from decrementing one positive class count by one. Do not separately allocate the same shared capacity to two regions. The model assumes unrestricted post-failure redispatch, so these independent contingency assignments are sufficient only for the stated static capacity test.

Counterexample: with ready counts (0,0,2) and demands (60,60), the normal state has sufficient shared capacity, but loss of one server leaves only 80 requests/s for 120 requests/s. Both individual regional inequalities still hold; the shared total inequality fails. A verifier checking only regional capacities would incorrectly admit this state.

## 38. Exact quotient and state-energy identity

There are 64 labeled activation masks and 27 class-count tuples before feasibility filtering. The count map is exact for this model because feasibility and state power depend only on class counts, and each server in a class has the same switching cost.

For any labeled transition between masks with class counts p and q, the number of changes in each class is at least abs(q[i]-p[i]). That lower bound is attainable by retaining min(p[i],q[i]) currently ready servers in that class. Because subsequent feasibility and state costs do not distinguish identities, this construction extends inductively over the full horizon from the fixed initial mask. Thus every labeled trajectory maps to a count trajectory of no greater cost, and every count trajectory lifts to a labeled trajectory of exactly the reduced cost. The two optimum values are equal.

This result does not extend to different fault domains inside a class, individual startup timers, heterogeneous transition costs, migration restrictions or historical identity-specific obligations. Such features must refine the state or invalidate the quotient. In particular, if the policy requires survival of a whole site failure, decrementing a single server does not model that contingency.

State power for fixture A/B is
P(a,b,c;e,w) = 60 + 90a + 90b + 65c + e + w watts,
where each request/s contributes 1 W under the specified linear power laws. The total energy across four one-hour slots is sum of state-power values multiplied by one hour plus class transition costs in Wh. Controller overhead is excluded from these arithmetic fixtures and must be included in the eventual operational comparison.

## 39. Exact evaluation of two heterogeneous reference fixtures

### Fixture A: moderate switching cost

Admissible count-state cardinalities by slot: 13, 7, 7, 13.
Admissible labeled-mask cardinalities: 34, 16, 16, 34.
All transitions between successive admissible states are permitted in this fixture.

There are 8,281 count trajectories and 295,936 labeled trajectories. Exhaustive count-trajectory evaluation and count-state dynamic programming agree on a minimum of 2,040 Wh. An independent labeled-mask dynamic program using direct regional allocation feasibility also gives 2,040 Wh. The next distinct count-trajectory objective is 2,075 Wh. Four count trajectories attain the minimum.

One optimal trajectory is:

| Slot | Ready counts (A,B,C) | State energy (Wh) | Switching energy (Wh) |
|---|---|---:|---:|
| 1 | (0,1,2) | 400 | 60 |
| 2 | (1,1,2) | 570 | 20 |
| 3 | (1,1,2) | 570 | 0 |
| 4 | (0,1,2) | 400 | 20 |
| Total | — | 1,940 | 100 |

Always-on costs 2,840 Wh. The exact offline optimum reduces that illustrative objective by 800 Wh (28.169014%). However, a one-step controller minimizing current state energy plus immediate transition cost, with deterministic lexicographic tie-breaking, also attains 2,040 Wh on this trace. Improvement over this simple comparator is therefore zero.

This is a negative result for the hypothesis that mathematical lookahead necessarily improves resource decisions on this fixture. It remains a positive correctness fixture for quotienting and contingency checks. It is not evidence that the proprietary engine offers better decisions or lower computational energy.

### Fixture B: high switching cost

Use exactly the same resource model, demand and service policy, changing only all three per-server transition costs to 100 Wh.

Exhaustive count trajectories yield a unique optimum count trajectory (1,1,2) in all four slots. An independent labeled-mask dynamic program confirms the same objective. State energy is 2,120 Wh; initial switching costs 200 Wh; total is 2,320 Wh.

The one-step comparator retains all six servers in every slot because each individual immediate power saving is smaller than the transition cost. Its objective is 2,840 Wh. The offline optimum improves upon it by 520 Wh, or 18.309859%.

This result demonstrates the effect of horizon information and transition costs. The offline optimum has perfect future information; the myopic comparator does not. It cannot establish an online advantage over a forecast-aware method with equal information. Use a matched-information finite-horizon dynamic program as the strong baseline for the next experiment.

### Verification status

All listed numerical objectives and cardinalities were checked at concept creation with local JavaScript calculations: exhaustive count trajectories, dynamic programming over count states for fixture A, and independent labeled-mask dynamic programming for both fixtures using direct regional capacity allocation checks. No application source code was created or published, no RustedDuck kernel was executed, and no timing or physical energy benchmark was performed. These are exact small-instance arithmetic results under the explicitly stated assumptions.

## 40. Reference recurrence for multiple classes

For a fixed finite set K of class-count states, let G[t,k] be the slot energy of a feasible state and infinity otherwise. Let s[i] be the nonnegative symmetric switching cost per class. The exact offline recurrence is

F[t,k] = G[t,k] + min over j in K (F[t-1,j] + sum_i s[i] abs(k[i]-j[i])).

Initialize only the fixed starting count with zero objective. Preserve minimizing predecessors for witness reconstruction.

On the complete Cartesian count grid of size S = product_i(N[i]+1), with inadmissible predecessor values tagged infinity, the separable Manhattan-distance minimization can be evaluated by applying one-dimensional prefix/suffix minimum sweeps along each class axis, leaving the other axes fixed. Successive axis minimizations commute because the transition objective is a sum of independent per-axis costs and the intermediate grid coordinates range independently. Apply target-state feasibility only after the complete transform: intermediate axes are algebraic coordinates, not physical transitions. This evaluates the predecessor minimization in O(d*S) arithmetic operations for d classes, instead of O(S^2), and the horizon in O(T*d*S). Retain argmin information if a full optimal trajectory is required. This is a standard separable dynamic-programming baseline, not a general polynomial solution: S may be exponential in the number of classes, and a dense grid may be unaffordable.

Coupled transition costs, identity-specific effects and forbidden transitions between particular predecessor/successor pairs invalidate the simple separable transform unless separately represented. Do not claim that RustedDuck implements this optimization; suitability must be checked privately.

## 41. Mathematical research progression: coupled constraints and bounded computation

The next research gate is to beat the strong reference in decision-computation cost or extend tractable problem size at equivalent certified objective quality, not merely to beat a weak controller's energy usage.

| Experiment | Standard comparison | Proposed research contribution | Failure condition |
|---|---|---|---|
| P1a | Dense class-grid exact DP and labeled oracle | Exact class quotient, verified lifting | Different objective or infeasible lifted witness |
| P1b | Exact constrained search or DP with explicit eligibility and reserve | Support filtering and sparse state processing | Lost feasible optimum or no net computational benefit |
| P1c | Exact or bounded reference with regional coupling | Conditional decomposition and certified bounds | Unrepresented global coupling or invalid bounds |
| P1d | Full recomputation on changing input | Versioned incremental updates | Stale certificates, changed objective, or net overhead increase |
| P1e | Same causal forecast and solver budget | Structure-sensitive decision computation versus ordinary receding horizon | No demonstrable net benefit at equivalent service |

For P1b/P1c, distinguish fault-domain failures from server failures; model startup timers explicitly and impose a finite horizon/terminal policy. Construct counterexamples before favorable tests. Use an independently implemented exhaustive oracle for small instances, and compare the candidate against the strongest feasible standard method at larger sizes. Any proposed use of existing private research is conditional on proof of the required optimization and witness semantics; exact counting, rank or aggregation by itself does not prove a min-cost scheduling result.

Proposed progression: start with two demand regions and three classes as above; then vary class count, cross-region eligibility density, failure-domain size, transition delays and the fraction of telemetry changed per decision. Choose concrete larger workloads, measurement protocol, timeout budget and acceptance targets before candidate tuning. Do not claim scalability from the six-server arithmetic model.

## 42. Concept decision after the first heterogeneous calculation

The concept now has two exact scheduling reference fixtures from V4–V5 plus the two heterogeneous cases A/B in V6 (four scheduling cases, in addition to the illustrative V2 static-power example). Of the two heterogeneous cases, one shows no improvement over a myopic comparator and the other shows a benefit only with offline lookahead. Neither establishes proprietary differentiation. The strongest immediate technical direction is therefore certified reduction of decision computation on coupled heterogeneous cases, with equal information, not further unsupported infrastructure-saving claims.

Before implementation: complete the relevant private source/branch inventory; verify min-cost and witness semantics; freeze P1b/P1c workload and service model; choose conventional reference and measurement protocol. Before external submission: resolve organizer eligibility, demonstration and IP terms and obtain owner approval. Do not disclose private mathematical methods, source code, unpublished results or implementation inventory in this public project.

V6 is a non-confidential concept refinement with verified synthetic arithmetic. No production system, Rust MVP, hardware experiment, CI, external application or licensing commitment has been made.


## 43. V7: Regional coupling and complete site-loss contingencies

V7 extends the P1 reference model to complete loss of a site rather than loss of one server. This is a synthetic capacity-planning experiment, not evidence from a physical telecom network. Four distinct sites A, B, C and D each contain two exchangeable servers, initially all ready. A serves East only, B serves West only, C and D serve both. A shared capacity pool must not be allocated twice. The transfer capacity from the shared pool to each region is 160 requests/s, assumed unchanged by any one compute-site failure. Actual network link outages and topology-dependent routing are not represented.

| Site | Eligible workload | Capacity/server (requests/s) | Ready power at utilization u (W) | Sleep power (W) | Transition cost (Wh/server) |
|---|---|---:|---|---:|---:|
| A | East | 100 | 100 + 100u | 10 | 20 |
| B | West | 100 | 100 + 100u | 10 | 20 |
| C | East and West | 80 | 75 + 80u | 10 | 30 |
| D | East and West | 60 | 60 + 60u | 10 | 25 |

Four one-hour slots have demand (60,60), (140,60), (60,140), (100,100) requests/s. All ready-count transitions and redispatch are instantaneous; terminal readiness is free. The declared fault set is no fault and complete loss of any one of the four compute sites. These are independent contingency checks on each planned state, not concurrent outages or a timed recovery simulation. Only normal-operation energy is minimized; energy during an actual outage is not included in this fixture.

For ready counts k=(a,b,c,d), contingency f sets the corresponding entire count to zero, yielding q. Define residual regional demands:

r_E(f) = max(0,e-100 q_A),
r_W(f) = max(0,w-100 q_B).

The normal and post-failure allocations are feasible exactly when, for every f,

r_E(f) <= 160,
r_W(f) <= 160,
r_E(f)+r_W(f) <= 80 q_C+60 q_D.

Necessity follows because the local pools cannot cover more than their capacity, and each residual must traverse its regional link and consume shared capacity. Sufficiency follows by serving each region locally up to its eligible capacity and distributing the residuals between C and D within their aggregate capacity. This uses the assumed fully connected shared pool, divisible or integral work rates, and independent regional links; it is not valid for arbitrary network topology or indivisible workloads.

An aggregate-capacity-only policy can be unsafe. For example, with counts (0,0,2,2) and demand (140,60), losing site C leaves 120 requests/s shared capacity and 200 requests/s demand. The normal state has 280 requests/s shared capacity but does not survive the declared failure.

## 44. General eligibility verification and separator interface

For a fixed state and contingency with divisible workload, model service allocation as a capacitated bipartite flow: source to workload classes with required demand, eligible workload-to-resource arcs, and resource-to-sink arcs with available capacity. All required demand is served if and only if a flow of total demand exists. In the case of unrestricted eligible arcs and no additional link capacities, the max-flow/min-cut criterion is equivalently:

For every subset U of workload classes, sum of demand in U <= sum of capacity of resources eligible for at least one class in U.

With explicit capacitated links, use the actual flow network and its cuts rather than this simplified neighborhood condition. This is an established mathematical reference, not a proprietary result. A feasible flow provides a service-allocation witness; a cut whose capacity is below total demand certifies infeasibility for that contingency. Unsplittable placement and latency-constrained paths require other constraints and are not solved by this test.

For regional decomposition in section 43, condition on the shared site counts and their failure-adjusted capacity vector. Each regional local-count choice contributes its residual-demand vector indexed by the same named contingencies. Combining regions requires the componentwise sum of these vectors to fit the shared capacity vector, along with regional transfer limits. Retaining the scenario index is necessary: the worst East residual and worst West residual may occur under different site losses, so summing independent maxima can impose a stronger policy than intended.

General separator requirement: a regional boundary must preserve every relevant global resource/capacity constraint and contingency identity. For a finite-horizon problem it must additionally capture intertemporal dependencies crossing that boundary. Feasible local schedules alone are not a certificate of a feasible global schedule. The joint reconstructed witness is checked in the original model.

## 45. Exact numerical site-loss reference result

Normal-operation power for this fixture is

P(k;e,w) = 80 + 90a + 90b + 65c + 50d + e + w watts,

with the demand coefficient 1 W/(request/s) and the stated linear power laws. One-hour state-energy terms therefore have the same numerical values in Wh. The switching term is the sum of each site's cost multiplied by the number of servers changing state. Exchangeability within each site, including whole-site failure behavior, makes the count quotient exact by the lifting argument in section 38.

The exact feasible-state counts and trajectory cardinalities are:

| Slot | Admissible labeled masks | Admissible site-count states |
|---|---:|---:|
| 1 | 190 | 49 |
| 2 | 91 | 22 |
| 3 | 91 | 22 |
| 4 | 105 | 28 |
| Complete trajectories | 165,205,950 | 664,048 |

All adjacent admissible states can transition under the instantaneous switching assumptions. These trajectory cardinalities are products of per-slot counts, not counts of trajectories actually enumerated by the dynamic programs. The representation reduction factor for complete trajectories is approximately 248.786.

Three exact reference calculations agree on the minimum objective of 2,265 Wh:
1. Labeled-mask dynamic programming with explicit server identities, Hamming switching cost and direct regional allocation feasibility for each contingency.
2. Sparse count-state dynamic programming with pairwise predecessor comparison.
3. Dense count-grid dynamic programming using separable one-dimensional minimum sweeps as in section 40.

One optimal reconstructed count trajectory is:

| Slot | Ready counts (A,B,C,D) | State energy (Wh) | Switching energy (Wh) |
|---|---|---:|---:|
| 1 | (0,1,1,1) | 405 | 115 |
| 2 | (1,1,1,1) | 575 | 20 |
| 3 | (1,1,1,1) | 575 | 0 |
| 4 | (1,1,1,1) | 575 | 0 |
| Total | — | 2,130 | 135 |

Always-on state energy is 3,400 Wh, with zero switching cost; the offline optimum is 1,135 Wh lower (33.382353%). A deterministic myopic controller minimizing current state energy plus immediate transition cost gives 2,370 Wh on the same demand trace, with trajectory (0,0,2,2), (1,0,2,2), (0,1,2,2), (0,1,2,2). The offline improvement over this comparator is 105 Wh (4.430380%). Lexicographic ordering breaks ties. The offline solver has future demand information, so this is not an equal-information demonstration of superior online control.

The three solver objective values and the cardinalities were checked at concept creation using temporary arithmetic calculations, including a labeled-mask reference using direct allocation checks rather than the residual inequality test. No production software was created, no RustedDuck kernel was executed, and no energy, runtime or memory measurement was performed.

## 46. Exact computation-count comparison and fair baseline selection

| Reference method | Counted primitive in this fixture | Count |
|---|---|---:|
| Labeled-mask DP | Feasible predecessor/target pair comparisons | 35,316 |
| Sparse count-state DP | Feasible predecessor/target pair comparisons | 2,227 |
| Dense separable count DP | Forward/backward neighboring-cell relaxation steps | 1,728 |

For the first two methods the counts equal first-slot admissible states plus the products of consecutive admissible state counts. For the dense transform, there are 81 grid states, four axes of length three, 27 lines per axis, two forward and two backward relaxations per line, and four time slots: 4*4*27*4 = 1,728.

The sparse count method has approximately 15.858 times fewer predecessor/target pairs than the labeled method. The dense transform uses a different primitive, so its relaxation count cannot be interpreted as a directly comparable wall-clock or energy improvement. These counts omit feasibility filtering, allocation checking, state-energy calculation, initialization, witness storage, lifting and verification. Include all of these in any end-to-end benchmark.

In particular, the dense separable count solver is itself a strong established reference for this restricted transition model. It must not be omitted in a comparison merely because it reduces the apparent benefit of the candidate. A useful additional control is an optimized conventional sparse solver with feasibility precomputation and identical state representation. The proposed research contribution must outperform appropriate strong baselines in total decision cost or solve a previously intractable target instance at verified objective quality. No such result exists yet.

## 47. Coupled-workload research gates and scaling protocol

The next target is a fixed family of instances with variable numbers of sites, workload classes and shared constraints. The conventional max-flow verifier establishes capacity feasibility for each explicit fault scenario. The candidate must preserve its result or return UNKNOWN when a reduction is unsupported.

Proposed controlled experiment factors:
- Number of resource classes and their exchangeable multiplicities; keep count-grid size explicit.
- Regional eligibility density and common capacity bottlenecks.
- Number and size of site failure scenarios, including overlapping fault domains only when modeled explicitly.
- Nonzero startup durations and forbidden transitions, which may invalidate the simple separable transform.
- Sparse, localized telemetry changes versus simultaneous global changes.
- Common forecast inputs, horizon and decision deadline for all online comparisons.

For each run, record the original labeled problem size, count grid size, admitted state count, separator/interface size, contingency checks, computed objective, independently verified witness, lower bound if available, arithmetic work, wall time, peak memory and controller overhead. A reduction that lowers state count but enlarges boundary or verification cost can be a net regression. The benchmark includes cases with no exchangeability or useful separator, and cases where a local update invalidates a global constraint.

Test acceptance:
- Q1: exact objective agreement on all tractable reference instances and valid reconstruction.
- Q2: no false feasibility under any declared single-site contingency in the fixture set.
- Q3: correct rejection of omitted shared bottlenecks, stale input and nonexchangeable resources.
- Q4: independently validated lower/upper bounds when a full optimum is unavailable.
- Q5: positive measured decision-cost or tractability advantage against the strongest appropriate baseline, at equivalent objective quality and service, before making a differentiation claim.

The proposed fixture sizes and parameters are internal evaluation design choices, not Telekom requirements. Freeze the larger test distribution and resource budget before candidate tuning.

## 48. Implementation specification for the next gate

The proposed first executable research artifact is an independent Rust reference and verification harness for P0/P1a/P1 site-loss fixtures. It needs a fixed synthetic input format, exact checked arithmetic, original-model feasibility checks, independently reconstructible decisions and a deterministic result format. Candidate reuse follows verification of the private mathematical modules and relevant branches. Do not copy private code or publish proprietary algorithmic details into this public evaluation repository. No implementation is authorized solely by this concept revision.

A capability inventory must distinguish existing public/standard reference operations from protected research assets and adapters. Confirm exact minimum-cost semantics, identity reconstruction, update invalidation and arithmetic limits before reusing a counting or contraction kernel. Record negative findings privately; do not infer general scheduling functionality from exact aggregation or rank certification.

Outstanding: full relevant branch audit, frozen realistic test distribution and service assumptions, calibrated energy and controller-cost measurement, actual Rust execution, differentiated candidate result, organizer clarification on black-box deliverables and IP, and owner approval before submission.

V7 establishes a non-confidential exact reference model with complete compute-site failure contingencies and independent numerical cross-checks. It does not establish a novel algorithm, carrier-grade resilience, real network energy savings, or superiority of the proprietary stack. No CI, external submission, source transfer or license commitment has been made.


## 49. V8: Incremental exact decision computation

The next research objective is to avoid recomputing an entire finite-horizon scheduling problem when only a limited part of its input changes. The controller must preserve the exact objective and feasibility guarantees of the original reference model. This section establishes a standard, non-confidential dynamic-programming reuse reference, not a claim about a proprietary implementation.

Distinguish three update categories:
- A local change to a demand value, availability constraint or slot cost.
- A change to a transition, eligibility, fault scenario, resource class or policy, potentially affecting many dependent states and slots.
- A rolling-horizon change to the initial state, terminal rule, time grid or forecast. This is not equivalent to a local slot edit.

Every cached result must be tied to the versioned state space, transition costs, feasible-state masks, objective units and policy. A cache entry from an incompatible model is not a valid certificate.

## 50. Exact propagation and reuse criterion

Write the finite-horizon Bellman operator as

F[t](k) = g[t](k) + min_j (F[t-1](j) + c[t](j,k)),

where inadmissible states/transitions have tagged positive infinity. Finite objectives are represented by checked exact arithmetic. For any finite scalar delta and compatible vector v,

B[t](v + delta) = B[t](v) + delta,

with infinity unchanged. This follows by extracting the common constant from the minimum. The statement remains valid for arbitrary finite-state transition graphs; the separable transition law is not required.

Suppose a revised input first affects operator r and last affects operator s. Reuse unchanged prefix values through r-1. Recompute affected rows and subsequent dependent rows. If at some t >= s the revised vector has the same finite support as the cached vector and all finite entries differ by one common delta, the normalized vectors coincide. Provided all remaining operators and the terminal rule are unchanged, induction gives F_new[u] = F_old[u] + delta for every u > t. Thus the remaining optimum objective can be recovered by translation rather than recomputing each suffix row.

If all entries are infinite, handle certified infeasibility separately; subtraction of infinities is undefined. Exact finite support and equality checks are mandatory. A numerical tolerance, hash match without equality verification, same minimum value alone, or agreement on one selected state is not sufficient.

For a fixed state ordering and deterministic tie-breaking that is invariant under additive offsets, unchanged suffix predecessor selections remain valid. Reconstruction must still join the cached suffix to the revised prefix through the selected boundary state. A formerly optimal prefix must not be copied blindly. Independently validate the reconstructed trajectory against the revised model. If the checker traverses the full horizon, include that cost in the end-to-end comparison.

A singleton feasible-state checkpoint guarantees normalized convergence if both old and revised prefixes reach its sole state. This is sufficient, not necessary. Without convergence, recompute the full affected suffix. No constant-time update or general sublinear worst-case guarantee follows.

Counterexample to using only the minimum value: two vectors (0,10) and (10,0) have equal minima, but a subsequent operator whose destination can be reached only from the first state distinguishes them by 10. Consequently equality of minimum objective alone cannot authorize suffix reuse.

## 51. Exact 400-slot incremental reference fixture

Reuse the four-server model of section 32. Each slot is one hour, each ready resource supports 100 requests/s, normal power is 40 + 90n + D W, switching in either direction costs 100 Wh per changed server, and the capacity policy requires one ready spare. Initial count is four; terminal count is unrestricted. Transitions and redistribution remain instantaneous.

The original 400-slot trace consists of 100 repetitions of the demand block (100,100,100,300) requests/s. Each fourth slot forces all four servers ready, so it is a singleton checkpoint. Change only the second slot of the first block from 100 to 200 requests/s. This models an offline forecast revision; it does not assert knowledge of future real demand.

The following exact Bellman table gives the minimum prefix objective in Wh conditional on the ready count. Counts zero and one are inadmissible for every listed slot; a dash denotes infinity.

| Slot | Original n=2 | Original n=3 | Original n=4 | Revised n=2 | Revised n=3 | Revised n=4 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 520 | 510 | 500 | 520 | 510 | 500 |
| 2 | 840 | 920 | 1000 | — | 1020 | 1100 |
| 3 | 1160 | 1330 | 1500 | 1440 | 1430 | 1600 |
| 4 | — | — | 2060 | — | — | 2230 |

The original first-block minimum is 2,060 Wh, achieved by (2,2,2,4). The revised minimum is 2,230 Wh, achieved by (3,3,3,4). Its state energy is 410+510+410+700 = 2,030 Wh; switching energy is 200 Wh. Original block energy and switching are 1,660 and 400 Wh, respectively. All block boundaries have count four, and subsequent demand and transition operators are identical.

At row four the finite support is identical and the sole finite entry increases by 170 Wh. Therefore the exact revised 400-slot optimum equals the original plus 170 Wh.

| Reference metric | Value |
|---|---:|
| Original offline optimum | 206,000 Wh |
| Revised offline optimum | 206,170 Wh |
| Objective increase | 170 Wh |
| Rows in full recomputation from initial state | 400 |
| Rows in standard recomputation starting at the changed slot | 399 |
| Rows requiring Bellman recomputation with exact checkpoint reuse | 3 |
| Unchanged prefix rows reused | 1 |
| Suffix rows reused with additive offset | 396 |
| Reduction relative to changed-slot suffix recomputation | 133 times fewer Bellman rows |
| Fraction of those 399 rows avoided | 396/399 = 99.2481% |

The arithmetic follows from the recurrence and the checkpoint identity; no Rust executable, runtime measurement or physical energy experiment is claimed. The favorable periodic checkpoint structure is an intentional positive-control assumption. A conventional implementation of incremental dynamic programming can achieve the same reuse; this fixture is a correctness oracle, not the proprietary differentiator.

## 52. Multi-region dependency and invalidation design

In a coupled site-loss model, an observation change at one site can modify a global shared-capacity constraint or several contingency checks. Physical locality does not imply algebraic independence. Identify all changed factors and dependent regions before reusing prior results.

For each cached evaluation record its input versions, affected slot range, relevant boundary variables, fault-scenario identities, feasible support and objective definition. If a changed resource alters an equivalence class, reconstruct the class partition and check lifting; do not keep the obsolete quotient. If the shared contingency interface changes, invalidate every dependent regional result. In case of uncertain dependency coverage, reject reuse and execute the conventional full reference path when budget permits.

A subsequent research target is to compare structurally incremental regional evaluation against an already optimized incremental conventional baseline. Reuse of exact mathematical kernels is conditional on confirmed supported domains and witness semantics. Proprietary dependency algorithms, private operator constructions and unpublished proofs are outside this public document.

## 53. Incremental validation and adversarial controls

| ID | Input change | Expected reference behavior |
|---|---|---|
| INC01 | Local demand edit in section 51 | Exact 206,170 Wh, three recomputed rows; reconstruct and verify all actions |
| INC02 | Identical input replay | Identical objective and witness validity; no semantic change |
| INC03 | Same row minimum but different relative state costs | Do not accept the minimum alone as a reuse certificate |
| INC04 | Multiple separated demand edits | No early stop before the last affected operator; verify suffix compatibility |
| INC05 | Site loss changes shared contingency constraint | Invalidate all dependent feasibility results |
| INC06 | Startup delay or identity-specific switching change | Reassess quotient and state sufficiency; reject incompatible cache |
| INC07 | Dense global or rolling-horizon change | Full affected recomputation if required; report overhead |
| INC08 | No normalized convergence before terminal row | Exact full affected-suffix result, no reuse claim |
| INC09 | Infeasible prefix or terminal policy | Tagged infeasibility, no fabricated offset or executable witness |
| INC10 | Stale model version or cache corruption | Reject reused result; independently verify revised model |

The benchmark records prefix rows reused, changed operators, recomputed rows, suffix rows reused, support-comparison cost, invalidation and reconstruction cost, full verifier cost, wall time, peak memory and energy measurement status. Compare against full recomputation, ordinary changed-slot suffix recomputation, and conventional incremental reuse with identical information and checked arithmetic. Evaluate sparse and dense updates, rare and frequent forced checkpoints, and cases where the reused representation is larger than direct execution. Predeclare test distributions and budget before tuning.

A positive arithmetic result does not imply an energy benefit. The complete decision path, including any cache construction, storage, checking, invalidation and fallback, must be measured before claiming savings.

## 54. V8 decision and MVP boundary

The research roadmap now has independently reasoned reference mechanisms for exact state quotienting, constrained feasibility, separable minimum transformations and incremental objective propagation. The next gate is a runnable, independently checked Rust reference harness and a private capability assessment against these standard baselines. Do not equate standard reference mathematics with our proprietary research contribution.

Proposed MVP success requires: exact original-model objective on tractable fixtures; valid lifted schedules; correct invalidation after changed inputs; no stale accepted action; measured improvement against competent conventional alternatives at comparable service and objective quality, or a clearly documented negative result. Confirm the test distribution, interface contract and owner-controlled implementation location before publishing any source.

Rust was not available in the local execution environment during this concept revision; the new numerical example is an analytical calculation with a complete checkable Bellman table, not a Rust benchmark. The existing private capability audit remains incomplete. No implementation, CI, application submission, source transfer or license commitment is made by V8. The proposed synthetic parameters and benchmark gates are internal concept decisions. Organizer confirmation of IP and black-box demonstration terms remains open.
