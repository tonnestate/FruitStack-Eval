# T262 — UB-4 derived by structural induction over the generating operators (owner recovery contract, 2026-12-02)

Labels as in T183. Reuses T261 (rank bound, acyclic composition), Theorems 3.1, 3.2, 4.1 and 4.3, T134 (universal blow-up), and the RC-1 definition (K8).
- Nothing here is enumerated. The only computation is `checks/ub4_identities.py`: identity checks on bounded instances, with a hard time limit.
- Not available locally, therefore not integrated: Propositions 5.1–5.2 and Theorem 11.5 of the owner's V9. (T48 has a "Proposition 5.1/5.2"; that is the Williams route and a different statement.)

## 1. Objects and operators

A **symbolic hyperedge** is H = (V_H, S_H, C_H, R_H):
- variables V_H;
- interface S_H ⊆ V_H;
- a set of Exact-One clauses C_H over V_H;
- a representation R_H.

Semantics: Sol(H) = { x|_{S_H} : x ∈ {0,1}^{V_H}, every clause of C_H has exactly one true variable }.

Generating operators:

| Operator | Result | Side condition |
|---|---|---|
| B (base) | one clause c: V = S = vars(c), C = {c}, R = {100, 010, 001} | none |
| J (join, RC-1 composition) | H₁ ⊗ H₂: V = V₁ ∪ V₂, S = S₁ ∪ S₂, C = C₁ ∪ C₂ | (V₁ \ S₁) ∩ V₂ = ∅ and (V₂ \ S₂) ∩ V₁ = ∅ (internal variables private) |
| P (projection) | π_y H: S = S \ {y} | y occurs in no clause outside C_H (nothing outside H will mention y) |
| Q (occupancy quotient) | merge twins (identical clause sets within the instance) | Theorem 3.1; also covers universal blow-up G[K_d] (T134): the d copies are twins |
| X (parity filter) | intersect with the affine space {x : A_H x ≡ 1 (mod 2)} | always sound (every solution satisfies it; Theorem 4.1) |
| M (matching contraction) | replace a degree-≤2 part by its matching decision | Theorem 3.2 |

A **derivation** of F is a finite tree of these operators. Its root covers all clauses of F and has S_root = ∅.

## 2. Semantic invariant

**(I)** Two parts:
- (a) R_H = Sol(H), exactly.
- (b) Every variable in V_H \ S_H occurs only in clauses of C_H.

**Theorem 262.1 (correctness by structural induction; PROVED).** Every derivation satisfies (I) at every node. F is satisfiable iff R_root = {()}.

- Base B: R = {100, 010, 001} is the Exact-One relation, and V = S, so (b) holds vacuously.
- Step J:
  - x ∈ {0,1}^{V₁∪V₂} satisfies C₁ ∪ C₂ iff x|_{V₁} satisfies C₁ and x|_{V₂} satisfies C₂.
  - By the side condition the internal parts are disjoint. So the solutions of H₁ ⊗ H₂ restricted to S₁ ∪ S₂ are exactly the pairs (u₁, u₂) ∈ Sol₁ × Sol₂ that agree on S₁ ∩ S₂.
  - That is the natural join: R = R₁ ⋈ R₂ = Sol(H₁ ⊗ H₂). (b) follows from the side condition.
- Step P: ∃y commutes with restriction, so R = π(R) = Sol(π_y H). The side condition gives (b).
- Step Q: Theorem 3.1. The relation over the occupancy variable is the image under x_u + x_v. Satisfiability is preserved and the witness is reconstructed.
- Step X: every element of Sol satisfies the parity system, so the filter removes nothing from Sol. It only cuts the candidate space.
- Step M: Theorem 3.2.
- Root: S = ∅, so Sol(root) ⊆ {()}, and it is nonempty iff some x satisfies all clauses. ∎

## 3. Cost: UB-4 derived, not assumed

Representation: R_H as an explicit sorted list of interface tuples. Cost model: RAM with poly(N) word operations per tuple.

**Lemma 262.2 (local cost; PROVED).**
- cost(B) = O(1).
- cost(J) ≤ (|R₁| + |R₂| + |R₁ ⋈ R₂|)·poly(N), by sort-merge on S₁ ∩ S₂.
- cost(P) ≤ |R|·poly(N).
- cost(Q), cost(X) and cost(M) are poly(N), applied once per instance or bag.

**Lemma 262.3 (relation-size bound; PROVED).** At every node, q_H := |R_H| ≤ 2^{min(|S_H|, d_H)}.
- d_H is the GF(2) nullity of C_H over V_H after Q.
- Proof: Sol(H) is the image of a subset of the affine space of dimension d_H under restriction to S_H. That image is at most 2^{d_H} in size, and at most 2^{|S_H|} since it lies in {0,1}^{S_H}.
- With T261.1, when the twin-free hypothesis holds inside H: d_H ≤ ⌊|V_H|/2⌋.

**Theorem 262.4 (UB-4; PROVED from 262.1–262.3).** For every derivation 𝒟 of F:

T(F) ≤ T_construct(𝒟) + poly(N) · Σ_{H ∈ 𝒟} q̂_H, with q̂_H ≤ 2^{min(|S_H|, d_H)},

where q̂_H is the size of the pre-projection join at node H, i.e. the interface contexts actually realised.
- This is the owner's UB-4, Σ_H q_H·2^{d_H}·p_H, in sharpened form. The factor q_H·2^{d_H} collapses to the single realised count q̂_H ≤ 2^{min(|S_H|, d_H)}, and p_H = poly(N).
- The number of nodes is ≤ 3|C| + |V|: one B per clause, at most |C| − 1 joins, one projection per variable.

**Proposition 262.5 (matching lower bound for the method; PROVED).** Every evaluation of 𝒟 with explicit relations writes every R_H. So T(F) ≥ max_{H ∈ 𝒟} q_H.

Hence, exactly for this method class (explicit-relation derivations):

T polynomial on all F ⇔ there is a uniform poly-time construction of 𝒟 with max_H q̂_H ≤ poly(N).

Both directions follow from 262.4 and 262.5.

## 4. What the induction does and does not give

- **Base case, invariant, composition step and cost:** all PROVED above (262.1–262.4).
- **The size of the realised contexts:**
  - Bounded by 2^{min(|S_H|, d_H)}. The bound is attained up to poly on the cycle family of T261.3, which M decides without relations. So the M operator is not simulated by explicit relations. This is a strict gap between the operators, and it is why M must remain a separate generator.
  - On the 3-SAT reduction, global d is linear (4.3). The RC-1 greedy measurement peaked near 2^{0.72 n₃} (one order, finite sizes, not a bound over all orders).
- **Not derived:** a bound max_H q̂_H ≤ poly(N) for all F and some uniform derivation. That is the explicit-relation form of (U) in T261, and for any representation class it is equivalent to P = NP.
- **Symbolic (non-explicit) R_H:** Theorem 262.1 is representation-independent. Only Lemmas 262.2–262.3 assume explicit lists. A class 𝒞 of representations would satisfy UB-4 with poly cost if it met all three of:
  - (i) closure under J, P, Q, X and M at polynomial size;
  - (ii) Exact-One at O(1) size;
  - (iii) a polynomial emptiness test.
  Such a 𝒞 is again equivalent to Positive 1-in-3 ∈ P (iteration-28 class-C statement). No such class is known. Known obstructions per candidate class are listed in the V10 manuscript, §7.

## 5. Resource protection (binding for every computation in this programme)

- Bound worst-case resources before running. A relation materialisation costs ≤ 2^{min(|S_H|, d_H)} tuples; reject any run whose predicted bound exceeds its budget.
- Every run has hard limits on wall time, RAM (`ulimit -v`), disk and intermediate-result size, and terminates when they are exhausted.
- Brute force is only for local identity checks and counterexample search on bounded instances with a stated purpose.
- No growing instance sequences without a stated hypothesis.
- Keep verified results, not enumeration histories. Reuse Proofbook entries.

**P = NP is NOT established. P ≠ NP is NOT established.**
