# T251 — Canonical kernel coordinates; NulLA transfer; degree ladder witness (2026-12-01)

**Source.** Owner messages of 2026-12-01 (canonical-kernel NulLA; register go "T251 – Go für die bestätigten Identitäten"). Joint work: owner computation, Claude reproduction and an independent second implementation.

**Worked by** owner and Claude (Opus 5.5). Checks:
- `checks/JOIN001/owner/owner_canon_ns_2026-12-01.py` (owner, unchanged) → `.out`;
- `checks/JOIN001/canon.py` → `canon.out` (Claude, independent);
- `checks/JOIN001/groetzsch.py`, `ns_repr.py`, `nulla_sound.py`, `nulla_fail.py` (Claude).

Literature FROM MEMORY, NOT REVIEWED: NulLA (De Loera, Lee, Malkin, Margulies); Nullstellensatz degree bounds for colouring (Lauria–Nordström).

## 1. Canonical coordinates (PROVED)

On Ω's Exact-One kernel over F₂ (Boolean quotient), put x_{v,0} = a_v, x_{v,1} = b_v and x_{v,2} = 1 + a_v + b_v. Then:
- the vertex Exact-One conditions reduce exactly to a_v b_v = 0;
- each edge uv gives exactly three conditions: a_u a_v = 0, b_u b_v = 0, and (1+a_u+b_u)(1+a_v+b_v) = 0.

The system has 2|V| variables, which matches dim K_G = 2|V| (T174). A certificate 1 ∈ W_d = span{x^J f_i : |J| ≤ d} proves UNSAT.

## 2. Transfer identities (PROVED; checked at all Boolean points)

Let ω ∈ F₄ with 1 + ω + ω² = 0 and z_v = x_{v,0} + ω x_{v,1} + ω² x_{v,2}. Then:
- z_v³ + 1 = a_v b_v;
- z_u² + z_u z_v + z_v² = Σ_c ω^{2c} x_{u,c} x_{v,c}. This uses Σ_c x_{v,c} = 1, which holds identically in the canonical coordinates.

The projection F₄ = F₂ ⊕ ωF₂ → F₂ is F₂-linear and maps 1 to 1. Hence a degree-d NulLA certificate gives a degree-d canonical certificate.

## 3. Measurements

| Graph | Grötzsch | M(C7) | M(C9) | W3–W9 (odd) | W4, W6 (3-colourable) | Moser spindle (7 vertices, 11 edges) |
|---|---|---|---|---|---|---|
| 4-consistency on G | fails (k = 5) | fails (k = 5) | fails (k = 5) | refutes | — | refutes |
| canonical degree 1 | 165 terms | 231 terms | 297 terms | 27 / 75 / 105 / 135 terms | none | **fails** |
| canonical degree 2 | — | — | — | — | — | **85 terms** |

- Owner code and Claude code agree at every point. Every certificate was re-expanded and checked.
- Soundness: no 3-colourable graph was refuted (28 + 35 sampled graphs).
- In a sample of 122 non-3-colourable graphs, canonical degree 1 and F₄ NulLA degree 1 refute exactly the same 121 graphs. The transfer is exact, not stronger.
- Representation changes the degree. The Boolean Exact-One form with an explicit linear vertex equation needs degree 2 where the canonical form needs degree 1.
- Degree ladder: the Moser spindle separates degree 1 from degree 2. Tiles and algebra are incomparable: Grötzsch defeats 4-tiles, the spindle defeats degree 1.

## 4. Status and limits

- The identities, the transfer and the measurements are PROVED (computed). Whether the transfer is new is NOT REVIEWED.
- "NulLA must fail somewhere because it is polynomial" presupposes P ≠ NP and is not used. Unconditional failure needs degree lower bounds for this proof system.
- Nothing here bounds the witness size s(n) of D_U. The P ≠ NP chain still rests on (B) and stays OPEN.
