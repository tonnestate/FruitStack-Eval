# Requirements register — v0.6 (competition compliance and operator fit)

16 December 2026. Authoritative requirements and acceptance order for the selected Energy-Adaptable Networks contribution. Official sources rechecked today: https://t-challenge.com/ and https://t-challenge.com/rules/. The focus page describes alternative capabilities, not a mandatory checklist of every telecom layer or technology. The first submission is an outline; a tangible Telekom-tailored result is required in the development/final stage if selected.

## Organizer requirements (existing IDs retained; expanded after FAQ/rules audit)

| ID | Requirement | Acceptance evidence | Status |
|---|---|---|---|
| C-01 | Complete English-language initial proposal through the official portal by 2027-01-09 23:59 CET | All mandatory fields and applicant approval; confirm submission | English offline draft available; portal fields unverified; not submitted |
| C-02 | Eligibility and third-party rights | Applicant confirms all applicable declarations | Open |
| C-03 | Non-confidential original proposal | Disclosure and rights review | Draft available; approval open |
| C-04 | If selected, Telekom/T-Mobile US-tailored tangible MVP, mentor cooperation, pitch deck, live demonstration and exhibition | Working MVP and mentor-confirmed deliverables; final format/deadline to be communicated | Development open |
| C-05 | Team declarations, confidentiality, publicity, personal-data processing, liability and applicable terms | Applicant/owner review of full terms, consent and authority, not assumed | Open / blocking before portal submission |
| C-06 | Award acceptance, financial/tax paperwork, accounting, no conflict, notification of inaccurate declarations | If awarded, timely approved paperwork; verify payout conditions | Conditional |
| C-07 | Finalist travel and presentation eligibility | Confirm adult/legal-capacity presenters, organizer booking and travel-data deadlines; resolve timing ambiguity | Conditional |
| I-01 | No unauthorized disclosure or transfer of proprietary code or IP (internal restriction) | Terms review and owner approval | Open |

## Selection criteria — independent from formal eligibility

Official FAQ and Rules, checked 2026-12-16: https://t-challenge.com/faq/ and https://t-challenge.com/rules/. There is no published numeric scoring rubric or guaranteed selection threshold. The following internal evidence register maps the stated selection criteria rather than inventing jury weights.

| ID | Criterion | Current position | Necessary next evidence |
|---|---|---|---|
| J-01 | Clear concept and strategic fit | One energy-adaptive edge use case and English draft | Concise submission narrative connecting the problem to both operators' goals |
| J-02 | Innovation | Mathematical decision-preserving reduction hypothesis; exact finite reference | Differentiation against existing resource orchestration and incremental/analytical processing; avoid claiming routine autoscaling is novel |
| J-03 | Network and customer impact | Service constraints and bounded model | Operator-relevant workload, customer outcome and low/high-load adaptation; distinguish modeled from measured results |
| J-04 | Practical benefit, feasibility and deployability | Local test adapter source and architecture | Realistic integration into existing multi-vendor infrastructure, with explicit dependencies, data needs and implementation burden |
| J-05 | Commercial/economic interest | Cost accounting design; no validated commercial outcome | Defensible TCO scenario with stated inputs, adoption case, accountable buyer/operator and competing alternatives |
| J-06 | Scalability, energy impact and safe adaptation | Auxiliary SQLite checks, synthetic objective | Matched comparison including decision overhead, utilization, service and scale; no fabricated physical savings |
| J-07 | Mentor cooperation, progress and benefit (finalist evaluation) | Not applicable before selection | Agree milestones and success metrics, capture feedback, decisions, progress and resulting benefits throughout development |

A complete technical acceptance checklist does not establish eligibility, jury merit or readiness. The public focus welcomes one or more capabilities, not implementation of all ten. AI is explicitly optional in the selected energy track. No need to expand into other tracks.

## Technical goals — selected scope

A single edge service, local/shared compute capacity, changing regional demand, a structured service policy and an independently checked resource action. RustedDuck is the central production data and mathematical engine; the operator retains controlled admission and execution. No new AI model is required by the selected energy track. RAN, 6G, generalized network routing and multi-market deployment are not required for the foundation. The organizer's long-term direction is energy consumption proportional to useful work, including low-load energy reduction and a credible integration and scaling path. The following internal acceptance choices operationalize that direction; they are not additional organizer eligibility conditions.

| ID | Technical goal | Minimum observable evidence | Status |
|---|---|---|---|
| A-01 | Translate structured intent into actions | Actual typed database-generated candidate, not an injected reference plan | Open |
| A-02 | Respond to changed observations | Same execution path receives a second observation and produces a valid updated action or explicit no-change/unknown | Open |
| E-01 | Demand-dependent activation and consolidation | Compare low and higher demand; safe activation/deactivation in a complete replay | Reference model available; integrated behavior open |
| E-02 | Preserve service | Full offered/served/lost/expired/pending accounting; matched service and verified capacity, resilience and latency under declared assumptions | Static reference checker tested; timed Rust code unexecuted |
| E-03 | Quantify energy and performance | Equal-input comparison, separate modeled infrastructure energy and actual decision processing metrics; no inferred physical savings | Synthetic objective verified; native measurement open |
| E-04 | Credible deployment and scaling | Versioned interfaces, evidence of scaling in measured workload; operator-controlled lifecycle adapter | Architecture and synthetic scale reference available; native integration open |

## Foundation acceptance sequence (all necessary before expanding the demonstrator)

| Gate | Required result | Current evidence |
|---|---|---|
| F0 Reproducible build | Compile existing native-check.rs and lifecycle.rs with the pinned Rust toolchain; run existing tests without failures; report first failure | BLOCKED in evaluation environment; compiler absent; 23 lifecycle/batch Rust tests are specified, not passed |
| F1 Correct data path | Actual native engine reads frozen workload and reproduces all expected SQL results | SQLite auxiliary run confirmed; RustedDuck/DuckDB native results absent |
| F2 Actual decision | Existing RustedDuck path derives a typed feasible candidate and explicit outcome for impossible input; no preloaded reference, no substitute test-only scheduler | OPEN; canonical existing operation and caller contract require private main/branch audit |
| F3 Independent check | Candidate passes original-model verifier; infeasible/stale/incorrect-cost controls are rejected | Static SQL verifier tested; actual native candidate not supplied |
| F4 Basic feedback | One simulated action is applied after fresh verification; observed readiness and service feed the next database decision | Test-only lifecycle/witness code exists; no compiled or integrated run |
| F5 Demonstrate benefit | Same demand, information, service and contingency policy against a competent conventional reference; show modeled energy and measured processing costs | Exact synthetic references exist; paired native run absent |

These are sequential evidence gates, not six new subsystems. For F2, inspect existing implementation and other relevant branches before adding code. If a necessary operation is missing, identify its precise contract rather than invent a parallel production engine. Reuse the existing SQL and timed fixtures; no new scenarios, algorithm variants or interface layers until F0/F1 yield actual native evidence or a reproducible native defect. Correct a known defect if encountered. F4 may use the existing bounded batch test adapter first; it does not certify continuous service or production authorization. F5 needs a fair same-information comparator; the offline optimum is a separate correctness reference, not a causal competitor. No invented numeric improvement threshold.

## Verified auxiliary foundation recheck, 2026-12-16

The local SQLite 3.46.1 SQL run in fresh memory reconfirmed:
- Original/edit equivalence: 400 slots, 375 changed, 12,100 admissible memberships per phase, zero membership changes, -1,200 Wh common demand offset. Threshold case: 49 to 40 memberships, 9 changes.
- Fixed plan results: valid model objectives 217,095 and 215,895 Wh; intentionally invalid plan two violations per phase.
- All 16 candidate output rows: six verified feasible, ten rejected.
- Lower-bound check: 243 rows, 5,777 inequalities, no violations, 28 boundary checks, exact 217,095 Wh.
- Scale: all 66 typed rows match the existing local expected CSV; 26,001 paired observations. Local scale-input blob ed2b0a0ca468f72b3b82aef526b8b0cf36602e64 and expected CSV b995df79d245302b46a5dc6981ad9e1af5cb1bb3 match the recorded fixture identities. Core SQL blob identities were also checked against the previously pinned references.

No native compiler or DuckDB executable/package was found in the current local environment. The above is reference correctness, not a RustedDuck benchmark or test of the new Rust code. The current native execution task remains [NATIVE-INTEGRATION-TASK.md](NATIVE-INTEGRATION-TASK.md). Do not report a passed foundation until native execution and integration evidence exist.

Application readiness remains separate: the initial outline does not require the complete controller, but actual portal fields, eligibility, disclosure and owner approval still apply. No external submission, IP commitment, CI, extra production database or new implementation in this revision.

Competition-priority override (2026-12-16): complete submission compliance, selection narrative and deployment/economic case before further narrow implementation refinements. F0–F5 remain necessary engineering evidence for our proposed MVP, not first-stage organizer prerequisites. The public rules permit a tangible concept/design/prototype/solution at finalist stage; the FAQ is more specific about a working MVP and exhibition, so plan to meet the stricter expectation. Do not treat portal draft saving as harmless: the FAQ describes automatic submission at the closing time. No portal entry or acceptance until authorized. See SUBMISSION-READINESS.md and DELIVERABLES.md.

Owner-directed presentation requirement (internal, not an organizer condition): expose the eventual actual decision, independent verification, controlled effect, feedback and comparative metrics in n8n, with the database and authority boundaries retained. Map to C-04, J-01/J-04/J-07, A-02, E-04 and F4/F5. Acceptance requires a real trace, no fake decision output, and approved use/edition/license. Design in COMPETITION-CONCEPT.md V7; implementation and licensing verification open. See GAP-ANALYSIS.md and HISTORICAL-CONTRIBUTIONS.md.

## Security and cryptographic agility (owner-directed internal goals)

These complement the chosen 2027 energy track and the published trusted-decision/resilience topics. They are not additional organizer eligibility criteria or a claim that the quantum-network-services focus mandates PQC. Maintain one database-centered contribution. No separate proprietary platform or internal harness is a deliverable.

| ID | Requirement | Acceptance evidence | Status |
|---|---|---|---|
| S-01 | Authentic, fresh and policy-bound inputs and actions | Reject altered, unverified, stale, replayed or unauthorized evidence/effects; trace identity and expiry | Design; existing static/local version tests partial, security integration open |
| S-02 | Cryptographic dependency visibility and agility | Bounded inventory with known/unknown/legacy/required profiles, versioned policy and dependency invalidation; standards-based migration test | Proposed, not implemented |
| S-03 | Standards-based PQC readiness and safe integration | Approved applicable FIPS/protocol implementation, interoperability and residual dependency report; no custom crypto or certification assertion | Open; library/profile/rights/measurements not verified |
| S-04 | Security-preserving energy and processing comparison | Same trust/service policy, include security/verification cost, no insecure optimization/downgrade; report negative outcomes | Open |

Map S-01 to F3/F4 and J-04/J-06; S-02/S-03 to F2/F3/F4 and J-02/J-03/J-04; S-04 to F5 and J-05/J-06. For the initial proposal a scoped threat model and credible development path are required internally; no real cryptographic migration is an established first-stage competition condition. Keep actual measurements, proofs, unpublished research and confidential details distinct. Cite public NIST/GSMA standards, not unverified private claims about a cryptographic break. No claim of global speed leadership. See V5 and HISTORICAL-CONTRIBUTIONS.md.

## Research acceptance rules (V6, internal)

The existing C/I/J/A/E/F/S requirements and selected track remain unchanged. H1–H6 in the canonical concept are hypotheses, not additional organizer conditions. Map H1 to F1–F3, H2 to F5, H3 to F4/F5 and E-01–E-03, H4 to S-01–S-04, H5 to optional intent/explanation quality under A-01/J-04, H6 to J-05. Exact claims require proof or the explicitly tested finite domain; empirical comparisons require matched service/security, predeclared workload, comparator configuration, effect size and replication/stopping rule. No unsupported novelty, native performance, Q-day timing or economic claim. Agent inclusion is optional and contingent on measured improvement relative to a deterministic path. The current competition requirements were rechecked on the official focus page; administrative and rights gates are still open. No new implementation or test execution.

## Operator-fit gate (V7, controlling internal priority)

Before F0–F5 implementation, complete the source-based operator question and current-method mapping in OPERATOR-STRATEGY.md and approve one task, explicit added-value hypothesis and attainable acceptance criteria. No mathematical optimization of the database or speed-superiority claim as competition evidence. F5 evaluates service/security, useful operational outcomes, energy adaptation and attributable cost; latency/resource measures establish practical viability only. Do not use prior engine measurements as a universal claim, presume a procurement gap or add a replacement platform. Existing C/I/J/A/E/F/S requirements remain unchanged. The reference fixtures are supporting evidence, not the accepted operator workload. No new experiments until the concept review.
