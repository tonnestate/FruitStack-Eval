# T238 — Address length on D_U: explicit configurations fail; cell-wise invariants (2026-12-01)

**Source.** Owner message of 2026-12-01 (T171 definition, T155 tableau addressing).

**Worked by** Claude (Opus 5.5). Corpus read: T171 l.33 (D_U(⟨i,y⟩) = 1 iff M_i does not accept within n·2^{n²} steps), T155 C1 l.50–64. Analytic only.

## 1. Owner claims

| Claim | Status |
|---|---|
| T171: D_U(⟨i,y⟩) = 1 ⟺ M_i does not accept within T = n·2^{n²} | CONFIRMED (T171 l.33) |
| Fixed M_i: counter with ⌊n²/4⌋ bits, one new cell per step, accept at the end; space S(n) = 2^{⌊n²/4⌋}, time poly(n)·2^{n²/2} = o(T); so D_U(⟨i,y⟩) = 0 for long y | PROVED |
| Explicit full-configuration addresses: a(n) ≥ 2^{⌊n²/4⌋} on these rejected inputs, so k_min(n) + a(n) = 2^{o(n²)} fails for this representation, even with one-gate separators | PROVED. (Representation-specific; not a circuit lower bound — owner, correct) |
| Cell addresses j = (t, p): O(n²) bits | PROVED |
| A time coordinate alone cannot separate; an accept bit needs an inductive relation | AGREED |

## 2. Repair: cell-wise inductive relations (PROVED)

- Replace configuration-level invariants by a **cell-wise relation** R(t, p) ⊆ Σ (allowed symbols per tableau cell), given by a circuit on the O(n²)-bit address.
- **Inductive** means: for every (t, p) and every choice of symbols in R on the window of row t around p, the forced symbol at (t+1, p) lies in R(t+1, p); the input row lies in R(0, ·). This is one ∀ over (t, p, window): Π₁, size poly(|R| + n²).
- **Sound for rejection:** if the accepting symbol is not in R(T, p) for any p, the run does not accept (induction on t; R over-approximates the true tableau). Single-valuedness (T155 C1) is **not** needed for this direction; singleton R is the exact succinct tableau (T220 flow witness).
- **Form:** ∃R ∀(t, p, window) — (B) with k = 2 on the cell space, i.e. T225 transferred to tableau cells. Pointwise per target (T235) adds ∀p ∃R_p: k = 3.
- **Under P = NP:** cost poly(|R| + n²); the hierarchy excludes |R| = 2^{o(n²)} with exclusion on infinitely many rejected inputs of D_U. Unconditionally OPEN, non-relativising.
- **Locality caveat (T237/T234).** R is a non-relational (per-cell) abstraction. Its strength comes from the circuit for R, not from relations between cells; correlations between cells must be encoded in how R depends on (t, p). Whether the counter machine above has a small R: yes (the singleton R from the counter value at time t is computable from t by a small circuit). So the obstruction in §1 is purely representational.

## 3. Verdict

Owner's address-length argument CONFIRMED: explicit configuration objects cannot meet the 2^{o(n²)} budget on D_U. With T155 cell addressing the separation problem becomes ∃R ∀(t,p,window) on O(n²)-bit addresses — again (B), now in its cleanest k = 2 form. OPEN; P ≠ NP not claimed.
