# RustedDuck — Efficient and Trustworthy Mathematical Data Processing for Telecom Networks
## T Challenge 2027 — integrated research concept V7 — operator strategy and application fit

16 December 2026. Non-confidential design for review, not an approved submission. The proposal is centered on RustedDuck, not on an internal development or agent platform. Proprietary implementation and unpublished research are excluded. This revision follows a scientific systems-concept structure informed by the public Stanford Memento preprint and other finalist contributions; it is not their private application template.

## 0. Controlling scope correction — operator needs first

**TC-004 update, 16 December 2026:** [Network study section 7.7](TELEKOM-NETWORK-STUDY.md#77-economic-and-intelligent-network-optimization--consolidated-tc-004-research-direction) controls current research positioning and architectural independence. Primary research alignment is AI-Native & Resilient Networks; Energy-Adaptable Networks is complementary. The previous edge resource-adaptation case remains a bounded mathematical reference and potential energy experiment, not the sole competition objective. The research theme is Minimum Necessary Computation for Autonomous Telecom Networks: reduce unnecessary data processing, communication, model inference and infrastructure expenditure subject to service, quality and security constraints. The standalone competition contribution is RustedDuck. Its existing Knowledge Graph and mathematical reasoning capabilities remain inside the database. Proprietary internal agent allocation, verification, authority and orchestration services are excluded in full, including embedded, indirect and transitive runtime dependencies. Operator-controlled interfaces retain model invocation, independent admission, authorization, actuation and confirmation. Any independently scoped external adapter requires explicit approval. Do not duplicate excluded services to bypass the boundary. No private source, internal architecture or unpublished methods may be disclosed. The energy-track mapping below is retained for complementary research only; final portal selection and application require separate approval.

Read [OPERATOR-STRATEGY.md](OPERATOR-STRATEGY.md) before the technical sections. The 2027 competition and actual operator capabilities determine the research question. RustedDuck is the product to be evaluated; optimizing its internals or demonstrating database speed superiority is explicitly excluded as a competition objective. Earlier reference mathematics and experiments are retained only as conditional supporting methods and bounded illustrations. No assumption of performance improvement, and no new database tuning work.

The operator already has UDP (with BigQuery among its reference-platform components), HTC, OCA/OCAS, RAN Guardian, MINDR, and security partnerships. The AI Investor Day material of 5 October 2026 also lists n8n in an illustrative partner ecosystem. Our task is to identify one useful complementary data-processing operation, not duplicate their platform. The MeeC technical paper's future-work section identifies better capacity forecasting and live energy telemetry integration as explicit directions. These are questions to investigate, not verified procurement gaps. The near-term working question is a read-only, service-bound assessment of proposed energy/capacity changes using versioned evidence, with security checks; this selection is provisional pending owner/mentor validation. It is a historical reference case within the complementary energy research, not a confirmed operator integration.

The evidence hierarchy is operator task and result first, mathematical validity where required, native system viability (including latency/resource costs) as a feasibility check, and only then any carefully delimited economic conclusion. No benchmark or internal algorithm improvement can by itself establish the operator benefit. If the task is already adequately solved, lacks accessible data, or fails viability constraints, reject or narrow it. The prior technical sections are subordinate to this rule. No reimplementation of orchestration, monitoring, agent platforms or cryptographic services; no unapproved internal disclosure.

## Abstract

Telecom networks must process increasingly large, changing data streams, adapt capacity to actual demand and preserve service and trust. Optimizing isolated computation is insufficient if data movement, repeated decisions, security checks and operational transitions erase the gain. We propose RustedDuck as a mathematical database and decision-processing component that aims to reduce unnecessary data and computation while maintaining independently checkable decision semantics and defined security constraints. An edge/telco-cloud resource adaptation case is proposed to test the principle. A second dimension of the same decision contract is cryptographic agility and risk-aware operation during the transition to post-quantum cryptography (PQC). Existing finite reference evidence motivates the method; native comparative performance, security integration and operator-specific deployment remain development questions. The intended demonstration uses an owner-operated n8n presentation of actual results, with the operator retaining authority. No claim of global database speed leadership, a cryptographic break, or quantum-proof operation.

## 1. Introduction and contributions

### 1.1 Problem and motivation

A distributed infrastructure repeatedly ingests observations, evaluates service intent, computes placements and resource actions, validates them and measures their effects. Repeated or decision-equivalent changes may create unnecessary computation and data movement. Meanwhile, compromised telemetry, stale policy, unauthenticated actions or vulnerable cryptographic dependencies can undermine otherwise correct optimization. Capacity decisions must preserve availability and latency; cybersecurity policy cannot be traded for energy savings. Existing autoscaling, analytics and security controls are essential comparators, not straw men.

The fundamental question is: **can a mathematical data engine reduce the total work required to make trustworthy, service-preserving network decisions, without losing the information that makes those decisions correct?** The database is the innovation substrate; the network application is the evidence. A faster isolated query is not sufficient.

### 1.2 Contributions to be established

| Contribution | Claim boundary | Required proof or measurement |
|---|---|---|
| C1 Mathematical processing | Admissible reduction and reuse can preserve specified decisions | State precise domain, equivalence and invalidation; independently verify witnesses |
| C2 Operational suitability | The selected data-processing operation meets the task's practical resource and timing constraints | Actual bounded task measurements; not a claim of database speed superiority |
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

The primary area is network/compute orchestration and the closely related telco cloud use case. The official page separately identifies eight areas of particular interest: 1 and 6 are our direct targets; 5 and 7 are possible later application contexts (not deliverables); 2, 3, 4 and 8 remain outside this entry. The ten capability rows above are not eight additional projects or mandatory eligibility conditions. The organizer's success criterion is adaptive operation over changing demand, not merely a one-off efficiency percentage. Adaptive core, radio access, 6G signaling, new hardware and distributed AI training are not independent deliverables. Collaboration with existing systems is part of the design, not proof of multi-vendor deployment. These energy-specific criteria apply to the complementary energy research only; the controlling TC-004 primary alignment is defined in Section 0. No second standalone product is proposed.

The primary research alignment is AI-Native & Resilient Networks; Energy-Adaptable Networks remains complementary. The precise portal selection requires applicant approval. Explainable decisions, safe action spaces and resistance to manipulated inputs also align with Trusted Decisions/Self-Evolving Networks under Next-Generation Products. Cryptographic migration is a cross-cutting resilience contribution, not a claim that the 2027 quantum-network-services topic specifically requires PQC, nor a separate quantum-hardware entry. A change of category or wider application is an owner decision, not inferred here.

### 1.3 Scope and research boundary

The research object is the database-centered processing of trustworthy operational decisions. The initial application is deliberately bounded to one edge/telco-cloud service and its existing reference traces. Resource activation, trust-policy changes and optional agent-assisted interpretation are test dimensions of that same application, not three independent products. Do not equate the ability to process network data with an ability to manage the complete network.

The competition's official Energy-Adaptable Networks description requires demand-sensitive resource operation rather than merely an efficient software component; therefore both database-level costs and the resulting infrastructure behavior matter. Explainability and resistance to manipulation are relevant to the separately published trusted-autonomy topic, but this proposal does not claim Level-5 autonomous network operation. PQC readiness is a cross-cutting defensive requirement and not a quantum-network-services proposal. This interpretation was rechecked against the official 2027 focus on 16 December 2026.

The commercial objective is to establish a reason for an operator to evaluate or adopt RustedDuck. That objective must not determine the scientific outcome. A finding of equivalence, limited applicability or inferior total cost is admissible. No selected workload, architecture detail, agent count or optimization mechanism is final solely because it appears in this concept.

### 1.4 Research propositions and epistemic status

Distinguish a mathematical statement, which must follow from its assumptions, from an empirical hypothesis, which must survive a specified experiment. The fundamental proposition in section 3 is a sufficient condition for decision reuse, not a discovery of a new general principle. The empirical contribution is whether an existing database capability supports a useful and defensible operator assessment beyond what the current workflow already provides. Lower internal processing cost is neither presumed nor required as the research contribution.

| ID | Hypothesis (not a result) | Null or disconfirming outcome | Evidence required |
|---|---|---|---|
| H1 | An admissible reduced representation permits correct decisions and valid reconstructed witnesses in the bounded domain | Any counterexample to a claimed exact invariant; unsupported witness or invalid reuse | Proof of the precise transformation, independent checks and exhaustive finite tests where tractable |
| H2 | RustedDuck can perform the selected operator assessment within its agreed timing, resource and integration constraints | Failure of an applicable feasibility requirement or no useful contribution to the operator task | Actual task outputs and bounded full-path resource/latency measurements against stated requirements; no database optimization program |
| H3 | Database-produced decisions support useful energy adaptation under matched service and information | No energy benefit relative to the competent controller, or service/contingency degradation | Causal replay, confirmed effects, comparable service and modeled or measured energy with explicit boundary |
| H4 | Required trust and security constraints can be enforced without losing decision correctness; crypto-agility changes can be handled explicitly | An admitted unauthorized action, missed relevant policy change, invalid cryptographic evidence accepted, or failed interoperability | Defined threat model, independent negative tests, approved standard profile and residual-risk accounting |
| H5 | An optional bounded agent improves one identifiable task relative to a deterministic implementation | No quality/cost benefit, unsafe proposals, unacceptable latency or reproducibility | Isolated agent/no-agent comparison using identical data, policy, budget and verification |
| H6 | Any measured advantage supports a credible operator adoption case | Integration or operating costs erase the benefit, or operator requirements cannot be met | Explicit break-even/TCO calculation and agreed deployment dependencies |

H1 is not statistically confirmed by sampling; finite testing establishes only the tested domain unless accompanied by a proof. H2–H6 are empirical or application-dependent. No overall percentage of research success is assigned. All six can be assessed without constructing a new general agent framework. H5 is optional; it is dropped if it adds no measurable value.

## 2. Related work and methodological benchmark

The 2026 Stanford contribution was selected for addressing redundancy in edge/cloud communication using shared knowledge. The later Memento preprint (13 October 2026) describes a retrieval/reference mechanism, derives the conditions under which it pays off, measures an embedded prototype, compares alternatives and identifies limits. It is related research, not verified identical to the contest submission. Our object of preservation is a specified decision and its original-domain constraints, rather than approximate sensor-observation similarity.

[HISTORICAL-CONTRIBUTIONS.md](HISTORICAL-CONTRIBUTIONS.md) now distinguishes public competition descriptions, later technical evidence and inferred design lessons for all twelve 2026 finalists and selected earlier entrants. In particular:
- Daisytuner and Hiverge illustrate focused enabling technologies rather than a complete telco replacement.
- CUBIG, Excalibur, Spotlight and SelfHack illustrate security as a measurable operational capability, not a slogan.
- zTouch, ValueGrid, Companion.energy and Vigilent illustrate observable control, resilience, and economic outcomes.
- The closest technical alternatives include conventional analytical databases, incremental query/decision processing, existing autoscaling and policy/security tooling. Kubernetes node/workload autoscaling and Telekom's existing telco-cloud energy adaptation must be taken seriously.

The paper's sequence is our methodological benchmark: **problem → principle → system → cost model and break-even → implementation → comparative evaluation → limits → conclusion**. This document supplies each section. The remaining proof of novelty and performance must be empirical and specific; we do not claim first invention of data reduction, verification, or autoscaling.

### 2.1 Scientific prior art and differentiation tests

Historical challenge winners are useful for problem framing and presentation, but cannot substitute for the database research literature. The following sources establish relevant prior art, not a complete systematic novelty search:

| Reference | Established idea | Required distinction or comparator |
|---|---|---|
| Dar et al., Semantic Data Caching and Replacement, VLDB 1996 | Describe cached data semantically and query the missing part | Semantic reuse is not new; compare ordinary semantic cache and remainder-query behavior where applicable |
| Koch et al., DBToaster, VLDB Journal 2014 | Higher-order incremental view maintenance for changing databases | Incremental and mathematical differencing are established; measure update, state and maintenance costs of a competent incremental path |
| Lee et al., Memento, arXiv 2026 | Reference-based communication using recurring observations | Different preserved object and evaluation target; no direct superiority comparison across unrelated workloads |
| Existing operator autoscaling and cloud lifecycle management | Demand-dependent capacity and placement | Compare actual policy behavior and overhead, not merely always-on operation |

Sources: [Dar et al., bibliographic record](https://www.vldb.org/dblp/db/conf/vldb/DarFJST96.html); [DBToaster, publication record](https://www.research.ed.ac.uk/en/publications/dbtoaster-higher-order-delta-processing-for-dynamic-frequently-fr/); [DBToaster preprint](https://arxiv.org/abs/1207.0137); [Memento preprint](https://arxiv.org/abs/2610.19227).

Do not claim that a general abstraction, a database implemented in Rust, exact computation, compression, or mathematical notation is novel by itself. A credible novelty claim needs a precise statement of the supported operation and assumptions, a literature search at that level, a comparison with an existing method, and an experimentally distinguishable advantage or a proven additional property. The present concept has not established this. Any private implementation inventory or non-public proof remains in an owner-controlled location, outside this public proposal.

## 3. Mathematical method and system model

### 3.1 Data, decisions and invariants

For snapshot x, policy p and trust context k, define a bounded decision problem by feasible set F(x,p,k) and cost J(a;x,p,k) for action a. The feasible set includes capacity, latency, eligibility, protected contingencies and required security predicates. An action is eligible for separate authorization only if supported by a current original-domain witness. A reduction that preserves a service-only feasible set but changes security eligibility is not decision-preserving.

A sufficient mathematical reuse condition is F(x,p,k)=F(x',p',k') and J(a;x',p',k')=J(a;x,p,k)+b for every feasible a and a constant b independent of a. Then the minimizers coincide: subtracting the two objective values cancels b in every pairwise comparison. This result is elementary and already motivated by the existing finite reference; it does not establish a general new theorem or an efficient test for arbitrary inputs. It does not preserve witness freshness or authority automatically. Recheck affected allocations, version bindings and cryptographic validity. Security-relevant changes (policy, trust anchor, revocation, key/protocol status, integrity of observations) are explicit dependencies. Missing evidence yields UNKNOWN; no reuse based on superficial similarity.

The existing public finite examples establish a narrow reference property. The intended private implementation review identifies compatible mathematical storage, factorization, exact or bounded reduction, dependency-aware reuse and optimized residual execution. Document actual semantics, applicability, costs, correctness checks and invalidation before reuse; no duplicate implementation or disclosure of proprietary methods. Counting/summing does not automatically produce a minimum-cost witness. Existing public concepts V1–V12 and the reference fixtures remain historical evidence under their original assumptions, not current deliverables.

### 3.1.1 Decision quality, uncertainty and evidence

Keep three objects distinct: the optimum of the declared model, the actually produced candidate, and the independently checked original-domain witness. For a finite feasible set F and minimization objective J, let L be a valid lower bound on the optimum and U the independently evaluated objective of a feasible candidate. Then L <= J* <= U. The absolute certified gap is U-L in the objective's units; a bound is not a measurement of actual operational loss. Equality certifies optimality only under the exact declared model. Without a verified lower bound, a candidate may be feasible but its distance from optimality is unknown. Relative gaps require a declared positive denominator; zero or negative objective values must not produce meaningless percentages.

The exact equivalence in section 3.1 preserves the set of minimizers but does not choose between tied actions, ensure deterministic tie-breaking, preserve an external allocation witness, or grant an execution right. For an approximate reduction, if the feasible set is unchanged and |J(a)-Jhat(a)| <= epsilon uniformly on F, a feasible candidate minimizing Jhat within delta >= 0 satisfies J(a_candidate)-J* <= 2 epsilon + delta. Proof: apply the uniform bound to the returned candidate, the delta-optimality inequality, and the uniform bound to a true optimum. This elementary inequality assumes a finite nonempty F, an attained optimum, and an independently justified uniform error bound. It gives no guarantee if feasible sets differ. It is not a claim that the current implementation produces epsilon or delta certificates.

For uncertain demand or observation, a feasible nominal plan is not a robust plan. Let Ux be a declared set of admissible input states. Robust feasibility means a selected action satisfies the applicable original constraints for every state in Ux, with contingency allocations permitted only under the information and recourse assumptions of the model. If Ux is absent or not justified, do not claim a robust or probabilistic guarantee. Forecasts are not actual future observations; test cutoff and lead time explicitly. Verification must distinguish invalid, incomplete, untrusted and merely infeasible inputs.

These conditions define an evidence contract, not a new solver, representation or unpublished algorithm. The existing finite reference uses exact rather than approximate semantics. Introducing an approximate or uncertainty-aware path is out of the initial implementation scope unless a defined requirement and owner review justify it.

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

For a bounded first security experiment, propose a small synthetic inventory/profile change and negative integrity/freshness cases linked to the same decision workflow. This is not sufficient evidence for general network security or PQC readiness. Actual PQC transport testing, library selection, key management and migration constraints require the later approved integration review. This is a proposed design and test plan, not an implemented security capability or evidence of cryptographic security. No attack, secret recovery, unauthorized scanning or private cryptographic research is included.

### 3.3 Trust claims and their limits

Separate four distinct questions. (1) Is the candidate mathematically feasible under the supplied model? (2) Are observations and policy authenticated, complete enough, and current? (3) Is the effect independently authorized and reconciled? (4) Are the underlying cryptographic protocols and implementations suitable for the specified threat model? No one answer implies the others. A valid signature does not establish that the signed sensor report is factually accurate or that its source is uncompromised. A mathematical witness does not establish origin or confidentiality. A PQC-compliant algorithm does not establish secure key management, protocol interoperability or overall system security.

State the trusted computing boundary, trust anchors, attacker assumptions, data provenance and residual risks before testing. The initial research claim concerns bounded policy enforcement and integrity/freshness checks. Actual protection of network traffic, endpoints and stored data remains dependent on approved operator security services and protocols. Include false rejection of legitimate actions and resulting service cost, not only rejection of invalid input. No attempt to exploit real systems or recover secrets; use synthetic and authorized test data only.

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

### 4.4 Optional bounded agent participation

Agent use is an owner-directed research option, not a necessary component of mathematical processing and not a disclosure of internal development systems. Consider only tasks where a language model or other agent has a defined input/output contract and a non-agent comparator. Candidate roles within the existing workflow are interpreting unstructured service intent into a proposed structured policy, or explaining an already verified result and its limitations. The initial deterministic decision loop remains fully usable without an agent.

Treat proposed agent outputs as untrusted data. Structured constraints, policy changes, decision feasibility and effect admission must remain separately validated. No agent can certify its own output, change mandatory security constraints, or issue direct network effects. Agent responses are not evidence of optimum or authenticity. Missing confidence or conflicting intent yields explicit abstention or operator review. Include model/version, input provenance, applicable permissions, latency, request cost and token consumption (where applicable) in the evaluation; do not infer energy from tokens. Evaluate correctness of extracted constraints, unsupported assertions, abstention, malformed/injected input resistance within a bounded authorized test, and overall task cost. Agent inclusion is contingent on H5; no extra framework, model training, public internals or external paid service is authorized. n8n may display the optional verified steps, but workflow execution itself is not a proof.

## 5. End-to-end cost and break-even model (conditional analytical support, not primary evidence)

Following the methodological lesson from Memento, formulate conditions for benefit rather than assuming acceleration. For a fixed policy, security level, service quality, workload and hardware, let p be the fraction of cases for which a prior decision can be safely reused. Let B be the measured mean cost of the same decision through the baseline full path; H be candidate hit cost including independent freshness/security/witness checks; M be candidate miss cost including full computation and validation; R be additional per-decision amortized representation, maintenance and invalidation cost not already counted in H or M. Use one unit and non-overlapping accounting for each independent metric.

Expected candidate cost = R + p H + (1-p) M.

If M>H, benefit requires p > (R+M-B)/(M-H). If M=H, compare R+M directly to B; if M<H, the interpretation reverses and increased reuse is not automatically beneficial. Let q=(R+M-B)/(M-H) when M!=H. If M>H and q<0, all p in [0,1] yield strictly lower cost; if q>=1, none do; if 0<=q<1, exactly p>q qualifies. If M<H the inequality reverses: q>1 means all p qualify, q<=0 means none qualify, and 0<q<=1 requires p<q. Equality never demonstrates a strict benefit. This is a linear accounting model, not a distributional or latency-tail guarantee. In heterogeneous workloads measure costs by class or per observation; do not assume p alone predicts benefit. These are a generic accounting derivation and hypotheses, not claimed native measurements. Charge cold start, dependency changes, materialization, verifier, trust checks and synchronization; a miss cannot weaken required security. Test cases near the threshold and where reuse fails.

For the operational system, integrate power over confirmed resource-state durations and count any separate switching/transfer cost once. Compare controlled infrastructure energy, decision-pipeline energy, cryptographic overhead and service outcome at matched load and security policy. Modeled Wh/J remain separate from host CPU time, memory, wall-clock latency and bytes. Physical energy requires instrumentation or a justified calibration and clear boundary. No CPU-to-joule conversion, invented hardware, or extrapolation from changed workload. Security constraints remain hard constraints, not cheap objective penalties.

Economic assessment uses operator-confirmed duty cycle, tariffs, cost of active capacity, integration, operation, security migration and verification. Annual net benefit = attributable annual energy/capacity/operational savings less incremental recurring cost and amortized one-time implementation cost. State each input, range and owner; if inputs absent, report symbolic break-even only. Do not promise procurement, recurring revenue, fleet-wide savings or avoided breach costs. The prospective buyer/operator is a telco-cloud/edge infrastructure owner with service reliability and security owners reviewing adoption.

### 5.1 Matched energy and service accounting

Use the same offered workload, service requirement, security policy and observation interval for the candidate and baseline. Before computing a ratio, check the service and security acceptance predicates. Define net modeled infrastructure benefit as E_base-E_candidate, and a relative reduction only for positive E_base. If actual decision energy can be measured under a disjoint boundary, add it to each total before comparison. Otherwise report decision CPU time, memory, latency and bytes separately. A difference in simulated power does not establish a physical energy saving, and fewer database operations do not establish lower system energy. Report cold start and terminal state; a controller ending in an inexpensive but operationally unsuitable state cannot claim a sustained saving based only on the short window.

For economics, let I be incremental one-time investment and N annual attributable recurring savings minus annual incremental recurring cost. A simple undiscounted payback I/N is defined for I>=0 and N>0; N<=0 gives no positive finite payback under the constant-flow assumption. If the analysis requires a discount rate, use discounted cash flows and explicit horizon rather than treating payback as net present value. No values are assigned in the absence of operator inputs. Energy prices, integration work, required hardware, software licensing, security operations, reliability and maintenance are separate terms; do not count capacity or energy savings twice. This is a sensitivity model, not a commercial forecast.

## 6. Implementation plan and boundaries

No new implementation in this revision. Existing RustedDuck build, reference checker, native Rust test runner and timed adapter are the starting assets; SQLite runs are auxiliary reference evidence, not the production engine. Inspect current main and relevant branches privately before any change, reuse existing functionality and verify semantic compatibility. Do not introduce a parallel database, scheduler, agent platform or crypto implementation. New backend programming in Rust. Local existing builds, no CI, GPU dependency or paid cloud.

Only after operator-fit review and owner approval, use F0–F5 in REQUIREMENTS.md: reproducible build → native frozen input/result regression → actual database-produced candidate → independent original-domain verification → observed closed loop → matched end-to-end benefit. Add security validation to those existing gates, not a separate speculative system. The first accepted result may be a bounded correct decision even if optimality is unknown. Any reference candidate preloaded for test purposes is not proof of actual engine decision generation. Actual telemetry, profiles and integration parameters remain subject to mentor/operator agreement.

The proposal remains flexible: confirm the methodological foundation and security scope with the owner before further narrow code changes. A potential pilot progresses from local replay to approved read-only shadow assessment and only then to separately authorized bounded deployment. No assumption of direct operator-network access or source disclosure.

## 7. Comparative evaluation design

### 7.1 Research questions and comparison axes

| Question | Controlled comparison | Primary evidence |
|---|---|---|
| RQ1 Correctness | Original reference vs reduced/reused native path | Exact result/witness/invalidations; bad input and stale evidence rejected |
| RQ2 Task viability | Actual selected assessment against agreed task requirements and existing compatible method | Useful answer, completeness, correctness, latency/resource budget and integration effort; no standalone database speed claim |
| RQ3 Decision contribution | Same engine/information/service/security with competent conventional controller vs candidate policy | Delivered service, readiness, transitions, modeled energy and decision cost |
| RQ4 Adaptation | Low, rising, peak, falling and idle workload; relevant/irrelevant changes | Valid decision, updated witness, confirmed effect and repeated feedback |
| RQ5 Security | Approved test identities, policy versions, legacy/required profile transitions and malformed/replayed inputs | Correct denial/unknown behavior, dependency coverage, no unauthorized simulated effect, crypto overhead and interoperability |
| RQ6 Applicability | Vary workload size, redundancy, cache state, deadlines and transition overhead | Break-even region, negative results, no universal fastest claim |

Baselines: conventional autoscaling with equal knowledge and tuned parameters; appropriate analytical DB with ordinary compression/incremental processing; always-on only as sanity reference; actual integrated RustedDuck without speculative fast paths and with justified native paths; exact offline optimum for tractable instances as an oracle, never a causal competitor. Apply identical security requirements to comparisons; an unprotected baseline is not evidence of faster security-preserving operation. A separate transition study can compare approved classical and PQC/hybrid profiles at the declared policy and identify extra cost without representing the classical profile as equally quantum resistant.

### 7.2 Workload and measurement protocol

Pin versions, hardware, flags, thread count, data type, semantics, information horizon, deadlines, trial count and memory/energy boundary. Report raw results and variability; include cold/warm runs, data preparation, cache invalidation, materialization, cryptographic operations and independent verification. Measure each pipeline separately and complete end-to-end latency; do not multiply speedups. Keep offered, completed, rejected, expired, lost, queued and in-transit work reconciled; completion-only latency cannot hide loss. Record all decisions including failed and unknown outcomes. For resilience test declared single-fault pre-admission cases and separately label mid-flight losses. Report modeled versus measured metrics and the exact boundary. Report failures and no-benefit regimes as results. The existing fixtures are reused before any new workload.

### 7.3 Experimental design and falsification rules

Freeze the evaluation protocol before comparative measurements. The first protocol is a design document; exact sample sizes, tolerance limits and hardware-dependent settings remain unapproved. Define a unit of replication as an independently reset full replay (not each correlated query within one replay). Pair runs by identical workload seed, initial state, declared information and security profile. Separate preparation and measurement intervals and state which costs remain amortized. Randomize or alternate paired run order; control background load and record environmental deviations. Repeat according to a predeclared stopping/sample-size rule, not until a favorable result appears. Use the same tuning budget and documented configuration effort for comparators.

For each paired experiment report absolute differences, ratios with a valid denominator, sample count, dispersion and an uncertainty interval appropriate to the replication structure. Do not treat 400 correlated time slots as 400 independent runs or infer p99 from too few observations. If sample size cannot support a reliable tail estimate, report that limitation. Report unsuccessful and timed-out runs as such, with resource costs and service outcomes; do not silently discard them. Archive versions, input hashes, scripts, raw outputs and analysis rules in the approved evidence boundary. No proprietary algorithm or private operational data is required in the public artifact.

Use three diagnostic comparisons with common semantics:
- D1: existing operator-compatible data assessment versus the proposed bounded assessment under identical inputs and policy. Measure task value and resource viability. Engine-level diagnostics are optional only if necessary to explain a task limitation; no tuning competition or standalone database optimization evidence.
- D2: conventional controller versus database-supported decision policy under the same engine, information and service/security constraints, where such a comparison is possible. This isolates decision-policy impact.
- D3: full approved candidate stack versus strongest compatible conventional end-to-end path, including any optional agent and presentation/verification overhead if included in the measured boundary. This establishes system-level relevance rather than multiplying component speedups.

Do not force a full factorial matrix if operations are not equivalent or unavailable. Mark comparisons not possible, explain the semantic mismatch and narrow the claim. Use an exact offline oracle only for correctness/quality bounds, not as a real-time competitor.

| Hypothesis | Required gate | Disconfirmation rule |
|---|---|---|
| H1 | F1–F3 | A confirmed exact-domain counterexample rejects the corresponding claimed invariant; narrow domain only with an explicit revised proof and new evaluation |
| H2 | F5 | Task latency/resource/integration requirements not met or no useful incremental task outcome; do not redirect the project into database optimization |
| H3 | F4/F5 | Failure of a hard service/security constraint blocks the benefit claim; lower modeled energy alone is insufficient |
| H4 | S-01–S-04 | Any prohibited admitted action invalidates the tested safety claim; interoperability or coverage failure narrows the PQC claim; passing finite tests is not proof of total security |
| H5 | Optional after core acceptance | No measured additional value at acceptable cost and safety: omit the agent |
| H6 | J-05 | Non-positive attributable business case or unresolved integration blocker: no adoption claim |

Set practical effect sizes, allowable service tolerances and operator thresholds before evaluation with the owner/mentor; no numeric threshold is invented for qualification. Distinguish demonstrated absence of benefit from failure to collect sufficient evidence. Findings may support one hypothesis and reject another. Record negative outcomes and restrict the conclusion instead of introducing additional features to improve the narrative.

### 7.4 Current evidence register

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

Historical evidence statements in the repository are retained with their documented scope and do not become native measurements. No tests were run for V5 or V6. Auxiliary results have not been independently re-executed in this concept revision.

## 8. Discussion, limits and risk

Database-level mathematical reduction cannot guarantee relevance under arbitrary change. Reuse can be slower after verification, changes in policy or low redundancy. A bounded mathematical witness is not cryptographic authenticity. Cryptographic protection requires correct protocols, keys, implementations and operational processes; standards adoption is not a guarantee of absolute security. No confirmed Q-day date or proof of general cryptographic break. Protected failures and service objectives must be defined; no safe action may exist. Unknown resource state, uncertain trust or delayed startup may prevent optimization. Operator constraints, real network data and technology agreements remain absent. Benchmark-specific improvement does not prove global database superiority.

The evidence boundary matters commercially: security claims need a threat model and actual tests; energy claims require equivalent service and security; scalability requires measured resource bounds. Do not claim readiness based on a workflow screenshot. Keep the product valuable even when a proposed reduction is unavailable. The security model and visual workflow may be adjusted after owner review, without changing the existing official requirements.

## 9. Development, submission and joint review

The initial submission is an English, non-confidential outline aligned to the official 2027 requirements. If selected, target the FAQ's tangible MVP expectation, mentor-guided development, pitch, live demo and exhibition. Review actual fields, eligibility, third-party rights, background IP, conditional licensing/first refusal and allowed demo before entering the portal. The organizer's published rules do not establish an approved exemption from source or IP obligations. No acceptance or submission authorized.

Work stages: complete historical comparison and owner review → close P0 submission/rights questions → align core product, security scope and discriminating experiment → actual native integration and tests → matched performance/security evaluation → mentor-tailored demonstration and TCO case. Do not redefine competition goals; map decisions to existing C/I/J/A/E/F IDs and proposed internal S IDs. [GAP-ANALYSIS.md](GAP-ANALYSIS.md) names remaining gaps and ownership. [APPLICATION-DRAFT.md](APPLICATION-DRAFT.md) is a modular English outline, not the actual portal form.

**Owner review decisions:** confirm final portal category, security scope and permitted public demonstration format within the binding standalone RustedDuck boundary; approve the target workload and fair comparators, practical effect sizes and service/security acceptance thresholds; decide whether the bounded inventory/profile demonstration merits an expanded security experiment. Retain the current implementation until those decisions are made. No private methods need to be described publicly to resolve these decisions.

## 10. Conclusion

Our proposed contribution is a bounded and testable application of a mathematical database to efficient, trustworthy telecom decisions. The methodological objective is to show when the system pays off, under which service/security constraints, and when it does not. Whether the proposed use of existing database capabilities contributes beyond the actual operator's established data and automation workflows remains open. The conclusion must be determined by the declared hypotheses, proofs and experiments, not by the commercial objective. The design is available for joint review, not final technical or competition acceptance.

Sources: [2027 focus](https://t-challenge.com/), [rules](https://t-challenge.com/rules/), [FAQ](https://t-challenge.com/faq/); [Stanford interview](https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/); [Memento, arXiv:2610.19227](https://arxiv.org/abs/2610.19227); [NIST PQC](https://csrc.nist.gov/Projects/Post-Quantum-Cryptography); [NIST IR 8547](https://csrc.nist.gov/pubs/ir/8547/final); [NIST 3 December 2026 statement](https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security); [GSMA PQ.03](https://www.gsma.com/newsroom/gsma_resources/pq-03-post-quantum-cryptography-guidelines-for-telecom-use-cases/); [GSMA PQ.06](https://www.gsma.com/solutions-and-impact/technologies/security/gsma_resources/implementation-and-prototype-verification-of-post-quantum-use-casehybrid-key-exchange-pq-06/).

V6 adds a falsifiable research design, relevant database literature, precise claim/uncertainty bounds, explicit trust limitations, optional bounded agents, and corrected break-even and comparison rules. These are proposed internal research choices, not new competition requirements or new research results. No private research details, code, tests, CI, portal action, live operation or legal commitment.

V7 source correction: OPERATOR-STRATEGY.md records the primary investor-day slides, HTC/MeeC and OCA papers, operational and security initiatives, published targets and unresolved interface questions. The controlling scope in section 0 supersedes any earlier interpretation requiring a database optimization or superiority proof. No code, benchmark, implementation, confirmed operator access or application in this revision.
