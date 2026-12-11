# T247 — Interval composition in the monoid of partial symbol maps (2026-12-01)

**Source.** Owner message 2026-12-01. Owner script received in a follow-up message; stored unchanged as `checks/T247/owner/T247_interval_event_algebra.py` next to the unchanged T246 script (SHA-256 740f5760…), run isolated → `checks/T247/owner/owner_run.out`, rc 0. Own independent check as below.

**Worked by** Claude (Opus 5.5). Check: `checks/T247/interval.py` → `interval.out` (uses the unchanged T246 owner model).

## 1. Owner claims

| Claim | Status |
|---|---|
| The 9 partial maps {0,1} ⇀ {0,1} form a monoid under composition | PROVED; closure and associativity checked over all 9³ triples |
| G_{u,v,p} = G_{m,v,p} ∘ G_{u,m,p} | PROVED (associativity) |
| One interval result = 4 bits, independent of interval length | PROVED (9 elements) |
| Reconstruction from first read a, last write b and the first non-bijective map: none → id/NOT by a = b; conditional → {a ↦ b}; constant → const b | PROVED: before it only permutations; a conditional map leaves one start value, which must be a; after a constant the value is deterministic and the valid run keeps it defined. Check: all 3 110 valid sequence–input pairs of length ≤ 4 (incl. empty), 0 failures — same count as the owner |
| 1 522 runs, 24 552 corrupted control traces, 0 undetected | REPRODUCED twice: owner root check (asserted equal to the T246 skeleton check on every mutation) and my dyadic G checker |
| 2 412 visit intervals | REPRODUCED: all contiguous sub-intervals of each cell's visit word (1000+800+320+168+32+92); positions 2 062 as in my count |
| Max visits / resets per cell 1,1,2,2,3,3 for t = 1..6 | REPRODUCED (visits) |
| Three laws (leaf, dyadic composition, root defined at c(0,p)) with correct K are necessary and sufficient | PROVED: a composite of partial maps is defined at c₀ iff every step is defined along the actual value path |
| Certificate ∃K,G ∀j,i,p,t: Π₁ check, Σ₂ search | PROVED |
| G → reads: a_t = G_{[0,t),p_t}(c₀) via ≤ log T dyadic pieces | PROVED, unconditionally: s_J ≤ poly(s_K + s_G + n²) |
| Under P=NP, G from a compact event circuit J by existence queries + §3 | PROVED (J contains a_t, b_t) |

## 2. Precisions (PROVED)

- **The parity obstacle is moved, not removed.** The monoid contains the group Z₂ = {id, NOT}. Computing G from K alone is a product over an exponentially long word in this monoid; its group part is exactly the T246 parity (a ⊕-count). The §3 reconstruction avoids the count only because it reads a and b from J. Hence: under P=NP, G from J — yes; G from K — only without NOT events or with few, searchable NOT events (as in T246). For verification, G as a witness removes the count, like π did in T246.
- **Known structure (from memory, NOT REVIEWED).** Dyadic interval products are segment trees / prefix products over a finite monoid. Word problems of finite monoids: aperiodic → AC⁰, with group Z₂ → needs parity (Barrington–Thérien 1988; Krohn–Rhodes decomposition). This is the circuit-complexity form of the observation above.
- **Witness size.** G has inputs (j, i, p) of O(n²) bits each; s_G is a new size, not bounded by s_K. The gain over T246 is uniformity (one law instead of r, π, L), not a proven size reduction; no size measurement exists yet.

## 3. Classification (PROVED)

- s_K(n) + s_G(n) = 2^{o(n²)} for all accepting D_U runs is (B) (Σ₂ form ∃K,G ∀). Under P=NP false infinitely often (T183.65); unconditionally OPEN. Owner states the same.
- Constant result size per interval ≠ small description of all interval results (owner, correct).

## 4. Verdict

- Monoid, composition law, reconstruction law PROVED; 3 110 pairs, 2 412 intervals and 24 552 mutations REPRODUCED (owner script + own check).
- Root types over 2 062 cells: {0↦0} 1 482, {1↦…} conditional 340, id 166, const 52, NOT 22 — the net parity is nontrivial on 22 cells only.
- Precision: Z₂ inside the monoid carries the parity; avoided only via J, not via K.
- (B) OPEN; P ≠ NP not claimed.
