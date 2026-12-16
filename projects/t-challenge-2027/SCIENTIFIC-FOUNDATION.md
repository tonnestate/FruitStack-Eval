# Telecommunications as a Coupled Physical, Information and Decision System
## Current research synthesis for energy-adaptable, trustworthy operator networks

Working manuscript 0.7 — 16 December 2026. Non-confidential scientific working draft for project-lead review. This revision reorganizes the literature around actual carrier-network operation and current research (2024–2026). It retains the eight agreed scientific perspectives. It is not a new scope approval, an original experimental result, a selected solution architecture or an implementation authorization. The broader historical review in revision 0.3 (commit bb2b257161cd79ba4e1e753577f4488b697900cf) remains available as supporting background; its bibliography is not an evidence count for this current review.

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

## 2.3 Research synthesis protocol and scope control

The previous review is a purposive narrative synthesis. It cannot retrospectively be called a systematic review. This revision introduces a prospective protocol, performs a targeted pilot application and records its limitations. The method is informed by the 2025 evidence-mapping methodology of Khalil et al. [34], the 2026 review of research-gap frameworks by Dewidar et al. [35], and PRISMA-ScR/PRISMA-S reporting guidance [36,37]. These are methodological references, not competing telecom solutions. A 2024 engineering-specific review [38] identifies insufficient search and reporting quality as a reproducibility concern. PRISMA is a reporting guide, not a certificate of scientific validity. No claim of PRISMA compliance, protocol preregistration or complete database search is made.

### Scope and review questions

Use a Population–Concept–Context (PCC) formulation for the broad mapping stage, adapted to an engineered system:

- Population/system: existing heterogeneous fixed and mobile telecommunications infrastructure, including access, optical/IP transport, core, edge/cloud and relevant facilities.
- Concept: demand-adaptable operation, physical energy accounting and service-preserving, trustworthy coordination of network resources and their information flows.
- Context: brownfield operator deployment and the official T Challenge 2027 objectives, particularly Energy-Adaptable Networks. Security is a cross-cutting condition, not a separate new cryptosystem or quantum-network project.

Mapping questions: MQ1 What mechanisms and system boundaries are already investigated? MQ2 Which effects are measured, simulated, derived or merely proposed? MQ3 Which comparisons or conditions remain unsupported? MQ4 Which unresolved issue has a credible connection to the stated operator objective and can be studied within the existing project constraints?

Include telecom research published from 1 January 2024 through 16 December 2026, recent standards and official operator technical reports, and explicitly relevant primary experimental or field studies. Older references may explain essential physical laws and research methods, not substitute for the contemporary technological comparison. Exclude generic home WLAN, unrelated sensor-network efficiency, database tuning, crypto algorithm design, generic agent architecture and studies lacking a demonstrable connection to the carrier-network problem. Stanford Memento is included as a methodological comparator, not direct operator-domain effectiveness evidence. No arbitrary journal impact-factor, citation-count or language restriction is an evidence-quality proxy. Record English-language search bias and restricted access; search other languages and regional indexes where feasible.

### Search and study selection

The pilot used web-indexed searches across publishers, institutional repositories, standards organizations and project websites on 16 December 2026. Representative search strings actually executed:

| Search string | Purpose |
|---|---|
| systematic literature review engineering research gap analysis evidence gap map framework Petersen systematic mapping study PRISMA ScR 2024 2025 | Method selection |
| 2025 2026 telecommunications network energy efficiency end to end systematic review cross domain energy measurement operator network research gaps | System-wide evidence |
| 2025 2026 carrier network energy efficiency measurement methodology causal inference network digital twin assurance ETSI IETF GREEN | Measurement and assurance |
| 2026 energy efficiency mobile fixed networks causal energy demand Schien 2025 jiec 70057 | Causal/physical evidence |
| 2026 ETSI F5G 033 energy map Gap24-8 IETF GREEN framework energy efficiency management | Check whether documented gaps are being addressed |
| 2026 post quantum telecom 5G core system level evaluation performance migration GSMA | Security and migration |
| 2026 energy aware network service cross domain closed loop assurance carrier energy testbed | Search for contradictory/closing evidence |
| 2026 ETSI ES 203 228 V1.5.1 energy efficiency mobile network official ETSI | Recent measurement standard |

These strings are a selected actual search log, not a complete database export. Search-engine ranking, result counts, duplicate records and exclusion decisions were not systematically preserved. Therefore no PRISMA flow counts, recall estimate or claim of exhaustiveness can be reconstructed. This is a pilot map of selected evidence, not the completed systematic search. The prospective full search should cover IEEE Xplore, ACM DL, Scopus/Web of Science (where authorized), arXiv, Optica, institutional repositories and official ETSI, IETF/IRTF, ITU, 3GPP and GSMA sources. Restricted databases are not presumed accessible. Record database and interface, exact syntax, date range and search date, export counts, deduplication by DOI/title and report family, full-text status, inclusion/exclusion reasons and forward/backward citation chasing. Use two independent reviewers or disclose the single-reviewer limitation; disagreements and corrections require a documented resolution. No subagent or paid service is necessary for the proposed method.

### Extraction and critical appraisal

For each source extract: identifier/date, source kind and access level; system and operator scope; proposed mechanism; comparator and demand/information equivalence; physical measurement boundary and units; calibration/uncertainty; service/security conditions; time horizon; reported effect; counterevidence and limitations; reproducibility materials; requirement mapping. Separate a publication from an underlying experiment: a conference paper and project report describing the same trial are one evidence family, not two independent replications.

Record distinct evidence types, not a misleading single numerical quality score: direct field measurement (F), controlled laboratory measurement (L), calibrated model or trace replay (M), theoretical or conceptual work (T), normative standard or draft (N), operator target/announcement (O), secondary synthesis (R). Multiple tags are allowed. Access codes: P = relevant primary passage inspected, A = abstract/metadata only, X = full material unavailable. A P tag is not full-paper or raw-data verification. Critical appraisal uses question-specific judgements: measurement validity, comparator validity, causal identification, transferability to the intended carrier boundary, uncertainty and reproducibility. Use sufficient/limited/unclear with an explanation, not a global paper score. A strong physical theory may support a mechanism but cannot establish field performance; a standards document can establish required semantics but not efficacy.

No meta-analysis is appropriate at the present stage: device watts, modeled daily network energy, annual operator electricity and handshake latency measure different outcomes and boundaries. Normalize only genuinely comparable quantities and retain units and baselines.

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

### 3.6 Contemporary carrier-network evidence: closer inspection of original results

The second literature pass on 16 December 2026 prioritized original measured evidence, full public project deliverables and the current status of relevant standardization. The following additions are all from 2025–2026. They sharpen the operator problem rather than introduce new implementation topics.

#### 3.6.1 Physical power versus traffic engineering

Jacob et al. [26], ACM IMC 2025, combine production-network observations from the Swiss ISP Switch with laboratory component characterization. The dataset includes 107 routers monitored over ten months, external measurement of three units over two months and models for eight router types. Figure 1 and section 8 distinguish near-constant aggregate power from strongly varying traffic. Device-reported power can have offsets or little usable variation. Applying a published link-sleep algorithm to one month of traces yields an estimated 80–390 W saving (0.4–1.9% of router power); this was not a measured intervention. A major reason is that disabling an interface need not remove optical-module power. The authors identify power-supply sizing as another prospective opportunity, not a confirmed deployment result.

The scientific implication is that observed configuration and actual electrical state must remain distinct. Network-level recommendations based on traffic, port counts or vendor ratings require calibration to the installed equipment. Their model and public dataset are useful comparators, not Telekom measurements. The router boundary does not include every energy-consuming part of a carrier network.

A second publicly described dataset [27] records traffic and power for two carrier router models under repeated experiments varying packet and flow characteristics. The archive itself could not be opened during this pass; its search-index description is sufficient to identify a prospective reproducibility resource, not to adopt measurements or assert a validated model.

#### 3.6.2 Transport technology changes both baseline and adaptation potential

Zhang et al. [28], 30 June 2026, evaluate IP-over-WDM networks over a 24-hour demand pattern using Japanese and German reference topologies and AMS-IX traffic statistics. Their modeled comparison finds that ZR/ZR+ optics reduce peak power relative to long-haul muxponders by 25.3–34.5%, whereas dynamic reconfiguration yields smaller daily savings with the former (0.6–5.3%) than with the latter (8.2–13.6%). The relevant modeled distinction is the granularity of physical power release: an entire port must become inactive in the pluggable-optics case. These are scenario results reported in the article abstract, not field measurements. The PDF download failed; the numerical assumptions and constraints require further review.

This comparison prevents a misleading conclusion: better static hardware efficiency need not imply greater additional savings from dynamic adaptation. Relative percentages with distinct starting configurations cannot be added or used to select an architecture without the underlying absolute power, demand and service conditions. The scientific question should concern the resulting total physical cost, not the number of changed configurations.

#### 3.6.3 SEASON: integrated field trial and hardware-constrained realization

The earlier journal abstract [12] is supplemented by the publicly available project final demonstration report D5.3 [29]. In its L'Aquila XR field trial (section 3.4, printed pp. 33–35), the project coordinates an extra radio/DU resource, a spatial optical-access lane and a metro connectivity service when demand rises. Figure 3-10 differentiates the measured trace, a continuously active reference and a prospective curve assuming full radio-unit shutdown. The observed low-load state is approximately 170 W versus a reference around 185 W, giving a 15 W or about 8.1% instantaneous difference. The prospective 35 W (about 19%) requires functionality the tested equipment did not support. Optical transport reconfiguration introduces delay; sequencing activation after connectivity is established preserves the reported XR service continuity.

This is strong evidence for the feasibility of one coordinated multi-domain adaptation on a particular testbed, not an observed 8% daily energy saving for a carrier network. The area under the power difference curve over a comparable complete service interval is the relevant energy measure. An always-active reference is not equivalent to the strongest existing adaptive operator policy. The testbed illustrates why actual hardware capabilities and resource dependency order constrain the available benefit.

The final control-plane report D4.3 [30], section 5.2.1 and Figure 5.4 (printed p. 117), already connects streaming optical telemetry, a database, process mining, retrieval-augmented language-model analysis and a user interface. The example uses optical quality and amplifier power information, including simulated faults. This establishes concrete prior art for database-supported AI operations; it does not demonstrate that the example is an energy-optimal, secure or production-wide controller. A new combination of a database, agents and a workflow interface alone is therefore not a sufficient scientific contribution.

#### 3.6.4 Standardization evidence: distinguish a documented gap from a current research opportunity

ETSI GS F5G 033 V1.1.1 (April 2026) [31], section 5.8 and annex A (printed pp. 85 and 109), identifies gaps for energy maps combining topology and energy information (Gap24-8), interfaces conveying energy decisions to controllers (Gap24-10) and the integration of AI recommendations (Gap24-5). The same analysis does not identify a standardization gap for ordinary telemetry storage and retrieval (Gap24-6/7). This is a fixed-network industry specification group's gap analysis at its publication date, not proof that Deutsche Telekom lacks those functions or that a new database is needed.

Later IETF GREEN work must be read alongside it. The November 2026 management framework draft [32], sections 3 and 6, describes energy-object identity, data-source accuracy, power topology, state capability, SLA considerations, incomplete coverage and monitoring overhead. The December 2026 power and energy YANG draft [33], section 3, represents electrical input and output, units, accuracy and relationships to hardware components. Both remain Internet-Drafts. They establish active work towards standardized energy information and interfaces; they are neither finalized standards nor confirmation that every April gap is closed. Their domain and capability coverage need comparison with the actual operator systems.

The useful research question is consequently not how to invent an energy-map schema or a generic telemetry database. It is whether standardized or available information is sufficient to assess the physical consequences of coordinated changes in an existing heterogeneous network, and which unresolved evidence requirements remain. This is a candidate question for discussion, not a selected scope.

### 3.7 Additional 2026 evidence and deliberate attempts to close candidate gaps

Christoph Lange's January 2026 study [39] uses publicly reported energy data from Deutsche Telekom, Vodafone Germany and Telefónica Germany over 2009–2022. The operator boundary excludes subscriber equipment and private home/enterprise networks. The paper explicitly notes the limited segment granularity of published energy statistics (section 2.2); aggregated annual totals cannot identify the effect of individual network adaptations. This is contemporary research on historical data, not a measurement of current 2026 operations. It supports a documented public evidence/access limitation, not the assertion that operator-internal telemetry is absent. It also distinguishes annual energy per subscription as a coarse comparison from detailed physical-network efficiency.

ITU-T L.1395 (July 2025) [40] covers monitoring and control of electrical supply, cooling and building environments at telecommunications sites. ETSI ES 203 228 was updated to v1.5.1 in October 2026 [41]; the official work-item register confirms publication on 14 October. These sources narrow any proposed measurement-interface novelty. The current IETF fixed-network energy work is separately represented in [11]; do not treat a mobile-network metric as the whole operator network. Full normative clauses of [40,41] still require review before instrument design.

IRTF RFC 9845 (October 2025) [42] provides an explicit research-agenda reference for sustainable networking management. It is an informational RFC, not an Internet Standard. Its presence, and the IETF GREEN framework [32] including sections 3.1.4 and 6.3, preclude a claim that source accuracy, incomplete coverage and energy-aware management have not been considered. The latter draft distinguishes estimated and measured values and notes that incomplete component reporting cannot establish a full total. A genuinely new study must go beyond those concepts and test their application to an identified system problem.

An October 2026 systematic review of PQC migration [43] reports predominantly laboratory/simulation-based evidence and heterogeneous protocol and hardware outcomes. The authors identify production-scale field validation among remaining research needs. The reported performance ranges are not transferred to our network: the review uses a relatively simple appraisal threshold and a narrative synthesis rather than meta-analysis. A November 2026 brownfield 5G core preprint [44] adds a representative service-based-interface migration, hybrid key establishment and rollback evaluation. It is later than the review; only the abstract was inspected in this pass. It weakens any claim that the brownfield migration problem is untouched, but does not close the wider operator-specific field-evidence question. The GSMA hybrid prototype [23] similarly narrows the claim. Security remains a constraint and potential research dimension of the same operator system, not an implementation mandate.

The ETH router work [26] was rechecked against its primary text (section 8, PDF page 10) and the original paper opening page; the limited link-sleep saving is a model-based estimate using the production traces, not a measured intervention. SEASON D5.3 [29] pages 34–35 and Figure 3-10 were visually rechecked: the always-active baseline is hypothetical and the full radio shutdown curve represents unavailable hardware capability. ETSI [31] printed page 85 was visually rechecked: Gap24-8 and Gap24-10 are standardization gaps as of April, with existing IETF work explicitly noted. Treat subsequent IETF drafts as partial coverage, not proof of closure or remaining novelty. These corrections matter more than increasing publication counts.

### 3.8 Targeted review: post-quantum security and physical resource consumption

This review addresses two explicitly requested evidence strands of the existing scientific study: cryptographic assurance and physical resource consumption. It does not select a new cryptosystem or publish proprietary research. The target remains operator-wide secure and energy-efficient information processing. The additional searches on 16 December 2026 covered NIST transition guidance, GSMA telecom migration, PQC-enabled 5G core and TLS system evaluation, physical energy measurement of PQC, compression-related protocol guidance, network power and current energy measurement frameworks. The results are a targeted update, not exhaustive systematic screening.

#### 3.8.1 Contemporary standards and the correct security baseline

NIST IR 8547 was finalized on 27 October 2026 [46]. It describes transition away from vulnerable public-key standards, generally toward removal by 2035, with high-risk cases requiring earlier action. This timeline is not a prediction of the arrival of a cryptographically relevant quantum computer. Long-lived confidentiality must account for collection of encrypted data today and possible future decryption. NIST SP 800-227 [47], finalized in September 2025, distinguishes key encapsulation from the symmetric encryption and authentication mechanisms subsequently using the established secret. FIPS 203, 204 and 205 specify ML-KEM, ML-DSA and SLH-DSA respectively. A conformant primitive does not establish protocol-wide or deployment-wide security.

The GSMA PQ.06 prototype report [48] addresses hybrid key exchange between base stations and security gateways. IETF RFC 10024 (August 2026) [49] specifies hybrid key agreement groups for TLS 1.3. Thus standardized hybrid key establishment and telecom prototype integration are already available prior art, not novelty for this study. Authentication, confidentiality, forward secrecy, integrity, authorization and downgrade policy must be considered separately. A hybrid KEM does not by itself provide quantum-resistant authentication. Neither standardized encryption nor lossless compression constitutes proof of privacy compliance.

The relevant adoption comparator is an appropriately configured standardized PQC or hybrid profile with competent existing data handling, not an insecure protocol or one deliberately forced to repeat unnecessary handshakes. Classical configurations can be included as an explicitly diagnostic migration reference but not as the security-equivalent counterfactual for an adoption claim.

#### 3.8.2 Evidence from actual protocol and energy studies

| Evidence family | Result and boundary | Appraisal and relevance |
|---|---|---|
| Fiorini et al., Computer Networks, 2026 [50] | Open5GS network-function communications, primitive timing, CPU, traffic and registration latency; persistent TLS connections versus repeated handshakes. ML-KEM/ML-DSA close to classical baseline with connection reuse; additional signaling is important. | Publisher preview and abstract inspected; full methods unavailable. Does not cover NAS, user-plane security or direct electrical energy. Do not equate reported CPU utilization with joules. |
| Systems-Level Performance Study, Information 2026 [51] | Two x86-64 systems: hybrid overhead in median HTTP time to first byte 6.5–7.5% with one OpenSSL configuration and 1.2–1.3% with another; full PQC server handshake flight grows from 1.3 to 10.1 kB. | Open article abstract/summary inspected. Version/provider/configuration changes are confounded; numbers are for these setups, not telecom electricity. |
| Gillot, Buchanan and Tehrani, Cryptography 2026 [52] | Physical USB power measurement of standardized algorithms on Raspberry Pi devices and laptop tests; ML-KEM and ML-DSA often comparable to classical algorithms on tested platforms; SLH-DSA signing has substantial hardware-dependent cost. | Open article abstract and conclusion inspected. Primitive/device boundary, not a network-wide energy study. No universal savings or algorithm recommendation inferred. |
| Hoque and Aydeger, July 2026 [53] | Energy-aware TLS evaluation with Raspberry Pi 5 endpoints in a disaggregated 5G system. | Abstract inspected; HTML and PDF unavailable. Direct endpoint measurement is reported, but effect sizes and measurement uncertainty are not adopted. |
| Layered Agility Reference Model, December 2026 [54] | Measured and modeled protocol overhead across TLS, IPsec/IKEv2 and other settings, including certificate and transport threshold effects. | Open article excerpts inspected. Measured bytes and modeled additional network round trips are distinct evidence. No carrier-scale energy result inferred. |

These studies falsify the generic premise that PQC necessarily carries a large computational or electrical penalty. The cost depends on the security profile, provider, hardware, workload, connection lifecycle and network conditions. They also show that primitive-only benchmarks are insufficient. The research opportunity must therefore be defined relative to actual protocol and service behavior.

#### 3.8.3 Where information reduction can and cannot contribute

The TLS certificate-compression standard RFC 8879 [55] is existing prior art. The July 2026 IETF draft on PQC for TLS applications [56] considers certificate compression, caching/abridgement and trust-anchor identification; the December 2026 Merkle Tree Certificates draft [57] investigates another authentication-representation approach. A December 2026 QUIC preprint [58] compares several such mechanisms. These drafts and preprint are not established operator performance results. They rule out treating smaller certificates or reduced repeated communication alone as novel.

For a concrete magnitude check, RFC 10024 specifies client and server key-share sizes of 1216 and 1120 bytes for X25519MLKEM768. Relative to two 32-byte X25519 shares, the additional key-share content is 2272 bytes per full exchange. This is a deterministic byte-accounting result, not total TLS traffic, not a proposed reduction of key material, and not an energy estimate. Authentication material, packet headers, retransmissions and connection reuse affect the actual protocol overhead. Standardized cryptographic objects must remain compliant and unmodified by any candidate representation at the protocol boundary.

No injective lossless map can make every n-bit input strictly shorter: there are 2^n inputs and only 2^n-1 binary strings of lengths 0 through n-1. Thus any compression claim must state an input distribution or restricted structural domain, representation metadata, reconstruction and worst-case expansion. Secure ciphertext generally offers no predictable compression advantage; it is not the appropriate object for an assumed universal reduction. Compression of authorized structured data or redundant operational information may be investigated, but not at the expense of authenticated semantics, required freshness, security strength or privacy. RFC 9325 [59] documents compression-related security risks. Variable output length, resource use, metadata and shared state can themselves reveal information; a defensive threat model and bounded parsing/reconstruction are necessary. Compression is not anonymization.

Cryptographic assurance consists of distinct gates: specify the protected assets, security properties and adversary assumptions; identify applicable standard and protocol security profile; establish correctness and preservation of the required authenticated information; assess composition, implementation and side-channel limitations; obtain independent review for any new security claim. A mathematical structure or successful test alone does not demonstrate quantum resistance. Novel cryptographic claims remain conditional until their precise security definition, assumptions, proofs and independent assessment exist. No proprietary algorithm or claim of defeating existing cryptography is included here.

#### 3.8.4 Physical energy and resource measurement literature

Jacob et al. [26] were rechecked using original PDF section 8 and its rendered page. The reported link-sleep saving of 0.4–1.9% is estimated from traces and power models, not measured network savings. The authors also estimate the forwarding cost of aggregate traffic as a very small part of total router power in the studied network. This cautions against multiplying bytes saved by a global average energy intensity. Network capacity or hardware-state changes require their own physical evidence.

The GREEN framework draft of November 2026 [32], section 3.1.4, explicitly separates unknown, estimated and measured values and requires accuracy information in its proposed framework. Its December YANG companion [33] describes measurement provenance and cross-domain correlation. They are Internet-Drafts rather than final standards. SPEC CPU 2026 run rules [60] give an established contemporary reference for disciplined system-level electrical measurement; their benchmark workloads are not a telecom validation. A 2025 HEPscore energy study [61] compares external metering and RAPL on defined workloads, supporting the use of calibrated component counters as supplementary evidence rather than universal substitutes for system input. The Telekom FSEE paper remains the operator-specific reference for power telemetry and workload attribution.

A 2026 lossless compression study [62] measures compression on a Raspberry Pi with an external INA228 sensor, controlled processor frequency, warm-up and repeated runs. It reports different size/processing/energy trade-offs across established codecs. Its isolated processing and wireless experiment is not a carrier-network energy study. The value here is measurement methodology and a negative possibility: the strongest byte reduction need not have the best energy outcome.

The appropriate measurement chain uses calibrated electrical input measurements at the declared device/system boundary, and component counters or attributed workload estimates for diagnosis. Power in watts, energy in joules, CPU time, memory, I/O, network traffic and latency are recorded as separate quantities. Component counters cannot be added to wall energy if already included in it. The comparison must include both sender and receiver where they are part of the study, relevant storage, network equipment if measurable, and monitoring/orchestration overhead. If the wider operator boundary cannot be measured or calibrated, report a local measured result plus separately identified modeled or unknown domains. Do not label their sum as observed carrier-wide electricity savings.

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

### 5.1 Synthesis of the closer physical and operational comparisons

The additional studies provide a common scientific distinction between capability, configuration, physical state and realized service. These are four different quantities. A device may support a low-power state that is unavailable under current firmware; an interface may be administratively disabled while a component continues drawing power; a resource may be activated while its dependent connection is not yet ready. An energy model based only on commands or traffic can therefore misidentify the causal mechanism.

The following comparison is a research synthesis, not a selection of one method or an assertion of novelty.

| Investigation | Evidence that already exists | Remaining question for the operator-wide research |
|---|---|---|
| Physical power | Production router measurements and laboratory models [26]; coordinated access/transport trial [29] | Which power states and transitions are physically available in the actual equipment, and which measurements can identify them? |
| Horizontal coordination | SEASON control and field trial [12,29,30] | How do resource dependencies and transition times affect the full service, including core and compute outside that trial's boundary? |
| Vertical coordination | Telekom FSEE and HTC [2,3] | How do existing core mechanisms interact with external network domains and their different power behavior? |
| Information and control | Memento [22], SEASON telemetry processing [30], MINDR [4] | Which information is necessary for an attributable system-level conclusion, and which existing analysis already provides it? |
| Interoperability | 3GPP [21], ETSI F5G [31], IETF drafts [32,33] | Which standardized or available semantics cover the intended observation, and which gaps remain after the later drafts? |
| Trust and security | Telecom PQC and migration studies [23–25] | Can the relevant evidence and actions remain trustworthy, with service continuity under the approved security policy? |

A defensible carrier-network comparison needs a shared description of the affected service, physical power boundary, current equipment capabilities, resource dependencies and observation accuracy. This is a methodological prerequisite, not a proposal for a universal physical model. No quantitative transfer from Switch, SEASON or Stanford to Telekom is warranted.

#### 5.1.1 Physical accounting conditions

For a fixed comparable observation interval, an intervention's measured energy effect is the integral of the difference between baseline and candidate electrical power. Power values are in watts; integrating over seconds gives joules. If two states differ by 15 W for a duration T seconds, the corresponding conditional energy difference is 15T joules, provided all other contributions within the measurement boundary are included. Without T and a matched trace this is not a daily saving. Start-up, shutdown, migrations, monitoring, additional security operations and changes to other domains must be included if they fall within the study boundary. No numerical network-wide result is calculated.

Measurement uncertainty is separate from the physical change. If independently justified absolute bounds on two measurements are e_base and e_candidate, their difference has a conservative absolute error bound e_base+e_candidate. This elementary bound does not require independent measurement errors, and it does not account for an unmeasured domain or an invalid baseline. An interval overlapping zero cannot establish a strictly positive saving using that bound alone. A calibrated statistical analysis may be more informative once actual data exist.

The evidence from the reviewed studies suggests a general scientific requirement: do not infer physical energy from a proxy unless its relationship to electrical input is validated for the relevant state and operating region. Neither a database benchmark, a reduced byte count, a smaller number of active links nor a successful workflow is sufficient by itself. This is a conclusion about evidence quality, not a new physics claim.

#### 5.1.2 From current literature towards a coherent solution

The research must reconcile the full-stack core focus of Telekom, the physical transport behavior in contemporary carrier studies, SEASON's already demonstrated coordination, and the task-oriented information perspective of Stanford. None can be assumed to solve the complete problem posed by the competition. Conversely, their combination is not automatically original. Current standardization provides relevant semantic boundaries for the research, so a custom data architecture should not be selected simply because existing standards are incomplete.

The next joint review should identify a system-level question that is answerable within the competition, with an explicit physical mechanism and a measurable outcome. Candidate scientific methods can then be compared on the same operator service, energy and trust requirements. Only afterwards determine the necessary role of existing RustedDuck functionality, optional agents and n8n. The underlying confidential development technology remains excluded. No new network controller, digital-twin implementation, schema, crypto implementation, optimizer or database performance project is selected.

### 5.2 Pilot evidence-and-gap map: from observed limitation to answerable question

This pilot applies the methodological distinction between a gap's description and the reason evidence cannot resolve it. The engineering adaptation of PICOS from Robinson et al. [45] defines the system, intervention or proposed mechanism, comparator, outcomes, and setting/constraints. The following six records are *candidate evidence needs* rather than six work packages. They are derived from the eight established perspectives and the already recorded operator goals. Status categories are deliberately non-ordinal: established research/partial coverage (E), documented limitation in available evidence (D), ongoing standardization (S), operator-specific unknown (U), not substantiated as a research gap (N). More than one status can apply. A documented limitation in one study is not a globally open research problem. An unreviewed paper can close a candidate gap; it is not negative evidence.

| ID and coupling | Closest prior evidence and disconfirming evidence | Exact remaining question / reason | Status |
|---|---|---|---|
| G01 Physics × network engineering: physical realizability of adaptation | [2] core scaling; [26] measured router characteristics with modeled link sleeping; [29] realized versus unavailable states | For heterogeneous existing equipment, which commanded state changes actually alter electrical input, and what service/transition cost is incurred? General mechanism exists; operator-specific capability and measurements missing | E/D/U |
| G02 Physics × economics: attributable whole-service energy | [5] short/long-run causal model; [39] aggregated German operator data; [8,21,32,41] measurement and exposure frameworks | Can a specified change be compared over disjoint, aligned physical boundaries under equivalent delivered service? Public aggregates insufficient; incomplete coverage and confounding remain | D/U |
| G03 Network engineering × dynamics: cross-domain service continuity | [2,12,16,17,29] existing core scaling, orchestration, conflict-aware and physics-gated control; [29] observed cross-domain sequence | Which interaction between existing domains is not already adequately handled, and how does actual transition order affect availability and net physical energy? Direct prior art; no proven new control principle | E/U |
| G04 Information × informatics × AI: validity of decision information | [22] reference-based sensing; [30] telemetry DB and AI; [31,32] topology/energy and accuracy; [4] MINDR | What evidence granularity, provenance and freshness is sufficient for a particular operator decision? Need an actual decision and existing comparator, not a generic new database or agent | E/S/U |
| G05 Security × dynamics × physical cost: transition assurance | [23–25,43,44] telecom migration and system-level tests, some rollback evidence | Under an approved security profile, does a specific resource or migration change preserve service and trust over the full transition, with measured overhead? Current field evidence limited according to review; later papers require full appraisal | E/D/U |
| G06 Network engineering × informatics: interoperability | [31] explicitly documents April gaps; [32,33,40,41] ongoing drafts and current standardization | Which semantic/interface requirement, if any, remains unmet for the chosen operation after current standards and actual vendor capabilities are compared? Standard gap is not a research or procurement gap | S/U |

Do not treat G01–G06 as independent claims of novelty. G01/G02/G03 describe a connected physical causal chain: actual capability -> actual state transition -> service delivered -> electrical input. G04 determines whether that chain is observable and assessable. G05 constrains allowable interventions; G06 constrains applicability in the existing infrastructure. These six records therefore express one investigation, not six solutions.

#### 5.2.1 Worked extraction and critical appraisal of selected evidence

The following six source families are purposively selected from the current manuscript and the actual new search. This is a pilot, not a count of all eligible studies. Entries with P are based on inspected passages; inherited details from previous revisions are identified rather than claimed as re-executed.

| Evidence family | Type/access | Comparator/measurement and causal strength | Direct applicability and limitation |
|---|---|---|---|
| Telekom FSEE [2,3] | L/O; previous review | Controlled core lab configurations; detailed scope-specific evidence. Raw measurement series and the previously recorded table discrepancy remain unresolved | High operator relevance, limited to evaluated core configurations; not full-network effect |
| Jacob et al. [26] | F/L/M; P | External calibration and production traces support equipment models; estimated link-sleep effect not an observed intervention | Directly relevant to wired transport, but Switch hardware and loads do not represent Telekom |
| SEASON D5.3 [29] | L/field demonstration; P | Measured low/high state trace; hypothetical always-active baseline; no measured full-shutdown effect | Demonstrates coordinated radio/access/transport change and hardware constraints, not full carrier service or strongest adaptive baseline |
| Schien et al. [5] | T/M with illustrative F data; P | Causal allocation model and one router example; no experimental counterfactual for an operator intervention | Useful for distinguishing present operation and future capacity, not a universally validated energy predictor |
| Lange [39] | F reported aggregates/R secondary data analysis; P | Public annual reports, observational comparisons and heterogeneous boundaries; no intervention | Relevant to German integrated operators, but historical period and insufficient granularity for causal action assessment |
| PQC migration synthesis [43] | R; P | Heterogeneous primary evidence, narrative synthesis and simplified appraisal; no transferable pooled estimate | Supports need to examine selected protocol and deployment, not a novel general PQC method |

Sources [31,32] are normative/draft evidence, not additional intervention studies. Stanford [22] supplies task-level experimental methodology, with low-power sensing context and different outcomes. Neither can be pooled with carrier electrical measurements. No data reanalysis or independent replication performed. The source families are not all statistically independent, and this map makes no frequency-based claim.

#### 5.2.2 Reject or downgrade apparent gaps before selecting a research question

| Candidate assertion | Evidence against it | Decision |
|---|---|---|
| No current cross-domain network adaptation exists | SEASON field trial, current orchestration research and MINDR [4,12,14,29] | Reject general novelty claim |
| A telemetry database with AI is new to network management | SEASON control-plane work [30] and operator platforms [4] | Reject generic combination as scientific novelty |
| Topology-linked energy information has not been specified | ETSI gap analysis [31] itself points to IETF work; updated GREEN framework [32] addresses energy objects and measurement coverage | Downgrade to precise residual standardization and interoperability question |
| Less traffic necessarily produces lower electrical energy | Production router measurements [26] and causal accounting [5] | Reject universal proportionality assumption |
| PQC deployment in telecom is unexplored | GSMA prototype [23], 2026 review and later brownfield preprint [43,44] | Reject general claim; retain conditional field evidence and system interaction |
| The absence of publicly available segment-level data proves that Telekom lacks operational knowledge | Lange [39] studies public reports, not internal operator systems | Reject inference; retain operator access/validation unknown |

A research gap remains a candidate only if an explicit question persists after the closest prior approach and newer counterevidence are compared. It must not be presented as confirmed if material full texts are inaccessible or relevant operator capabilities are unknown. Search for closing evidence before proposing a new method, including studies with negative findings. Freeze a question and success criterion only after project-lead review.

### 5.3 Scientific procedure for causal evaluation, conditional on question approval

For any future selected intervention A, compare it with an admissible existing method B over a matched service, initial/terminal conditions and security policy. Define the causal quantity of interest as the expected difference in electrical energy under B and A for the same target operating conditions, not a difference between two uncontrolled observations. Demand, ambient conditions, equipment/firmware, topology, service mix, failures, concurrent controls and time can confound the relationship. A causal diagram in the later protocol should represent these relationships and identify which variables must be held fixed or measured. Actual effects are not identified by a directed graph alone.

If controlled replay or a randomized paired experiment is possible, use matched starting states and equivalent workloads, independent run replications and a complete transition/recovery horizon. If only observational operator traces are available, define the identification assumptions and matched comparison explicitly; before/after differences without adequate controls are descriptive, not causal. A calibrated simulation is useful to study mechanism and bound applicability, not to manufacture field measurements. An estimate of long-run capacity or cost requires its own causal horizon and counterfactual.

Define service and trust constraints before benefit measurement. Keep delivered service, latency distribution, failures and unmet demand explicit; equal offered load does not imply equal completed service. Include additional control, data-processing, security and facility energy only when inside the declared boundary, without double counting. Report uncertainty and missing coverage. In the absence of an approved workload, measured data, minimum practical effect or feasible comparison, no sample size, threshold or optimum is asserted. Do not select database benchmarks as research outcomes. Existing software feasibility is only a constraint. If an experiment cannot distinguish the candidate method from the existing solution, redesign the study or reject the claim rather than add technology.

### 5.4 Evidence-to-decision gate

The project-lead review can proceed using non-compensatory conditions: (i) direct relevance to existing competition requirements; (ii) exact remaining scientific question beyond established literature or a demonstrable transfer/evaluation need; (iii) observable physical and service outcome; (iv) credible comparator and available evidence; (v) security, rights and integration constraints respected; (vi) a feasible bounded study. A high score in one dimension cannot compensate for missing evidence or a prohibited disclosure. No arbitrary weighting, probability of winning or numerical rank is assigned. G01–G06 have not passed all gates. The most direct next *scientific investigation* is to examine the connection between physical state, service outcome and attributable energy (G01–G03), with G04–G06 as constraints and possible contributions; this is a proposed review order, not a decision on the final research question. RustedDuck's contribution remains conditional, n8n is a later presentation interface, and internal tooling is excluded.

### 5.5 Joint security and physical-energy research protocol

The targeted evidence update refines G01–G05 without introducing additional projects. The general claims that PQC costs substantial energy, that compression automatically saves physical energy and that compressed cryptographic material is a new idea are not substantiated. The remaining research question is conditional: can an existing mathematically justified information-reduction capability reduce the measured total resource cost of a defined operator task under unchanged applicable privacy, security and service requirements, relative to a competent contemporary baseline? This is a proposed formulation for review; it is not an approved architecture or proven novelty.

#### Mathematical and physical separation

For equal useful service, let E_ref and E_candidate be electrical input energy over matched, complete observation horizons. Define delta E = E_ref - E_candidate. With disjoint measurements the total difference is the sum of domain differences; positive component savings may be canceled by encoding, reconstruction, additional storage, security or other resource costs. If only a marginal network-energy model is available, a conditional estimate may be stated using the modeled difference for the affected traffic and hardware state. No constant energy-per-byte assumption is licensed by this expression. The mathematical guarantee of fewer bytes or fewer operations is independent of the empirical sign of delta E.

A transparent conditional break-even example: if a reduction avoids B bytes and a calibrated model in a fixed operating region supports marginal energy e joules/byte, then modeled avoided energy is eB. If all extra processing and other incremental costs total C joules, the reduction is favorable under those assumptions only if eB > C. If e is negligible or unknown, the byte saving alone does not establish benefit. No illustrative values are attributed to Telekom. This local linear approximation fails across equipment transitions or nonlinear workload changes; use directly measured complete outcomes where possible.

For conservative absolute measurement bounds u_ref and u_candidate, a strictly positive energy reduction is established against these bounds only if measured delta E > u_ref + u_candidate. Random uncertainty and calibration bias should also be analyzed; the expression does not resolve missing domains or unmatched workloads. No current data establish the required effect or precision.

#### Comparative design

| Configuration | Scientific purpose |
|---|---|
| A: classical reference plus existing competent representation | Diagnostic migration context only; not security-equivalent adoption reference |
| B: classical reference plus candidate representation | Diagnostic interaction comparison only, subject to safety and relevance |
| C: approved PQC/hybrid reference plus existing competent representation | Primary security-equivalent comparator |
| D: identical approved PQC/hybrid profile plus candidate representation | Candidate evaluation |

Use the same approved authentication, confidentiality policy, useful task semantics, observation horizon, connection reuse and available information for C and D. If privacy policy or service changes, the comparison must be redesigned. The primary measured reduction is E_C-E_D. An optional factorial interaction in energy units is (E_D-E_C)-(E_B-E_A); it measures the difference in the representation's energy effect between profiles, not an unconditional causal result without a valid experimental design. Classical cells may be omitted if they are unnecessary. No weakening of security is an admissible saving.

Predeclare dataset classes and representative load regimes, including low compressibility, cold and warm state, appropriate persistent connections and bursty requests. Compare established lossless codecs or existing task-appropriate reductions, not only raw data. Track all metadata, reference state, reconstruction, memory, I/O, retransmissions and failures. Require exact round-trip or task-equivalence evidence as appropriate; privacy and security conditions must pass independently. Use paired, randomized run order with comparable thermal state, power settings, hardware, software versions and service outcome; independent runs rather than samples within one run are experimental replicates. Include idle and active windows, full transition/recovery costs, external instrumentation calibration, sampling rate sufficient for the observed dynamics and stated uncertainty. Sample size and practical-effect threshold must be justified from actual pilot variability and the approved task, not arbitrarily specified now.

Record primary electrical energy per completed equivalent task and total electrical energy over the declared window; report throughput, latency tails, resource usage and security outcome separately. Exclude no failed runs to create an artificial efficiency result. If the measured effect is negative or within uncertainty, report that finding. No speed-superiority claim against another database is required. A local experiment with external metering can be useful on existing hardware, but cannot independently establish operator-wide results.

The later n8n demonstration may represent evidence, measurement provenance, policy status, comparable workload and the physical outcome; it must not substitute for measurement or cryptographic review. Include its execution costs if it forms part of the evaluated boundary; otherwise label it as a separate presentation layer. The private products and research implementations are not exposed by this public scientific manuscript. No new code, hardware purchase, deployment or testing is authorized by this protocol.

## 6. Research procedure towards an optimal operator-compatible solution

This is a research synthesis and evaluation plan, not an engineering schedule.

1. Establish the current operator baseline from the official 2027 focus, FSEE/HTC, MINDR and other sources in OPERATOR-STRATEGY.md. Keep reported achievement, planned target and unconfirmed internal functionality distinct.
2. Compare contemporary publications at the level of their scientific question, physical system boundary, independent variables, constraints, measurement method, competing method, evidence and limits. Use complete articles where accessible. Give preference to 2024–2026 results; older laws or methods enter only where required to explain a current paper.
3. Identify genuine unresolved interactions rather than count feature gaps. A publication's stated future work is not automatically an unsolved problem, and unavailable internal operator information is not proof of absence. Examine whether an existing approach already answers the same question.
4. Following project-lead review, formulate a single coherent research problem and candidate response. Define the set of feasible outcomes through physical, service, security and integration constraints. A scientifically defensible optimum depends on an objective, boundary, workload and admissible decisions; if there are competing objectives without agreed weighting, characterize the trade-offs rather than claim a unique global optimum.
5. Establish the precise contribution of existing RustedDuck capabilities, if justified, only after the scientific problem and comparison are specified. Its execution cost must be feasible on available resources. No optimization of its internals is a research deliverable or required proof.
6. Plan a controlled study with actual measured or calibrated physical quantities, stated uncertainty, comparable service and safety requirements, and a competent baseline. Separate measured, modeled and extrapolated outcomes. Record negative results and conditions where no benefit is available. The project lead approves the research question and experiment before any implementation.

The intended paper will follow the structure of contemporary systems research: problem and prior art, operator system and physical model, precise research question, method, evaluation design, results, discussion and limitations. The Memento and Telekom papers are methodological references, not source material for a patchwork solution. The current manuscript has no results section because no new experiment has been conducted.

The pilot method in section 2.3 and gap register in section 5.2 now control further literature work. The next review must record the complete selection process and examine close full texts (especially MITO, later optical orchestration, and recent brownfield PQC evaluation) before approving a scientific gap. A protocol draft is not proof of a completed systematic review. Do not expand the eight perspectives or initiate code changes.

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

[26] Jacob, R., et al. (October 2025). Fantastic Joules and Where to Find Them. Modeling and Optimizing Router Energy Demand. ACM IMC 2025. https://doi.org/10.1145/3730567.3732920 ; author PDF https://netsec.ethz.ch/publications/papers/2025_IMC_PowerModeling.pdf — original text, figure 1 rendered page and section 8 examined.

[27] Power Consumption and Network Traffic Telemetry Datasets of Carrier-Grade Network Equipment for Smart Energy-aware Zero-touch Traffic Engineering (December 2025). Zenodo. https://zenodo.org/records/17282065 — indexed description; archive inaccessible in this review, data not analyzed.

[28] Zhang, Q., Camuzcu, N., Guo, X., Xiong, J., Wang, R., Luo, T., Ibrahimi, M., and Tornatore, M. (30 June 2026). Traffic-aware network reconfiguration for energy-efficient IPoWDM networks with ZR/ZR+ pluggable optics. ITU Journal on Future and Evolving Technologies 7(2), 256–271. https://doi.org/10.52953/TKXK1653 — official abstract, PDF unavailable.

[29] SEASON consortium (public final report, 2026 project-site release). D5.3 Final report of SEASON demo 2. https://www.season-project.eu/wp-content/uploads/2026/03/D5.3_v2.pdf — original 106-page deliverable, section 3.4 and Figure 3-10 visually inspected; other experiments not fully audited.

[30] SEASON consortium. D4.3 Final SEASON control plane infrastructure. https://www.season-project.eu/wp-content/uploads/Deliverables/D4.3-v2_updated.pdf — original 132-page deliverable, section 5.2.1 and Figure 5.4 visually inspected. Project deliverables index: https://www.season-project.eu/deliverables/ .

[31] ETSI ISG F5G (April 2026). ETSI GS F5G 033 V1.1.1, F5G Advanced Technology Requirements and Gap Analyses, Release 4. https://www.etsi.org/deliver/etsi_gs/F5G/001_099/033/01.01.01_60/gs_F5G033v010101p.pdf — original gap analysis, printed page 85 visually inspected, annex entries checked in text.

[32] Claise, B., Contreras, L. M., Lindblad, J., Palmero, M. P., Stephan, E., and Wu, Q. (2 November 2026). Framework for Energy Efficiency Management. draft-ietf-green-framework-03. https://datatracker.ietf.org/doc/html/draft-ietf-green-framework-03 — work in progress, sections 3 and 6 reviewed selectively.

[33] IETF GREEN WG (December 2026). Power and Energy YANG Module. draft-ietf-green-power-and-energy-yang-07. https://datatracker.ietf.org/doc/html/draft-ietf-green-power-and-energy-yang-07 — work in progress, sections 1–3 and hardware relationship reviewed selectively.

[34] Khalil, H., Welch, V., Grainger, M., and Campbell, F. (2025). Methodology for mapping reviews, evidence maps, and gap maps. Research Synthesis Methods 16, 786–796. https://doi.org/10.1017/rsm.2025.25 — open HTML introduction and methodological discussion; mapping rather than effectiveness estimation.

[35] Dewidar, O., et al. (September 2026). Frameworks to identify research gaps, frame research needs, and derive research priorities from evidence syntheses: a scoping review. Journal of Clinical Epidemiology 197, 112342. https://www.sciencedirect.com/science/article/pii/S0895435626002179 — publisher preview/conclusions; clinical methodology adapted, not a validated telecom framework.

[36] PRISMA Extension for Scoping Reviews (PRISMA-ScR). https://www.prisma-statement.org/scoping — official reporting checklist.

[37] Rethlefsen, M. L., et al. (2021). PRISMA-S: an extension to the PRISMA Statement for Reporting Literature Searches in Systematic Reviews. https://pmc.ncbi.nlm.nih.gov/articles/PMC7839230/ — reporting guidance, not an assessment of technical effectiveness.

[38] Systematic Reviews in the Engineering Literature: A Scoping Review (2024). IEEE Access. https://doi.org/10.1109/ACCESS.2024.3394755 — indexed abstract.

[39] Lange, C. (24 January 2026). Energy demand of major telecommunication network operators in Germany. Annals of Telecommunications. https://doi.org/10.1007/s12243-026-01146-z — open HTML methods and scope, sections 1–2.2; historical data 2009–2022.

[40] ITU-T L.1395 (July 2025). Monitoring and control interface for power, cooling and building environment systems in telecommunication networks — Generic interface. https://www.itu.int/epublications/publication/itu-t-l-1395-2025-07-monitoring-and-control-interface-for-power-cooling-and-building-environment-systems-in-telecommunication-networks-generic-interfa — indexed summary; complete text unavailable in this pass.

[41] ETSI ES 203 228 V1.5.1 (October 2026). Assessment of mobile network energy efficiency. https://portal.etsi.org/webapp/workprogram/Report_WorkItem.asp?WKI_ID=69477 — official work-item publication milestone; clauses not audited.

[42] Clemm, A., et al. (October 2025). Challenges and Opportunities in Management for Green Networking. RFC 9845. https://www.rfc-editor.org/rfc/rfc9845.html — IRTF informational research-group document.

[43] Post-Quantum Cryptography Migration in Communication Networks: A Systematic Review of Protocol Integration, Performance Trade-Offs, and Transition Readiness (2026). Electronics 15(20), 4652. https://www.mdpi.com/2079-9292/15/20/4652 — open HTML synthesis and limitations; no independent primary-study validation.

[44] Post-Quantum Migration in Brownfield 5G Core Networks: Verified Hybrid Key Establishment, Performance, and Rollback (20 November 2026). https://arxiv.org/abs/2611.27735 — preprint abstract, no full evaluation adopted.

[45] Robinson, K. A., Saldanha, I. J., and McKoy, N. A. (2011). Development of a framework to identify research gaps from systematic reviews. https://pubmed.ncbi.nlm.nih.gov/21937195/ — established gap-characterization method, adapted for engineering, not a contemporary telecom technology.

[46] NIST IR 8547, Transition to Post-Quantum Cryptography Standards, final, 27 October 2026. https://csrc.nist.gov/pubs/ir/8547/final — official publication metadata and transition guidance; no Q-day date inferred.

[47] NIST SP 800-227, Recommendations for Key-Encapsulation Mechanisms, final, 18 September 2025. https://csrc.nist.gov/pubs/sp/800/227/final — official summary.

[48] GSMA PQ.06, Implementation and Prototype Verification: PQC Hybrid Key Exchange for Base Station/Security Gateway, 2026. https://www.gsma.com/newsroom/gsma_resources/ig-06-implementation-and-prototype-verification-pqc-hybrid-key-exchange-for-base-station-security-gateway-version-1-0/ — official description, no full prototype measurements adopted.

[49] IETF RFC 10024, Post-Quantum Traditional (PQ/T) Hybrid Key Agreement Mechanisms for TLS 1.3, August 2026. https://www.rfc-editor.org/rfc/rfc10024.html — sections 2 and 4 inspected; byte calculation from normative share lengths.

[50] Fiorini, F., Garroppo, R. G., Pagano, M., and Pantani, L. (2026). System-level evaluation of Post-Quantum Cryptography in 5G core Service-Based Architectures. Computer Networks. https://doi.org/10.1016/j.comnet.2026.112986 — publisher preview, not full-text audit; more specific bibliographic identification of prior reference [24] is not assumed to be the same paper.

[51] A Systems-Level Performance Study of Post-Quantum TLS with ML-KEM and ML-DSA in Modern OpenSSL (2026). Information 17(11), 1098. https://www.mdpi.com/2078-2489/17/11/1098 — abstract and conclusion passages.

[52] Gillot, O., Buchanan, W. J., and Tehrani, M. G. (2026). Energy Consumption of Post-Quantum Cryptography on Constrained and General-Purpose Architectures. Cryptography 10(4), 55. https://doi.org/10.3390/cryptography10040055 — open abstract and conclusion.

[53] Hoque, S., and Aydeger, A. (4 July 2026). Energy-Aware System-Level Evaluation of Post-Quantum TLS on Embedded User Equipment over a Disaggregated 5G Network. https://arxiv.org/abs/2607.03988 — preprint abstract only; HTML and PDF inaccessible.

[54] Post-Quantum Migration Overhead Across TLS 1.3, IPsec/IKEv2, WireGuard and Ledger Signatures: A Measured and Modelled Study with a Layered Agility Reference Model (2026). Computers 15(12), 892. https://www.mdpi.com/2073-431x/15/12/892 — indexed/open excerpts, no network energy values adopted.

[55] RFC 8879, TLS Certificate Compression, December 2020. https://www.rfc-editor.org/rfc/rfc8879.html — existing protocol reference, not a current research novelty.

[56] IETF draft-ietf-uta-pqc-app-03, Post-Quantum Cryptography Recommendations for TLS-based Applications, July 2026. https://datatracker.ietf.org/doc/html/draft-ietf-uta-pqc-app-03 — work in progress, size and certificate mechanisms.

[57] IETF draft-ietf-plants-merkle-tree-certs-09, Merkle Tree Certificates, December 2026. https://datatracker.ietf.org/doc/html/draft-ietf-plants-merkle-tree-certs-09 — work in progress, abstract/description.

[58] PQC Migration: End-to-End Performance Profiling of Quantum Cryptographic Algorithms in QUIC, 7 December 2026. https://arxiv.org/abs/2612.10400 — preprint abstract, no experimental effects transferred.

[59] RFC 9325, Recommendations for Secure Use of TLS and DTLS, 2022. https://www.rfc-editor.org/rfc/rfc9325.html — compression security guidance; established background.

[60] SPEC CPU 2026 Run and Reporting Rules. https://open.spec.org/cpu2026/docs/runrules.html — official benchmark measurement guidance; not a telecom metric.

[61] Enrichment of the HEPscore Benchmark by Energy Consumption Assessment (2025). Technologies 13(8), 362. https://www.mdpi.com/2227-7080/13/8/362 — indexed description of external/RAPL comparison.

[62] Lossless Compression for the Model Context Protocol: Energy Consumption, Latency, and Bandwidth Trade-Offs (2026). Sensors 26(14), 4582. https://www.mdpi.com/1424-8220/26/14/4582 — open experimental setup; no MCP integration proposed or WLAN findings transferred to the carrier network.

Earlier literature and fundamental background: revision 0.3, commit bb2b257161cd79ba4e1e753577f4488b697900cf. Related project documents: REQUIREMENTS.md, OPERATOR-STRATEGY.md, HISTORICAL-CONTRIBUTIONS.md and COMPETITION-CONCEPT.md V7. None of those artifacts is a final research result.

Revision 0.5: eight new reference entries, all contemporary carrier-network studies, public project deliverables or standards work. Selected primary-document pages and their evidence boundaries were checked; earlier bibliography not independently revalidated in this pass. MITO and several journal articles remain abstract-level evidence. The scientific synthesis extends existing scope; no research question, architecture, algorithm, benchmark, implementation or operator claim is newly approved. No data downloaded, experiments performed, or code modified.

Revision 0.6: prospective review protocol, selected actual search log, six candidate gap records, six purposively appraised evidence families, counterevidence and conditional causal evaluation. Twelve new reference entries, including methodological sources. This is not a completed systematic review: no exhaustive database exports, independent dual screening, inclusion counts, raw-data analysis, or full-text audit of all studies. Earlier manuscript content retained; selected primary pages of ETSI F5G, SEASON D5.3 and Jacob et al. rechecked, other previous references not universally revalidated. No change to competition requirements, approved scope or implementation. No new code, benchmark, experiment or submission.

Revision 0.7: targeted literature update for cryptographic and physical resource evidence, with seventeen additional reference entries (including standards and background guidance). Public sources only; no proprietary research or product security claims. RFC 10024 share lengths and ETH router paper rendered page rechecked; several recent studies remain abstract-level. Added conditional comparative and measurement protocol, not a completed experiment or established gap. No code, benchmark execution, procurement, architecture selection or submission.
