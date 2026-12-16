# Operator strategy and existing capabilities — evidence review, 16 December 2026

Purpose: establish the operator problem before selecting a technical solution. The 2027 competition is the authoritative scope. Public operator documents describe existing products, experiments, targets and planned developments; they do not establish an unmet procurement requirement or access to internal systems. No claim that RustedDuck is faster than another database. No private benchmarks or development-platform details.

## 1. Source register

All sources below were checked on 16 December 2026. Individual investor-day PDF slides and the two technical whitepapers were inspected, including rendered pages. Page references to presentations use their printed slide number where available, otherwise PDF page.

| ID | Primary source | Date and evidence |
|---|---|---|
| O1 | [T Challenge 2027 focus](https://t-challenge.com/) and [launch](https://t-challenge.com/t-challenge-2027-applications-now-open/) | 15 Oct 2026 launch; current contest objectives |
| O2 | [Annual report 2025, Product and Technology](https://report.telekom.com/annual-report-2025/management-report/group-organization/product-and-technology.html); [9M 2026 group strategy](https://report.telekom.com/interim-report-q3-2026/management-report/group-organization-strategy-and-management/group-strategy.html) | Published 2026; strategic continuity |
| O3 | [AI Investor Day, From AI Adoption to AI Impact](https://www.telekom.com/AI-Investor-Day) | 5 Oct 2026; PDF pages 5, 6, 10 (one-based): Unified Data Platform, partner ecosystem, flexible AI stack |
| O4 | [AI Investor Day, AI in Networks](https://www.telekom.com/AI-Investor-Day) | 5 Oct 2026; slides 27–31 and 34: MINDR, operational objectives and 2030 targets |
| O5 | [Full Stack Energy Efficiency / HTC](https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/65-percent-energy-savings-in-5g-core) | 23 Feb 2026; linked technical paper, sections IV–VII, printed pages 3 and 6; controlled lab measurements and outlook |
| O6 | [Cloud automation and orchestration whitepaper](https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/65-percent-energy-savings-in-5g-core) | Linked Cloud Automation PDF, February 2026, executive summary and declarative operations model; reported production use |
| O7 | [MINDR and RAN Guardian](https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/mindr-ai-agents-in-telekom-network) | 25 Feb 2026; RAN Guardian production, MINDR tested with releases planned |
| O8 | [T-Mobile US AutoPilot and Dynamic CX](https://www.t-mobile.com/news/network/t-mobile-ai-and-resilience-make-5g-network-stronger) | 24 Sep 2026 publication (23 Sep dateline); reported testing and rollout |
| O9 | [Telekom and Cloudflare](https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/09/cloudflare-and-deutsche-telekom-join-forces-for-a-secure-and-res) | 29 Sep 2026; partnership announcement, including PQC direction |
| O10 | [European quantum infrastructure](https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/07/european-quantum-communication-infrastructure) | 14 Jul 2026; PETRUS2/HarmoniQCI projects |
| O11 | [9M 2026 highlights](https://report.telekom.com/interim-report-q3-2026/to-our-shareholders/highlights.html) | 5 Nov 2026; financial targets |
| O12 | [Stanford winner interview](https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/) | 4 May 2026; historical methodological precedent only |

## 2. Strategy and targets

O2 identifies four enduring priorities: group-wide scale, technological independence, data-driven AI and autonomous networks. The existing network and IT estate and established partnerships are part of that strategy. Do not design an additional isolated platform.

O11 reports expected AI/automation gross savings of about EUR 1.1bn in 2027 outside the US versus 2023, and an ambition of about EUR 2.5bn indirect-cost savings by 2030. These are group ambitions, not an addressable budget, energy saving, or attributable opportunity for RustedDuck.

O4 slide 34 gives three network goals for 2030: Level 4 autonomy for high-value use cases, mobile CXI above 4 for over 90% of customers, and 10–15% gross network cost savings (IDC AL versus 2023, DT excluding US, excluding token costs, including capitalized labour). Slide 31 states program targets including over 90% automatically handled tickets, issue qualification under 15 minutes, incident resolution under one hour, and 30% field-service productivity improvement. These are targets of MINDR and other programs, not measured achievement or contest acceptance thresholds. No inferred Level-5 deployment.

## 3. Existing technology and duplication exclusions

| Area | Operator-reported position | Consequence for our scope |
|---|---|---|
| Data and context (O3) | UDP federates domains through a marketplace, semantic context and reference platform; Google Cloud BigQuery named, with sovereign cloud and on-premises integration | No replacement enterprise data platform; examine one bounded supplementary data-processing operation; exact internal APIs and constraints unknown |
| AI integration (O3) | Modular AI stack with model choice, integration interfaces, security/policy safeguards and knowledge graphs; n8n listed in illustrative partner ecosystem for workflow automation | n8n presentation is compatible in direction, not confirmed network integration or license; no competing agent platform or disclosure of internal development systems |
| Energy (O5) | HTC/MeeC laboratory work evaluates over 70 coordinated improvements; reports up to 65% lower low-traffic energy and up to 8x user-plane throughput in evaluated scenarios | Ordinary capacity scaling and isolated software speed are insufficient novelty; compare actual operator approach, not only always-on |
| Monitoring (O5) | Telegraf collects telemetry; Redfish provides hardware power data; Kepler estimates workload-attributed energy | Do not build another monitoring stack; use compatible approved data shapes and retain measured vs estimated distinction |
| Cloud lifecycle (O6) | Operator-based Cloud Automation (OCA/OCAS) uses Kubernetes operators, custom resources and declarative reconciliation; reported production use across several network functions, preliminary five-year TCO comparison suggests 30% lower automation cost per function | Existing lifecycle authority remains; no alternative orchestrator, no live write access; propose an advisory interface only |
| Network agents (O7/O4) | RAN Guardian in production since Nov 2025; MINDR extends cross-domain correlation, diagnosis, remediation and learning; scaling is an explicit program goal | Do not pitch generic incident agents, correlation or memory as new without a specific differential capability |
| US operations (O8) | AutoPilot extends SON with intent-based adjustments; Dynamic CX national expansion; reported faster adjustments in testing | No assertion of common DT/US backend or new generic demand prediction; use portable inputs and interfaces |
| Security (O9/O10) | Cloudflare cooperation includes PQC objectives; European secure quantum communication projects underway | No new cryptosystem, generic quantum-safe claim or replacement of security partners; distinguish PQC from QKD/quantum communications |

## 4. Documented development questions and conditional fit

O5's outlook explicitly names deeper capacity forecasting using AI, closer integration of live energy measurements, and extension towards 6G. O4 identifies fragmented one-off automation, growing tooling/network complexity and the transition to higher autonomy as challenges; MINDR is their stated response. O1 asks for dynamic demand response, preserved service, heterogeneous existing-network integration, scaling and quantified value. It also names trusted decisions, safe action spaces and manipulation resistance in a separate next-generation focus.

These are publicly stated problem directions, not proof of missing features. The closest provisional entry point in the already selected energy focus is a **read-only, service-bound assessment of energy and capacity decisions** using approved/synthetic observations and existing operator policy. Investigate whether a bounded database-backed analysis provides a useful, independently checkable answer to a real operational question: for a given changing service demand and recorded power/capacity state, can an operator assess a proposed adaptation, understand the evidence and constraints, and detect when that recommendation is unsupported or conflicts with security policy? Actual output usefulness, integration burden and policy correctness are the subject of study. No requirement for a new optimizer or for the database to outperform DuckDB. The existing finite edge reference may serve as a controlled illustration; it is not a realistic HTC benchmark.

| Investigation | Evidence to obtain | Stop / revise condition |
|---|---|---|
| Live energy evidence | Confirm sample telemetry schema, provenance, coverage, timestamps, power units, attribution and permitted access | Existing pipeline already answers the question adequately or data unavailable |
| Service-bound assessment | Confirm one actual capacity/energy decision, existing recommendation and service constraints; compare accepted, rejected and unknown outcomes | No identifiable added operator value or incompatible semantics |
| Trust-policy check | Confirm what evidence and authority the existing workflow already validates; use a bounded defensive control | Redundant with existing controls or no meaningful independently checked property |
| Data integration | Confirm read-only export/contract with data owners; assess one compatible analytical path, not enterprise migration | Requires prohibited data/source access, duplicative platform or unaffordable integration |
| Adoption | Identify owner of the actual decision and acceptance metric; evaluate workflow usefulness with n8n and documented outputs | No operator-relevant improvement or integration cost outweighs benefit |

The controlling TC-004 research alignment is AI-Native & Resilient Networks, with Energy-Adaptable Networks as complementary research; see [network study section 7.7](TELEKOM-NETWORK-STUDY.md#77-economic-and-intelligent-network-optimization--consolidated-tc-004-research-direction). The edge energy assessment is retained as a bounded reference and potential complementary experiment only if operator needs and demand-adaptation criteria are met. Standalone RustedDuck, rather than an internal agent platform, is the competition-facing technology. Merely producing a dashboard or validating synthetic data is insufficient for the final adaptation claim. No new product, benchmark tuning, hardware or deployment in this review.

## 5. Research sequence (controlling)

1. Establish the exact operator question and existing answer using O1–O12; distinguish published fact, vendor-reported outcome, target, inference and unknown.
2. Select a bounded use case with an attributable operator benefit and state why the existing method might be insufficient; seek confirmation rather than presuppose a gap.
3. Define input/output, acceptance criteria, trusted boundary and same-service baseline. Only then identify the already available database capability that could supply the result.
4. Evaluate the operational task, including useful answers, evidence completeness, safe rejection/abstention, adaptability, service outcomes, integration effort and cost. Mathematical correctness supports claims where needed; changing the database internals is not the competition research object. Database performance is a viability constraint, not the proof of innovation. If current performance cannot meet the task, reduce the scope or stop; do not assume future optimization.
5. Present actual evidence and workflow using n8n, with optional narrowly scoped agents only if justified; do not claim affiliation or integration from ecosystem listings.
6. Agree scope, data access, interfaces, security and benefit thresholds with operator/mentor if selected. Keep licensing/IP and participation gates separate.

This is an evidence-led positioning decision for review, not a confirmed Telekom problem assignment, measured advantage, purchase commitment or official integration approval. No code change, tests, external contact or application submission.
