# T320 — affine plane absorption on the binary matroid of nonzero parity constraints (Claude, 2026-12-04)

- Lean: `lean/T320_AffinePlaneAbsorption.lean` (rc=0, no sorry, log `audits/lean-hashbound-2026-12-03/T320_AffinePlaneAbsorption.out`).
- Rust: `checks/t316/src/bin/t320.rs` = the T319 pipeline plus saturation. Log: `checks/t316/t320-2026-12-04.out` (6 instances, rc=0).
- RustedDuck (unmodified, rev 3c6ae53) is reused for:
  - the GF₂ row-space quotient: RREF of `AffineSpace::from_equations`, then reduction against its rows;
  - union compression: equal reduced forms merge;
  - `decide_cover` for the residual.

## Setting
A 3-colouring is an additive map L : F₂^n → F₂² with L(c) ≠ 0 for every constraint form c. The forms are the
columns of a binary matroid:
- domain e_v;
- edges e_u + e_v;
- the T319 families Σ_M e_u. These are exact replacements, used when the family has rank 1 and its ≠0 conditions are
  implied.

This is the critical problem with exponent 2 (Crapo–Rota, literature, not formalised).

## Proved (Lean)
- `plane_rank`: 0 ∉ L(x + span{a,b}) ⇒ L a = 0 ∨ L b = 0 ∨ L a = L b, i.e. rank(L a, L b) ≤ 1.
- `three_directions`: in an affine plane of nonzero values, one of the three directions is 0.
- `forced_equality`: if two directions are nonzero, the third lies in ker L.
- `plane_contradiction`: if all three directions are nonzero, there is no solution.
- `plane_sharp`: the plane imposes exactly this disjunction and nothing more.
- `quotient_exact`: quotienting by forced kernel elements is exact.

## Saturation
Repeat until nothing new is forced:
1. Find the planes: two disjoint pairs of constraint forms with the same sum.
2. Every plane with two known-nonzero directions adds its third direction to the kernel.
3. Take the quotient by the kernel and merge forms that have become equal.
4. If 0 lands in C̄, or a plane has three known directions, the instance is not 3-colourable.

Afterwards the residual critical problem on the quotient (one codim-2 defect {L(c) = 0} per form) goes to
`decide_cover`. The witness is lifted back through the kernel; T319 regions are reconstructed by contraction and
checked against N.

## Results
| Instance | Saturation | Outcome |
|---|---|---|
| planted:30:45:1 | 19 → 9 dimensions (kernel rank 10, 2 rounds, 30 forced equalities) | solved |
| planted:90:36:4 | 34 → 32 | solved |
| planted:120:45:3 | 74 → 69 (20 parity families absorbed) | still undecided: width 138 > 128 (before: 188 bits) |
| grotzsch | no forced equalities | not 3-colourable by `decide_cover` on the quotient |
| circ(13;1,5) (triangle-free, 4-regular) | 0 rounds | not 3-colourable by `decide_cover` on the quotient |

## Irreducible residual
- After saturation, every plane of C̄ has at most one known-nonzero direction.
- A plane with exactly one known direction b only gives the disjunction L(a) = 0 ∨ L(a) = L(b). For the plane
  {e_u, e_v, e_u + e_w, e_v + e_w} (path u–w–v), this is the binary choice "y_u = y_v or y_u + y_v = y_w". This is the
  distance-2 entry of the rank-2 alternating matrix M_uv = det(y_u, y_v).
- In triangle-free graphs every plane of the starting matroid has at most one known direction. Argument (not
  formalised): forms have weight ≤ 2, and two known directions in the same plane would need a triangle. So
  saturation is vacuous there (circ(13;1,5): 0 rounds).
- The residual is therefore exactly the system of these distance-2 binary choices. Their consistency around cycles
  of length ≥ 5 is nonlinear (pentagon: d_xy = 1 + d_xb·d_ay), so the residual is not reducible by linear quotients.

No P = NP claim.
