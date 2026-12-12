# T135 — URMGL: OR aggregation, navigation overlay, three-level relation, blow-up transfer (2026-11-29)

Status: **PROVED (Lean) for OR rank behaviour and overlay exactness; checked (finite) for the level relations; KNOWN for the Kronecker formula. No new lower bound for target B.** T127.B(b) stays OPEN. No new law names (owner approval 2026-11-29: merge existing laws only). Independent FruitStack verification: pending (not INDEPENDENTLY VERIFIED).

## 1. Results (URMGL-4 … URMGL-10, approval points 2, 4, 5, 7)

| Item | Statement | Status | Lean (formal/cutrank/CutRank.lean) / check |
|---|---|---|---|
| OR counterexample | OR-aggregating rows can raise F₂ rank: Aor (4×3, rank ≤ 2) → Aor' (3×3 = 111/101/011, rank 3) | PROVED | `Aor'_is_or`, `Aor'_rank`, `Aor_rank_le`, `or_aggregation_raises_rank` |
| OR merge theorem | a∨b = a+b+ab; replacing a, b by a∨b raises the span dimension by ≤ 1 | PROVED | `orv`, `or_merge_le` |
| disjoint OR = XOR | a·b = 0 ⇒ no increase (OR merge is linear) | PROVED | `or_merge_disjoint` |
| OR merge census | 4×3: Δrank {0:17196, −1:7056, −2:108, +1:216}; 4×4: {0:181896, −1:199440, −2:9720, +1:2160}; every +1 had overlapping supports; Δ ≤ 1 always | checked | checks/T135_urmgl_check.py → T135_urmgl_results.json |
| navigation overlay | if every cross-cell edge endpoint lies in B and s, t ∈ B: walk with cost c in E ⇔ walk with cost c in the overlay (exact cost sets preserved) | PROVED | `Reach`, `overlay_sound`, `overlay_complete_aux`, `overlay_exact`; 400 random digraphs, 0 mismatches |
| overlapping cells | exactness holds iff nodes shared by several cells are in B: 0/400 mismatches with, 10/400 without | checked | checks/T135b_levels_check.py → T135b_levels_results.json |
| algebraic ≤ navigation | ρ(S, V∖S) ≤ min(\|∂S\|, \|∂(V∖S)\|) | PROVED (trivial: rank ≤ number of nonzero rows/cols); checked 32768 graphs × 20 cuts, 0 violations, strict 143360, equal 512000 | T135b |
| strict gap (URMGL-10) | cut rank 1 but 2 interface nodes needed: dist x→z = y→z = 2; via a1 only: x 2, y 6; via a2 only: x 6, y 2 | PROVED (witness) | T135_urmgl_results.json |
| Kronecker blow-up | rank(P ⊗ M) = rank P · rank M | KNOWN; 3000 cases 0 mismatches | T135b |
| mixed J/I blocks | fine rank ≥ coarse rank (P is a submatrix); no bound fine ≤ d·coarse (5/400 cases > 4·coarse) | PROVED (lower) / checked (no upper) | T135b |
| C5[K_d] | cut rank 2 for all d (J blocks redundant) | checked | T135b |

Axioms of all new Lean items ⊆ {propext, Classical.choice, Quot.sound}; 59 theorems, 0 errors, no sorry.

## 2. Three levels (approval points 4, 5)

1. **Algebraic cut structure** (F₂ cut rank ρ) — linear; monotone under refinement (coarse matrix is a submatrix).
2. **Navigation structure** (boundary B, overlay) — needs |B| ≥ ρ, strict gap possible (§1 URMGL-10). Nested overlays stay exact (overlay of overlay is an overlay with the same B-condition); overlapping/merged cores require shared nodes in B.
3. **Computation structure** (cost of producing stage k+1) — not determined by levels 1–2 in general: exact only in R1 (T134 §1a); refuted for implicit/tensor computation (T134 CRGDL-7).

Under recursive, demand-driven expansion and merging: linear (XOR) views compose monotonically; OR views do not (rank may rise by 1 per overlapping merge, fall otherwise). The only invariant carried through all three levels is ρ ≤ |B| ≤ cost-model-dependent work; no inequality in the reverse direction is claimed.

## 3. Aggregation in Graphify and Obsidian (approval point 6)

- Graphify (installed graphifyy 0.9.34, `graphify/export.py` lines 637–648): community view aggregates by **counting** inter-community edges (`inter_community_edges[cu][cv] += 1`) — integer weights, i.e. neither XOR nor OR; `export.py` line 774 writes `.obsidian/graph.json` only to colour nodes by community. Verified from source.
- Obsidian graph view: notes are nodes, links are edges, groups are colour filters, no structural aggregation. [From documentation recall, not re-read this round — UNVERIFIED.]
- Consequence: neither tool implements a rank-preserving aggregation; Graphify's count view is a weighted quotient, whose F₂ reduction is the parity of the counts (XOR view), not the OR view.

## 4. Transfer to the Universal Blow-Up Graph (approval point 7)

- Endogenous boundary: B must contain every cross-cell endpoint and every shared node (§1); its size is ≥ ρ of the corresponding cut.
- Variable resolution: refining a block can only raise the cut rank (submatrix argument); uniform Kronecker refinement multiplies it; mixed refinement has no d·coarse ceiling.
- Direct addressability = choosing cut and resolution; it does not change ρ of a fixed cut, only which cut is read.
- No consequence for target B: all statements are about explicit structures; the update-time obligation T127.B(b) is untouched.
