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

## Ledger
- 2026-12-08 T366: principal-kernel form of 𝒵(P); linear repair queries ⇔ a ∉ W(P)^⊥; admissible basis for symmetric P
  (W = ∩ ker d_Cᵀ); recursion over symmetric SCC blocks with diagonal-only coupling (precision: include (0, g_i)); δ ≤ 1 decided
  exactly with witness for symmetric SCC blocks (BEWIESEN). Open: non-symmetric SCCs, δ ≥ 2.
