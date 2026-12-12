# T354 — non-local relation certificates by gauged probing (Claude, 2026-12-04)

Continues T353. Artefacts: `lean/T354_ProbedRelations.lean` (10 theorems, rc=0, no sorry), `checks/t316/src/bin/t354.rs`,
log `checks/t316/t354-2026-12-04.out` (21 instances, one run each, all rc=0). `t349.rs` unchanged; RustedDuck not called.

## Construction
T353's enumerated local certificate is replaced by a non-local one:
1. Gauge an edge ab (a triangle if one exists) to colours 0, 1 (2). Lean `gauged`: a permutation-invariant statement proved
   under the gauge holds for all colourings.
2. Propagation = unit propagation + parity components (T351: odd cycle in a two-colour component refutes; a vertex adjacent
   to both parities loses the pair). Cycles of any length enter through the parity components.
3. Probe each register u: split over its colours, propagate each case (Lean `probe`).
   - v gets u's colour in every surviving case ⇒ merge u, v (`forced_merge`); never u's colour ⇒ add edge uv.
   - register fixed to an anchor colour ⇒ merge with the anchor; anchor colour excluded ⇒ edge to the anchor.
   - every case refuted ⇒ no colouring (`split_refutation`); forced-equal registers adjacent ⇒ no colouring (`forced_conflict`).
4. T353 local certificates and peeling run in the same loop. Φ = |V| drops by 1 per merge; Decode is c(u) := c(v).
Cost per round: ≤ 3n propagations, each polynomial; ≤ n merging rounds.

## Results (predictions in the log header, written before the run)
| Instance | Probed merges / edges | Kernel | Outcome |
|---|---|---|---|
| planted:120, density 6.0 | 101 / 0 in one round, 50 propagations | 0 | decided by transformations alone, verified |
| planted:30; planted:120 d 3.0; wheel:6 | 18 / 7; 1 / 0; 4 / 0 | 0 | decided by transformations alone, verified |
| planted:120, density 4.5 | 0 / 14 | 94 | kernel closed by search (105 nodes) |
| planted:200, density 4.5 | 1 / 1 | 150 | kernel closed by search (145 670 nodes) |
| planted:90 d 3.6; rand:60 d 4.0 | 1 / 0; 8 / 7 | 35; 29 | kernel closed by search |
| rand:120 d 4.4, d 4.6; rand:200 d 4.6; Grötzsch; circ(13;1,5) | — | — | refuted by a complete case split on one register |
| K₄; wheel:5; rand:60 d 4.6, d 5.2 | — | — | refuted by gauged propagation alone |
| circ(30;1,4), Petersen, gp(8,3), gp(12,5) | 0 / 0 | all | nothing forced |

- P1 (planted at density 4.5 and 6.0 lose ≥ 90 % of the vertices): **true at 6.0, false at 4.5**.
- P2 (vertex-transitive colourable graphs have no forced relation): holds on the four instances, but is **false as a
  generalisation** — complete tripartite graphs are vertex-transitive with forced equalities (see T355 §5).
- P3 (non-planted random graphs are refuted by a split or keep a kernel): confirmed; all five uncolourable ones are refuted
  without search.

## Explanation and obstruction
- At density 6.0 the colouring is rigid: almost every pair is forced, one probing round collapses the graph to its anchors.
- A forced relation is an invariant of the whole solution set. Where every non-adjacent pair is realised both equal and
  different by some colouring, no pair relation exists at all, whatever the certificate power. This is the case on the
  four tested instances (not for vertex-transitive graphs in general, T355 §5); for the density-4.5 kernels it is the likely reason but was **not measured**.
- Merges that are safe but not forced remain (T353 `merge_exists`). Lean `safe_iff`: such a merge is solution-preserving iff
  G is uncolourable or G/uv is colourable. Certifying it on a colourable graph is producing a colouring of G/uv.
- So pairwise relations (merge, edge) are the wrong invariant class for the density-4.5 regime.

## Next construction
Generalise "merge" from pair equalities to arbitrary F₂-linear relations among the (α, β) bits: each probe case yields a sound
affine space; the affine hull over all surviving cases is an invariant of the solution set, and every independent relation
removes one dimension exactly (2ⁿ → 2ⁿ⁻ᵏ) with Gaussian elimination as the inverse. RustedDuck's `AffineSpace` supplies the
kernel. Open: whether the density-4.5 kernels carry such relations of weight > 2.

No P = NP claim.
