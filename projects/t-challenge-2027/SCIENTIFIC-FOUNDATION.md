# Telecommunications as a Coupled Physical, Information and Decision System
## Foundations for a scientific investigation of connected intelligence

Working manuscript 0.2 — 16 December 2026  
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

### 2.5 Literature-search method and evidence limits

A targeted interdisciplinary literature search on 16 December 2026 extended the preliminary references [1–12]. Search concepts included energy proportionality, site and end-to-end network power, information-theoretic energy limits, finite-blocklength communication, dynamic energy-delay trade-offs, age of information, network resilience, digital twin networks, data-center energy, mobile traffic prediction, post-quantum migration and telecommunications economics. Selection emphasized foundational publications, peer-reviewed studies, operator measurements and standards with explicit relevance to the eight perspectives. Sources include research from Europe, North America, China and Australia, including academia, industry and international standardization.

The review is narrative and purposive, not systematic or exhaustive. Search-engine discovery was followed by examination of available abstracts, publication records, selected paper sections and standards descriptions. For Verdú, Neely and Polyanskiy et al., the opening pages of the original papers were also visually checked, including the displayed equations in [15] and [16]. Where only abstracts or catalogue entries were accessible, the synthesis is restricted to what they support. No independent replication, full-text audit of every work, citation-network completeness or novelty search is claimed. Numerical claims are retained only with their stated source and scope. The additional references [13–36] are 24 distinct publications or standards; they are not 24 independently verified experimental data sets. The next review should retrieve complete texts where necessary and record page-level assumptions, measurement details and limitations before reusing quantitative results.

The literature is interpreted on five distinct evidence levels: physical or mathematical relationship under specified assumptions; proposed model or method; simulation result; instrumented experimental or field observation; and standard/architectural requirement. A standard is not proof of field performance. Model fitting and simulation on realistic inputs do not independently validate the model against the actual physical network. Results from older technologies remain useful for mechanisms and methodology but require new calibration before quantitative application to present networks.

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

#### Research synthesis: the physical power boundary

Auer et al. [13] connect the RF power delivered by radio equipment with electrical supply power at the site, and include geographic and temporal traffic variation. This is a more appropriate methodological starting point than assuming that a reduction in transmitted bits necessarily produces the same fractional reduction in site power. Their 2011 equipment parameters are not contemporary 5G measurements. Baliga et al. [14] compare access technologies through component-level power models, demonstrating the importance of separating access equipment, customer equipment and shared infrastructure. Their historical technology comparisons must not be used as current equipment rankings.

Energy proportionality in servers was formulated as a design objective by Barroso and Hölzle [17], who identify the poor efficiency of lightly utilized equipment. Masanet et al. [18] show why data-center electricity estimates need to account for changing hardware, infrastructure efficiency and workload distribution rather than extrapolating demand alone. These studies connect the radio and computing perspectives without implying that their load-power curves are identical.

Mytton, Lundén and Malmodin [19] explicitly challenge linear conversion from transmitted volume to network energy. A companion analysis [20] distinguishes energy intensity used to allocate historical consumption from estimates of the physical consequences of changed traffic. This distinction is essential for an intervention study: an average joules-per-bit value describes an allocation under particular conditions, whereas marginal energy depends on the state and response of the infrastructure. The European operator study [21] reports that aggregate electricity consumption of its reporting group changed little from 2015 to 2018 while data traffic grew substantially. That historical aggregate is not a causal estimate for any one technology or operator intervention.

A simplified local power model may be written as P_i(t)=P_idle,i(s_i)+P_variable,i(s_i,l_i,z_i), with confirmed equipment state s_i, load l_i and environmental or channel conditions z_i. The expression is a bookkeeping decomposition, not a fitted law. Even if variable power is affine in load over one operating region, idle power, transitions, nonlinear thermal response, interference and shared equipment can invalidate the relationship outside that region. Measurements must distinguish RF output, equipment electrical input, site electrical input and facility-level energy. In particular, PUE-like facility ratios cannot be treated as an independent additive energy term if the facility meter already contains IT load.

The physical research question remains open: which state-dependent energy changes are actually available while preserving service and resilience? Quantitative work requires contemporary component measurements and declared accounting boundaries, not only theoretical information limits.

### 4.2 Information theory — communication, redundancy and meaning

Information is generated, encoded, carried, decoded, stored and transformed. A useful distinction is between the statistical information of a source, the volume of transmitted symbols or bytes, and the information relevant to a particular operational task. These are not interchangeable.

For a discrete source X with probabilities p(x), Shannon entropy is H(X) = -sum_x p(x) log2 p(x), in bits. For an idealized band-limited additive white Gaussian noise channel, C = B log2(1 + S/N), with B in hertz and C in bit/s. These are models with stated assumptions, not measurements or direct capacity predictions for an interfering, multi-user mobile network.

Redundancy may be removed by appropriate coding or references, but repetition can also be deliberate: error correction, retransmission, availability and security all introduce additional communication. Some messages carry little payload while being operationally indispensable. Task-specific relevance cannot be inferred merely from a smaller representation or approximate similarity.

**Question:** What information is necessary to deliver the service and operate the network, and what are the costs and consequences of transmitting, storing or reconstructing it differently?

#### Research synthesis: three different limits on information and energy

Verdú [15, p. 1319, equations (1)–(3)] examines the power-bandwidth trade-off for reliable communication. For the ideal band-limited AWGN channel, with received power P_r and one-sided noise spectral density N_0, C(B)=B log2(1+P_r/(B N_0)). In the infinite-bandwidth limit, C tends to P_r/(N_0 ln 2); therefore the limiting received signal energy per information bit is E_b/N_0=ln 2, approximately -1.59 dB. This limit assumes ideal coding and vanishing spectral efficiency. It is not the electrical energy consumed by a radio transmitter, base station or network, and is not generally attainable with a finite latency and bandwidth budget.

Polyanskiy, Poor and Verdú [16, p. 2307, equation (1)] characterize coding under finite blocklength and a specified error probability. In the applicable normal approximation, the achievable rate per channel use is approximately C-sqrt(V/n) Q^{-1}(epsilon), where V is channel dispersion, n blocklength, epsilon target error probability and Q the Gaussian tail function. The approximation is not a general exact equality. Short messages, strict reliability requirements and deadlines therefore cannot be evaluated with asymptotic capacity alone.

Landauer [22] relates logically irreversible information erasure to thermodynamic dissipation, and Bérut et al. [23] experimentally examined the bound in a controlled physical system. For ideal isothermal erasure of an unbiased classical bit, k_B T ln 2 is the minimum associated average heat under the relevant assumptions. It is not a universal energy cost per database operation or transmitted bit. The channel limit above concerns received signal energy relative to noise, while the erasure bound concerns a thermodynamic process; these are not interchangeable bounds. Neither predicts the electrical cost of current equipment without a physical model.

A separate information question is temporal validity. Yates et al. [24] synthesize Age of Information (AoI) research. For time t and generation timestamp u(t) of the most recently received status update in generation order, Delta(t)=t-u(t). This distinguishes freshness from the latency of a single successfully transmitted message and from statistical entropy. A network may transmit many bytes while its decision-maker lacks sufficiently current state. Conversely, suppressing updates may save communication while increasing the age of evidence. A valid future study should identify the information relevant to service and control, the freshness required by that decision, and the physical cost of maintaining it.

No new compression method is proposed. The cited results establish distinct limits and observables which prevent invalid conversions between bits, energy, computation and decision quality.

### 4.3 Network engineering — topology, capacity and service

The infrastructure can be described through interacting physical and logical topology models. Capacity, delay, service requirements, faults and resource availability vary across domains. A user's observed response time includes propagation, transmission, queueing, processing and potentially application delay. The terms must be defined along the actual path and not double-counted.

Conservation of traffic or requests within a specified accounting boundary is a useful check: offered work and initial pending work must be reconciled with completed, rejected, lost, expired and final pending work. Different units and application semantics require separate accounting. Throughput, goodput and transmitted bytes are not identical measures. Tail latency and availability cannot be inferred from mean latency alone.

A local improvement may shift a bottleneck to another link, function or facility. A sleeping resource can reduce power while reducing available coverage, reserve or capacity. A service requirement may prevent an otherwise attractive resource transition.

**Question:** How do local changes propagate through the network and affect the actual service delivered to its users?

#### Research synthesis: topology and service as physical constraints

The 2011 component models [13,14] and the 2026 end-to-end modeling study [25] motivate examination of energy across RAN, transport and core rather than assigning the entire effect to one node. The recent study compares three RAN arrangements under rural and urban assumptions using simulated deployments and parameterized power models. It is useful for study design, but Monte Carlo variation in modeled geometry is not an independent field validation of power models or a demonstration of a universal architecture advantage.

Vallero et al. [26] examine base-station deactivation across frequencies and radio technologies, explicitly accounting for coverage and reassignment of users. Their results are simulation-dependent; the underlying data are confidential. They demonstrate that the energy effect of switching one resource cannot be determined independently of the remaining network.

ITU-T L.1390 [27] documents energy-saving mechanisms for 5G RAN equipment and includes network-level coordination and case material. It provides terminology for existing practice, not a mandate to construct a new RAN controller. The engineering foundation should include physical link and coverage constraints, logical forwarding, service admission and resource states, while distinguishing these from actual measurements and operator-specific deployment. At this stage neither the radio architecture nor a specific intervention has been selected.

### 4.4 System dynamics — changing state and feedback

A network operates continuously and adapts on different time scales. Demand, mobility, faults, thermal conditions, policy and the state of distributed equipment change. Observations may be delayed or incomplete, and actions take time to affect the physical state.

A generic discrete-time description is x(k+1) = f(x(k),u(k),w(k)), y(k) = g(x(k),v(k)), where x is the system state, u the applied action, w the disturbance, y the observation and v the observation uncertainty. The functions, units, sampling intervals and state dimensions are intentionally unspecified until the system boundary and evidence are known. Not all physical states are directly observable.

An operational feedback loop comprises observation, interpretation, decision, authorization, action, physical response and observation of that response. The network's actual state may differ from the requested state. Delayed or noisy feedback can cause oscillation, repeated activation or unsafe actions. Stability, recoverability and the consequences of changing one subsystem while another responds require examination; none are implied by a mathematically correct static decision.

**Question:** What time scales, dependencies and feedback mechanisms determine whether an adaptive change is effective, stable and reversible?

#### Research synthesis: dynamic trade-offs, observation and the existing control architecture

Neely [28] studies stochastic wireless-network control in which energy and delay are linked through queueing and time-varying channels. Under the paper's assumptions, near-optimal average power can be obtained at a cost in delay; the result does not imply a corresponding guarantee for a present operator network with arbitrary hard deadlines, faults and security conditions. The related multi-user analysis [29] investigates fundamental delay costs of approaching minimum power. These are theoretical precedents for explicitly considering time and waiting rather than only steady-state energy.

Age of Information [24] adds another time dimension: the delay of the observation on which the controller acts. Control delay consists of observation generation, transmission and processing, decision, authorization and actuation. The physical response then requires additional time before it is observed. A stale but correctly processed snapshot is not the same as a current physical state.

ITU-T Y.3090 and Y.3091 [30,31] establish digital twin network architecture and capability assessment. Representation, interaction, prediction, optimization and autonomy are distinguished; the existence of a digital model is not evidence of an autonomous control loop. These standards are particularly relevant to the network-as-system perspective, but a new digital twin platform is not an approved deliverable. The prior controller example is only one possible bounded representation.

For a future analysis, define state transition time, update generation and reception times, decision time, command application time, and observation of the effect. Each event should carry a clearly defined clock or synchronization uncertainty. The system may react on several time scales; a controller that acts faster is not necessarily more stable or useful. The research question must precede any selection of control law, simulation or agent.

### 4.5 Security — trust, threats and post-quantum transition

Communication and decision processes depend on trustworthy data, permitted actions and secure protocols. Security is cross-cutting rather than a final step in a data-processing chain. Relevant properties include confidentiality, integrity, authentication, authorization and availability.

The threat model must distinguish ordinary operational faults, malicious alteration, compromised identities, unauthorized actions, replay, and the prospect of quantum-enabled attacks against vulnerable public-key cryptography. NIST's FIPS 203, 204 and 205 provide standards for post-quantum key establishment and digital signatures [12]. These are specific cryptographic primitives; adopting them alone does not establish end-to-end network security. The date of a cryptographically relevant quantum computer is unknown. A defensive transition assessment should distinguish current protection requirements, long-lived confidentiality exposure, cryptographic dependencies and migration constraints.

A signed observation can still be factually incorrect if its source is compromised. An accurate mathematical calculation can still be unauthorized. Conversely, an authorized action can have undesirable physical consequences. These are different properties with different evidence.

**Question:** Which trust assumptions underpin network observations and decisions, and how do protective mechanisms and migration requirements affect service, resources and risk?

#### Research synthesis: resilience and post-quantum system costs

Sterbenz et al. [32] provide an architectural treatment of resilience and survivability that relates protective measures to detection, remediation and recovery. Availability under a defined disturbance is not identical to confidentiality or authentication. A system can remain operational but deliver degraded service, or remain cryptographically protected while failing availability requirements. Evaluation needs a defined challenge model and observed service outcomes.

Recent O-RAN and 5G core investigations [33,34] consider post-quantum cryptographic mechanisms in actual network protocol contexts. The available abstracts describe testbed evaluation of TLS protection between RAN components and configurable PQC integration in the Open5GS service-based architecture. At this review stage the reported methods are evidence that such experiments already exist; specific performance values, profile equivalence and residual security properties have not been independently examined. No numerical overhead is inferred from them. They are relevant comparators for a future approved question, not reasons to build another cryptographic implementation.

PQC and quantum communications are distinct research areas. A migration to standards-based post-quantum algorithms is a software/protocol and operational transition; it does not require the assumption that quantum key distribution is necessary or that a cryptographically relevant quantum computer already exists. The physics of quantum computing motivates the risk, but the engineering question concerns actual protocol behavior, implementation, key lifecycle, dependency and service continuity. No date for Q-day or private cryptographic claim forms part of the evidence. Network security can only be evaluated relative to explicitly stated threats and trust assumptions.

### 4.6 Computer science — representation and processing of network information

Network systems generate telemetry, event histories, inventories, topology information, policies and service records. Their physical origins, measurement time, provenance, uncertainty and logical relationships matter as much as data volume. A distributed system must handle delayed events, duplicates, partial failures and evolving schemas or policies.

Data processing may support observation, correlation, simulation, analysis and decision evaluation. It consumes computing, storage and communication resources. An appropriate database must support the relevant semantics, freshness, integration and operational constraints. Raw database benchmark performance cannot establish an operator benefit independently of the task. Existing operator data systems and established database methods must be considered before proposing a new component.

RustedDuck is the intended candidate product. It is not assumed to be faster than conventional engines, capable of every analysis, or superior to an existing operator platform. Its role follows from the eventual research question and verified capabilities. Developing or optimizing the database is outside this manuscript's current scope.

**Question:** Which existing data-processing capabilities could contribute to understanding or operating the coupled network, and how would that contribution be distinguished from the capabilities already available?

#### Research synthesis: data as a representation of a physical system

The digital twin recommendations [30,31] and network resilience research [32] offer architectural precedents for collecting and relating physical-network observations. In the present scientific description, distinguish an observation, an inferred state, a predicted state, a proposed action and an observed outcome. Each has different provenance and uncertainty. A data record is not an actual physical state simply because it has been stored successfully. Derived data need a link to the original observation and applicable model.

This creates a joint question for information science and computing: what representation supports analysis at the required spatial and temporal granularity, including data that are missing, stale or inconsistent? The value of the representation depends on the specific task. No database architecture, compression scheme or mathematical optimization is selected as the research contribution. The existing operator platform and RustedDuck remain possible means of processing information. Their performance is a practical constraint, not the physical research object.

### 4.7 Artificial intelligence — inference, intent and adaptation

AI can contribute to interpreting uncertain observations, forecasting, correlating events, explaining decisions and translating user intent. It is not necessarily required for all network decisions. Its outputs depend on input quality, the model's training and operational domain, and the available information at decision time.

The scientific assessment must distinguish prediction accuracy from operational benefit, and recommendation from authorized execution. A prediction should be compared with an appropriate non-AI method under the same information conditions. Any agent-assisted process requires bounded tasks, observable inputs and outputs, independent validation where consequences matter, and explicit treatment of errors and abstention. Processing, model execution and communication overhead belong to the system accounting.

n8n is a candidate interface for a later workflow demonstration, potentially including bounded agent steps. The visual representation is not the scientific model itself, a proof of correctness or a basis for choosing the research question. No agent framework or workflow is specified for implementation at this stage.

**Question:** Under what circumstances does interpretation or prediction improve the quality of network decisions rather than merely adding processing and uncertainty?

#### Research synthesis: prediction, physical effects and observability

The study Smarter Base Station Sleeping [35] identifies an important coupling: when sites sleep, the observations available to a traffic predictor also change. The authors report numerical evaluation on actual traffic logs; this is evidence about the tested prediction method and not direct proof of site-level energy savings. This creates a feedback problem: intervention changes both the physical state and the information available to estimate it. The ITU RAN energy-saving recommendation [27] also documents AI-assisted methods, demonstrating that the broad idea is already established in network practice.

The Stanford precedent [10,11] addresses recurring observations and local-versus-remote processing. Its empirical setting differs from mobile-network state estimation. The transferable research method is to account for the complete cost of information acquisition, local processing, transport and task outcome, including cases with low recurrence or limited benefit.

Prediction and decision support need not employ autonomous agents. A later scientific question may compare conventional estimators, statistical prediction or AI methods. The common evaluation should use the same available history and information cutoff, and should account for false predictions, missing observations and actual service effects. No AI role is selected, and no existing model is assumed to improve a decision.

### 4.8 Economics — useful service, cost and adoption

The economic boundary must include delivered service, operating expenditure, capital requirements, integration and maintenance, security operations, and any constraints on adoption. Energy expenditure depends on consumption and applicable prices, but a reduction in electrical input does not automatically produce an equivalent reduction in total costs.

A later economic investigation should compare attributable incremental costs and benefits under explicit assumptions. It must not infer avoided outages, security losses, procurement commitments or commercial revenue from an isolated technical experiment. Where operator cost information is missing, a symbolic relationship or sensitivity analysis is more defensible than a numerical forecast.

**Question:** Which technically demonstrated effects translate into measurable operator or customer value, and under which economic and organizational conditions?

#### Research synthesis: physical and economic accounting

The historical European operator dataset [21] distinguishes network energy and overhead; the data-center analysis [18] distinguishes efficiency improvements from growth in computing demand. These provide empirical motivation to examine absolute energy, energy intensity and service separately. Neither provides the investment or operating costs of a new database deployment. For techno-economic modeling, Oughton and Frias [36] investigate 5G rollout, coverage and infrastructure costs using geographically explicit assumptions. Their 2018 scenarios illustrate the need to examine density, coverage and capital expenditure together; they are not current operator prices or forecasts.

A future assessment can distinguish four questions: total energy in the physical boundary, allocation of that energy among services, incremental energy caused by a specified intervention, and attributable economic effect. Carbon emissions additionally depend on the generation mix and accounting method; they are not identical to energy. The economic significance of a physical change requires actual tariffs, service obligations, existing assets and integration costs. No monetary saving or sales claim is derived here.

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

### 5.1 Cross-disciplinary synthesis from the literature

The research already contains several overlapping models, but they describe different physical and logical quantities. A common descriptive framework should keep the following interfaces explicit:

| Interface | Coupling and potential conflict | Scientific foundation |
|---|---|---|
| Electromagnetic channel to equipment power | A theoretically more efficient transmission can change required bandwidth, coding, circuit activity or latency | Verdú [15], Polyanskiy et al. [16], Auer et al. [13] |
| Workload to site/facility energy | Lower throughput or fewer bytes need not reduce fixed operating power | Barroso and Hölzle [17], Mytton et al. [19], intensity critique [20] |
| Network resource state to observations | Sleeping or unavailable resources can remove information needed for prediction | Smarter Base Station Sleeping [35], AoI [24] |
| Energy control to service and resilience | Capacity reduction may alter queueing, coverage and recovery | Neely [28,29], Vallero et al. [26], Sterbenz et al. [32] |
| Trust to communication and control | Security profiles can change protocol processing and migration behavior; authenticated data can still be stale or wrong | NIST [12], recent RAN/core PQC work [33,34] |
| Physical system to digital representation | Observed state, modeled state and actual state must not be conflated | ITU-T Y.3090/Y.3091 [30,31] |
| Physical outcomes to costs | Allocated energy intensity is not the marginal energy of an intervention; physical benefit is not automatically economic benefit | [18–21,36] |

One bookkeeping consequence follows without a numerical network model. Let E_base and E_changed denote electrical energy measured over a comparable boundary and interval. A reduction in one component has no necessary implication for E_base-E_changed because other components can change. If a disjoint decomposition exists, the net change is the sum of component changes; if components share a meter, the individual contributions are not generally identifiable from the total alone. Similarly, a reduced byte count cannot determine a corresponding reduction in E without a state-dependent energy relationship. These are consequences of the accounting definitions, not an original physical law.

### 5.2 Candidate unifying scientific object — for discussion, not scope approval

The eight perspectives may be joined by following a service and its associated observations through a coupled physical system: service demand and environmental disturbance change physical state; the resulting signals and measurements carry limited and potentially outdated information; data processing produces an interpretation or prediction; a permitted decision alters a resource state; the resulting service, energy and trust outcomes are observed. This is a descriptive feedback chain with distinct data, physical, and authorization boundaries, not a proposed implementation.

For a subsequent study, possible observables include total electrical energy E, delivered useful service S, latency distribution L, observation age Delta, resource readiness R, trust/security properties K and attributable cost C. The list is not a scalar optimization objective. The variables have different units, and there is no justified universal weighting or conversion between them. The eventual research question should identify the relevant subset, declared constraints and causal mechanism. A scientific contribution could consist of a validated relationship between previously studied quantities, a comparative study or a demonstration of a previously unmeasured interaction; none is asserted here. Determine whether the research already addresses the proposed interaction before claiming a gap.

### 5.3 Limits of the current synthesis

The cited work establishes that holistic energy modeling, closed-loop control, freshness, digital twins, AI-enabled resource adaptation and PQC network integration are active and in some respects mature research areas. Consequently, merely combining their names does not establish a novel research contribution. The remaining foundation work is a complete, critically assessed literature comparison at the chosen interaction level, including primary methods, data, assumptions, geographic and temporal scope, conflicting results and relevance to current operator infrastructure. Full-text study of [25,33,34,35] is especially necessary before quantitative use. No particular gap or intervention is approved. The project lead retains selection of the scientific question after reviewing the integrated foundation.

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

The original preliminary references [1–12] are retained. The additional targeted search on 16 December 2026 is documented in section 2.5; [13–36] identify the selected research and standards. Bibliographic metadata and access levels are distinguished from full-text or empirical verification. This is not a systematic literature review.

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

[13] Auer, G., et al. (2011). How much energy is needed to run a wireless network? IEEE Wireless Communications 18(5), 40–49. https://doi.org/10.1109/MWC.2011.6056691 — institutional abstract and bibliographic record reviewed.

[14] Baliga, J., Ayre, R., Hinton, K., and Tucker, R. S. (2011). Energy Consumption in Wired and Wireless Access Networks. IEEE Communications Magazine, June 2011. https://www.bio-friendly-it.com/wp-content/uploads/2020/06/BaligaAyreHintonTuckerIEEECommsMag2011.pdf — indexed abstract and introduction reviewed; no contemporary equipment estimates adopted.

[15] Verdú, S. (2002). Spectral Efficiency in the Wideband Regime. IEEE Transactions on Information Theory 48(6), 1319–1343. https://web.mit.edu/6.441/www/reading/verdu_wideband.pdf — original opening page, equations (1)–(3), text and rendered page inspected.

[16] Polyanskiy, Y., Poor, H. V., and Verdú, S. (2010). Channel Coding Rate in the Finite Blocklength Regime. IEEE Transactions on Information Theory 56(5), 2307–2359. https://doi.org/10.1109/TIT.2010.2043769 — original opening page and equation (1) inspected.

[17] Barroso, L. A., and Hölzle, U. (2007). The Case for Energy-Proportional Computing. IEEE Computer 40. https://research.google/pubs/the-case-for-energy-proportional-computing/ — author-affiliated publication abstract.

[18] Masanet, E., Shehabi, A., Lei, N., Smith, S., and Koomey, J. (2020). Recalibrating global data center energy-use estimates. Science. https://energyanalysis.lbl.gov/publications/recalibrating-global-data-center — laboratory publication record.

[19] Mytton, D., Lundén, D., and Malmodin, J. (2024). Network energy use not directly proportional to data volume: The power model approach for more reliable network energy consumption calculations. Journal of Industrial Ecology. https://doi.org/10.1111/jiec.13512 — abstract and relevant passages.

[20] Energy consumption of data transfer: Intensity indicators versus absolute estimates (2024). Journal of Industrial Ecology. https://doi.org/10.1111/jiec.13513 — section on limits of intensity estimates examined; full author metadata to be completed during bibliography review.

[21] Lundén, D., Malmodin, J., Bergmark, P., and Lövehagen, N. (2022). Electricity Consumption and Operational Carbon Emissions of European Telecom Network Operators. Sustainability 14(5), 2637. https://doi.org/10.3390/su14052637 — study abstract and reported historical scope.

[22] Landauer, R. (1961). Irreversibility and Heat Generation in the Computing Process. IBM Journal of Research and Development 5(3). https://ieeexplore.ieee.org/document/5392446 — publication abstract.

[23] Bérut, A., et al. (2012). Experimental verification of Landauer's principle linking information and thermodynamics. Nature. https://doi.org/10.1038/nature10872 — publication abstract.

[24] Yates, R. D., Sun, Y., Brown, D. R., Kaul, S. K., Modiano, E., and Ulukus, S. (2021). Age of Information: An Introduction and Survey. IEEE Journal on Selected Areas in Communications 39(5). https://doi.org/10.1109/JSAC.2021.3065072 — MIT publication record; detailed results not audited.

[25] End-to-End Energy Efficiency Evaluation of 5G Networks in Dense Urban and Rural Scenarios Using Empirical Modeling and Monte Carlo Simulation (2026). Applied Sciences 16(17), 8765. https://www.mdpi.com/2076-3417/16/17/8765 — abstract and method overview; full parameter validation pending.

[26] Vallero, G., Meo, M., Joseph, W., and Deruyck, M. (2025). Threshold-based 5G NR base station management for energy saving. Computer Networks 259, 111070. https://doi.org/10.1016/j.comnet.2025.111070 — abstract, method description and data availability.

[27] ITU-T (2022). Recommendation L.1390, Energy saving technologies and best practices for 5G radio access network (RAN) equipment. https://www.itu.int/epublications/publication/itu-t-l-1390-2022-08-energy-saving-technologies-and-best-practices-for-5g-radio-access-network-ran-equipment — public recommendation passages.

[28] Neely, M. J. (2006). Energy Optimal Control for Time Varying Wireless Networks. IEEE Transactions on Information Theory 52(7). https://viterbi-web.usc.edu/~mjneely/pdf_papers/neely-energy-it.pdf — original opening page and problem description inspected.

[29] Neely, M. J. (2007). Optimal Energy and Delay Tradeoffs for Multi-User Wireless Downlinks. IEEE Transactions on Information Theory 53(9). https://viterbi-web.usc.edu/~mjneely/pdf_papers/energy-delay-it.pdf — indexed abstract.

[30] ITU-T (2022). Recommendation Y.3090, Digital twin network — Requirements and architecture. https://www.itu.int/ITU-T/workprog/wp_item.aspx?isn=16339 — official work-item summary.

[31] ITU-T (2023). Recommendation Y.3091, Digital twin network — Capability levels and evaluation methods. https://www.itu.int/epublications/publication/itu-t-y-3091-2023-12-digital-twin-network-capability-levels-and-evaluation-methods — official overview.

[32] Sterbenz, J. P. G., et al. (2010). Resilience and survivability in communication networks: Strategies, principles, and survey of disciplines. Computer Networks. https://www.sciencedirect.com/science/article/pii/S1389128610000824 — abstract.

[33] Toward Post-Quantum Secure O-RAN: Testbed Evaluation of PQC-Enabled Transport Layer Security (2026). IEEE Xplore record 11746887. https://xplorestaging.ieee.org/document/11746887/ — indexed abstract; authors, final bibliographic details and measurements pending full-text review.

[34] System-level evaluation of Post-Quantum Cryptography in 5G core Service-Based Architectures (2026). Computer Networks publication record. https://www.sciencedirect.com/science/article/pii/S1389128626009989 — publisher preview; full results and bibliographic details pending.

[35] Smarter Base Station Sleeping for Greener Cellular Networks. IEEE Network 35(6), 98–103 (2021 issue; publication record January 2022). https://doi.org/10.1109/MNET.110.2100224 — abstract; authors and full evaluation to be verified in bibliographic review.

[36] Oughton, E. J., and Frias, Z. (2018). The cost, coverage and rollout implications of 5G infrastructure in Britain. Telecommunications Policy 42(8), 636–652. https://doi.org/10.1016/j.telpol.2017.07.009 — article metadata and abstract.

Related project documents (working evidence, not approved conclusions): REQUIREMENTS.md, OPERATOR-STRATEGY.md, HISTORICAL-CONTRIBUTIONS.md, COMPETITION-CONCEPT.md V7, GAP-ANALYSIS.md, PROJECT-PLAN.md, SUBMISSION-READINESS.md and IP-PROTECTION.md.
