# T267 — Expander separation: exponential realised RGB signatures, polynomial decision (owner order 2026-12-02)

Labels as in T183. FROM MEMORY marks recalled literature. Local identity check: `checks/expander_separation_lemma.py` (no scaling).

**Independent verification (2026-12-02):** a fresh referee agent checked the proof by hand.
- Verdict: VERIFIED for Lemmas 267.1–267.3 and the q_t bound.
- Corrections applied: the constant, q ≥ i/4, the citation (Morgenstern instead of LPS), and the scope of the work claim.

## Setting

- G = (V, E) is a finite simple graph.
- A **full edge-based branch decomposition** is a tree 𝒯 in which:
  - every internal node has degree 3;
  - the leaves are in bijection with E.
- Each tree edge t splits E into E′ and E ∖ E′. Its **middle set** is S_t = {vertices incident to an edge of E′ and to an edge of E ∖ E′}.
- This is the live boundary B_H of the composition node H whose leaves are E′, as in V14 Thm 9.24 / V15 Thm 9.33, with each vertex eliminated after its last edge.
- The **realised signature** at t is

  q_t := #{ equality partition of c|_{S_t} : c a proper 3-colouring of (V(E′), E′) }.

## Lemma 267.1 (PROVED; VERIFIED locally on 2218 pairs)

**Statement.** If G is bipartite, then for every E′ ⊆ E with middle set S:

q ≥ i_G(S)/4,

where i_G(S) is the number of independent sets of G contained in S.

*Proof.*
1. Let (A, B) be a bipartition of G. For an independent set I ⊆ S of G, define c_I(x) = 3 for x ∈ I, c_I(x) = 1 for x ∈ A ∖ I and c_I(x) = 2 for x ∈ B ∖ I.
2. c_I is proper on G:
   - two vertices coloured 3 are both in I, hence non-adjacent;
   - two vertices coloured 1 are both in A, and two coloured 2 are both in B, hence non-adjacent.
3. So c_I restricted to V(E′) is a proper colouring of (V(E′), E′), and its restriction to S has an equality partition π_I.
4. The labelled colouring c_I|_S determines I, as the vertices of S with colour 3. So I is either empty or exactly one block of π_I, which has ≤ 3 blocks. Hence at most 4 sets I give the same π_I.
5. Hence q ≥ i_G(S)/4. ∎ (Independent referee, 2026-12-02: VALID; sharpened from /6 to /4.)

## Lemma 267.2 (PROVED)

**Statement.** If G has maximum degree Δ_G, then every S ⊆ V contains an independent set of size ≥ |S|/(Δ_G + 1). Hence i_G(S) ≥ 2^{|S|/(Δ_G+1)}.

*Proof.* Pick greedily and delete closed neighbourhoods; each step removes ≤ Δ_G + 1 vertices of S. Every subset of an independent set is independent. ∎

For Δ_G = 4 this gives i_G(S) ≥ 2^{|S|/5}.

## Lemma 267.3 (balanced middle set; PROVED)

**Setting.**
- G is d-regular on v vertices, so |E| = dv/2.
- G is a vertex expander with constant h > 0: |N(U) ∖ U| ≥ h|U| for every U ⊆ V with |U| ≤ v/2.

**Statement.** Every full edge-based branch decomposition of G has a tree edge t with

|S_t| ≥ ε·v, where ε := h/(3(1+h)).

*Proof.*
1. *Balanced tree edge.* Weight the leaves 1 each. Every internal node has degree 3, so some tree edge splits the leaves into two sides each holding ≥ |E|/3 of them (standard centroid argument).
2. *Separation.* Let E′ be one side and S = S_t. Put:
   - U = vertices all of whose edges lie in E′;
   - W = vertices all of whose edges lie in E ∖ E′.

   Then V = U ⊔ W ⊔ S, since every vertex has an edge (d ≥ 1). There is no edge between U and W: such an edge would lie in E′ (all edges of its U-endpoint are in E′) and in E ∖ E′ (all edges of its W-endpoint are not). Hence N(U) ∖ U ⊆ S and N(W) ∖ W ⊆ S.
3. *Both sides are large.* The 2|E′| endpoints of the edges of E′ lie in U ∪ S, and each vertex carries ≤ d edges. So |U| + |S| ≥ 2|E′|/d ≥ 2|E|/(3d) = v/3. Likewise |W| + |S| ≥ v/3.
4. *Expansion.* U and W are disjoint, so one of them has ≤ v/2 vertices; call it X. Then |X| ≥ v/3 − |S| and h·|X| ≤ |N(X) ∖ X| ≤ |S|. So |S| ≥ h(v/3 − |S|), i.e. |S| ≥ h·v/(3(1+h)). This holds trivially if v/3 − |S| < 0.
5. Hence |S_t| ≥ ε·v with ε = h/(3(1+h)), independent of d. ∎ (Referee: VALID, constant corrected.)

## Theorem 267.4 (expander separation; PROVED, given the existence fact below)

**Assumed fact (FROM MEMORY).** There exist infinite families of bipartite 4-regular vertex expanders with a constant h > 0. Examples:
- random bipartite 4-regular graphs, with high probability;
- Morgenstern's Ramanujan graphs for q = 3;
- the bipartite Ramanujan graphs of Marcus–Spielman–Srivastava for every d ≥ 3.

LPS graphs are NOT examples: they require p ≡ 1 (mod 4), so none is 4-regular (referee correction). Being bipartite does not affect vertex expansion, because Cheeger's inequality uses λ₂.

**Statement.** For every such G_v on v vertices:
- (a) **Exponential realised signatures.** Every full edge-based branch decomposition (every edge-leaf composition tree of Thm 9.24/9.33) has a node with q_t ≥ 2^{εv/5}/4, where ε = h/(3(1+h)).

  Consequently, every evaluator that writes out every realised signature over such a tree has work ≥ 2^{Ω(v)} on G_v (Thm 9.33: T ≥ max q). Nothing is claimed about evaluators outside this class: other leaf models, compressed or symbolic signature sets, or deciders that never form signatures (such as the bipartite test).
- (b) **Polynomial decision.** 3-colourability of G_v, and of every bipartite graph, is decided in O(v + |E|) time with a witness: breadth-first search 2-colours it, and the answer is YES.

*Proof.*
- (a): Lemma 267.3 gives |S_t| ≥ εv. Lemmas 267.1 and 267.2 then give q_t ≥ 2^{|S_t|/5}/4.
- (b): standard. ∎

## Consequences (binding for the programme, owner order 2026-12-02)

1. **The cardinality of explicit signatures is not a lower bound on decision complexity.**
   - Exponential realised q on every full edge-based decomposition is compatible with linear-time decision.
   - "max q̂ ≤ poly" is sufficient for the explicit method (Thm 9.33 / T262.4). It is NOT necessary for polynomial decision.
   - The search for polynomial explicit signature cardinality as a necessary condition is discontinued.
2. **What remains.** The only requirement left is a uniform **symbolic** evaluator. That means a representation of the realised signature sets, or directly of the decision, whose construction, composition and evaluation costs are polynomial. Explicit enumeration is ruled out as the route. Precedents within this programme:
   - XOR / 2-SAT on cones and dominating triangles (Thms 9.22, 9.26);
   - transfer matrices (Thm 9.29, Prop 9.20);
   - bipartiteness (this theorem);
   - tensor trains in a good order (Thm 9.30).
3. **Unchanged.**
   - A uniform symbolic evaluator for *all* inputs is equivalent to P = NP (Prop 11.8).
   - Theorem 267.4 is a separation for one method class. It is not a step toward a lower bound and not a step toward P = NP.

**P = NP is NOT established. P ≠ NP is NOT established.**

## Execution note

- After the independent verification, iter31 (mission 2788c376, which asked for the realised q̂ on 4-regular graphs) was terminated on the owner's order. Its worker PID 3961665 was ended with SIGTERM.
- OwnerControl.stop was not used: it would set FruitStack globally to OWNER_STOPPED. The mission slot is free again.
- iter31 had written no result.
- Integrated into V15 as Lemmas 9.36–9.37 and Theorem 9.38 (§9.33).
