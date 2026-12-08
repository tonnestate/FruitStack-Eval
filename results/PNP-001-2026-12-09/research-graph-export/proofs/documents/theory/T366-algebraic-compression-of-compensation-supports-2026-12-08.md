# T366 — Algebraic compression of compensation supports (owner, 2026-12-08; checked by Claude)

Builds on T365 §6a/§6b: core basis B, z-coordinates, 𝒵(P) = {z ∈ F₂^r : z ⊙ Pz = 0}, compensation x' = x_B ⊕ A_B^{-1}z.
Checking by Claude was by derivation only: no experiments, no corpus audit.

## 1. External literature (owner research; EXTERN, not re-read by Claude)
- XNF: "SAT Solving Using XOR-OR-AND Normal Forms" (2024). Products of affine forms in the Boolean ring, implication graphs,
  Gauss propagation, SCC elimination. Close external counterpart to parts of T363/T364 operators.
- Beame–Sun (2026), "Extending CDCL to Disjunctions of Parity Equations". Affine resolution and basis change; no general
  polynomial decider.
- Odd induced subgraphs / odd colourings: parity-prescribed induced subgraphs, mostly undirected and with other objectives.

No closure theorem for the directed support equation combined with the remaining Exact-One conditions was found there (owner).

## 2. Principal-kernel representation (BEWIESEN)
**366.1.** 𝒵(P) = ∪_{T ⊆ [r]} ι_T ker P_TT.
- (⊆) For z ∈ 𝒵(P) with T = supp z, P_TT1_T = 0.
- (⊇) For v ∈ ker P_TT and z = ι_T v: (Pz)_i = (P_TT v)_i = 0 on T, and z_i = 0 off T.

Hence 𝒵(P) ≠ {0} ⇔ some nonempty principal minor vanishes over F₂. By T365.9, all principal minors of P are nonzero
⇔ diag(P) = 1 and G_P is acyclic, i.e. P is unit-triangular up to permutation; a shortest cycle C gives P_CC = I + cyclic
permutation, which is singular. This is poly-time; the criterion is probably classical (provenance ungesucht).

**366.2.** ∃ z ∈ 𝒵(P) with aᵀz = 1 ⇔ ∃ T: a_T ∉ rowspan(P_TT), using (ker M)^⊥ = rowspan M.

## 3. Span reduction for linear queries (BEWIESEN)
Let W(P) = span 𝒵(P). Then ∃ z ∈ 𝒵(P) with aᵀz = 1 ⇔ a ∉ W(P)^⊥. If W(P) has a basis of *admissible* vectors
z^{(1)}, …, z^{(d)} ∈ 𝒵(P), every single linear query is answered by ≤ d inner products, and a hit is itself an admissible
correction. An arbitrary basis of W(P) does not give witnesses.

## 4. Symmetric P: admissible basis (BEWIESEN)
Let P = Pᵀ and d = diag P. Components C are those of the off-diagonal graph.
- **Necessity.** For z ∈ 𝒵(P): 0 = Σ_{i∈C} z_i(Pz)_i = Σ_{i∈C} d_i z_i + Σ_{i<j}(p_ij + p_ji)z_iz_j = d_Cᵀz_C. Hence
  W(P) ⊆ ∩_C ker d_Cᵀ.
- **Generators.**
  - e_i for every d_i = 0.
  - For diag-1 vertices u, v: the indicator of a shortest u–v path in the subgraph induced by {diag-0 vertices} ∪ {u, v}. It is
    chordless, because any chord lies in that subgraph and would shorten the path. Endpoints have (Pz) = 1 + 1 = 0, interior
    vertices 0 + 2 = 0, so it is admissible.
- **Sufficiency.** Diag-1 vertices of one component are connected in the auxiliary graph "joined by a path with diag-0
  interior": split any connecting path at its diag-1 vertices. A spanning tree of the auxiliary graph gives pair vectors
  ≡ e_u + e_v mod span{e_i : d_i = 0}. Together these span the even-d-parity space.

**366.3.** W(P) = ∩_C ker d_Cᵀ, with an admissible basis computed by graph search (poly).

## 5. Directed coupling of symmetric SCC blocks (BEWIESEN, with one precision)
Assume every strong component of G_P has a symmetric principal block; arcs between components are arbitrary. Take a source
component x first in topological order: P = [[Q, B], [0, R]], Q = Qᵀ, and z = (x, y). Then
- y ∈ 𝒵(R);
- x ⊙ Q_y x = 0 with Q_y = Q + diag(By), since x_i(By)_i = x_i·x_i·(By)_i.

Coupling changes only the diagonal, and Q_y stays symmetric. A symmetric strongly connected block is connected, or a singleton.

**Construction.** Recursively (sinks first) obtain admissible generators g_1, …, g_s of W(R), with g_0 := 0. For each i,
compute an admissible basis of W(Q_{g_i}) (366.3) and form the vectors (h, g_i). **Precision (Claude):** also include (0, g_i),
which is admissible because 0 ∈ 𝒵(Q_{g_i}). Otherwise g_i is lost whenever W(Q_{g_i}) = {0}. Keep ≤ r independent vectors by Gauss.

**Completeness (BEWIESEN).** Suppose a = (a_x, a_y) annihilates the whole family.
- From the vectors (0, g_i): a_y ⊥ W(R).
- From the vectors (h, g_i): a_x ⊥ W(Q_{g_i}) = ker d(g_i)ᵀ, where d(y) = diag Q + By. So a_x ∈ span{d(g_i)} for every i.
- If a_x ≠ 0, then d(g_i) = d(0) for all i, so Bg_i = 0 for all i, hence By = 0 on W(R) ⊇ 𝒵(R), and a_x ⊥ W(Q_y) for every
  y ∈ 𝒵(R). If a_x = 0 this holds trivially.

So a ⊥ 𝒵(P), and the family spans W(P).

**366.4.** For explicit P with symmetric SCC blocks, an admissible basis of W(P) is constructible in poly time; owner bound
O(r⁴) indexed operations (r + 1 patterns per component, graph search, Gauss).

## 6. One uncertified clause: exact decision (BEWIESEN; converse added by Claude)
Let δ = 1 with the uncertified clause violated at x_B: (1 ⊕ uᵀz)(1 ⊕ vᵀz) = 0.
- **Repair.** If u ∉ W^⊥ ∨ v ∉ W^⊥, some admissible basis vector z^{(i)} repairs it, and x* = x_B ⊕ A_B^{-1}z^{(i)}.
- **Converse (Claude).** If u, v ∈ W^⊥, no z ∈ 𝒵(P) repairs it. Every core point is x_B ⊕ A_B^{-1}z (T365 §6a bijection),
  so the core, and hence F (FINAL 10.6b), is UNSAT.
- If the single uncertified clause is satisfied at x_B, z = 0 is a witness.

**366.5.** For δ ≤ 1 and symmetric SCC blocks, SAT is decided exactly with a witness in polynomial time.

## 7. Why minimal supports are not enough (BEWIESEN)
P = [[1,1,0],[0,1,1],[0,1,1]] gives 𝒵(P) = {000, 011, 111}; the only minimal support is {2,3}; z₁ = 1 needs 111.
Via §5: SCCs are {1} and {2,3}, the latter symmetric. Sink basis {011}; for the source, g = 011 gives Q_g = 1 + 1 = 0, hence
(1, 011) = 111. W = span{011, 111}, and e₁ ∉ W^⊥ is found through 111.

## 8. Status and open points
- Proved: 366.1–366.5, owner derivations checked by Claude; precision (0, g_i) and the converse in §6 added by Claude.
- Open:
  - general non-symmetric strong components;
  - δ ≥ 2, where conjunctions of OR-conditions are not linear queries. The span W must not be identified with 𝒵(P) for
    several conditions.
- Novelty against the corpus not checked. P = NP OFFEN, nicht WIDERLEGT.

## 9. Principal pivot transform and support compression (owner, 2026-12-08; checked by Claude)

Notation: y = Pz, so 𝒵(P) is {z ⊙ y = 0}.

**366.6 Principal pivot transform (BEWIESEN; classical PPT, signs vanish over F₂).** Let P_SS be invertible and swap z_S ↔ y_S.
- Solve z_S = P_SS^{-1}y_S + P_SS^{-1}P_SS̄ z_S̄ and substitute into y_S̄. This gives
  P′ = [[P_SS^{-1}, P_SS^{-1}P_SS̄], [P_S̄S P_SS^{-1}, P_S̄S̄ + P_S̄S P_SS^{-1}P_SS̄]] with y′ = P′z′.
- The pairs (z_i, y_i) are only swapped, so z ⊙ Pz = 0 ⇔ z′ ⊙ P′z′ = 0.
- The map z ↦ z′ is linear and invertible, so every affine or quadratic side condition transfers.
- **Interpretation in T365 (Claude).** y_i = p_iᵀz = b_i is the second zero form of clause i. The pivot on S therefore exchanges
  the basis forms a_i ↔ b_i for i ∈ S. P_SS invertible ⇔ the exchanged basis is again independent. PPT = simultaneous basis
  exchange inside the core.

**366.7 Minimal linear repair = single exchange (BEWIESEN, owner; checked).** Let T be the support of an inclusion-minimal
z ∈ 𝒵(P) with aᵀz = 1.
1. **dim ker P_TT = 1.** Suppose the dimension is ≥ 2. Then some v ≠ 0 lies in ker P_TT ∩ a_T^⊥. The vector w = 1_T ⊕ v lies in
   ker P_TT, is admissible by 366.1, satisfies aᵀw = 1, and has support T ∖ supp v ⊊ T. This contradicts minimality.
2. **A pivot exists.** Rank |T| − 1 ⇒ adj(P_TT) = 1_T bᵀ with b ≠ 0. Its diagonal entries are the principal minors
   det P_{T∖i, T∖i} = b_i, so some b_i = 1.
3. **The repair becomes e_i.** Pivot on S = T ∖ {i}. Then z′_S = y_S = (P_TT1_T)_S = 0 and z′_S̄ = e_i, so z′ = e_i.

**366.8 Nullity bound (BEWIESEN, owner; checked).** Let G(z) = Π_{j≤δ}(1 + q_j(z)) · Π_{affine}(1 + ℓ + c), of degree ≤ 2δ + k.
Let T be the support of an inclusion-minimal nonempty complete repair, with G(0) = 0 (x_B not already a witness).
- Every kernel vector of P_TT is admissible (366.1).
- A kernel vector v ≠ 1_T has supp v ⊊ T, so G(v) = 0 by minimality.
- So G restricted to ker P_TT is the indicator of the single point 1_T. That indicator has ANF degree exactly d = dim ker P_TT.
- Linear parametrisation does not raise the degree. Hence **d ≤ 2δ + k**. 366.7 is the case δ = 0, k = 1 (d ≤ 1).

**Limit of 366.8 (Claude, BEWIESEN).** For d ≥ 2 the analogue of 366.7, a pivot inside T compressing 1_T to support d, is not
guaranteed. It needs a nonsingular principal submatrix of order |T| − d, and principal rank can be smaller than rank for
non-symmetric matrices.
- Example: P_TT = [[0,1,1],[0,0,0],[0,0,0]] has rank 1, P_TT1 = 0 and kernel {z₂ = z₃} of dimension 2.
- 111 is the unique kernel vector with z₁ = z₂ = 1, i.e. k = 2, d = 2 ≤ 2δ + k.
- Every 1×1 principal minor is 0, so no pivot inside T yields support 2.
For d = 1 the all-ones kernel vector forces a nonzero diagonal cofactor (step 2); that is why 366.7 works.

**Status.** 366.6–366.8 BEWIESEN; the limit example is added by Claude. Open: constructing the pivot (equivalently the exchanged
basis) without prior knowledge of T. The bound d ≤ 2δ + k constrains minimal repairs; without T it yields no algorithm. It is not
introduced as a necessary condition. Novelty against the corpus not checked; PPT and delta-matroids are classical (EXTERN). P = NP
OFFEN, nicht WIDERLEGT.

## 10. Complementarity normal form and determinantal repair query (owner, 2026-12-08; checked by Claude)

**366.9 Symmetrisation (BEWIESEN).** Put u = (z, ℓ_1(z), …, ℓ_δ(z)), v = (Pz, k_1(z), …, k_δ(z)), w = (u, v) and
Q = [[0, I_s], [I_s, 0]] (s = r + δ). Then Qw = (v, u), so w ⊙ Qw = 0 ⇔ u ⊙ v = 0 ⇔ {z ⊙ Pz = 0, ℓ_j k_j = 0}. All links
(v₁ = Pu₁, u₂ = ℓ(u₁), v₂ = k(u₁), Az = b) are affine: Lw = c. Projection to z recovers solutions. Q is a symmetric permutation
matrix.
- **Precision (Claude).** This is the classical complementarity form over F₂. G_Q is a perfect matching of 2-cycles with zero
  diagonal, so 𝒵(Q) alone is unconstrained (W(Q) = everything). The whole difficulty moves into Lw = c; 366.3/366.4 do not
  apply once affine constraints are present.
- The intersection {w ⊙ Qw = 0} ∩ {Lw = c} encodes Positive Exact-One (owner). Asymmetry is therefore not the fundamental
  obstruction.

**366.10 Selector matrices (BEWIESEN).** M(d) = I + diag(d)(P + I): row i is e_iᵀ if d_i = 0 and P_i if d_i = 1. Then
𝒵(P) = ∪_d ker M(d): z ∈ ker M(d) forces z_i = 0 or (Pz)_i = 0, and conversely take d = supp z. Also ker M(1_T) ≅ ker P_TT and
det M(1_T) = det P_TT. Each variable d_i occurs in one row only, so
~~f(d) = Σ_T det P_TT · d^T~~ (Claude, wrong ANF coefficients; owner correction 2026-12-08). Correct:
**f(d) = det M(d) = ⊕_T det((P+I)_TT) · d^T** (row i = e_i + d_i(P+I)_i, multilinear expansion), with evaluation identity
f(1_T) = det P_TT = ⊕_{S⊆T} det((P+I)_SS) (Möbius relation between the principal minors of P and of P + I).

**366.11 Determinantal repair (BEWIESEN, owner; checked).** Let g_i(d) = det M_i(d, a), where row i is replaced by aᵀ, and
H_i = (1 + f)·g_i. Then ∃ z ∈ 𝒵(P) with aᵀz = 1 ⇔ ∃ i, d ∈ {0,1}^r with H_i(d) = 1.
- (⇐) g_i(d) = 1 makes the rows ≠ i independent, so rank M(d) ≥ r − 1. f(d) = 0 then gives rank exactly r − 1 with row i
  redundant, so rowspace = span(rows ≠ i) ∌ a. Hence some z ∈ ker M(d) has aᵀz = 1; Gauss reconstructs it.
- (⇒) Take a minimal repair support T and d = 1_T. By 366.7 the nullity is 1, so f(d) = 0, and a ∉ rowspace because
  aᵀ1_T = 1. Choose i so that the rows ≠ i form a basis of the rowspace; then g_i(d) = 1.

**Precision (Claude): what the test really is.** "H_i ≢ 0 on the Boolean cube" is cube satisfiability of H_i, not formal PIT.
- Formal nonzeroness of the non-multilinear product is not equivalent: e.g. d(1 + d) is formally nonzero but vanishes on the cube.
- f and g_i are multilinear, so for each of them separately formal PIT = cube nonvanishing.
  - f(0) = det I = 1, so f ≢ 0 always.
  - g_i ≢ 0 ⇔ some per-row choice (e_j or P_j, row i = aᵀ) is independent. This is a partition-matroid ∩ linear-matroid problem,
    poly by matroid intersection.
- The difficulty sits exactly in the filter (1 + f): find a per-row choice with corank exactly 1 whose rowspace misses a, i.e.
  matroid-intersection feasibility combined with a singularity constraint. Multilinearising f·g_i expands in general.
- An efficient cube test for (1 + f)g_i would solve the single linear repair query for arbitrary P (owner's implication, correct).
  As stated, the test is equivalent to that query, not a reduction to a known polynomial class.

**External (EXTERN, not read by Claude).** Chatterjee–Ghosh–Gurjar–Raj, "Characterizing and Testing Principal Minor Equivalence
of Matrices", STOC 2025, arXiv:2410.01961: deterministic poly test whether two matrices have equal principal minors. f is exactly
the principal-minor polynomial of P + I (its evaluations are those of P), so the connection is genuine. Per 366.1, 𝒵(P) ≠ {0} depends only on principal minors; the
query with a depends on more (g_i). The cited result does not provide the filtered product (owner).

**366.15 Repair channel as union convolution (owner, 2026-12-08; checked by Claude, BEWIESEN).** With f = ⊕_S α_S d^S
(α_S = det((P+I)_SS)) and g_i = ⊕_T β_T d^T, and using d^S d^T = d^{S∪T} in B_r, the repair channel B = (1+f)g_i has ANF
coefficients γ_U = β_U ⊕ ⊕_{S∪T=U} α_S β_T. Because α_∅ = 1, this simplifies to **γ_U = ⊕_{S∪T=U, S≠∅} α_S β_T** (Claude).
Repair exists ⇔ ∃U: γ_U = 1 (ANF uniqueness). B is evaluable at any point in polynomial time (two determinants over F₂), so the
query is an existence question over a polynomial-time evaluable channel ("stream" reading: decide on an implicitly represented
exponential object without listing it). The convolution can have exponentially many nonzero coefficients, so no polynomial
evaluation follows. The transfer of the principal-minor-equivalence test (Chatterjee–Ghosh–Gurjar–Raj; published result checked
by the owner, not by Claude) to this union convolution is not proved. OFFEN.

**Status.** 366.9–366.11 BEWIESEN; precisions by Claude. Open: cube test of (1 + f)g_i, i.e. singular-plus-independent selection,
for non-symmetric P; δ ≥ 2. Novelty against the corpus not checked. P = NP OFFEN, nicht WIDERLEGT.

## 11. Rectangular basis pivot and sharpened nullity bound (owner, 2026-12-08; checked by Claude)

**366.12 Rectangular pivot (BEWIESEN).** Let T be the support of a complete repair, d = dim ker P_TT and ρ = |T| − d. Choose
I, J ⊆ T with |I| = |J| = ρ and det P_IJ ≠ 0; such a submatrix always exists, unlike a principal one. New coordinates are
w = (y_I, z_J̄), where J̄ is the complement in [r]. The change is a linear bijection:
z_J = P_IJ^{-1}(y_I + P_{IJ̄} z_J̄).
- **Compression.** For z = 1_T: y_I = 0 (I ⊆ T, y_T = 0) and supp z_J̄ = T ∖ J, so wt(w) = d.
- **Normal form (precision by Claude).** Give every coordinate the partner form of its clause: partner(y_i) = z_i and
  partner(z_j) = y_j = (Pz)_j, both linear in w. Let P′ be the matrix of these partner forms. Then w ⊙ P′w = 0 encodes every
  represented clause.
  - Clauses in I ∩ J̄ appear twice; the solution set is unchanged.
  - Clauses in J ∖ I are no longer represented and become extra products z_j y_j = 0. Since J ∖ I ⊆ T ∖ I, |J ∖ I| ≤ d, so
    δ′ ≤ δ + d.
- **Example.** P_TT = [[0,1,1],[0,0,0],[0,0,0]], I = {1}, J = {2}, P_12 = 1, w = (z₂+z₃, z₁, z₃), and 111 ↦ 011 (weight 2 = d).
  Clause 2 becomes an extra condition; clause 1 is doubly represented.

**366.13 Sharpened nullity bound (BEWIESEN, owner; checked).** For an inclusion-minimal complete repair with G(0) = 0:
**d ≤ δ + k** (previously 2δ + k).
- At 1_T pick, for each product ℓ_j k_j, a vanishing factor f_j.
- On K = ker P_TT (all points admissible by 366.1) the affine system {f_j = 0, Az = b} contains 1_T and has dimension ≥ d − δ − k.
- If d > δ + k it has another point v ≠ 1_T, which is a complete repair with supp v ⊊ T. If v ≠ 0 this contradicts minimality;
  if v = 0 it contradicts G(0) = 0.
- 366.7 is the case δ = 0, k = 1. The bound is tight in the example above (δ = 0, k = 2, d = 2).

**366.14 Constructive support reduction (BEWIESEN).** Given any complete repair z: compute K, choose vanishing factors, solve the
affine system on K. If its dimension is > 0, move to another solution; it has strictly smaller support or is 0, and 0 means x_B is
already a witness. At most r rounds, Gauss per round. At termination d ≤ δ + k. Then apply 366.12: wt(w) ≤ δ + k and
δ′ ≤ 2δ + k.

**Status.** 366.12–366.14 BEWIESEN (owner; checked by Claude; partner-matrix construction and the v = 0 case made explicit).
Limit: the reduction needs a valid repair to start with. Its first polynomial construction is not proved. Novelty against the
corpus not checked. P = NP OFFEN, nicht WIDERLEGT.

## Ledger
- 2026-12-08 T366: principal-kernel form of 𝒵(P); linear repair queries ⇔ a ∉ W(P)^⊥; admissible basis for symmetric P
  (W = ∩ ker d_Cᵀ); recursion over symmetric SCC blocks with diagonal-only coupling (precision: include (0, g_i)); δ ≤ 1 decided
  exactly with witness for symmetric SCC blocks (BEWIESEN). Open: non-symmetric SCCs, δ ≥ 2.
- 2026-12-08 T366 §9: PPT invariance of z ⊙ Pz = 0 (= simultaneous basis exchange a_i ↔ b_i); minimal linear repair has nullity 1
  and becomes e_i after one pivot; nullity of minimal complete repair ≤ 2δ + k (ANF degree). Compression to support d for d ≥ 2 not
  guaranteed (counterexample). Open: pivot construction without knowing T. OFFEN.

- 2026-12-08 T366 §10: complementarity normal form w ⊙ Qw = 0, Lw = c (difficulty moves entirely into Lw = c); selector
  matrices M(d), f = principal-minor polynomial; determinantal repair query ⇔ ∃ d: (1+f)g_i = 1 (BEWIESEN). Cube test ≠ formal PIT;
  residual = matroid-intersection feasibility with corank-1 constraint. OFFEN.
- 2026-12-08 T366 §11: rectangular basis pivot (no principal minor needed) compresses a repair to weight d with δ′ ≤ δ + d;
  nullity of minimal complete repair d ≤ δ + k (sharpened from 2δ + k); constructive support reduction from any given repair
  (BEWIESEN). First construction of a repair OFFEN.
- 2026-12-08 Integrated into FINAL §10.5e: Prop 10.6w, Thm 10.6x (corrected ANF f = ⊕ det((P+I)_TT) d^T, union convolution),
  Thm 10.6y (rectangular pivot, d ≤ δ + k), Thm 10.6z (standalone compression theorem wt(w) ≤ δ + k, δ′ ≤ 2δ + k from a given repair).
  Open research question (owner): determine I, J directly from the uncertified clauses, merging repair and basis change.
- 2026-12-08 Owner: §10.5e consolidated; compression and reconstruction theorems 10.6q–10.6z are **not to be reopened**.
  Reference verified by the owner against ACM: Chatterjee–Ghosh–Gurjar–Raj, STOC 2025, pp. 1067–1078, DOI 10.1145/3717823.3718146
  (PME test; equality of symbolic determinants with rank-one coefficient matrices); paper citation updated. Next open question:
  evaluate ∨_U γ_U ≠ 0 (union convolution of f and g_i) without generating all coefficients; transfer of that proof not shown.
