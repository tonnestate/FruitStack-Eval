# T291/T292 — Constructive global field compensation (Claude, 2026-12-04)

Owner directive "PNP-001 — Constructive Global Field Compensation". Baseline V26 (B. Tonn,
https://zenodo.org/records/24747741) unchanged. Mechanism (R_e = ω^{s_e}, P_v, ∏P_v = ∏R_e³, telescoping) is the
owner's.

Kernel-checked files (Lean 4.35 + Mathlib; 0 errors, no `sorry`; axioms ⊆ {propext, Classical.choice, Quot.sound}).
Logs in `audits/lean-hashbound-2026-12-03/`:

| File | sha256 |
|---|---|
| `lean/T291_GlobalCharacterCompensation.lean` | `87e4300b2b154b7461cb7205559470e2a90e84cccd0e4c8e762bc2f9aa0917e9` |
| `lean/T292_VertexLocalIdentity.lean` | `0f53093ba8e4a5098aace356abd5d8058c482ef9abddf1b79c2d67860c16775f` |

## Item 1 — Global identity (done)

- `prod_P`: ∏_v P_v = ∏_e R_e³ over any commutative ring.
- `tseitin_certificate`: ω^{Σb} − 1 = C_edges − C_vertices. Both C are telescoping certificates (`tel_spec`).
- `tseitin_unsat` / `tseitin_one`: over a field with ω³ = 1, ω ≠ 1 and Σb ≢ 0 (mod 3) we get
  1 = (ω^{Σb} − 1)⁻¹ (C_edges − C_vertices), in every algebra over that field, for example MvPolynomial.

## Item 2 — Linear arithmetic circuit (done)

- `tel_ops`: each telescoping factor costs 5 ring operations. Prefix and suffix products are shared.
- Edge part: m factors (R_e³, 1).
- Vertex part: n factors (P_v, ω^{b_v}).
- Each P_v is a product over its incident edges (`P_incident`). The incidences total 2m (`incidence_count`).
- Total size: O(n + m) gates over 𝔽₄.

## Item 3 — Binary circuits via 𝔽₄ = 𝔽₂² (done)

- `f4_mul`: one 𝔽₄ multiplication costs 4 multiplications and 3 additions over 𝔽₂. One 𝔽₄ addition costs 2 additions.
- Hence the 𝔽₄ certificate becomes a pair of 𝔽₂ circuits of size O(n + m).

## Item 4 — Connection to the T290 gadgets (edge part done; vertex part done modulo the split chain)

- **Edge** (`edge_local`, T291): R³ − 1 = L + q + Σ_k B_k (a_k² − a_k). Here L and q are the XOR/carry pair of the
  one-hot clause (a₀, a₁, a₂). Cost: constant.
- **Vertex** (T292), under the derived gadget relations s_c² = s_c, s_c s_d = 0 (c ≠ d), Σ s_c = 1 and the T290
  constraint a_{e,v} + Σ_{c_e≠v} s_c = 1:
  - `a_eq`: a_{e,v} = Σ_{c_e=v} s_c. This step is linear.
  - `R_eq`: R_e = Σ_c ω^{c_e} s_c.
  - `vertex_P`: ∏_{E⁺} R_e ∏_{E⁻} R_e² = ω^{b_v}, provided every tuple of the vertex relation satisfies
    Σ⁺c_e + 2Σ⁻c_e ≡ b_v (mod 3).
  - All of this holds in an arbitrary commutative ring. In the quotient by the gadget relations it is an
    ideal-membership certificate.
  - Explicit multipliers come from `mul_orth`, with |R|² terms per incident edge. The cost per vertex is
    O(deg · 9^{deg−1}), which is constant for bounded degree.
- **Open in Lean:** deriving s_c s_d = 0, Σ s_c = 1 and the a-constraint from the width-3 split clauses (290.3).
  - Σ s_c = 1 and the a-constraint are linear combinations of the clause L's, since the auxiliary variables
    telescope.
  - s_c s_d = 0 across chain links needs degree-2 steps.
  - Everything lives on the constantly many variables of one vertex gadget. The cost is constant, but it is not
    yet written as an explicit formula.

**Consequence:** the T290 encoding of Tseitin mod 3 (bounded degree, Σb ≢ 0) has an explicit refutation as an
algebraic circuit of size O(n + m) over 𝔽₄, and as a binary circuit over 𝔽₂. This contrasts with 290.6, which
requires degree Ω(n) and exponentially many monomials.

## Item 5 — Reach for arbitrary Exact-One (answered: negative for abelian characters)

- `character_relaxation_sat`: suppose A x = 1 has an integer solution, where A is the clause–variable incidence
  matrix. Then R_i = ζ^{x_i} satisfies every clause-character axiom ∏_{i∈c} R_i = ζ in every abelian group. So no
  certificate can be built from these axioms alone.
- Conversely (paper argument, not kernel-checked): if A x = 1 has no integer solution, Smith normal form gives an invariant factor d. That yields a
  character mod d and a telescoping refutation of the same kind. Decidable in polynomial time
  (`checks/t291/zlinear.rs`).
- **G10 and F16 are integer-solvable.** Witnesses: `G10_integer_witness`, `F16_integer_witness`; recomputed by
  `zlinear`.
  - G10: x = [1, 1, −1, 0, 0, 0, 1, 0, 0, 0].
  - F16: x = [1, −1, −1, −4, 0, −3, 4, 3, 5, 1, 1, 0, 0, 0, 0, 0].
- So abelian global compensation decides exactly integer-linear infeasibility. It is a polynomial-time decidable
  subclass, not Positive Exact-One.
- The hardness sits in the Boolean constraints (R − 1)(R − ζ) = 0, i.e. x_i ∈ {0, 1}. The global product cannot
  see them.
- Tseitin mod 3 is refuted only because the edge triple a₀ + a₁ + a₂ = 1 already yields the character
  constraint R³ = 1.
- **Not yet investigated:** whether the evolutionary hypergraph laws (V12–V14, V17 §9.35–9.37) give non-abelian
  or nonlinear global cancellations that use the Boolean constraint. This is the next real obligation.

## Item 6 — Deterministic verification (done for the Tseitin family)

- The certificates are instances of generic identities proved in Lean: `tel_spec`, `prod_P`,
  `tseitin_certificate`, `vertex_P`, `edge_local`.
- Correctness follows by construction. There is no polynomial identity test (PIT) and no random evaluation.

## Status

- Tseitin mod 3 in the T290 encoding has linear-size circuit certificates. This is a constructive test case.
- There is no polynomial-time algorithm for arbitrary Positive Exact-One. P = NP is not established.
- T289 remains unverified (2 errors).
