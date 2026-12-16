# Telecommunications as a Coupled Physical, Information and Decision System
## Foundations for a scientific investigation of connected intelligence

Working manuscript 0.1 — 16 December 2026  
Status: non-confidential research foundation for project-lead review. No completed research, final solution architecture or submission is claimed. The research question, scope of subsequent investigation and any implementation require approval. Earlier concepts V1–V7, the competition requirements, historical contribution review and operator strategy remain supporting material; this manuscript does not replace them or authorize new development.

### Abstract

A telecommunications network is a distributed technical system whose operation depends on the transmission of information, the consumption and conversion of energy, the allocation of physical and computational resources, and decisions made under incomplete observations and changing conditions. Studying these phenomena separately may conceal interactions between network layers and between performance, energy, security and cost. This working manuscript develops a common descriptive framework across eight perspectives: physics, information theory, network engineering, system dynamics, security, computer science, artificial intelligence and economics. It traces the operation of a representative mobile communication service and the associated physical, information and control flows. The purpose is to establish a scientific basis for identifying meaningful research questions in the context of the T Challenge 2027, without prematurely selecting an optimization method or implementation. Established physical relationships, simplified models, operator-reported results and untested research hypotheses are distinguished throughout. RustedDuck is a candidate technology for the subsequent treatment of network information; its suitability and contribution are not assumed. No experimental result or claim of improved network performance is presented.

Keywords: telecommunications; physical systems; information theory; network dynamics; energy adaptability; security; connected intelligence.

## 1. Introduction

Telecommunications infrastructure provides services through a chain of physically distributed resources. Radio transmission, optical transport, computation, storage, energy supply and cooling are all parts of that chain. The service experienced by a customer depends not merely on the capacity of an individual component but on their coordinated operation. Moreover, the network must respond to changes in demand, environmental conditions, faults and security policy.

The T Challenge 2027 describes the desired development of networks in terms of connected intelligence, adaptation to demand, autonomous operation and customer and business value [1]. These are problems of the network as a system, not automatically problems of database design. The ITU's IMT-2030 framework likewise connects communication capabilities, sustainability, AI, security and resilience [3]. Neither source prescribes one research method or implies that every objective must be addressed in one competition entry.

The scientific starting point is therefore the network and its observable behavior. The intended product context is a mathematical database, but a product's existence does not establish a scientific need for it. We first need to understand which information the network generates, how that information reflects the physical state, where it is used, which decisions follow, and how the resulting changes affect the physical system.

**Provisional guiding question for project-lead review:** How can the interactions between physical resources, information flows and operational decisions in a telecommunications network be described and investigated jointly, so that potential improvements in resource use, service and security can be evaluated without transferring costs or risks to another part of the system?

This is a research orientation, not a final hypothesis or a commitment to implement a complete network model. The competition's focus and the existing operator strategy constrain subsequent selection of a concrete study. A final research question should be narrower than this orientation and follow from the investigation, not precede it.

## 2. Research context and state of practice

### 2.1 Scientific background

Shannon's information theory provides a foundation for relating uncertainty, coding and communication capacity [4]. Communications engineering extends those ideas through radio and optical propagation, modulation, error control, multiplexing and network protocols. Control theory provides concepts for dynamic response and feedback; computer systems research describes computation, storage and distributed coordination. Security engineering deals with trust, confidentiality, integrity and availability. None of these disciplines alone determines the performance of a complete operational network.

A distinction is important: physical energy, information and economic value are different quantities. They can be related through measured processes and explicit assumptions, but no universal conversion factor between them is established here. In particular, data compression is not necessarily a reduction of information relevant to a service, and an improvement in the number of operations per second is not necessarily a reduction in network energy.

### 2.2 Network standards and future direction

3GPP TS 23.501 specifies the system architecture of the 5G System [5]. It provides a reference for separating access, core-network functions and service connectivity. The logical architecture is not a map of any specific operator's physical deployment. Fixed access, transport, cloud resources and facilities have additional architectural boundaries that must be recorded separately.

ITU-R Recommendation M.2160, published in November 2023, sets out the framework for IMT-2030 [3]. It is a useful prospective framework for relating communication performance, sensing, distributed intelligence and sustainability. It should not be read as a description of a currently deployed 6G network.

ETSI ES 203 228 provides an established measurement context for mobile-network energy efficiency [6]. The relevant edition, boundary and applicability of any metric must be checked before conducting an experiment.

### 2.3 Operator context

Deutsche Telekom's public work on full-stack energy efficiency and the Horizontal Telco Cloud describes coordinated energy management in the 5G core and reports substantial savings in particular laboratory scenarios [7]. This is evidence that the problem is already actively addressed; the reported maximum is not a universal improvement applicable to every network or workload.

Its 2026 MINDR announcement builds on the deployed RAN Guardian agent [8]. The AI Investor Day of 5 October 2026 discusses AI integration and network autonomy [9]. The existing operator strategy analysis in OPERATOR-STRATEGY.md records these and other public initiatives. These systems must be treated as existing capabilities and potential comparators. No claim is made that their internal architecture lacks a particular feature, or that a third-party component can access or replace it.

### 2.4 Methodological precedent

The official interview with the 2026 Stanford T Challenge winner and the later Memento preprint describe an investigation of redundant sensor observations and the trade-off between communication, local computation and storage [10, 11]. The important lesson for the present work is methodological: identify a physical/system cost, state the mechanism that might change it, account for the additional costs, and evaluate under bounded conditions. Their results concern particular recurrent sensing workloads and cannot be transferred directly to a different network or database. The preprint was submitted after the competition; the original contest proposal is not available for comparison. HISTORICAL-CONTRIBUTIONS.md remains the broader review of finalists.

## 3. System boundary and operation of a telecommunications network

For the initial descriptive model, follow a representative mobile data service from a user device through the radio access network, transport and core functions to an application service. The return direction and the network's management processes are also part of the system. This is a reference model, not an asserted Telekom-specific topology.

| Domain | Physical or technical role | Relevant observations |
|---|---|---|
| End device | Generates/consumes service data, communicates by radio, performs local computation | Demand, battery state, mobility, radio quality, application delay |
| Radio access network (RAN) | Converts between radio communication and network transport; schedules radio resources | Coverage, interference, utilization, radio resource configuration, site power |
| Transport network | Carries traffic between distributed access, core and service locations over packet/optical infrastructure | Link state, capacity, routing, delay, errors, equipment power |
| Mobile core | Manages access, mobility, sessions and user-data forwarding through logical network functions | Session state, control signaling, traffic, function readiness, service policies |
| Edge / cloud / application | Executes network functions and/or application workloads, according to deployment | Compute, memory, storage, service load, response time, workload location |
| Facilities and supply | Provide electricity, power conversion, thermal management and resilience | Metered energy, cooling demand, temperature, supply and backup state |
| Management and control | Observes and coordinates the operation of the above domains | Telemetry, configuration, policy, actions, acknowledgement, alarms |

A data service has several simultaneous processes:

1. **User plane.** Application information is carried through the access network and an appropriate user-data forwarding path towards its service destination. The core user-plane function and application location depend on deployment; not all traffic traverses a central cloud. The return path need not be physically identical.
2. **Control plane.** Access, authentication, session establishment, mobility and policy-related signaling determine the conditions under which user traffic can flow. In 5G, functions such as AMF, SMF and UPF have distinct logical responsibilities. Control signaling can continue even when user payload is small.
3. **Management and observation.** Network and infrastructure systems collect observations, detect changes, evaluate conditions, configure resources through authorized interfaces and receive feedback. This path is not identical to the data or session-control path.
4. **Energy and material environment.** Equipment and facilities draw power from their supplies, convert part of it into transmitted electromagnetic energy, perform computation and dissipate heat. The energy supply is distributed across sites rather than following the data packet's route.
5. **Trust relationships.** Identity, permissions, cryptographic protection and provenance influence which connections and actions are permitted across the system. These requirements affect the cost and behavior of communication and computation.

The same physical equipment can carry several logical flows. A virtual network function can share hardware with other workloads. Therefore, a logical function cannot be assigned a physical energy figure without a justified attribution method. A network drawing would need to distinguish physical connections, logical relationships and control boundaries; the above sequence is not an engineering deployment design.

## 4. Eight complementary scientific perspectives

### 4.1 Physics — energy, propagation and thermal behavior

The physical system consists of equipment, electromagnetic channels, energy supplies and a thermal environment. Relevant mechanisms include transmission losses, noise and interference, electrical power conversion, switching between equipment states and heat dissipation. Both radio and optical systems have physical limits, although their operating constraints differ.

For an explicitly defined boundary B and observation interval [t0,t1], electrical input energy is

    E_B = integral(t0,t1) P_B(t) dt.

Power is measured in watts and energy in joules. If the boundary consists of non-overlapping metered domains, their energies can be added. If a facility meter already contains server and cooling demand, adding the latter a second time is invalid. Stored energy, battery charging, conversion losses and exported energy must be treated consistently when interpreting the physical balance.

A useful descriptive quantity is the relation between delivered service and the electrical input needed to sustain it, including readiness at low traffic. No linear load-power relation is assumed. Radio site power, server workload and cooling can respond on different time scales. A physically valid analysis requires measured or calibrated state-dependent power curves and transition durations.

**Question:** Which parts of the energy demand follow useful work, and which arise from necessary readiness, environmental constraints, signaling or avoidable activity?

### 4.2 Information theory — communication, redundancy and meaning

Information is generated, encoded, carried, decoded, stored and transformed. A useful distinction is between the statistical information of a source, the volume of transmitted symbols or bytes, and the information relevant to a particular operational task. These are not interchangeable.

For a discrete source X with probabilities p(x), Shannon entropy is H(X) = -sum_x p(x) log2 p(x), in bits. For an idealized band-limited additive white Gaussian noise channel, C = B log2(1 + S/N), with B in hertz and C in bit/s. These are models with stated assumptions, not measurements or direct capacity predictions for an interfering, multi-user mobile network.

Redundancy may be removed by appropriate coding or references, but repetition can also be deliberate: error correction, retransmission, availability and security all introduce additional communication. Some messages carry little payload while being operationally indispensable. Task-specific relevance cannot be inferred merely from a smaller representation or approximate similarity.

**Question:** What information is necessary to deliver the service and operate the network, and what are the costs and consequences of transmitting, storing or reconstructing it differently?

### 4.3 Network engineering — topology, capacity and service

The infrastructure can be described through interacting physical and logical topology models. Capacity, delay, service requirements, faults and resource availability vary across domains. A user's observed response time includes propagation, transmission, queueing, processing and potentially application delay. The terms must be defined along the actual path and not double-counted.

Conservation of traffic or requests within a specified accounting boundary is a useful check: offered work and initial pending work must be reconciled with completed, rejected, lost, expired and final pending work. Different units and application semantics require separate accounting. Throughput, goodput and transmitted bytes are not identical measures. Tail latency and availability cannot be inferred from mean latency alone.

A local improvement may shift a bottleneck to another link, function or facility. A sleeping resource can reduce power while reducing available coverage, reserve or capacity. A service requirement may prevent an otherwise attractive resource transition.

**Question:** How do local changes propagate through the network and affect the actual service delivered to its users?

### 4.4 System dynamics — changing state and feedback

A network operates continuously and adapts on different time scales. Demand, mobility, faults, thermal conditions, policy and the state of distributed equipment change. Observations may be delayed or incomplete, and actions take time to affect the physical state.

A generic discrete-time description is x(k+1) = f(x(k),u(k),w(k)), y(k) = g(x(k),v(k)), where x is the system state, u the applied action, w the disturbance, y the observation and v the observation uncertainty. The functions, units, sampling intervals and state dimensions are intentionally unspecified until the system boundary and evidence are known. Not all physical states are directly observable.

An operational feedback loop comprises observation, interpretation, decision, authorization, action, physical response and observation of that response. The network's actual state may differ from the requested state. Delayed or noisy feedback can cause oscillation, repeated activation or unsafe actions. Stability, recoverability and the consequences of changing one subsystem while another responds require examination; none are implied by a mathematically correct static decision.

**Question:** What time scales, dependencies and feedback mechanisms determine whether an adaptive change is effective, stable and reversible?

### 4.5 Security — trust, threats and post-quantum transition

Communication and decision processes depend on trustworthy data, permitted actions and secure protocols. Security is cross-cutting rather than a final step in a data-processing chain. Relevant properties include confidentiality, integrity, authentication, authorization and availability.

The threat model must distinguish ordinary operational faults, malicious alteration, compromised identities, unauthorized actions, replay, and the prospect of quantum-enabled attacks against vulnerable public-key cryptography. NIST's FIPS 203, 204 and 205 provide standards for post-quantum key establishment and digital signatures [12]. These are specific cryptographic primitives; adopting them alone does not establish end-to-end network security. The date of a cryptographically relevant quantum computer is unknown. A defensive transition assessment should distinguish current protection requirements, long-lived confidentiality exposure, cryptographic dependencies and migration constraints.

A signed observation can still be factually incorrect if its source is compromised. An accurate mathematical calculation can still be unauthorized. Conversely, an authorized action can have undesirable physical consequences. These are different properties with different evidence.

**Question:** Which trust assumptions underpin network observations and decisions, and how do protective mechanisms and migration requirements affect service, resources and risk?

### 4.6 Computer science — representation and processing of network information

Network systems generate telemetry, event histories, inventories, topology information, policies and service records. Their physical origins, measurement time, provenance, uncertainty and logical relationships matter as much as data volume. A distributed system must handle delayed events, duplicates, partial failures and evolving schemas or policies.

Data processing may support observation, correlation, simulation, analysis and decision evaluation. It consumes computing, storage and communication resources. An appropriate database must support the relevant semantics, freshness, integration and operational constraints. Raw database benchmark performance cannot establish an operator benefit independently of the task. Existing operator data systems and established database methods must be considered before proposing a new component.

RustedDuck is the intended candidate product. It is not assumed to be faster than conventional engines, capable of every analysis, or superior to an existing operator platform. Its role follows from the eventual research question and verified capabilities. Developing or optimizing the database is outside this manuscript's current scope.

**Question:** Which existing data-processing capabilities could contribute to understanding or operating the coupled network, and how would that contribution be distinguished from the capabilities already available?

### 4.7 Artificial intelligence — inference, intent and adaptation

AI can contribute to interpreting uncertain observations, forecasting, correlating events, explaining decisions and translating user intent. It is not necessarily required for all network decisions. Its outputs depend on input quality, the model's training and operational domain, and the available information at decision time.

The scientific assessment must distinguish prediction accuracy from operational benefit, and recommendation from authorized execution. A prediction should be compared with an appropriate non-AI method under the same information conditions. Any agent-assisted process requires bounded tasks, observable inputs and outputs, independent validation where consequences matter, and explicit treatment of errors and abstention. Processing, model execution and communication overhead belong to the system accounting.

n8n is a candidate interface for a later workflow demonstration, potentially including bounded agent steps. The visual representation is not the scientific model itself, a proof of correctness or a basis for choosing the research question. No agent framework or workflow is specified for implementation at this stage.

**Question:** Under what circumstances does interpretation or prediction improve the quality of network decisions rather than merely adding processing and uncertainty?

### 4.8 Economics — useful service, cost and adoption

The economic boundary must include delivered service, operating expenditure, capital requirements, integration and maintenance, security operations, and any constraints on adoption. Energy expenditure depends on consumption and applicable prices, but a reduction in electrical input does not automatically produce an equivalent reduction in total costs.

A later economic investigation should compare attributable incremental costs and benefits under explicit assumptions. It must not infer avoided outages, security losses, procurement commitments or commercial revenue from an isolated technical experiment. Where operator cost information is missing, a symbolic relationship or sensitivity analysis is more defensible than a numerical forecast.

**Question:** Which technically demonstrated effects translate into measurable operator or customer value, and under which economic and organizational conditions?

## 5. Coupling between perspectives

The eight perspectives are analytical viewpoints of one system, not independent workstreams or eight implementation commitments. The main research issue is their coupling. Several examples demonstrate why the distinction matters:

| Coupled change | Possible direct effect | Countervailing or indirect effect | Evidence needed |
|---|---|---|---|
| Reduced data transmission | Less traffic through a communication path | Local computation, memory, synchronization and possibly different information quality | Payload, delivered task quality, energy and delay within a common boundary |
| Resource sleep or consolidation | Lower electrical power in an equipment domain | Wake-up delay, reserve depletion, redistributed traffic, heat and capacity elsewhere | Confirmed states, service outcomes, total energy and transition costs |
| Processing closer to users | Reduced transport demand or delay in a specific path | Additional distributed infrastructure, replication, security and cooling requirements | End-to-end path, computation, utilization and resource accounting |
| Stronger cryptographic protection | Reduced exposure to specified threats if correctly deployed | Additional message size, processing, dependencies and migration effects | Approved security profile, interoperability, measured overhead and service continuity |
| More frequent sensing or inference | Better observability or prediction in some conditions | More signaling, processing, false alarms and potentially unstable feedback | Observability, prediction quality, action consequences and total cost |

These are conditional mechanisms, not findings that one effect is greater than another. The direction and size of the net effect depend on the network, workload, assumptions and selected boundary.

A scientific investigation should therefore specify the physical quantity or service outcome of interest, the mechanism that might change it, the data and decision chain through which it changes, and the compensating effects. Isolated improvements are not sufficient evidence for a system-wide claim.

## 6. Proposed research methodology

### 6.1 Phase A — descriptive foundation

Consolidate the architecture and terminology from public standards, operator documents and scientific literature. Describe the user, control, management, energy and trust flows. Record the eight perspectives with their quantities, time scales, constraints and interfaces. Do not select a database optimization, network intervention or agent role merely because it is available.

The output of this phase is a shared system description, a source register, explicit assumptions and a list of unresolved questions. The present draft begins this phase; a detailed literature review and cross-check of model boundaries are still required.

### 6.2 Phase B — operator and competition alignment

Map the system description to the already established 2027 competition requirements and public operator goals. Identify what the operator already does and what problem directions remain of scientific interest. Distinguish public evidence of an unmet need from a plausible research opportunity and from an unknown internal capability. Retain the existing requirements register and strategy analysis as evidence; do not derive new competition requirements from the eight perspectives.

The project lead selects and approves the actual research question and the breadth of the study. No application area or category change is decided by this manuscript.

### 6.3 Phase C — scientific formulation

For the approved question, define the system boundary, independent and dependent variables, relevant constraints, assumptions, competing explanations and falsifiable hypotheses. Determine which statements require a physical model, mathematical derivation, controlled experiment or operator validation. Establish what existing mechanisms provide a fair comparison.

Then identify which available technology is necessary to investigate the question. RustedDuck is a candidate data-processing substrate; other components are included only if their role is justified. The product objective must not predetermine the scientific conclusion.

### 6.4 Phase D — study design, not implementation

Before any implementation, prepare the evidence and experiment plan: required observations, provenance, measurement methods, calibration, comparable workloads, service/security tolerances, uncertainty and falsification conditions. Identify controlled synthetic studies that could be useful without claiming they represent real operator performance. Distinguish theoretical relations from measured quantities.

Approval of the research question and protocol precedes new engineering. The current manuscript does not select an algorithm, hardware platform, database benchmark, security implementation or agent topology.

### 6.5 Phase E — evaluation and scientific writing (conditional)

If later approved, carry out the study and report its results, including negative findings and limitations. A complete scientific paper would contain the specific research question, related work, model, method, results and discussion. The later practical demonstration should communicate the actual results rather than substitute for them.

No experiment has been conducted for this manuscript, and it therefore contains no fabricated results section. Existing finite reference calculations and auxiliary software tests belong to prior exploratory work, not to the evidence of a new system-level study.

## 7. Relationship to the earlier project work

The current competition requirements, historical finalist analysis and operator strategy review remain relevant. The previous technical concepts, finite optimization reference, control-loop contract and prototype/test sources are exploratory work. Their assumptions and results must remain attached to them; they are not discarded, but they do not establish which scientific question the network study should address.

The eight-perspective framework supersedes premature narrowing for the purposes of this manuscript only. It does not replace the canonical project documents, choose a new scope, expand the competition deliverables or authorize development. Existing database performance concerns are a reason to require evidence for any future feasibility claim, not to turn database tuning into the study's purpose.

RustedDuck and n8n may support the later approved research and presentation. Proprietary implementation and unpublished research are not part of this public foundation. No new code, benchmarking, deployment, external contact, application submission or legal commitment has been made.

## 8. Discussion, open questions and conclusion

This foundation is descriptive, not a new physical theory or a demonstrated innovation. It provides a common framework for reasoning about a telecommunications network across disciplines and makes the distinction between the actual physical system, its information representation and its operational control explicit.

The following decisions remain open for joint project-lead review: the precise research question, the relevant scope of the network, the physical and service quantities to investigate, the operator problem and comparison method, the contribution expected from the database, and the appropriate extent of AI and security research. Source completeness, operator-specific measurements and access conditions are not established. The manuscript also does not determine the final competition category or settle participation/IP conditions.

The next scientific step is to review and deepen the foundation, identify a defensible research question and approve the study plan. It is not to add code. The goal is to ensure that subsequent technology choices and claims follow from the observed system and the competition requirements rather than from the existence of a product or a previously implemented example.

## References

The following sources were checked on 16 December 2026; this is a preliminary source set, not a systematic literature review.

[1] Deutsche Telekom and T-Mobile US. T Challenge 2027, official focus and call. https://t-challenge.com/

[2] T Challenge 2027. Official Rules, including short initial outline and conditional development phase. https://t-challenge.com/rules/

[3] ITU-R. Recommendation M.2160-0 (November 2023), Framework and overall objectives of the future development of IMT for 2030 and beyond. Official overview: https://www.itu.int/en/ITU-R/study-groups/rsg5/rwp5d/IMT-2030/Pages/default.aspx

[4] Shannon, C. E. (1948). A Mathematical Theory of Communication. Bell System Technical Journal 27(3), 379–423; 27(4), 623–656. https://doi.org/10.1002/j.1538-7305.1948.tb01338.x and https://doi.org/10.1002/j.1538-7305.1948.tb00917.x

[5] 3GPP. TS 23.501, System architecture for the 5G System (5GS). Specification register: https://portal.3gpp.org/desktopmodules/Specifications/SpecificationDetails.aspx?specificationId=3144 . Applicable release to be pinned for a later technical study.

[6] ETSI. ES 203 228, Environmental Engineering: Assessment of mobile network energy efficiency. Work-item register: https://portal.etsi.org/webapp/workprogram/Report_WorkItem.asp?WKI_ID=69477 . Applicable version and measurement clauses to be reviewed before experimental use.

[7] Deutsche Telekom (23 February 2026). Telekom pioneers new cloud approach: Up to 65 percent energy savings in the 5G core network. https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/65-percent-energy-savings-in-5g-core . Operator announcement, not independent validation.

[8] Deutsche Telekom (25 February 2026). Telekom und Google Cloud: Agentic AI für bestes Netzerlebnis. https://www.telekom.com/de/newsroom/aktuelles/medieninformationen/2026/02/telekom-und-google-cloud-agentic-ai-fuer-bestes-netzerlebnis

[9] Deutsche Telekom (5 October 2026). AI Investor Day. https://www.telekom.com/ai-investor-day

[10] T Challenge (May 2026). Stanford Team Wins T Challenge 2026 With Breakthrough In AI-Native Telecom Efficiency. https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/

[11] Lee, C. Y., Mei, L., Yang, Y., Achour, S., and Kapetanovic, Z. (2026). Memento: Communicating Sensor Observations Through Shared Memory. Preprint, submitted 13 October 2026. https://arxiv.org/abs/2610.19227 . Abstract and public competition interview used here; not the original application.

[12] NIST (13 August 2024). Announcing Approval of Three Federal Information Processing Standards (FIPS) for Post-Quantum Cryptography. https://csrc.nist.gov/news/2024/postquantum-cryptography-fips-approved

Related project documents (working evidence, not approved conclusions): REQUIREMENTS.md, OPERATOR-STRATEGY.md, HISTORICAL-CONTRIBUTIONS.md, COMPETITION-CONCEPT.md V7, GAP-ANALYSIS.md, PROJECT-PLAN.md, SUBMISSION-READINESS.md and IP-PROTECTION.md.
