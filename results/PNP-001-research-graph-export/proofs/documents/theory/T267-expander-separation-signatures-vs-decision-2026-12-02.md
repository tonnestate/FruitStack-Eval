# T267 — Expander separation: exponential realised RGB signatures, polynomial decision (owner order 2026-12-02)

Labels as in T183. FROM MEMORY marks recalled literature. Local identity check: `checks/expander_separation_lemma.py` (no scaling).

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

q ≥ i_G(S)/6,

where i_G(S) is the number of independent sets of G contained in S.

*Proof.*
1. Let (A, B) be a bipartition of G. For an independent set I ⊆ S of G, define c_I(x) = 3 for x ∈ I, c_I(x) = 1 for x ∈ A ∖ I and c_I(x) = 2 for x ∈ B ∖ I.
2. c_I is proper on G:
   - two vertices coloured 3 are both in I, hence non-adjacent;
   - two vertices coloured 1 are both in A, and two coloured 2 are both in B, hence non-adjacent.
3. So c_I restricted to V(E′) is a proper colouring of (V(E′), E′), and its restriction to S has an equality partition π_I.
4. The labelled colouring c_I|_S determines I, as the vertices of S with colour 3. The partition π_I has at most 3 blocks. It is the image of at most 3! = 6 labelled colourings of S with colours {1, 2, 3}, namely the relabellings, so at most 6 sets I give the same π_I.
5. Hence q ≥ i_G(S)/6. ∎

## Lemma 267.2 (PROVED)

**Statement.** If G has maximum degree Δ_G, then every S ⊆ V contains an independent set of size ≥ |S|/(Δ_G + 1). Hence i_G(S) ≥ 2^{|S|/(Δ_G+1)}.

*Proof.* Pick greedily and delete closed neighbourhoods; each step removes ≤ Δ_G + 1 vertices of S. Every subset of an independent set is independent. ∎

For Δ_G = 4 this gives i_G(S) ≥ 2^{|S|/5}.

## Lemma 267.3 (balanced middle set; PROVED)

**Setting.**
- G is d-regular on v vertices, so |E| = dv/2.
- G is a vertex expander with constant h > 0: |N(U) ∖ U| ≥ h|U| for every U ⊆ V with |U| ≤ v/2.

**Statement.** Every full edge-based branch decomposition of G has a tree edge t with

|S_t| ≥ ε·v, where ε := h/(6(1+h)).

*Proof.*
1. *Balanced tree edge.* Weight the leaves 1 each. Every internal node has degree 3, so some tree edge splits the leaves into two sides each holding ≥ |E|/3 of them (standard centroid argument).
2. *Separation.* Let E′ be one side and S = S_t. Put:
   - U = vertices all of whose edges lie in E′;
   - W = vertices all of whose edges lie in E ∖ E′.

   Then V = U ⊔ W ⊔ S, since every vertex has an edge (d ≥ 1). There is no edge between U and W: such an edge would lie in E′ (all edges of its U-endpoint are in E′) and in E ∖ E′ (all edges of its W-endpoint are not). Hence N(U) ∖ U ⊆ S and N(W) ∖ W ⊆ S.
3. *Both sides are large.* The edges of E′ have all their endpoints in U ∪ S, and each vertex carries ≤ d edges. So |U| + |S| ≥ |E′|/d ≥ |E|/(3d) = v/6. Likewise |W| + |S| ≥ v/6.
4. *Expansion.* One of U and W has ≤ v/2 vertices; call it X. Then |X| ≥ v/6 − |S| and h·|X| ≤ |N(X) ∖ X| ≤ |S|. So |S| ≥ h(v/6 − |S|), i.e. |S| ≥ h·v/(6(1+h)).
5. Hence |S_t| ≥ ε·v. The constant does not depend on d, because step 3 uses |E′| ≥ |E|/3 = dv/6. ∎

## Theorem 267.4 (expander separation; PROVED, given the existence fact below)

**Assumed fact (FROM MEMORY).** There exist infinite families of bipartite 4-regular vertex expanders with a constant h > 0. Examples: random bipartite 4-regular graphs with high probability; explicit bipartite Ramanujan graphs (Lubotzky–Phillips–Sarnak double covers; Marcus–Spielman–Srivastava).

**Statement.** For every such G_v on v vertices:
- (a) **Exponential realised signatures.** Every full edge-based branch decomposition (every edge-leaf composition tree of Thm 9.24/9.33) has a node with q_t ≥ 2^{εv/5}/6, where ε = h/(6(1+h)). Every explicit-signature evaluation therefore has work ≥ 2^{Ω(v)} on G_v (Thm 9.33: T ≥ max q).
- (b) **Polynomial decision.** 3-colourability of G_v, and of every bipartite graph, is decided in O(v + |E|) time with a witness: breadth-first search 2-colours it, and the answer is YES.

*Proof.*
- (a): Lemma 267.3 gives |S_t| ≥ εv. Lemmas 267.1 and 267.2 then give q_t ≥ 2^{|S_t|/5}/6.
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
