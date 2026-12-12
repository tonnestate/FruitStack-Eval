# T318 — constructive Rubin absorption, Boolean-DAG Gallai contraction, symbolic boundary masks (Claude, 2026-12-04)

Lean: `lean/T318_RubinAbsorption.lean` (rc=0, log `audits/lean-hashbound-2026-12-03/T318_RubinAbsorption.out`).
Rust: `checks/t316/src/bin/t318.rs`, log `checks/t316/t318-2026-12-04.out`. RustedDuck reused unmodified at
pinned rev 3c6ae53:
- `expression::ExpressionProgram` (hash-consed Boolean DAG);
- `ir::Session`;
- `branch::decide_cover`.

## Proved (Lean)
- `essential_stays`: non-Gallai is upward monotone, so a single pass of successive deletion yields a minimal induced
  non-Gallai subgraph.
- Rubin's lemma (minimal ⇒ even cycle with ≤ 1 chord) is a literature result and is not formalised. It is checked
  in Rust on every core found.
- `c4_choosable` (every 2-list assignment) and `diamond_choosable`: the smallest Rubin cores. `c3_not_choosable`.
- `deg2_mask`, `deg3_mask`, `equal_all`: the boundary condition of a core vertex is "≤ 1 outside colour"
  (deg_K = 2) or "no outside colour" (deg_K = 3). It is therefore an affine conjunction of equalities.

## Rust
1. **Rubin absorption.** Steps:
   - successive deletion gives the core K;
   - greedy colouring of the rest of the region by decreasing multi-source BFS distance to K;
   - K is coloured from its remaining degree lists (slack, Rule 1, alternating even cycle).

   No width limit. gp(500,7) (1000 vertices) is coloured and verified. Every core found is an even cycle or an even
   cycle with one chord: diamond (4, 5), (8, 9), (12, 13), as Rubin predicts.
2. **Gallai contraction on the RustedDuck Boolean DAG.** Three interface kernels are compiled once with
   `ExpressionProgram` and reused for every block:
   - K₂ block: 6 instructions;
   - odd-cycle step T · diag m · D: 30 instructions;
   - mask AND: 9 instructions.

   rimhub:101 needs 505 kernel executions. The ℕ counts in `Session` agree with the masks.
3. **Symbolic boundary masks (conditional degree-4 absorption).** For each non-Gallai residual component, its
   Rubin core K gets a condition Φ_K over one-hot boundary columns, compiled as a DAG (44–334 instructions).
   - The condition is either unsatisfiable (a chord vertex has outside neighbours: wheel:7, planted:30, planted:120)
     or an affine subspace of codimension 4–96 (equalities y_a = y_b).
   - In none of the solved instances does the found colouring satisfy Φ_K.

## Conclusion
- Absorption is fully constructive and has no width limit.
- Conditional absorption of degree ≥ 4 regions is possible only on an affine subspace of large codimension, so it
  amounts to a branch (on A_K, or outside it), not a reduction. This is the same branch structure as RustedDuck's
  `branch.rs`.
- The degree ≥ 4 residual remains irreducible. planted:120:45 is undecided (core 140 bits > 128).

No P = NP claim.
