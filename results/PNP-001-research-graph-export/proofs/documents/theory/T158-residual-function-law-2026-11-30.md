# T158 - Residual-function law for tableau OBDDs, and the closure of the K_i lever (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), derived personally (owner order 2026-11-30: "prove both statements fully and connect them to OBL-155"). Not delegated. NOT independently reviewed.
Base: T155 (OBL-155, Lemma C1), T156 (Thm 156.1 Hashlife constructibility), T157 (Lemma 157.5, Prop 157.6, Lemma 157.7/157.8, P157, P157-Q).
Check: `T158/triple_memo.py` (one sanity run, no benchmark series). No claim that P != NP is proved.

## 0. Setting
- D decided by a one-tape machine M in time T'(n); tableau Tab_x(t,p) over a finite alphabet Gamma (tape symbols and state-marked symbols).
  - Tab_x is the space-time diagram of a radius-1 cellular automaton F on Gamma with quiescent blank (F(B,B,B) = B).
- m = log T' (address length per coordinate); for D in DTIME(2^{n^3}): m = O(n^3).
- Clocks tau1 = 2^n, tau2 = 2^{n^2}, tau3 = 2^{n^3}.
- K_b(x) = number of distinct aligned 2^b x 2^b blocks Tab_x[a 2^b .. (a+1) 2^b) x [c 2^b .. (c+1) 2^b), over the region t in [0,T'), p in [-T', 2T').
- For an OBDD over the address bits, K_i = number of distinct residual functions after the first i bits.
  - Owner's sandwich: max_i K_i - 2 <= S_OBDD <= sum_i K_i.

## 1. Statement I: Rule 90 / Lucas (PROVED)
**Prop 158.1.**
(a) Single seed, variables (t,k), interleaved order t_{m-1}, k_{m-1}, ..., t_0, k_0.
- f(t,k) = AND_i (NOT k_i OR t_i), the Lucas form of C(t,k) mod 2.
- The reduced OBDD has exactly 2m inner nodes.

(b) Address (t,x) with x = 2k - t, or any fixed offset.
- The OBDD has at most c_0 nodes per level, with c_0 an absolute constant.
- Total O(m).

(c) Seed of width w (XOR of w shifted copies, by linearity over F_2).
- Every level j with 2^j >= w has at most c_0^2 residual functions.
- The levels below log w contribute at most 2^{O(w^2)} nodes.
- Total S <= 2 c_0^2 m + 2^{O(w^2)} = O_w(m).

Proof.
- (a)
  - Fix the high bits.
  - The residual is the constant 0 if some fixed pair has k_i = 1 and t_i = 0. Otherwise it is the same conjunction on the lower bits.
  - Hence each level has at most one non-constant node per variable.
  - A t_i node is never redundant: on t_i = 0 the next k_i is forced to 0, while on t_i = 1 it is free.
  - A k_i node is reached only after t_i = 0. It is non-redundant: k_i = 1 leads to 0, and k_i = 0 leads to the next conjunction.
  - The k_i node after t_i = 1 is redundant and is removed.
  - Result: exactly 2m inner nodes.
- (b)
  - MSB-first, k = (t + x)/2 is an addition whose pending carry ranges over {0,1}.
  - Add the parity condition t + x even, which is checked at the LSB.
  - The residual is determined by the Lucas state times the carry state times the parity flag, i.e. O(1) per level.
- (c)
  - Copy d contributes f(t, x - d).
  - Write x = X 2^j + x_low with 2^j >= w.
  - Copy d evaluates f at high part X if x_low >= d, and at X - 1 otherwise.
  - So the residual of the XOR is a fixed function of the pair (residual of f at (T,X), residual at (T,X-1)), which is at most c_0^2 possibilities.
- Check: the computed 6.5N - 18 (T157, random 8-cell seed) is linear in m, consistent with (c).

Status: PROVED. Linear CA over F_p are p-automatic; this is known in the literature (Allouche, von Haeseler, Peitgen, Skordev) and was not re-read here.

## 2. Statement II: the residual-function law (PROVED)
**Lemma 158.2 (triple determination).**
- An aligned 2^b x 2^b block above segment C at time t0 is a function of the time-t0 triple (L, C, R) of adjacent aligned 2^b segments.
- Proof: light cone. Cell (t0 + s, p) with p in C and s < 2^b depends on [p - s, p + s], which lies in L ∪ C ∪ R.
- Let N3_b = number of distinct occurring aligned triples at times that are multiples of 2^b.
- Each segment is the bottom row of an aligned block, so
  - K_b <= N3_b <= (K_b + 1)^3.

**Theorem 158.3 (Hashlife law).** For every x,
- Time(M-equivalent decision of x) <= O(n + sum_{b <= m} 6 N3_b) RAM steps with hashing,
- which is <= O(n + m (max_b K_b(x) + 1)^3),
- hence poly(n, m, max_b K_b(x)) on a multitape machine.

Proof.
- Intern the segments: a level-b id is a pair of level-(b-1) ids. Row 0 (input plus blanks) costs O(n + m), since all-blank segments share one id per level.
- Define adv(b, L, C, R) = the level-b id of the row over C at time t0 + 2^b.
  - b = 0: one application of F.
  - b > 0: split each segment into halves L1 L2, C1 C2, R1 R2.
    - a = adv(b-1, L1, L2, C1), β = adv(b-1, L2, C1, C2), γ = adv(b-1, C1, C2, R1), δ = adv(b-1, C2, R1, R2). These are the rows at time t0 + 2^{b-1} over L2, C1, C2, R1.
    - Result = (adv(b-1, a, β, γ), adv(b-1, β, γ, δ)).
    - Correct by Lemma 158.2 applied twice.
- Memoise on (b, L, C, R).
  - Level-b calls occur only at times that are multiples of 2^b and at aligned positions.
  - So the number of distinct level-b entries is at most N3_b, and each costs 6 lookups.
- Top call: adv(m, [-T', 0), [0, T'), [T', 2T')). This gives row T'; acceptance is read at the halting cell (Lemma C1′ absorbing halt).
- The algorithm needs no prior knowledge of K_b: it is adaptive.

**Corollary 158.4 (lower law over the whole temporal evolution).**
- There is a constant c (from the RAM-to-TM overhead) such that for all D and t(n):
  - if D ∉ DTIME(t(n)), then for infinitely many n some x of length n has max_b K_b(x) >= t(n)^{1/c} / poly(n, m).
- For hierarchy-hard D (D ∉ DTIME(2^{n^2})): max_b K_b >= 2^{εn^2} infinitely often, for a fixed ε > 0.
- In clock terms: S >= tau2^{ε}. The required law S(Q) <= 2^{O(∛log Q)} (= tau1^{O(1)}, with log Q = Θ(n^3)) is impossible.

**Corollary 158.5 (orders).**
- (i) Interleaved MSB-first order, either coordinate first.
  - After 2j bits the residuals are exactly the aligned 2^{m-j} blocks (T157 Lemma 157.5). The odd levels are 2:1 rectangles, each determined by its two square halves.
  - So max_i K_i >= max_b K_b^{(C-region)}.
  - Hence S_OBDD >= 2^{εn^2} infinitely often for hierarchy-hard D. **P157-Q (quadtree/interleaved form) is REFUTED.**
  - The C-region restriction is harmless: the blocks over [-T', 0) and [T', 2T') are blank or mirror the same machine run. In the check, K and Kc agree up to the boundary levels.
- (ii) t-first order.
  - After all t bits, the residuals are the rows (functions of p).
  - A decider never repeats a configuration before its absorbing halt, so the number of distinct rows equals running time + 1.
  - So K ≥ time > 2^{n^2} infinitely often. REFUTED, more simply.
- (iii) p-first order.
  - After j p-bits, the residuals are vertical strips. For D in DSPACE(s) at most s/2^{m-j} + 2 strips are distinct, so the p-levels stay at most s + 2 = 2^{O(n)} for D in ESPACE.
  - The obstruction moves into the subsequent t-levels (aligned column segments). No law is derived there: OPEN.
- (iv) Arbitrary orders, LSB-first orders (sub-lattice residuals) and general circuits: not covered by Lemma 158.2. P157 stays OPEN.

**Correction of T157 Lemma 157.8.**
- "The gap S << Q_1D is not excluded" is closed for interleaved OBDDs: the triple-context construction costs at most m (S + 1)^3.

## 3. Connection to OBL-155 (exact)
- OBL-155 asks for some representation u_x of size 2^{O(n)} with single-valued NP-access (T155 C1, T156 C1').
- Instantiations covered by Theorem 158.3 are self-constructing: the small structure itself yields a 2^{O(n)} algorithm (C4 = tau1^{O(1)}) without P = NP. They therefore contradict hierarchy-hardness outright, rather than closing the T124 contradiction.
  - Covered: interleaved/quadtree OBDD, t-first OBDD, and every representation whose size bounds K_b.
  - Exact failing line (unconditional): "K_b <= 2^{O(n)} for all b" ⇒ (Thm 158.3) D ∈ E, which contradicts D ∉ DTIME(2^{n^2}).
- What remains for OBL-155: representations whose size does NOT bound the aligned-block count K_b. Since max K_b >= 2^{εn^2} is forced:
  - the representation must be exponentially smaller than the number of distinct aligned blocks;
  - so it must share structure across non-aligned or non-local patterns (general circuits, LSB/arithmetic encodings, OBL-156-alg LDE).
  - This is P157 in its circuit form: OPEN.
- Relativization: Theorem 158.3 relativizes (Hashlife makes no oracle use beyond F). The surviving P157 must use a non-relativizing property (T155 D).
- Rule 110 caveat: irrelevant now. Theorem 158.3 holds for every machine and every initial configuration, universal or not.

## 4. Check (T158/triple_memo.py; k = 9, one random 8-cell seed, rules 30/110/90)
- adv(9, ...) equals direct simulation at time 512 for all three rules.
- Memo entries per level <= K_b^3 holds (in fact memo ≈ K_b):
  - rule 30: level 3 has 2331 memo entries vs K = 2523;
  - rule 110: level 3 has 446 vs 293. The memo count exceeds K but stays far below K^3, as the bound allows.
- Rule 90: memo is 7 per level (Prop 158.1(c), constant per level).

## 5. Status
- Prop 158.1 (a)(b)(c): PROVED.
- Lemma 158.2, Theorem 158.3, Cor 158.4, Cor 158.5 (i)(ii): PROVED (standard Hashlife argument; Gosper's algorithm, folklore-level bound; the OBDD identification and the OBL-155 consequence are new here).
- P157-Q (interleaved/quadtree form) and the t-first form: REFUTED as routes to OBL-155.
- Cor 158.5 (iii) t-levels, (iv), and P157 (circuit form): OPEN.
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: T157-L157.5+T156-Thm156.1 -> RESULT (Thm 158.3 / Cor 158.5: P157-Q refuted); T157-L157.8+L158.2 -> RESULT (gap closed); T155-OBL155+Cor158.4 -> RESULT (OBL-155 reduced to non-K_b-bounded representations = P157 circuit form, OPEN)

## Corrections 2026-11-30 (T159)
- §3 "Theorem 158.3 relativizes": WITHDRAWN. Lemma 158.2 uses finite-radius dependence. Oracle answer cells depend on the whole query string, so the Hashlife recursion is not established relative to oracles. Theorem 158.3 is a locality theorem (T159 §1.7, §7).
- Explicit exponents and the accepting-input strengthening: T159 §1 (a = 3, b = 10, ε = 1/20).
