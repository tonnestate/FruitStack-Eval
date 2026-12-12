# T215 — Bounds before the join; factorised profile witnesses (2026-12-01)

**Source.** Two messages of 2026-12-01:
- (a) another agent: the floor law on per-key bounds, K₄ diamond;
- (b) owner: factorised contraction law, RustedDuck 28/30 Nov.

**Worked by** Claude (Opus 5.5). Check: `checks/T215/tensor.py` → `tensor.out`.

## 1. Floor law (a) (PROVED)

- C = Σ_k L(k)R(k) with integer L, R and L ≤ U_L, R ≤ U_R. Hence C ≤ Σ_k ⌊U_L(k)⌋⌊U_R(k)⌋, and the bound is 0 if on every key one side is < 1.
- Per-key U can be the T214 residual on the parity space restricted to the key, which is again affine.
- **K₄ diamond:**
  - same colour: right side 0;
  - different colours: left side 8/9 < 1, floored to 0;
  - so C ≤ 0.
- CONFIRMED as arithmetic. The values are owner/agent numbers and were not recomputed. They are consistent with T201: diamond ⇒ same colour.
- **Profile classes** (identical bounds per key class): C ≤ Σ_j |K_j|⌊U_L⌋⌊U_R⌋. PROVED.
- The cost is the number of key classes. On a cut of width w this is ≤ 3^w, which is the T209 meet-in-the-middle parameter.

## 2. Factorised law (b) (PROVED)

- If L(k) = Π_i L_i(k_i) and R(k) = Π_i R_i(k_i), then C = Π_i Σ_{k_i} L_i R_i (distributivity). The same holds for non-negative factorised upper bounds. A single zero factor is an UNSAT witness.
- **Example reproduced** for m = 1..8, exact integers:
  - ⟨L^{⊗m}, R⊗L^{⊗(m−1)}⟩ = 0·5^{m−1} = 0;
  - rank 2^m;
  - solutions 3^m and 4·3^{m−1}.
- **Owner's point CONFIRMED.** A rank lower bound on the unfolded profile matrix is not a lower bound on the factorised witness. T209's rank statements bound explicit/rank-based methods only.

## 3. What the example is (PROVED)

- L^{⊗m} and R⊗L^{⊗(m−1)} are profiles of a **disjoint union** of m independent gadgets. Component 1 is UNSAT: u = v on the left, u ≠ v on the right. The factor 0 is the statement "a disjoint union is UNSAT iff one component is".
- The exponential rank comes only from tensoring independent copies. Its factorised size is the number of components.
- **The general case.**
  - For arbitrary Exact-One instances, the profile over a cut is a tensor network, not a product.
  - Contracting it exactly costs exp(O(treewidth)) (Markov–Shi; NOT REVIEWED here). For a fixed contraction scheme, the cost is governed by the contraction width.
  - Factorised database representations have size governed by (fractional) hypertree width (Olteanu–Závodný; NOT REVIEWED).
  - On expander families both widths are Θ(N), the same parameter as b₃ in T209 and as the hypertree width in T210.
- So "a small global quotient is not necessary" is CONFIRMED. What is necessary for this method is a small **contraction width**, and that is linear on hard families.

## 4. Verdict

- Both laws are correct. The floor trick turns per-key bounds into witnesses before the join, and factorisation evaluates exponentially many keys in product form.
- The removed assumption, small rank, is replaced by small contraction width. This is the one structural parameter all our methods (T209 DP, T210 joins, T211 junction trees, T215 tensors) share.
- Per-method statement; OPEN; P ≠ NP not claimed.
- **Measurable next step:** on a Lauria–Nordström / expander-type Exact-One family, compute the best contraction width found by a treewidth heuristic, and the per-key floor witness size.
