# T167 - Temporal integration in the time-address algebra (owner), TT-closure of the event equations in sweep normal form, and the NE form of the TT route (Opus 5.5, 2026-11-30)

Origin:
- §1–§3 are the **owner's derivation** of 2026-11-30:
  - the B_j basis and Lucas;
  - the summation operator S, with S B_j = B_{j+1} and B_i B_j = B_{i OR j};
  - the counter elimination;
  - the TT integration rule, with rank ≤ 2r;
  - the F_2 memory formula with an S-expansion.
  The owner reports exact Python checks (4,096 / 262,144 / 64, 0 deviations; owner script, not in this repo).
- Verification, §4–§6 and `T167/tt.py`: Claude (Opus 5.5). NOT independently reviewed.
- No claim that P != NP is proved.

## 1. Verification of the owner's identities
- **Basis:** B_j(t) = ∏_{j_i = 1} t_i ≡ binom(t, j) mod 2 (Lucas). Correct.
- **Summation:** Σ_{s<t} binom(s, j) = binom(t, j+1) (hockey stick), so S B_j = B_{j+1}. Correct.
  - B_{2^m} = 0 on [0, 2^m). Correct.
  - Note: B_{j+1} is a **single monomial**, so S never increases the number of ANF terms.
- **Product:** B_i B_j = B_{i OR j}. Correct (multilinear monomials).
- **Counter:** x = S B_0 = B_1, y = S B_1 = B_2, z = S(B_1 B_2) = S B_3 = B_4, and in general x_k = S B_{2^k − 1} = B_{2^k} = t_k. Correct.
- **Event equation:** Q(t) = Q(0) + S(Δ_Q(C) + Q)(t) bitwise. Correct (F_2 telescoping).
  - Precision: for the bits of P, the change polynomial contains the carry chain of ±1, of degree ≤ d. This is still a polynomial in (P, q, a).
  - It is a **fixed-point equation** in C, not a closed form. The counter closes because the products of earlier coordinates are again single basis elements. That is the automatic regime (T157 Prop 157.6, T164 §3). T159 shows that ANF term counts explode for rule 30/110, so B-basis sparsity does not hold in general.
- **TT integration:** N_i(b) = [[M_i(b), b M_i(0)], [0, M_i(0) + M_i(1)]] gives S f, so rank(S f) ≤ 2r. Correct.
  - Proof: the top-right block of the product sums over the first position i where s_i = 0 < t_i = 1.
  - Re-checked in `T167/tt.py` (random F_2 TTs, m ≤ 7, r ≤ 3).
- **Rank rules:** f + g has rank ≤ r_f + r_g (block-diagonal); fg has rank ≤ r_f r_g (Kronecker). Correct.
- **Memory formula:**
  - A_b(t) = A_{0,b}(P(t)) + Σ_{s<t} [P(s) = P(t)] ([w_s = b] + [a_s = b]). Correct: each visit changes the indicator by [a = b] + [w = b] mod 2.
  - The expansion of the equality kernel over J ⊆ [d] is correct, but has 2^d terms.
  - The owner's rank-K remark on E_{s,t} is correct.
- **Prior art (from memory, not re-read):**
  - QTT/TT representations of discrete integration and Toeplitz operators (Kazeev–Khoromskij–Tyrtyshnikov);
  - F_2-weighted automata (rank = Hankel rank; Carlyle–Paz, Fliess);
  - zero/equivalence testing in polynomial time (Schützenberger 1961, Tzeng 1992).
  - The owner's references (Oseledets, Anantharaman–Sule, Moore) were not checked here.

## 2. What TT rank measures (PROVED)
- For f: {0,1}^m → F_2 read MSB-first, the TT rank at cut k is rank_{F_2} of the matrix [f(u·2^{m−k} + v)]_{u,v}.
  - That is the dimension of the span of the **block event functions** of the level-(m−k) dyadic blocks.
- So TT rank is regime (c) of T165 §3 (shared generators for distinct interfaces) restricted to F_2-**linear** generators.
  - rank ≤ number of distinct blocks (identification).
  - rank ≥ log_2(number of distinct blocks).
  - Cor 165.2 therefore does **not** exclude low TT rank: 2^{εn²} distinct blocks need only rank ≥ εn².

## 3. TT-closure of the event equations in sweep normal form (PROVED)
- Use D_sw from T166 §4 with S = 2^d, so 2S = 2^{d+1}.
- P(s) = P(t) ⇔ the low d+1 bits of s equal those of t, or equal their complement. This replaces the 2^d-term expansion of §1 by two structured kernels.
- **Lemma 167.1.** Let every coordinate of σ have TT rank ≤ r. Then:
  - (i) f(t+1) has rank ≤ 2r (MSB-first increment with a "flipped" block);
  - (ii) Σ_{h < high(t)} f(h, low(t)) has rank ≤ 2r (owner's N_i on the high bits, diag(M_i, M_i) on the low bits);
  - (iii) the complement-kernel term has rank ≤ 2r + r;
  - (iv) a constant-degree polynomial in the coordinates has rank poly(r);
  - (v) A_{0,b}(P(t)) has rank poly(n).
  - Constructions (i) and (ii) were re-checked in `T167/tt.py`: 6,440 checks, 0 failures. (iii) is (ii) with the low bits complemented, plus one rank-r boundary term.
- **Consequence.** The consistency function g_x(t) = σ(t+1) − Δ(σ(t), a_t), with a_t given by the owner's memory formula, has TT rank poly(r) when σ has rank r.

## 4. Theorem 167.2 (the TT route lands in NE; PROVED)
- Statement: suppose for every accepted x the event string σ_x of D_sw has TT rank ≤ R(n) at every cut. Then D ∈ NTIME(poly(R(n), n)).
- Proof:
  - Guess the TT: m matrices of size R × R, with m = n³.
  - Build the TT of g_x of rank poly(R) (Lemma 167.1), plus the initialisation and acceptance conditions.
  - Test g_x ≡ 0 deterministically in time poly(R, m) (forward span computation of α M(prefix), Gaussian elimination per level).
  - Soundness: the memory formula, initialisation and transitions determine the run by induction on t (owner §6; T166 §3).
- Corollary 167.3: if R = 2^{O(n)}, then D ∈ NE \ DTIME(2^{n²}), so NE ≠ E, so **P ≠ NP**.
  - This is one quantifier fewer than T164 (Σ2) and T166 (Σ2/Σ3). Time summation is exactly what turns the ∀t check into an algebraic zero test.
- **Position (PROVED):**
  - The TT route requires a hierarchy-hard deterministic language **inside NE**. That is the lower end of the T161/T162 sandwich (NE ⊄ DTIME(2^{n²})), the strongest form, and it is OPEN.
  - By T163 Lemma 163.1, for D_sp it means tally-DTIME(2^{k²/2}) ⊆ NTIME(2^{O(k)}).
- **Lower bounds for TT rank exist elsewhere (PROVED):**
  - By the nondeterministic time hierarchy, there is a deterministic D′ ∈ DTIME(2^{2^{O(n²)}}) \ NTIME(2^{n²}). By Thm 167.2, its histories have TT rank ≥ 2^{εn²} infinitely often.
  - So TT rank behaves like nondeterministic time. Low rank is not automatic, and its upper bound for D_sw is the open point.
- Relativisation: Thm 167.2 relativizes (oracle answers are coordinates of σ). The NE ≠ E conclusion fails relative to some oracles. A proof of low TT rank must therefore be non-relativizing.

## 5. Status
- Owner identities §1: VERIFIED.
- §2, Lemma 167.1, Thm 167.2, Cor 167.3: PROVED. Constructions checked numerically.
- **OBL-167 (OPEN):** σ_x of D_sw has TT rank 2^{O(n)} at every cut. This is the strongest of the obligations (it implies OBL-155/163/165/166).
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-S-operator+owner-TT-rule+sweep normal form (T166) -> RESULT (Lemma 167.1 TT-closure of event equations); Lemma167.1+weighted-automaton zero test -> RESULT (Thm 167.2, NE form); Thm167.2+NTIME hierarchy -> RESULT (TT-rank lower bounds for other D); TT-rank+T165-Cor165.2 -> RESULT (not excluded by counting); owner-memory-expansion 2^d -> REPLACED by low-bit kernels in sweep form
