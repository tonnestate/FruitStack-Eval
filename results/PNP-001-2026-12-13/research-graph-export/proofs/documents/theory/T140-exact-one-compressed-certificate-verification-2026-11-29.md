# T140 — Exact-One: compressed product certificate, Boolean identity testing, IPS lifting (2026-11-29)

Status: **PROVED (elementary): the compact certificate exists for every unsat instance and moves the entire hardness into verification; verifying it is coNP-complete; lifting it to ordinary IPS for all instances implies coNP ⊆ MA. BARRIER, no new lower bound.** T138 status: provisional (not independently verified). T127.B(b), (40a), (8) OPEN.

## 1. T138 completion (owner §1)
- Dynamic PC transfer, all rules checked. φ₀: F₂[y] → F₂[x], y_j ↦ σ(y_j) (deg ≤ 2), is a ring homomorphism of the **polynomial** rings. Parity identities of the gadget hold exactly in F₂[x] (no x² = x needed), so φ₀(z(y)) = σ(z) exactly. Linear combination: degree ≤ 2·. Multiplication by y_j: simulated by multiplying with each monomial of σ(y_j), degree ≤ 2·deg. Boolean axiom y_j² − y_j ↦ σ(y_j)² − σ(y_j) ∈ (x² − x), derivable in degree ≤ 4. Residual generator ↦ σ(z_a)σ(z_b) ≡ p_C or 0 mod (x² − x), derivable in degree ≤ 4. Hence deg_PC(F) ≤ max(2·deg_PC(residual system), 4), and the same holds for the original Exact-One encoding (all generators map to 0, p_C, or Boolean consequences).
- Size (owner: IPS99 Thm 6.2). Statement used [recalled; the ECCC TR97-042 text is not machine-readable (Type-3 fonts), so it was NOT re-read]: a PC refutation with S monomials of degree-≤k polynomials in v variables yields one of degree O(√(v log S)) + k. With v ≤ N, k = 2 and degree Ω(N): **S_PC = 2^{Ω(N)}** — CONDITIONAL on the exact hypotheses of IPS99 Thm 6.2 (field, Boolean axioms, size measure), to be checked against a readable copy.

## 2. Product identity (owner §2) — PROVED
R_d = F₂[y]/(y_i² − y_i), P₀ = 1, P_i = P_{i−1}(1 + q_i).
- P_{i−1} + P_i = P_{i−1}q_i (char 2), so Σ q_i P_{i−1} = P₀ + P_m = 1 + P_m. This holds in the **polynomial ring** F₂[y], not only in R_d.
- As a function on F₂^d, P_m = ∏(1 + q_i) is the indicator of the common zero set, i.e. of the Exact-One solutions. So P_m = 0 in R_d ⇔ unsat, and then 1 = Σ q_i P_{i−1} in R_d.
- Circuit: given the q_i, the P_i chain costs m multiplications and m additions, and the sum another m multiplications and m additions: O(m) extra gates, degree up to 2m.
- Check (T140_product_identity_pit.py, owner instance n=12): identity holds at 200/200 random points of GF(2⁸); P_m = 0 at all 8 cube points.

## 3. Verification is the whole problem (owner §3, §4, §6) — PROVED
- Deciding "P_m = 0 in R_d" for the circuit of §2 is exactly deciding unsatisfiability of the Exact-One instance, so it is coNP-complete. An efficient exact method for this global identity (for all instances) would give P = NP; a randomized one would give coNP ⊆ BPP. This is the precise form of the owner's §4 question; none of the listed mechanisms (UAF, Blow-Up Graph, ORQ, ROTR, memoized DAG arithmetic, Krylov closure) is a candidate unless it decides coNP.
- Ordinary PIT is the wrong test (owner §6, counterexample): on the same unsat instance P_m is nonzero at 197/200 random points of GF(2⁸), so PIT answers "nonzero" although P_m = 0 in R_d. Random Boolean points detect satisfying assignments only with probability (#solutions)/2^d.
- Representation size, degree, construction and verification separate exactly: size O(m) (compressed), degree up to 2m, construction trivial, verification coNP-complete. The 2^{Ω(N)} PC size bound concerns the explicit monomial form only.

## 4. Lifting to IPS (owner §5) — BARRIER
Need small circuits B_j with P_m = Σ_j B_j(y)(y_j² − y_j) in F₂[y] (then 1 = Σ q_i P_{i−1} + Σ B_j(y_j² − y_j) is a Hilbert-like IPS certificate). Grochow–Pitassi (arXiv:1404.3820, read): Prop. 1.4 — if every tautology has a polynomial-size constant-free IPS proof then NP ⊆ coMA (Merlin guesses the certificate, Arthur checks two PIT instances); over finite fields constant-free is no restriction. Consequences:
- If small B_j existed for every unsat Exact-One instance (constructible or not), the same Merlin–Arthur argument gives coNP ⊆ MA, hence PH collapses. So a universal lifting is implausible.
- Proving that no small B_j exist for an explicit family is a superpolynomial IPS lower bound, which by Grochow–Pitassi would already imply VP ≠ VNP (their main transfer; statement in the paper's §1, not re-derived here).
- So the compressed quotient certificate cannot be turned into a cheap ordinary identity without collapsing PH, and showing it cannot be done is at least as hard as VP ≠ VNP.

## 5. PNP-001 back-transfer
The nonlinear residual is fully captured by one compact object P_m whose Boolean vanishing is coNP-complete. Compression is free; verification carries all of the hardness. No mechanism in T130–T139 decides it. The remaining obligation for this route is a lower bound for deciding "P_m ≡ 0 on {0,1}^d" for compact P_m, which is coNP ⊄ P, i.e. P ≠ NP itself.
