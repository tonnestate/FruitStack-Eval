# RustedDuck — Efficient and Trustworthy Mathematical Data Processing for Telecom Networks
## T Challenge 2027 — integrated solution concept V5, owner review draft

16 December 2026. Non-confidential design for review, not an approved submission. The proposal is centered on RustedDuck, not on an internal development or agent platform. Proprietary implementation and unpublished research are excluded. This revision follows a scientific systems-concept structure informed by the public Stanford Memento preprint and other finalist contributions; it is not their private application template.

## Abstract

Telecom networks must process increasingly large, changing data streams, adapt capacity to actual demand and preserve service and trust. Optimizing isolated computation is insufficient if data movement, repeated decisions, security checks and operational transitions erase the gain. We propose RustedDuck as a mathematical database and decision-processing component that aims to reduce unnecessary data and computation while maintaining independently checkable decision semantics and defined security constraints. An edge/telco-cloud resource adaptation case demonstrates the principle. A second dimension of the same decision contract is cryptographic agility and risk-aware operation during the transition to post-quantum cryptography (PQC). Existing finite reference evidence motivates the method; native comparative performance, security integration and operator-specific deployment remain development questions. The intended demonstration uses an owner-operated n8n presentation of actual results, with the operator retaining authority. No claim of global database speed leadership, a cryptographic break, or quantum-proof operation.

## 1. Introduction and contributions

### 1.1 Problem and motivation

A distributed infrastructure repeatedly ingests observations, evaluates service intent, computes placements and resource actions, validates them and measures their effects. Repeated or decision-equivalent changes may create unnecessary computation and data movement. Meanwhile, compromised telemetry, stale policy, unauthenticated actions or vulnerable cryptographic dependencies can undermine otherwise correct optimization. Capacity decisions must preserve availability and latency; cybersecurity policy cannot be traded for energy savings. Existing autoscaling, analytics and security controls are essential comparators, not straw men.

The fundamental question is: **can a mathematical data engine reduce the total work required to make trustworthy, service-preserving network decisions, without losing the information that makes those decisions correct?** The database is the innovation substrate; the network application is the evidence. A faster isolated query is not sufficient.

### 1.2 Contributions to be established

| Contribution | Claim boundary | Required proof or measurement |
|---|---|---|
| C1 Mathematical processing | Admissible reduction and reuse can preserve specified decisions | State precise domain, equivalence and invalidation; independently verify witnesses |
| C2 System efficiency | Avoided work can outweigh representation, lookup, security and verification cost | Native matched comparison and break-even conditions, including negative cases |
| C3 Operational adaptation | Apply the same engine to changing edge demand and constrained resource allocation | Closed-loop causal replay, real outputs, confirmed resource states and service outcomes |
| C4 Trust and resilience | Bind decisions to valid data, policy, authority and cryptographic readiness | Defined threat model; rejection of invalid input/effects; scoped standards-based security and migration evaluation |
| C5 Practical adoption | Complement heterogeneous operator infrastructure through bounded interfaces | n8n demonstration, operator-approved integration plan and attributable cost case |

C1–C5 are contribution labels for this document, not replacement requirement IDs. REQUIREMENTS.md remains authoritative. No new cryptographic algorithm, universal network controller, confidential platform handover or live network access is part of the proposal.

### Competition alignment

The organizer welcomes proposals addressing one or more energy-adaptation capabilities. We select a single coherent contribution, not ten separate developments. The following maps the ten capabilities published for the energy track (official focus page, 16 December 2026).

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

The primary category remains Energy-Adaptable Networks pending owner review. Explainable decisions, safe action spaces and resistance to manipulated inputs also align with Trusted Decisions/Self-Evolving Networks under Next-Generation Products. Cryptographic migration is a cross-cutting resilience contribution, not a claim that the 2027 quantum-network-services topic specifically requires PQC, nor a separate quantum-hardware entry. A change of category or wider application is an owner decision, not inferred here.

## 2. Related work and methodological benchmark

The 2026 Stanford contribution was selected for addressing redundancy in edge/cloud communication using shared knowledge. The later Memento preprint (13 October 2026) describes a retrieval/reference mechanism, derives the conditions under which it pays off, measures an embedded prototype, compares alternatives and identifies limits. It is related research, not verified identical to the contest submission. Our object of preservation is a specified decision and its original-domain constraints, rather than approximate sensor-observation similarity.

[HISTORICAL-CONTRIBUTIONS.md](HISTORICAL-CONTRIBUTIONS.md) now distinguishes public competition descriptions, later technical evidence and inferred design lessons for all twelve 2026 finalists and selected earlier entrants. In particular:
- Daisytuner and Hiverge illustrate focused enabling technologies rather than a complete telco replacement.
- CUBIG, Excalibur, Spotlight and SelfHack illustrate security as a measurable operational capability, not a slogan.
- zTouch, ValueGrid, Companion.energy and Vigilent illustrate observable control, resilience, and economic outcomes.
- The closest technical alternatives include conventional analytical databases, incremental query/decision processing, existing autoscaling and policy/security tooling. Kubernetes node/workload autoscaling and Telekom's existing telco-cloud energy adaptation must be taken seriously.

The paper's sequence is our methodological benchmark: **problem → principle → system → cost model and break-even → implementation → comparative evaluation → limits → conclusion**. This document supplies each section. The remaining proof of novelty and performance must be empirical and specific; we do not claim first invention of data reduction, verification, or autoscaling.

## 3. Mathematical method and system model

### 3.1 Data, decisions and invariants

For snapshot x, policy p and trust context k, define a bounded decision problem by feasible set F(x,p,k) and cost J(a;x,p,k) for action a. The feasible set includes capacity, latency, eligibility, protected contingencies and required security predicates. An action is eligible for separate authorization only if supported by a current original-domain witness. A reduction that preserves a service-only feasible set but changes security eligibility is not decision-preserving.

A sufficient mathematical reuse condition is F(x,p,k)=F(x',p',k') and J(a;x',p',k')=J(a;x,p,k)+b for every feasible a and a constant b independent of a. Then the minimizers coincide: subtracting the two objective values cancels b in every pairwise comparison. This result is elementary and already motivated by the existing finite reference; it does not establish a general new theorem or an efficient test for arbitrary inputs. It does not preserve witness freshness or authority automatically. Recheck affected allocations, version bindings and cryptographic validity. Security-relevant changes (policy, trust anchor, revocation, key/protocol status, integrity of observations) are explicit dependencies. Missing evidence yields UNKNOWN; no reuse based on superficial similarity.

The existing public finite examples establish a narrow reference property. The intended private implementation review identifies compatible mathematical storage, factorization, exact or bounded reduction, dependency-aware reuse and optimized residual execution. Document actual semantics, applicability, costs, correctness checks and invalidation before reuse; no duplicate implementation or disclosure of proprietary methods. Counting/summing does not automatically produce a minimum-cost witness. Existing public concepts V1–V12 and the reference fixtures remain historical evidence under their original assumptions, not current deliverables.

### Operational constraints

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

### 3.2 Security and cryptographic agility as a hard constraint

The threat model is defensive: corrupted or stale observations, forged or replayed decisions, unauthorized writes, inconsistent replicated state, vulnerable public-key dependencies and long-lived confidentiality exposure. A local trust boundary and least-privilege authenticated interfaces are necessary; the database is not a replacement for encryption, network security monitoring, PKI, or operator security policy. A feasible mathematical plan is not necessarily authorized or safe against compromised input.

Q-day is the hypothetical arrival of practical cryptanalysis of deployed public-key schemes; its timing is unknown. The risk to long-retention information exists already through collection now and potential future decryption. NIST's October 2026 migration report and 3 December statement call for faster PQC adoption, especially critical/high-risk systems. GSMA's telecom migration guidance and base-station/security-gateway hybrid-key-exchange prototype provide concrete operator context. No claim that all existing cryptography is broken or all assets become worthless. No quantum computer or offensive cryptanalysis is needed for the proposed defensive work.

The intended database application is cryptographic dependency visibility and policy-constrained resource decisions: record component/service identity, cryptographic profile and evidence provenance, permitted protocol/algorithm profiles, migration status, dependency constraints, data confidentiality horizon and update feasibility. Actual keys, customer data and sensitive network configurations do not belong in the public demonstrator. Unknown profile or unverified evidence remains unknown, not automatically compliant. Crypto-agility permits operator-approved profile transitions without rewriting the mathematical decision contract. Where cryptographic services are used, choose vetted implementations and applicable protocol profiles; NIST FIPS 203 (ML-KEM), FIPS 204 (ML-DSA) and FIPS 205 (SLH-DSA) are established standards, not an assertion that the current database implements or has validated them. Hybrid profiles must be standards/interoperability reviewed; do not design custom cryptography.

| Security property | Observable acceptance evidence (proposed) |
|---|---|
| Authenticity/integrity | Reject invalid or altered observation/action evidence and missing required authentication |
| Freshness and replay resistance | Reject stale snapshot/policy, duplicate effect identity, expired or replayed authorization; reconcile unknown receipt |
| Least privilege | Read-only telemetry access and separately authorized bounded effect; n8n cannot bypass the gate |
| Cryptographic inventory | Known, legacy, migrated and unknown dependency states distinguished; no claim of full inventory without coverage evidence |
| Crypto-agility/PQC readiness | Demonstrate a standards-based profile in a bounded test interface, verify interoperability and record residual dependencies; no certification claim |
| Security-preserving efficiency | Equal security policy for speed/energy comparisons; report signature/key-establishment, verification, transport, storage and migration overhead separately |
| Service continuity | Simulated migration or trust-policy change must preserve declared service or return explicit infeasible/unknown; no downgrade to meet energy target |

Initial demonstration only needs a small synthetic inventory/profile change and negative integrity/freshness cases linked to the same decision workflow. Actual PQC transport testing, library selection, key management and migration constraints require the later approved integration review. This is a proposed design and test plan, not an implemented security capability or evidence of cryptographic security. No attack, secret recovery, unauthorized scanning or private cryptographic research is included.

## 4. Architecture and operational reference

### 4.1 Competition-facing components

| Component | Responsibility |
|---|---|
| RustedDuck | Versioned authoritative logical data, mathematical processing, candidate decision and evidence |
| Independent verification | Check original-domain feasibility, identity, security policy and freshness; no authority by implication |
| Operator-controlled interface | Admit permitted simulated effects, observe confirmed readiness and reconcile uncertain outcomes |
| n8n | Display and connect approved interfaces; visible workflow, no optimizer or trusted authority of its own |
| Telecom service simulator / approved adapter | Represent resource, link, workload and actual service outcomes for evaluation |

Internal development tooling is not a named component, dependency, product or deliverable of the competition. No internal repository, agent architecture, harness or undisclosed research appears in the submission or demonstration. The competition-facing interfaces must remain usable independently. Do not equate this logical separation with proof of implemented integration.

### 4.2 Interface and closed loop

Observe versioned inventory, demand, policy and security evidence; create a consistent snapshot; calculate or reuse a candidate; independently validate the witness; separately authorize the exact action; simulate or apply through an approved operator adapter; observe actual state and service; feed back a new snapshot. Required records include request identity, immutable snapshot and policy version, trust context/evidence, information cutoff, deadline, typed action, objective and bound status, verification result, effect identity, authorization expiry, receipt and actual outcome. Unknown data, expired or inconsistent versions, denied policy or failed verification cannot authorize resource removal. Acknowledgement is not readiness. Retry only after reconciliation; do not assume exactly-once external effects. Full logical contract: [CONTROL-LOOP-CONTRACT.md](CONTROL-LOOP-CONTRACT.md).

A regional edge service with local and shared compute sites is the first bounded use case. Reuse the current four-site 400-slot static references for data correctness and the existing small timed adapter for behavior. A CPU-load replay avoids new GPU/cloud requirements. Ingress restrictions and resource states, not RAN reconfiguration, are included initially.

### Bounded operational reference case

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

#### Required gaps exposed by this concrete case

The existing test adapter already expresses start/dwell/queue/transport and verifies a proposed drain for one nonempty ingress batch. It cannot yet serve as a full controller: zero-demand/no-change, a general verified allocation without a drain, start and sleep admission, pre-admission fault replay, and feedback-driven database decisions are not established. These are precisely scoped missing paths for F2–F4, not a request for a new production optimizer or unrelated features. Implement only after the native prerequisite and reuse audit. The control contract and the foundation gate remain authoritative.

Add one trust-policy change in the same design: a previously eligible resource/path becomes ineligible under an updated cryptographic policy. The database must invalidate affected decisions and produce a valid alternative or explicit infeasible/unknown outcome. No new independent product, cryptographic algorithm or live service is required. This is a conceptual negative control, not a completed fixture.

### 4.3 n8n presentation contract

The visual sequence is Observation → Intent/Trust Policy → Native Decision → Independent Verification → Operator Admission → Simulated Effect → Feedback → Matched Evaluation. Display actual inputs, versions, candidate/negative status, reused/recomputed work, verified constraints, observed state, service, modeled energy and measured processing costs. Never show a hand-picked result as actual engine output. A completed n8n workflow is not evidence that an action was correct. Separate authorized simulation from read-only display. Use normal API integration only after auditing existing backend interfaces, installed n8n version and licensing. Do not publish workflow secrets or internal control mechanisms. No paid service or commercial embedding authorized; n8n use/edition and terms remain open. The core is independent of presentation.

## 5. End-to-end cost and break-even model

Following the methodological lesson from Memento, formulate conditions for benefit rather than assuming acceleration. For a fixed policy, security level, service quality, workload and hardware, let p be the fraction of cases for which a prior decision can be safely reused. Let B be the measured mean cost of the same decision through the baseline full path; H be candidate hit cost including independent freshness/security/witness checks; M be candidate miss cost including full computation and validation; R be additional per-decision amortized representation, maintenance and invalidation cost not already counted in H or M. Use one unit and non-overlapping accounting for each independent metric.

Expected candidate cost = R + p H + (1-p) M.

If M>H, benefit requires p > (R+M-B)/(M-H). If M=H, compare R+M directly to B; if M<H, the interpretation reverses and increased reuse is not automatically beneficial. A threshold outside [0,1] indicates always-beneficial or unattainable behavior under the stated constant-cost approximation, with strict equality treated as no benefit. In heterogeneous workloads measure costs by class or per observation; do not assume p alone predicts benefit. These are a generic accounting derivation and hypotheses, not claimed native measurements. Charge cold start, dependency changes, materialization, verifier, trust checks and synchronization; a miss cannot weaken required security. Test cases near the threshold and where reuse fails.

For the operational system, integrate power over confirmed resource-state durations and count any separate switching/transfer cost once. Compare controlled infrastructure energy, decision-pipeline energy, cryptographic overhead and service outcome at matched load and security policy. Modeled Wh/J remain separate from host CPU time, memory, wall-clock latency and bytes. Physical energy requires instrumentation or a justified calibration and clear boundary. No CPU-to-joule conversion, invented hardware, or extrapolation from changed workload. Security constraints remain hard constraints, not cheap objective penalties.

Economic assessment uses operator-confirmed duty cycle, tariffs, cost of active capacity, integration, operation, security migration and verification. Annual net benefit = attributable annual energy/capacity/operational savings less incremental recurring cost and amortized one-time implementation cost. State each input, range and owner; if inputs absent, report symbolic break-even only. Do not promise procurement, recurring revenue, fleet-wide savings or avoided breach costs. The prospective buyer/operator is a telco-cloud/edge infrastructure owner with service reliability and security owners reviewing adoption.

## 6. Implementation plan and boundaries

No new implementation in this revision. Existing RustedDuck build, reference checker, native Rust test runner and timed adapter are the starting assets; SQLite runs are auxiliary reference evidence, not the production engine. Inspect current main and relevant branches privately before any change, reuse existing functionality and verify semantic compatibility. Do not introduce a parallel database, scheduler, agent platform or crypto implementation. New backend programming in Rust. Local existing builds, no CI, GPU dependency or paid cloud.

Use F0–F5 in REQUIREMENTS.md: reproducible build → native frozen input/result regression → actual database-produced candidate → independent original-domain verification → observed closed loop → matched end-to-end benefit. Add security validation to those existing gates, not a separate speculative system. The first accepted result may be a bounded correct decision even if optimality is unknown. Any reference candidate preloaded for test purposes is not proof of actual engine decision generation. Actual telemetry, profiles and integration parameters remain subject to mentor/operator agreement.

The proposal remains flexible: confirm the methodological foundation and security scope with the owner before further narrow code changes. A potential pilot progresses from local replay to approved read-only shadow assessment and only then to separately authorized bounded deployment. No assumption of direct operator-network access or source disclosure.

## 7. Comparative evaluation design

### 7.1 Research questions and comparison axes

| Question | Controlled comparison | Primary evidence |
|---|---|---|
| RQ1 Correctness | Original reference vs reduced/reused native path | Exact result/witness/invalidations; bad input and stale evidence rejected |
| RQ2 Database contribution | Same policy, solver semantics, security profile and input on conventional analytical engine and RustedDuck | p50/p95/p99 latency, throughput, CPU, peak memory, bytes, measured energy if available; full setup/update/verification |
| RQ3 Decision contribution | Same engine/information/service/security with competent conventional controller vs candidate policy | Delivered service, readiness, transitions, modeled energy and decision cost |
| RQ4 Adaptation | Low, rising, peak, falling and idle workload; relevant/irrelevant changes | Valid decision, updated witness, confirmed effect and repeated feedback |
| RQ5 Security | Approved test identities, policy versions, legacy/required profile transitions and malformed/replayed inputs | Correct denial/unknown behavior, dependency coverage, no unauthorized simulated effect, crypto overhead and interoperability |
| RQ6 Applicability | Vary workload size, redundancy, cache state, deadlines and transition overhead | Break-even region, negative results, no universal fastest claim |

Baselines: conventional autoscaling with equal knowledge and tuned parameters; appropriate analytical DB with ordinary compression/incremental processing; always-on only as sanity reference; actual integrated RustedDuck without speculative fast paths and with justified native paths; exact offline optimum for tractable instances as an oracle, never a causal competitor. Apply identical security requirements to comparisons; an unprotected baseline is not evidence of faster security-preserving operation. A separate transition study can compare approved classical and PQC/hybrid profiles at the declared policy and identify extra cost without representing the classical profile as equally quantum resistant.

### 7.2 Workload and measurement protocol

Pin versions, hardware, flags, thread count, data type, semantics, information horizon, deadlines, trial count and memory/energy boundary. Report raw results and variability; include cold/warm runs, data preparation, cache invalidation, materialization, cryptographic operations and independent verification. Measure each pipeline separately and complete end-to-end latency; do not multiply speedups. Keep offered, completed, rejected, expired, lost, queued and in-transit work reconciled; completion-only latency cannot hide loss. Record all decisions including failed and unknown outcomes. For resilience test declared single-fault pre-admission cases and separately label mid-flight losses. Report modeled versus measured metrics and the exact boundary. Report failures and no-benefit regimes as results. The existing fixtures are reused before any new workload.

### 7.3 Current evidence register

| Evidence | Actual level and scope |
|---|---|
| Exact four-site finite reference | Under declared synthetic static assumptions: 217095 Wh original optimum; 215895 Wh revised-demand optimum. Difference is changed demand, not efficiency gain. |
| Candidate and certificate checks | Documented auxiliary SQLite regression; 16 original verdicts and five corrupted-bound rejection controls. 243 labels, 5777 inequalities, 28 period-boundary checks. |
| Scale | 26001 paired observations, 66 expected result rows; independent four-site cases, not a coupled massive network. |
| Recent regression extensions | Source includes handoff, binding and horizon checks; native suite expects 34 regression + 66 scale rows. No native pass. |
| Timed adapter | Rust source and 23 specified tests; not compiled/executed in documented evaluation environment. |
| Production database integration | Native build and actual candidate path open; no validated speed leadership. |
| Security | Threat model, public standards and acceptance design only; no new PQC capability or test results claimed. |
| Operator deployment and n8n | Logical proposal only, not operator-confirmed or executed. |

Historical evidence statements in the repository are retained with their actual scope and do not become native measurements. No tests were run for V5.

## 8. Discussion, limits and risk

Database-level mathematical reduction cannot guarantee relevance under arbitrary change. Reuse can be slower after verification, changes in policy or low redundancy. A bounded mathematical witness is not cryptographic authenticity. Cryptographic protection requires correct protocols, keys, implementations and operational processes; standards adoption is not a guarantee of absolute security. No confirmed Q-day date or proof of general cryptographic break. Protected failures and service objectives must be defined; no safe action may exist. Unknown resource state, uncertain trust or delayed startup may prevent optimization. Operator constraints, real network data and technology agreements remain absent. Benchmark-specific improvement does not prove global database superiority.

The evidence boundary matters commercially: security claims need a threat model and actual tests; energy claims require equivalent service and security; scalability requires measured resource bounds. Do not claim readiness based on a workflow screenshot. Keep the product valuable even when a proposed reduction is unavailable. The security model and visual workflow may be adjusted after owner review, without changing the existing official requirements.

## 9. Development, submission and joint review

The initial submission is an English, non-confidential outline aligned to the official 2027 requirements. If selected, target the FAQ's tangible MVP expectation, mentor-guided development, pitch, live demo and exhibition. Review actual fields, eligibility, third-party rights, background IP, conditional licensing/first refusal and allowed demo before entering the portal. The organizer's published rules do not establish an approved exemption from source or IP obligations. No acceptance or submission authorized.

Work stages: complete historical comparison and owner review → close P0 submission/rights questions → align core product, security scope and discriminating experiment → actual native integration and tests → matched performance/security evaluation → mentor-tailored demonstration and TCO case. Do not redefine competition goals; map decisions to existing C/I/J/A/E/F IDs and proposed internal S IDs. [GAP-ANALYSIS.md](GAP-ANALYSIS.md) names remaining gaps and ownership. [APPLICATION-DRAFT.md](APPLICATION-DRAFT.md) is a modular English outline, not the actual portal form.

**Owner review decisions:** confirm one primary focus and the security-as-hard-constraint scope; confirm the disclosed product boundary (RustedDuck, operator interface, independent verification, n8n only); agree whether the small inventory/profile demonstration is the security evidence for the MVP; select the eventual measured comparator/workload after native and operator evidence. No private methods need to be described publicly to resolve these decisions.

## 10. Conclusion

Our proposed contribution is a bounded and testable application of a mathematical database to efficient, trustworthy telecom decisions. The methodological objective is to show when the system pays off, under which service/security constraints, and when it does not. This is more fundamental than an autoscaling application and more credible than an unsupported performance or quantum-safety claim. The design is ready for joint review, not final technical or competition acceptance.

Sources: [2027 focus](https://t-challenge.com/), [rules](https://t-challenge.com/rules/), [FAQ](https://t-challenge.com/faq/); [Stanford interview](https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/); [Memento, arXiv:2610.19227](https://arxiv.org/abs/2610.19227); [NIST PQC](https://csrc.nist.gov/Projects/Post-Quantum-Cryptography); [NIST IR 8547](https://csrc.nist.gov/pubs/ir/8547/final); [NIST 3 December 2026 statement](https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security); [GSMA PQ.03](https://www.gsma.com/newsroom/gsma_resources/pq-03-post-quantum-cryptography-guidelines-for-telecom-use-cases/); [GSMA PQ.06](https://www.gsma.com/solutions-and-impact/technologies/security/gsma_resources/implementation-and-prototype-verification-of-post-quantum-use-casehybrid-key-exchange-pq-06/).

This revision changes concept structure and public-facing boundaries only. No private research details, code, tests, CI, portal action, live operation or legal commitment.
