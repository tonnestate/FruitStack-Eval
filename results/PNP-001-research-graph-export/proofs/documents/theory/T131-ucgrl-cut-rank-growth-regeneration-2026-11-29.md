# T131 — UCGRL: cut-rank growth and regeneration law, checked (2026-11-29)

Status: **PROVED (known linear algebra) for UCGRL-1/2/6/8 in the explicit model; BARRIER for implicit representations.** No new lower bound for target B. T127.B(b) OPEN.

| Component | Statement | Status | Evidence |
|---|---|---|---|
| UCGRL-1 | rank[A\|B] = rank A + dim(B mod cs A) | PROVED (known) | CutRank.lean `rank_fromCols`, `finrank_sup_eq_add_quot` |
| UCGRL-2 | ρ(A') = ρ(A) + b + c + ι, ι ≥ 0, basis-free | PROVED (known) | `two_sided`; checks/T131: 594872 cases, 0 failures |
| atomic | entry/row/column change moves rank by ≤ 1 | PROVED | `rank_one_update` |
| UCGRL-6 | ρ_T − ρ_0 = P_T − L_T, M ≥ P + L, cycle M ≥ 2λ | PROVED | `regeneration_eq`, `atomic_bound`, `cycle_bound` |
| UCGRL-8 | overlap cut of F₂^m: ρ = 2^(m−1) − 1, maximal for m ≤ 4 | PROVED (formula) / checked (maximality) | `Lcut_rank`, `Dm_rank`; checks m = 2..12 |
| implicit ops | one tensor/repartition op changes ρ arbitrarily | BARRIER | matching repartition ρ 8 → 0 with 0 edge ops (T131 probes) |
| net-rank model | UCGRL-6 misses projection change | REFUTED as complete model | corrected by T132 (UCRPML-7: I = L = 1) |

Test data: checks/T131_ucgrl_check.py → T131_ucgrl_results.json (3×3 exhaustive: 512 matrices, 25088 restrictions, 2048 splits, 4608 flips, 3072 deletions; 12 families; mutation test 254/2048 failures, so the test is not vacuous).
Novelty: KNOWN (Grassmann / quotient dimension; rank subadditivity). Contribution = formalization.
