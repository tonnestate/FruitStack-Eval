# T181 - Relational (affine) cut reduction: verification, the AND-gate lemma, and what affine invariants can carry (2026-11-30)

Author of the derivation: owner (2026-11-30, "Relational Algebraic Cut Reduction"). Verification, Lemma 181.1, Prop 181.2 and Remarks 181.3–181.4: Claude (Opus 5.5). NOT independently reviewed. P != NP is NOT claimed.
Base: T162 (forcing, relations), T163 §4 (nf_affine keeps the AND skeleton), T177 Lemma 177.2, T179 Prop 179.2, T180 (coordinate projections, Remarks 180.1–180.5).

## 0. Owner content (recorded)
- Linear observation π_A(z) = Az over F_2 and affine cut predicate I_t = [A_t z = b_t]. Example: {00,11} versus {01,10} is separated by z_1+z_2 = 0.
- Safety: A(P_t) ∩ A(B_t) = ∅ ⇔ ker A ∩ (P_t − B_t) = ∅. Minimal observation rank r*_t; coordinate projections are the special case.
- Transition, with parametrisation z = p_t + V_tλ: Q_t(λ) = A_{t+1}U_t(p_t+V_tλ) − b_{t+1} ≡ 0.
  - For one gate layer, Q_t has degree ≤ 2.
  - Coefficient test with 1+s+C(s,2) evaluations instead of 2^s.
- Polar form B_q(v,w) = q(p+v+w)+q(p+v)+q(p+w)+q(p).
  - q = 0 on p+V ⇔ q(p) = 0, q(p+v_i) = 0 and B_q(v_i,v_j) = 0 on a basis.
  - Extension rule for adding a direction w.

## 1. Verification (PROVED; checked)
- All owner identities are correct over F_2:
  - safety ⇔ kernel condition;
  - coefficient extraction of degree-≤2 multilinear Q, by uniqueness of the multilinear form;
  - B_q is bilinear and independent of p for quadratic q;
  - the basis criterion follows from q(p+Σ_{i∈I}v_i) = q(p) + Σ_{i∈I}[q(p+v_i)+q(p)] + Σ_{i<j∈I}B_q(v_i,v_j);
  - the extension rule.
- Script `T181/affine.py` reproduces the owner's count exactly: 128 quadratics × 16 subspaces × 8 shifts = 16384 checks, 0 deviations.
- The degree-2 claim requires layers of gate depth 1, so that each gate reads only the previous layer. T then equals the circuit depth, 2^{O(n³)}, addressed by t.
- T_Q includes forming p+Vλ and applying A_{t+1}, at cost O(d_t·r_t). With d_t ≤ 2^{O(n)} (a space-efficient D_U, T180 §2 (a)), T_R = O(s²·T_Q) = 2^{O(n)}, as the owner states.

## 2. Lemma 181.1 (the AND-gate lemma; PROVED; checked)
- Statement: on an affine space p+V, write an AND gate's inputs as α = α_0 + L_1(λ) and β = β_0 + L_2(λ). Then αβ is affine on p+V iff L_1 = 0, L_2 = 0, or L_1 = L_2.
- Proof:
  - If L_1, L_2 are distinct and nonzero, they are linearly independent over F_2. A change of basis makes them λ_1, λ_2, and λ_1λ_2 is not affine.
  - The other cases are immediate, using L² = L pointwise.
- Script check: all (L_1, L_2, α_0, β_0) for s ≤ 4, 1360 checks, 0 deviations.
- More generally, a relation row at t+1 is preserved iff the quadratic form Σ_g a_g L_{1,g}L_{2,g} vanishes on V. Products may cancel each other, e.g. duplicated gates.

## 3. Proposition 181.2 (what affine invariants can carry; PROVED)
- By Lemma 181.1, an affine invariant passes information through an AND gate only in three cases:
  - **forcing:** one input is constant on the space (L = 0), as in T162 / LocalForcing;
  - **tying:** the inputs are equal or complementary on the space (L_1 = L_2), a T162 relation;
  - **cancellation:** quadratic parts cancel across gates.
- XOR/NOT gates pass affine relations unchanged (T163 nf_affine).
- So affine invariants are exactly the closure of the existing Exact-One mechanisms (forcing, affine elimination, relations) plus product cancellation. This is consistent with the owner's rule against new representation classes. Every other AND output must leave the relation set.
- Consequence for OBL-Ω: an affine certificate for D_U exists iff the acceptance bit is reachable through the computation along a chain of affine relations, where each relation passes every AND gate by forcing, tying or cancellation. The compactness question becomes the description length of (A_t, b_t) along that chain.
- Not proved: that such chains exist or must fail for D_U. T163 §4 (corrected) records that for universal M_i the AND skeleton is not removed by affine elimination alone. This is a statement about the generic construction, not a lower bound.

## 4. Remarks (PROVED)
- **181.3 (quantifier saving).**
  - With the deterministic O(s²) test inside R, the transition check needs no ∀λ and no ∃v. The certificate becomes ∃u ∀t R(x,u,t), a Σ2 form.
  - This does not change the closing argument (Σ2 ⊆ Σ3), but it is a genuine format simplification.
  - Relative to T179 Prop 179.2, which moved 2^s into the ∀ block, the owner's test is a real algorithmic reduction, as the owner states.
- **181.4 (the right-hand sides are linear sketches of the trace).**
  - b_t = A_t z*_t, so the certificate supplies, per layer, r_t linear measurements of the true configuration.
  - Coordinate certificates (T180 Remark 180.2) are the case of unit rows.
  - OBL-Ω in this regime: the map t ↦ (A_t, b_t) must be evaluable in 2^{O(n)}. Equivalently, the linear sketches of the trace along a forcing/tying/cancellation chain must be computable succinctly.

## 5. Status
- Owner §1–§8: PROVED (16384/16384 reproduced).
- Lemma 181.1, Prop 181.2, Remarks 181.3–181.4: PROVED.
- Existence of compact affine invariants for D_U: OPEN. Non-affine (higher-degree) invariants are not examined.
- OBL-Ω: OPEN. P != NP is NOT claimed.

COMBINATIONS: T180 + linear observations -> RESULT (kernel criterion, owner); quadratic layers + coefficient test -> RESULT (O(s²) deterministic, 16384/16384); polar form + basis -> RESULT (affine growth, owner); AND gate + affine space -> RESULT (Lemma 181.1: forcing, tying, cancellation); Lemma 181.1 + T162/T163-nf_affine -> RESULT (Prop 181.2 affine invariants = closure of existing EO mechanisms); deterministic test -> RESULT (Σ2 format, Remark 181.3); compact (A_t,b_t) for D_U -> OPEN; non-affine invariants -> NOT_EXAMINED
