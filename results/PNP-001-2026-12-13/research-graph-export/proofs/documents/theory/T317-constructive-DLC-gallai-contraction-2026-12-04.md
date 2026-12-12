# T317 — constructive degree-list colouring and Gallai block-tree contraction (Claude, 2026-12-04)

- Lean: `lean/T317_GallaiContraction.lean` (rc=0, log `audits/lean-hashbound-2026-12-03/T317_GallaiContraction.out`).
- Rust: `checks/t316/src/bin/t317.rs`, log `checks/t316/t317-2026-12-04.out`.
- RustedDuck is reused unmodified (pinned rev 3c6ae53): `ir::Session` (hash-consed expression DAG) and `branch::decide_cover`.

## Proved (Lean)
- `comp_assoc`: Boolean 3×3 relation composition is associative, so blocks contract in any order.
- `trans_iff`: a path with interior masks m_i is colourable ⇔ (D·diag m₁·D ⋯ diag m_k·D)[a][b].
- `cycle_mask`: an odd-cycle block at articulation z has the interface mask c ↦ T[c][c].
- `edge_mask`: a K₂ block has the interface mask (D·diag m)·J.
- `k4_mask`: a K₄ block gives the empty mask. `triangle_full`.
- Constructive steps: `rule1_slack` (Rule 1) and `lovasz_step` (Brooks/Lovász).
- `deg4_condition`: a degree-4 vertex keeps at least deg_S colours ⇔ its outside neighbours use at most out − 1 colours.
- `deg4_unconditional_fails`: without that condition the bound fails.

## Rust
1. **Constructive degree-list colouring** (`dlc`). This replaces RustedDuck for absorbed regions, so the 128-bit
   limit no longer applies to them.
   - If some vertex has a spare colour (slack): greedy colouring in decreasing BFS distance from it.
   - Otherwise take a block that is neither complete nor an odd cycle. First colour every branch hanging off it; each
     branch has slack next to its articulation. Then colour the block:
     - by slack, if some block vertex has a spare colour;
     - by Rule 1, if some edge uv has L(u) ⊄ L(v);
     - as an alternating even cycle, if lists have size 2;
     - by the Lovász step, if lists have size 3: x, y non-adjacent neighbours of v with B − {x, y} connected.
   - It fails only on tight Gallai trees, which are never absorbed.
   - gp(50,3) and gp(500,7) (1000 vertices) are coloured and verified.
2. **Gallai block-tree contraction.** Each articulation carries a 3-component mask:
   - K₂ block: D product;
   - odd cycle: diagonal of a product of Boolean 3×3 matrices;
   - K₄: empty mask.

   The ℕ extension counts are built in RustedDuck's `Session` (sum/product, hash-consed, evaluated once). The run
   asserts that the Boolean mask and the count agree. The witness is recovered top-down from suffix masks, and no
   boundary assignment table is formed (≈ 3^{|∂|} entries avoided).
3. **Interface learning.** A core colouring may conflict with a Gallai region. When the conflict pattern has exactly
   one merged pair and every coarser pattern (at most Bell(3) = 5) is also non-extendable, the codim-2 defect
   y_a = y_b is learned. Soundness rests on colour symmetry and the coarsening check. Example: rimhub:101 has a
   101-vertex odd rim and a 2-vertex core; one learned defect suffices and the colouring is verified.

## Degree-4 conditional absorption (finding)
- The condition at a degree-4 vertex is "two outside neighbours share a colour":
  - with 2 outside neighbours it is the equality y_a = y_b, a required equality, not a forbidden affine space;
  - with 3 outside neighbours it is "not rainbow", i.e. the T313/T315 cubic or quadratic constraint
    (p_ab + p_bc + p_ca = 0, det = 0).
- So conditional degree-4 absorption reintroduces exactly the irreducible constraint of T313/T315.
- In 4-regular components (circ(13;1,5), circ(1001;1,3)) no vertex has outside neighbours, so the condition never
  applies.
- The residual remains: degree ≥ 4 cores plus Gallai interfaces whose conflict patterns are not codim-2.
- planted:120:45 and circ(1001;1,3) are undecided (core wider than 128 bits).

No P = NP claim.
