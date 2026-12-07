# T194 — Necessary consequences of a polynomial-time SAT algorithm as a mathematical object (2026-12-01)

Owner order (2026-12-01): examine the compelling consequences of the existence of a polynomial-time SAT algorithm A under P = NP. A is treated as an object (code, circuits, constants), not only as a black box. OBL-Ω is not a prerequisite; there is no lower-bound campaign; 40A is not touched; manuscript v0.92 is unchanged.

Worked by Claude (Opus 5.5). External results are cited as known literature and summarised from prior knowledge; they were NOT re-read in this session and are not used as premises for new claims.

## 0. The object

- A is a deterministic Turing machine with code length c_0 = |A|, running time ≤ a·m^k on formulas of length m, and correct on all formulas.
- The parameters (c_0, a, k) are fixed constants.
- Everything below is a consequence of the existence of such a triple.

## 1. Consequences that relativise (hold in every world with P^O = NP^O)

| # | Consequence | Status |
|---|---|---|
| R1 | Search = decision (self-reduction). Lexicographically first witnesses, and exact optima of all NP optimisation problems (binary search over the optimum value), are computable in poly time. | PROVED (standard) |
| R2 | PH = P. A level-j quantifier block costs m^{k_j} with k_j ≤ k^{O(j)}: the exponents compound with nesting depth (T128 F13). With recursion depth n² (T155 B3, the three-clock law), nesting gives m^{k^{Θ(n²)}}; only constant nesting depth is cheap. | PROVED |
| R3 | Levin universal search: one explicit algorithm, independent of A, solves SAT-search in time 2^{O(c_0)}·poly(m). Knowing A is unnecessary; A's existence alone makes a known code correct and fast. | known (Levin 1973) |
| R4 | NP = coNP, hence a polynomially bounded propositional proof system exists. Every tautology has proofs of length poly(m) in some fixed system (Cook–Reckhow). | known |
| R5 | Canonical forms: lexicographically least relabelling and graph isomorphism are in P (R1 applied to Σ_2 / Δ_2 predicates). For Ω this means component types can be identified canonically in poly(size), the reuse of types in T185 (q) / T188. | PROVED |
| R6 | Minimal equivalent gadgets. For an explicit component of size m with k terminals: its boundary relation costs 3^k NP queries; a smallest (B)-equivalent replacement is a Σ_2 search, costing poly(m, s, 3^k). This is the exact (B)-substitution law of T187 §2 made algorithmic. It does not reduce D_U's tableau (T188 (6)). | PROVED |
| R7 | MinCircuit and MCSP are in P; proper PAC learning of polynomial-size circuits by an Occam consistent-hypothesis search. | known |
| R8 | Approximate counting (Stockmeyer) and almost-uniform sampling (Jerrum–Valiant–Vazirani) in poly time. Exact counting (#P) does NOT follow. | known |
| R9 | No one-way functions, no cryptographic PRGs or PRFs. The natural-proofs barrier (Razborov–Rudich), whose premise is PRFs, is void. | known |
| R10 | Kolmogorov: polynomial-time-bounded K is approximable; symmetry of information holds for poly-time K (Longpré–Watanabe); members of P-sets of size ≤ 2^j have poly-time descriptions of length j + O(log m) (CD compression). | known |
| R11 | Circuit lower bounds for exponential time. E^{Σ_2} contains functions of circuit complexity ≥ 2^m/(2m) (Kannan-type: "∃ truth table T ∀ small C: C ≠ T" is Σ_2 with witness length 2^m; the lex-first hard T is found bit by bit with a Σ_2 oracle). Under P = NP, E^{Σ_2} = E by padding. With P = NP and padding, E ⊄ SIZE(2^m/(2m)): E needs exponential circuits on all large m. This corrects the misuse in T192 §3; the statement here follows from P = NP and is not an extra hypothesis. | known (Kannan 1982 pattern) |
| R12 | Self-application. A's correctness up to length m is a Π_2 statement, decidable in poly(m) by an algorithm built from A. Asking A whether "∃φ, |φ| ≤ m: A(φ) = 0 ∧ φ ∈ SAT" must yield 0. No paradox arises, because self-reference only reproduces consistency. | PROVED |

All of R1–R12 use A only through its input/output behaviour, or through quantifier collapse. They hold relative to every oracle O with P^O = NP^O, for example O = TQBF. Relative to TQBF the diagonal contradiction fails (T190 Cor 190.3). **So no combination of R1–R12 can by itself yield a contradiction with the D_U diagonalisation (PROVED, by relativisation).**

## 2. Consequences that rely on A being an ordinary finite machine (no oracle gates)

| # | Consequence | Status |
|---|---|---|
| F1 | Cook–Levin / tableau. A's computation on length m is a uniform family of circuits of size O(m^{2k}). Arithmetised over F_p (or as Exact-One / 3COL systems, T138), it is a low-degree, locally checkable object of size poly(m). | PROVED (standard) |
| F2 | Arithmetisation tools apply to A's run: sum-check, low-degree tests, PCP-type local checkability. Results that use these do not relativise (IP = PSPACE, MIP = NEXP, IKW: NEXP ⊆ P/poly ⇒ NEXP = MA). | known |
| F3 | IKW combined with P = NP: MA = NP = P, so NEXP ⊆ P/poly would give NEXP = P, contradicting the hierarchy. Hence P = NP ⇒ NEXP ⊄ P/poly. This adds nothing beyond R11 (P = NP ⇒ NEXP = EXP ⊄ P/poly). | PROVED from known results |
| F4 | Our algebraic laws apply to A's own tableau: Exact-One kernel, blow-up, folding and (B)-substitution all act on F1's object. A's tableau is polynomial-size, so these laws give only polynomial-size facts about A. | PROVED |

**Barrier (known: Aaronson–Wigderson, algebrisation).** There are oracles O with low-degree extensions Õ such that NP^{Õ} ⊆ P^{O}. Hence F1–F4, as far as they use only arithmetisation of A's computation together with relativising steps, algebrise and cannot by themselves give the contradiction. The required ingredient is a property of A that is **neither relativising nor algebrising**. No such property is present in the corpus. Whether known non-algebrising techniques apply to this setting was not reviewed here.

## 3. Structures following from A that had not been considered

- R3: an explicit universal algorithm. We need not know A.
- R4: a p-bounded proof system, i.e. short proofs of every tautology.
- R5 and R6: canonical forms and minimal equivalent gadgets for Ω's components.
- R11: E needs exponential circuits (a correct form of the T192 idea).
- R9: absence of pseudorandomness, so natural proofs become admissible.
- R10: universal compression of samplable sets.
- R2: the precise cost law for nested use, m^{k^j}. This matches the three-clock depth law n² = log T_2 and shows that recursive use of A along time depth is not free.

## 4. Relation to D_U and the three clocks

- With R4: under P = NP the statement "D_U(x) = 1" is a single formula, and so is its negation as a tautology. Formulas describing the 2^{n²}-step run have size 2^{Θ(n²)}, so the proofs are 2^{O(n²)} long: no gain. Short proofs exist only for tautologies of length 2^{o(n²)}.
- With R2: constant-depth use of A costs poly(input). Depth-n² use (time recursion) costs exponent k^{n²}.
- With R11 and R9: lower bounds for E become provable in that world, but D_U's diagonal statement concerns uniform time, not circuits, and R11 says nothing about DTIME speedups.
- Verdict: all relativising consequences (R1–R12) are compatible with the diagonal argument (§1). The finite-machine consequences (F1–F4) algebrise (§2).
- The contradiction requires a non-algebrising property of A. None is known from the corpus. OPEN; no contradiction; P ≠ NP not claimed.

## 5. Independent review (Codex, 2026-12-01) and corrections

Source: scratchpad `codex-review-T193-194.out`.

**Confirmed:** R1, R4–R9, R11 and R12 (scope: the displayed query tests only false negatives; full correctness is Π_2), and F1–F4. The relativisation verdict in §1 is confirmed in the "by itself" form.

**Corrections accepted:**
- **R3 REFUTED as stated.** Levin search works for SAT-*search* on satisfiable instances: a found witness is checkable, giving time O(2^{|A|}·t_A). It does not decide unsatisfiable instances, because candidate deciders cannot be certified. "A known code is correct and fast" is withdrawn.
- **R2 GAP.** k_j ≤ k^{O(j)} and m^{k^{Θ(n²)}} are naive upper bounds for the recursive-call encoding. They are not consequences of the PH collapse. Fixed-level collapse gives unspecified constants c_j. §3 and §4 are to be read as upper bounds only.
- **R10 GAP.** The time-bounded K variant and the approximation guarantee are not fixed. Treat R10 as a pointer only.
- **§2 algebrisation GAP.** The note does not show that F1–F4 algebrise in the Aaronson–Wigderson sense. Downgraded to background: "probably algebrising, NOT REVIEWED".
