# T136 — ULICCL: link independence, rank masking, fibre information bound (2026-11-29)

Status: **PROVED (Lean, L01–L11, L13) — all statements KNOWN mathematics in a new combination; information bound only, NOT a computation lower bound.** No new lower bound for target B. T127.B(b) stays OPEN. Independent FruitStack verification pending (not INDEPENDENTLY VERIFIED). ID T136 checked free in the theory register.

## 1. Results (owner ULICCL §6–§14, Lean list §23)

| Item | Statement | Status | Lean (formal/uliccl/ULICCL.lean) / check |
|---|---|---|---|
| L01 ULICCL-1 | pure links are a separate relation the Horn closure never reads: Cl_{D,L₁}(S) = Cl_{D,L₂}(S) = Cl_D(S) | PROVED (definitional once links are separated) | `link_invariance` |
| L13 conservative | adding rules R changes nothing if every rule of R with derivable premises has a derivable conclusion | PROVED | `Cl_conservative`, `Cl_mono` |
| L02 ULICCL-2 | 2^(ab) binary, 2^(mab) typed (m independent types), (m+1)^(ab) with ≤ 1 type per pair | PROVED | `count_binary`, `count_typed`, `count_one_type` |
| L03 ULICCL-3 | every rank r ≤ min(a,b) realized over F₂ (explicit partial identity B·B'ᵀ) | PROVED | `linkMat_rank`, `free_rank_variation` |
| L04 ULICCL-4 | for any A_D and nonempty sides, A_L = ¬A_D gives A_D ∨ A_L = J, rank_F₂ J = 1 | PROVED | `mask_to_J`, `J_rank`, `rank_masking` |
| L05 ULICCL-5 | adding link edges never removes a walk (distances with nonnegative weights only shrink); closure unchanged by L01 | PROVED | `Reach_add_links` |
| L06 ULICCL-6 | result links x → f(x): every input reaches its result in one edge of weight 1 | PROVED | `result_link_dist_one` |
| L07 | 2^(2^n) Boolean functions; any injective encoding into k bits needs k ≥ 2^n | PROVED (counting; says nothing about any explicit f such as SAT) | `count_boolfun`, `encoding_lower` |
| L08/L10/L11 ULICCL-7/8 | b stored bits E(x) (links, addresses, results, certificates, anything) + adaptive binary decision tree of depth r with arbitrary binary queries ⇒ every fibre H = h has ≤ 2^(b+r) Q-values, i.e. b + r ≥ ⌈log₂ M(Q\|H)⌉ | PROVED | `DT`, `DT.image_card`, `info_lower`, `info_lower_clog` |
| L09 achievability | if every fibre has ≤ 2^b values, b bits and r = 0 suffice (information-theoretic, no efficiency) | PROVED | `info_achievable` |
| L12 ULICCL-9 | linear H, Q on F₂^d: every fibre has exactly 2^(rank[H;Q] − rank H) Q-values (= 2^dim Q(ker H)) | KNOWN; checked 1800 cases, 0 mismatches, all fibres uniform; Lean not done | checks/T136_uliccl_linear_check.py → T136_uliccl_linear_results.json |
| L14 | conditional simulation of recursive link evaluation | not started | — |

20 theorems, 0 errors, no sorry; axioms ⊆ {propext, Classical.choice, Quot.sound}, `Reach_add_links` and `result_link_dist_one` axiom-free.

## 2. Consequences (§9 checks)

- Mixed adjacency A_D ∨ A_L: its cut rank is a function of the free link choice (any value in {1,…} reachable, 1 always), so it is no complexity measure. This explains the earlier failures of mixed-graph cut rank (T134 CRGDL-7, T135 OR aggregation) without refuting the separately defined rank of A_D.
- Rank width / multiscale projections / Blow-Up Graph: statements about A_D alone are untouched; any statement made about a merged view must name the layer.
- OR aggregation (T135 U1): masking is the extreme case of OR merging (rank of an OR view is not monotone).

## 3. What the information bound does and does not give (follow-up directive items 2–7)

- ULICCL-8 counts distinguishable outcomes; it bounds **stored bits + queries**, not time. Queries are arbitrary binary predicates of x, so a single query "is x satisfiable" is allowed and costs 1: the bound is blind to the cost of answering a query. This is exactly the gap between information and computation lower bounds (directive: no confusion).
- For target B the analogous statement is T130 (space + AND gates ≥ ℓ, linear) and the streaming observation that space O(s log s) always suffices: information-type bounds are at most linear here.
- Transfer to computation would need a cost per query that grows with its complexity, i.e. a circuit/time lower bound for the queries — the same obligation as T127.B(b) (RECHENZEIT). No such transfer is proved; none is claimed.
- Smallest remaining obligation for B is unchanged: T127.B(b) — a superpolynomial update-time lower bound for a one-pass search-MCSP[n²] streamer. (40a), (8): not re-opened by T136 (no new ingredient reaches them).
- Not done: ULICCL-10/11 (time costs, recursive link closure), §18 Exact-One SAT transfer, §20 RustedDuck (native build at 9498f90/7a758d1 fails, conflict.rs:289 E0308; no changes made).
