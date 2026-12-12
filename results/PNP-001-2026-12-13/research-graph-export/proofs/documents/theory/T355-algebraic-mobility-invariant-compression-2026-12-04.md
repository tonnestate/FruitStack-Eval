# T355 — algebraic mobility and invariant compression (Claude, 2026-12-04)

Owner directive "Evidence-Driven Algebraic Mobility and Invariant Compression". T349–T354 unchanged.
Artefacts: `lean/T355_AlgebraicMobility.lean` (9 theorems, rc=0, no sorry), `checks/t316/src/bin/t355.rs`,
log `checks/t316/t355-2026-12-04.out` (19 instances, one run each, all rc=0),
`checks/t316/t354-tripartite-2026-12-04.out` (2 instances). RustedDuck rev 3c6ae53 unmodified:
`gf2::dynamic::{BitVector, DynamicBasis}` hold the direction matrix D and evaluate L·D.

## 1. Laws (Lean)
- Colours = nonzero elements of F₂²; register bits (α_v, β_v).
- `kempe`, `kempe_nonzero`, `kempe_involution`: for a Kempe component C of colours a, b,
  x′ = x + 1_C ⊗ (a + b) is again a proper colouring; the move is its own inverse.
  Applicability: C is a connected component of G[c⁻¹{a, b}] **in the current colouring** (state-dependent).
- `direction_annihilated`: if L x = k on all colourings and x, x + d are colourings, then L d = 0. So every valid
  affine relation satisfies L·D = 0.
- `hull_relation`: L x = k on p + span D ⟺ L p = k and L·D = 0.
- `case_union`: a relation valid in every case of a complete split is valid on the family.

## 2. Mechanism (`t355.rs`), no witness used for the decision
1. Peel, gauge an edge or triangle, propagate (unit + parity components).
2. Probe every register: split over its colours, propagate each case with the relations learned so far (`prop_plus`
   substitutes the shared component registers into every relation, eliminates, and feeds forced symbols back).
3. Each surviving case is contained in an affine space (point + component toggles + free registers). The affine hull of the
   cases is p₁ + span(directions, p_k − p₁); every functional annihilating it is a new invariant (`hull`, then `Rel.insert`).
4. Repeat until rank and registers are stable. Refuted splits refute the graph.
Inverse reconstruction: each relation eliminates one coordinate; back-substitution restores it.
Cost: ≤ 3k probes per round, each probe one elimination on ≤ 2k × 2k bits; the rank can grow ≤ 2k times and registers shrink
≤ 2k times, so polynomially many rounds (observed ≤ 5; the code caps at 20).

## 3. Falsification with Kempe mobility (witness used only here)
From the verified certificate, all Kempe moves that avoid the gauge anchors are applied breadth-first (cap 4096
colourings); their directions form D with rank ρ. Then (learned rank) ≤ (true invariant rank) ≤ 2k − ρ.
A move through an anchor followed by re-gauging equals a product of the other moves, so it adds no direction.

| Instance | k | Rank after propagation → final (from hulls) | ρ | 2k − ρ | Gap | Closure nodes without → with |
|---|---|---|---|---|---|---|
| circ(30;1,4) | 30 | 10 → 11 (1) | 49 | 11 | 0 | 12 → 12 |
| Petersen / gp(8,3) / gp(12,5) | 10 / 16 / 24 | 8 → 8 (0) | 12 / 24 / 40 | 8 | 0 | unchanged |
| K₂,₂,₂ / K₃,₃,₃ / wheel:6 | 6 / 9 / 7 | full rank at once | 0 | 2k | 0 | 0 |
| planted:120 d 3.0 | 19 | 15 → 19 (4) | 19 | 19 | 0 | 4 → 4 |
| planted:120 d 6.0 | 115 | 41 → 221 (8) | 9 | 221 | 0 | 14 → 9 |
| planted:30 | 26 | 33 → 42 (9) | 8 | 44 | 2 | 3 → 3 |
| planted:90 | 50 | 21 → 22 (1) | 75 (capped) | 25 | 3 | 13 → 13 |
| rand:60 d 4.0 | 40 | 22 → 47 (20) | 3 | 77 | 30 | 8 → 9 |
| planted:120 d 4.5 | 94 | 23 → 50 (19) | 9 | 179 | 129 | 18 → 18 |
| planted:200 d 4.5 | 153 | 33 → 55 (22) | 17 (capped) | 289 | 234 | 4566 → 3922 |

Uncolourable: K₄, Grötzsch, circ(13;1,5), rand:120 d 4.4, rand:200 d 4.6 — refuted by propagation or a complete split.

## 4. Findings
- **Prediction confirmed:** 0 of all learned relations violate L·D = 0 on any instance; every certificate satisfies them.
- **Gap 0 on nine instances:** there the learned relations are *all* affine invariants of the gauged solution family. On
  Petersen, gp(8,3), gp(12,5) nothing exists beyond gauge propagation; on circ(30;1,4) exactly one extra relation exists
  and probing finds it. Higher-order affine relations are therefore exhausted on these graphs: this route is closed there.
- **Density 4.5:** probing learns 19–22 relations that T354's pair merges did not see, but the registers barely shrink
  (135.3 → 131.2 open bits) and the closure search is unchanged (18 → 18) or 14 % smaller (4566 → 3922).
  The Kempe class of the witness is small (180 colourings, ρ = 9, exhausted at n = 120), so the upper bound is loose and the
  gap (129, 234) is **undetermined**: more invariants may exist, or the solution family has many Kempe classes.
  Whether the learned relations have weight > 2 was not measured.
- **Mobility is state-dependent:** at the witness, 16 of 66 move pairs on circ(30;1,4), 19 of 91 on gp(8,3) and 31 of 231
  on gp(12,5) do not compose to a proper colouring. The span of valid moves is not a set of colourings.
- **No safe reduction from mobility alone:** a Kempe direction shows that a relation is *not* invariant; it never certifies
  a merge. On gap-0 instances without forced relations (Petersen, gp) no affine reduction exists at all.

## 5. Correction to T354
The T354 note read the four vertex-transitive instances as "vertex-transitive colourable graphs have no forced relation".
That generalisation is false: complete tripartite graphs are vertex-transitive and every same-part pair is forced equal.
Run: K₂,₂,₂ = circ(6;1,2) gives 3 probed merges, K₃,₃,₃ = circ(9;1,2,4) gives 6, both collapse to a triangle.
Correct statement: no pair relation exists iff every non-adjacent pair is realised both equal and different.

## 6. Termination with merges and edge insertions
Φ = number of non-adjacent vertex pairs. An edge insertion lowers Φ by exactly 1. A merge of u into v removes the pair {u, v}
and all pairs through u, and can only turn other non-adjacent pairs into adjacent ones, so Φ drops by ≥ 1.
Hence at most C(n, 2) transformations in total, for any interleaving. (Prose proof; not formalised in Lean.)

## 7. Obstruction and next construction
Affine (degree-1) invariants are provably complete on the gap-0 instances and do not reduce work at density 4.5.
Next class: quadratic invariants over F₂ in (α, β) — the colouring constraints themselves are quadratic. Evidence-driven
plan: evaluate all degree-2 monomials on a few sound sample points (probe hull points), take the kernel as candidate
invariants, falsify with Kempe directions, then certify the survivors by probing.

No P = NP claim.
