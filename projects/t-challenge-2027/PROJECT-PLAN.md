# Project plan — foundation-first execution

16 December 2026. Supersedes the initialization plan. Scope: one energy-adaptive edge control contribution, [COMPETITION-CONCEPT.md](COMPETITION-CONCEPT.md). Acceptance authority: [REQUIREMENTS.md](REQUIREMENTS.md).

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
