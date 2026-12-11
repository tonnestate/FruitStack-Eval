# T365 — Exact-One algebraic fast-forwarding (owner order, 2026-12-08)

**Worked by** Claude (Opus 5.5). Pure derivation: no experiments, no subagents, no corpus audit (order). Status labels per CLAUDE.md;
"BEWIESEN" here = complete derivation by Claude, independent check pending.

Setting: B_n = F₂[x]/⟨x_i² − x_i⟩, F = ∧_c E(x_{c1}, x_{c2}, x_{c3}), E(a,b,c) = a ⊕ b ⊕ c ⊕ abc.

## 1. Exact-One on its plane is one product (BEWIESEN)

**Lemma 365.1.** In B_3: on the plane P = {a + b + c = 1} one has ab = ac = bc = abc and E|_P = 1 + ab. Hence
⟨E + 1⟩ = ⟨a + b + c + 1, ab⟩, and F ∈ SAT ⇔ ∃x: Ax = 1 (one row per clause) ∧ x_{c1}x_{c2} = 0 ∀c (any two variables of c).

*Proof.* c = 1 + a + b ⇒ ac = a + a + ab = ab, bc = b + ab + b = ab, abc = ab·c = ab. Then
E = a + b + (1 + a + b) + ab = 1 + ab. Boolean ideals ↔ zero sets; both ideals vanish exactly on weight-1 points (111 has ab = 1). ∎

**Corollary 365.2 (the correction terms collapse).** For x, x ⊕ d both on P (u + v + w = 0), the owner's translation
u(1+bc) + v(1+ac) + w(1+ab) + uvc + uwb + vwa + uvw reduces exactly to Δ = av + bu + uv: linear terms cancel
(u + v + w = 0, bc = ac = ab), uvw = uv(u + v) = 0, and the rest gives av + bu + uv. Cubic → quadratic, no approximation.

## 2. Trajectory fast-forwarding: exact endpoint identity (BEWIESEN)

All steps below stay on P (x₀ := p ∈ S); witnesses lie on P, so this is no restriction.

Let q_c := x_{c1}x_{c2} and B_c(d, d') := u v' + u' v, the polar form of q_c. Then
q_c(x₀ ⊕ Σ_t d_t) = q_c(x₀) ⊕ Σ_t D_{d_t} q_c(x₀) ⊕ Σ_{s<t} B_c(d_s, d_t)  (degree 2 ⇒ no terms of order ≥ 3).

**Proposition 365.3.** The accumulator (D, φ) ∈ F₂^n × F₂^m with law (D,φ)·(D',φ') = (D⊕D', φ⊕φ'⊕B(D,D')) is elementary abelian.
Over F₂, B is symmetric and B(D,D) = 0. The map (D, φ) ↦ (D, φ ⊕ q(D)) is an isomorphism onto F₂^{n+m}.
So any trajectory, however long and however it is described (straight-line program, powers, adaptive word), fast-forwards to its
endpoint in O(n + m) per composition. The endpoint depends **only on D_T**: x* = x₀ ⊕ D_T, and φ_T = q(x*) ⊕ q(x₀).

**Scope (owner correction 2026-12-08).** 365.3 is an endpoint identity for a *given* step description; it does not construct the steps and is not a free construction of D_T.

**Consequence.** Fast-forwarding is not the obstacle. The only object to construct is D_T, i.e. a point x* of the system in 365.1.
The choice of x₀ does not help: D ↦ x₀ ⊕ D is an affine bijection, so the correction system is affinely equivalent to F.

## 3. Direct construction of D_T: plane elimination + matroid transversal (BEWIESEN)

**Step E (elimination).** Gauss on Ax = 1: inconsistent ⇒ UNSAT; otherwise S = p + U. Every x_v restricts to an affine form on S
with linear part λ_v ∈ U*. Drop clauses with a variable constant 0 on S (they are satisfied). Variables constant 1 on S
(λ_v = 0) are never chosen.

**Step M (selection by matroid intersection).** On P, setting any single variable of clause c to 0 satisfies q_c = 0:
a = 0 ⇒ b + c = 1 ⇒ bc = 0 = ab. Ground set: pairs (c, v), v ∈ c, with vector λ_v.
- Partition matroid: at most one pair per clause.
- Linear matroid: the λ_v independent in U*.

A common independent set of size m (an *independent transversal*) gives m equations x_{v_c} = 0 with independent linear
parts. They are solvable for every right-hand side, so one Gauss step returns x* and D_T = x* ⊕ x₀.
Cost: Edmonds/Cunningham matroid intersection, polynomial in (n, m) [classical, from memory, not re-checked].

**Theorem 365.4 (core reduction) — = FINAL Thm 10.6b (`manuscript/PNP-001_FINAL.md` l. 3036, constructive Rado core with exact deficiency, exchange algorithm) and Cor 10.6c; re-derived here without need (owner 2026-12-08). Not new; do not redo.** Let δ(X) := rank{λ_v : v ∈ c, c ∈ X} − |X| and let X₀ be the inclusion-maximal minimiser of δ.
X₀ is computable in poly time from the final residual graph of the intersection.
1. If min δ = 0, an independent transversal exists (Rado) and x* is constructed in poly time.
2. Otherwise F ∈ SAT ⇔ the **core** (clauses X₀ on the ρ₀ = rank V(X₀)-dimensional quotient spanned by their forms) is
   satisfiable. Every core solution extends to a witness by one Gauss step.

*Proof of 2.*
- Core constraints depend only on forms in W₀ = span V(X₀).
- Maximality: for nonempty Y ⊆ complement, δ(X₀ ∪ Y) > δ(X₀), so rank(V(Y) mod W₀) > |Y|.
- By Rado in the contraction M/W₀, the periphery has an independent transversal modulo W₀.
- Its equations x_{v_c} = 0 are therefore solvable for any fixed values of W₀, i.e. for any core solution.
- Conversely, a witness restricts to a core solution. ∎

**Worked checks (derivation, not experiments).**
- Disjoint clauses: forms independent, min δ = 0, direct witness.
- Owner's T364 §11.11 instance E(a,b,c) ∧ E(a,b,d) ∧ E(a,c,d):
  - S = {(1,t,t,t)}; x_a ≡ 1 is excluded; x_b = x_c = x_d = t.
  - δ(all) = 1 − 3 = −2, so the core is all three clauses with ρ₀ = 1.
  - Core: t² = t = 0, witness (1,0,0,0). One zero serves all three clauses.
- F_G = ∧_{uv} E(z_u, z_v, s_uv):
  - S is parametrised by z; s_uv = 1 + z_u + z_v.
  - For |E| > |V| the core is the dense part. The core problem is "z_u z_v = 0 on every edge" (independent sets of G).
  - z = 0 solves it trivially. So a nonempty core is not hardness.

## 4. Where direct compression stops: the exact interaction

Outside the core, D_T is produced linearly (365.4). Inside the core, |X₀| clauses must be annihilated using only ρ₀ < |X₀|
independent directions, so every witness **reuses** zeros.
- One zero coordinate serves several clauses: the shared factor x_a in x_a x_b and x_a x_{b'}.
- Or chosen zeros are linearly dependent on S, which imposes parity conditions Σ_{c∈C} x_{v_c} = const.

Algebraically, the core ideal ⟨ℓ_c k_c : c ∈ X₀⟩ on W₀ splits along common factors (ideal quotient by a shared form):
in the Boolean ring ⟨ℓk, ℓk'⟩ = ⟨ℓ⟩ ∩ ⟨k, k'⟩ (zero set {ℓ = 0} ∪ {k = k' = 0}; ideals ↔ zero sets). Its minimal components are the minimal consistent zero-covers of
the core. The responsible interaction is therefore exactly:

> **factor sharing under linear dependence**. The products q_c have common or linearly dependent factors on S, so the transversal
> (one private zero per clause) is impossible and a *covering with reuse* is needed. The number of minimal components of the core
> ideal is the branching that no transversal/rank argument removes.

The obstruction is **not** the cubic term (it vanishes, 365.2), **not** the trajectory length (365.3), and **not** the
non-shared part of the instance (365.4).

## 5. Cost account

| Step | Cost |
|---|---|
| Gauss on Ax = 1, forms λ_v | O(nm·min(n,m)) bit operations |
| Matroid intersection, X₀ | poly(n, m) (classical) |
| Fast-forward of any trajectory (365.3) | O(n + m) per composition; no trajectory needed |
| Witness reconstruction outside the core | one Gauss step |
| Core | open: any method for "annihilate ρ₀-dim products with reuse" |

## 6. Owner extension (2026-12-08): rank invariance of witness zeros (checked by Claude)

Parametrise S: x_v(t) = α_v + a_vᵀ t. Each clause row gives a_a + a_b + a_c = 0.

**Lemma 365.5 (clause-local).** If x_a(t*) = x_b(t*) = 0, x_c(t*) = 1, then span(a_a, a_b, a_c) = span(a_a, a_b), because a_c = a_a + a_b. BEWIESEN.

**Theorem 365.6 (global rank invariance).** For every witness t* and every clause set J:
U₀(J, t*) := span{a_v : v ∈ J, x_v(t*) = 0} = U(J) := span{a_v : v ∈ J}. This follows by summing 365.5 over J. Hence every Rado
rank condition is the same on the witness-zero options as on all options. In particular the maximum transversal size is equal, and
every witness supports a maximum independent transversal made only of coordinates that vanish at t*. Two or three options per clause
give the same rank function (a_c = a_a + a_b). BEWIESEN (owner; checked).

**Corollary 365.7 (core reconstruction from one zero basis).** For the maximal minimiser K (FINAL 10.6b), the maximum transversal
inside K has size r_K = rank U(K) = |K| − δ, because K minimises rank − |X| over all X ⊆ K. By 365.6 every core witness has an
independent set B of r_K vanishing coordinates from distinct clauses, and B is a basis of the core space. The r_K equations x_v = 0
(v ∈ B) determine the core point uniquely by one Gauss step. No dependent basis and no decomposition into ideal components is needed.
BEWIESEN (owner; checked).

**Counterexample 365.8 (an arbitrary maximum intersection is not a witness).** Take F_{K4} on vertices a, b, c, d, with
s_uv = 1 ⊕ z_u ⊕ z_v. The core has 6 clauses and rank 4. Choose s_ac = 0, s_bc = 0, z_c = 0 (from edge cd), z_d = 0 (from edge ad).
- These come from distinct clauses and have independent linear parts (e_a+e_c, e_b+e_c, e_c, e_d).
- They force z = (1,1,0,0).
- Edge ab then has z_a = z_b = 1 and violates its clause.
So rank maximisation alone does not select a witness. BEWIESEN (owner; checked).

**Precision (Claude).** Every witness corresponds to a common basis B (365.7). Conversely, the point determined by B is a witness
iff the remaining |K| − r_K = δ core clauses (not covered by B) have their product q_c = 0 at that point. The B-clauses hold by
construction: one zero plus the plane gives q_c = 0. The residual is therefore exactly δ quadratic checks over the family of common
bases: the deficiency counts precisely the clauses a basis does not certify. In 365.8, δ = 2 and edge ab is one of the uncertified
clauses.

## 6a. Owner extension (2026-12-08): basis exchange and joint compensation z ⊙ (Pz) = 0 (checked by Claude)

Let B be a common basis of the core (r = |K| − δ), A_B invertible, x_B its point, and D = A_B^{-1}. Then:
- **Re-coordinatisation.** x' = x_B ⊕ Dz is a bijection from F₂^r onto the core space, and basis form i takes the value z_i.
- **Single exchange (BEWIESEN).** For z = e_i, a form ℓ = aᵀx + β changes by aᵀd_i. If ℓ(x_B) = 1 and aᵀd_i = 1, then ℓ(x') = 0.
  All other basis clauses keep z_j = 0.
- **Certified clauses (BEWIESEN).** Clause i has a_i = 0 at x_B, so on the plane exactly one of b_i, c_i is 0; call it b_i.
  In z-coordinates a_i = z_i, b_i = p_iᵀz, c_i = 1 ⊕ z_i ⊕ p_iᵀz, and Exact-One becomes z_i·(p_iᵀz) = 0. Jointly: **z ⊙ (Pz) = 0**.
  z = 0 satisfies it.
- **Uncertified clauses (BEWIESEN).**
  - A clause violated at x_B has weight 3 on the plane (weight is odd). Its condition is (1 ⊕ uᵀz)(1 ⊕ vᵀz) = 0, i.e. uᵀz = 1 ∨ vᵀz = 1.
  - A clause satisfied but not certified at x_B has condition (uᵀz)(vᵀz) = 0.
  - Both kinds must be imposed.
- **Precision (Claude): exactness, not compression.** Because z ↦ x' is a bijection, the system {z ⊙ Pz = 0, δ uncertified
  conditions} is the core problem in basis-adapted coordinates: equisatisfiable and no smaller. Any r products whose first factors
  are independent can be brought to this normal form. The specific structure lies in the normal form, not in a smaller problem class.
- **Support form (Claude, BEWIESEN).** z = 1_T solves z ⊙ Pz = 0 iff P_{TT}·1_T = 0 over F₂, i.e. every i ∈ T has an even number of
  j ∈ T with p_ij = 1. Every condition is thus a parity condition on the support T. The full core becomes: find T with
  P_{TT}1_T = 0, (u_jᵀ1_T = 1 ∨ v_jᵀ1_T = 1) for violated j, and (u_jᵀ1_T)(v_jᵀ1_T) = 0 for satisfied uncertified j. Single
  exchanges are the case |T| = 1 (admissible iff p_ii = 0).
  - If P were symmetric with zero diagonal, the admissible T would be exactly the vertex sets inducing even subgraphs of the graph
    of P (Gallai-type structure; classical, from memory). Symmetry of P is **not** derived; in general P is not symmetric.
- **Status.** Exchange rule, joint compensation equation and support form are BEWIESEN. The exact remaining interaction is the
  combination of the even-support condition P_{TT}1_T = 0, which is nonlinear in T because of the restriction to T, with the δ
  OR-conditions of the uncertified clauses. Universal successful compensation is not proved; per-clause repair must not be assumed.
  The Google claim (repair by adding implications to a fully determined basis) is refuted, because the basis must change (owner).
  Provenance: related to T363 `retract_identity` (one direction) and the exchange algorithm of FINAL 10.6b; novelty of the
  multi-direction form not checked. OFFEN, nicht WIDERLEGT.

## 6b. Owner extension (2026-12-08): cycle theorem for basis-preserving compensations (checked by Claude)

𝒵(P) = {z ∈ F₂^r : z ⊙ Pz = 0}. G_P is the directed graph with arcs i → j ⇔ p_ij = 1 (i ≠ j), and L = {i : p_ii = 0}.

**Theorem 365.9 (BEWIESEN, owner; checked).** 𝒵(P) ≠ {0} ⇔ L ≠ ∅ ∨ G_P has a directed cycle. A witness is constructed
deterministically:
- if L ≠ ∅, take e_i with i ∈ L;
- otherwise take 1_C for a shortest directed cycle C (BFS from every vertex, O(r(r + e)) ⊆ O(r³)).

The compensation is x' = x_B ⊕ A_B^{-1}1_C.
- (⇒) If all p_ii = 1 on T, every i ∈ T has odd, hence positive, out-degree in G_P[T], so G_P[T] has a cycle.
- (⇐) A shortest cycle has no chord, since a chord u → w with w ≠ succ(u) closes a shorter cycle; a reverse arc gives a
  2-cycle. So each vertex has induced out-degree exactly 1, and P_CC1_C = 1_C + 1_C = 0.

**Corollary 365.10 (minimal supports, BEWIESEN).** The inclusion-minimal nonempty admissible supports are exactly:
- singletons {i} with p_ii = 0;
- chordless directed cycles all of whose vertices have p_ii = 1. Any proper subset of such a cycle leaves a vertex with
  out-degree 0 and diagonal 1, so the cycles are minimal.

**Proposition 365.11 (coordinate elimination, BEWIESEN).** Let C* be the set of vertices on directed cycles and R the set of
vertices that can reach L ∪ C*. Then i ∉ R ⇒ z_i = 0 for all z ∈ 𝒵(P). Proof: an active vertex with diagonal 1 has an active
out-neighbour; following these ends in L or closes a cycle. Cost O(r + e) by SCCs and reverse reachability. R is already a fixed
point, since cycle vertices reach themselves.

**Corollary 365.12 (unique basis point, BEWIESEN).** If L = ∅ and G_P is acyclic, then 𝒵(P) = {0}. x_B is then the only core
point satisfying the r basis clauses, and the core (hence F, by FINAL 10.6b) is satisfiable ⇔ x_B satisfies all core clauses.
This holds independently of δ. It is a sufficient criterion that depends on the chosen basis B.

**Proposition 365.13 (continuation rule, BEWIESEN; generalised by Claude).** For any fixed partial support, write z = 1_S + w
with supp w ⊆ S̄; S need not be admissible. Then z ∈ 𝒵(P) ⇔
- (P_SS1_S) ⊕ P_{S,S̄}w = 0 (affine in w), and
- w ⊙ P′w = 0 with P′ = P_{S̄S̄} + diag(P_{S̄,S}1_S).

Proof: for i ∈ S the condition is (Pz)_i = 0; for i ∈ S̄ use w_i c_i = w_i·c_i·w_i (w_i² = w_i). For admissible S = C the
affine part is P_{C,C̄}w = 0 (owner's form). Fixing variables keeps the class "w ⊙ P′w = 0 plus affine conditions"; only the
diagonal and the affine conditions change; off-diagonal entries stay unchanged.

**Exact residual (Claude).** 365.9–365.12 decide and construct within 𝒵(P) alone. The core is 𝒵(P) ∩ (δ OR-conditions
uᵀz = 1 ∨ vᵀz = 1 for violated clauses, (uᵀz)(vᵀz) = 0 for satisfied uncertified clauses). After 365.13 the affine
conditions also enter. The cycle theorem does not extend directly to 𝒵(P) ∩ {affine conditions}: an admissible cycle need not
satisfy them, and the shortest-cycle argument has no affine analogue. The open interaction is therefore the even-support
condition intersected with affine and OR-conditions. Novelty of 365.9–365.13 against the corpus not checked. OFFEN, nicht
WIDERLEGT.

## 7. Status

- 365.1, 365.2, 365.3: BEWIESEN (Claude derivation; owner checked 365.1/365.2/365.3). 365.4 = FINAL Thm 10.6b (corpus). 365.5–365.8: owner, checked by Claude.
- Provenance: 365.1 probably T363 R(F) set-up; core reduction = FINAL 10.6b/10.6c (owner). Novelty of 365.6 against the whole corpus not verified.
- Not claimed: polynomial solution of the core. P = NP OFFEN, nicht WIDERLEGT.
- Open (option, not obligation): direct polynomial construction of a common basis B whose point also annihilates the δ uncertified core clauses.

## Ledger

- 2026-12-08 T365: Exact-One plane lemma (E|_P = 1 + ab; cubic correction → av + bu + uv); trajectory fast-forwarding exact
  and free (abelian accumulator ≅ F₂^{n+m}); direct D_T outside the Rado-critical core by Gauss + matroid intersection;
  SAT(F) ⇔ SAT(core) (BEWIESEN, check pending). Exact residual interaction: factor sharing under linear dependence
  (covering with reuse). Core solution OFFEN.
- 2026-12-08 T365 corrections + §6: 365.4 = FINAL Thm 10.6b (not new, do not redo); 365.3 is an endpoint identity, not a free
  construction. Owner: rank invariance U₀(J,t*) = U(J) (365.6), every core witness = one independent zero basis (365.7), arbitrary
  maximum intersection ≠ witness (K4, 365.8): all BEWIESEN, checked. Residual = δ uncertified clauses over common bases. OFFEN.
- 2026-12-08 T365 §6a: basis exchange via D = A_B^{-1}; joint compensation z ⊙ (Pz) = 0 plus δ uncertified conditions is an exact
  (equisatisfiable) normal form of the core; support form P_TT 1_T = 0 (even condition). Residual = even-support condition × δ
  OR-conditions. OFFEN.
- 2026-12-08 T365 §6a transfer (owner, checked by Claude): q(z ⊕ h) = q(z) ⊕ (z ⊙ Ph) ⊕ (h ⊙ Pz) ⊕ (h ⊙ Ph) over F₂, any P
  (no symmetry). With s = Pz and q stored and P column-sparse, a single exchange h = e_j touches only i = j and i ∈ supp(P_{:,j}):
  O(1 + nnz(P_{:,j})); a k-sparse h costs O(k + Σ_{j∈supp h} nnz(P_{:,j})). The δ uncertified linear forms update the same way.
  Engineering transfer to RustedDuck (incremental GF(2) validation), not implemented; provenance = classical incremental syndrome
  maintenance (bit-flipping decoders / local search break counts), no novelty claimed. No complexity consequence.
- 2026-12-08 T365 §6b: cycle theorem 𝒵(P) ≠ {0} ⇔ L ≠ ∅ ∨ cycle in G_P (constructive, O(r³)); minimal supports = diag-0
  singletons or chordless all-diag-1 cycles; elimination outside R; unique-point criterion (L = ∅, acyclic) decides the core via x_B;
  continuation rule for any fixed partial support (BEWIESEN, owner + Claude). Residual: 𝒵(P) ∩ affine ∩ OR-conditions. OFFEN.
