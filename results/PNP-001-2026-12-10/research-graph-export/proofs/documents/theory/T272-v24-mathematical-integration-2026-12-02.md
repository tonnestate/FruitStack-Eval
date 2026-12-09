# T272 — Mathematical integration for Version 24 (owner research order, 2026-12-02)

**Scope.** This document closes the integration gap Astra identified between:
- the Universal Blow-Up Theorem;
- the extremal rank classification;
- the affine defect representation;
- quadratic phase compression;
- recursive algebraic interfaces;
- deterministic decision cost.

It is not a manuscript version. V23 is unchanged.

**Basis.** Neither V23 nor Astra's report is on the server. The basis is therefore the owner's V22 (`manuscript/PNP-001-V22-owner-2026-12-02.pdf`, whose numbering is used throughout: Thm 3.2, 3.3, 4.1, 5.1, 6.1–6.3, Prop 6.5, 7.2, 8.2) together with the items of Astra's report as quoted in the research order.

**Labels.** BEWIESEN, BEDINGT BEWIESEN (conditional on a cited result, named), WIDERLEGT, OFFEN.

**Finite checks.** One-off, small, under hard limits:
- `checks/v24_integration.py`:
  - (a) 400 normalisation instances;
  - (b) 300 branching instances;
  - (c) 60 extremal weighted counts;
  - (d) 40 colouring encodings with 5 splits each.
- `checks/primal_dual_xor.py`, reused.

No missions, no scaling.

---

## 1. Input normalisation (order §2.2)

**Setting.** A general instance is a list of clauses E(a, b, c). The arguments are variables that may repeat, and the semantics is the integer equation a + b + c = 1.

**Procedure N.** Repeat until nothing changes:
1. **Satisfied clause.** If one argument is forced to 1, force every other argument to 0 and delete the clause. If two or more arguments are forced to 1, output UNSAT.
2. **Drop zeros.** Delete arguments forced to 0.
3. **Repeated variable.** If a variable occurs at least twice among the remaining arguments, force it to 0, since 2x ≤ 1. Consequences:
   - E(x, x, y) forces x = 0, and then y = 1 by rule 5;
   - E(x, x, x) is UNSAT, since 3x = 1 has no Boolean solution.
4. **Empty clause.** If no argument remains, output UNSAT.
5. **Unary clause.** If exactly one distinct free argument remains, force it to 1.

At the end, keep the clauses with 2 or 3 distinct free variables, remove duplicate clauses, and record:
- the forced map φ;
- the set R of free variables that occur in no remaining clause.

**Proposition 1.1 (normalisation; BEWIESEN, VERIFIED 400/400 against brute force).** N runs in polynomial time, at most n forcing rounds. It outputs either UNSAT or a set F′ of clauses on distinct variables of arity 2 or 3, together with φ and R, such that:
- (i) the solutions of F correspond bijectively to (solutions of F′) × {0,1}^R, extended by φ, so in particular #F = 2^{|R|} · #F′;
- (ii) every solution of F′ lifts to a witness of F in linear time;
- (iii) F′ meets the hypotheses of V22 §3: each clause has at most three distinct variables and none is empty. A binary clause is the incidence row x + y = 1.

So Lemma 3.1 and Thms 3.2 and 3.3 apply to F′ verbatim. The unary and binary clauses that V22 §5.1 mentions are exactly the forced and weight-two rows produced here.

*Proof.* Each rule replaces the clause set by an equivalent one under the integer semantics, and forced values are recorded. Rule 3 is valid because a variable occurring k ≥ 2 times contributes kx ≤ 1. Rule 1 is valid because a forced 1 saturates the clause. Each forcing removes a variable, so there are at most n rounds of polynomial cost. Variables outside every remaining clause are unconstrained, which gives the factor 2^{|R|}. ∎

## 2. Fibonacci branching and the combined bound (order §2.1)

Setting (V22 §5.1): after elimination, every residual defect j is a forbidden pair (u_j, v_j) = (a_j, b_j) of two linear forms that are independent on the current affine space. Let ρ be the rank of all residual forms.

**Lemma 2.1 (codimension ≤ 2 is hereditary; BEWIESEN, assertion checked in every node).** For every affine A′ ⊆ A, every defect has codimension ≤ 2 in A′.

*Proof.* A′ ⊆ A satisfies the clause row x_a + x_b + x_c = 1. So the three pins x_a = x_b = x_c = 1 have at most two independent restrictions (V22 Thm 5.1). ∎

**Theorem 2.2 (Fibonacci branching; BEWIESEN, VERIFIED 300/300: exact decision and leaves ≤ F_{ρ+1}).** Branch on a residual defect using the disjoint decomposition

{u ≠ a} ⊔ {u = a, v ≠ b}

of the complement of {u = a, v = b}, and re-run the elimination of V22 Thm 5.1 in each branch. Then the number of leaves L(ρ) satisfies

L(ρ) ≤ L(ρ−1) + L(ρ−2),  L(0) = L(1) = 1,

so L(ρ) ≤ F_{ρ+1} ≤ φ^ρ, and T(F) ≤ O*(φ^ρ) with φ = (1+√5)/2. The algorithm is deterministic, runs in polynomial space, and constructs a witness at a SAT leaf.

*Proof.*
1. The two branches are disjoint and together cover all allowed values, so the search is exact.
2. u is a residual form. Restricting to {u = a+1} makes u constant, so the rank of the residual forms drops by exactly 1. Restricting to {u = a, v = b+1} drops it by exactly 2, because u and v are independent.
3. The subsequent eliminations add equations or delete defects. Neither increases the rank, and by Lemma 2.1 no defect of codimension 3 appears. So the measure ρ never increases.
4. If ρ ≤ 1, no defect of codimension 2 can exist, since it would need two independent forms. Elimination therefore decides the node, giving L(0) = L(1) = 1.
5. A node with a codimension-2 defect has ρ ≥ 2 and two children with measures ≤ ρ−1 and ≤ ρ−2. The recurrence follows, and each node costs poly(N). ∎

**Literature (verified from the full text of arXiv:2108.05914, §1.2.1 and Thm 2).** Arvind–Guruswami [AG21, AG22] give the following for 2-Sub-SAT with subspace dimension r:
- a deterministic branch-and-bound in O*(3^{r/2});
- "a simple deterministic branching algorithm with O*(((1+√5)/2)^r) runtime", based on the Monien–Speckenmeyer-type k-SAT branching;
- a **randomized** algorithm in O*(1.5^r);
- a deterministic algorithm in O*(Σ_{i≤t} C(n,i)) in the codimension t;
- a randomized algorithm in O*(1.4312^n).

The residual problem (5.2) is a 2-Sub-SAT instance with r = ρ. **Theorem 2.2 is therefore the known deterministic φ^r algorithm, specialised. No priority is claimed.** What is new is only its use on the paired-port residual after Exact-One elimination, together with Lemma 2.1.

**Theorem 2.3 (combined bound; BEWIESEN).** For every instance not decided by elimination,

T(F) ≤ O*( min{ 2^{⌊n/2⌋}, φ^ρ, 2^{2m−ρ}, 2^h } ) = O*( min{ φ^ρ, 2^{2m−ρ}, 2^h } ),

because ρ ≤ d ≤ ⌊n/2⌋ (V22 Thm 3.2; elimination only lowers d), so φ^ρ ≤ φ^{⌊n/2⌋} < 2^{⌊n/2⌋}. **The term 2^{⌊n/2⌋} is redundant.** In terms of the compressed variable count n,

T(F) ≤ O*(φ^{n/2}) = O*(1.2720^n) = O*(2^{0.3471 n}).

The worst case of the middle two terms is at ρ log₂φ = 2m − ρ:

T(F) ≤ O*(2^{γm}), γ = 2 log₂φ / (1 + log₂φ) = 0.81954… ≈ 0.8195.

This confirms Astra's value. The old value γ = 2 log₂3 / (2 + log₂3) ≈ 0.8842 is superseded.

*Proof.* Combine Thm 2.2 with V22 Thms 6.1 and 6.2, and evaluate the balance point. ∎

Comparison: for Exact-3-SAT, [BMS03] give O(2^{0.1379n}) in the number of input variables. Our 2^{0.3471n} is weaker in that parameter and is not presented as a faster general Exact-3-SAT algorithm.

## 3. Exact counting in the extremal rank class (order §2.3)

**Corollary 3.1 (BEWIESEN, VERIFIED 60/60 including original multiplicities).** In the equality case n = 2r of V22 Thm 3.3, the reduced count is a product over the cycle components:
- **ordinary cycle C_ℓ:** Z(C_ℓ) = tr[[1,1],[1,0]]^ℓ, the Lucas number L_ℓ, equal to the number of matchings of C_ℓ;
- **triangle with its extra singleton clause:** Z = 3;
- **duplicate rows:** factor 1.

So #F′ = Π_{cycles} L_ℓ · 3^{#triangles}. This is computable with O(n) integer operations on O(n)-bit numbers.

*Proof.*
- On a component, a solution chooses an edge set M, the edge variables equal to 1. Every vertex row requires that at most one incident edge is chosen and that the singleton is 1 exactly when none is. So M is a matching, and the singletons are determined.
- Matchings of C_ℓ are counted by the transfer matrix over consecutive edges, with adjacent edges not both chosen, giving the trace formula.
- For a triangle, the extra clause s₁ + s₂ + s₃ = 1 requires exactly one unmatched vertex. Of the 4 matchings of C₃, the empty matching leaves three unmatched vertices and is excluded; the three single edges remain.
- Components have disjoint variables, so the counts multiply. ∎

**Corollary 3.2 (original count before compression; BEWIESEN, VERIFIED).** Let w_x be the size of the class of identical original columns behind compressed variable x (Lemma 3.1). Then the original count is the weighted count with weight w_x for x = 1:
- **cycle:** Z_w(C_ℓ) = tr Π_{i=1}^{ℓ} [[w_{s_i}, w_{e_i}], [1, 0]], where the state is "edge e_{i−1} chosen";
- **triangle:** Z_w = Σ_{i} w_{e_i} · w_{s_{opp(i)}};
- the result is multiplied by 2^{#unused} and by the factor 2^{|R|} of Prop 1.1.

All entries are positive integers ≤ n, so bit lengths are O(n log n) and the count is polynomial.

*Proof.* Lemma 3.1 gives #original = Σ_{u∈W(F′)} Π_J |J|^{u_J}. Insert the weights into the transfer recursion. ∎

## 4. The colouring encoding: ρ, h and the algebraic interface (order §3)

**Setting.** G = (V, E) is simple, with no isolated vertices and |E| ≥ 1. It carries the canonical encoding of V22 §2.2:
- vertex clauses (x_{v,0}, x_{v,1}, x_{v,2});
- edge clauses (x_{u,c}, x_{v,c}, y_{uv,c}).

Its size is n = 3|V| + 3|E| and m = |V| + 3|E|.

**Theorem 4.1 (rank and phase identities; BEWIESEN, VERIFIED 40/40).**
1. **Compression is idle.** No two columns are equal:
   - y-columns have weight 1 and lie in distinct clauses;
   - x-columns have weight 1 + deg v ≥ 2;
   - x_{v,c} and x_{v,c′} lie in different edge clauses;
   - x-columns of different vertices lie in different vertex clauses.

   Without the hypothesis, an isolated vertex has three equal x-columns. Lemma 3.1 then merges them into a unary clause and the identities change.
2. **Parity rank.** The rows are independent: edge rows have private slacks, and vertex rows have disjoint supports. So r = |V| + 3|E| and d = n − r = 2|V|. The tangent space of 𝒜 is the F₂-kernel K_G ≅ ⊕_v T_v with T_v = {a+b+c = 0} ⊂ F₂³, which is V22 §2.2 over F₂.
3. **Elimination is idle.** Parametrise 𝒜 by t_v = (x_{v,0}, x_{v,1}). Then x_{v,2} = 1 + x_{v,0} + x_{v,1} and y_{uv,c} = 1 + x_{u,c} + x_{v,c}.
   - The vertex defect pins (x_{v,0}, x_{v,1}) = (1,1).
   - The edge defect (uv, c) pins (x_{u,c}, x_{v,c}) = (1,1), with forms in the distinct blocks T_u*, T_v*.

   All defects have codimension exactly 2, so V22 Thm 5.1 removes none.
4. **ρ = 2|V|.** The vertex defects alone span ⊕_v T_v*.
5. **h = m = |V| + 3|E|.** In the coordinates a_v = x_{v,0} and b_v = x_{v,1}, the phases are:
   - q_v = a_v b_v;
   - q_{uv,0} = a_u a_v;
   - q_{uv,1} = b_u b_v;
   - q_{uv,2} = (1+a_u+b_u)(1+a_v+b_v).

   The monomial a_u b_v occurs only in q_{uv,2}, since G is simple. Then a_u a_v occurs only in q_{uv,0} among the remaining phases, b_u b_v only in q_{uv,1}, and a_v b_v only in q_v. Triangular elimination over these witnesses gives linear independence.

   There is no dependence between vertex and edge phases (item 4 of the order), none among the three phases of one edge (item 3), and none among vertex phases (item 2), for every admissible graph (item 5).
6. **Hence:** 2m − ρ = 6|E|, h = m, and Theorem 2.3 gives φ^{2|V|} = 2.618^{|V|} for colourings.

The value 2.618^{|V|} beats the trivial 3^{|V|} but is far weaker than dedicated 3-COL algorithms. For example, Beigel–Eppstein give O(1.3289^{|V|}); this is cited from memory and not verified in this session.

**Theorem 4.2 (exact algebraic interface; BEWIESEN, VERIFIED on 200 splits).** Take an edge partition E = E_A ⊔ E_B with middle set S = V(E_A) ∩ V(E_B). Each **edge bundle**, the three defects of one edge, is a leaf factor. Each vertex factor q_v is placed on a side containing an edge at v (the *homing rule*, always possible since there are no isolated vertices). Then

U_A ∩ U_B = ⊕_{v∈S} T_v*  and  **λ(A, B) = 2|S|.**

*Proof.*
- An edge bundle at uv spans T_u* ⊕ T_v*, since x_{u,0} and x_{u,1} are forms of the c = 0 and c = 1 defects.
- A vertex factor spans T_v*. Under the homing rule it adds nothing new.
- So U_A = ⊕_{v∈V(E_A)} T_v* and likewise for U_B. Subspaces that are direct sums of the same coordinate blocks intersect blockwise. ∎

Further points:
- **The homing rule is necessary (WIDERLEGT without it).** Put the vertex factor of some v ∉ S on the side with no edge at v. Then T_v* lies in both spans and λ = 2|S| + 2.
- **Basis invariance (BEWIESEN).** U_A and U_B are spans of forms on the tangent space. Their intersection is intrinsic, so λ is invariant under every invertible linear or affine change of the coordinates z. The basis B of V22 §2.2 does not enter λ.
- **Single-defect leaves (BEWIESEN, VERIFIED).** Allow the three colour defects of an edge to be separated. For each vertex, U_X^v is spanned by a subset of the three nonzero vectors of T_v*, so its dimension is 0, 1 or 2. The vertex factor gives one side all of T_v*. Hence

  |S′| ≤ λ(X, Y) ≤ 2|S′|,

  where S′ is the set of vertices with defects on both sides.

**Theorem 4.3 (widths; BEWIESEN except where marked).** Let w_alg be the minimum over factor-respecting branch decompositions with single-defect leaves of max_t λ_t, and let bw(G) ≥ 2 be the branch-width.
- (i) **Edge-bundle decompositions with homing:** min max λ = 2 bw(G), an equality (Thm 4.2).
- (ii) **General:** bw(G) ≤ w_alg ≤ 2 bw(G).
  - Upper bound by (i).
  - Lower bound: delete all leaves except one colour-0 defect per edge and suppress degree-2 nodes. This gives an edge branch decomposition of G whose middle sets are subsets of the S′_t. Then use λ_t ≥ |S′_t|.
- (iii) **Universal Blow-Up (BEDINGT BEWIESEN on the Robertson–Seymour inequality bw ≤ tw+1 ≤ ⌊3bw/2⌋, cited from memory).** tw(G[K₂]) = 2 tw(G) + 1 [T], hence

  (tw(G[K₂]) + 1)/3 ≤ w_alg ≤ tw(G[K₂]) + 1.

  The *same* blocks appear on both sides:
  - geometrically, the vertex v carries the 2-element block S_v of G[K₂] ↪ H_B;
  - algebraically, it carries T_v* with dim T_v = 2.

  λ(A, B) = 2|S| is exactly the number of blow-up vertices over the middle set. This is the mathematical link between the Universal Blow-Up Theorem and the interface algebra.
- (iv) **ρ and h are global sizes, not widths:** ρ = 2|V| ≥ λ_t and h = m. They bound one-shot evaluation (Thm 2.3), not separators.
- (v) **Work.** V22 Prop 7.2 with (i) gives O*(2^{2·2bw(G)}) = O*(16^{bw(G)}) for 3-COL via this route. That is weaker than RGB orbit tables of size K(|S|) ≤ 3^{|S|}/6 + 1 (V15 Thm 9.33) and the standard 3^{tw} DP.

  Small width is **sufficient** for polynomial work. It is **not necessary**: V22 Thm 4.1 gives bipartite expanders with bw = Θ(|V|) and linear decision.

| Quantity | Relation | Type |
|---|---|---|
| λ (edge bundles, homing) vs 2\|S\| | equality | BEWIESEN |
| w_alg vs bw(G) | bw ≤ w_alg ≤ 2bw | BEWIESEN (bounds) |
| w_alg vs tw(G[K₂]) | (tw+1)/3 ≤ w_alg ≤ tw+1 | BEDINGT (RS inequality) |
| ρ, h, d | 2\|V\|, \|V\|+3\|E\|, 2\|V\| | equalities, BEWIESEN |
| actual decision work vs w_alg | O*(2^{2w_alg}) upper bound; no lower bound | sufficient, not necessary |

## 5. Phase spaces inside the recursion (order §4)

**Target:** per node, 2^{w_t} → 2^{min(w_t, h_t)}.

**Proposition 5.1 (hybrid node evaluation; BEWIESEN).** In V22 Prop 7.2, the table R_t ⊆ I_t* can be produced in either of two ways:
- (a) by merging the children's tables, at cost 2^{2w_t} poly;
- (b) directly: for each of the 2^{w_t} values ω ∈ I_t*, restrict the subsystem below t to the affine condition "restriction = ω". That condition consists of w_t linear equations, so elimination stays exact. Then decide the restricted subsystem by Thm 2.3. The cost is poly · min(φ^{ρ_t}, 2^{2m_t−ρ_t}, 2^{H_t}), where H_t is the phase dimension of **all** defects below t.

So the per-node work is

2^{w_t} · min(2^{w_t}, φ^{ρ_t}, 2^{2m_t−ρ_t}, 2^{H_t}) · poly.

The table size, and hence the memory, stays 2^{w_t}. The bit lengths are those of Thm 2.3. Composition closure is automatic, because the interface object is still R_t.

**The local version is OFFEN, and it is as strong as the target.** Let h_t be the number of phases *introduced at node t*. For colouring encodings with edge-bundle trees, h_t ≤ 4 at every node (Thm 4.1). A bound 2^{O(min(w_t, h_t))} per node would therefore decide 3-COL in polynomial time and give P = NP. No existing result implies it.

The precise obstruction:
- Partial sums of affine-quadratic phase functions stay affine-quadratic: they have the form ±2^k · [affine] · (−1)^{quadratic} (stabilizer closure, [DD03, AG04]).
- But a node's function is a *sum* of such terms, indexed by the span of all phases below it (2^{H_t} terms; V22 Thm 6.2 grouping).
- Terms that coincide after summing out internal coordinates may be merged, but no bound on the number of distinct boundary terms is known.
- Conversely, an arbitrary table on F₂^{w_t} needs up to 2^{w_t} such terms.

**Recommendation:** adopt Prop 5.1 (cumulative H_t). Do not pursue the local replacement without a new idea: it is an instance of (EVAL) and Prop 8.2.

## 6. Classical vs. generic quantum cost (order §5)

**Quantum side (BEWIESEN from cited primitives [BHMT02]).**
- **State preparation:** ρ Hadamards.
- **Oracle:** compute the h basis phases q_i(t) into h ancillas using H, Z, CZ and CCZ gates (V22 Prop 6.5), take their OR into a flag, and uncompute. That costs poly(ρ + h) gates.
- **Search:** amplitude amplification with unknown count gives O*(2^{ρ/2} / √(#t)) expected for SAT. Certifying UNSAT with bounded error needs Θ*(2^{ρ/2}). So T_Q = O*(2^{ρ/2}), which is bounded-error rather than deterministic.

**Comparison (BEWIESEN, exponents up to poly).** The classical bound T_C = O*(min{φ^ρ, 2^{2m−ρ}, 2^h}) satisfies T_C ≤ T_Q exactly when:
- 2m − ρ ≤ ρ/2, i.e. **ρ ≥ 4m/3**; or
- **h ≤ ρ/2**.

The term φ^ρ never qualifies, since log₂φ ≈ 0.694 > 1/2. The region ρ ∈ [4m/3, 2m] is nonempty, since ρ ≤ 2m.

**Colouring encodings.** ρ = 2|V|, m = |V| + 3|E| and h = m.
- ρ ≥ 4m/3 would require |V| ≥ 6|E|, impossible since |E| ≥ |V|/2.
- h ≤ ρ/2 is impossible.

So there T_Q = 2^{|V|} < T_C = φ^{2|V|} ≈ 2^{1.388|V|}. Both exceed direct Grover search over colourings, 3^{|V|/2} = 2^{0.792|V|}. The parity space 4^{|V|} contains the excluded state 111.

No general statement of quantum advantage or its impossibility is made. These are comparisons of upper bounds only.

## 7. Positioning and priority (order §6)

| Contribution | Status | Priority |
|---|---|---|
| Normalisation (Prop 1.1) | BEWIESEN | folklore (unit propagation); state as preliminaries |
| Rank bound and extremal classification (V22 Thms 3.2, 3.3) | proved in V22 | **not yet checked against the literature**; main candidate contribution, needs a targeted review (rank of 1-in-3 incidence matrices; twin-free incidence ranks) |
| Extremal counting (Cor 3.1, 3.2) | BEWIESEN | Lucas numbers for cycle matchings are classical; the corollary is a direct consequence |
| Expander separation (V22 Thm 4.1) | proved in V22 | ingredients are standard; priority of the statement unchecked |
| Fibonacci branching (Thm 2.2) | BEWIESEN | **known** [AG21 §1.2.1]; attribute, no priority |
| Combined bound, γ ≈ 0.8195, redundancy of 2^{⌊n/2⌋} (Thm 2.3) | BEWIESEN | an elementary combination of known algorithms |
| ρ = d = 2\|V\|, h = m (Thm 4.1) | BEWIESEN | elementary; new as stated, but of low weight |
| λ = 2\|S\|, w_alg bounds, blow-up link (Thms 4.2, 4.3) | BEWIESEN / BEDINGT | the identity is elementary; its value lies in the integration |
| Hybrid node evaluation (Prop 5.1) | BEWIESEN | straightforward combination |

**Title and architecture.** Thm 4.3(iii) gives an exact mathematical link: one block T_v per vertex of dimension two, behind both G[K₂] ↪ H_B and λ = 2|S|. This justifies a common architecture for the colouring encoding. For general Exact-One instances there is no blow-up analogue: the Universal Blow-Up Theorem concerns the colouring kernel only. The title is defensible if V24 states the integration theorem with this scope.

## 8. Recommendation for V24

**Adopt:**
1. Prop 1.1 (normalisation), as a preliminary section before V22 §3.
2. Thm 2.2, attributed to [AG21], and Thm 2.3 with γ = 0.8195, dropping the redundant 2^{⌊n/2⌋} term (or keeping it with the remark ρ ≤ ⌊n/2⌋).
3. Cor 3.1 and 3.2 (exact and weighted counting in the extremal class).
4. Thm 4.1 (ρ, h, d for colourings) and Thms 4.2–4.3 (λ = 2|S|, homing rule, width bounds, blow-up link). This is the integration core.
5. Prop 5.1 (hybrid node evaluation), with the explicit statement that the local phase replacement is open and as strong as the target.
6. §6 as a short remark comparing parameter regions.

**Do not pursue:**
- the local 2^{w_t} → 2^{h_t} replacement (§5);
- further deterministic branching constants for 2-Sub-SAT (literature territory; [AG21] has a randomized 1.5^r);
- claims of quantum advantage;
- width or phase parameters as *necessary* conditions (refuted by V22 Thm 4.1).

The general open problem remains as delimited by V22 Prop 8.2.

## References used here (beyond V22)

- [AG21] V. Arvind and V. Guruswami, *CNF Satisfiability in a Subspace and Related Problems*, IPEC 2021, https://doi.org/10.4230/LIPIcs.IPEC.2021.5; arXiv:2108.05914, §1.2.1 and Thm 2 (read from the full text, 2026-12-02).
- [AG22] Same authors and title, Algorithmica 84 (2022), 3276–3299, https://doi.org/10.1007/s00453-022-00958-4.
- [BMS03], [T], [DD03], [AG04], [BHMT02]: as in V22.
- Cited from memory and not verified here:
  - Robertson–Seymour, Graph Minors X (bw ≤ tw+1 ≤ ⌊3bw/2⌋);
  - Monien–Speckenmeyer (k-SAT branching);
  - Beigel–Eppstein (3-COL in O(1.3289^n)).
