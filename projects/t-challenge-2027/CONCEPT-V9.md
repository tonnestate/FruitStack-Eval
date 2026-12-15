# Concept V9 — Certified Decision-Preserving Compression

Date: 2026-12-16. Public, non-confidential research direction. Read together with [V8](CONCEPT-V8.md), which remains the reference for the scheduling model, fixtures and acceptance protocol. This focused revision replaces the priority of further conventional scheduling refinement; it does not replace the safety or IP gates.

## 1. Research target

Investigate joint compression of telemetry, optimization state, intermediate computations and AI context while retaining independently checkable decision quality and safety. The proposed output is a compressed decision-processing interface for a telecom edge controller, not a new general-purpose codec and not a production network.

Primary competition fit: Energy-Aware AI, specifically reducing the computational resources needed to satisfy an intent. Measure bandwidth, memory, decision computation and verification together, including compression, update, reconstruction and refinement overhead. The selected research direction is a proposal, not a verified novelty claim.

## 2. Established work and gap to investigate

- The T Challenge 2026 winner already combined semantic compression with a shared edge/cloud knowledge base: https://t-challenge.com/stanford-team-wins-t-challenge-2026-with-breakthrough-in-ai-native-telecom-efficiency/
- Goal-oriented communication already measures task-level utility rather than solely bit fidelity: https://www.nature.com/articles/s44287-026-00303-9
- Telemetry orchestration already studies selective collection and data reduction: https://www.sciencedirect.com/science/article/pii/S1574013726001152
- Direct computation and updates on compressed database data are established: https://www.computer.org/csdl/journal/tk/2024/05/10254348/1QxTs2wrXvG
- Exact and relaxed decision diagrams already compress optimization search representations: https://doi.org/10.1007/978-3-319-42849-9
- Network-specific decision diagrams already address network verification: https://www.usenix.org/conference/nsdi25/presentation/li-zechun
- Factored state abstraction preserving optimal policies in MDPs is established: https://www.sciencedirect.com/science/article/pii/S0004370202003764
- A 2026 review of multidomain time-sensitive networks identifies unresolved challenges around sufficiently precise abstractions, incremental scheduling and verification across domains: https://doi.org/10.1049/cps2.70057

The specific hypothesis worth testing is whether the combination of certified decision fidelity, compressed-domain execution, local updates and bounded AI invocation yields a measurable end-to-end advantage on telecom control workloads. The literature above does not establish that this combination is absent from all prior work. A deeper prior-art and patent search is needed before any novelty assertion.

## 3. Evaluation requirements

| ID | Research question | Required evidence |
|---|---|---|
| C01 | Can the controller transmit/store fewer bytes without losing required decision information? | Byte accounting including metadata and certificates; original-model checks |
| C02 | Can optimization operate without reconstructing the full input or intermediate relation? | Exact or bounded objective, valid actions, measured end-to-end work |
| C03 | Can a local update avoid full recompression and full recomputation? | Exact update semantics or conservative refinement, comparison against incremental baselines |
| C04 | Can uncertain compressed inputs be admitted safely? | No invalid accepted actions within the stated uncertainty/model scope; reject or request refinement otherwise |
| C05 | Can mathematical processing reduce unnecessary AI inference/context? | Equal-information task comparisons, token and inference resource accounting, independent validation |
| C06 | Can benefits be combined rather than merely shifted between layers? | Total bytes, CPU, peak memory, latency, service and measured/calibrated energy including all overhead |

## 4. Scope of the correctness contract

Distinguish raw lossless reconstruction from task-specific preservation. A compressed representation may intentionally omit irrelevant details but must retain enough information for its declared policy, objective and fault model. If two underlying states have different admissible actions, the representation cannot simply merge them and claim exact action equivalence. Conservative common-action admission or refinement is required. Unknown model changes invalidate previous claims. No universal compression ratio or guarantee for arbitrary telemetry is assumed.

## 5. Strong comparisons and stopping criteria

Use appropriate conventional byte compression, typed column encodings, delta/update methods, direct compressed-query processing, exact/relaxed decision diagrams or state abstraction, and conventional incremental solvers. Compare with the strongest applicable composition of baselines, not isolated weak baselines only. Include random or high-entropy telemetry, asymmetric fault domains, policy threshold crossings, changed objectives and cases where metadata costs more than the saved bytes.

Report exact/approximate status, objective gap, feasible witness, compressed bytes including metadata/certificates, transmitted bytes, peak working memory, total controller time, refinement rate, update cost, AI calls/tokens and service outcomes. Compression alone is not success if total resource use increases or service degrades. No claimed benefit without complete accounting and a reproducible experiment.

## 6. Next gate

 privately assess existing mathematical assets, choose the smallest viable differentiated experiment and establish the exact scope of each certificate. Keep proprietary mathematical mechanisms, unpublished operators, private source, and research details outside this public repository. Existing V4–V8 fixtures remain correctness baselines. Do not spend further effort expanding toy scheduling models unless needed to test compression, verification or update behavior.

No implementation, CI, measured benchmark, external application, source disclosure or license grant has been made. Organizer approval of black-box deliverables and IP terms remains unresolved.
