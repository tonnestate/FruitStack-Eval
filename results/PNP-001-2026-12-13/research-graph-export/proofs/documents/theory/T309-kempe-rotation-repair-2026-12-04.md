# T309: Kempe components and cyclic rotations as a repair mechanism for T308

*Claude, 2026-12-04*

**Owner directives:**
- "simultaneous Kempe-component induction"
- "simultaneous cyclic colour rotations"

**Unchanged:** V26 and T273–T308.

## Artefacts

**Lean:** `lean/T309_KempeInduction.lean`
- sha256 `eb7c8331674503e57bdb3a0487744979823aee92d7cd216b7cc30d3ea4d8a01d`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T309_KempeInduction.out`

**Rust:** `checks/t309/repair.rs`, log `checks/t309/repair-2026-12-04.out` (12 runs, all rc = 0).

## 1. Kempe swap and winding transformation (Lean)

- **`kempe_proper`:** a swap a ↔ b on a closed {a,b} set S preserves every proper edge.
- **`kempe_delta`:** δ is negated exactly on E(S) (edges with at least one endpoint in S) and unchanged elsewhere.
  - Edges inside S: both colours lie in {a, b}.
  - Edges from S to the outside: the outer endpoint has the third colour t, and a + b = −t in ℤ/3.
  - Components of the same pair have pairwise disjoint E(S_i), since an edge between two components would merge them. Simultaneous swaps are therefore additive.
- **`winding_transform`:** 3w' = 3w − 2 Σ s_i C δ_{E(S_i)}. This is the owner's formula w' = w + Σ s_i Δw_i with Δw_i = −(2/3) C δ_{E(S_i)}.
- **`delta_w_integral`:** Δw is an integer, because both colourings satisfy the mod-3 law.
- **Rust:** δ negation and the winding formula are checked on all cycles of every test graph.

## 2. Batch laws (Lean)

**Kempe, one pair {a,b}** (`xor_law`, `third_fixed`):
- An edge between {a,b} vertices in components i and j is proper after the swap ⇔ [c_u ≠ c_v] ⊕ [s_i ≠ s_j].
- Endpoints with the third colour are fixed. A monochromatic third-colour edge cannot be repaired by this pair.
- The result is an XOR system, solved by parity union-find in O(m α).

**Rotation c' = c + s, s ∈ {0,1}^V:**
- `rot_old`: an existing edge with c_y − c_x = 1 becomes the implication s_x → s_y; with difference 2 it becomes s_y → s_x.
- `rot_new`: a new monochromatic edge becomes s_u ⊕ s_v.
- One step is therefore exactly 2-SAT: linear time, with witness reconstruction.

**Rust:** both step types agree with brute force (2^n or 2^{#components}) on every test case.

## 3. Completeness and complexity

- **`rot_incomplete`:** one rotation step is incomplete. With c ≡ 0 and a new triangle, c + s takes only the values {0, 1}.
- **`two_step_universal`:** two rotation steps from c ≡ 0 reach *every* colouring, since z = [z ≠ 0] + [z = 2]. With no old edges, the question "∃ s₁ ∃ s₂" is exactly 3-colourability of F.
  - **Reachability is therefore complete.** The whole difficulty lies in choosing the intermediate step s₁. Each single step is polynomial, but the choice among the 2^{dim} solutions of one step is exactly the open problem.
  - The same holds for Kempe sequences. With no old edges every vertex is its own component, so everything is reachable.
- **Combined mechanism, polynomial** (`repair()`: exact batch steps for rotation and the 3 Kempe pairs, then a greedy maximal consistent sub-batch, accepted only on strict improvement):
  - Repairs most test cases, including the empty start c ≡ 0 on planted n = 30, in 2–3 rounds.
  - **Gets stuck on 3-colourable instances:** planted:30:40:1 (batch, 1 edge left), and empty start planted:30:40:1 (sequential, Faraday style).
  - **Universal completeness with polynomial cumulative cost is not reached.**
- By `two_step_universal` (start from no old edges), any complete repair procedure of polynomial cumulative cost would decide 3-COL. That is P = NP, not a step toward it.

## Status

- **Proved:** exact Kempe and rotation steps, polynomial per step; the winding formula.
- **Open:** a polynomial selection rule across the steps.
- **P = NP is not established.**
