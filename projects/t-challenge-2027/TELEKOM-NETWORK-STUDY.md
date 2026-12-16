# The Deutsche Telekom Network as an Integrated Cyber-Physical System
## Architecture, information flows and autonomous operations

Scientific system description — working paper 0.1, 16 December 2026  
Status: public-source descriptive study; not an internal network inventory, verified digital twin, research result, competition proposal or deployment design.

### Abstract

Deutsche Telekom operates a telecommunications system spanning heterogeneous access technologies, packet and optical transport, fixed and mobile core functions, distributed computing infrastructure, operational systems and interconnections with other networks. This paper reconstructs the publicly documented architecture of the German operator network and locates it within the wider international group. Its analytical purpose is to understand the network as a physical system, an information-processing system and a governed operational system before selecting a technical contribution. Primary sources include the operator's 2026 network disclosures, wholesale reference architecture, commissioned Horizontal Telco Cloud study, financial reporting and current autonomous-network announcements. The study distinguishes actual reported deployment, historical deployment evidence, generic standards-based reference architecture, announced targets and unavailable internal information. Physical resources, logical services, information flows, time-dependent states and authority boundaries are treated as distinct but related objects. No proprietary products, candidate optimization, experimental performance or new implementation are proposed. The resulting descriptive foundation identifies what can be studied using public evidence and what requires operator confirmation.

**Keywords:** carrier networks; fixed-mobile convergence; cyber-physical systems; transport; telco cloud; network management; autonomous networks; energy; resilience.

## 1. Research object and evidence method

### 1.1 System boundary

The term “Deutsche Telekom network” must not conflate four different objects:

1. The operational telecommunications infrastructure serving Germany, including fixed and mobile access, transport, core services and supporting facilities.
2. The Deutsche Telekom Group, whose European national operators and T-Mobile US operate their own networks under different regulatory and technological conditions.
3. The global IP backbone and associated carrier interconnections, providing connectivity beyond the German retail access network.
4. The wider service environment, including external networks, wholesale partners, third-party cloud infrastructure, customer equipment and applications.

The primary study object is the first of these, with the other three represented at their interfaces. The choice of Germany is an analytical boundary for a public reconstruction, not a decision to exclude international relevance. A single physical inventory for every subsidiary and partner cannot be derived from the available material. In particular, AS3320 is an IP routing domain, not the complete inventory of group equipment, mobile networks, data centers or business systems.

An operator network is not closed in the thermodynamic or communications sense. It exchanges energy with electricity suppliers, information with users and networks, and services with partners. “Own network” here means the operator-controlled system, including leased or contracted resources where operational responsibility is relevant, not a claim that the operator owns every component carrying its services.

### 1.2 Source method and classification

This is a focused architectural case study using public primary-source documents retrieved on 16 December 2026. It is not a systematic review of all telecommunications literature. The reference register records the relevant document, publication or measurement date, geographical coverage and source type. The current public architecture is reconstructed from complementary disclosures, not by inspecting live network configuration.

Every statement about the operator must be distinguished from an analytical model. The following evidence classes are used:

- D: directly documented by an operator source, including operator-reported deployment and measurements; not independently replicated.
- H: historical operator documentation; continued or universal deployment is not inferred.
- R: standards-based or engineering reference model; explains a role but does not prove a specific installation.
- T: announced target, proposed design or development program.
- U: unknown from the examined public sources.

The commissioned Analysys Mason HTC study is primary evidence of the architecture reported by the operator and its partners, but not independent validation of performance. The financial reports establish reporting-defined scale, not physical equipment inventory. The wholesale diagram documents a service reference path, not a live router-by-router route. The rendered first page of the wholesale document was inspected. The HTC PDF was accessible as extracted text; the rendered-page retrieval failed, so no additional visual details are claimed.

The paper does not disclose non-public topology, addresses, configurations, credentials or exact service dependencies. No active probing, traffic capture or network access was performed.

## 2. Scale and boundaries of the German network

The interim report for the period ending 30 September 2026 [1] establishes the following population and service indicators. All customer figures are reporting-defined counts, not counts of unique people or concurrently active devices.

| Indicator | Reported value | Interpretation |
|---|---:|---|
| Mobile customers | 78.745 million | SIM-based reporting, including machine connections |
| Mobile contract customers | 28.470 million | Subset of mobile customers |
| Fixed-network lines | 16.528 million | Operational lines under the reporting definition |
| Retail broadband lines | 15.090 million | Not additive to fixed-network lines |
| Wholesale broadband lines | 8.364 million | Separate wholesale reporting category |
| Fiber-based lines, retail and wholesale combined | 21.024 million | All FTTx categories, not exclusively FTTH |
| Premises passed by FTTH network | 14.4 million | Availability, not activated subscriptions |
| Population with 5G availability | approximately 99% | Population coverage, not geographical area or guaranteed capacity |

The last indicator comes from the interim-report highlights [2]. The different counting bases prevent summation into a single “number of network users.” Network dimensioning depends on simultaneous demand, traffic distribution, service mix, failures, redundancy and physical constraints, none of which can be derived from customer counts alone.

The December network-day announcement [3] describes continued fiber investment and a future mobile capacity target of 1 Gbit/s download capacity per cell at 90% of sites. This is a target, not a present measured service guarantee to each user.

## 3. Physical access networks

### 3.1 Fixed access

The wholesale fiber-broadband portfolio [4, page 1] provides an unusually useful public architectural reference. It shows parallel copper and fiber access paths with a common downstream aggregation/backbone structure.

In the copper reference path, customer access proceeds through building termination and distribution equipment, a cabinet/access node (MSAN) and the central-office infrastructure to the broadband gateway. In the fiber reference path, an optical subscriber termination is linked through building and local distribution to an optical line terminal (OLT), then to the broadband gateway. Both paths lead toward the provider's IP infrastructure and external connectivity. The diagram also distinguishes several wholesale handover levels, which alter the division of network responsibility.

An optical network terminal (ONT), OLT, distribution fibers and passive splitters form a typical PON system in the reference engineering sense (R). The publicly available portfolio diagram does not establish a uniform PON split ratio, optical budget, vendor, current access technology or exact provisioned capacity for every line. Some access links may use partner infrastructure. Fiber-to-the-building/cabinet and fiber-to-the-home are not interchangeable.

The operator announced the initial production use of Access 4.0 in January 2021 [5] (H). It reported software-controlled broadband gateways using disaggregated hardware and software for fiber access. This establishes that the fixed-access evolution is not limited to deploying passive optical fibers; the software architecture also changes. It does not show the current migration percentage, all supported devices or the degree to which older gateways remain in use.

Physical variables in this domain include optical receive/transmit power, link availability, line rate, access-node utilization, shared capacity, subscriber session state and electrical demand of active equipment. Passive distribution does not consume site electricity in the same manner as an active switch, but it does not eliminate the optical transmit/receive energy at either end. The customer-side power boundary is separate from the operator's site power boundary.

### 3.2 Mobile access

The mobile network is a geographically distributed system of radio access equipment and its supporting site infrastructure. LTE and 5G operate as part of the contemporary network. In the standard reference architecture (R), the radio access network performs radio transmission and reception, scheduling, mobility-related communication and forwarding of traffic towards a core. The division into radio, distributed and centralized functions depends on deployment and technology.

The operator's 10 December 2026 transport and mobile-network disclosure [6] documents a mix of low-, mid- and higher-frequency capacity layers and ongoing modernization. These frequency layers serve different coverage and capacity purposes. Open RAN development is also documented in the 2025 annual investment report [7]. It is not valid to assume all sites have a homogeneous open or disaggregated architecture.

The physical service depends on propagation, interference, scheduling, user distribution, traffic and equipment state. A radio cell is a logical coverage/capacity entity; it is not necessarily a separate metered electrical device. One site can host several cells, frequency layers, equipment units and possibly shared infrastructure. Therefore cell-level counters cannot generally be summed as independent site power measurements.

Coverage, service availability, handover, capacity and energy interact. A low-demand radio configuration may still need to serve mobility, emergency calls and signaling. Power adaptation is constrained by actual hardware support and service obligations; it is not equivalent to turning the network off whenever payload is absent.

## 4. Transport and the global IP backbone

### 4.1 Access-to-backbone transport

The same December disclosure [6] reports that more than 80% of mobile sites have fiber connectivity and that more than 30,000 Cell Site Gateways connect the access network to transport. It describes microwave links where fiber is impractical and dual fiber connections for the stated 10-Gbit/s site category. These are aggregate architectural characteristics, not a complete topology. The presence of a second logical path does not by itself prove independent physical failure domains.

An operator transport network carries aggregated traffic using physical optical or radio links and logical packet-forwarding resources. Optical wavelengths, transceivers and switching/router interfaces have different physical power behavior. A link can be logically idle while its electronics remain energized. A routing change can shift capacity use to another device without removing electrical power from the first.

The fixed-access reference [4] and mobile disclosure [6] together establish that both access technologies depend on aggregation and backbone functions. They do not prove that every access traffic stream follows identical equipment, paths, or administrative boundaries.

### 4.2 AS3320 and external interconnection

The wholesale IP-transit description [8] identifies AS3320 as the global Tier 1 IP backbone, with IPv4/IPv6 support and offered interfaces up to 400 Gbit/s. At the IP-routing layer, an autonomous system is a domain identified by an ASN that exchanges reachability information using BGP. This identity is neither a physical route map nor a statement that all Deutsche Telekom subsidiaries operate under the same ASN.

The public backbone service covers connectivity to other networks, peering and transit. A customer session may terminate at an operator service, an enterprise network, a content delivery platform or an external Internet destination. End-to-end customer quality therefore cannot always be attributed solely to the operator's own equipment. External network behavior must be an explicit boundary condition.

Logical packet routing, physical fiber routes, wavelength paths, ownership and contractual service boundaries differ. They should not be merged into one unqualified graph. An abstract topology is adequate to describe dependencies; a quantitatively correct physical model would need validated resource and failure-domain information that is not available in the examined public sources.

## 5. Core network and service realization

### 5.1 Fixed and mobile functions

A fixed-network Broadband Network Gateway (BNG) provides an aggregation and service-control boundary in the public fixed-access model [4,5]. The precise address assignment, subscriber authentication, policy and accounting mechanisms depend on the contracted service and deployed technology (R).

The mobile core manages sessions, subscriber and mobility state, authentication, policy and user-data forwarding. As a reference, 3GPP TS 23.501 [9] describes the 5G System architecture and logical network functions. The AMF handles access/mobility management; the SMF handles session management; the UPF handles user-data forwarding; subscriber, authentication and policy functions supply the relevant control services. This explains the generic architecture, not the complete function inventory of Deutsche Telekom.

The control plane and user plane are different logical flows. A session must be authorized and established before the requested user-plane service can be delivered. A functioning control-plane interface does not guarantee user-plane reachability, and payload traffic is not a complete measure of control-plane workload. In mixed generations the precise relationships differ. A single 5G standalone diagram is not a description of the entire network.

### 5.2 Network services above connectivity

Internet access is only one output. Voice, messaging, subscriber management, wholesale connectivity, enterprise services and IoT can use different functions and paths. The HTC report [10, sections 3.3–3.5] documents migrated core and communications workloads and gives examples of subscriber management and IP multimedia functions from multiple suppliers. The study does not identify a complete current service-dependency graph.

For a service-oriented analysis, distinguish the requested service, its logical functions, their physical hosting, and the networks connecting them. A voice service may depend on signaling and media resources; an enterprise service may require isolation, latency and policy constraints; an internet connection may depend on DNS and external availability. These are reference dependencies, not verified per-service Telekom configurations.

## 6. Horizontal Telco Cloud

The February 2026 commissioned HTC study [10, sections 3–5] establishes the following reported architecture for Germany. It is a concrete modernization of core hosting, not a claim that the entire access and backbone network is containerized.

| Layer | Reported role |
|---|---|
| BM4X | Standardized hardware provisioning and infrastructure management |
| T-CaaS | Managed Kubernetes clusters and fleet lifecycle |
| Network functions | Multi-vendor containerized communications services |
| Automation Core | Common automation and observability |
| Integration | Application-specific onboarding and automation |
| Network fabric | Host-based routing and logical isolation |

The report identifies GitOps tools including Flux CD and Cluster API, and a zero-trust design principle for T-CaaS. It reports around 40 workloads and 200,000 virtual CPUs, with around 80 workloads expected at end-2028 and application migration planned for 2027/28. These figures describe the February report's state and targets, not a new December inventory.

### 6.1 Kubernetes as an operational substrate

Kubernetes is a control and scheduling platform, not the physical network itself. Its desired state, scheduling decisions and workload status are logical objects. Actual CPU scheduling, memory access, device I/O, packet forwarding and electricity use occur on hosts. The container runtime and kernel are distinct from the orchestration layer. The cited material establishes the Kubernetes-based T-CaaS architecture, not which runtime and runtime version every cluster uses.

A cloud-native network function is a telecommunications workload using a cloud-oriented deployment model. It is not equivalent to a generic web application. Latency, throughput, hardware acceleration, availability and connectivity constraints can limit how it is moved, scaled or restarted. An operator must reconcile the availability of the service with that of its hosting and communication dependencies.

### 6.2 Vertical physical dependencies

At the lowest layer the server, power conversion, network interface and cooling consume electrical energy. The operating system and runtime translate logical workload requests into physical activity. The orchestration layer places and scales workloads. Network functions use those resources to provide service. Automation observes state and may request changes through authorized interfaces.

This chain is bidirectional: physical capacity and failures constrain the service, while service demand changes utilization and potentially the allocation of physical resources. Not every logical scale-in releases a powered host, and not every released host can be shut down under the required redundancy policy. This is an analytical dependency, not a measured result for T-CaaS.

## 7. Data, observation and operational control

### 7.1 Four kinds of information flows

A useful description separates customer traffic, protocol control signaling, management information and business/service administration. They have different semantics, privacy requirements and time horizons. These distinctions apply across fixed and mobile network domains.

| Information class | Representative objects (reference model) | Why it matters |
|---|---|---|
| User plane | Application packets, media and service data | Delivered customer service |
| Control plane | Session state, reachability, mobility and authentication | Conditions of service delivery |
| Management plane | Counters, alarms, configuration, traces and observed state | Operation, diagnosis and verification |
| Service/business plane | Service intent, order, inventory, ticket and service commitment | Required outcomes and responsibilities |

The exact protocols, data schemas, retention periods, access rights and aggregation levels used for each class are not inferable from the public operator documents. Their separation prevents assuming that access to network telemetry implies permission to examine customer communication.

### 7.2 AI-native operations

Deutsche Telekom's February 2026 announcement [11] describes RAN Guardian as a production system launched in November 2025. It reports operation during high-demand public events. MINDR extends the approach to service-level observation and diagnosis across RAN, transport and core. At announcement, first production releases of MINDR were planned for later in 2026; the examined source does not establish complete production deployment.

RAN Guardian and MINDR are not new physical network technologies; they concern network observation, reasoning and controlled operations. A possible abstract operating sequence is:

1. Observe and timestamp the actual network condition.
2. Associate observations with an affected service and its dependencies.
3. Identify or predict a problem and evaluate possible explanations.
4. Form a proposed response and assess constraints.
5. Apply an authorized action through the responsible operational system.
6. Observe the actual response and compare it with the requested outcome.
7. Record results for later review and learning.

This is an analytical sequence consistent with the announced direction; it is not a reconstruction of private MINDR internals or evidence of complete autonomy. An agent's output, the operator's authorization, and an applied configuration change are different events. No universal cross-domain actuation interface is assumed.

### 7.3 Federated international operation

Group-level reuse of methods does not imply shared production state. European national networks and T-Mobile US have different physical assets, subscriptions, regulatory requirements and management deployments. The US operator's September 2026 announcement [12] describes AutoPilot and Dynamic CX as developments in its own network. The joint 6G Innovation Hub [13] demonstrates collaboration in future architecture, not a merger of production control planes. A global reference model should therefore keep national operational boundaries, cross-border interconnection and delegated authority separate.

### 7.4 Research extension (TC-004): economic and intelligent network optimization

Added 16 December 2026. **Status: public-source technology identification and proposed research program; no production access, implementation or measured improvement.** The descriptive findings in Sections 7.1–7.3 remain unchanged.

#### 7.4.1 Documented operational technology

Deutsche Telekom's 11 November 2025 RAN Guardian announcement [21] establishes four concrete operational input categories: network monitoring, inventory, performance and coverage data. Public event information supplies additional context. The operator describes Gemini 2.5, Cloud Run, BigQuery and Firestore as components of the solution. Its February 2026 MINDR announcement [11] describes Gemini on Vertex AI and Google Cloud's Autonomous Network Operations framework, with intended A2A coordination subject to availability.

The same February announcement reports more than 100 autonomous remediation actions during Christmas-market events in the first month of RAN Guardian operation, approximately one minute for the reported major-event management workflow (more than 95% improvement), and 237,000 identified events for 2026. These operator-reported results establish a useful application context, not a comparable energy baseline, inference count, data volume or independently reproduced measurement.

The October 2026 AI Investor Day material [22] describes MINDR as a platform for analysis and reasoning spanning network domains. The accompanying diagram was available as extracted text, but rendered-page retrieval failed; no additional visual findings are inferred. The October industry coverage [23] reports an initial German MINDR MVP targeted for the end of 2026. A confirmed subsequent production release was not established by this investigation. The February HTC automation whitepaper [24] documents production-validated Kubernetes operator-based automation (OCAS), including a preliminary operator-estimated 30% reduction in automation-solution cost per network function over a five-year TCO comparison. This figure is not a measured energy saving.

These sources support a research distinction between the observation/data path, analytical queries, agent reasoning and authorized execution. They do not establish the private API schemas, database division of responsibility, exact model usage per incident, source code, deployed permissions, or current system-wide performance.

#### 7.4.2 Optimization boundary for each information class

| Plane | Proposed research scope | Preservation boundary |
|---|---|---|
| User plane | Initially excluded; use service-level synthetic counters only | No customer payload collection, inference or inspection |
| Control plane | Authorized state summaries in a laboratory; exact encoding of protocol-relevant state | Session, authentication, reachability, ordering and protocol semantics unchanged |
| Management plane | Primary target: lossless telemetry encoding, incremental state queries, graph-based event correlation and selective model invocation | Critical events, timestamps, provenance, uncertainty, detection quality and operational obligations preserved |
| Service/business plane | Minimal authorized intent and service constraints for decision evaluation | Contractual and policy semantics, privacy, accountability and access separation preserved |

The selected initial target is management-plane data processing, not replacing RAN Guardian or MINDR. RustedDuck is the standalone mathematical data and processing candidate, not an installed Telekom system. Its APIs, query support, fault handling and performance must be audited before integration. No new database or internal development-platform dependency is selected.

#### 7.4.3 Public technical reference implementations

| Reference | Use in research |
|---|---|
| Telekom Sparrow [25] | Actual operator-published network health-check project, Go, Prometheus-style metrics and OTLP export; inspect schemas and use synthetic fixtures |
| Telekom Das Schiff [20] | Public container-management reference; laboratory orchestration context |
| OpenConfig gNMI [26] | Generic configuration/state and streaming telemetry interface reference, not evidence of Telekom deployment |
| OpenTelemetry Arrow / OTAP [27] | Rust-based column-oriented telemetry pipeline, Arrow representation and compression; primary existing comparison for telemetry processing |
| Vector [28] | Rust telemetry collection, transformation and routing reference |
| OpenTelemetry Rust [29] | Instrumentation and export reference |

OTel-Arrow already investigates column-oriented telemetry compression and reports implementation-specific performance improvements. Columnar encoding alone therefore cannot be claimed as a novel contribution. The selected research comparison must include a capable existing compressed pipeline, not merely a verbose JSON baseline. These repositories are research references; no dependency, replacement or license approval is implied.

### 7.5 Mathematical information reduction

#### 7.5.1 Exact, decision-preserving representation

Let h be a timestamped history of authorized observations, p the current applicable policy and v a versioned dependency graph. Define A_safe(h,p,v) as the set of actions admissible under the declared reference model, and L(a,h,p,v) as the declared service loss of action a.

A reduced representation z = C(h) is decision-preserving for that reference model if there exist functions A_hat and L_hat such that, for every admissible history and policy/graph context,

    A_safe(h,p,v) = A_hat(C(h),p,v)
    L(a,h,p,v) = L_hat(a,C(h),p,v) for every admissible action a.

This is a sufficient criterion for equality of the optimal action sets when the same optimization objective and action universe are used. It is not a claim that the real Telekom system has a known sufficient representation. For an approximate loss estimate with uniform absolute error at most epsilon over an identical safe action set, the action minimizing the approximate loss has true loss at most 2*epsilon above the true optimum: apply the error bound first to the selected action, then the approximate minimization inequality, then the error bound to the true optimum. This elementary bound does not establish safety if the admissible action set itself is approximate or if the reference model is wrong.

If two admissible histories have the same encoded value but require incompatible safety decisions, the encoding is unsuitable for autonomous decision-making without additional information. Such collisions must be detected in replay and adversarially constructed synthetic cases. Exact source data can be retained or retrieved subject to policy; a decision summary is not a replacement for required audit records.

#### 7.5.2 Candidate computational mechanisms

- Lossless time-series and event encoding: delta/delta-of-delta timestamps where applicable, integer bit packing, dictionaries, run-length encoding and columnar representations. Preserve exact counter resets, gaps, quality flags, identities and event times. Compare against standard codecs and OTAP.
- Incremental statistics: for an exact integer-valued window with n elements, maintain S = sum(x_i) and Q = sum(x_i^2). Upon replacing outgoing x_old by incoming x_new, S' = S - x_old + x_new and Q' = Q - x_old^2 + x_new^2. The mean is S'/n and population variance Q'/n - (S'/n)^2. This changes per-window maintenance from scanning n elements to a bounded number of arithmetic operations, assuming fixed window membership and adequate exact accumulator widths. Floating-point variants require separate numerical-stability checks. This is established incremental arithmetic, not novel mathematics.
- Incremental service dependency evaluation: represent authorized dependency relations as a directed graph; reverse-reachable nodes from a changed dependency identify a conservative recomputation set under a complete, correctly versioned dependency model. Full-graph recomputation remains the reference. Incomplete topology, cycles, graph changes and shared failure domains must be tested. Reachability alone is not causal diagnosis.
- Agent-context reduction: form typed incident summaries from exact queries, affected-service relationships, evidence provenance and uncertainty. Compare full authorized context with reduced context using the same model and decision tasks. Preserve a means to retrieve supporting evidence; do not silently discard anomalies or allow an LLM-generated summary to establish facts.
- Deterministic-first processing: use verified predicates and numerical/graph operations for tasks they can solve, with model calls reserved for unresolved semantic or diagnostic questions. Escalate when evidence is incomplete or conflicting. No model output confers execution authority.

The research novelty candidate is the composition of verified information reduction, incremental computation and uncertainty-aware agent escalation under a common service-equivalence criterion, rather than any standard compression or graph algorithm individually.

#### 7.5.3 Quantitative objectives and first experiment

For the same authorized observation trace and incident tasks, let B be transmitted bytes, C consumed CPU-seconds, T_in and T_out model input and output tokens, M number of model calls, E electrical energy in a declared measurement boundary, and D detection/decision latency. For positive baselines define eta_X = 1 - X_candidate / X_baseline separately for each resource X. Tokens and bytes are not interchangeable with joules. Remote-model energy is unknown unless separately measured or supported by provider data; report token and request counts without fabricating electricity estimates.

First experiment: a Rust-only local laboratory replay of versioned synthetic management-plane telemetry and labeled incidents. Compare (A) a conventional lossless reference pipeline with standard compression, (B) an existing column-oriented reference where applicable, (C) a RustedDuck-based candidate with incremental computation, and (D) the same candidate with selective agent escalation if model access is available within the evaluation budget. Keep workload, incident labels, policy, source data, error handling and service requirements constant. Where equivalent implementation or model access cannot be established, report only the supported comparisons. No paid cloud or production access is necessary for the initial deterministic experiment.

Record bytes before/after encoding, ingestion and query throughput, CPU time, memory, p95/p99 decision latency, missed critical incidents, false alarms, action-set disagreements, reproducibility, and energy only where physically measurable. Report all outcomes, including negative results. The deterministic phase must preserve exact replay outputs and declared critical predicates; the agent phase must separately measure evidence fidelity, diagnosis quality and policy compliance. Compare model invocations under an equal model/version/configuration wherever possible. All action proposals remain in simulation; a verified authorization gate is mandatory for any later approved integration.

### 7.6 Federated operation and integration boundaries

A national domain retains its own raw state, authority, policy and operational constraints. Cross-domain summaries must be explicitly permitted, versioned and accompanied by provenance and uncertainty. No shared production database, customer-level identity linkage or common actuation interface is assumed. The first experiment remains single-domain; any later federated study requires separate tests for stale observations, unavailable domains, contradictory summaries and authority boundaries.

Candidate functional allocation: RustedDuck owns mathematical data, knowledge, dependency and reasoning-graph processing. Operator-owned interfaces retain model invocation, independent verification, authorization and execution responsibilities; their actual contracts remain to be established. The competition deliverable must be independent of proprietary internal agent-orchestration, verification and authority services, including indirect or hidden runtime dependencies. Existing compatible RustedDuck capabilities and branches must be inspected before writing new components. This allocation is a proposal, not a deployment.

**Next gate (TC-004.1):** audit public telemetry schemas and existing RustedDuck capabilities, then define a fixed synthetic replay and implement only the missing management-plane computation needed to establish an independently reproducible information-reduction result. The public data path is the first target; replacing an operational agent system is not the first experiment.

#### Additional references for Section 7

[21] Deutsche Telekom. AI agents for mobile network, 11 November 2025. https://www.telekom.com/en/newsroom/latest-updates/media-information/2025/11/deutsche-telekom-ai-agents-for-mobile-network

[22] Deutsche Telekom. AI Investor Day 2026, October 2026, MINDR platform slide, PDF p. 53; extracted description inspected, rendered-page retrieval unavailable. https://corporate-media.telekom.com/adobe/assets/urn%3Aaaid%3Aaem%3A7a80c5a4-783a-49ca-8728-1e7910e843e1/original/as/DTAG-AI_Investor_Day-2026_%20All-in-One.pdf?attachment=true#page=53

[23] RCR Wireless News. Deutsche Telekom expands agentic AI from RAN to network-wide automation, 21 October 2026. Secondary report of Investor Day target. https://rcrwireless.com/20261021/carriers/deutsche-telekom-ai-ran

[24] Deutsche Telekom. Cloud Automation and Orchestration based on the Kubernetes Operator Pattern, February 2026, executive summary, printed p. 2 (PDF p. 4). Text and rendered page inspected. https://www.telekom.com/resource/blob/1102562/4751becd7d636c4824ca874e94057383/dl-260223-whitepaper-cloud-automation-data.pdf

[25] Deutsche Telekom. Sparrow repository. https://github.com/telekom/sparrow

[26] OpenConfig. gNMI reference and implementation. https://www.openconfig.net/rpc/ and https://github.com/openconfig/gnmi

[27] OpenTelemetry. OTel-Arrow repository and project phases. https://github.com/open-telemetry/otel-arrow and https://github.com/open-telemetry/otel-arrow/blob/main/docs/project-phases.md

[28] Vector. Observability pipeline. https://github.com/vectordotdev/vector

[29] OpenTelemetry. Rust implementation. https://github.com/open-telemetry/opentelemetry-rust

### 7.7 Economic and intelligent network optimization — consolidated TC-004 research direction

Updated 16 December 2026. **Controlling architecture and disclosure boundary for TC-004.** This extension retains the evidence, safety and evaluation conditions in Sections 7.4–7.6. Primary research alignment: AI-Native & Resilient Networks; Energy-Adaptable Networks is complementary. The contribution is a standalone mathematical technology for the operator's existing infrastructure, not an entry consisting of our internal development platform. Final application remains subject to owner approval and organizer/IP review.

#### 7.7.1 Strategic and economic boundary

The research question is how to minimize necessary information processing, communication, inference and infrastructure expenditure while preserving service, security, availability and decision quality. Deutsche Telekom's April 2025 announcement [30] documents Google Cloud as its preferred partner for migration of key business areas and the One Data Ecosystem (ODE). It does not disclose the share of the entire network or enterprise estate hosted on Google Cloud. The RAN Guardian and MINDR evidence in Section 7.4.1 establishes application-level integration points, not a complete internal architecture. MINDR remains partially documented; no private workflow engine, agent topology or decision algorithm is inferred. Firestore is a document database, not a workflow engine. No evidence of MINDR using n8n is asserted; n8n remains a proposed external demonstration interface only.

| Existing component | Research intervention | Evidence boundary |
|---|---|---|
| BigQuery | Local preaggregation, exact incremental computation, event correlation, valid result reuse | Retain distributed historical analytics; no claim of competitive multi-terabyte throughput or replacement |
| Firestore | Avoid redundant reads, writes and state notifications where semantics permit | Preserve transactions, freshness, ordering, access policy and audit; actual workload unknown |
| Gemini / Vertex AI | Avoid unnecessary inference; select the least costly admissible computation | Existing routing, caching and batch options are required comparators |
| Cloud Run | Avoid unnecessary invocations and duplicated processing | Billing mode, capacity, latency and availability must be established |
| A2A | Task and context reuse; dependency-scoped updates | Preserve protocol, authorization, independence and task lifecycle |
| OCAS | Independently checked candidate changes and avoidance of redundant work | Operator remains responsible for authorization and execution |
| Telemetry / knowledge | Mathematical representations, incremental graph and analytical computation | Preserve required observables, provenance and critical events |
| T-CaaS orchestration | Investigate implementation and mathematical efficiency under Section 14 | No production replacement decision or measured energy advantage |

Distinguish license/subscription payments, metered cloud consumption, physical infrastructure and energy, and integration/operations/maintenance. Avoid double-counting energy included in cloud tariffs. BigQuery has metered and capacity-based models, and cache hits can already avoid query charges [31]. Reduced processing under reserved capacity is not automatically an invoice reduction. Include commitments, minimum charges, migration, operational risk, redundancy, verification and additional local capacity; contractual rates and actual demand distributions remain unknown. Technological independence means demonstrable portability and reduced mandatory dependence, not automatic removal of existing partners.

#### 7.7.2 Computational routing before model inference

Existing model selection, context caching and batch inference are not novel [32–35]. Investigate whether a mathematical data and decision layer can determine that a task needs no model invocation, or reduce its necessary input and escalation cost before existing model routing is applied.

| Class | Admissible processing |
|---|---|
| L0 | Reuse a still-valid result for the same task-relevant state and policy |
| L1 | Deterministic rules, exact mathematical and database operations |
| L2 | Statistical anomaly detection and graph analysis, with calibrated uncertainty |
| L3 | Small specialized model |
| L4 | More capable reasoning model |
| L5 | Independently justified model-based checks where necessary |
| L6 | Human review or approval where policy or uncertainty requires it |

These classes describe processing options, not a compulsory sequential ladder, a new product or a disclosed internal routing implementation. Choose the lowest total expected cost among candidates satisfying declared quality, risk, deadline, authorization and service constraints:

    m*(x) = argmin over admissible m of C_total(m,x)
    Q(m,x) >= Q_min; R(m,x) <= R_max; L(m,x) <= L_max.

Q and R for probabilistic outputs must be calibrated against representative labeled tasks with uncertainty; a predicted quality threshold is not a safety certificate. Unknown evidence requires abstention, refinement or authorized escalation. Mandatory independent verification is not optional merely because it costs resources.

Illustrative arithmetic only: of 1,000,000 tasks, suppose 600,000 require no LLM, 300,000 use a small model costing one tenth of a large model, and 100,000 use the large model. With normalized large-model cost 1, baseline LLM spend is 1,000,000 units and candidate spend is 130,000 units, a reduction of 87% in the LLM-only component. Equal quality is assumed, not observed. Routing, local compute, independent verification, escalation and integration costs are excluded. No Telekom volume, tariff or saving is implied.

#### 7.7.3 A2A — avoid redundant communication and execution

A2A already specifies task, message, context and artifact semantics [36]. The contribution is not another wire protocol. Investigate reuse of identical authorized tasks and results, references to previously available context, and dependency-local invalidation. An identical prompt is not sufficient evidence of task equivalence: include task semantics, snapshot, policy, permissions, model configuration where relevant, and required freshness. Do not merge independent evidence or repeated requests required for fault tolerance.

Let G=(V,E) be a dependency graph of computations. After an input change, let A be the conservative affected set, including downstream nodes and changes to dependencies themselves. For the same required outputs:

    C_full = sum over v in V of C_v
    C_incremental = C_validation + C_invalidation + C_reuse + sum over v in A of C'_v.

Benefit exists only if measured incremental cost is smaller than the competent full or existing incremental baseline. Include transferred bytes, retries, cache access and protocol overhead. Non-idempotent effects must not be replayed as cached results or deduplicated without their own effect identity and contract. The public deliverable shall use a documented, independently approved interoperability boundary; no internal agent platform is needed.

#### 7.7.4 OCAS — mathematically checked proposed state transitions

The operator's documented OCAS architecture [24] remains responsible for authorized execution. Investigate mathematical prechecks and explicit evidence before decisions reach the operator's admission boundary. For a state transformation T_a and permitted set S, each admitted pre-state and all relevant reachable intermediate and failure states must satisfy required safety invariants. A terminal-state check is insufficient in a concurrent distributed system. Verify snapshot/policy freshness, expected pre-state, capacity, dependency consistency and execution outcomes; reject unknown or stale evidence. Mathematical admissibility is distinct from authorization, authenticity and actual execution success. No production control, security certification or proprietary verification/authority service is part of the entry.

#### 7.7.5 Knowledge graph and telemetry — reuse the existing database

The Knowledge Graph is an existing RustedDuck capability, not a separate database or a new product to develop for the challenge. Source-level inspection has confirmed native relational graph loading, versioned knowledge dependencies, incremental impact tracking, knowledge views and expression-graph evaluation with reuse of structurally identical computations. These observations establish implementation presence, not native execution results, semantic completeness, correctness of all knowledge, or telecom-scale performance. Version freshness alone does not establish truth; declared dependencies must be complete for the intended impact analysis. Do not publish private source, module internals, algorithms or research artifacts as part of this description.

Represent approved network entities, service dependencies, telemetry, diagnosis evidence, actions and verified outcomes within this existing database-centered model. Reuse its mathematical representations and incremental query/graph capabilities rather than introduce another graph store, codec, solver, cache or reasoning engine. Only telecom-specific schemas, adapters and genuinely missing contracts may be added after a semantic review of existing implementations and branches. The operator's internal topology and data contracts remain unknown. Retain the exact decision-preservation and audit obligations in Section 7.5, with strong compressed and incremental baselines.

#### 7.7.6 Binding competition architecture, independence and IP protection

RustedDuck is the central standalone mathematical data and computation technology. Existing operator systems remain the authoritative sources of operational state, model access, policy, independent approval, authorization, actuation and confirmed outcomes. An approved external interoperability adapter or demonstration interface may be considered where needed; it must not require the internal development platform. Public mathematical contracts and standard references may describe functional requirements, but do not disclose the mechanism of proprietary internal services.

**Excluded in full:** internal agent allocation/model-routing services, verification/gating services, authority services and their proprietary orchestration platform. They must not be submitted, integrated, embedded, invoked as hidden runtime components, or required for operation of the competition demonstrator. The exclusion also applies to transitive runtime dependencies. Do not replace these excluded systems with duplicated proprietary implementations merely to circumvent the boundary. Model routing, independent mathematical checking and authorization are research requirements, not permission to expose internal components. Any needed operator-side implementation or independently scoped public adapter requires explicit approval before development.

Do not expose unpublished mathematical kernels, private repositories, internal architecture details, source code, confidential telemetry or credentials. Public documentation must identify only approved competition-facing technology and generic functional boundaries; no claim that organizer IP terms or closed-source demonstration conditions have been accepted. A source/dependency and disclosure review is mandatory before any demo or submission. Historical public documents remain subject to separate reconciliation; this section supersedes conflicting functional assignments in earlier TC-004 descriptions.

#### 7.7.7 Historical precedent and next evidence gate

The 2026 Stanford contribution and related later Memento publication [37–38] motivate reuse of known observations and rigorous full-path break-even evaluation. They do not prove that our broader research scope is superior. Existing deterministic and probabilistic processing, semantic caching, incremental graphs, standard compression and independent checks must be included as applicable strong baselines.

Working scientific theme: Minimum Necessary Computation for Autonomous Telecom Networks. First establish a bounded management-plane replay on the existing database, compare complete cost and service outcomes, then evaluate the marginal effect of optional standard model and interoperability interfaces only when approved. Measure exact decision agreement where required, critical incident recall, false alarms, action safety, invalidation and recovery, total CPU/memory/bytes, model calls/tokens, p95/p99 latency, actual monetary accounting and measured energy where available. No further concept-only claims of performance, production deployment or new CI in this extension. No native telecom-scale experiment or dependency-free demonstrator has yet been validated.

#### Additional references for Section 7.7

[30] Deutsche Telekom. Deepens Strategic Partnership with Google Cloud, April 2025. https://www.telekom.com/en/newsroom/latest-updates/media-information/2025/4/deutsche-telekom-deepens-strategic-partnership-with-google-cloud

[31] Google Cloud. BigQuery pricing. https://cloud.google.com/bigquery/pricing

[32] Google Cloud. Context caching overview. https://docs.cloud.google.com/gemini/platform/models/capabilities/context-caching

[33] Google Cloud. Batch inference with Gemini. https://docs.cloud.google.com/gemini/platform/models/consumption-options/batch-inference

[34] RouteLLM. https://github.com/lm-sys/RouteLLM

[35] Chen et al. FrugalGPT: How to Use Large Language Models While Reducing Cost and Improving Performance. https://arxiv.org/abs/2305.05176

[36] A2A Protocol specification. https://a2a-protocol.org/latest/specification/

[37] T Challenge. Stanford winner interview, May 2026. https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/

[38] Lee et al. Memento: Communicating Sensor Observations Through Shared Memory, October 2026, later related publication; original competition submission unavailable. https://arxiv.org/abs/2610.19227

## 8. Physical energy and resource consumption

Energy is consumed by radio equipment, active optical and packet equipment, core hosting, power conversion, site environmental systems and supporting operations. The exact allocation of total electrical demand depends on measurement scope. Network growth, replacement of equipment, traffic patterns and energy-aware state changes can influence different components differently.

The February 2026 operator report on Full-Stack Energy Efficiency [14] documents cross-layer energy-management work in the 5G core and reports reductions of up to 65% under its evaluated conditions, including early live testing. The maximum is not a fleet-average reduction or a result for the fixed, transport and mobile access domains combined. The operator's CR report for 2025 [15] also defines a medium-term energy-stability objective relative to 2023, excluding T-Mobile US. The corporate energy boundary differs from a study of electrical input to the network.

For an explicitly bounded set of physical resources with non-overlapping meters, electrical input is

    E_B[t0,t1] = integral from t0 to t1 of P_B(t) dt.

Here P is measured in W and E in J (or Wh after unit conversion). The equation is an accounting definition, not an operator power model. Include cooling and power conversion only if they are not already represented in the metered electrical input. A workload-attributed value and a facility reading cannot be added if the former is already included in the latter.

Capacity, electrical power, traffic, storage, computation and service quality are separate observables. A traffic reduction can leave fixed electrical demand unchanged. A change in the physical state of equipment can affect future readiness or service quality. Any later quantitative study must identify the actual equipment state, transition horizon, relevant measurements, baseline, uncertainty and service constraints.

## 9. Resilience, security and privacy

Physical resilience concerns the ability to sustain or restore service when components, links, power or external dependencies fail. Logical redundancy, diverse routing, backup power and recovery mechanisms are not equivalent properties. Redundancy must be considered relative to the defined failure domain; two logical links can share a physical dependency.

Security is a cross-layer property. Subscriber and service identities, authentication, encrypted communication, configuration authority, access to management information and software supply chains have distinct trust boundaries. HTC explicitly identifies hardened infrastructure and zero-trust principles [10]. The September 2026 Telekom–Cloudflare announcement [16] describes cooperation on resilient interconnection and security services, including post-quantum protection as a direction. It does not establish universal PQC deployment across the Telekom network.

Data protection concerns the lawful purpose, collection, use, disclosure and retention of information relating to individuals. The network's management data and user data may have different sensitivities, and metadata can also be sensitive. A public system model must not assume access to actual subscriber identifiers, traffic payloads or internal security policies. Cryptographic integrity does not prove a sensor's physical measurement correct; a physically feasible command does not confer authority to execute it.

This section is descriptive. It contains neither an assessment of existing vulnerabilities nor a security certification or new protection mechanism.

## 10. Scientific representation of the overall system

The network can be represented as a time-dependent, multi-layer cyber-physical system. The following is an analytical abstraction, not a fitted model or proposed replacement architecture.

Let V_P represent physical resources and E_P their physical relationships; V_L and E_L represent logical functions and dependencies; and S represent services. A time-dependent mapping H(t) describes the hosting and connection relationships between logical functions and physical resources. This mapping may change when functions are relocated, resources are reprovisioned or service routes change. A separate authority relation determines which controller may observe or modify a resource under applicable policy.

The system state x(t) includes only the physical and logical variables relevant to a specified research question. Observations y(t) are partial and may be delayed or noisy. Applied actions u(t) and disturbances w(t) influence state evolution. An abstract relationship x(t+dt)=F(x(t),u(t),w(t)) is a descriptive notation; the transition law, units, sampling resolution and calibration have not been established. A service outcome is a function of its relevant dependencies and external boundary conditions, not of a single device status.

The eight scientific perspectives can now be located without selecting separate interventions:

| Perspective | Object in the operator system |
|---|---|
| Physics | Signals, power, physical resource states and environment |
| Information theory | Representation, transfer, reliability and useful observation |
| Network engineering | Connectivity, protocol functions, capacity and service dependencies |
| System dynamics | State evolution, delays, disturbances and feedback |
| Security | Trust, authority, confidentiality, integrity and resilience |
| Computer science | Execution, storage, distributed state and interfaces |
| Artificial intelligence | Inference, prediction, interpretation and decision support |
| Economics | Service delivery, operating cost, capacity investment and adoption |

These are complementary descriptions of the same network. A reduction in one component's cost is not in itself a complete system improvement.

### 10.1 Two illustrative service paths

A fixed broadband service can be represented by customer termination, optical or copper access, subscriber gateway, aggregation/backbone and destination service. A mobile data service can be represented by user device, radio access, site/transport connectivity, mobile core forwarding and destination service. Each path is supported by control, management, electricity and security relationships. These are conceptual paths, not verified packet traces. They must not be used to calculate latency or energy without actual path data.

### 10.2 Service assurance across layers

A useful operational investigation follows a delivered service, rather than one arbitrary database or host. For example, an observed loss of throughput could originate in access capacity, transport congestion, a network function or an external destination. It is not uniquely attributable from the service symptom alone. Conversely, an apparent resource fault may not affect the service if redundancy operates correctly. The network's observability must be assessed against the causal question, not assumed complete.

## 11. Current network versus future generation

The observed system is a coexistence of fixed access, mobile generations, packet and optical transport, core platforms and evolving management software. 5G is a relevant deployed technology, but it is not synonymous with the Telekom network. Its core architecture is a useful reference for the mobile domain; fixed access, transport and operational systems remain relevant independently.

The joint 6G Innovation Hub announcement of 28 February 2026 [13] identifies AI-native/autonomous operation, secure sensing/positioning and convergence with computing. It also describes meaning-aware information transfer and intent as future capabilities. These are strategic research objectives, not a description of a commercial 6G production network. The December network-day announcement [3] likewise distinguishes existing infrastructure from future AI and 6G development.

No generation-specific candidate is selected by this system study. The operator-wide system model should remain valid for coexistence and migration, while technology-specific studies must declare their particular architecture and release.

## 12. Public evidence inventory and remaining unknowns

| Subject | Public evidence available | What cannot be inferred |
|---|---|---|
| Service scale | Interim financial and operational indicators [1,2] | Active concurrent traffic or number of physical components |
| Fixed access | Wholesale architecture, Access 4.0 introduction [4,5] | Current equipment inventory, access migration coverage and real routes |
| Mobile and transport | Aggregate modernization and connectivity data [6,7] | Complete geographic topology, actual paths, failure-domain independence |
| Backbone | Wholesale AS3320 description [8] | Complete group routing policy, utilization, live configuration |
| Core/cloud | HTC architecture, workload examples and dated scope [10] | All clusters, current runtime versions, actual placement and service dependencies |
| Operations and AI | RAN Guardian/MINDR announcements [11] | Data schemas, full deployed functionality, internal action and permission policies |
| Energy | FSEE and CR reporting [14,15] | Whole-network action-level electrical traces, synchronized device-level measurements |
| Security | Public design principles and partnerships [10,16] | Complete current crypto inventory, policy enforcement or security assurance |
| International network | Group and T-Mobile announcements [12,13,17] | Common production backend or uniform national architecture |

Public sources support a functional description and dated aggregate parameters. They do not provide the full joined datasets necessary to reconstruct the operator's current network state. The missing topology, service mappings and telemetry cannot be replaced with invented numbers. External datasets may later be used to test a bounded scientific method, but cannot be joined into a factual Telekom network merely because their column names are similar.

A subsequent study should maintain a source-to-claim register and, with approved access, verify only the parameters necessary for its selected scientific question. This is a requirement for validation, not a request for broad internal network access.

## 13. Discussion and conclusion

The principal finding of this descriptive study is architectural: the publicly documented Telekom network is a heterogeneous, interconnected system of service-specific functions, physical infrastructure and increasingly common management and cloud platforms. There is substantial existing work on cloud-native core migration, autonomous operations, resource efficiency and future network design. A generic cloud, database or agent system cannot be assumed to provide a missing capability merely because these initiatives exist.

The distinction between vertical dependency (service down to hardware) and horizontal dependency (across network domains) gives a shared basis for later scientific investigation. It prevents confusing logical changes with measured physical outcomes or treating a single generation of wireless technology as the complete operator system.

The study deliberately does not choose a product integration point, research hypothesis, energy intervention, cryptographic mechanism or implementation. The subsequent competition research may use this document as an independent system reference. The established scientific manuscript and previous concept remain unchanged.

## References

All sources below were retrieved through public web access on 16 December 2026. Dates refer to publication or reporting intervals as specified, not to independent measurements by this study.

[1] Deutsche Telekom. Interim Report 9M 2026, Germany, customer development table and operations. https://report.telekom.com/interim-report-q3-2026/management-report/development-of-business-in-the-operating-segments/germany.html

[2] Deutsche Telekom. Interim Report 9M 2026, Highlights, as of 30 September 2026. https://report.telekom.com/interim-report-q3-2026/to-our-shareholders/highlights.html

[3] Deutsche Telekom. Telekom stemmt zwei Drittel des Glasfaserausbaus in Deutschland, December 2026, network-day announcement. https://www.telekom.com/de/newsroom/aktuelles/medieninformationen/2026/12/telekom-stemmt-zwei-drittel-des-glasfaserausbaus-in-deutschland

[4] T Wholesale. Fiber Broadband product brochure, 2025 file, p. 1, access and handover architecture. Original PDF and rendered page inspected. https://wholesale.telekom.com/fileadmin/user_upload/images/german-connectivity/solutions/access-and-communication-services/fiber-broadband/T-Wholesale_Fiber-Broadband_DINA4_150425.pdf

[5] Deutsche Telekom. Deutsche Telekom's Access 4.0 platform goes live, January 2021. Historical deployment source. https://www.telekom.com/en/newsroom/latest-updates/media-information/2021/1/deutsche-telekoms-access-4-0-platform-goes-live

[6] Deutsche Telekom. Vom Standort bis ins Backbone: So modernisiert die Telekom ihr Mobilfunknetz, 10 December 2026 (article publication date; URL path differs). https://www.telekom.com/de/newsroom/aktuelles/news/2026/09/vom-standort-bis-ins-backbone-so-modernisiert-die-telekom-ihr-m

[7] Deutsche Telekom. Annual Report 2025, Investments. https://report.telekom.com/annual-report-2025/management-report/group-strategy/investments.html

[8] T Wholesale. IP Transit in Germany & Europe, AS3320 service description, undated current product page. https://wholesale.telekom.com/global-connectivity/our-solutions/ip-connectivity/ip-transit

[9] 3GPP. TS 23.501, System architecture for the 5G System. Specification register; generic standard roles used for reference, not a release-specific conformance assessment. https://portal.3gpp.org/desktopmodules/Specifications/SpecificationDetails.aspx?specificationId=3144

[10] Analysys Mason (commissioned by Deutsche Telekom and participating suppliers). Deutsche Telekom's Horizontal TelCo Cloud (HTC) establishes a new industry blueprint for telco clouds, February 2026, especially sections 2–5, printed pp. 9–12. Extracted PDF text inspected; rendering unavailable. https://www.telekom.com/resource/blob/1102560/7ff4f1b7233200f4e60cc16e8407d906/dl-260223-whitepaper-htc-feb2026-data.pdf

[11] Deutsche Telekom and Google Cloud. Deutsche Telekom and Google Cloud Collaborate for Superior Network Experience with Agentic AI, 25 February 2026. https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/mindr-ai-agents-in-telekom-network

[12] T-Mobile US. T-Mobile Adds New AI-Powered Intelligence and Resilience to Make Its 5G Network Even Stronger, 24 September 2026. https://www.t-mobile.com/news/network/t-mobile-ai-and-resilience-make-5g-network-stronger

[13] Deutsche Telekom and T-Mobile US. T-Mobile and Deutsche Telekom Launch Joint 6G Innovation Hub to Advance AI-Native Networks, 28 February 2026. https://www.telekom.com/en/newsroom/latest-updates/media-information/2026/2/6g-innovation-hub-to-advance-ai-native-networks

[14] Deutsche Telekom. Pionierarbeit der Telekom: Bis zu 65 Prozent Energieersparnis im 5G-Kernnetz, 23 February 2026. Operator report; no independent energy measurements by this study. https://www.telekom.com/de/newsroom/aktuelles/medieninformationen/2026/02/65-prozent-energieersparnis-im-5g-kernnetz

[15] Deutsche Telekom. CR Report 2025, Energy. https://report.telekom.com/cr-report/2025/environment/energy.html

[16] Deutsche Telekom. Cloudflare und Deutsche Telekom engagieren sich für ein sicheres und resilientes Internet, 29 September 2026. https://www.telekom.com/de/newsroom/aktuelles/medieninformationen/2026/09/cloudflare-und-deutsche-telekom-engagieren-sich-fuer-ein-sichere

[17] Deutsche Telekom. Company Profile, 26 February 2026. https://www.telekom.com/en/about-us/company-profile

Related project work: SCIENTIFIC-FOUNDATION.md, OPERATOR-STRATEGY.md, REQUIREMENTS.md. These remain separate from this operator system study. No code, experiments, external communication or submission performed.


## 14. Research extension: energy-efficient Kubernetes (TC-003.1)

Added 16 December 2026. **Status: selected first research candidate for Energy-Adaptable Networks; compatibility and efficiency hypotheses remain untested.** Sections 1–13 retain their original scope as a descriptive public-source system study. This extension identifies a concrete intervention at the T-CaaS orchestration layer described in Section 6, without asserting a decision by Deutsche Telekom to deploy it.

### 14.1 Research opportunity: reduce the infrastructure's own computational overhead

Upstream Kubernetes is predominantly implemented in Go [18]. It is already an efficient compiled system; the use of Rust does not by itself establish an improvement. However, the availability of a native Rust reimplementation makes it possible to investigate an implementation-level efficiency intervention before optimizing workload placement or introducing autonomous AI decisions.

The research question is whether an alternative Kubernetes implementation can deliver equivalent orchestration behavior and service quality using fewer CPU-seconds, less memory and less electrical energy. Rust avoids a tracing garbage collector for ordinary Rust-owned allocations. Potential gains may also arise from implementation-specific allocation patterns, serialization, reconciliation, scheduling and concurrency behavior; these effects must be measured, not attributed to the programming language alone.

This is an opportunity to reduce the overhead of the underlying infrastructure, complementary to the cross-layer energy-management work already documented by Deutsche Telekom [14]. The intervention does not replace the physical RAN, transport network, mobile core network functions or other service workloads.

### 14.2 Primary candidate: Rūsternetes

Rūsternetes [19] is a ground-up Kubernetes reimplementation in Rust. Its upstream README inspected on 16 December 2026 (README Git blob: 4d9d25f4443faa25b988f03ca8d92827d7d30590) reports:

| Property | Upstream-reported state |
|---|---|
| Implementation | Native Rust API server, scheduler, controller manager, kubelet and kube-proxy |
| Scale of implementation | More than 216,000 lines of Rust across 10 crates |
| Controllers | 31 |
| Project tests | More than 3,100 |
| Kubernetes conformance | 462/462 (100%) of Kubernetes v1.37.2 designated conformance specifications; zero failures/skips reported |
| Conformance environment | Two-node CRI-O + etcd cluster; CNCF Hydrophone v0.8.0 and upstream conformance image |
| Storage | Pluggable storage; etcd available; alternative SQLite/Redis-based deployment modes |
| Deployment | Separate components or single-process all-in-one mode |
| License | Apache-2.0 |

The 100% figure applies to the reported conformance suite only. It is not proof of complete feature parity, certified distribution status, equivalent security, high availability, production maturity, or interoperability with Deutsche Telekom's vendor-specific CNFs and automation. The upstream README explicitly documents functional restrictions in its all-in-one CRI-O mode. No independent reproduction, CPU benchmark or energy benchmark has been performed by this study.

Rūsternetes is selected as the first candidate for comparative research rather than a new Kubernetes port from scratch. Its source is an existing third-party contribution; adopting it alone is not claimed as our scientific novelty.

### 14.3 Placement in the documented Telekom architecture

The publicly reported HTC architecture uses managed Kubernetes fleets in T-CaaS [10]. An alternative orchestration implementation would be evaluated at that layer, retaining the workload-facing Kubernetes interfaces where verified.

The February 2026 HTC report's approximately 200,000 virtual CPUs provide context for the scale of the hosting platform, not the number of physical hosts or CPU cores occupied by orchestration. It is not valid to multiply that figure by a hypothetical per-server saving.

Before any operator deployment could be considered, the candidate must be checked against the actual required Kubernetes release, Flux CD/GitOps, Cluster API, custom resource definitions, admission webhooks, RBAC, network policies, storage/network plugins, container runtime interfaces, high-availability and failure-recovery requirements, and CNF-specific resource constraints such as CPU pinning, NUMA, huge pages and SR-IOV where applicable. These are engineering validation requirements, not claims about the exact deployed inventory. Relevant public reference: Das Schiff [20].

### 14.4 Mathematical definition of the efficiency objective

Let B be a fixed non-overlapping physical measurement boundary covering the hosts required for the compared orchestration deployment. Let N be the number of successfully completed, semantically equivalent operations during a measurement interval [0,T], including an identical workload and service-quality requirement.

For implementation i in {Go baseline, Rust candidate}:

    C_i = sum over included processes of (user CPU time + system CPU time), in CPU-seconds
    E_i = integral from 0 to T of P_i(t) dt, in joules
    c_i = C_i / N_i, in CPU-seconds per successful operation
    e_i = E_i / N_i, in joules per successful operation
    eta_CPU = 1 - c_Rust / c_Go
    eta_E = 1 - e_Rust / e_Go

Here P_i(t) is the electrical input power of the declared measurement boundary. Report raw total energy and, separately, any idle-baseline-adjusted estimate with its measurement method. CPU time is not wall-clock time, and neither CPU time nor utilization alone is a direct energy measurement.

A positive eta_CPU or eta_E indicates a reduction for the specified experimental scenario; negative values indicate regression. The ratios require positive baselines and successfully completed equivalent operations. For steady-state tests without discrete operations, use equal observation duration and delivered service volume, and report watts and joules per service unit.

The candidate is acceptable only if all required functionality, security and availability checks pass and declared service constraints are satisfied. Faster execution accompanied by dropped events, failed requests, weaker durability, missing replicas or higher tail latency is not an equivalent result.

### 14.5 Reproducible experimental protocol

1. Pin both upstream source revisions, release versions, compiler/build settings, operating system, CPU topology, power policy and configuration. Use optimized builds and document all dependencies.
2. First reproduce Kubernetes conformance for the candidate and establish version-aligned reference behavior. Preserve raw test reports and explicitly list unsupported features.
3. Compare equivalent distributed deployments with the same node count, etcd durability/replication settings, container runtime, networking, resource limits and workload placement where supported. If equivalence cannot be achieved, report the mismatch and do not claim a controlled implementation-only comparison. Treat the single-binary/alternative-storage mode as a separate architectural experiment.
4. Measure idle steady state, API CRUD/watch load, deployment reconciliation, scheduling under contention, scaling/rolling updates, and controlled node/component failure and recovery. Use synthetic, reproducible, non-confidential workloads; add representative telecommunications workload constraints separately.
5. Collect orchestration and system-wide CPU-seconds, CPU instructions/cycles, resident and cgroup memory, allocation or GC diagnostics where available, operation throughput, error rate, p50/p95/p99 latency, recovery time and electrical energy. Use calibrated host power measurement where available; CPU/package energy counters may be reported separately with their narrower scope.
6. Use identical input traces, warm-up, repeated paired runs and randomized run order. Report sample sizes, variability, confidence intervals, raw measurements and any environmental limitations. Test load levels separately rather than extrapolating one benchmark to the entire fleet.
7. Apply functional, service-quality, durability, security and resilience acceptance gates before drawing efficiency conclusions. Conduct tests in an isolated laboratory, not on a live operator network. No production migration is authorized or implied.

Initial scope: baseline versus unmodified upstream Rūsternetes, before adding our own scheduling or AI optimization. This isolates the implementation-level contribution and establishes whether further research is justified. No benchmarks have yet been executed.

### 14.6 Economic scaling and boundary conditions

For M independently metered, equivalent hosts, a measured average host-level power reduction delta_P (W) persisting for H operating hours yields:

    delta_E_kWh = M * delta_P * H / 1000
    delta_cost_EUR = delta_E_kWh * electricity_price_EUR_per_kWh

Illustrative sensitivity calculation only: M = 10,000, delta_P = 10 W, H = 8,760 h, electricity price = EUR 0.20/kWh gives 876,000 kWh (876 MWh) and EUR 175,200 per year. None of these inputs is a verified Telekom operating parameter or an observed Rūsternetes saving.

For an actual heterogeneous fleet, sum measured power reductions by host class, utilization and operating period. Do not equate released virtual CPU capacity to avoided electricity, or count freed capacity as cash savings without evidence that physical power states, equipment purchases or other costs change. Include migration, operational support and validation costs separately before making a net economic claim.

### 14.7 Decision and next research gate

The first concrete Energy-Adaptable Networks research candidate is the reduction of Kubernetes orchestration overhead in T-CaaS using a native Rust implementation. Rūsternetes is the baseline candidate for evaluation, not an approved production replacement.

The next gate is a reproducible version-matched CPU and energy comparison with service equivalence. If meaningful savings cannot be demonstrated, do not claim an energy benefit or proceed with a replacement on that basis. A later mathematically optimized scheduler or autonomous controller must be evaluated separately against the unmodified candidate and upstream Kubernetes so that savings can be attributed correctly.

**Evidence status:** third-party implementation and reported conformance documented; Telecom-specific compatibility, efficiency, economic benefit and scientific novelty OPEN. No code, benchmark results or proprietary implementation details are introduced by this extension.

### 14.8 AI-assisted software re-engineering as an efficiency discipline

The broader research thesis is that AI-assisted software engineering changes the economic role of software implementation. Where a system's external behavior and service constraints can be specified and verified, source code is increasingly a replaceable realization of those requirements rather than an immutable technological asset. Software generation, translation and refactoring become intermediate activities in a continuous optimization process. This is a research perspective, not a claim that software engineering, verification, maintenance or deployment has become costless.

Consequently, the optimization boundary should include the programming language, execution model, algorithms, data structures, mathematical representations and state-transition mechanisms of the infrastructure itself, rather than only the workloads running on it. Historical implementation choices need not be treated as permanent constraints. A move from Go to Rust is one candidate transformation, not the final objective. The relevant objective is equivalent or improved service delivery with lower total resource expenditure.

Rūsternetes provides a concrete starting point because a third-party native Rust reimplementation already exists. The proposed scientific contribution goes beyond language substitution: AI-assisted identification, mathematical transformation and independent verification of computationally expensive orchestration mechanisms. Profiling and equivalence testing, rather than the apparent simplicity of generated code, determine whether a transformation is retained.

### 14.9 Mathematical compression and computational optimization of orchestration

The following are candidate research directions, not findings about existing deficiencies in Rūsternetes. A source-code and runtime-profile audit must first establish whether the respective computations are present, costly and not already optimized.

| Research target | Candidate mathematical transformation | Required preservation condition |
|---|---|---|
| Scheduling predicates and resource eligibility | Bitset/set-algebra filtering; indexed or incremental constraint evaluation | Identical admissible node set for the same scheduling snapshot |
| Scheduling optimization | Sparse graph formulations, constrained matching or minimum-cost flow for applicable subproblems | Hard placement constraints; declared objective and solution-quality guarantees |
| Controller reconciliation | Dependency graphs, incremental computation and change-local recomputation | Equivalent desired-state convergence, externally observable events and recovery behavior |
| Repeated state representations | Dictionary encoding, structural sharing, sparse representations and exact delta encoding | Lossless reconstruction of required state and API semantics |
| Event and watch processing | Shared intermediate computation and dependency-aware dispatch | Ordering, revision, delivery, authorization and watch semantics required by clients |
| Repeated numerical operations | Algebraic factorization, fused operations, vectorization and incremental sufficient statistics where valid | Equivalent numerical results, or a formally specified and verified error bound for non-critical analytics |

A compact internal representation q = C(x) of orchestration state x is only admissible for an exact behavioral optimization if the information it removes is irrelevant to all required behavior. For a state transition F, an optimized transition G must satisfy, on the declared reachable domain and admissible inputs a,

    C(F(x,a)) = G(C(x),a).

For every required observable O there must also exist an observable O_hat on the compressed representation such that

    O(x) = O_hat(C(x)).

The equations express a candidate behavioral abstraction criterion, not a proved property of Kubernetes or Rūsternetes. For nondeterministic and distributed execution, the corresponding conditions must account for permitted execution traces, concurrency, failures and liveness rather than only a deterministic single-step model. If the original state must be reconstructed, an appropriate decoder D must additionally satisfy D(C(x)) = x on that domain. No approximation may silently remove authorization, security, durability, audit or service-critical information.

For a fixed workload trace W, compare three separately identified implementations:

- K0: upstream Go Kubernetes.
- K1: unmodified upstream Rūsternetes.
- K2: Rūsternetes with individually verified mathematical optimizations.

Let E_i(W) be the total measured electrical energy for implementation Ki delivering the same required service. For positive baselines define

    eta_language_and_implementation = 1 - E_1(W) / E_0(W)
    eta_mathematical = 1 - E_2(W) / E_1(W)
    eta_total = 1 - E_2(W) / E_0(W)
              = 1 - (1 - eta_language_and_implementation) * (1 - eta_mathematical).

The first ratio measures the combined difference between the two upstream implementations, not the isolated causal effect of their languages. The second measures the incremental effect of our changes under controlled conditions. The total is multiplicative, not the sum of the two percentages. Apply the same decomposition to CPU time and other suitable positive resource metrics. Retain the service-equivalence and experimental gates specified in Sections 14.4–14.5.

AI-assisted development and verification also have resource costs. Over a declared evaluation horizon H, net energy benefit is the cumulative measured operational saving minus incremental development, model-inference, verification, migration and maintenance energy within the same accounting boundary. Report that boundary and uncertainty; do not assume that cheaper software generation automatically produces a positive lifecycle energy balance.

**Research hypothesis:** AI-assisted re-engineering combined with mathematically verified computational compression can reduce infrastructure overhead beyond a language-level reimplementation while preserving required network behavior. Rūsternetes is the first experimental vehicle. The proposed contribution is the reproducible optimization and verification method and any demonstrated gains, not ownership of the upstream Rust port. No specific optimization, compression ratio or energy saving has yet been established. A literature and implementation novelty audit remains necessary. Proprietary mathematical kernels are not disclosed here.

### Additional references

[18] Kubernetes project. Upstream Kubernetes source repository, predominantly Go. https://github.com/kubernetes/kubernetes

[19] Rūsternetes. Upstream repository and README, inspected 16 December 2026. README Git blob 4d9d25f4443faa25b988f03ca8d92827d7d30590. Upstream-reported features and conformance; not independently replicated. https://github.com/calfonso/rusternetes — https://github.com/calfonso/rusternetes/blob/main/README.md

[20] Deutsche Telekom. Das Schiff, public container platform project. https://github.com/telekom/das-schiff
