# T307: Phase operators, YM closure and RustedDuck reduction for the winding problem

*Claude, 2026-12-04*

**Owner directives:**
- "Global Operator Closure and Winding Compensation"
- "Combine the YM residual certificate with RustedDuck's exact rank reduction …"

**Unchanged:** V26 and T273–T306. RustedDuck was read only (`src/observable.rs`, `docs/CONCEPT.md` §ORQ / Krylov at commit `eae42d8`).

## Artefacts

**Lean:** `lean/T307_PhaseOperators.lean`
- sha256 `5b5a29a3f4f871ea2b1452970148df754139874625693cc014c8fd3084447cdb`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T307_PhaseOperators.out`

**Rust:** `checks/t307/phase.rs` (sha256 prefix `8a84747222b691ba`), log `checks/t307/phase-2026-12-04.out` (9 graphs, all rc = 0).
- Exact checked i128 rationals and ℚ(ω) arithmetic.
- No floating point and no eigendecomposition.

## 1. Phase operators: exact equivalence (Lean)

| Lean | Statement |
|---|---|
| `pp_add_pm`, `eig_pp`, `eig_pm`, `split_nonzero` | Over any field with char 0 and any involution A: P⁺ + P⁻ = I; A P⁺ = P⁺, A P⁻ = −P⁻; v ≠ 0 implies P⁺v ≠ 0 or P⁻v ≠ 0. |
| `keep_pp`, `keep_pm` | If A and B commute and Bv = s·v, then B(P^±_A v) = s·P^±_A v. Commutativity therefore preserves every earlier assignment. |
| `extract` | From any v ≠ 0, keeping a nonzero projection edge by edge gives a nonzero common eigenvector with signs ε ∈ {±1}^E. |
| `omega_zpow_eq_one_iff` | From ω² + ω + 1 = 0: ω^k = 1 ⇔ 3 ∣ k. |
| `U_of_eig`, `cyc_eig` | On a common eigenvector the cycle product ∏U_e^σ is the scalar ω^{Σσε}. |
| `signs_of_rep` | **Sufficiency.** A nonzero representation by commuting involutions that satisfies every cycle identity yields signs obeying every mod-3 cycle law. Hence a 3-colouring, via the spanning-tree potential; Rust checks each such colouring edge by edge. |
| `rep_of_signs`, `rep_of_signs_cycles` | **Converse.** Valid signs give the 1-dimensional representation A_e = ε_e·id. |

**Witness extraction (item 2):**
- Cost: m matrix–vector products, i.e. O(m r²) field operations.
- Bit length: each step is v ↦ (v ± Av)/2, so it grows by at most b_A + log r + 1 per step. The total is polynomial in m, r and b_A.
- No eigendecomposition is needed.
- Rust: every dense representation S·D·S⁻¹ (r ≤ 5) gives a verified colouring, with at most 17 bits.

## 2. YM Gram-residual closure (Lean)

Setting: H a symmetric involution, G = VᵀV invertible, K = VᵀHV.

| Lean | Statement |
|---|---|
| `residual_gram` | WᵀW = G − K G⁻¹ K = L, where W = HV − V G⁻¹K. |
| `gram_zero`, `closure_iff` | **L = 0 ⇔ HV = V·G⁻¹K**: zero residual is the same as invariant-space closure. |
| `invariant_unique` | Every invariance HV = VB forces B = G⁻¹K. |
| `compressed_involution`, `compressed_commute` | A = G⁻¹K inherits A² = I and commutativity. The cycle identities follow, because U is a polynomial in A. |

**Rust (independent check):**
- V₁ = [S; 0]: L = 0 on all edges; A² = I, commutativity, all cycle identities and the extraction are verified.
- V₂ = [S; S]: L ≠ 0 exactly on the edges where invariance fails, as `closure_iff` predicts. This holds on every test graph.

## 3. Transferring RustedDuck: where compression is impossible

**Ambient model (tensor product, 2^m dimensions):**
- A_e = multiplication by ε_e on {±1}^m.
- The cycle projector Π_C = (1 + Z_C + Z_C²)/3 acts as the indicator of the mod-3 law (`cycle_projector`, Lean).
- So Π = ∏Π_C is the indicator of the valid set S. Rust confirms the trace identity |S|·3^c = #3-colourings on all 9 graphs.

**Proposition (proved on paper, not formalised in Lean):**
1. ℚ[A_1, …, A_m] is the full diagonal algebra, since the Walsh monomials span all functions on {±1}^m.
2. Hence the RustedDuck Krylov closure of Π·1 under all A_e is the set of functions supported on S, with dimension |S|. On forests |S| = 2^m (the owner's remark), and on C9 it is 170.
3. The observational rank quotient for the observations ⟨1, X·Y·Π1⟩ has rank |S|. The form is Σ_{ε∈S} X(ε)Y(ε), the Gram form of the evaluations on S, which has full rank.
4. Therefore **every decision-preserving quotient that remains a module over the edge operators** is a sum of characters ε ∈ S. Such a quotient of minimal dimension 1 is exactly a witness (`signs_of_rep`, `rep_of_signs`).
5. Compressing further, to a single scalar, gives up the operator closure; the scalar ⟨1, Π1⟩ = |S| is the #P count.

**Consequence:**
- Dimension is not the obstacle: dimension 1 suffices exactly when G is 3-colourable.
- "Construct a nonzero closed representation in polynomial time, or reject" is equivalent to polynomial 3-COL search.
- The YM residual only *certifies* closure of a given V, and RustedDuck's Krylov / ORQ only *reduces* an explicitly given operator. Neither produces the invariant space without either enumerating S or knowing a witness.
- This is the separation of dimension and construction cost already noted in T38/T66 (RustedDuck CONCEPT, "T66 is ATTEMPT for the general complexity question").

**"Evolutionary hypergraph transformation laws":** no mathematical statement under this name is in RustedDuck (`docs/CONCEPT.md` mentions hypergraphs only for the DuckDB join order). They were not used.

## 4. Status

- **Proved (Lean):** items 1–3 and the cycle projector.
- **Verified (Rust):** sections 1–2.
- **Open — item 5:** an effective construction with uniform polynomial bounds on dimension, iterations, bits and work. It is equivalent to 3-COL ∈ P (section 3).
- **P = NP is not established.**
