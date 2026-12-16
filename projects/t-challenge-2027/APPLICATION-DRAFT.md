# T Challenge 2027 — non-confidential first-stage application draft

Status: prepared for owner review, not submitted. 16 December 2026. Working field structure, not a transcription of the authenticated application form.

## Title
RustedDuck — Energy-Aware Mathematical Decision Processing for Telecom Edge Infrastructure

## Challenge field
Energy-Adaptable Networks

## Short proposal
Telecom edge infrastructure must adapt its computing resources to changing regional demand without sacrificing resilience or service quality. The decision-making process itself consumes resources through repeated data movement, expansion and computation.

RustedDuck is a database-centered approach to reducing unnecessary work in energy-aware network control. It aims to process telemetry and service constraints efficiently, reuse computations when changes preserve decision-relevant information, and derive resource activation plans whose feasibility and cost can be checked independently. The proposed demonstrator will compare an integrated database-to-decision pipeline with conventional methods under identical service requirements and information availability.

The first use case is distributed edge computing with local and shared capacity, varying demand and site-failure contingencies. The solution will be demonstrated locally using reproducible synthetic inputs. We will assess decision quality, computational overhead, memory, data movement, update costs and the modeled infrastructure energy objective. Physical energy savings will be claimed only if independently measured or appropriately calibrated.

## Problem and proposed value
Operators need to scale, consolidate and deactivate resources while maintaining service under changing traffic conditions. Our approach targets both the infrastructure energy objective and the overhead of making those decisions. It is intended to complement existing control systems through versioned observations, service constraints and independently verified candidate actions, rather than replace the entire network management stack.

## Differentiation
The proposed contribution is the combination of database-native mathematical processing, decision-preserving data representation, incremental computation and independent verification in a single workflow. The project will test whether that combination yields a measurable net benefit over competent conventional implementations. We do not claim that the individual mathematical methods are novel or that superiority has already been demonstrated.

## Evidence and current maturity
A synthetic four-site test model and executable reference verification suite have been developed. The auxiliary SQL regressions cover 16 candidate verdicts, including deliberately invalid submissions; five corrupted mathematical certificates are rejected. An expanded correctness workload covers 26,001 paired observations across 66 scenarios. The exact finite reference objective and independent lower-bound certificate agree for the original 400-slot trace. These results concern the synthetic model and auxiliary SQL execution; native RustedDuck integration and competitive performance remain to be demonstrated. No physical energy reduction, operational carrier deployment or production readiness is asserted.

## Development-phase deliverable
A locally executable, Telekom-tailored edge-resource decision demonstrator with:
- telemetry and service-intent inputs;
- an integrated RustedDuck decision path using existing capabilities;
- an independent verification gate for proposed actions;
- synthetic replay under normal operation, demand changes and site failures;
- reproducible equal-information baseline comparisons, with limitations disclosed.

The planned demonstration is controlled and non-confidential. Access format and treatment of pre-existing IP must be agreed before participation; this draft does not override the competition rules.

## Development plan
1. Establish native correctness and complete semantic reuse audit.
2. Connect existing database capabilities to the independent decision verifier.
3. Evaluate full-path costs and equal-service outcomes against a competent conventional reference.
4. Refine the telecom scenario with the assigned mentor, prepare a reproducible controlled demonstration and present results including negative findings.

## Commercial relevance
Potential value arises from reduced avoidable processing, data movement and infrastructure energy costs while meeting service constraints. The intended integration is an operator-controlled decision-processing component with existing telemetry and control interfaces. A commercial benefit estimate will depend on measured resource consumption, deployment costs and operational assumptions, not theoretical state-count reductions.

## Administrative fields
Applicant identity, affiliation, team members, contact information, legal status, third-party rights, eligibility declarations, attachment requirements and final portal field limits: to be completed and verified by the applicant. No personal information or unsupported declarations are entered here.

Source: official challenge focus and timetable https://t-challenge.com/ ; rules https://t-challenge.com/rules/ . Reviewed 16 December 2026. Submission deadline 9 January 2027, 23:59 CET. This draft is not an application, acceptance of terms or authorization to disclose source.
