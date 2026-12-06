# T264 — Recursive RGB-space composition (owner contract "Recursive RGB-Space Composition", 2026-12-02)

Labels as in T183. Reuses V12/V13 §2.1 (colouring encoding), Thm 1.1 (mask 0x16), Def 1.2, Thm 9.21–9.23, Prop 11.8, T262 (structural induction, UB-4 derived), T263.
FROM MEMORY marks recalled literature. Check: `checks/rgb_composition.py` (120 s, 1 GB).

## 1. One-hot colours and the S₃ quotient

A colour c ∈ {R, G, B} is the one-hot vector (x_R, x_G, x_B) with E(x_R, x_G, x_B) = 1. The vertex clause of §2.1 is exactly one occurrence of the 0x16 relation.

S₃ acts on colours by permuting the coordinate index simultaneously at every vertex. This is an automorphism of the whole §2.1 encoding:
- vertex clauses are permuted within themselves;
- edge clauses (x_uc, x_vc, s_uvc) are permuted along with their slacks.

The orbit of a colouring c: V → {0,1,2} is its **equality partition** π(c) = {c⁻¹(k) ≠ ∅}, a set partition of V into ≤ 3 blocks.

**Theorem 264.1 (orbit count; PROVED).** For n ≥ 1, the number of S₃-orbits of 3-colourings of n labelled vertices is

K(n) = (3ⁿ + 3)/6 = S(n,1) + S(n,2) + S(n,3).

*Proof (Burnside).*
- The identity fixes 3ⁿ colourings.
- Each of the 3 transpositions (a b) fixes only the colourings avoiding a and b, i.e. the constant colouring with the third colour: 1 each.
- The two 3-cycles fix no colouring for n ≥ 1.
- Hence the orbit count is (3ⁿ + 3·1 + 2·0)/6.

Orbits correspond bijectively to partitions with ≤ 3 blocks, and the Stirling numbers give:
- S(n,1) = 1;
- S(n,2) = 2ⁿ⁻¹ − 1;
- S(n,3) = (3ⁿ − 3·2ⁿ + 3)/6.

Their sum is (3ⁿ + 3)/6. ∎

VERIFIED by orbit enumeration for n = 1..10.

**Consequence (PROVED).** K(n) ≥ 3ⁿ/6. The quotient by the fixed finite group S₃ removes exactly a constant factor (≤ 6). It does not change the exponential type of the potential state space.

## 2. Relative RGB hyperedges and their composition

An **RGB hyperedge** is H = (V_H, S_H, C_H, R_H), where:
- C_H is a set of colour constraints (edges u ≠ v) over V_H;
- R_H is a set of ≤ 3-block partitions of the interface S_H.

Semantics: Sol(H) = { π(c|_{S_H}) : c a proper 3-colouring of (V_H, C_H) }.

Operators:
- **B (edge):** S = {u, v}, R = {{u}{v}}.
- **J (join on shared vertices):** R₁ ⋈ R₂ := { π a partition of S₁ ∪ S₂ into ≤ 3 blocks : π|_{S₁} ∈ R₁, π|_{S₂} ∈ R₂ }. Side condition: internal vertices are private.
- **P (eliminate v):** R ↦ { π|_{S∖{v}} }. Side condition: v occurs in no constraint outside C_H, i.e. it is eliminated only after all its incident constraints are joined.

**Theorem 264.2 (exact composition; PROVED by structural induction, as T262.1).** Every derivation satisfies R_H = Sol(H). The graph is 3-colourable iff the root relation is {∅-partition}.

*Proof.*
- B holds by definition.
- J holds for two reasons. First, a ≤ 3-block partition of S₁ ∪ S₂ is the orbit of an absolute colouring of S₁ ∪ S₂. Second, the colourings of H₁ ⊗ H₂ are exactly the pairs of colourings of H₁ and H₂ that agree on S₁ ∩ S₂, by the private-internal side condition. Agreement of absolute colourings on S₁ ∩ S₂ projects to agreement of partitions. Conversely, partitions π₁ and π₂ with equal restriction to S₁ ∩ S₂ glue to a partition with ≤ 3 blocks iff the blocks not meeting S₁ ∩ S₂ can be matched within 3 colours. That is precisely the condition |π| ≤ 3 in the definition, and it is enumerated over all such gluings.
- P: restriction commutes with the orbit map.
- Root: S = ∅. ∎

**Relative colour permutations (PROVED).** Suppose the restriction of π₁ to the shared set S₁ ∩ S₂ uses k blocks. Then the relative permutation aligning π₂'s colours with π₁'s is fixed on those k colours and free on the rest, which gives (3 − k)! alignments:
- k = 2 or 3: 1 alignment;
- k = 1: 2 alignments;
- k = 0: 6 alignments.

The join enumerates exactly these alignments. When the intersection uses all colours present, the gluing is unique.

VERIFIED: 300 random graphs (v ≤ 9) with random edge order. The decision agrees with brute force, and q ≤ K(|S|) held at every join.

## 3. Work: the RGB form of UB-4

**Theorem 264.3 (PROVED).** Use explicit sorted relations and sort-merge joins on the shared vertices (T262.2). For every derivation 𝒟 of G:

T(G) ≤ T_construct(𝒟) + poly(N) · Σ_{H∈𝒟} q̂_H, with q̂_H ≤ K(|S_H|) = (3^{|S_H|} + 3)/6,

where q̂_H counts the realised (pre-projection) interface partitions. Every evaluation writes every R_H, so T(G) ≥ max_H q_H.

Hence, exactly for this method:

polynomial on all G ⇔ a uniform poly-time construction of 𝒟 with max_H q̂_H ≤ poly(N).

**Corollary 264.4 (when composition avoids the global product; PROVED).** If 𝒟 has max_H |S_H| ≤ log₃(6·N^c − 3), then T ≤ T_construct + poly(N)·N^c·|𝒟|.

Since |𝒟| ≤ 3e + v, logarithmic interfaces give polynomial work. This recovers bounded-treewidth 3-colouring at base 3 with the factor 1/6 (FROM MEMORY: treewidth DP, 3^{tw}·poly).

**Proposition 264.5 (interfaces on expanders; PROVED from cited facts).** If every vertex is eliminated after its last edge, the interfaces of a binary composition tree with edges at the leaves are exactly the edge-boundaries ∂(E′) of the subtrees. The tree is therefore a branch decomposition, so

max_H |S_H| ≥ bw(G) ≥ (2/3)(tw(G) + 1)

(Robertson–Seymour, FROM MEMORY). For bounded-degree expanders, tw(G) = Θ(v) (FROM MEMORY), and 3-colourability is NP-complete on 4-regular graphs (FROM MEMORY). So on that class **every** composition tree has an interface of linear size, and the bound K(|S_H|) is 3^{Θ(v)}.

What is NOT proved: that the *realised* q̂_H at those interfaces is superpolynomial. K is only an upper bound. Example: on cones (V12 Thm 9.22) the apex fixes the S₃ orbit and every relation collapses to an XOR coset of size ≤ 2^{rank deficit}.

**Measurement (VERIFIED finite, `checks/rgb_realised_q.py`).** Random 4-regular graphs, v = 8..14, BFS order:

| v | max realised q | max \|S\| | K(\|S\|) |
|---|---|---|---|
| 8 | 30 | 6 | 122 |
| 10 | 60 | 7 | 365 |
| 12 | 127 | 7 | 365 |
| 14 | 74 | 7 | 365 |

So the realised relations are 8–35 % of K. One graph per size and finitely many orders: no growth law is inferred.

## 4. Integration with XOR, matching, occupancy and the rank classification

**Proposition 264.6 (rank data of the RGB encoding; PROVED, VERIFIED).** Take a graph with v vertices, e edges and minimum degree ≥ 1. Its §2.1 encoding is twin-free with:
- n = 3v + 3e;
- r = v + 3e;
- d = 2v;
- Δ = 3e − v ≥ v/2.

*Proof.* Private edge slacks make the edge rows independent, and the vertex rows have disjoint supports. Twin-freeness is as in Thm 9.22.

Consequences:
- **Extremal class.** RGB encodings never meet the Δ = 0 class of Thm 9.21, since Δ ≥ v/2.
- **Comparison of potentials.**
  - The parity fallback (RB-4) has 2^{d} = 4^{v} candidates. These are the odd-weight vertex states 100, 010, 001 and 111.
  - The RGB orbit space has K(v) ≈ 3^{v}/6.
  - The 0x16 mask removes 111 locally. S₃ removes the factor 6 globally.
  - Both remain exponential in v.
- **XOR.** Fixing the colour of one vertex a (one S₃ choice) leaves each neighbour of a a binary choice y_u; adjacent neighbours of a satisfy y_u ⊕ y_w = 1. This is Thm 9.22 when a is universal. In general the binary layer covers only N(a); the remaining vertices stay ternary.
- **Matching.** Degree-≤ 2 variables are the edge slacks only. The colour ports x_vc have degree 1 + deg(v). So Thm 3.2 and T263.7 apply only to vertices of degree ≤ 1; T263.7 gives 2^{3·#{deg ≥ 2}}, which is worse than K(v).
- **Occupancy.** No twins exist in the encoding (Prop 264.6), so occupancy compression is idle. S₃ is the only symmetry exploited, and it is global and of constant order.

## 5. Existence, potential space and evaluation time (owner item 8)

| Layer | Quantity | Cost |
|---|---|---|
| Time-independent existence (Def 1.2) | the partition set Sol(G) and the decision bit | τ_exist = 0 by convention; no machine time |
| Potential state space | K(v) = (3^v + 3)/6 orbits; for an interface S, K(\|S\|) | exponential; never materialised |
| Actual deterministic evaluation | Σ_H q̂_H over the executed derivation, plus construction | Theorem 264.3; polynomial ⇔ realised q̂ polynomial |

## 6. Result

- The RGB composition calculus is **exact** (264.2). Its work law is **derived, not assumed** (264.3). It avoids the global product exactly when the realised interface relations are polynomial (264.4).
- **The precise unresolved inference.** A uniform polynomial-time choice of composition tree such that max_H q̂_H ≤ poly(N) on every graph. By Prop 264.5, this must hold on bounded-degree expanders, where every interface is linear and the a-priori bound is 3^{Θ(v)}/6.
  - This is (U) of T261 in RGB form.
  - Via the 3-COL ↔ Positive 1-in-3 reductions it is equivalent, for this method class, to the polynomial-work question of Prop 11.8.
- **P = NP is NOT established. P ≠ NP is NOT established.**
