# T225 — Free representation, operation cost, directed energy ⟺ inductive relation (2026-12-01)

**Source.** Owner message of 2026-12-01: precise potential definition u: V → ℚ on Ω, symmetric and directed energy, cost C(u) = C_repr + C_eval + C_verif, inner-product test, u = 1 − I.

**Worked by** Claude (Opus 5.5). Check: `checks/T225/directed.py` → `directed.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| u: V → ℚ, representation free; E_T quadratic in values, no degree bound on u | PROVED (definition) |
| Inner product: H H^T = 2^n I, rank 2^n; 2^n − 1 monomials in the x_i y_i; F₂ degree 2; real degree 2n; n AND + (n−1) XOR (31 for n = 16) | PROVED; check n = 1..6 |
| Degree, term count and rank fail as isolated cost measures | PROVED (IP and T224 parity are small circuits) |
| u = 1 − I: E_T^+(u) = 0 ⟺ Succ(I) ⊆ I | PROVED (positive increment only on edges I → ¬I) |
| Compact directed potential with E^+ < 1 and bounded bit length ⟺ compact inductive relation (with boundary conditions, up to poly overhead) | PROVED. ⇐ by u = 1 − I. ⇒ by T222 §4: \|J_vw\| = max(0, δ − 1/(2T)) depends only on δ⁺, so the bound \|J\| ≤ (T/2)(δ⁺)² and Σ\|J\| ≤ E^+/2 < ½ hold with the directed energy. Check: 2000/2000 random low-energy instances gave an inductive I_b |
| Degree test to be dropped as a general search criterion | AGREED (T224 §2) |

## 2. Classification (PROVED)

- **C(u) is circuit size plus verification.** Representation + evaluation of u over every listed operation (field change, auxiliary variables, factorisation, recursion, addressing) is simulated by a Boolean circuit with polynomial overhead, so C_repr + C_eval = circuit size up to poly. This is the representation-free measure of T224.
- **C_verif is not free.** Checking Succ(I) ⊆ I for a compact I is a ∀-statement over (t, x): Π₁ (coNP), poly only under P = NP. Unconditionally the global validity needs its own proof; that is the T155 C1 / (B) k = 2 form.
- **Consequence.** The directed potential theory reduces exactly to compact inductive relations (owner, correct). The reject side of D_U is therefore: existence of a small circuit I with Succ(I) ⊆ I and the boundary conditions. Under P = NP excluded on the diagonal (183.65); unconditionally OPEN, non-relativising (Cor 190.3).
- **Literature (from memory, NOT REVIEWED).** For IP even sign-rank is 2^{Ω(n)} (Forster 2001), yet IP has linear-size circuits. A fourth isolated measure that fails, same lesson.

## 3. Verdict

Owner identities CONFIRMED, the equivalence also with directed energy (my check). High degree, monomial count, rank (and sign-rank) are excluded as decisive obstacles. The remaining open quantity is the circuit size of an inductive relation for D_U with its Π₁ verification. OPEN; P ≠ NP not claimed.
