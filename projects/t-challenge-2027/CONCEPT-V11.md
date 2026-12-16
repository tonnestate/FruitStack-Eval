# Concept V11 — RustedDuck as the central mathematical data and execution engine

Date: 2026-12-16. Public, non-confidential architecture specification.
Extends [V9: Certified Decision-Preserving Compression](CONCEPT-V9.md) and [V10: Integration Discipline](CONCEPT-V10.md). The reference problems and acceptance conditions in [V8](CONCEPT-V8.md) remain applicable. Where earlier concepts treat the database as an ancillary telemetry store, V11 supersedes that architectural choice.

## 1. Product and research positioning

RustedDuck is the proposed central technology of the competition demonstrator: a research-driven native Rust database and mathematical execution engine. The operator retains task coordination, intent handling, independent admission and controlled execution. No internal development platform participates in the competition runtime. The database is not merely where an external optimizer stores its input or output.

The intended research contribution is to reduce the amount of information that needs to be transmitted, stored, expanded and processed to obtain a valid decision. A database-centered design makes it possible to investigate the same mathematical representation across persistence, analytical processing, incremental changes and decision preparation, rather than repeatedly translating it between unrelated engines.

Competition working title: **RustedDuck — Certified Compressed Decision Execution for Energy-Aware AI and Networks**.

This is a product and research hypothesis, not a claim that the current database already implements the complete target or outperforms existing systems. The name is already used in this project; disclosure of any additional proprietary capability, code or novel mathematical result requires owner approval.

**Controlling correction (TC-004, 16 December 2026):** The standalone competition contribution is RustedDuck. Its existing Knowledge Graph and mathematical reasoning capabilities remain inside the database. Proprietary internal agent allocation, verification, authority and orchestration services are excluded in full, including embedded, indirect and transitive runtime dependencies. Operator-controlled interfaces retain model invocation, independent admission, authorization, actuation and confirmation. Any independently scoped external adapter requires explicit approval. Do not duplicate excluded services to bypass the boundary. No private source, internal architecture or unpublished methods may be disclosed. See [network study, section 7.7](TELEKOM-NETWORK-STUDY.md#77-economic-and-intelligent-network-optimization--consolidated-tc-004-research-direction). This correction supersedes earlier functional assignments without changing the historical reference evidence.

## 2. Architectural ownership

| Responsibility | Canonical owner | Boundary |
|---|---|---|
| Versioned telemetry, topology, capacity, policy and derived facts | RustedDuck | One authoritative logical snapshot; distinguish missing from zero |
| Data representation, encoding and exact query execution | RustedDuck | Reuse existing storage and execution facilities; no external duplicate codec |
| Mathematical reduction and compressed-domain computation | RustedDuck | Admit only operations whose semantics and applicability are verified |
| Incremental state processing and reuse | RustedDuck | Version-aware invalidation; no duplicate mathematical cache |
| Candidate computation and optimization | RustedDuck-centered execution | Integrate existing compatible solver capabilities; an optimization contract not yet supported is a documented gap, not an assumed SQL feature |
| Intent interpretation, task scheduling and model routing | Operator-controlled interface | Submit structured requests and receive bounded results; do not rebuild database internals |
| Independent verification and authorization | Operator-controlled verification and authority boundary | Validate original constraints and snapshot version independently of the candidate computation; retain necessary evidence |
| Simulated action execution | Controlled simulator adapter | Only authorized, current decisions; no real network access |
| AI assistance | Existing operator model interface, when justified | Receive task-relevant evidence; cannot declare mathematical validity or authorize actions |

One database as the mathematical source of truth does not mean every task must run as SQL, or that hardware actuation and authorization belong in a database transaction. Native Rust operators and narrow interfaces are acceptable if their integration, ownership and measurement boundary are explicit. Do not introduce another production database, mathematical engine or cache solely for the challenge.

## 3. Native data-to-decision execution contract

1. Ingest telemetry and topology into a consistent, versioned database snapshot.
2. Bind the service intent and fault policy to that snapshot.
3. Use supported mathematical representations and native operators to compute the required statistics, constraints and candidate decision evidence without unnecessary expansion.
4. Evaluate the candidate scheduling objective using an existing verified optimization path where supported. Preserve an explicit gap if minimum-cost or witness semantics are unavailable.
5. Produce a bounded decision packet containing the original snapshot/policy identifiers, proposed action, feasibility evidence, objective and bound status, and resource accounting.
6. Independently validate the original-domain action and authorize only after a freshness check. Return UNKNOWN, refinement request or rejection if required evidence is absent.
7. Record simulated outcome and the observed update. Reuse unchanged mathematical artifacts only when validity is established.

The design avoids a mandatory export of all telemetry into a second process for mathematical work. Any unavoidable export, serialization, conversion, materialization, reconstruction, additional copy or RPC is measured. A decision packet is not automatically a proof or a lossless reconstruction of the source data. Keep evidence accessible to the independent checker; compressing away evidence and then verifying against the same unvalidated summary is unacceptable.

## 4. Mathematical capability priorities

The central database is intended to provide a common execution environment for these research capabilities. These are standard descriptions of capability families, not publication of the implementation, private algorithms or unpublished proofs.

| Family | Role in the integrated target | Admission requirement |
|---|---|---|
| Structural and functional data representation | Retain mathematical structure in telemetry instead of repeatedly expanding it | Exactness or declared error envelope, plus decision-level validation |
| Direct compressed-domain aggregation and predicate processing | Reduce data movement and work before a decision | Original semantics, including missing values and arithmetic limits |
| Factorized relational and multidimensional computation | Avoid materializing intermediate combinations when unnecessary | Correct treatment of multiplicity, coupling and required outputs |
| Quotients and independent-coordinate reduction | Reduce the representation of relevant states or observations | Preserve the declared decision task and reconstruct required evidence |
| Incremental mathematical processing | Reuse verified work on unchanged state | Correct dependency and snapshot invalidation |
| Certified decision optimization | Produce feasible actions and quantitative quality bounds | Actual min-cost semantics, original-domain witness, independent checking |
| AI context selection | Deliver a smaller task-relevant evidence packet to a model if useful | Equal-information task tests, measured token and inference costs, safe handling of omitted facts |

A source review confirms the existence of candidate database-side mathematical representation, analytical processing, factorization and reuse facilities. It does not establish that all families above are supported for network decisions or that they have been successfully composed. A private capability inventory is required to map existing entry points, their supported types, caller contracts, test results and branch status. Do not expose source excerpts, private file paths or operator constructions in this public concept.

## 5. First integrated demonstrator

One synthetic telecom edge workload from the existing P0/P1 references, a versioned telemetry trace and a fixed service policy. The database-centered path must derive the necessary constraints and decision evidence, return an independently verified action and update it after a local observation change.

Start with an existing integrated database path and measure it before making modifications. Use only the smallest compatible compression and update mechanisms required by the task. Do not create a new scheduler, codec or database wrapper in parallel with existing functionality without a documented uncovered contract. If a necessary operation is unsupported, report the gap explicitly and reuse an independent exact reference for test purposes only. This reference is not a second production engine.

The first experiment does not require an AI model call. AI-assisted intent or context selection is added only after the deterministic path is correct and a measured bottleneck or quality requirement justifies it.

## 6. Fair database-centered benchmark

Use the identical logical input, decision task, service constraints, update sequence and original-domain verification across configurations. Compare:

- A competent conventional database-centered pipeline with typed column storage, appropriate compression, native SQL/analytics and a suitable conventional solver or update method where needed.
- The existing integrated RustedDuck path, unchanged, before any optimization for this competition.
- The same RustedDuck path after an individually justified integration or optimization, with its marginal benefit measured.
- An independently implemented exact small-instance oracle for correctness, not a runtime competitor unless it is an appropriate practical baseline.

DuckDB is a potential conventional analytical reference when its supported semantics match the task; select and freeze the strongest applicable baseline before tuning. Do not intentionally force an external baseline to materialize data if it can compute directly or incrementally. For every comparison report equivalent result quality, and account for solver and verification work irrespective of which process executes it.

| Metric | Measurement boundary |
|---|---|
| Input and transmitted bytes | Full protocol including metadata, dictionaries, certificates and refinement |
| Persistent footprint | Actual storage including relevant indexes, logs and metadata at the same retention/durability contract |
| Peak live memory | Whole decision process or process set, not just compressed payload |
| Latency and CPU | Ingest, representation, query, solver, reconstruction, verification, response and updates |
| Data movement | Copies, serialization and materialization attributable to the decision path |
| Update efficiency | Cold/warm, local/global changes, invalidation and fallback costs |
| Decision quality | Original-model feasibility, objective, bound and delivered service |
| Energy | Measured or calibrated for a stated boundary; no conversion from operation counts alone |
| AI cost (later) | Actual calls, input/output tokens, latency and available resource measurements at equivalent task quality |

Report database-native work separately for attribution, but select the candidate by end-to-end outcomes. A smaller database or intermediate result does not establish a faster or more energy-efficient controller. All V10 negative controls and stop rules apply.

## 7. Requirements and acceptance

| ID | Internal architectural requirement | Acceptance evidence |
|---|---|---|
| DB01 | RustedDuck is the central authoritative data and mathematical processing engine | Verified integrated execution trace |
| DB02 | Reuse before implementation, one canonical production owner per operation | Private semantic inventory, main and relevant branches reviewed |
| DB03 | No unnecessary external data materialization or duplicate mathematical pipelines | Measured data movement, allocations and execution boundaries |
| DB04 | Computation on admitted compressed representations preserves required semantics | Independent reference results and invalidation tests |
| DB05 | Candidate actions and claimed bounds independently checked | Original-model witness checks; unknown and rejected cases retained |
| DB06 | Combined performance benefit demonstrated rather than predicted | Paired end-to-end benchmarks against strong conventional and existing paths |
| DB07 | Database core remains independently commercially usable | Interface contract separates telecom policy/adapters from core implementation |
| DB08 | Existing IP and closed-source deployment remain under owner control | Disclosure review and organizer's written clarification before external submission |

No numeric performance target is invented. A smaller storage footprint does not excuse a slowdown on the agreed primary decision metric; any trade-off must be explicitly measured and approved. Negative outcomes are retained, and ineffective integration layers are removed or not admitted.

## 8. Commercial and competition relevance

The proposed offering is a database-centered mathematical processing engine with a telecom/AI decision demonstration, rather than a bespoke energy dashboard. A successful evaluation could support reuse across edge computing, AI orchestration and infrastructure analytics without transferring ownership of the core database. These are prospective applications, not confirmed customers, demonstrated savings or procurement commitments.

The external competition package would explain the use case, interface, reproducible synthetic inputs, cleared aggregate results and limitations. The database implementation, proprietary algorithms, private repositories and unpublished research are not deliverables. The public rules do not establish that this closed-source boundary has been accepted; obtain written clarification and owner approval before submission.

## 9. Next gate and status

Perform the private capability and integration audit, identify an existing runnable native database path, freeze a single P1 decision/update workload and measure an unmodified baseline before adding anything. Reuse and correct existing implementations; preserve independent verification without duplicating production math. No CI until explicitly authorized.

V11 records the user's database-centered architecture direction. The division of responsibilities, initial workload and benchmark design are proposed engineering decisions, not organizer requirements. Current source inspection is not compilation or runtime validation. No new Rust implementation, actual benchmark, external submission, proprietary source disclosure or licensing commitment was made in this revision.
