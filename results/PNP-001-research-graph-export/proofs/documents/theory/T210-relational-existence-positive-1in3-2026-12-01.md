# T210 — Relational existence for positive 1-in-3: RustedDuck laws transferred back (owner, 2026-12-01)

**Worked by** Claude (Opus 5.5). Clocks are not used.

## 1. Owner statements checked

| Statement | Status |
|---|---|
| SAT ⟺ R_1 ⋈ … ⋈ R_M ≠ ∅, each R_j = {100, 010, 001} (a conjunctive query / CSP) | PROVED (standard) |
| W = U_L ∩ (1 − U_R); pushdown S'_L = S_L ∩ W, S'_R = S_R ∩ W; SAT ⟺ EXISTS(S'_L ⋈ S'_R) | PROVED (see note) |
| AGM: \|Sol\| ≤ 3^{ρ*}, ρ* = fractional edge cover number of the clause hypergraph | PROVED (Atserias–Grohe–Marx; \|R_j\| = 3) |
| Fano: 3Σx_i = 7 ⇒ 0 ≡ 1 (mod 3); semi-join / arc consistency reaches a fixpoint without refuting | CONFIRMED |
| Algebra and relational processing must run in one optimizer (each sees what the other misses) | CONFIRMED (this is the T151 joint system plus relational projection) |

**Note on pushdown.** S_L ⊆ U_L and S_R ⊆ 1 − U_R already, so S_L ∩ S_R ⊆ W holds automatically. The gain is that the enumeration of z_L is restricted to the affine preimage {z_L : A_L z_L ∈ W}. That is again an instance of the same type: nowhere-zero points of an affine F₃-space. Applied recursively, this is exactly the branch-decomposition DP of T209 (3^{2b₃}). The pushdown is the correct relational name for that DP, not an additional bound.

## 2. Where the relational bounds land (CITED, standard; PROVED where marked)

- **AGM (PROVED).** Each clause covers 3 variables, so ρ* ≥ N/3 and 3^{ρ*} ≥ 3^{N/3} ≈ 1.442^N. This is a solution-count bound. It is weaker than the best known exact X3SAT algorithms (about 1.098^N, Wahlström; not re-checked).
- **Yannakakis / InsideOut / worst-case optimal joins.** Their cost is governed by the (fractional) hypertree or FAQ width of the clause hypergraph. On expander families that width is Θ(N): the same structure parameter as b₃ in T209.
- **Dichotomies (Grohe; Marx, submodular width).** Polynomial or FPT decidability of CSP classes defined by hypergraph structure ⟺ bounded width. These hardness halves are **conditional on P ≠ NP / ETH**: they assume the target and cannot supply it.

## 3. Direction (PROVED, logical; repeats T209 §2)

- A general polynomial evaluation of the combined algebraic-relational optimizer would decide positive 1-in-3 in polynomial time, i.e. prove **P = NP**.
- P ≠ NP needs that **no** optimizer, relational, algebraic or otherwise, is polynomial. Every relational width dichotomy states this only under P ≠ NP or ETH.
- The new bound in this note is AGM: an upper bound on |Sol|. Every structural lower bound is linear on hard families and limits these methods, not all algorithms.

## 4. Status

- Transfers CONFIRMED.
- No new opposing pair of bounds on the same resource.
- OPEN; no contradiction; P ≠ NP not claimed.
