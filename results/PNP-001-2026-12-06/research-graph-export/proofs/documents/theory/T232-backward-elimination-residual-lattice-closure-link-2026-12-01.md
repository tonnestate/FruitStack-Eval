# T232 — Link T117 + T174 + T183 + T230: lattice closure as search for T183's missing representative (2026-12-01)

**Source.** Owner message of 2026-12-01 (chat search back to 2026-11-19; three-level layout geometry / algebraic computation / self-completion).

**Worked by** Claude (Opus 5.5). Corpus read: T183 §§ lines 30, 90–96, 404–419; T117 §§4–6. No new script (all identities are one-line or already checked).

## 1. Owner claims

| Claim | Status |
|---|---|
| δ_h(c) = 1 − (c − h)² is the exact selector on F₃; Σ_c δ_{ab}(c)F(c) = F(ab) | PROVED (c − h = ±1 ⇒ (c − h)² = 1) |
| Telescoping F_g − F_{g−1} = (c_g − h_g)L_g, composition C_{s,t} = C_{s,m} + C_{m,t} | CONFIRMED (T174/T183 corpus) |
| T183: residual 1 − o − r^Tλ* = (1 − D_U(x))·δ_{c*} | CONFIRMED (T183 l.30, l.404–419; 33 cases) |
| Smith normal form UBV = diag(s_i): z ∈ im_ℤ B ⟺ (Uz)_i ≡ 0 mod s_i (i ≤ r), (Uz)_i = 0 (i > r); no factorisation needed | PROVED (im B = U^{−1} im D, V unimodular) |
| Under P = NP: log₂C ≤ a(n) + kℓ(n) + O(log(b + a(n))) for d = 2^{a}, L = 2^{ℓ}; a, ℓ ∈ o(n²) ⇒ below the diagonal bound | PROVED as a cost statement, conditional on separation |
| No corpus theorem guarantees that T174 elimination closes on Ω via T230 within the resource bound | AGREED |

## 2. The link (PROVED)

- T183's exact failure point (l.94) is: the residual (1 − D)δ_{c*} needs a **compact propagating (invariant-induced) representative**. By T225 that is a compact inductive relation I with Succ(I) ⊆ I and the boundary conditions.
- T230 (with T229 profiles) is a terminating **search procedure** for such an I inside a fixed class (ℤ-lattice of observations φ + finite profile domains), returning the least inductive member of the class. So T183 + T230 = "find the representative, restricted to lattice/profile form".
- **Per-instance form.** With φ = configuration bits (d = poly(n)) and the counterexample query "∃c: c ∈ I_Λ ∧ F(c) ∉ I_Λ" (poly size; it ranges over all configurations in I_Λ, not only reachable ones), each step is one NP query and K ≤ d + d·log₂√d.
- **Consequence under P = NP (PROVED).** The procedure then runs in poly(n) per instance. If its fixed point separated for all rejected x, D_U would be in P, contradicting the hierarchy. Hence under P = NP the lattice/profile closure with polynomial d **fails on infinitely many rejected inputs of D_U**: the closure leaks into accepting configurations. With d = 2^{o(n²)} the same holds by the owner's cost formula.
- **Unconditionally.** A direct proof that the closure leaks on D_U would be a per-method lower bound (T47/T221 type), not P ≠ NP. Separation for D_U with subdiagonal d is a special case of (B), OPEN, non-relativising (Cor 190.3). T117's "constant local gate order" is the candidate source of non-relativising structure; no corpus result connects it to the closure.

## 3. What a real computation can measure

On small explicit machines (the tableau encoding of T155, positive 1-in-3 via T208): run the lattice/profile closure with φ = configuration bits plus T174 gate-local selector values, record (i) separation yes/no for rejected inputs, (ii) K vs the bound, (iii) where the closure leaks (which accepting configurations enter, after how many steps). The leak pattern is the measurable object; per the consequence above it must occur for D_U under P = NP.

## 4. Verdict

Owner identities CONFIRMED. The four-theorem link is exact: T230 searches for T183's missing representative in lattice/profile form. Under P = NP that search provably fails on D_U infinitely often for subdiagonal d; unconditionally OPEN. P ≠ NP not claimed.
