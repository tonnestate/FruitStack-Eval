# T239 — Finite Interface Obstructions and Recursive Witness Composition (2026-12-01)

**Source.** Owner message of 2026-12-01 (owner proposed "T238 – …"; T238 was already used, so this is T239). Earlier recursive colour-witness composition (ternary shift, Bernoulli folding, addressable reconstruction).

**Worked by** Claude (Opus 5.5). Check: `checks/T239/interface.py` → `interface.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| Interface matrix M ∈ {0,1}^{3×3}, M_ij = ∃ cross edge with colours (i, j); fixed witnesses c_A, c_B are mergeable by a colour permutation π iff M_{π(j),j} = 0 ∀j | PROVED |
| Table over all 512 matrices (cyclic shift / any permutation) | REPRODUCED exactly (rows 3: 84/57/78, 4: 126/45/81, 5: 126/18/36, 6: 84/3/6, ≥ 7: 0) |
| Exactly 15 minimal incompatible patterns: 3 full rows, 3 full columns, 9 2×2 rectangles; each failure has a witness of ≤ 4 cross edges | PROVED (Hall / Frobenius–König on the zero pattern: a deficient set S of rows has \|S\| = 1 → full row, \|S\| = 2 → rectangle, \|S\| = 3 → full column); check: 15 minimal, sizes 3×6, 4×9 |
| Three cross edges: only "A-colours equal, B-colours all distinct" or the reverse are incompatible | PROVED; check: 36 of 729 colourings, all of these two types |
| Under P = NP: each M_ij is an existence query, C_interface ≤ 9·poly(L) + O(1), independent of the number of cross edges | PROVED (compact colourings and edge relation) |

## 2. Classification (PROVED)

- **Scope of the 9 bits.** M certifies (in)compatibility of one fixed pair (c_A, c_B) up to colour permutation. 3-colourability of A ∪ B asks ∃c_A ∃c_B; M depends jointly on both boundary colourings, so it does not factor into per-side summaries.
- **The per-side summary needed for the decision** is the set of boundary colourings realisable in A (up to permutation): up to 3^{w−1} profiles for an interface of w vertices. That is the interface width / contraction width of T215/T221; on expanders w = Θ(N). The 9-bit law removes the edge-count factor of the check, not the width of the existential.
- **Owner's §7 limitation is exactly this** (alternative sub-colourings). Excluding them is a Π-type statement over all c_A, c_B: by T237 the k-local closure can attempt it per instance; under P = NP compact certificates for D_U are excluded i.o. (hierarchy); unconditionally OPEN ((B)).
- **Witness size.** Every failed merge of fixed witnesses has a ≤ 4-edge certificate — a clean local obstruction law. It is a refutation of a pair, not of the instance.

## 3. Verdict

Owner law CONFIRMED and fully recomputed: 15 minimal interface obstructions (Hall), 9-bit interface check, edge count removed from the check cost. The existential over sub-colourings keeps the width obstacle. OPEN; P ≠ NP not claimed.
