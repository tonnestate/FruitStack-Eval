# T Challenge 2027 — Competition concept and delivery baseline

Date: 2026-12-16. Internal planning status: draft; non-confidential public content only. This is the consolidated working baseline for the competition, not a submission or disclosure approval.

## 1. Proposed contribution

**RustedDuck — Energy-Aware Mathematical Decision Processing for Telecom Edge Infrastructure**

Primary focus: Energy-Adaptable Networks, particularly energy-aware AI and resource-efficient telco cloud/edge infrastructure. Secondary relevance: reliable autonomous decision-making. The proposal is one concrete contribution, not two separate competition entries.

Telecom operators must continuously observe changing demand, prepare decisions and adapt resources without degrading service. Repeated telemetry transmission, representation conversion, analytics and optimization can themselves consume resources. The project investigates a database-centered approach to reducing this overhead while preserving the service and safety constraints required for an operational decision.

RustedDuck is the central data and mathematical execution engine. FruitStack coordinates the task, independent verification and authorized simulated execution. The intended innovation is to avoid unnecessary data expansion and decision computation where mathematical structure permits it. The project does not assume that language choice, assembly optimization or AI alone confers an advantage.

## 2. Concrete telecom scenario

A distributed edge infrastructure serves regional workloads across local and shared compute sites. Demand changes over time. A service intent defines eligibility, capacity, resilience and response requirements. A controller determines which resources should be active and revises the decision as observations change.

The proposed demonstration compares:
- a conventional, competently optimized database and control pipeline;
- a RustedDuck-centered decision pipeline using existing verified capabilities;
- an independent exact reference on tractable instances to establish correctness.

All receive equivalent logical observations and policies. In the online evaluation, all receive the same forecast information and decision deadline. An offline optimum is labeled separately. The initial prototype uses synthetic data and a simulator; it does not operate a live Telekom network.

## 3. What the solution delivers

1. A versioned data-to-decision interface for telemetry, policy, capacity and topology.
2. A database-centered execution path which can exploit admitted mathematical representations and avoid unnecessary computation.
3. Independently checkable candidate actions, including explicit rejection or unknown status when evidence is insufficient.
4. Reproducible comparative evidence for normal load, changing demand, failures and unsupported compression cases.
5. A credible integration boundary for existing telecom edge and cloud systems, without replacing an operator's entire management stack.

AI assistance is not mandatory for the first deterministic experiment. Any later AI path must justify its own inference and context costs. The proposal does not assert that all target functions are currently implemented.

## 4. Evidence available today

| Evidence | Status and interpretation |
|---|---|
| V4–V7 synthetic scheduling references | Exact model arithmetic cross-checked; not physical measurements |
| V8 incremental reference | Analytical reuse result under explicit checkpoint conditions |
| V12 feasibility and objective-equivalence example | Exact checks on a fixed synthetic topology; not a runtime or energy benchmark |
| Database capabilities | Candidate source facilities identified; current integration and suitability require execution and audit |
| Competitive superiority | Not established |
| Energy impact on real infrastructure | Not established |
| Scientific novelty and patent status | Not established |

A numerical reduction in state count or reference operations is not evidence of proportional speed or energy savings. Do not place such ratios in the application as measured product results.

## 5. Minimum viable demonstrator

The proposed MVP is a local executable RustedDuck-centered decision path with a reproducible telecom scenario. It does not require a complete carrier network, GPU, paid cloud, another database as a production dependency, a newly trained AI model, or a full OSS/BSS solution.

The first executable experiment must exercise an already existing integrated database path, not add another mathematical engine. If a necessary operation is unsupported, document the gap, use an independent test oracle for correctness, and integrate only the minimum missing production functionality after the semantic and branch audit.

Public inputs and aggregate results must be synthetic and cleared for disclosure. Keep proprietary mathematics, implementation details and source in their owner-controlled environment.

## 6. Work breakdown and acceptance

| ID | Deliverable | Exit condition | Status |
|---|---|---|---|
| TC-01 | Competition concept | One clear problem, product, use case, proof plan and integration boundary | Draft complete |
| TC-02 | Eligibility and IP clarification | Written clarification of demo, access and rights conditions; owner decision | Open |
| TC-03 | Existing capability inventory | Relevant main/branches and callers checked; canonical implementation and gaps identified privately | Partial source inspection only |
| TC-04 | Frozen reference workload | Input, policy, forecast, original-model checker, baseline and budget fixed | Draft references available |
| TC-05 | Executable baseline | Unmodified existing integrated path and strong conventional reference measured on identical workload | Open |
| TC-06 | Minimal integrated MVP | Correct actions, original-domain verification and update behavior; no redundant production implementation | Open |
| TC-07 | Comparative validation | Measured complete-path costs and equal-service comparison, with limitations and negative results | Open |
| TC-08 | Integration and economic case | Credible interfaces, scoped deployment path and cost model based on evidence | Draft only |
| TC-09 | Application package | Non-confidential narrative and authorized evidence, portal requirements and owner approval | Not authorized for submission |
| TC-10 | Finalist development and demonstration | Conditional on qualification and accepted IP/demo terms | Not started |

Internal priority: TC-02, TC-03 and TC-04; then TC-05. Do not continue producing speculative algorithm variants or artificial compression ratios instead of closing these gates.

## 7. Measurement and success criteria

Predeclare a primary decision-processing resource metric after measuring the baseline. Compare end-to-end latency and CPU, transmitted bytes including metadata, peak live memory, update/invalidation costs, data movement, independent verification, valid service outcomes and modeled or measured energy with the boundary stated. Record service violations and unknowns, not only favorable runs.

The target is a positive, reproducible net benefit at equivalent decision quality and service, without unnecessary duplicate processing. There is no invented percentage target. No claimed physical energy savings without measurement or calibrated evidence. Reuse ordinary exact compression, predicate simplification, incremental caching and competent conventional methods in the baseline when applicable.

## 8. Competition schedule and actual obligations

Official first-stage deadline: 9 January 2027, 23:59 CET. The initial entry is a short outline. Up to twelve proposals advance. The official timeline announces nominees on 17 February 2027; development is 22 February to 10 May 2027, followed by final presentations on 11–12 May in Bonn. The rules require a tangible Telekom-tailored result during the development/final stage and mentor cooperation. Confirm actual portal fields and final demo format with the organizer; this document does not reproduce an inspected application form.

The first-place prize is EUR 150,000, second EUR 75,000 and third EUR 50,000. Awards are conditional and paid after the ceremony under the administrative conditions of the rules, not a near-term funding guarantee.

## 9. IP and submission gate

The public rules retain participant ownership subject to their other terms. They exclude confidential information from proposals, disclaim a confidentiality obligation for proposals, and provide conditional licensing and first-refusal rights relating to submitted protectable ideas and solutions. Therefore no submission, source handover, repository access or licensing commitment is authorized.

Confirm in writing whether a controlled black-box demonstration without source disclosure is accepted and how background IP is treated under the relevant clauses. Verify eligibility, including the 36-month restriction concerning prior employment/contractor roles for the team leader and the applicable third-party/employer rights. Do not represent these checks as completed. Owner approval is required before external submission.

## 10. References and version control

- Official focus areas: https://t-challenge.com/
- Official rules: https://t-challenge.com/rules/
- Official launch and schedule: https://t-challenge.com/t-challenge-2027-applications-now-open/
- Previous winner and differentiation context: https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/
- [Requirements](REQUIREMENTS.md), [deliverables](DELIVERABLES.md), [IP protection](IP-PROTECTION.md).
- [V9 research focus](CONCEPT-V9.md), [V10 integration discipline](CONCEPT-V10.md), [V11 database architecture](CONCEPT-V11.md), [V12 reference calculations](CONCEPT-V12.md).
- [V8](CONCEPT-V8.md) includes historical mathematical models and validation requirements.

This consolidated baseline supersedes earlier conflicting scope choices, not their reference calculations or safety/IP requirements. Architecture and initial experiment are proposed decisions, not organizer approvals. No source modification, CI, measured benchmark, external application or IP grant was made in this revision.
