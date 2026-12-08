# T271 — Primal–dual XOR compensation (owner contract, 2026-12-02)

Labels as in T183. FROM MEMORY marks recalled literature.

Builds on:
- T269 (XOR-defect identity, V17 Thm 9.44);
- T270 (effective-support law, Thms 9.47–9.53);
- V12 Thm 9.18 (parity space A, d = dim A).

Check: `checks/primal_dual_xor.py`. One-off run, 300 s, 1 GB, n ≤ 11, 200 random instances, k ≤ 15. Result:
- 105 instances closed as UNSAT by elimination alone (matches brute force);
- 95 instances with every identity below exact;
- max min(d_P, d_D) = 5.

FruitStack: iter34 (bounded verification).

## 1. Recursive defect elimination

Work in A = {x : Ax ≡ 1}, after the occupancy quotient (Thm 3.1) and the matching quotient (Thm 3.2). Defect j is B_j = A ∩ {x_a = x_b = x_c = 1}, and its codimension in A is c_j ∈ {0, 1, 2, 3} or B_j = ∅.

**Procedure R.** Repeat until no rule applies:
- **(R0) c_j = 0.** Then B_j = A: every parity point violates j, so F is UNSAT.
- **(R1) c_j = 1.** Choose v ∈ {a, b, c} with x_v non-constant on A. Then B_j = A ∩ {x_v = 1}, and clause j holds on A iff x_v = 0. Replace A by A ∩ {x_v = 0} and delete j.
- **(R∅) B_j = ∅.** Clause j holds on all of A. Delete it.
- **(R2, R3) c_j ∈ {2, 3}.** Keep j as a residual constraint.

**Theorem 271.1 (exactness and cost; PROVED, VERIFIED).** Each rule preserves Sol(F) exactly, so counts and witnesses are preserved too. R stops after at most m + d rounds. Each round costs poly(N) eliminations.

*Proof.*
- By Thm 9.44, Sol = A ∖ ⋃B_j.
- (R1): A ∖ B_j = A ∩ {x_v = 0}, because B_j is a coset of codimension 1 cut out by x_v = 1.
- (R∅) and (R0) are immediate.
- Every application deletes a clause, and R1 additionally lowers d by one. ∎

R1 can lower the codimension of other defects. That is why R is iterated, and why it is a recursive XOR compensation.

## 2. Residual system and the primal–dual contraction

Write the final A as x₀ + Gz with z ∈ 𝔽₂^d. For each residual defect j:
- choose c_j independent forms among x_a, x_b, x_c (as linear forms in z), giving a block L_j ∈ 𝔽₂^{c_j × d};
- set β_j = 1 + (offsets).

Then B_j = {L_j z = β_j}. Stack the blocks into L ∈ 𝔽₂^{k×d}, with k = Σ c_j (k = 2m when every residual has codimension 2, as in the owner's statement), and let ρ = rank L. Put g_j(u) = 1 − [u = β_j] on 𝔽₂^{c_j}, and let ĝ_j(λ) = Σ_u g_j(u)(−1)^{λ·u} be its unnormalised Walsh–Hadamard transform. Then

ĝ_j(λ) = 2^{c_j}[λ = 0] − (−1)^{λ·β_j},

so ĝ_j(0) = 2^{c_j} − 1 and ĝ_j(λ) = −(−1)^{λ·β_j} for λ ≠ 0. All offsets and signs are in ĝ_j.

**Theorem 271.2 (primal–dual contraction; PROVED, VERIFIED 95/95).**

#F = 2^{d−ρ} Σ_{u ∈ im L} Π_j g_j(u_j)  (primal),
#F = 2^{d−k} Σ_{λ ∈ ker Lᵀ} Π_j ĝ_j(λ_j)  (dual).

With d_P := ρ = dim im L and d_D := k − ρ = dim ker Lᵀ, we get **d_P + d_D = k**. Enumerating the smaller of the two spaces through a basis gives

T(F) ≤ 2^{min(d_P, d_D)} · poly(N) ≤ 2^{k/2} · poly(N).

*Proof.*
- Primal: z ↦ Lz is 2^{d−ρ}-to-1 onto im L.
- Dual: insert g_j(u) = 2^{−c_j} Σ_λ ĝ_j(λ)(−1)^{λ·u} and exchange the sums. Σ_z (−1)^{(Lᵀλ)·z} = 2^d [Lᵀλ = 0].
- Rank–nullity gives d_P + d_D = k. ∎

Immediate polynomial cases (PROVED):
- **d_D = 0** (the rows of L are independent). The dual sum is the single term Π(2^{c_j} − 1) > 0, so F is SAT. A witness comes from the primal side: every u is realised, so choose u_j ≠ β_j blockwise and solve Lz = u. This generalises Thm 9.21 (Δ = 0).
- **d_P = O(log N) or d_D = O(log N).** Polynomial time.

## 3. Independent blocks

**Theorem 271.3 (block factorisation; PROVED, VERIFIED).** Let the residual defects be partitioned into groups J₁, …, J_r with ρ = Σ_i ρ_i, where ρ_i = rank L_{J_i}. Then

#F = 2^{d−ρ} Π_i ( Σ_{u ∈ im L_{J_i}} Π_{j∈J_i} g_j(u_j) ).

Each factor can be evaluated on its cheaper side, with d_{P,i} = ρ_i and d_{D,i} = k_i − ρ_i. Therefore

W ≤ poly(N) · Σ_i 2^{min(d_{P,i}, d_{D,i})},

and F is SAT iff every factor is positive. The finest such partition comes from the connected components of the row matroid of L, merged along shared defects, and is computable in polynomial time.

*Proof.* Rank additivity is equivalent to im L = ⊕_i im L_{J_i}, so the sum over im L factorises. ∎

> **Owner correction (2026-12-02).** Matroid components alone are not computational components. Example: L = I₂ with the single defect g = 1 − xy. The valid blocks are the components of the hypergraph on matroid components whose hyperedges are the defects. Literature: the residual problem is 2-Sub-Sat [Arvind–Guruswami 2021/22], and the dual sum is MacWilliams/Forney duality. See V17 §9.38.

## 4. Overlapping hyperedges: primal and dual separators coincide

**Theorem 271.4 (separator identity; PROVED, VERIFIED on random splits).** Split the residual defects into X ⊔ Y, and let V_X, V_Y ⊆ (𝔽₂^d)* be the row spans. Put I = V_X ∩ V_Y and s = dim I = r_X + r_Y − ρ. This is the matroid connectivity λ_L(X). Then

primal: Σ_{u∈im L} h_X h_Y = Σ_{w ∈ 𝔽₂^s} P_X(w) P_Y(w),
dual: Σ_{λ ∈ ker Lᵀ} ĥ_X ĥ_Y = Σ_{w ∈ I} D_X(w) D_Y(w),

where P_X and D_X are the partial sums over the X side with fixed interface value or interface vector w. **Both separators are the same space I, of size 2^s.**

*Proof.*
- Primal: the map z ↦ (π_X z, π_Y z) has image {(a, b) : a|_I = b|_I}.
- Dual: λ = (λ_X, λ_Y) lies in ker Lᵀ iff L_Xᵀλ_X = L_Yᵀλ_Y =: w, and w ranges over V_X ∩ V_Y.
- VERIFIED: in every instance, the set of dual interface vectors had exactly 2^s elements. ∎

**Corollary 271.5 (recursive primal–dual compensation; PROVED for the separation, standard DP for the tree, FROM MEMORY: matroid branch-decomposition DP, Hliněný).** Let 𝒯 be a branch decomposition of the residual defects. The recursive evaluator:
- uses the primal or dual side locally at each leaf, at cost ≤ 2^{c_j} ≤ 8;
- merges along tree edges t with tables of size 2^{λ_L(X_t)}.

Hence

W ≤ poly(N) · Σ_t 2^{λ_L(X_t)}, minimised by bw(M_L) := min_𝒯 max_t λ_L(X_t).

For independent blocks, λ = 0 on the block separations, which recovers Thm 271.3.

**The local primal–dual choice does not lower the interface.** By 271.4 the separator is V_X ∩ V_Y on both sides (equivalently, λ_{M*} = λ_M, so branch-width is self-dual). No linear basis change alters dim(V_X ∩ V_Y). The only gain from the dual comes at the leaves and in disconnected blocks.

**Decision without counting (PROVED).** The primal DP runs over the Boolean semiring with the same tables. The dual needs a ring (Thm 9.49). For the decision, the primal side is therefore sufficient, and the dual brings no width advantage.

**Theorem 271.6 (new polynomial decision class; PROVED).** Suppose every residual defect has codimension 2 and the distinct rows of L are linearly independent. Change the basis so that they become coordinates. Each defect is then the 2-clause ¬(u_a = β_a ∧ u_b = β_b) on free coordinates, so the decision is 2-SAT, in time O(N) after poly(N) elimination.

Counting remains #2-SAT, which is #P-hard (FROM MEMORY, Valiant). Here the decision is strictly cheaper than the count.

## 5. Integration

- **T269 / Möbius (Prop 9.46).** Expanding ĝ_j = 2^{c_j}δ₀ − χ_{β_j} in the dual sum gives 2^{m′} terms, where m′ is the number of residual defects. Each term is a character sum over a subspace, computed by elimination. The full expansion is exactly the inclusion–exclusion of Thm 9.44: choosing χ for j corresponds to j ∈ T, i.e. the defect is active. So the primal–dual pair and the Möbius expansion are three orderings of one sum, and the cancellation is c_U.
- **T270.** ker Lᵀ is the symbolic effective support of Thm 9.47 (an affine object). Thm 271.4 is the concrete form of Thm 9.48: no linear transform shrinks the separator.
- **Interpolation.** F̃(½, …, ½) = #F / 2^n = 2^{d−k−n} Σ_{ker Lᵀ} Π ĝ_j. The centre value is the dual sum.
- **Universal Blow-Up / quotients.** The occupancy quotient removes variable twins before R. The clique blow-up G[K_{2^t}] is a structural invariant and does not enter R (Prop 9.42.1). The matching quotient removes degree-≤ 2 variables.
- **RGB.** In the §2.1 encoding, A is parametrised by x_{v,0} and x_{v,1}, with d = 2v (Prop 264.6). In that parametrisation:
  - x_{v,2} = x_{v,0} + x_{v,1} + 1;
  - every edge slack is determined by its edge equation.

  Every initial defect therefore has codimension exactly 2, and R1 never fires. The 3v distinct rows x_{v,c} lie in a 2v-dimensional space and satisfy v linear dependencies, so Thm 271.6 does not apply. This is consistent with 3-COL being NP-complete. The residual width is that of this colouring matroid.

## 6. Result: does recursive primal–dual compensation give a uniform bound?

**No uniform bound is established.** The strongest justified bound is

T(F) ≤ poly(N) · ( 2^{min(d_P, d_D)} ∧ Σ_t 2^{λ_L(X_t)} ),

minimised over block partitions and branch decompositions. That is, W ≤ 2^{bw(M_L)} · poly(N).

Polynomial on (PROVED):
- R0-closed instances;
- d_D = 0;
- min(d_P, d_D) = O(log N);
- bw(M_L) = O(log N);
- the codimension-2 independent-row class (Thm 271.6);
- all earlier classes.

As the owner noted, d_P + d_D = k alone is insufficient. In addition, Thm 271.4 shows that recursive local primal–dual choices cannot reduce the separator, because the primal and dual interfaces are the same space V_X ∩ V_Y.

**Precise unresolved composition step:**

> **(PD)** For every reduced Exact-One system, either bw(M_L) = O(log N), or an exact decision-preserving operation that is neither a linear basis change nor a primal/dual choice reduces separators V_X ∩ V_Y of linear dimension to logarithmic dimension, with polynomial construction cost.

By Thm 9.48, such operations exist pointwise; their construction cost is the unbounded quantity. (PD) is the form that (CANCEL) and (EVAL) take for this representation.

**P = NP is NOT established. P ≠ NP is NOT established.**

> **Erratum (from owner V22 §5.1, 2026-12-02).** On A, the clause row gives x_a + x_b + x_c = 1. So the three pin equations of a defect have at most two independent restrictions, and every nonempty defect has codimension ≤ 2. Codimension 3 never occurs. The codimension-3 remarks here and in V17 §9.38 (the 7^{ρ/3} branch) are vacuous, and k = 2m always holds.
