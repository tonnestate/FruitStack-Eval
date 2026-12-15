# Concept V1 — FruitStack: Energy-Adaptive Telco Edge

Date: 2026-12-15 | Status: draft for scope review | Public, non-confidential evaluation outline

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
- Official rules (Scope, Eligibility, Application Content, Right of Use, judging): https://t-challenge.com/rules/
- Official launch announcement (2026-10-15): https://t-challenge.com/t-challenge-2027-applications-now-open/
- Internal register: [REQUIREMENTS.md](REQUIREMENTS.md), [DELIVERABLES.md](DELIVERABLES.md), [IP-PROTECTION.md](IP-PROTECTION.md), [GAP-ANALYSIS.md](GAP-ANALYSIS.md), [PROJECT-PLAN.md](PROJECT-PLAN.md).

Open: technical differentiation and prior-art review; baseline and data availability; exact MVP and demo conditions; legal and IP clearance; scope approval. No implementation or CI changes.
