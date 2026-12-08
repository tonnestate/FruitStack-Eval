# T130 — TEOSC: affine normal form, restriction lemma, linear interval bound (2026-11-29)

Status: **PROVED (known), linear bound.** No new lower bound for target B. Owner order 2026-11-29: §11–§14 as a small Lean package; §15 not started; §17 clocks kept; §18 limited to R01/R02 as a novelty check for §12.

## 1. Statements (owner TEOSC sec. 11–14, sec. 22 items 1–14)

Model: straight-line program P over F₂ with ops input/constant/XOR/AND; `nmul P` = number of AND gates; `outs` = output wires.

| Item | Statement | Lean (formal/temporal) | Level |
|---|---|---|---|
| 1–5 | G = E(a,b,1) = NOR, ANF, NOT/OR/AND/XOR via G, gadget unique (one-hot p_ab, h = a) | TEOSC.lean `G_eq_nor`, `G_anf`, `*_via_G`, `gadget_unique` | L3, no axioms |
| 6 | exact affine normal form: each wire affine in (y, z), z = AND outputs | TEOSCAffine.lean `nf_exact`, `nf_affine` | L3 |
| 7 | normal form reads z only below \|P\| (`nf_local`, L3); z is read exactly at the nmul AND positions by definition of `stepNF` (not a separate lemma) | `nf_local` | L3 (support) / definitional (count) |
| 8 | one affine equation costs ≤ 1 dimension of the coset | `restrict_one` | L3 |
| 9 | coset through x of dim ≥ m − nmul P on which every wire is affine | `dim_bound` | L3 |
| 10 | dim ≥ m − nmul P − \|outs\| on which all outputs are constant | `fibre_bound` | L3 |
| 11 | continuation: equal state at a + equal suffix ⇒ equal state afterwards | TEOSC.lean `continuation`, TEOSCAffine.lean `continuation` | L3 |
| 12 | search outputs are injective on YES inputs | TEOSC.lean `search_injective` | L3 |
| 13 | Q_I + S ≥ ℓ for a correct search streamer whose interval map is computed by P | `interval_bound_prog` | L3 under modelling hypothesis `hprog` |
| 14 | global Q ≥ N − S (a = 0, ℓ = N) | `global_bound` | L3 under `hprog` |

Axioms: TEOSC.lean none / propext+Quot.sound; TEOSCAffine.lean propext, Classical.choice, Quot.sound. No sorry. Finite cross-check: checks/T130_affine_restriction_check.py (3000 circuits, 339628 points, 0 fibre violations).

Modelling hypothesis (explicit, not proved): `hprog` — the state after the interval is a function of the program outputs. It is the definition of "the update map is computed by P", not a derived fact. Not formalized: that chaining the streamer's per-update circuits yields such a P (depending on T and a; incoming state folded in as a constant) with nmul = sum of per-update AND gates and |outs| = state bits. "Q_I" in item 13 therefore means the AND count of some P satisfying `hprog`.

## 2. Why the bound is linear (F19 dimension cap)

Counting codimensions in F₂^ℓ never yields more than ℓ. Per update the streamer reads one bit, so Q_I ≥ ℓ − S means ≈ 1 AND gate per update — consistent with trivial streamers. Heuristic (not proved): a superlinear bound would require per-update multiplicative complexity > n^c, i.e. a superpolynomial circuit lower bound (same obligation as T127.B(b), RECHENZEIT). §13 generalizes the earlier F₂ affine-update lemma S0021 (k = 0; G0006/G0007/G0017 in QE-STAR-RECONSTRUCTION.md). F05 (heuristic, not in Lean): an MMW oracle gate of fan-in t costs ≤ t dimensions, so the oracle is not excluded by this argument.

## 3. §18 novelty check, reduced to R01/R02 (for §12 / item 8–10)

- R01 multiplicative complexity: affine restriction after fixing AND inputs is the standard argument that a function of multiplicative complexity k is affine on an affine subspace of codim ≤ k (Boyar–Peralta line of work; [UNVERIFIED citation, not re-read this round]).
- R02 affine restrictions / gate elimination / parity decision trees: the fibre bound dim ≥ m − k − r is the folklore PDT simulation of a circuit with k AND gates.
- Verdict: **KNOWN**. Nothing in items 6–14 is claimed as new; the contribution is the formalization only.

## 4. Not done / kept

- §15: not started — no concrete, falsifiable hypothesis stated (consolidation order).
- §17 three clocks: **kept** (owner: "Uhren nicht streichen"). No new clock inequality is claimed; the clocks do not appear in items 1–14.
- Remaining obligation for B unchanged: T127.B(b) OPEN (RECHENZEIT), paused.
