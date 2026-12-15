# Concept V3 — FruitStack: Energy-Adaptive Telco Edge

Date: 2026-12-15 | Status: mathematical augmentation draft for scope review | Public, non-confidential evaluation outline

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
