# T367 — Determinantal compression of the union convolution (owner, 2026-12-08; checked by Claude)

Builds on FINAL Thm 10.6x (§10.5e; consolidated, not reopened). Checking by Claude was by derivation only: no experiments, no
corpus audit.

Reference (EXTERN, verified by the owner against ACM): Chatterjee–Ghosh–Gurjar–Raj, STOC 2025, pp. 1067–1078,
DOI 10.1145/3717823.3718146; the owner studied §5 (Cauchy–Binet, matroid intersection).

## 1. Filter elimination (BEWIESEN)
In B_r every element is idempotent, so g_i² = g_i and H_i = (1 + f)g_i = g_i(f + g_i). M(d) and M_i(d, a) differ only in row i,
and the determinant is linear in that row, so f + g_i = det M_i(d, m_i(d) + a). Hence
**H_i(d) = det M_i(d, a) · det M_i(d, m_i(d) + a)**.
This is an exact transformation, not a relaxation.

**Precision (Claude).** Both matrices share the r − 1 rows R(d) = {rows j ≠ i}. Then
H_i(d) = 1 ⇔ R(d) is independent, a ∉ span R(d), and m_i(d) ∈ span R(d).
- (⇒) Both determinants are 1, so R is independent and a ∉ span R. From f = 0, m_i ∈ span R.
- (⇐) a ∉ span R and m_i ∈ span R give m_i + a ∉ span R.
So the singularity condition is gone from the determinant pair but reappears as the membership m_i ∈ span R. The combinatorial
content is unchanged.

## 2. Cauchy–Binet compression (BEWIESEN)
For each row j there are two labelled options (j, 0), (j, 1). U and V (r × 2r) hold the corresponding row vectors of M_i(d, a) and
M_i(d, m_i(d) + a) as columns; X = diag(x_{j,b}). Then
- det(UXVᵀ) = Σ_{|S|=r} det U_S det V_S x^S;
- the coefficient of the transversal S(d) = {(j, d_j)} is H_i(d);
- UXVᵀ = Σ x_{j,b} u_{j,b} v_{j,b}ᵀ, so every coefficient matrix has rank ≤ 1. This is the representation class of the STOC 2025
  paper.

## 3. Three-matroid characterisation (BEWIESEN)
H_i ≢ 0 on the cube ⇔ the column matroids M[U], M[V] and the partition matroid (one option per row) have a common basis.
Polynomial **necessary** tests, i.e. exclusion tests:
- no common basis of M[U] and M[V] (owner);
- also, separately (Claude): M[U] ∩ partition (g_i ≢ 0) and M[V] ∩ partition (f + g_i ≢ 0), each by two-matroid intersection.
The converse fails without the transversal condition.

## 4. NP-completeness of the general joint nonvanishing test (BEWIESEN, owner; checked by Claude)
Use one variable per literal occurrence.
- **Clause gadget.** A_C = [[1, 1+l₁, 0], [0, 1, 1+l₂], [1+l₃, 0, 1]] has det A_C = 1 + (1+l₁)(1+l₂)(1+l₃) = OR. Each occurrence
  variable appears in one row.
- **Consistency gadget.** For the k occurrences of a variable, rows b_j = (1+d_j)e_j + d_j e_{j+1} (cyclic) give
  det B_v = Π(1+d_j) + Π d_j. This is 1 iff all copies are equal (k = 1: det = 1).
- **Block diagonals.** det A(d) det B(d) = 1 ⇔ F ∈ SAT.
- **Shape.** Both matrices have one row per occurrence. Each variable sits in one row of A and one row of B, and after a row
  permutation (det unchanged over F₂) the variable controls row j of both. All coefficient matrices have rank 1. Evaluation is
  polynomial, so the test is in NP.

Hence joint nonvanishing of two row-wise affine rank-one determinants on the Boolean cube is NP-complete. This is consistent with
the classical NP-hardness of three-matroid intersection (provenance class: classical, from memory).

## 5. What remains: the shared-row structure (OFFEN)
In our channel the two matrices differ in one row only: rank(M_i(d, a) − M_i(d, m_i + a)) ≤ 1. The reduction of §4 does not have
this property: A and B share no rows.

**Precision (Claude): exact form of the special problem.** The condition reads: choose, for each row j ≠ i, e_j or P_j such that
the choices are independent, span a hyperplane H with a ∉ H, and contain m_i ∈ {e_i, P_i} (two cases for d_i).
- Equivalently, there is c with cᵀa = 1, cᵀm_i = 0, and full-rank option choice inside c^⊥.
- Here c is exactly a kernel vector z of M(d): option e_j is allowed iff z_j = 0, and P_j iff (Pz)_j = 0.
- So the shared-row form is the single linear repair query ∃z: z ⊙ Pz = 0, aᵀz = 1 itself, in determinantal coordinates.

**Cheapest kill test for this route (Claude).** Decide the complexity of the single query for arbitrary P.
- If 3-SAT reduces to "∃z: z ⊙ Pz = 0, z₁ = 1", the shared-row structure gives no escape. This is plausible but unproved:
  diag-1 vertices impose "active ⇒ odd active out-degree", which gives parity/implication gadgets.
- If the single query is in P, it is a usable building block for δ ≤ 1 without SCC symmetry.
Status: not derived. Next step: try the reduction explicitly; it is pure derivation.

## 5a. External check (other chat, relayed by the owner, 2026-12-08; checked by Claude by derivation)

**Claimed counterexample to §5: no counterexample.** P = [[1,1,0,0],[0,1,1,0],[0,1,1,1],[1,0,0,1]], a = e₁. The pinned
witness z = (1,1,1,0) is unique and Pz = (0,0,0,1); both facts verified. The check took i = 1, the pinned coordinate. Then
R = {P₂, P₃, e₄} has rank 2, because P₃ = P₂ + e₄. But in Thm 10.6x(3), i is existentially quantified, and the proof picks
i **redundant** in M(supp z), not pinned. Here M(1110) = (P₁, P₂, P₃, e₄) has rank 3 and nullity 1. Rows 2, 3 and 4 are
redundant; row 1 is not.
- With i = 3: R = {P₁, P₂, e₄} is independent and e₁ ∉ span R. m₃ = P₃ = P₂ + e₄ ∈ span R, so H₃(1110) = 1.
- Directly: det M₃(d, e₁) = 1 and det M₃(d, P₃ + e₁) = 1.
- Wording fix for §5: "for each row j ≠ i" means some redundant row i, which in general is **not** the pinned coordinate.
  The equivalence stands.

**Single-pinning boundary obstruction: BEWIESEN (checked).** For u ⊙ (Au + Bb) = 0 with u₁ = 1, take
ℬ = {b : ∃u}. Then ℬ = ⋃_S H_S, where
- S ranges over sets with 1 ∈ S and C_S = A[S, S∖1] of full column rank;
- H_S = {b : λ_Sᵀ B[S,:] b = λ_Sᵀ A[S,1]}, with λ_S spanning the left kernel of C_S.

Each H_S is an affine hyperplane, the whole space, or empty, and C_S does not depend on b.
- (⊆) A minimal-support witness forces C_S to have full column rank. Otherwise, adding a kernel vector of C_S keeps u₁ = 1
  and shrinks the support, because the complementarity conditions are only required on the smaller support.
- (⊇) Any solution v of C_S v = A[S,1] + B[S,:]b gives u = e₁ + v with (Au + Bb)_S = 0 and supp u ⊆ S. Hence
  u ⊙ (Au + Bb) = 0.

Over F₂ the complement of an affine hyperplane is the parallel hyperplane, so the complement of ℬ is affine or empty.
Consequence: ℬ = {b₁ = b₂ = 1} (complement of size 3) cannot be realised.
- **Scope.** This applies only to gadgets whose interface variables enter linearly and are not themselves under
  complementarity. In the full query every coordinate is under complementarity, so the lemma does not decide the complexity
  of the single query. It excludes one family of local reductions; the kill test of §5 stays open.
- **Provenance.** This is the parametric form of Thm 10.6v(1): minimal pinned repairs have corank 1. Novelty not checked.

The other chat's references: T141 exists (`T141-exact-projection-self-completion-limits-2026-11-29.md`, elimination
identity). T279 has no theory file of its own; it is only cited, e.g. in T364 and `consolidation/`.

## 5b. Consolidation (owner / other chat, 2026-12-08; checked by Claude by derivation)
- **Pivot index ≠ pinned index: WIDERLEGT as an identification.** The 4×4 example refutes only the stronger demand i = pinned
  coordinate. T367 holds with ∃i. Also i = 2 works: det M₂(d, e₁) = 1, and the second factor, det M₂(d, P₂ + e₁) with row
  (1,1,1,0), is also 1.
- **Interface size O(q²): BEWIESEN (existence).** By §5a the complement of ℬ is an affine subspace of F₂^q or empty. So it is
  described by ≤ q + 1 homogenised equations, i.e. O(q²) bits, independent of the number of internal supports. Its polynomial
  construction is not proved. Scope as in §5a: linear interface only.
- **One linear query → one pin: BEWIESEN.** With P̃ = [[1, aᵀ], [0, P]] and z̃ = (1, z):
  z̃ ⊙ P̃z̃ = 0 ⇔ z ⊙ Pz = 0 ∧ aᵀz = 1.
- **Witness from a pin decider: BEWIESEN (classical search-to-decision).** A witness of P supported in T∖j is exactly a
  witness of the principal submatrix P_{T∖j}. So greedy deletion with ≤ n − 1 decider calls leaves T on which every pinned
  witness has full support. Hence z* = 1_T, which can be checked via P_TT 1_T = 0 (Thm 10.6s). Cost O(n·T_D + n³).
- **Precise crux (Claude, Hypothese, not derived).** 10.6w is NP-complete for complementarity on an affine subspace
  (k equations). The P̃ trick absorbs exactly one equation. With a linear interface, a single pin cannot enforce a conjunction
  of two (§5a). So single pinning for arbitrary P is NP-hard iff k affine conditions can be compressed into one pin by
  gadgets whose interface variables are themselves under complementarity. Neither direction is shown.

## 6. Status
- §1–§3 BEWIESEN (owner; precisions by Claude). §4 BEWIESEN (owner; checked).
- §5 OFFEN; complexity of the single repair query open.
- Novelty against corpus and literature not checked. No general polynomial decider follows. P = NP OFFEN, nicht WIDERLEGT.

## Ledger
- 2026-12-08 T367: H_i = det M_i(d,a)·det M_i(d,m_i+a) (exact; equivalent to independent transversal R with a ∉ span R ∋ m_i);
  Cauchy–Binet rank-one compression; three-matroid characterisation with polynomial exclusion tests; joint nonvanishing of two
  general row-wise rank-one determinants NP-complete via 3-SAT (BEWIESEN). Shared-row case = single repair query; its complexity
  OFFEN (kill test: 3-SAT → ∃z: z ⊙ Pz = 0, z₁ = 1).
- 2026-12-08 §5a: external "counterexample" to §5 rejected. It fixed i = pinned coordinate; with i redundant (i = 3),
  H₃(1110) = 1, so the equivalence stands. Single-pinning boundary obstruction BEWIESEN (ℬ = union of affine hyperplanes,
  complement affine). It excludes local linear-interface gadgets only; the complexity of the single query stays OFFEN.
- 2026-12-08 §5b: identification pivot index = pinned index WIDERLEGT (T367 with ∃i stands). Interface representation O(q²)
  bits (existence), one linear query → one pin (P̃), witness from a pin decider in O(n·T_D + n³): BEWIESEN. Open: polynomial
  single-pin decider; crux = compressing k affine conditions into one pin.
