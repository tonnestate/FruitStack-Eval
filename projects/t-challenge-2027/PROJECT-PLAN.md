# Project plan — concept-led, competition-first execution

16 December 2026. Supersedes the initialization plan. Scope: one energy-adaptive edge control contribution, [COMPETITION-CONCEPT.md](COMPETITION-CONCEPT.md). Acceptance authority: [REQUIREMENTS.md](REQUIREMENTS.md).

## 1. Method and document structure

Use COMPETITION-CONCEPT.md V7 as the current methodological reference, not an irrevocable technical design. Retain official requirements as fixed authority. Use the Stanford-related systems-paper sequence: problem and contributions → related work → mathematical/system model and threat model → architecture → cost and break-even → implementation → comparative evaluation → limitations → delivery and conclusion. Keep the scope stable at the level of the operator problem and official criteria while allowing owner-directed changes in methods, architecture and implementation. Do not equate document completeness with technical readiness.

| Method step | Question to resolve | Canonical artifact | Exit evidence |
|---|---|---|---|
| M1 Scope and eligibility | What does the competition require, what is our selected contribution, and may we participate under acceptable terms? | REQUIREMENTS.md; SUBMISSION-READINESS.md; IP-PROTECTION.md | Official source traceability; approved applicant declarations and disclosure boundary before submission |
| M2 Problem and objectives | Which operator problem is worth solving and who benefits? | COMPETITION-CONCEPT.md sections 1–2; APPLICATION-DRAFT.md | One coherent use case, affected service, measurable objective and explicit exclusions |
| M3 Method and solution | How do data, mathematical decisions, independent checks and controlled effects address that problem? | COMPETITION-CONCEPT.md sections 2–4; CONTROL-LOOP-CONTRACT.md | Logical inputs/outputs, assumptions, invariants, failure handling and rationale; alternatives evaluated only when needed |
| M4 Evidence and assessment | How can we distinguish feasibility, novelty and actual net benefit? | COMPETITION-CONCEPT.md sections 5–8; existing evidence and acceptance registers | Claims tied to existing references or a specific reproducible test; unknowns remain open |
| M5 Delivery and economics | How does the result enter existing operator infrastructure and justify adoption? | COMPETITION-CONCEPT.md sections 5–7, 9; APPLICATION-DRAFT.md; DELIVERABLES.md | Bounded deliverable, realistic integration dependencies, explicit cost assumptions and development milestones |
| M6 Competition review | Does the approved English application cover formal rules and stated jury criteria? | SUBMISSION-READINESS.md; APPLICATION-DRAFT.md | Every applicable C/I/J requirement mapped; exact portal fields confirmed; owner approval and no unresolved blocking condition |

These method steps are an internal work structure, not official additional selection requirements. M1 can identify conditional finalist obligations without treating them as current submission prerequisites. M6 is not authorization to submit.

## 2. Completeness and change control

Every substantive concept decision should be traceable to a requirement ID, a problem or evidence gap, the selected method, the relevant concept section, and the acceptance evidence. Use the existing C-01–C-07, I-01, J-01–J-07, A-01/A-02, E-01–E-04 and F0–F5 identifiers rather than creating duplicate registers. Separate requirement applicability (initial submission, finalist, technical internal) from evidence status (proposed, source-reviewed, mathematically established under stated assumptions, auxiliary executed, native executed, operator-confirmed). A proposed change is not a passed test. Do not infer completion percentages or jury scores.

When an owner-directed idea arrives, first identify its requirement impact, assumptions and expected benefit. Preserve the existing problem statement, approved constraints and evidence unless the change explicitly supersedes them. Update the canonical concept and affected acceptance criteria before implementation; retain earlier evidence with its actual scope and invalidate any results whose assumptions changed. A materially different contribution requires renewed fit, rights and disclosure review. Internal mathematical or implementation details remain private.

For the next review, use M1–M6 rather than accumulating additional low-level features. Prioritize unconfirmed participation/rights/portal requirements, the jury-facing problem and differentiation, and the credible benefit/integration argument. Unknown applicant facts and organizer agreements are blockers, not inferred answers. No code change is necessary just to elaborate the method.

## 3. Work stages and evidence gates

| Work stage | Required deliverable | Status |
|---|---|---|
| G0 Requirements and scope | Updated organizer criteria and internal F0–F5 gates | Updated |
| G1 Reference correctness | Existing fixed, candidate, bound and scale workloads | Auxiliary SQL evidence available |
| G2 Native execution | F0/F1: compile and run existing Rust tests and actual native SQL regression | Blocked in current evaluation environment |
| G3 Database decision | F2/F3: identify/reuse existing operation, produce actual candidate, check independently | Open |
| G4 Closed control loop | F4: observe, calculate, verify, simulate, observe; repeat on change | Partial test-only components, integration open |
| G5 Comparative evidence | F5: equal-service/identical-information comparison, modeled energy and measured end-to-end costs | Open |
| G6 Application and qualification | Non-confidential outline, actual portal requirements and applicant/rights approval | Draft; not submitted |
| G7 Finalist development | Mentor-tailored tangible result and presentation | Conditional |

Immediate project priority is G6: formal participation eligibility, approved IP boundary, complete English application and jury-facing value case. Pause further fine-grained engineering refinements unless necessary to substantiate an actual application claim. The immediate engineering priority when implementation resumes is G2, not more simulator features. G3 starts with existing main/relevant branch and semantic caller audit, no duplicate solver. First-stage application readiness is not conditional on finishing G5. G7 must plan a Telekom-tailored MVP, pitch deck, live demonstration, exhibition and evaluated mentor cooperation. Before any portal entry/saving, obtain approval because the FAQ specifies automatic submission when the deadline closes. Deadline 9 January 2027 23:59 CET per official rules. Existing native execution brief is the next developer handoff; report actual results or precise blockers, not predicted performance. No CI, no paid cloud, no source handover without approval.

Existing artifacts are retained and not declared complete: [native checker](workloads/decision-equivalence-v1/NATIVE-CHECK.md), [timed test adapter](workloads/timed-lifecycle-v1/README.md), [control loop contract](CONTROL-LOOP-CONTRACT.md), [application draft](APPLICATION-DRAFT.md), [submission gates](SUBMISSION-READINESS.md). The decision to freeze feature expansion until native verification is an internal engineering priority, not an organizer requirement.

## 4. Owner review and historical comparison

Use HISTORICAL-CONTRIBUTIONS.md to review prior entries, GAP-ANALYSIS.md as the active gap register, and COMPETITION-CONCEPT.md V7 as the unified proposal. Do not repeat initial goal definition. Before further implementation, jointly review the database-centered innovation, scope of mathematical evidence, security as a hard requirement, intended n8n presentation, cost/break-even model, comparison design and the P0/P1 closure actions. The visible workflow is a proposed interface, not a second computational platform. Confirm rights and the actual n8n use/edition before deployment. Retain the F0–F5 technical order and use actual native evidence for technical readiness. Changes requested by the owner revise affected assumptions and evidence instead of multiplying concept variants.

## 5. Review cadence and completion rule

At each substantive iteration: identify the specific gap → assess whether it matters to competition eligibility, selection or the agreed foundation → reuse existing concept/evidence → close the gap in the appropriate canonical artifact → record remaining blockers and next gate. Do not start a parallel research or implementation strand without a requirement-driven reason. A completed methodological review means every applicable requirement has a defined response, owner, evidence expectation and honest status. Initial submission readiness, finalist MVP readiness and measured competitive advantage remain separate decisions.

This revision changes the project method only. No official rules were independently rechecked in this step; it relies on the existing requirements register and its recorded source reviews. No engineering change, new test execution, portal interaction, external submission, legal acceptance or source disclosure occurred.

Prior consolidation adds historical comparison, the active gap register and proposed n8n presentation direction. No test run or deployment is claimed.

V5 supersedes the older implementation-centered narrative. Historical comparison is grounded in Memento's public October 2026 preprint, not the unpublished application. The existing F0–F5 remain the technical evidence sequence, extended by S-01–S-04 within those gates. Joint owner review precedes new engineering. The competition-facing components exclude private development platforms/harnesses and unpublished methods. No new native evidence, software change or submission in V5.

V6 research review: do not reopen goals or proceed to isolated implementation refinements. Approve precise hypothesis domain, existing-method comparator, proof/measurement boundary, experimental protocol and falsification criteria. Optional agent participation is evaluated only within the existing workflow against a no-agent path. New scope requires an explicit owner decision. No code, tests or submission in this revision.

## V7 controlling execution sequence

Use OPERATOR-STRATEGY.md as the source baseline. Map competition objective → operator's existing capability → explicitly unresolved problem → task and measurable added value → supported RustedDuck capability → feasibility and controlled operational evaluation. No database performance optimization as the research object or proof of value. The next concept review must confirm the actual task and comparator before engineering; no additional implementation. An existing solution already meeting the need is a negative finding, not grounds for inventing a gap. The technical gates remain conditional development evidence. No new project strand or commitment.
