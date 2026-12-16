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

## Current evidence
A synthetic four-site reference model, independent decision verifier and exact finite optimality certificate have been developed. Auxiliary SQL tests matched all 16 candidate verdicts, rejected five corrupted certificates and matched 66 scaled scenario results covering 26,001 paired observations. These demonstrate aspects of reference correctness, not a completed native integration, operational network or competitive runtime advantage.

## Expected deliverable and impact
A local executable RustedDuck-centered control loop, reproducible test inputs, versioned candidate and verification interfaces, timed simulated resource transitions and service outcomes, and comparative results. We will separately account for infrastructure energy and decision overhead, including storage, CPU, memory, transfer, update, transition and verification costs. No physical energy saving will be claimed without measurement or appropriately calibrated evidence. AI inference is a possible service class; the first controller does not depend on a newly trained AI model or GPU.

The intended commercial value is a reusable operator-controlled mathematical processing component that complements existing edge lifecycle management. A successful demonstration would establish whether avoided work yields a measurable net benefit while preserving service. No claimed fleet-wide saving, procurement agreement or production readiness.

## Development approach
First run the existing native regression and integrate existing RustedDuck capabilities; then connect actual decisions to independent validation and simulated action acknowledgement. Compare against conventional control and database paths at equal information and service, refine the scenario with the mentor, and present reproducible results including adverse cases. An owner-controlled demonstration without proprietary source disclosure is proposed; written clarification and owner approval remain necessary.

## Administrative fields
Applicant identity, affiliation, legal and eligibility declarations, final portal structure, rights, evidence attachments and final approval are pending. Do not submit or send this draft. See [COMPETITION-CONCEPT.md](COMPETITION-CONCEPT.md) and [SUBMISSION-READINESS.md](SUBMISSION-READINESS.md).

Official context: https://t-challenge.com/ ; https://t-challenge.com/rules/ . Initial deadline previously confirmed as 9 January 2027, 23:59 CET.
