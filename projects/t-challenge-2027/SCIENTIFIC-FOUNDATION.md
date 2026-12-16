# Telecommunications as a Coupled Physical, Information and Decision System
## Current research synthesis for energy-adaptable, trustworthy operator networks

Working manuscript 0.4 — 16 December 2026. Non-confidential scientific working draft for project-lead review. This revision reorganizes the literature around actual carrier-network operation and current research (2024–2026). It retains the eight agreed scientific perspectives. It is not a new scope approval, an original experimental result, a selected solution architecture or an implementation authorization. The broader historical review in revision 0.3 (commit bb2b257161cd79ba4e1e753577f4488b697900cf) remains available as supporting background; its bibliography is not an evidence count for this current review.

### Abstract

Energy-adaptable telecommunications networks require coordination of communication and computation across heterogeneous operating domains, while preserving the availability and quality of services and the integrity of operational decisions. This working manuscript synthesizes contemporary scientific literature, standards and operator research to establish the conditions for an end-to-end investigation. Deutsche Telekom's Full-Stack Energy Efficiency work and MINDR provide direct operator reference points. Recent research on optical transport orchestration, cross-domain assurance, causal energy accounting, information reuse and cryptographic migration identifies distinct, interacting constraints. We distinguish physical effects, measured observations, modeled outcomes, normative requirements and prospective architecture. The central open question is which technically demonstrable improvement can complement the existing operator infrastructure. RustedDuck is a candidate information-processing substrate, not an assumed performance advantage. The research question, criteria and final method remain subject to project-lead approval. No network-wide savings, superior database performance or completed secure deployment are claimed.

## 1. Scope: the operator network as a physical and operational system

The 2027 T Challenge [1] explicitly addresses energy adaptation across radio access, transport, core, edge, cloud and data-centre infrastructure. It asks for service preservation, heterogeneous brownfield integration and measurable value. The separate trusted-autonomy topic supplies relevant security and decision-quality context. One or more capabilities can be addressed; this is not a requirement to build an entire replacement network. The competition's quantum-resource service topic is not the same as defensive post-quantum migration.

The physical research boundary is the operator's production infrastructure and the service delivered through it, not residential Wi-Fi, isolated sensor links or a single edge server. Mobile and fixed access are included in the system description where relevant; Deutsche Telekom's Horizontal Telco Cloud explicitly concerns fixed and mobile core transformation [2,3]. End devices and third-party clouds are boundary interfaces rather than assumed operator-owned resources. The exact deployment and ownership boundaries remain unknown. No packet path is assumed to traverse every listed domain.

Two directions of coupling are essential:

- Vertical: physical hardware, operating systems, virtualized infrastructure, platforms, network functions and service behavior.
- Horizontal: access (mobile and fixed), aggregation and optical/IP transport, core, edge and cloud, including shared facilities and operational management.

In addition to customer traffic, distinguish control signaling, management/telemetry, energy and trust flows. A change to service demand can alter the traffic path, allocation of compute and physical states. Control and management processes consume resources even without payload traffic. Availability, emergency services, recovery and protection impose constraints on readiness. A theoretical zero-load energy target does not authorize removal of those necessary functions.

A representative scientific accounting boundary contains access equipment, transport nodes and links, network-function hosting, relevant compute and storage, and site infrastructure. Use disjoint electrical input measurements or explicitly justified allocations; do not count facility and equipment meters twice. The network's actual energy, customer outcome and operations may be different from the outputs predicted by its digital representation.

The eight perspectives approved for the manuscript are preserved. They describe the same system and are not separate development projects. No mathematical database optimization or comparison against DuckDB as a competition success condition. The actual task must be feasible on available software; if it is not, record that fact rather than assume future performance improvements.

## 2. Operator baseline: begin with what the Telekom already does

### 2.1 Full-Stack Energy Efficiency and Horizontal Telco Cloud

The technical whitepaper Full-Stack Energy Efficiency on the Horizontal TelCo Cloud [2], published with the 23 February 2026 operator announcement [3], is the primary reference for our energy research. It describes a program started in 2024 and based on coordinated changes at hardware, platform and application levels. It evaluates dynamic capacity adaptation, user-plane offloading, CPU behavior and control-plane scaling. Its experiments use a dedicated 5G core laboratory with heterogeneous Kubernetes clusters. Infrastructure power is observed using Redfish and workload attribution uses Kepler. Direct electrical measurement and attributed energy must not be conflated.

The authors report a maximum low-load reduction of 65% and substantial user-plane throughput gains in their evaluated settings. These are reported results within a defined core-network study, not network-wide annual savings or independent replication. The press release additionally reports initial live testing; do not treat the laboratory result as proof of the same fleet-wide production effect.

An internal numerical consistency check is instructive. Table II (PDF page 7) gives 4.00 and 3.02 kWh/day for two UPF offloading configurations. From these displayed values the relative decrease is (4.00-3.02)/4.00 = 24.5%, whereas the preceding discussion states 27%. The displayed latency values, 3.26 and 0.46 ms, imply a ratio of about 7.09 rather than more than ten. The text may refer to a different measurement or unreported aggregation; the discrepancy cannot be reconciled from these entries alone. Preserve the reported values and table calculation separately. Do not copy the narrative as a verified result or infer the missing explanation. This is a source-consistency observation, not a critique of the whole research program.

Two findings are especially relevant for subsequent study design. First, user-plane demand and control-plane activity have different profiles, so payload volume alone cannot specify the required network state. Second, the authors explicitly identify improved capacity prediction, closer integration of current energy observations, and evolution towards 6G as future work (section VII). These are documented research directions, not proof of an unfilled procurement need. The existing approach, not an always-on straw-man system, is the relevant operator comparator.

### 2.2 Cross-domain operation and MINDR

At the AI Investor Day on 5 October 2026 [4], Telekom presents MINDR as a modular observability and incident-management platform. Printed slide 28 maps devices, access, transport and edge, core and own cloud, and cloud, with MINDR positioned over the central operator domains. The following slide describes correlation, diagnosis, remediation and learning, including verification and approval/escalation. This is a published architecture and program direction; it does not establish universal deployment or disclose the precise internal data model and interfaces.

The distinction between vertical and horizontal operation follows directly: the energy program is a full-stack core study; the MINDR architecture is a cross-domain operations program. They cannot be treated as evidence that a specific joint energy/security/assurance capability either exists or is missing. The appropriate question is what useful function might complement both, not how to build another agent platform.

Prior OPERATOR-STRATEGY.md records the Unified Data Platform, OCA, RAN Guardian, T-Mobile US initiatives and security partnerships. These are retained as related work rather than proposed replacements. The detailed compatibility and data-access assumptions remain unconfirmed.

## 3. Contemporary scientific comparison, 2024–2026

### 3.1 Physical energy and causal accounting across the network

Schien et al. [5] (July 2025) distinguish short-run wired network base power from longer-term capacity expansion driven by peaks. Their causal model is informed by BT R&D consultations and illustrated with traffic measurements from one deployed UK core router in March 2024. The resulting allocation functions are examples, not measured energy reductions from changing the traffic. This is directly relevant to an operator: lowering transmitted volume without changing active capacity may have little short-run physical effect, while sustained reductions in peak demand may alter investment requirements. Fixed-line and optical transport must not be modeled as low-power sensor radios.

A 2026 comparison of distributed, centralized and cloud RAN [6] uses parameterized power modeling and Monte Carlo deployments for urban and rural scenarios. Importantly, the backhaul and core assumptions are identical across the compared architectures. It is therefore a useful comparative model, not an experimental answer to general cross-domain energy adaptation. Its system boundary and calibration must be examined before adopting numerical values. The public 2026 live RAN counter dataset [7] offers potential empirical inputs for the access domain, but does not constitute a complete operator-wide energy or service trace.

The ITU's June 2026 multidimensional energy-efficiency supplement [8] supports reporting service quality together with energy rather than reducing everything to one traffic-normalized metric. The 2026 GSMA operator energy benchmark [9] and Mobile Net Zero report [10] provide industry-scale context, not per-action causal measurements. The ITU fixed-network energy work item [11] explicitly covers access, transport and IP equipment; it remains under study, not a finalized recommendation. Fixed networks therefore belong in the scientific boundary.

### 3.2 Transport and network-wide resource coordination

Karunakaran et al. [12], published 25 September 2026, describe SEASON, a European research project addressing optical access, aggregation and long-haul transport. They combine physical optical resource control with packet/optical service coordination and a hierarchical management system using standardized data models. They report an end-to-end control demonstrator. The publisher abstract was accessible but the complete article was not; no quantitative result is adopted here. The paper establishes that dynamically activating transport resources and coordinating heterogeneous domains are existing research directions, not a new invention for this proposal.

Alam et al. [13] (August 2026) compare standards, open implementations and commercial approaches to transport management in disaggregated networks. Their proposed framework explicitly connects transport, compute and storage management and service assurance. The institutional abstract identifies continuing integration challenges. This is an architectural proposal and literature assessment, not evidence that the full integrated system has been deployed.

A further October 2026 optical-network study [14] reports a hierarchical agent architecture coordinating radio, optical transport and edge/cloud computing for integrated sensing and communication. The authors describe experimental testbed work and simulation. The task is specifically integrated sensing and communication; its results cannot be treated as proof for an arbitrary mobile or fixed operator service. It is a close research comparator if our later question concerns allocation across those domains. A generic orchestration proposal would overlap substantially.

The March 2026 ETSI OpenOP release [15] demonstrates a current interoperable platform baseline for telco-cloud federation and capability exposure. It is a research software release, not evidence of adoption inside Deutsche Telekom. It illustrates the importance of standard integration surfaces instead of building a self-contained replacement stack.

### 3.3 Network dynamics, competing controls and physical consistency

Armstrong, Fallon and Fallon [16] (July 2025) study conflicts between network-management applications. CAMINO combines predicted KPI effects, operator intent and contextual data to assess proposed changes. The authors evaluate predicted effects on an 800-cell LTE network and illustrate approval/rejection logic. It is not a live verified multi-domain control deployment or proof of energy savings. Its relevance is the conflict between local goals and service constraints.

Metwalli et al. [17] (8 October 2026) present MITO, a physics-gated digital-twin system for cross-domain assurance. Its indexed IEEE abstract reports synchronized trace evidence, safety-gated agent scheduling and experiments with delays and missing observations. The underlying paper could not be accessed in this pass; treat results as abstract-level reported findings, not audited measurements. The domains are radio access, photonic fronthaul, free-space optical backhaul and monitoring, not all carrier domains. This is a particularly close precedent for coupling physical consistency with the trustworthiness of network decisions. It prevents claiming novelty merely by combining a digital twin, physical constraints and agents.

Ericsson's February 2026 technical article [18] describes autonomous domains coordinated by measurable intents, service objectives and interacting control loops. This is an industry architecture perspective rather than a controlled research result. ITU-T Y.3063 (December 2025) [19] formalizes assessment of autonomous-network effectiveness. The newly launched EU 6G-OPTICON project [20] is pursuing constrained intelligence across radio, core, transport and edge from June 2026 to May 2029. Its project objective is current evidence of research direction, not a completed solution. These sources identify substantial overlap with any broad proposal for cross-domain constrained autonomy.

### 3.4 Information, measurement and service-level energy

The 3GPP Release 19 service requirements TS 22.261 v19.13.0 (February 2026), clauses 6.15a.3–6.15a.6 [21], specify dynamic energy states, monitoring at slice/subscriber level and energy-related information exposure subject to operator policy. Energy and service statistics may be aligned over a time interval. The standard explicitly permits averaging and statistical estimation for monitoring; it does not require real-time per-slice physical metering. It includes energy-related network actions with applicable regulatory constraints. These are normative service requirements, not proof of actual implementation.

Stanford's Memento [22] (13 October 2026) is the relevant contest-methodology reference: transfer some communication work to local retrieval and storage when observations recur; identify a break-even regime; compare task quality and total cost. Its experiments use resource-constrained sensing and include LoRa. It is neither a general carrier-network energy model nor evidence that a database lowers network power. The paper's method is transferable; its link-specific cost coefficients and energy ratios are not.

The operational research question arising from these sources is how service demand, resource configuration, measurements and decision-relevant information relate across existing domains. Observe power, capacity, service and time together. Distinguish allocation of shared energy from a causal change in measured energy. Standardized exposure offers a possible interface direction, not a guarantee of access or granularity.

### 3.5 Security and post-quantum transition

The GSMA Post Quantum Telco Network Task Force publishes protocol and migration guidance, including May 2026 hybrid-key-exchange prototype work [23]. The 2026 study by Hoque et al. [24] concerns mobile-core service-based interfaces and migration of authentication and key-management dependencies; only the publisher abstract was available. A contemporary October 2026 migration framework [25] examines risk, performance and placement across telecom environments, with primitive benchmarks and simplified link/harness experiments. Its limitations explicitly exclude a complete production protocol stack and physical energy measurements. It is a decision-support study, not proof of deployed security.

Security therefore belongs to the physical-operational boundary rather than a standalone cryptographic invention: protection mechanisms can change message size, computation, latency, dependencies and transition behavior. Distinguish cryptographic authenticity from physical truth, security policy from mathematical feasibility, and quantum-risk mitigation from quantum communication services. No date of Q-day or generalized cryptographic break is asserted. Do not duplicate existing security initiatives or claim protection beyond defined threats and evidence.

## 4. Integrated eight-perspective research model

The current literature is organized around coupled carrier-network behavior. For each viewpoint below, the question concerns the same service and resource chain, not an isolated experiment or feature.

| Perspective | Physical or operational quantities | Contemporary research basis | Necessary scientific boundary |
|---|---|---|---|
| Physics | Electrical power, state, transition duration, physical capacity, thermal/environmental constraints | Telekom FSEE [2], SEASON [12], wired-network causal model [5] | RF output, equipment input and facility input differ; no constant energy per byte |
| Information theory | Useful payload, redundant observations, information age, service-relevant uncertainty | Memento [22], service/energy exposure [21], delayed telemetry in MITO [17] | Approximate information equivalence is not exact decision preservation |
| Network engineering | Fixed/mobile access, optical/IP transport, core, edge and cloud resource dependencies | SEASON [12], Alam et al. [13], OpenOP [15] | Logical architecture is not a measured physical topology |
| System dynamics | Demand, readiness, actuation/feedback delay, control conflicts and recovery | FSEE [2], CAMINO [16], MINDR [4], MITO [17] | A local improvement can degrade another domain; prove actual service outcome |
| Security | Authentication, authorization, integrity, availability, cryptographic dependency state | GSMA [23], Hoque et al. [24], migration framework [25] | No scalar security score or certification from a simulation |
| Informatics | Versioned observations, topology, service relations, provenance and resource cost of processing | 3GPP [21], MINDR [4], OpenOP [15] | Representation is not physical truth; existing data platform remains comparator |
| AI | Forecasting, cross-domain diagnosis, intent interpretation and uncertainty | MINDR [4], cross-domain optical study [14], 6G-OPTICON [20] | Compare appropriate non-agent methods; no assumed autonomy or authority |
| Economics | Measured energy, required capacity, integration, operating and lifecycle costs | Causal peak-demand study [5], GSMA [9,10], operator objectives [4] | Allocation, causal savings and financial impact are different quantities |

### 4.1 Common physical model for investigation, not a selected optimizer

For a declared operator boundary B, define measured electrical input over an interval as E_B = integral P_B(t) dt. Where measurements are disjoint, contributions can be summed. Otherwise identify what is directly metered, what is attributed and what is unknown. A candidate change can save energy in one domain while increasing consumption in another. No fixed relationship between traffic and electrical power is assumed.

Represent physical and logical resources separately: a network function may share hardware with several services; service paths may change; a site can serve multiple domains. Resource readiness is an observed property, not merely a command or database status. Preserve service and regulatory requirements, including coverage, latency, availability and recovery. Protected constraints must be explicitly specified for any selected service rather than inferred from the literature.

A descriptive sequence links service demand and environmental disturbance to physical state, observations to information and decisions, and allowed actions to subsequent physical effects. The relationships can have time delays, uncertainties and nontrivial feedback. Capture at least three distinct times: observation generation, decision availability and observed effect. A causal analysis must account for demand, configuration, other concurrent actions and environmental influences; a correlation between power and traffic does not establish the effect of an intervention.

For any later experiment, hold the offered service and applicable security requirements comparable, and consider the complete action horizon including startup and recovery. Report absolute energy and delivered service separately; ratios with unequal delivered service do not establish benefit. A candidate action that violates a required service or trust constraint is not an eligible energy improvement.

### 4.2 Three different horizons

Short-run operation concerns already available hardware and the power-state response to load. Intermediate operation includes changes in placement, routing, maintenance, cryptographic updates and readiness. Long-run planning concerns capacity procurement, asset replacement and infrastructure sharing. The exact time boundaries depend on the equipment and operator policy. A demand change that has no measurable short-run power consequence can still influence long-run capacity and cost; the converse is not automatic. The literature [2,5,12,25] motivates separating these horizons. No current project has been chosen for any horizon.

## 5. Synthesis: what an adequate solution must account for

The current studies do not establish a universally optimal design for the Telekom. They do establish several scientific conditions for a coherent candidate.

| Existing result or approach | What is already addressed | What a later proposal would need to distinguish |
|---|---|---|
| FSEE and HTC [2,3] | Vertical energy adaptation in core workloads | Incremental benefit relative to the existing control/measurement arrangement; no repeat of generic autoscaling |
| MINDR [4], autonomous domains [18] | Cross-domain diagnostics and coordinated operations | A specific additional information or assurance property with a credible integration point |
| SEASON and transport M&O [12,13,14] | Cross-domain resource and service coordination | Compatibility with real fixed/mobile network boundaries and actual service; no parallel orchestrator |
| MITO and CAMINO [16,17] | Conflict-aware or physics-gated decisions | A narrowly defined, independently assessable additional property; not generic safety gating |
| 3GPP service energy [21], ITU metrics [8,19] | Energy-aware service requirements and assessment | Operational evidence at supported granularity; no reinvention of energy exposure or arbitrary scalar score |
| Memento [22] | Task-aware communication reuse with measured cost trade-offs | Demonstrable applicability to an operator task and actual energy consequences, not copying a sensor algorithm |
| Causal accounting [5] | Separation of fixed power, demand peaks and long-term expansion | Actual state-changing mechanisms and operator-specific causal evidence |
| PQC migration [23–25] | Standards-based transition and its operational constraints | Specific defensible security property and compatible protocols; not a new cryptosystem |

This comparison narrows the solution-search process without choosing a technical solution. The provisional common question is how to obtain trustworthy information about the physical and service consequences of coordinated adaptation in an existing heterogeneous network, and use that information to establish an attributable benefit. It is a proposed question for review, not a new approved project objective. Whether the best response is better measurement, decision support, a particular data representation or a different method remains unresolved.

Do not assume that a single database, world model, agent or control law is necessary or sufficient. RustedDuck is the intended candidate product if its actual capabilities can serve a necessary function. n8n may visualize a later approved demonstration; bounded agents may participate if they add measurable value. Neither is evidence by itself. Existing operator systems retain their role and authority. The confidential development environment and unpublished research are excluded.

## 6. Research procedure towards an optimal operator-compatible solution

This is a research synthesis and evaluation plan, not an engineering schedule.

1. Establish the current operator baseline from the official 2027 focus, FSEE/HTC, MINDR and other sources in OPERATOR-STRATEGY.md. Keep reported achievement, planned target and unconfirmed internal functionality distinct.
2. Compare contemporary publications at the level of their scientific question, physical system boundary, independent variables, constraints, measurement method, competing method, evidence and limits. Use complete articles where accessible. Give preference to 2024–2026 results; older laws or methods enter only where required to explain a current paper.
3. Identify genuine unresolved interactions rather than count feature gaps. A publication's stated future work is not automatically an unsolved problem, and unavailable internal operator information is not proof of absence. Examine whether an existing approach already answers the same question.
4. Following project-lead review, formulate a single coherent research problem and candidate response. Define the set of feasible outcomes through physical, service, security and integration constraints. A scientifically defensible optimum depends on an objective, boundary, workload and admissible decisions; if there are competing objectives without agreed weighting, characterize the trade-offs rather than claim a unique global optimum.
5. Establish the precise contribution of existing RustedDuck capabilities, if justified, only after the scientific problem and comparison are specified. Its execution cost must be feasible on available resources. No optimization of its internals is a research deliverable or required proof.
6. Plan a controlled study with actual measured or calibrated physical quantities, stated uncertainty, comparable service and safety requirements, and a competent baseline. Separate measured, modeled and extrapolated outcomes. Record negative results and conditions where no benefit is available. The project lead approves the research question and experiment before any implementation.

The intended paper will follow the structure of contemporary systems research: problem and prior art, operator system and physical model, precise research question, method, evaluation design, results, discussion and limitations. The Memento and Telekom papers are methodological references, not source material for a patchwork solution. The current manuscript has no results section because no new experiment has been conducted.

## 7. Source quality, remaining work and limitations

The current search was conducted on 16 December 2026 using targeted terms for carrier networks, optical transport, fixed/mobile energy, cross-domain assurance, energy accounting and cryptographic migration. It is a focused narrative review, not an exhaustive systematic review. Original official HTML and selected article sections were opened. The MINDR slide, FSEE experimental/outlook section and Table II, and 3GPP energy clauses were inspected in rendered PDF pages. Several close comparator papers remain available only as abstracts or institutional records, including SEASON, MITO, Alam et al. and the core PQC paper. The precise methodological and numerical evidence from these papers requires complete-text review before being adopted. No missing content has been reconstructed.

Priority follow-up within the existing scope: full methods/results and limitations of the cross-domain studies [12–14,17]; contemporary fixed/optical network energy measurements and attribution [5,8,11]; actual operator interfaces and accepted service constraints [2–4,21]; current protocol-specific migration evidence [23–25]. The review does not determine the final application scope, research novelty, optimum, eligibility or source-disclosure terms. Prior prototype and mathematical experiments remain historical evidence under their original assumptions, not the proof of this research question.

No code, database optimization, network intervention, new architecture, new agent framework, unpublished method disclosure, or competition submission is authorized by this revision. Earlier manuscript revision 0.3 is preserved in git; historical concepts can be consulted when necessary, without directing the current scientific investigation.

## Current references

[1] Deutsche Telekom and T-Mobile US. T Challenge 2027, current focus and requirements. https://t-challenge.com/ — official text, especially Energy-Adaptable Networks and Trusted Decisions.

[2] Deutsche Telekom and collaborators (2026). Full-Stack Energy Efficiency on the Horizontal TelCo Cloud. https://corporate-media.telekom.com/adobe/assets/urn%3Aaaid%3Aaem%3A961d15ed-672e-474d-9758-97a176aae788/original/as/DT_MeeC_whitepaper.pdf?attachment=true — original PDF, sections VI–VII and Table II inspected in text and rendered pages 6–7.

[3] Deutsche Telekom (23 February 2026). Telekom pioneers new cloud approach: Up to 65 percent energy savings in the 5G core network. https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/65-percent-energy-savings-in-5g-core — operator announcement and linked whitepapers.

[4] Deutsche Telekom (5 October 2026). AI Investor Day, AI in Networks. https://www.telekom.com/en/investor-relations/publications/capital-markets-days/ai-investor-day — original presentation, printed slide 28 inspected visually, subsequent stages and targets reviewed in extracted text.

[5] Schien, D., Shabajee, P., Krug, L., McSorley, G., and Preist, C. (12 July 2025). Causal allocation of fixed impacts in product systems: Assessing the effect of data demand on network energy consumption. Journal of Industrial Ecology 29, 1618–1631. https://doi.org/10.1111/jiec.70057 — full HTML, abstract, causal model and router example examined.

[6] End-to-End Energy Efficiency Evaluation of 5G Networks in Dense Urban and Rural Scenarios Using Empirical Modeling and Monte Carlo Simulation (2026). Applied Sciences 16(17), 8765. https://www.mdpi.com/2076-3417/16/17/8765 — indexed abstract and modeling assumptions; full quantitative audit pending.

[7] Performance Management Counters from Live 5G, 4G and 2G Radio Access Network (2026). Scientific Data 13, 1480. https://www.nature.com/articles/s41597-026-07723-0 — indexed data description; dataset not downloaded or analyzed.

[8] ITU-T (June 2026). L Supplement 62, study of multi-dimensional network energy efficiency metrics. https://www.itu.int/epublications/en/publication/itu-t-l-suppl-62-2026-06-itu-t-l-1331-supplement-on-study-of-multi-dimensional-network-energy-efficiency-metrics/en — indexed recommendation passages.

[9] GSMA Intelligence (March 2026). Going green: measuring the energy efficiency of mobile networks and towers. https://www.gsmaintelligence.com/research/going-green-measuring-the-energy-efficiency-of-mobile-networks-and-towers — publication description, no restricted benchmark data.

[10] GSMA (July 2026). Mobile Net Zero 2026. https://view.gsma.com/mobile-net-zero-2026 — indexed industry report.

[11] ITU-T, current work item L.FNEE, Assessment of Fixed Network Energy Efficiency. https://www.itu.int/ITU-T/workprog/wp_item.aspx?isn=21852 — work item under study, not a published final recommendation.

[12] Karunakaran, V., et al. (25 September 2026). Control and orchestration of self-managed sustainable high-capacity optical networks in support of 6G. Journal of Optical Communications and Networking 18, 1171–1185. https://opg.optica.org/jocn/abstract.cfm?uri=jocn-18-10-1171 — publisher abstract, full text restricted.

[13] Alam, K., Habibi, M. A., Costa-Pérez, X., Debbah, M., Dutta, A., and Schotten, H. D. (August 2026). Transport Network Management and Orchestration in 6G O-RAN: Standards, Frameworks, and Proposals. IEEE Open Journal of the Communications Society. https://www.dfki.de/en/web/research/projects-and-publications/publication/17640 — institutional abstract and publication record.

[14] Hierarchical AI orchestration for multi-domain integrated communication and sensing over optical transport networks (19 October 2026). Journal of Optical Communications and Networking 18(11), E73 ff. https://opg.optica.org/jocn/abstract.cfm?uri=jocn-18-11-E73 — publisher abstract and listed variables; full evaluation not audited.

[15] ETSI (18 March 2026). OpenOP release 1, telco-cloud federation and 6G experimentation. https://www.etsi.org/newsroom/press-releases/2653-openop-release-1-telco-cloud-6g-experimentation/ — official release announcement.

[16] Armstrong, J., Fallon, E., and Fallon, S. (3 July 2025). CAMINO - Contextually Aware Mediation of Intent for Network Orchestration. Telecommunication Systems 88, 96. https://doi.org/10.1007/s11235-025-01324-9 — HTML method and results sections examined.

[17] Metwalli, A., Aly, M. H., Fayed, H. A., and Badawi, W. K. (8 October 2026). MITO: Physics-Gated Multi-Domain Digital-Twin Orchestration for 6G Network and Service Management. IEEE Transactions on Network and Service Management 23, 8269–8279. https://doi.org/10.1109/TNSM.2026.3741431 — indexed IEEE abstract, publisher full text unavailable.

[18] Ericsson (24 February 2026). Autonomous network operations: from reactive management to intent-driven optimization. https://www.ericsson.com/en/reports-and-papers/ericsson-technology-review/articles/autonomous-network-operations-intent-driven-optimization — industry technical article, architecture and challenges.

[19] ITU-T Y.3063 (December 2025). Framework and requirements for measurement of effectiveness of autonomous networks. https://www.itu.int/epublications/es/publication/itu-t-y-3063-2025-12-future-networks-including-imt-2020-framework-and-requirements-for-measurement-of-effectiveness-of-autonomous-networks/en — indexed description; full clauses not audited.

[20] European Commission, CORDIS. 6G-OPTICON, project 101292327, 1 June 2026–31 May 2029. https://cordis.europa.eu/project/id/101292327 — stated ongoing project objectives.

[21] 3GPP TS 22.261 v19.13.0, Release 19 (February 2026), clause 6.15a. https://www.etsi.org/deliver/etsi_TS/122200_122299/122261/19.13.00_60/ts_122261v191300p.pdf — original text and rendered printed pages 41–43 examined.

[22] Lee, C. Y., Mei, L., Yang, Y., Achour, S., and Kapetanovic, Z. (13 October 2026). Memento: Communicating Sensor Observations Through Shared Memory. https://arxiv.org/abs/2610.19227 — full rendered text, method, model and evaluation reviewed; post-competition preprint, not the original entry.

[23] GSMA Post Quantum Telco Network Task Force. Post-Quantum Cryptography Documents, including PQ.06 (May 2026). https://www.gsma.com/solutions-and-impact/technologies/security/post-quantum-cryptography-documents/ — current document index; full prototype evidence pending.

[24] Hoque et al. (2026). Post-Quantum Cryptography Integration Into the Future Mobile Core: A Service-Based Architecture Perspective. https://ieeexplore.ieee.org/abstract/document/11454697 — indexed abstract.

[25] A migration framework for post quantum cryptography in 6G telecommunications (2026). Discover Telecommunications. https://doi.org/10.1007/s44595-026-00007-3 — HTML abstract, interpretation and limitations reviewed; no numerical overhead adopted.

Earlier literature and fundamental background: revision 0.3, commit bb2b257161cd79ba4e1e753577f4488b697900cf. Related project documents: REQUIREMENTS.md, OPERATOR-STRATEGY.md, HISTORICAL-CONTRIBUTIONS.md and COMPETITION-CONCEPT.md V7. None of those artifacts is a final research result.
