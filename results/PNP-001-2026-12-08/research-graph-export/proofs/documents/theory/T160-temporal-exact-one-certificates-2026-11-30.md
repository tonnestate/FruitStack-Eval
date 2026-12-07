# T160 - Temporal Exact-One certificates: LP exactness, Farkas/partial-sum certified access, and the exact failing propositions (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), derived personally (owner order "Final Proof Closure: Temporal Exact-One Algebra and Compressed Computational Certificates", 2026-11-30). Not delegated. NOT independently reviewed. No new experiments.
No claim that P != NP is proved.

## 0. Recovered sources (read in this session; status as recorded at the source)
- **Gate algebra and unique extension:** `formal/temporal/TEOSC.lean`.
  - `G a b := E a b true`; `G_eq_nor`; `G_anf`; `not/or/and/xor_via_G`.
  - `gadget a b p00 p01 p10 p11 h := E(p00,p01,h) ∧ E(p10,p11,¬h) ∧ E(p10,p11,¬a) ∧ E(p01,p11,¬b)`.
  - `gadget_unique`: the gadget holds iff p_ab is one-hot, h = a, AND = p11, NOR = p00. Lean, `by decide`, no axioms.
  - Register: T130 items 1–5, level L3.
  - Note: E(a,b,1) is NOR as a *predicate*. The *functional* gate is `gadget` with its complement wires.
- **TEOSC** (T130, `formal/temporal/TEOSC.lean`, `TEOSCAffine.lean`):
  - exact affine normal form (`nf_exact`, `nf_affine`);
  - restriction/fibre bounds (`restrict_one`, `dim_bound`, `fibre_bound`);
  - `continuation`, `search_injective`;
  - `interval_bound_prog` / `global_bound` under the explicit modelling hypothesis `hprog`.
  - Items 6–14 are KNOWN (T130 §3); the formalisation is the contribution.
- **Complement wires and entry gadget** (T101 §1–2): x + x̄ + c0 = 1 with constant c0 = 0, so x̄ = 1 − x. Unique extension was checked by complete search on the T101 compiles.
- **D-018** (`protocol/DISCOVERY-REGISTER.md` line 57; theory T44):
  - Statement: SAT ⇔ the GF(3) solution set of {Σ_C x = 1} contains a vector with ≤ 2 distinct values.
  - Status at source: "proved; exhaustive check n = 5, random n = 6, 7". Independent replication: D-018b.
  - **Correction of the owner's premise:** D-018 is **not** Lean-verified.
  - `formal/exactone/ExactOneEquiv.lean` proves only `four_forms` (Sat ⇔ Hom ⇔ CQ ⇔ IntSol) and `rdf_nine_triples`. It contains no F_3 statement.
  - D-018 keeps its register status: proved on paper, computationally replicated, not formalised.
- **F_3 equivalence** (T151 §1): Ax ≡ 1 (mod 3) ∧ x² = x ⇔ Positive 1-in-3, since s ∈ {0..3}, s ≡ 1 ⇔ s = 1. PROVED at source.
- **T140 compressed certificate** (§1–2):
  - R_d = F_2[y]/(y_i² − y_i), P_0 = 1, P_i = P_{i−1}(1+q_i).
  - Σ q_i P_{i−1} = 1 + P_m holds **in the polynomial ring F_2[y]**.
  - P_m = 0 **in R_d** ⇔ unsat, and deciding that is coNP-complete.
  - The ordinary-ring certificate needs B_j with P_m = Σ_j B_j (y_j² − y_j) (Hilbert-like IPS; Grochow–Pitassi).
- **T150/T151:**
  - Recursive nonlinear self-completion and cross-characteristic self-completion: rules PROVED; "no new proof class".
  - Res(⊕) subsystem; the decisive instance has a short Cutting-Planes refutation.
- **Not located under the owner's names** (T159 §0, same search): Observational Rank Quotients, Recursive Observational Tensor Reduction, Mixed Factor / Structural Segment / Piecewise / Weight compression, Recursive Symbolic Execution, algebraic membership spaces. They enter only through their shared forms: rank/tensor (T159), quotient identities (T140), membership/closure (T144–T151 summarised by T150/T151 status lines).

## 1. The temporal Exact-One system E_x (definition, from existing parts)
- Machine and clocks as in T159 §0: one-tape M, absorbing halt at cell (T′,0), T′ = 2^m, m ≤ 2n³ + O(1).
- **Uniform circuit.** Each tableau cell (t+1,p) is computed from (t,p−1), (t,p), (t,p+1) by a fixed Boolean circuit C_δ over Γ-encodings of O(1) gates. Each AND/NOR is a `gadget`, and every used negation is a complement wire.
- **Variables.**
  - Each variable has an address (t,p,g,k): cell, gate index in C_δ, local role k ∈ {a, ā, p00, p01, p10, p11, h, h̄, c0}.
  - Address length 2m + O(1) = O(n³). There are N = Θ(T′²) variables, i.e. 2^{Θ(n³)}.
- **Rows.**
  - The 4 gadget clauses and the complement clauses per gate.
  - Row 0 equalities X_{0,p} = enc(x)_p (input and blank).
  - The constants c0 = 0 and c1 = 1.
  - The wall.
- **Succinctness.** The map row-address ↦ (its 3 column addresses, right-hand side) is computed in time poly(m) from (x, address). Each column lies in O(1) rows: a cell is read by 3 successor cells, each through O(1) gates.
- E_x is defined by x; **it is not part of u**. This is the decisive structural difference from T155/T156: no adversarial description of the system exists.

## 2. Unique extension and LP exactness
**Lemma 160.1 (local LP exactness; PROVED).** For Boolean a, b, the LP of one `gadget` with complement clauses and c0 = 0 has exactly one nonnegative solution, the Boolean one of `gadget_unique`.
- Proof.
  - The complement rows give ā = 1 − a, b̄ = 1 − b, h̄ = 1 − h.
  - Row 2 minus row 3 gives h = a.
  - Then p00 + p01 = 1 − a, p10 + p11 = a, p01 + p11 = b.
  - Put c := p11. Then p10 = a − c, p01 = b − c, p00 = 1 − a − b + c. These are the owner's q_{ij}.
  - Nonnegativity: max(0, a+b−1) ≤ c ≤ min(a,b), a single point for Boolean a, b. So c = ab, and all p's equal `gadget_unique`.

**Theorem 160.2 (global LP exactness; PROVED).** For every x, the polytope {z ≥ 0 : A_x z = b_x} is the single point z* (the true computation with all auxiliaries).
- Proof: induction in topological (time, then gate) order. Inputs and constants are fixed by rows, and each gadget's inputs are already fixed Boolean, so Lemma 160.1 applies. Fan-out is harmless because inputs are fixed before use.
- This is unique extension (TEOSC `gadget_unique`) lifted to the LP. Unique extension ≠ efficient determination: computing z* is running M.
- Restriction: this is **not** a statement about arbitrary Positive 1-in-3 instances. It uses deterministic gate structure and fixed inputs only.

**Corollary 160.3.**
- For every address (t,p) and every Boolean coordinate X of the encoding of Tab_x(t,p) with true value σ, the system E_x ∧ (X = 1 − σ) is LP-infeasible.
- By Farkas, there are y (free sign: all rows are equalities) and λ such that:
  - g := A_x^T y + λ e_X ≥ 0, and
  - b_x^T y + λ(1−σ) < 0.

## 3. Certified access through Farkas certificates with partial sums
**Definition (certificate).** w = (Y, S, λ), where Y and S are circuits of size 2^{O(n)} with values in Q of bit-length 2^{O(n)}:
- Y(r) = y_r for every row address r;
- S(π) for every address prefix π, the partial sum of b_r y_r over rows with prefix π. Here b_r ∈ {0,1}: every Exact-One row has right-hand side 1, input rows have right-hand side x_i, constants 0/1.

**Verifier W(x,(t,p,X),σ,w)** (u is empty; the system comes from x):
- ∀ column address c (length O(n³)): g_c = Σ_{r ∋ c} A_{rc} Y(r) + λ[c = X] ≥ 0. There are O(1) rows by succinctness.
- ∀ prefix π: S(π) = S(π0) + S(π1), and at full length S(r) = b_r Y(r).
- Root: S(ε) + λ(1−σ) < 0.
- Time per ∀-instance: poly(m) · |circuits| = 2^{O(n)}.

**Theorem 160.4 (soundness, single-valuedness, completeness-form; PROVED).**
- (i) **Soundness for every w.**
  - If all checks pass, the partial-sum recursion gives S(ε) = b^T y by induction on prefix length. Then (y, λ) is a Farkas certificate, so E_x ∧ (X = 1−σ) is infeasible.
  - Since z* is feasible for E_x (Thm 160.2), z*_X ≠ 1 − σ, hence z*_X = σ.
  - This needs no consistency of any representation: E_x is fixed by x.
- (ii) **Single-valuedness.** If σ and 1 − σ were both certified, both augmented systems would be infeasible. But z* satisfies one of them. Contradiction.
- (iii) **Completeness** for the halt cell of an accepted x ⇔ a certificate of the stated size exists. **This existence is OBL-160 below.**
- (iv) **Quantifier form:** x ∈ D ⇔ ∃w ∀(c, π) R. This is **Σ2**, with |w| ≤ 2^{O(n)}, |(c,π)| = O(n³) and T_R ≤ 2^{O(n)}.
  - Only the halt cell is certified. No ∀(t,p) over the tableau is needed, and the T155 quantifier swap cannot occur, because soundness is LP duality, not local consistency.
- (v) **Closing.**
  - Pad to M = 2^n: the padded language is in Σ2^P.
  - Under P = NP, Σ2^P = P, so D ∈ DTIME(2^{O(n)}). This contradicts D ∉ DTIME(2^{n²}).
  - So **OBL-160 ⇒ P ≠ NP**. Every step relativizes except Thm 160.2 (locality and gadget structure, §6).

**Obligation OBL-160 (OPEN).**
- Statement: there is D ∈ DTIME(2^{n³}) \ DTIME(2^{n²}) such that for every accepted x the system E_x ∧ (X_halt = reject-value) has a Farkas certificate (y, λ) whose y and whose prefix sums S have circuits of size 2^{O(n)} with rational values of bit-length 2^{O(n)}.
- Chain: OBL-160 ⇒ D ∈ Σ2E \ DTIME(2^{n²}) ⇒ OBL-3C ⇒ P ≠ NP.
- Relation to OBL-155: OBL-160 ⇒ OBL-3C as OBL-155 does. Neither implication OBL-155 ⇔ OBL-160 is proved.

## 4. The canonical certificate and the exact failing equation (PROVED)
**Proposition 160.5 (canonical propagation certificate = path counts).**
- Unit propagation in the LP derives, gate by gate, c ≤ a (via p10 ≥ 0 and row 3) or c ≥ a+b−1 (via p00 ≥ 0). Each step uses one or both input bounds with multiplier 1.
- Expanding the derivation into one static combination gives each row r a multiplier equal to the number of derivation paths from r to the target (static LP proofs are tree-like in multiplicity).
- If every derivation step on a depth-d stretch uses at least two parent bounds (as for cells determined jointly by two neighbours), the path count at depth d is ≥ 2^d. The depth reaches t ≈ T′, so the canonical multipliers can reach bit-length Θ(T′) = 2^{Θ(n³)}.
- This is an upper estimate for the canonical certificate in the worst case, not a lower bound for all certificates.
- **Failing line:** the canonical y violates the bit-length bound 2^{O(n)} by a full exponential. Any certificate satisfying OBL-160 must use cancellation: free-sign equality multipliers whose large path counts cancel.
- No such cancellation law is known for E_x. Its existence is OBL-160.

**Proposition 160.6 (the global sum is the computation).**
- For any Farkas certificate, b^T y = y^T A z* = Σ_c g_c z*_c − λσ, using A z* = b.
- So the exact value of the sum needs the true assignment on the support of g, i.e. the computation.
- Exactly two ways keep it inside 2^{O(n)}:
  - (a) g is supported on input/constant columns. Then b^T y = Σ_{inputs} g_c x_c − λσ is computable from x. This is a **tight certificate**, but tightness is a global property of y.
  - (b) A compact prefix-sum circuit S, as in §3, verified by ∀π.
- Both are inside OBL-160. Neither is free.
- The owner's requirement holds as stated: the universal column check is a ∀ over O(n³)-bit columns, and the sum is a ∀-verified partial-sum tree. With both, the depth is Σ2.

## 5. Transfer of the existing algebraic certificates (exact failing propositions; PROVED)
**Proposition 160.7 (T140 transfer).**
- With q_i the row-violation polynomials of E_x ∧ (X = 1−σ) over F_2, the identity Σ q_i P_{i−1} = 1 + P_m holds in F_2[y], and its circuit has O(N) = 2^{Θ(n³)} gates. As a uniform product formula it is even succinct.
- It is a refutation iff P_m = 0 in R_d. On E_x that is the statement "no Boolean z satisfies E_x ∧ (X = 1−σ)", a ∀ over z ∈ {0,1}^N with N = 2^{Θ(n³)}.
- **Failing equation:** P_m ≡ 0 (mod y_j² − y_j). Its verification quantifies over τ3-length assignments, not over O(n³)-bit addresses. The compression moved the whole refutation into the quotient ring (T140 §2 coNP-completeness, scaled).
- The ordinary-ring repair P_m = Σ_j B_j(y)(y_j² − y_j) needs explicit B_j.
  - Their size is bounded below by that of the ideal-membership proof of the propagation chain: degree up to the light-cone depth.
  - T159 §4 exact ANF: k-step maps already have ≈ 4^k (rule 30) monomials.
  - No compact uniform B_j is known. Repairing this would need a compact IPS certificate for E_x, which is again an OBL-160-type existence statement (IPS instead of Farkas).

**Proposition 160.8 (F_2/F_3 linear parts are not exact).**
- Over F_p the gadget's linear rows leave c = p11 free: three independent equations in four unknowns, with no nonnegativity.
- So linear F_2/F_3 refutation of E_x ∧ (X = 1−σ) fails. The augmented linear system is solvable, since the c-coordinates are free.
- Characteristic certificates need the Boolean axioms, i.e. Prop 160.7 (degree), or D-018's ≤ 2-values condition, which is again a non-linear global condition.
- **Exactness is a property of the ordered field (nonnegativity), not of F_p.** Cross-characteristic transfer (T151) does not supply it.

**Proposition 160.9 (DAG-like proofs = tableau compression).**
- DAG-like derivations (Cutting Planes, Polynomial Calculus, unit propagation) of E_x ∧ (X = 1−σ) have constant-size lines. Their lines are exactly "X_{t′,p′} = Tab_x(t′,p′)" for the light cone.
- A compact addressable such proof, with ∀-checked local inference, is precisely the Σ3 tableau representation of T156 C1′. Compressing DAG proofs is OBL-155, not a weaker obligation.
- Only static (tree-like in multiplicity) certificates, i.e. Farkas/IPS, escape this identification. They pay with coefficient growth (Prop 160.5) or degree growth (Prop 160.7).

**Shared generators for y** (owner §9; T159 Thm 159.3 applied to certificates).
- y = Σ_ℓ c_ℓ B_ℓ is a circuit-size statement for y. The coefficient map is charged in full.
- The rank/count separation of T159 Prop 159.5 does not help here: the canonical y's values are path counts, which are not low rank over the cone by any proved law.

## 6. Non-relativising step (exact)
- Theorem 160.2 (LP exactness) uses that every dependency is a finite gadget with nonnegative one-hot auxiliaries.
- An oracle answer bit is not computed by a gadget of bounded fan-in from the query string. Encoding it would require a constraint involving the whole query, and LP exactness fails: the oracle predicate has no exact polynomial-size LP extension in general.
- So Thm 160.2 is the non-relativising ingredient of the route. It is PROVED for ordinary machines, and it is **only** an existence-of-certificate statement (Farkas).
- What is not proved is the size bound, OBL-160. Relative to TQBF the corresponding Σ2E statement fails (T155 D), so a proof of OBL-160 must use LP exactness, or some other concrete property of E_x, beyond relativizing reasoning.

## 7. Status
- §0 recovery: done. D-018 is not Lean-verified (corrected). Gadget uniqueness: Lean L3 (TEOSC.lean).
- Lemma 160.1, Thm 160.2, Cor 160.3, Thm 160.4 (i)(ii)(iv)(v), Props 160.5–160.9: PROVED.
- OBL-160: OPEN. Exact failing propositions: coefficient bit-length of the canonical certificate (160.5); exact sum = computation (160.6); quotient-ring identity at τ3 scale (160.7); no F_p exactness (160.8); DAG-proof compression = OBL-155 (160.9).
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: TEOSC.gadget_unique+T101-complement+LP-duality -> RESULT (Thm 160.2, Cor 160.3); Cor160.3+T156-C1'(soundness frame)+T124 -> RESULT (Thm 160.4: Σ2 certified access, OBL-160 ⇒ P≠NP); T140-identity+E_x -> FAILED_AT P_m ≡ 0 mod (y²−y) at τ3 scale; T151-F3+gadget -> FAILED_AT linear rows leave p11 free; T156-C1'+DAG proofs -> RESULT (equivalence with OBL-155, Prop 160.9); T159-Thm159.3+certificate y -> RESULT (generators = circuit size of y); D-018 -> NOT_EXAMINED beyond status correction

## Corrections 2026-11-30 (owner review; T161 §0)
- Prop 160.5, sentence "Any certificate satisfying OBL-160 must use cancellation": WITHDRAWN. A short certificate may instead restrict its support to a forcing subset. Necessity is not proved.
- Prop 160.6, "the global sum is the computation": WITHDRAWN as a lower-bound claim. The identity only shows dependence on z* restricted to supp(g).
- Prop 160.9, "compact DAG proofs = OBL-155": WITHDRAWN as too general. The lines lie on a forcing-closed subset. See T161 (LFC, sandwich NE[n³/2] ⊆ LFC ⊆ Σ2E).
