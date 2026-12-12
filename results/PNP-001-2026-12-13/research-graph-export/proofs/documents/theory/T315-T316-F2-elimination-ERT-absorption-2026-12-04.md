# T315/T316 — F₂ degree-preserving elimination; ERT absorption with RustedDuck reuse (Claude, 2026-12-04)

Lean (rc=0, logs `audits/lean-hashbound-2026-12-03/`): `lean/T315_F2Elimination.lean`, `lean/T316_ERTAbsorption.lean`.
Rust: `checks/t316/` (Cargo crate, depends on RustedDuck at the pinned rev 3c6ae53, unmodified); log `checks/t316/pnp_t316-2026-12-04.out`.

## T315 (proved)
- `rainbow_det`: det(x_a+x_b, x_a+x_c) = 0 ⇔ not rainbow (colours = nonzero vectors of F₂²).
- `colour_iff_products`: 3-COL ⇔ a system of products of two affine forms (2 bits per vertex).
- `elim_owner`: ∃x (⋀ xM_i = 0 ∧ ⋀ (1+x)N_j = 0) ⇔ ⋀ M_iN_j = 0; `elim_witness`: x := [all M_i = 0];
  `elim_general`: ∃x ⋀ g_k(x) = 0 ⇔ ⋀ g_k(0)g_l(1) = 0 for arbitrary constraints.
- `zeros_span`: replacing constraints by a spanning subset is exact (rank reduction is exact).
  `quad_dim`: ≤ 1 + b + C(b,2); `mul_mem_Q`, `det_mem_Q`: affine products and rainbow determinants with affine
  colour coordinates are quadratic.
- Limits: `degree_increase`: outside the product form (g(0) quadratic) elimination gives t₀t₁t₂t₃ ∉ Q (cube-parity
  argument). `no_coloop`: in the direct 3-COL encoding every factor gradient lies in the span of the others
  (circuit e_u, e_v, e_u+e_v), so the owner's eliminability criterion never applies to a vertex with a neighbour.
  It does apply to 2-list instances whose factors are literals (resolution on 2-SAT).

## T316 (proved / used)
- `lists_large`, `list_ge_deg`: a vertex with current degree 3 keeps ≥ deg_S colours for any boundary colouring.
- `absorb`: if every outside colouring extends over S, deleting S is exact. The extension property is the
  Borodin / Erdős–Rubin–Taylor theorem (connected, not a Gallai tree), which is used here as a literature result and
  is not formalised.
- `pin_codim2`: boundary pins are codim-2 defects; the residual is exactly RustedDuck's `branch.rs` codim-2 class.

## Rust pipeline (one run per family)
Peel degree ≤ 2 (T314) → absorb non-Gallai components of degree-3 vertices (Tarjan blocks) → repeat → the
residual is decided by `rustedduck::gf2::branch::decide_cover`, which returns a witness → reverse reconstruction.
ERT regions are reconstructed by `decide_cover` with the boundary pinned, then peeled vertices greedily.
- K4, W7, Grötzsch, circ(13;1,5): residual not colourable (exact). W8 and Petersen: fully absorbed, colouring
  verified. planted:60 fully peeled.
- gp(50,3): absorbed by ERT, so colourable (decided). The witness is not reconstructed: the region is 200 bits wide
  and RustedDuck allows at most 128.
- planted:120:45: residual 94 vertices (70 of degree ≥ 4, 24 in Gallai trees), width 188 > 128, undecided.

## Exponential operations in the RustedDuck kernel (read-only analysis)
Unbounded only under budgets:
- branch `visit`: φ^ρ in the residual rank;
- mobius inclusion–exclusion: 2^k in the forbidden spaces;
- `count_phases`: 2^h in the phase-span rank;
- primal/dual and spectral: 2^rank;
- recursive: 2^separator;
- tensor parity: 2^rank support.

Polynomial already: AGL(r ≤ 3) canonicalisation, local tables (r ≤ 3), `reduce_cover` forcing, and one Gauss sum.

Not removable in general: by `colour_iff_products` and `pin_codim2`, the branch and Möbius cover class contains
3-COL. A general polynomial replacement would decide 3-COL; for counts it would solve a #P-hard problem. The kernel
is polynomial only for bounded rank, separator or support, which is exactly what its budgets bound.

## Open
- A constructive ERT witness for wide regions.
- The irreducible residual: degree-≥4 vertices plus degree-3 Gallai trees.

No P = NP claim.
