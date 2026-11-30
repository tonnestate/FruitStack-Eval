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

## Addendum 2026-11-30 (d): dual Reed–Muller framework, joint bounds, primal/dual witnesses

**Setting.** q_i(y) = 0 on y ∈ F_2^d. Nonempty forbidden flats F_i = {q_i = 1}, with k_i = codim F_i ≤ 2 and ∪F_i = F_2^d. W_D = Σ_i 1_{F_i}·RM(D−k_i, d), where RM(s,·) = 0 for s < 0. D_min = min{D : 1 ∈ W_D} is the static (Nullstellensatz) degree with natural homogenization. It is neither PC degree (dynamic; D_PC ≤ D_min) nor extended degree (always ≤ 2, Addendum (b) Lemma B).

**1. Framework (owner; checked, PROVED).**
- (F1) Restriction RM(s,d) → RM(s, F_i) is onto (affine coordinates). Hence 1_{F_i}·RM(D−k_i,d) consists of the functions supported on F_i with deg(·|F_i) ≤ D−k_i.
- (F2) RM(s,m) is spanned by indicators of codim-s flats. Hence W_D = span{1_L : L ⊆ some F_i, codim L = D}, for k_i ≤ D ≤ d.
- (F3) Duality on F_i (dim d−k_i): RM(s)^⊥ = RM(d−k_i−s−1). Hence W_D^⊥ = U_D := {f : deg(f|F_i) ≤ d−D−1 ∀i}, with deg 0 := −∞ for zero restrictions. So 1 ∉ W_D ⇔ U_D contains an odd-weight f.
- (F4) D_min = d − μ with μ = min over odd f of max_i deg(f|F_i). Also D_min ≤ d (point indicators; cover).
- Exact check: all of (F2)–(F4) were verified by brute force on random covers (d = 3: 600 instances; d = 4: 100 instances), including D_min = d cases. Script: scratchpad rm/rmcheck.py, rmcheck2.py.

**2. Joint bounds.** (P) = proved here or by the owner and checked; (T) = from the corpus, not re-checked here.

| # | bound | proof / dependency |
|---|---|---|
| B1 | cN ≤ D_PC ≤ D_min | (T) T138; D_PC ≤ NS degree |
| B2 | D_min = Θ(N), saturation exponent | Addendum (c) |
| B3 | D_min = d − μ | F4 |
| B4 | odd f has global degree d | top ANF coefficient = parity |
| B5 | f ∈ U_D, f\|F_i ≠ 0 ⇒ \|supp f ∩ F_i\| ≥ 2^{D+1−k_i} | RM minimum distance |
| B6 | D ≥ 2 ⇒ every f ∈ U_D has even weight on every F_i, and \|supp f\| ≥ 2^{D−1}+1 for odd f | deg < dim F_i ⇒ even weight; odd ≠ even |
| B7 | D_min ≤ ρ := max_y codim F_{I(y)}, where I(y) = {i : y ∈ F_i} | inclusion–exclusion mod 2; k_I is monotone in I |
| B8 | ρ ≤ min(d, 2Δ), Δ = max_y \|I(y)\|; hence Δ ≥ cN/2 | k_I ≤ Σk_i |
| B9 | every cover C has \|C\| ≥ D_min/2 | B7 restricted to C |
| B10 | D_min = d ⇔ the graph "both points in a common F_i" has an odd component | W_{d−1} = span of 2-point flats = componentwise even sets (verified by computation) |
| B11 | (new, P) Parity–multiplicity lemma: D_min ≥ 3 ⇒ E := {y : \|I(y)\| even} ≠ ∅, and every odd f ∈ U_{D_min−1} has \|supp f ∩ E\| odd | Σ_i 1_{F_i} = 1 + 1_E, and each 1_{F_i} ∈ W_2 ⊆ W_D |
| B12 | (new, P) Truncation: for D < D_min, every odd f ∈ U_D has ⟨f, Σ_{I: k_I > D} 1_{F_I}⟩ = 1; the support of that sum lies in T_D := {y : codim F_{I(y)} > D} ≠ ∅ | full inclusion–exclusion; terms with k_I ≤ D lie in W_D. Generalizes B7 and B11 |
| B13 | minimal cover: exclusive points p_i, q_j(p_i) = δ_ij, rank = r ≤ 1+d+C(d,2) | owner; checked (computation asserts δ_ij) |
| B14 | sub-cover C ⊆ [r] ⇒ D_min(C) ≥ D_min | W_D(C) ⊆ W_D |
| B15 | dim W_D bounds (binomial) | owner, F1 |

B3/B4/F3 are the same statement in different forms and count once. B7–B9 form one chain. B11 is the case D = 2 of B12.

**3. New theorem: invisibility of dual witnesses to point evaluations (PROVED; checked exactly).** Let 0 ≤ D ≤ d−2 and s = d−D−1 ≥ 1. Let Q ⊆ F_2^d with |Q| < 2^{s+1} = 2^{d−D}. If an odd f ∈ U_D exists, then for every v ∈ F_2^Q there is an odd f' ∈ U_D with f'|_Q = v.
- *Proof.* Evaluation RM(s,d) → F_2^Q is onto iff no nonzero word of RM(s,d)^⊥ = RM(d−s−1,d) is supported in Q. The minimum weight of RM(d−s−1,d) is 2^{s+1} > |Q|, so the map is onto. Choose g ∈ RM(s,d) with g|_Q = v − f|_Q. Then g|F_i has degree ≤ s, so f+g ∈ U_D. Also g has even weight (deg g ≤ s ≤ d−1), so f+g is odd. ∎
- *Corollary (exclusive witnesses carry no dual information).* If D ≤ d−3, the values of dual witnesses at the exclusive points of a minimal cover are completely free. Direct proof: q_j(p_i) = δ_ij, deg q_j ≤ 2 ≤ s, and |F_j| is even. The identity M = I is exactly quadratic interpolability of {p_i}.
- *Exact check.* d = 5, 30 cases with Q containing all exclusive points and padded to 2^{d−D}−1 points: every pattern is realizable (scratchpad rm/invis.py).

**4. Consequences from P = NP (resource accounting).**
- With poly(N)-time SAT, the following are computable in poly(N) time: a minimal residual cover (≤ r deletions, each a coNP check), exclusive points (self-reduction, ≤ d calls each), and witnesses for any polynomial number of modified satisfiable instances (deletion, restriction, intersection, added constraints). All of these are point sets Q of size poly(N).
- By §3, for every D ≤ d − ⌈log₂(|Q|+1)⌉ − 1, and in particular every D = o(N) ≤ d − ω(log N), such Q constrains no dual witness. Hence pointwise primal information, from any source and at any polynomial cost, cannot force 1 ∈ W_D below the unconditional bound. What it does not supply: the mod-2 sums of f over sets of size ≥ 2^{d−D} (a ⊕-type counting quantity). P = NP is not assumed to give these.
- Non-pointwise information: with poly-size circuits C_n (from P=NP), the only hypothesis-dependent objects are C_n and its proofs. *Reflection lemma (PROVED; standard form).* Let Cons_n(C) := ∀F,p,b: C(F,pb) → C(F,p) and Base_n(C) := ∀F,a: C(F,a) = Eval(F,a). If proofs of size π exist in a substitution-closed extended system, then every unsatisfiable F of size n has a degree-2 extended refutation of size O(N·|C_n|) + (N+1)·π. *Proof.* Introduce extension variables for the gates of C_n on (F, x_{≤j}) for j = 0..N. Base and Eval(F,x) = 1 (from the clauses of F) give y_N = 1. Cons instances give y_{j+1} → y_j. Gate evaluation with constants gives y_0 = C_n(F,∅) = 0. Together: 1 = 0. ∎ B1–B15 bound non-extended degree only, so they impose nothing on π.
- *Precise unsupported inference.* "P=NP ⇒ π = poly(N) in a system with a proved lower bound for the T138 family." In non-extended NS/PC, Cons_n cannot even be stated in low degree. With extension variables, no lower bound is available.
- *Meta-fact.* Every quantity in B1–B15 is a function of the instance alone. "P=NP ⇒ (bound contradicting B1)" is therefore equivalent to P≠NP and gives no leverage. Efficient computability of these invariants (minimal cores, exclusive points; cf. automatability) does not change their values.

Status: F1–F4 and B3–B14 PROVED (B13 by the owner, checked). §3 theorem PROVED and new. Reflection lemma PROVED (standard). Contradiction: not derivable. P≠NP: NOT PROVED.

## Addendum 2026-11-30 (e): owner additions to (d), checked

- **B16 (owner; PROVED).** For 1 ∉ W_D, the odd dual witnesses form f_0 + V_D^⊥ with V_D = W_D + ⟨1⟩. There are 2^{2^d − dim W_D − 1} of them, and RM(d−D−1,d) ⊆ V_D^⊥ because V_D ⊆ RM(D,d). The owner's §3 proof uses the minimum weight 2^{d−D} of RM(D,d) ⊇ V_D, an independent derivation of the §3 theorem of (d) with the same threshold.
- **B17 (owner; PROVED).** Every functional on V_D is a combination of evaluations on an information set of size dim V_D. So some odd dual witness has |supp f| ≤ dim W_D + 1, and one can be taken with support in B_D = {|y| ≤ D}: monomial evaluation is unitriangular there, rank K_D = Σ_{j≤D} C(d,j). Joint sandwich for D ≥ 2: 2^{D−1}+1 ≤ min |supp f| ≤ dim W_D + 1 ≤ K_D. Computing such a witness costs poly(K_D, r), polynomial only for D = O(1).
- **B18 (owner; PROVED, special case of F2).** A disjoint (or, more generally, odd) affine cover F_2^d = ⊔L_j with L_j ⊆ F_{i(j)} gives D_min ≤ max codim L_j. Affine hitting proofs are the disjoint case of the F2 characterization (odd covers by flats inside forbidden flats), so they add no degree information beyond F2.
- F16 values (dims 10/26 and 8/26/25, D_min = 3): owner recomputation, not re-run here.
- Consequence: by B16/§3, the only tests that constrain dual witnesses are elements of V_D, each of weight ≥ 2^{d−D}. Any contradiction must come from global (mod-2 counting) information about such sets, and P = NP is not assumed to supply that. Status unchanged: no contradiction derived.

## Addendum 2026-11-30 (f): consequences of P = NP as witness sources (owner list, checked)

- **Owner list (checked against standard results, recalled, not re-read).** FP = FNP, NP = coNP = P, PH = P, BPP = P (BPP ⊆ Σ_2), Stockmeyer approximate counting to within 1 ± 1/poly, almost uniform sampling (Jerrum–Valiant–Vazirani for self-reducible relations), and MCSP ∈ P for explicit truth tables all follow from P = NP. Items 1–18 are correct under the owner's stated condition: polynomial-length witnesses and checks in PH. Item 10 (derivatives) is polynomial only for order O(log n).
- **Basis theorem (owner; PROVED).** For R ∈ P and Φ: X → F_2^K computable in poly time, a basis of span Φ(X) is found with ≤ K+1 NP-search calls. "Φ(y) ∉ span B" is Gaussian elimination, so the search is in NP. Total cost poly(n, K).
- **Lemma (flat-parity form of dual witnesses; PROVED, corollary of F2).** f ∈ W_D^⊥ iff f has even weight on every flat L of dimension d−D contained in some F_i. An odd dual witness additionally has odd total weight. So every dual condition is a mod-2 count over 2^{d−D} points. This is the exact dual of the primal statement "odd cover by codim-D flats", and it matches the threshold of the invisibility theorem (d).
- **Consequences for the owner's sources.**
  - (i) Basis construction applies only to spaces with K = poly. For the dual problem, the relevant space V_D ⊆ RM(D,d) has dimension up to K_D = Σ_{j≤D} C(d,j), so it is usable only for D = O(1), where 1 ∈ W_D is already decidable in poly time unconditionally.
  - (ii) Samples, canonical, extremal and exclusive witnesses are point sets of size poly(N). By invisibility (d §3), they constrain no dual witness for D ≤ d−ω(log N); this holds for random and adaptively chosen points alike.
  - (iii) Approximate counts Z_b determine no parity.
  - (iv) For f given succinctly as a circuit, each dual condition is a parity over 2^{d−D} points, a ⊕-type predicate. P = NP gives PH = P but is not assumed to give ⊕P = P.
- **Precise unsupported inference (unchanged, sharpened).** Every consequence of P = NP is an algorithmic object: a poly-time algorithm, a witness or an approximation. Every lower bound in B1–B18 is a statement about static or dynamic certificate degree. A contradiction needs a bridge "the P = NP solver lies in a class against which the degree bound holds", e.g. algorithms certifiable in low NS/PC degree. For a general algorithm this bridge is a lower bound against general computation, which is excluded by the rules and not available.
- Status: basis theorem and flat-parity lemma PROVED. No contradiction.

## Addendum 2026-11-30 (g): counter-witness identity for search circuits (owner), checked

- **Proof search under P=NP (owner; PROVED).** "∃π, |π| ≤ L: V(F,π)=1" is in NP in (F, 1^L). By search-to-decision, a shortest proof is found in time poly(|F| + L_min). Every Cook–Reckhow system becomes automatable. This is consistent with de Rezende et al. (STOC 2021, recalled): NP-hardness of automating NS/PC/SA has no force under P=NP. It yields no short proofs, since L_min may be exponential, and for PC degree it is Ω(N) by T138.
- **Counter-witness identity (owner; PROVED).** R(F,y) = ∏(1−q_i(y)) and E(C,F,y) = R(F,y)(1−R(F,C(F))). Under P=NP a circuit A finds (F*,y*) with E = 1 whenever one exists, and e_C := E(C,A(C)). Then (1−e_C)·R(F,y)·(1−R(F,C(F))) = 0 on all Boolean (F,y).
- **Filter (T183 Lemma 183.40).** Passed. The circuit A, and a correct poly-size search circuit C, exist only under P=NP (resource type (c)).
- **Lemma (search reflection; PROVED).** Let C be correct, so e_C = 0. Then the identity is Corr^s_n(C) := ∀F,y: R(F,y) → R(F,C(F)). If Corr^s_n(C) has a proof of size π in a substitution-closed system with extension variables, then every unsatisfiable F of size n has a degree-2 extended refutation of size O(|C|) + π. Proof: extension variables for the gates of C on the fixed F; evaluation gives R(F,C(F)) = 0. The instance of Corr^s gives R(F,y) = 0 for the variables y, while the clauses of F give R(F,y) = 1, so 1 = 0. ∎ This is simpler than the Cons/Base form of (d) §4: one instance instead of an N-step chain.
- **Why this does not reach T138.** The identity is a semantic Boolean identity; its proof needs extension variables to evaluate C. With extension, degree is ≤ 2 (Lemma B), so the T138 degree bound does not apply. Without extension, C cannot be expressed in low degree.
- **The opposing bound needed (type (c)).** A lower bound on proof size of Corr^s_n in an extended system (EF/IPS strength). Recalled from the literature, not used as premises:
  - Grochow–Pitassi: superpolynomial IPS lower bounds ⇒ VP ≠ VNP.
  - Pich–Santhanam (ECCC 2023/199): links EF lower bounds to P ≠ NP under additional hypotheses.
  - The corpus contains no such lower bound.
- **Owner corrections table: all correct.** In particular PIT ∈ coRP ⊆ BPP ⊆ Σ_2 ⇒ PIT ∈ P under P=NP; restricted-IPS lower bounds do not imply VP ≠ VNP in general; arithmetization does not avoid relativization automatically (cf. Remark 183.22).
- Status: identity and search reflection PROVED. Exact gap: poly(n) bound on extended proofs of Corr^s_n(C) vs. a lower bound for that system. Not available. No contradiction.

## Addendum 2026-11-30 (h): degree-faithful back-transfer to Bad(C) (owner), checked

- **Lemma (back-transfer; PROVED, owner construction).** Bad(C) contains:
  - selector axioms z_{ik} = Σ_j a_{ikj} y_j (degree 2);
  - Exact-One axioms on z;
  - gate axioms of C on the F-inputs a, with gate variables built in;
  - axioms expressing R(F,C(F)) = 0;
  - Boolean axioms.
  Let σ map a ↦ the encoding of F_N, gate and output variables ↦ their values on F_N, z_{ik} ↦ y_{j(i,k)}, y ↦ y. Each axiom becomes 0 or an axiom of F_N. The gate and output axioms vanish because the values are the true ones and C(F_N) cannot satisfy the unsatisfiable F_N. PC is closed under such substitutions without degree increase: multiplication by a variable becomes multiplication by a variable or a scalar. Hence D_PC(Bad(C)) ≥ D_PC(F_N) ≥ cN.
- **Scope.** The argument uses neither the correctness of C nor P=NP. It holds for every circuit C, of any size, as soon as F_N is unsatisfiable. It fails the filter 183.40 (no P=NP-specific resource) and cannot by itself contradict P=NP. Its content: non-extended PC cannot certify the correctness of any search circuit in degree o(N), since every such certificate contains the T138 instance. This sharpens Addendum (g): previously "C cannot be expressed in low degree"; now "even with C's gates as built-in variables, degree is Ω(N)".
- **Extension variables (owner's question; PROVED in the following form).**
  - (i) Proof extension variables whose definition depends only on F (not on y) become constants under σ, so the bound is unchanged.
  - (ii) If every extension variable has a definition of degree ≤ δ in y once F is fixed, substituting the definitions turns a degree-D refutation into one of degree ≤ D·δ. So D·δ ≥ cN. This is exactly the original T138 target form max(Dδ, B) (Addendum of 2026-11-30, owner route).
  - (iii) Without a bound on δ the bound vanishes: δ up to N is possible, and with unbounded δ every refutation has degree 2 (Lemma B).
- **What would be needed for a contradiction.** "P=NP ⇒ Bad(C) has extended refutations of polynomial size whose extension variables have degree δ = o(N/D) in y." Neither P=NP nor any corpus result controls δ. This is the same gap as max(Dδ, B) = o(N).
- Status: back-transfer PROVED (unconditional). Extension statement (i)–(iii) PROVED. No contradiction. Added to Mission 22.

## Addendum 2026-11-30 (i): monomial count of extension functions (owner), checked

- **Size from degree (recalled; owner checked IPS 1999, Cor. 5.3).** M ≥ 2^{Ω((d−d_0)²/N)} for constant-degree axioms. With d ≥ cN: M_PC ≥ 2^{Ω(N)}.
- **Back-substitution bound (owner; PROVED).** Let z_j = f_j(y) be fully back-substituted, with K = max_j |Mon(f_j)|.
  - A line of degree ≤ D with m monomials becomes ≤ m·K^D monomials, because each monomial has ≤ D z-factors and multilinear reduction only merges terms.
  - A multiplication by z_j becomes multiplication by the ≤ K monomials of f_j, each realised by ≤ N variable multiplications. Intermediate lines do not grow in monomial count.
  - Extension axioms become 0.
  - Hence M_PC ≤ poly(N,L)·K^{O(D)}, and so log L + D log K = Ω(N). For poly L: D log K = Ω(N); for constant D: K = 2^{Ω(N)}.
- **Strength of the bound (new observation; PROVED).** It is met by a single extension variable for OR_m with m = Ω(N): over F_2, OR_m = 1 + ∏(1+y_i) has 2^m monomials. Short extended proofs that are known to exist satisfy it automatically. Example (recalled): PHP has poly-size EF proofs, hence degree-2 extended PC proofs of poly size, and these necessarily have K = 2^{Ω(N)}. So D log K = Ω(N) is a necessary property of short extended proofs, not an obstacle to them. Like Dδ ≥ cN, it restricts only proofs with structurally restricted extension variables (bounded δ or bounded K).
- **Σ_2 sparsity search (owner; PROVED, with a precision).** The multilinear F_2 representation of G is unique (the ANF). So "∃ f with ≤ K monomials, f = G" asks whether the ANF of G is K-sparse, and if so returns it. Under P=NP this takes poly(N,|G|,K). A single ANF coefficient is a parity over a subcube (⊕-type), so it is accessible only in the sparse case. This is consistent with no ⊕P collapse.
- **Literature (recalled, not a premise).** Impagliazzo–Mouli–Pitassi (CCC 2023): lower bounds for PC with extension variables under restrictions on their dependence on the original variables. Not for unrestricted EF.
- **Gap (unchanged).** P=NP does not force the extension variables of a short refutation of Bad(C) or F_N to have small δ or small K. The gate functions of the solver circuit C are typically of OR type, with large K and δ.
- Status: back-substitution bound PROVED. Strength assessment PROVED. No contradiction.

## Addendum 2026-11-30 (j): joint structure of extension functions (owner), checked

- **Product bounds (owner; PROVED).** For F_J = ∏_{j∈J} f_j in B_N:
  - deg ≤ min(Σδ_j, |∪A_j|) and |Mon| ≤ min(∏K_j, 2^{|∪A_j|}); f² = f.
  - Splitting J into components of the "shares a variable" graph gives exact multiplicativity of Mon and additivity of deg for nonzero factors (disjoint variable sets, so no monomial collisions).
  - Hence log₂|Mon F_J| ≤ Σ_a min(|U_a|, Σ_{j∈J_a} log₂K_j).
  - Composition table and symmetry-orbit formula: correct.
  - Example: f_m = ∏(x_i+y_i+x_iy_i) has deg 2m and K = 3^m. Correct, since each factor has 3 monomials and the factors are disjoint.
- **W(π) bound (owner; PROVED).** Lines become sums of back-substituted monomials, each with ≤ 2^{W(π)} monomials. Single multipliers are included, so the multiplication simulation costs ≤ 2^{W}·N per step. Boolean reductions are polynomial. Hence M_PC ≤ poly(N,L)·2^{O(W)} and log L + W(π) = Ω(N).
- **Pattern algebra (owner; PROVED).** With χ_b = ∏_{b_j=1} f_j ∏_{b_j=0}(1+f_j) for b ∈ Q = Im Φ:
  - χ_bχ_c = 0 for b ≠ c, and Σχ_b = 1.
  - ∏_J f_j = Σ_{b: b_J=1} χ_b.
  - The generated subalgebra consists of the functions constant on the fibres of Φ, so its dimension is |Q|.
  - Under P=NP, Q is enumerated in poly(N,s,|Q|) time (NP search "Φ(y) ∉ {b_1..b_t}").
  - M_PC ≤ poly(N,L,|Q|,K_Q), so log L + log|Q| + log K_Q = Ω(N).
- **Strength.** All three joint bounds (W, Q/K_Q, D log K) are met by one extension variable for OR over Ω(N) variables (|Q| = 2, K_Q = 2^{Ω(N)}, W = Ω(N)). As the owner notes for Q, they are necessary properties of short extended proofs, not obstacles. None uses P=NP: P=NP only makes Q computable, so they fail filter 183.40.
- **New lemma (affine invariance; PROVED).** For A ∈ GL_N(F_2), b ∈ F_2^N, y ↦ Az+b induces a ring automorphism σ of B_N that preserves F_2-degree. A PC derivation in the functional (B_N) form maps to one of the same degree, since multiplication by y_i becomes a sum of multiplications by variables. So D_PC is invariant, and the transformed T138 system keeps constant-degree axioms. The size–degree relation therefore gives M_PC ≥ 2^{Ω(N)} in every affine coordinate system. Monomial counts are not invariant (∏(1+y_i) ↔ ∏y_i), but the joint bound log L + W(π) = Ω(N) holds in every affine coordinate system. A common coordinate change (owner's §9) can redistribute the complexity between W, |Q| and K_Q but cannot remove it.
- Status: product, W, pattern-algebra bounds and affine invariance PROVED. No P=NP-specific property. No contradiction.
