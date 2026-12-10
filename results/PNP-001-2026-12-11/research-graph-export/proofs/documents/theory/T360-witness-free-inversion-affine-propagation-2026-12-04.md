# T360 — Witness-free constructive inversion of the product-of-affine residual (Claude, 2026-12-04)

Owner directive "Exclusive PNP-001 Priority": return to constructive function inversion x'=R(f,y);
reuse V26 §5/§6 (Lemma 6.5a = constructive affine reconstruction **given** a witness t*); the open
obligation is to determine the consistent vanishing factors **without** a known t* and **without** a
decision oracle. Do not relocate the cost into another operator.

**Provenance note.** The exact labels "V26 Theorem 5.1 / Lemma 6.5a" are not separately locatable in
`manuscript/` (v0.92 Theorem 5.1 is "Temporal balance"; `6.5a` string hits are false positives). I use
the residual object **as the directive defines it** — `q_j(t)=ℓ_j(t)·k_j(t)=0`, both factors affine
over F₂ — which is the object documented in `theory/T344-…md §5` (consistent α ⟺ an independent set
meeting every odd cycle; the solution set is a union of affine cosets, not affine).

Artefacts: `lean/T360_WitnessFreeInversion.lean` (11 theorems, rc=0, no sorry);
`checks/t316/src/bin/t360.rs` + `checks/t316/t360-2026-12-04.out`. RustedDuck/V26 untouched; no
compression work.

## What is NEW here (vs existing knowledge)

Existing (not re-proved): Lemma 6.5a reconstructs **given** t* (pick, per clause, the side that vanishes
at t*); search↔decision equivalence (T359); the union-of-cosets blow-up (T358).

New in T360:
1. **The witness-free constructive core is isolated and proven.** Sound affine propagation determines a
   forced vanishing side for *every* solution using only "ℓ_j ≡ 1 on the current affine region A" — a
   predicate on (clauses, A) that **never references a solution t\*** and **invokes no oracle**. Lean
   `force`, `force_sym` (forced side), `infeas` (refutation ⊥). This is the t\*-free analogue of 6.5a:
   6.5a needed a witness to pick all sides; propagation picks all *forcible* sides with none.
2. **Positive inversion result for a non-trivial subclass** (Lean `forcing_complete`): if propagation
   drives A to satisfy every clause identically, then **every point of A is a preimage** — reconstruction
   is one Gaussian elimination, **O(n³), unconditional, zero branching, no witness**. Measured: the
   `cascade:n` family (n=8,32,128) is forcing-complete, β=0, solved by the core alone.
3. **Exact localisation of the remaining cost as an intrinsic, measured invariant** — not a relocation.
   Lean `decomp`: a point solves iff each clause has a vanishing side, so the residual is 2^β affine
   subspaces, β = #clauses still ambiguous at the propagation fixpoint. Reconstruction cost is
   **T_R = T_propagate(poly) + 2^β·O(n³)**. β is computed by the poly core and reported — it is the
   cost *exponent*, exposed, not hidden in an unanalysed operator.
4. **The obstruction, constructed and proven** (Lean `no_force_x/y`, `two_solutions`): the system
   `x·y=0` on F₂² is consistent, the core forces nothing, and two solutions use **opposite** vanishing
   sides — so no witness-free rule can commit the clause to a side. β = full. This is the exact wall.

## Measured (t360.rs, F₂ affine-propagation engine; local/synthetic only)

| instance | n | m | forced | β | T_R | reading |
|---|---|---|---|---|---|---|
| cascade:8/32/128 | n | n | all | **0** | 2⁰·O(n³) | forcing-complete → **poly inversion by the core** |
| maximal:4/16/64 | 2m | m | 0 | **m** | 2^m·O(n³) | core blind: generic product-of-affine |
| rand n=40 m=60 w∈{1,2,4,8} | 40 | 60 | 0 | **60** | 2⁶⁰·O(n³) | β maximal **for every width** |
| AES SPN, 1 pair | — | — | — | =keybits | 2²⁰·O(n³) | key residual **non-affine** (19 keys, not XOR-closed) |

**Honest correction of a prior guess.** I expected β to shrink with narrower factor width w. It did
not (β=m for all w). Reason the measurement exposed: forcing is seeded only by factors that are
*constant on A* (e.g. a literal "1" factor, as in the cascade); random forms — of any width — are
non-constant, so nothing propagates. The discriminating structure is **presence of forcible
constant-on-A factors**, not width. The forcible fragment is exactly where the core wins (β=0).

**AES-256 reference (local data only).** The S-box makes the known-plaintext key residual **non-affine**
(measured: the 19 keys consistent with one pair are not XOR-closed). Affine propagation can represent
and force **only** an affine region, so it forces 0 key bits; β = keybits; T_R = 2^{keybits}·O(n³).
This is ordinary decryption (known key, poly) vs unknown-key reconstruction (β maximal) — the same
non-affine wall as 3-COL. AES-256 is a fixed-size instance, not an asymptotic family.

## Actual reconstruction cost, then Landau

Derived, not assumed: **T_R(N) = T_propagate + 2^β · T_gauss**, with T_propagate = O(m·n²) (each clause
test is one reduction against the RREF basis, ≤ m·n updates, repeated ≤ m rounds) and T_gauss = O(n³)
per branch. β ∈ {0,…,m} is computed by the poly core.
- β = O(log n): **polynomial** reconstruction (the forcing-complete subclass is the β=0 case).
- β = Θ(n): **exponential** — and β = m is forced by the constructed family and generic/AES residuals.

## Genuine advance vs remaining obligation

Advance: the witness-free, oracle-free core is now a proven, sound, poly operator that (i) determines
all forcible sides with no t\*, (ii) **fully inverts** the forcing-complete subclass in O(n³), and
(iii) exposes the residual cost as the single measured integer β. This answers "determine the vanishing
factors without a witness" **exactly as far as sound local deduction can go**, and no further.

Remaining obligation (unchanged in location, now sharp): make β poly-bounded, i.e. resolve ambiguous
clauses (both factors non-constant on A) without the 2^β branch. `two_solutions` shows no **local**
rule can; a poly method would need a global, non-affine, non-oracle deduction that provably does not
yet exist. This is the P=NP wall, not relocated but **quantified**: the open quantity is β, and it is
Θ(n) on the constructed family and on the AES key residual. **No P=NP claim.**
