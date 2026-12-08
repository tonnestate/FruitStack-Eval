# T252 — Equality inheritance (diamond quotient) and copy-chain projection on the tableau (2026-12-01)

**Source.** Owner messages JOIN002 and JOIN003 of 2026-12-01; register go "T252 – Gleichheitsvererbung: Go – PROVED". JOIN003 is recorded here as the application of T252 to the tableau.

**Worked by** owner, reproduced by Claude (Opus 5.5). Checks (owner scripts copied unchanged; their blob hashes equal GitHub `tonnestate/FruitStack-Eval`, commits 76b76cca and 17c46b99):
- `checks/JOIN002/owner/omega_inherited_quotient.py` → `.out`. SHA-256 761ba682…e467, matches the owner's value.
- `checks/JOIN002/quotient_sound.py` → `.out` (Claude).
- `checks/JOIN003/owner/omega_tableau_quotient.py` and `scaled_du.py`. The re-run `rerun.csv` is identical to the owner's `omega_tableau_quotient.csv`.

## 1. Equality inheritance (PROVED)

- **Rule.** If u and v are non-adjacent and both adjacent to both ends of an edge rs (a diamond), then c(u) = c(v). In canonical coordinates (T251) this reads a_u + a_v = 0 and b_u + b_v = 0.
- **Quotient.** G/∼ is the graph with these equalities contracted. G is 3-colourable ⟺ G/∼ is defined (no loop) and 3-colourable.
- **Exhaustive check.** Over all labelled graphs on 5 vertices (1 024 graphs, 331 contractions) and 6 vertices (32 768 graphs, 18 759 contractions) there are 0 mismatches.
- **Combined method.** Owner's example: Grötzsch with one split vertex (14 vertices, 25 edges). 4-consistency reaches a fixpoint without contradiction, and canonical degree 1 fails. Quotient plus degree 1 refutes it with 141 terms, re-expanded and checked. The combined method is strictly stronger than either part on this instance.
- **Moser spindle.** Two diamonds give c(0) = c(7) and c(2) = c(7). The edge 02 then contracts to a loop, so UNSAT follows by inheritance alone.

## 2. Limits (PROVED or measured)

- The rule needs triangles: a diamond contains two. In the 6-vertex exhaustive run it never fired on a graph without a triangle. On triangle-free graphs (Grötzsch, all Mycielski graphs) it is empty.
- Literature, FROM MEMORY and NOT REVIEWED: 3-colourability stays NP-complete on triangle-free graphs (Maffray–Preissmann).
- The family G_m (Grötzsch with m diamond chains) keeps a constant residual dimension by construction. It does not show that D_U's branches have this form.
- Related known frameworks, FROM MEMORY and NOT REVIEWED: k-consistency combined with linear algebra (cohomological k-consistency, Ó Conghaile; BA^k, Ciardo–Živný). Novelty is NOT REVIEWED.

## 3. JOIN003 — copy-chain projection on the scaled counter tableau (`scaled_du.py`)

- **Identity (PROVED).** ∃a,b: (x+a+b = 1) ∧ (y+a+b = 1) ⟺ x = y. The equality is exact over Boolean values.
- **Counts.** The encoder adds 2(3m − v) auxiliaries and rows on top of the raw system (m rows, v variables). Hence V = 9m − 2v and M = 7m − 2v, and projection returns exactly (v, m). Confirmed on all 24 instances.
- **What the 80.76 % elimination is.** At 2^7 time steps the variables drop from 143 549 to 27 617. This undoes the encoder's own occurrence splitting, an identity by construction. It is not a reduction of the computation.
- **The real measurement is the equality closure on the raw system.** It removes only a further 0.8 % (27 617 → 27 391). It detects the wrong-output instances only at 2^2 steps, 2 of 24 rows; from 2^3 steps on it finds no conflict. JOIN002 inheritance therefore barely acts on this tableau and is no decision procedure there.
- **Address map.** A regular local tableau needs only an addressing circuit of size poly(log T + n) = poly(n²) to point occurrences at their (t, p, k) owner. This bounds the address map, not the witness. The tableau constraints remain exponentially many.

## 4. Status

The rule, the quotient theorem, the projection identity and the measurements are PROVED (computed and reproduced). The application to D_U is OPEN: the run covered the counter machine, not U. The P ≠ NP chain still rests on (B) and stays OPEN. OBL-Ω is OPEN.
