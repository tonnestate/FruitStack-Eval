# T312 — Exact union compression (Claude, 2026-12-04)

Owner directive: replace individual state dominance (T311) with exact union compression.
Lean: `lean/T312_UnionCompression.lean` (rc=0, log `audits/lean-hashbound-2026-12-03/T312_UnionCompression.out`).
Rust: `checks/t312/union.rs` (log `checks/t312/union-2026-12-04.out`).

## Proved (Lean)
- `union_pi`: ⋃_s ∏_i A_i(s_i) = ∏_i ⋃_b A_i(b) — union of products = product of unions (independent factors).
- `union_pi_choice`: constructive form, a per-factor choice `pick` reconstructs a witness for every point.
- `c5_union`: {0,2} ∪ {0,1} = ℤ₃; `pick_ok`: `pick d = !(d = 1)` always picks a class whose image contains d.
- `family_free'`: for every k the union of all 2^k T311 class products is all of ℤ₃^k — no boundary restriction,
  obtained without forming any product.
- `cancellation`: 1_{02} + 1_{01} − 1_{0} = 1 on ℤ₃ (inclusion–exclusion collapses the family to rank 1).
- `JI_det` (det(J−I) = 2 over ℚ) and `kron_det_ne`: Kronecker products of invertible matrices are invertible, so a
  matching cut has full rank 3^k. Rank reduction alone does not compress; factorisation does.

## Rust
k disjoint C5: per component two D_B blocks, union of images = ℤ₃, then for target c2−c0 = i mod 3 in component i:
pick class, choose τ in the D_B interval, reconstruct t_x = min_a(τ_a + d(a,x)), verify proper colouring.
k = 100000: 100000/100000 witnesses verified, cost linear in k, 0 of 2^k products formed.

## Open (not proved)
Universal polynomial closure. Ext_∅ ≠ ∅ ⇔ 3-COL; for connected graphs (shared dependencies) the factorisation in
`union_pi` does not apply, and matching cuts have full rank, so neither mechanism alone bounds the state families.
No P = NP claim.
