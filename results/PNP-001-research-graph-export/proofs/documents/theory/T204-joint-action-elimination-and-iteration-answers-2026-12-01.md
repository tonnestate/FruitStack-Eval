# T204 — Answers to the owner's two decoupled questions (2026-12-01)

**Worked by** Claude (Opus 5.5) directly.

FruitStack missions iter24 and iter25 run in parallel as an independent check. Standard facts are marked CITED (not re-checked in this session); new combinations are marked PROVED.

## Q1. Joint elimination for Ax = 1, x ∈ {0,1}^N

- **(1a) Linear part over F_p or ℚ (CITED, standard).**
  - Eliminating a block X is one Schur complement S = A_YY − A_YX A_XX^{-1} A_XY.
  - Successive block eliminations compose exactly: the Schur complement of a Schur complement is the Schur complement of the union (quotient formula, Crabtree–Haynsworth).
  - One operation replaces k steps without materialising intermediates.
  - Cost: O(N^ω) arithmetic, which is no cheaper than Gaussian elimination.
- **(1b) Nonlinear part, exact (PROVED, elementary).**
  - With Booleanity, I = (Ax − 1, x_i² − x_i) is zero-dimensional and radical. The elimination ideal I ∩ R[Z] is the vanishing ideal of the projection π_Z(S).
  - Composition is exact and free: (I ∩ R[Y,Z]) ∩ R[Z] = I ∩ R[Z], i.e. ∃X∃Y = ∃(X ∪ Y).
  - So a sequence of nonlinear eliminations (T199 contraction, T200 kernel directions, T201 diamonds, bucket fill-in) always equals **one** projection.
- **(1c) Cost of the single operation (PROVED).**
  - Its output is the relation π_Z(S), or its ideal.
  - Size: ≤ 3·2^{|Z|} − 3 per T200 block, and in general up to 2^{|Z|}.
  - Deciding S ≠ ∅ through it is NP-complete (positive 1-in-3, Schaefer). Composition removes intermediate steps, not the size of the projected relation.
- **(1d) F_2 / F_3 / ℤ jointly (PROVED, T151 §5 made precise).**
  - The exact joint object is ℤ[x]/(x² − x) with the integer equations.
  - F_2 and F_3 certificates are images under ℤ → F_p.
  - ℤ/6 fails because of the idempotents 3 and 4.
  - UNSAT ⟺ 1 ∈ I_ℚ (Nullstellensatz with Booleanity, complete). The cross-characteristic transfer is a strategy inside this one system.
- **(1e) Relation to proof systems (CITED).** PC over ℚ / ℤ with Boolean axioms and Cutting Planes contain these steps. Lower bounds: CP (Pudlák; Hrubeš–Pudlák); PC degree (Buss–Grigoriev–Impagliazzo–Pitassi).

## Q2. Joint action of x_{i+1} = F(x_i) without development

- **(2a) Exact linear form always exists (PROVED, Koopman / transfer matrix).**
  - On functions {0,1}^N → F, F acts linearly: (Kf)(x) = f(F(x)), and F_{a,c} = F_{b,c} ∘ F_{a,b} becomes K^{c−a} = K^{c−b} K^{b−a}.
  - Computing Q(F^T(x_0)) by repeated squaring costs **d^ω · log T**, where d is the dimension of a faithful representation on the visited part.
  - Here d ≤ 2^S, where S is the number of state bits the run actually uses. So the cost is **min(T, 2^{ωS} log T)**.
  - This is exactly the configuration-graph / Savitch trade-off. Faster than T iff 2^{ωS} log T < T, i.e. **S < (log T)/ω**.
- **(2b) Sufficient conditions (CITED).**
  - Affine F over a ring: d = N + 1, cost N^ω log T.
  - Additive cellular automata (rule 90).
  - Permutation width-5 branching programs: Barrington, NC¹. Solvable groups: ACC.
  - Krohn–Rhodes: decomposition into groups and aperiodic parts.
  - Periodic transition laws (T183 Lemma 183.72).
  - All are instances of (2a) with small d.
- **(2c) Observable form (PROVED).**
  - If the observed bit sequence (Q(x_t))_t has linear complexity L over F_p, then Berlekamp–Massey on 2L terms plus polynomial powering gives Q(x_T) in O(L·S_step + M(L) log T), given a bound on L.
  - Under the hierarchy, for the diagonaliser's own runs, L ≥ T^{1−o(1)} infinitely often (unconditionally; otherwise D_U ∈ DTIME(o(T))).
- **(2d) What P = NP adds (CITED + PROVED).**
  - P = NP gives PH = P, hence:
    - checkpoint guessing;
    - Kannan / Nepomnjaščiĭ: DTISP(T,S) ⊆ Σ_k TIME((T S^{k−1})^{1/k} polylog), collapsed back with exponent a_k.
  - This beats T only for small S. That is the alternation-trading framework; the limit is c < 2cos(π/7) for S = n^{o(1)} (Williams; Buss–Williams optimality).
  - Without a space bound, only DTIME(T) ⊆ Σ_4 TIME(T/log* T) is known (Paul–Pippenger–Szemerédi–Trotter).
  - Relative to a PSPACE oracle, P = NP and iteration is easy. Relative to Beigel–Maciel, P = NP while ⊕P = EXP. So no relativizing argument decides it.
- **(2e) The quantitative transfer is unconditionally false as a deterministic statement (PROVED).**
  - "Q(F^T(x_0)) in time T^{1−δ} for every poly-size F" is false unconditionally: take F = the step map of a universal machine; the time hierarchy gives DTIME(T) ⊄ DTIME(T^{1−δ}).
  - Under P = NP, every such algorithm with NP calls is deterministic polynomial, so the transfer "P = NP ⇒ speed-up" has a false consequent.
  - Proving it is therefore equivalent to proving ¬(P = NP). It is a **reformulation of the goal**, not a lemma (same as T183 §43).

## Result

- **Q1:** Every composition of our eliminations is exactly one projection (or one Schur complement). Its cost is the size of the projected relation. Composition removes steps, not size.
- **Q2:**
  - The joint action is always exactly linear, but in dimension 2^S. It is faster than development iff the run's space is below (log T)/ω.
  - P = NP adds alternation trading, which needs small space.
  - The diamond, kernel and T151 laws are instances of (1b) and give no space reduction.
- **The missing quantitative transfer:** deterministically it is unconditionally false; under P = NP it is equivalent to P ≠ NP.
- The only non-circular foothold is a **space bound for the hypothetical P = NP solver M_k** (T183.46). Nothing in the corpus or the literature supplies it.
- OPEN; no contradiction; P ≠ NP not claimed.

## Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED:**
- 1b (projection composition);
- 1c (output size; NP-hardness);
- 2e (a universal sub-linear evaluator contradicts the hierarchy; the P = NP form is at least as strong as P ≠ NP).

**GAPs accepted:**
- **1a.** Schur composition needs invertible pivot blocks, or pivoting/rank assumptions.
- **1d.** "Cross-characteristic certificate" is not formally defined.
- **1e.** Citations and encodings are not supplied.
- **2a.** "Visited part" conflicts with the all-x identity. This is fixed in T207 by the observation space V_Q, defined on all x.
- **2b.** Affine F gives dimension N+1 only for affine observables.
- **2c.** The step-generation cost and a known recurrence-order bound are needed.
- **2d.** An NP-oracle computation under P = NP is simulable with polynomial overhead in its running time, not necessarily in polynomial time.

## Mission results (FruitStack iter24 / iter25, read 2026-12-01)

- **iter24** (joint elimination): 29 steps DONE, 1 ABANDONED. Answer: "Unverifiziert — keine neue Aussage bewiesen". Checks NOT_CHECKABLE / one INVALID:NO_JSON.
- **iter25** (iterated maps / P=NP): 30 steps DONE, 4 ABANDONED. Answer: no new statement and no computed comparison numbers; the four claims are unchecked (0 pieces of evidence).
- **Deviations from Q1/Q2 above:** none. The missions add nothing and refute nothing. Outputs: `/root/contracts/longrun-2026-11-15/pnp-iter24-01.out`, `pnp-iter25-01.out`.
