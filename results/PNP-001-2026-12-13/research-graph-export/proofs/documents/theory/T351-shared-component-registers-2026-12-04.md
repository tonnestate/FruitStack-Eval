# T351 — shared component registers and symbolic reconstruction (Claude, 2026-12-04)

Artefacts: `lean/T351_FeasibilityFilter.lean` (10 theorems, rc=0, no sorry, sha 63b9252f…), `checks/t316/src/bin/t351.rs`,
log `checks/t316/t351-2026-12-04.out` (7 instances, one run each, all rc=0). `t349.rs` unchanged. RustedDuck rev 3c6ae53 unmodified.

## Proved (Lean)
- `dominance_extend/restrict/iff`, `filter_decides`: N(u) ⊆ N(v), u ≁ v ⇒ G colourable ⟺ G − u colourable; inverse c(u) := c(v).
- `stabilizer_trivial`: the unanchored α family has trivial translation stabilizer (no affine quotient).
- `component_parity`, `both_parities_force`, `sealed_flip`: β_v = b_C ⊕ p_v on a two-colour component; a vertex adjacent to
  both parity classes loses both colours; a sealed component is fixed without branching.

## Architecture (`t351.rs`)
Full colour registers of T349 (no affine weakening) + peel/dominance filters with inverse instructions + parity components
(`components`, `refine`) + sealed rule (`choices`) + receiver that gets only decision symbols and regenerates the certificate
by replaying the register transformations.

## Validation run
| Instance | Filters | Evaluations | Failed registers | Outcome |
|---|---|---|---|---|
| K₄ | 0/0 | 0 | 0 | not colourable (root saturation) |
| Grötzsch | 0/0 | 6 | 7 | not colourable, re-derived |
| circ(13;1,5) | 0/0 | 6 | 7 | not colourable, re-derived |
| circ(30;1,4) | 0/0 | 30 | 0 | verified; 4 components; 18 decision bits instead of 60 |
| planted:30 | 4 peeled, 2 dominance | 24 | 0 | verified; 4 decision bits instead of 60 |
| planted:90 | 40 peeled | 50 | 0 | verified; 4 sealed; 28 decision bits instead of 180 |
| planted:120 | 26 peeled | 154 | 60 | verified; 4 sealed; 14 decision bits instead of 240 |

## Findings
- Dominance fired only on planted:30; sealed components only on planted:90/120 (4 each).
- Symbolic unions beyond sealed components are not implemented.
- No polynomial bound on the number of requested registers. No P = NP claim.
