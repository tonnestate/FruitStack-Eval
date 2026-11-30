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

## Addendum 2026-11-30: owner route "P=NP (via T71) ⇒ max(Dδ, B) = o(N), against D_PC = Ω(N)"
- **Lemma (equivalence; PROVED).** D_PC = Ω(N) holds unconditionally for the §5 family (w.h.p.). Hence "P=NP ⇒ this family has F_2-PC refutations of degree o(N), after back-substitution" holds iff P≠NP. The shape is valid; all the content lies in the derivation.
- **Lemma (small proofs do not give low degree; PROVED from known theorems, recalled, not re-read).** PHP^{n+1}_n has polynomial-size Frege refutations (Buss 1987), but PC degree ≥ n/2 + 1 over every field (Razborov 1998). So "a poly-size circuit or extended proof exists ⇒ Dδ = o(N)" is false in general: the auxiliary functions f_i of small proofs have degree δ = Ω(N). This matches the owner's product example. Transfer of PHP into the Exact-One encoding: not checked.
- **Consequence.** P=NP supplies small circuits (T71: one shared SAT circuit S with S + S_0 + S_1 + S_0S_1 = 0 on Boolean points) and small proofs in some proof system (NP = coNP). By the PHP lemma, neither bounds δ. A derivation of max(Dδ, B) = o(N) must use a property of the solver S other than its size, and no such property is known.
  - The F_2 identity of T71 holds on Boolean values. As a polynomial identity in the inputs it has degree up to deg S, which is unbounded.
- No contradiction derived. OPEN.

## Addendum 2026-11-30 (b): decision degree vs. step degree (owner lemma + extension)

- **Lemma A (owner; checked, PROVED).** (1) m disjoint clauses a_i+b_i+c_i=1 with b_i=c_i=0 fixed: satisfiable iff all a_i=1, so S = ∏a_i, degree m = N/3 over every field. (2) Gadget t+f+g=1, t+f+h=1, t+g+h=1 has the unique Boolean solution (1,0,0,0) (t=0 forces f+g=f+h=g+h=1, impossible). Adding f+g+h=1 makes it UNSAT. With m disjoint copies and selector bits s_i, S(s) = ∏(1−s_i), degree m = N/4. A global degree reduction of the solver function is therefore excluded unconditionally.
- **Lemma B (extension makes step degree free; PROVED).** Let C be an {AND,NOT} circuit of size s. The system y_g = y_a·y_b (AND), y_g = 1−y_a (NOT), x_i² = x_i has, for every Boolean x, the unique solution y_g = g(x). Proof: induction in topological order. Every equation has degree ≤ 2. So the poly-size solver given by P=NP has a degree-2 algebraic encoding with poly(N) extension variables; this includes ∏a_i from Lemma A. With extension variables, the measure is size (lines/variables), not degree.
- **Lemma C (cancellation is already priced in; PROVED from the definition).** PC degree is the minimum over all derivations, cancellations included. The unconditional bound D_PC = Ω(N) for the §5 family therefore already covers every cancellation law. No elimination or cancellation identity can give a PC refutation of degree o(N), whatever P vs NP is.
- **Correction to the owner's table, last row.** Without extension variables, a low-degree PC refutation of the §5 family is excluded unconditionally (Lemma C), not open. With extension variables, degree 2 is always reachable (Lemma B). The open quantity is then the size of the extended refutation, a proof-size lower bound for a strong system. P=NP ⇒ NP=coNP yields some p-bounded proof system, so it contradicts only a lower bound against every system, which is NP≠coNP itself.
- **Precise unsupported inference.** "P=NP ⇒ system S has polynomial-size proofs of Corr_n(C)" for a system S with a known lower bound, where Corr_n(C) is the coNP statement that the solver circuit C_n is correct on all formulas of size n. No corpus result supplies this.
- **Disconnected indexes.** The reviewed disconnected results (48), closed-not-reused (61), cross-campaign (47) and equivalent (69) contain no algebraic cancellation or elimination law. The "elimination" hits concern gate elimination for fan-in-2 circuits (e.g. Q-d56ff318ed:G0003, Q-11a88db130:G0001).
- Status: Lemmas A–C PROVED. Degree route: closed in PC (unconditional obstruction). Extended form: OPEN, equivalent to a size lower bound. No P≠NP.

## Addendum 2026-11-30 (c): saturation exponent of J = (H_i) in the T54/T60 Rees ring (owner derivation, checked)

Setting: R = F_2[t,Y]/(Y_i² − tY_i), H_i = t²q_i(Y/t), J = (H_1..H_r), D_min = min{D : t^D ∈ J}.
- **Injectivity (needed for both directions; PROVED).** R_d has basis {t^{d−|S|}Y^S : |S| ≤ d}. Setting t=1 maps R_d bijectively onto the multilinear polynomials of degree ≤ d. Hence t is a non-zero-divisor and dehomogenization is faithful.
- **Lower bound (PROVED).** t^D = Σ A_iH_i with deg A_i = D−2 dehomogenizes to 1 = Σ A_i(1,y)q_i(y) mod (y²−y). That is a Nullstellensatz refutation of degree ≤ D, so D ≥ D_NS ≥ D_PC ≥ cN. Precondition: the q_i must be exactly the polynomials for which the T138 bound is proved, over F_2.
- **Upper bound (PROVED).** P = ∏(t² − H_i) satisfies t^{2r} − P ∈ J (expand). P dehomogenizes to ∏(1 − q_i). For each Boolean y some q_i(y) = 1 (UNSAT over F_2), so this vanishes on the cube. By injectivity P = 0 in R_{2r}, so t^{2r} ∈ J. (Independently: D_min ≤ N + 2 always holds by multilinear interpolation.)
- **Result.** cN ≤ D_min ≤ min(2r, N+2), so D_min = Θ(N) for r = Θ(N). D_min equals the homogenized Nullstellensatz degree.
- **Consequence.** D_min is a fixed number of the family, independent of P vs NP. Hence "P=NP ⇒ D_min = o(N)" is equivalent to P≠NP and carries no content. No degree-reducing law for derivations can exist in R or in PC: both are minima over all certificates (Addendum (b), Lemma C). A compact certificate (T140 product) changes size, not degree. The only form with content is the extended one (Lemma B), and there the measure is size.
- Status: Θ(N) PROVED. Transfer from P=NP: not derivable in this form. No P≠NP.
