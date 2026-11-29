# T138 — Exact-One: parity resolution, quadratic residual, closure degree, degree transfer from random 3-CNF (2026-11-29)

Status: **PROVED (elementary) — degree lower bound D = Ω(N) for the static/dynamic algebraic closure of the Exact-One residual, unconditional, via a degree-2 substitution and Alekhnovich–Razborov 2003 Cor. 4.7. Technique KNOWN (degree-preserving reductions in proof complexity); no novelty claimed. Proof-system bound only: NO general time lower bound.** T127.B(b), (40a), (8) stay OPEN. Not independently verified.

## 1. Residual structure (owner §2–§7, checks T138*, T139*)
- x = x₀ + By solves Ax ≡ 1 (mod 2), d = n − rank_F₂ A. Exact-One ⇔ parity ∧ (per clause) ℓ_iℓ_j = 0. On the parity space all three pair products of a clause are the same function 1_{F_c}, F_c = {ℓ_i = ℓ_j = 1} (affine, codim ≤ 2). Unsat ⇔ ⋃F_c covers F₂^d.
- W_k := span{m·r_c : deg m ≤ k−2} (multilinear over F₂ in y). A basis of W₂ has the same zero set (trivial). 1 ∈ W₂ ⇔ some subfamily covers every point an odd number of times.
- Owner instance n=12, m=9 (T138c): rank 9, d=3, 8 parity points, 0 solutions, dim W₂ = 6, 1 ∉ W₂; separating functional = weight on y ∈ {0,2,6} (odd total, even on every F_c); min degree 3. CONFIRMED.
- Owner instance n=28, m=21 (T139): rank 21, d=7, 0 solutions, dim W₂ = 18, W₂ ∩ L = {0}, dim W₃ = 64 = all of deg ≤ 3, 1 ∈ W₃; owner parametrization M matches. CONFIRMED.
- Random near-threshold instances (T139 search, 34183 unsat parity-consistent, d 7–13): none with W₂∩L={0} and 1∉W₃. Random Exact-One collapses by degree 3; growing degree needs constructed families (§2).

## 2. Gadget (owner §3) — PROVED, exhaustive local check T138e
Clause C = ℓ₁∨ℓ₂∨ℓ₃ → E(s₁,s₂,s₃), E(s_i, ¬ℓ_i, w_i); complements E(x, x̄, f); constants E(t,f,g), E(t,f,h), E(t,g,h).
- Constants: unique solution t=1, f=g=h=0 (t=0 would need f+g+h = 3/2). Complement: x̄ = 1−x. Clause gadget: s_i = 1 forces ℓ_i = 1, w_i = 0; s_i = 0 leaves w_i = ℓ_i; so solvable ⇔ some ℓ_i = 1. Gadgets share only x, x̄, f ⇒ equisatisfiable. N = 2n + 6m + 4, M = n + 4m + 3.

## 3. Substitution (owner §4–§5) — PROVED
σ: s₁ = ℓ₁, s₂ = (1+ℓ₁)ℓ₂, s₃ = (1+ℓ₁)(1+ℓ₂), w_i = ℓ_i + s_i, x̄ = 1+x, t = 1, f = g = h = 0 (degree ≤ 2).
- Every parity equation holds identically in the Boolean ring B_x = F₂[x]/(x²+x) (e.g. s₁+s₂+s₃ = ℓ₁ + (1+ℓ₁)(ℓ₂+1+ℓ₂) = 1), independent of satisfiability of F.
- Residual images: clause gadget (0,0,0,p_C), p_C = (1+ℓ₁)(1+ℓ₂)(1+ℓ₃) (all three pairs of the 4th triple give p_C); complement/constant residuals 0.
- Back-transfer: take y = free Exact-One coordinates; y_j ↦ σ(y_j) extends to a ring homomorphism φ: B_y → B_x (every element of B_x is idempotent), and φ(z(y)) = σ(z) for every Exact-One variable z because the parametrization is a linear consequence of parity equations that σ satisfies identically. deg φ(f) ≤ 2 deg f.

## 4. Degree transfer (owner §6) — PROVED
If 1 = Σ_j h_j q_j in B_y with q_j residuals and deg h_j + deg q_j ≤ D, then 1 = Σ_C H_C p_C in B_x with deg(H_C p_C) ≤ 2D (general), ≤ 2D − 1 if every clause has 3 distinct variables (then φ(q_j) ≠ 0 forces deg q_j = 2, because p_C has degree 3 and deg φ(q_j) ≤ 2 deg q_j). A static (Nullstellensatz) certificate is a PC refutation of the same degree. Hence **D ≥ ⌈deg_PC(F)/2⌉** (≥ ⌈(deg_PC(F)+1)/2⌉ for distinct-variable clauses). The same φ maps any dynamic PC derivation (and iterated affine elimination, which is simulated by PC) over B_y to one over B_x with at most doubled degree, so the bound holds for these models too.

## 5. Asymptotic family (owner §2, §7) — PROVED (with cited theorem)
Alekhnovich–Razborov, Trudy MIAN 242 (2003) 23–43, **Cor. 4.7** (read from the original, Russian text, https://www.mathnet.ru/eng/tm403): F ∼ F^k_{n,Δ} (Δn clauses chosen independently uniformly *with repetition* from all n^k·2^k clauses), k ≥ 3 fixed, Δ ≤ o(n^{(k−2)/2}); then every PC refutation of F over **an arbitrary field** has degree Ω(n/(Δ^{2/(k−2)} · ln Δ)) with probability 1 − o(1). Setting: Boolean axioms x² = x present; clause encoded as the product polynomial.
- Take k = 3 and constant Δ ≥ 6 (then F is unsatisfiable w.h.p. by the first-moment bound Δ > ln 2/ln(8/7) ≈ 5.19). Repeated-variable clauses are allowed by the 2D bound. N = (2 + 6Δ)n + 4 = Θ(n). **Result: w.h.p. D = Ω(N) for the Exact-One encodings Φ_F; every fixed-degree static closure (in particular degree 3) fails on this explicit-distribution family. Unconditional (no P ≠ NP assumption).**

## 6. What this does and does not give (owner §9, §11, §12.7–8)
- Covered models: static Macaulay/Nullstellensatz over F₂ after parity resolution, dynamic PC over F₂, iterated affine elimination. Size: the PC size–degree relation (Impagliazzo–Pudlák–Sgall 1999; recalled, not re-read) would give PC size 2^{Ω(N)}; not re-derived here.
- Not covered: factorized/circuit-represented certificates (IPS: superpolynomial IPS lower bounds would imply VP ≠ VNP, Grochow–Pitassi; recalled), Frege/Extended Frege, general algorithms. A degree or PC-size lower bound is not a time lower bound: PC is one proof system, and NP ≠ coNP would be needed for all proof systems, P ≠ NP for algorithms.
- Compression (§11): open in exactly the place where the known barriers sit (algebraic circuit lower bounds). Nothing in T130–T137 compresses these refutations; no claim.
- PNP-001 back-transfer: the result is a filter, as T137: any algorithm that only performs bounded-degree F₂-algebraic closure on the residual (including the "W₂ → W₃" strategy) is unconditionally refuted on Φ_F. The open obligation is unchanged.
