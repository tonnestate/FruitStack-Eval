# T319 — complete symbolic Gallai conflict compression over F₂² (Claude, 2026-12-04)

Lean: `lean/T319_GallaiObstruction.lean` (rc=0, log `audits/lean-hashbound-2026-12-03/T319_GallaiObstruction.out`).
Rust: `checks/t316/src/bin/t319.rs`, log `checks/t316/t319-2026-12-04.out` (16 runs, rc=0). RustedDuck reused
unmodified at pinned rev 3c6ae53:
- `AffineSpace::from_equations` (affine quotient, XOR/RREF normalisation);
- `ExpressionProgram` (expression DAG);
- `decide_cover`;
- the T318 Boolean-DAG contraction, which serves as the independent reference.

## Proved (Lean, V = Fin 2 × Fin 2 = F₂²)
- `three_partition`: three nonzero vectors are pairwise distinct ⇔ x + y + z = 0.
- `third_colour`: the colour that differs from two distinct colours a, b is a + b.
- `sum_nonzero`: a + b ≠ 0 ⇔ a ≠ b.
- `single_pair`: a single colour a and the pair complementary to z partition the colours ⇔ a = z.
- `c3_bad`, `c5_bad`: an odd cycle whose lists all equal the complement of the same z is not colourable.
- `c3_unequal_ok`: if the missing colours differ, the cycle is colourable. So x₁ = ⋯ = x_k is necessary.
- `gl_perm`: GL(2, F₂) acts on the nonzero vectors, so every family is closed under colour permutation.

Not formalised (literature): the bad-list characterisation of non-colourable degree lists (Gallai / Erdős–Rubin–Taylor / Borodin).

## Construction
Each boundary vertex u carries a variable y_u ∈ F₂² \ {0}. Every palette value is Σ_{u∈mask} y_u. Palettes
propagate bottom-up through the block tree:
- **K₂ block:** p = a + b with the condition a ≠ b, or p = z.
- **Odd cycle:** z = s_w, plus the equalities x₁ = ⋯ = x_k.
- **K₄ block:** full palette.
- **Root:** a + b + c = 0, or s = z.

This gives the complete nonextendibility predicate:

N(y) = ⋀ (Σ_M y = 0) ∧ ⋀ (Σ_ℓ y ≠ 0) ∧ ⋀ (y_u ≠ 0).

Its negation is the exact admissible boundary relation.

A = {Σ_M y = 0} is normalised in 2|∂| bits with `AffineSpace`. N compiles to one DAG of 21–386 instructions.

## Family learning and recursive compression
- N = ∅: some ≠0 condition vanishes on A. The region is deleted.
- N = A, rank 1, mask {a, b}, and every ≠0 condition is implied by an edge or the domain: the region is replaced
  exactly by the edge a–b (3-COL(G) ⇔ 3-COL(G′)). This happens in one step for the whole family, with no conflict
  rounds.
- Rank 0, all conditions implied: every boundary colouring conflicts, so the graph is not 3-colourable. This covers
  K₄ and the odd wheels W₇ and W₉.

After a level, peeling, ERT absorption and family classification repeat on G′ until nothing changes.

Verification: N(β) ⇔ ¬extendable, checked against the Boolean-DAG contraction on the actual boundary colourings and
on every single merge y_j := y_i (up to 105 per instance). The DAG and the direct evaluation always agree.

## Findings
- rimhub:9 and rimhub:101 are solved at level 0 by a single family ({y_h0 = y_h1} → edge). The 99 cycle equalities
  x_i = x_j collapse in the RREF to rank 1. T318 needed a conflict loop with pairwise learning for this.
- Every residual family observed is a single parity equation Σ_{u∈M} y_u = 0 (codim 2) with ≠0 conditions on
  partial sums:
  - |M| = 2 is an edge;
  - |M| = 3 is the rainbow constraint (T313/T315);
  - |M| = 4 and |M| = 8 occur with non-implied partial-sum conditions (planted:90:36:4).
- Regions with |M| ≥ 3 cannot be eliminated. They are exactly the cubic constraint of T313/T315, generalised to
  length |M|.
- The degree ≥ 4 core does not shrink further in the recursion unless a family has weight 2. planted:120:45:3 stays
  undecided: core of 94 vertices, 188 bits > 128.

No P = NP claim.
