# T Challenge 2027 — first-stage application working draft

16 December 2026. Non-confidential, not submitted. Adapt to actual portal limits after applicant review.

## Title
RustedDuck — Energy-Adaptive Edge Control through Mathematical Data Processing

## Focus
Energy-Adaptable Networks: energy-proportional network and compute orchestration, energy-adaptable data centers and telco cloud.

## Short proposal
Telecom edge infrastructure should activate computing resources according to actual service demand while preserving latency, throughput and resilience. Today, the control process itself can also incur avoidable data movement, expansion and repeated computation.

We propose RustedDuck as the mathematical data and processing engine for a closed-loop edge resource controller. It will consume versioned telemetry and operator intent, determine which changes affect the control decision, generate a resource activation and placement plan, and independently verify that plan before controlled execution. Confirmed outcomes feed back into the next decision. The controller aims to reduce unnecessary active capacity and the computation needed to decide how capacity should change.

Our first use case is a latency-sensitive, horizontally scalable service hosted across local and shared edge compute sites. The development-phase demonstrator will replay controlled demand changes and site failures, including resource startup and readiness, and compare the complete decision process against a competent conventional implementation under identical information and service requirements.

## Why this matters to both operators

Deutsche Telekom's February 2026 Full Stack Energy Efficiency initiative and Horizontal Telco Cloud already demonstrate that demand-sensitive resource control and coordinated infrastructure management are strategic priorities. We propose a complementary mathematical decision component for distributed edge and cloud services, not a replacement for those investments. T-Mobile US's September 2026 announcement on automated network adaptation and resilience likewise establishes a relevant operational direction. The intended benefit is to adapt computing capacity without undermining customer service or adding an unnecessarily expensive decision pipeline. Neither operator has confirmed our integration or customer relationship.

## Differentiation to establish

Workload autoscaling and consolidation already exist in conventional orchestration platforms, including Kubernetes. These functions are not our novelty claim. Our proposed differentiator is decision-preserving mathematical processing: avoid redundant computation when changed observations do not alter the relevant admissible decisions, and independently check the resulting action against original service constraints before execution. The existing finite reference establishes a limited mathematical example; whether this approach delivers a net advantage over competent existing controllers and analytical engines is the central development question. The proposal does not claim uniqueness, patentability, production superiority or a completed prior-art review.

## Current evidence
A synthetic four-site reference model, independent decision verifier and exact finite optimality certificate have been developed. Auxiliary SQL tests executed in SQLite matched all 16 candidate verdicts, rejected five corrupted certificates and matched 66 scaled scenario results covering 26,001 paired observations. These demonstrate aspects of reference correctness, not a completed native integration, operational network or competitive runtime advantage.

## Expected deliverable and impact
A local executable RustedDuck-centered control loop, reproducible test inputs, versioned candidate and verification interfaces, timed simulated resource transitions and service outcomes, and comparative results. We will separately account for infrastructure energy and decision overhead, including storage, CPU, memory, transfer, update, transition and verification costs. No physical energy saving will be claimed without measurement or appropriately calibrated evidence. AI inference is a possible service class; the first controller does not depend on a newly trained AI model or GPU.

The intended commercial value is a reusable operator-controlled mathematical processing component that complements existing edge lifecycle management. A successful demonstration would establish whether avoided work yields a measurable net benefit while preserving service. No claimed fleet-wide saving, procurement agreement or production readiness.

## Commercial adoption and evaluation

The prospective users are operator teams responsible for telco cloud and edge resource management, with service reliability and infrastructure cost owners jointly reviewing any adoption decision. Start with one service and a bounded local demonstration, then seek operator-approved read-only comparison with existing orchestration. Only if service is preserved and the complete incremental cost is justified should a bounded deployment pilot be considered. A locally deployable decision component with retained operator lifecycle authority is the proposed delivery model, not an agreed commercial or licensing arrangement.

Report modeled energy, measured decision costs, customer-relevant service outcomes and capacity utilization at identical demand and information. Derive a cost case from operator-approved power, tariffs, duty cycles, integration and operating costs, including the cost of verification. Do not equate synthetic energy differences with actual annual savings. The operator's existing optimization capabilities form the relevant benchmark, not an artificially inefficient always-on system alone.

## Development approach
First run the existing native regression and integrate existing RustedDuck capabilities; then connect actual decisions to independent validation and simulated action acknowledgement. Compare against conventional control and database paths at equal information and service, refine the scenario with the mentor, and present reproducible results including adverse cases. An owner-controlled demonstration without proprietary source disclosure is proposed; written clarification and owner approval remain necessary.

## Demonstration approach

The proposed MVP will expose actual decisions and verified results through a locally operated n8n workflow, with RustedDuck as the underlying mathematical processing technology and the existing controlled execution boundary retained. A jury can follow telemetry, service intent, proposed action, independent verdict, simulated effect and subsequent measured/model outcomes in one workflow. The interface does not itself optimize or grant authority. The specific license, operator-approved demo format and technical integration are subject to validation; no commercial embedding or live network access is promised.

## Finalist commitment (conditional)

If selected, agree a Telekom-specific MVP and measurable milestones with the assigned mentor. Present the resulting English-language pitch, live executable demonstration and exhibition, including limitations and adverse cases. Plan for the published development period and confirm the actual final-deliverable deadline and demonstration conditions with the organizer. Scope changes during development require traceability to the competition objectives; internal architecture is not frozen by this proposal.

## Administrative fields
Applicant identity, affiliation, legal and eligibility declarations, final portal structure, rights, evidence attachments and final approval are pending. Do not submit or send this draft. See [COMPETITION-CONCEPT.md](COMPETITION-CONCEPT.md) and [SUBMISSION-READINESS.md](SUBMISSION-READINESS.md).

Official context: https://t-challenge.com/ ; https://t-challenge.com/rules/ . Initial deadline previously confirmed as 9 January 2027, 23:59 CET.

## Public strategic references (reviewed 16 December 2026)
- Deutsche Telekom, 23 February 2026: https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/65-percent-energy-savings-in-5g-core
- T-Mobile US, 24 September 2026: https://www.t-mobile.com/news/network/t-mobile-ai-and-resilience-make-5g-network-stronger
- Kubernetes node autoscaling and workload autoscaling: https://kubernetes.io/docs/concepts/cluster-administration/node-autoscaling/ ; https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/
- Organizer focus and FAQ: https://t-challenge.com/ ; https://t-challenge.com/faq/
These are public context and comparator references, not proof of existing integration, novelty or customer demand for this product. The English draft is a content bank for adaptation to the actual portal fields, not a submission-ready form.
