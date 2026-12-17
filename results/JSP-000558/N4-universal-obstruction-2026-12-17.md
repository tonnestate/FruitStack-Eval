# JSP-000558 (Erdős #686), N = 4: consolidation and global arithmetic obstruction (2026-12-17)

Target: ∀k≥2, n≥0, m≥n+k: P_k(m) ≠ 4·P_k(n), with P_k(x) = ∏_{i=1}^k (x+i), equivalently C(m+k,k) ≠ 4·C(n+k,k).
Notation: d = m − n ≥ k. "Rough" = all prime factors > k, "smooth" = all prime factors ≤ k.

**Result:** no complete proof.
- Proved: L0–L6, together with two obstruction theorems O1 and O2. O1 rules out every proof that uses finitely many primes
  plus approximate size. O2 rules out every 𝔽₂ argument and every ℤ-linear (lattice/SNF) argument.
- Open: the Missing Lemma in §5.
- Status: derivations only, not in Lean. Every quantifier was re-checked (§1, "check" lines), but there is no independent
  human review yet.

## 1. Lemmas (each re-verified, quantifiers explicit)

**L0 (four-boundary form = Legendre/Kummer).** ∀k,m,n, ∀p:
(Vb)_p = v_p((m+k)!) − v_p(m!) − v_p((n+k)!) + v_p(n!) = v_p C(m+k,k) − v_p C(n+k,k).
So Vb = 2e₂ ⇔ C(m+k,k) = 4C(n+k,k) ⇔ carries_p(k+m) = carries_p(k+n) for every odd p, and carries_2(k+m) =
carries_2(k+n) + 2.
- Check: Σ_{j≤x} v_p(j) = v_p(x!) (Legendre); Kummer's carry theorem. Classical.
- Correction: Δb = e_{m+1} − e_{m+k+1} − e_{n+1} + e_{n+k+1} has 4 support points only when m > n+k. For m = n+k it is
  −e_{n+1} + 2e_{n+k+1} − e_{n+2k+1}.

**L1 (size).** ∀ solutions: n+k ≥ k²/3 and m+k ≤ 4^{1/k}(n+k) ≤ 2(n+k).
- Check: m > n, so (m+i)/(n+i) decreases in i. Hence 4 = ∏(m+i)/(n+i) ≥ ((m+k)/(n+k))^k = (1 + d/(n+k))^k.
- Bernoulli with d ≥ k gives ≥ 1 + k²/(n+k). The second bound follows from the same chain.

**L2 ((m, m+k] contains no prime).** ∀ solutions, ∀ primes p ∈ (m, m+k]: contradiction.
- Check: p > m ≥ n+k ≥ 2 ⇒ p ≥ 3, so p ∤ 4. Also p > n+k, so p ∤ P_k(n). But p | P_k(m).
- Prior art: the same remark is on the erdosproblems.com/686 forum (remark "4."). Not new.

**L3 (k ≥ 7 ⇒ (n, n+k] contains no prime).** ∀k≥7, ∀ solutions, ∀ primes p ∈ (n, n+k]: contradiction.
- Check:
  - n ≥ k²/3 − k by L1, and for k ≥ 7 this is ≥ 9.33 > k. So p > n > k, and p is odd.
  - (n+1)² > n+k, so v_p(P_k(n)) = 1.
  - Matching needs rp ∈ (m, m+k], and r ≥ 2 because p ≤ n+k ≤ m. So m+k ≥ 2p ≥ 2n+2.
  - With L1: 2n+2 ≤ 4^{1/k}(n+k), i.e. n ≤ (4^{1/k}k − 2)/(2 − 4^{1/k}).
  - k=7: ≤ 8.38 < 9.33. k≥8: < (1.19k−2)/0.81 < 1.47k < 1.67k ≤ k²/3 − k.
- Prior art: not found in the #686 thread; no wider search.

**L4 (rough-part matching).** ∀ solutions, writing x+i = s_i(x)·r_i(x) (smooth × rough):
- (a) ∏s_i(m) = 4∏s_j(n) and (b) ∏r_i(m) = ∏r_j(n). The pair (a),(b) is equivalent to the equation, because 4 is smooth.
- Within one block the r_i are pairwise coprime: a common prime would divide i − i′ with |i − i′| < k.
- So under (b), g_ij := gcd(r_i(m), r_j(n)) satisfies r_i(m) = ∏_j g_ij, r_j(n) = ∏_i g_ij and g_ij | d+i−j.
- For each |t| < k: ∏_{i−j=t} g_ij divides rough(d+t). This uses d+t ≥ 1, which holds since d ≥ k.

**L7 (both blocks are smooth; found by attempting route 2).** ∀ solutions: every prime factor of P_k(n)·P_k(m) is
≤ max(k, d+k−1) ≤ max(k, 3(n+k)/k + k − 1).
- Check: let p > k with p | n+j. Then p is odd, so v_p(P_k(m)) = v_p(P_k(n)) ≥ 1 gives some p | m+i.
- Hence p | (m+i) − (n+j) = d+i−j ∈ [d−k+1, d+k−1], which is ≥ 1, so p ≤ d+k−1. The m-side is symmetric.
- The bound d ≤ 3(n+k)/k comes from L1 (1 + kd/(n+k) ≤ 4).
- Consequence: k consecutive integers near n, all y-smooth with y ≈ 3n/k + k.
- Gives stronger *lower* bounds on n. Gives no upper bound: for n ≫ k^A, y = n^{1−o(1)} is not restrictive.

**L5 (finite prime layers + any archimedean precision: always satisfiable).** ∀k≥2, ∀ finite sets of primes S, ∀ε>0:
there are infinitely many (m,n) with m ≥ n+k such that
- (Vb)_p = 2[p=2] for all p ∈ S, and
- |P_k(m)/(4P_k(n)) − 1| < ε.

Construction:
- Fix c with 2^c > k, and for each odd p ∈ S fix f_p with p^{f_p} > k. Let Q = ∏_{odd p∈S} p^{f_p}.
- Take n with n+1 ≡ 2^c (mod 2^{c+3}) and n ≡ 0 (mod Q).
- Take m = n + 2^c·w with w ≡ 3 (mod 8) and w ≡ 0 (mod Q).

Check:
- Odd p ∈ S: n+i ≡ m+i ≡ i (mod p^{f_p}) and v_p(i) < f_p, so v_p(m+i) = v_p(n+i) = v_p(i).
- p = 2: n+1 = 2^c·u with u ≡ 1 (mod 8), so u+w ≡ 4 (mod 8), which gives v_2(m+1) = c+2 and v_2(n+1) = c. For 2 ≤ i ≤ k:
  n+i ≡ m+i ≡ i−1 (mod 2^c) with 1 ≤ i−1 < 2^c, so the valuations agree.
- Freedom: n runs through one residue class and w through one residue class mod 8Q. Choose n → ∞ and w as the class member
  nearest to (4^{1/k} − 1)·n/2^c. Then m = 4^{1/k}n + O(2^c·8Q), and P_k(m)/P_k(n) = (m/n)^k·(1 + O(k²/n)) → 4.
- The congruence part is also on the forum (MalekZ, N=5); the combination with archimedean precision is not in that thread.

**L6 (exact symmetric form).** With X = 2m+k+1 and Y = 2n+k+1 (X ≡ Y ≡ k+1 mod 2, X ≥ Y+2k), the equation is
H_k(X) = 4·H_k(Y), where H_k(X) = ∏_{j∈J}(X − j) and J = {−(k−1), −(k−3), …, k−1}.
- Check: m+i = (X − (k+1−2i))/2.
- Heuristic, not rigorous: the expansion log H_k(X) = k log X − k(k²−1)/(6X²) + O(k⁵/X⁴) gives
  X − 4^{1/k}Y ≈ −(k²−1)(4^{2/k} − 1)/(6X). So X/Y approximates 4^{1/k} to order ≈ 0.46k/Y², exactly at the Dirichlet
  exponent 2.

## 2. Obstruction theorems (rigorous)

**O1 (no local proof).** Every argument that uses only
- valuations at a fixed finite set of primes,
- congruences modulo a fixed M (take n ≡ m ≡ −1 mod M; then both sides ≡ 0), and
- the size ratio to a fixed precision ε
is defeated by L5. So a proof must use infinitely many primes, i.e. unbounded prime-factor information as in L2–L4.

**O2 (𝔽₂ against ℤ: what each reduction loses).**

| Reduction | What survives | Why it cannot prove the theorem |
|---|---|---|
| 𝔽₂ (T316, T346–T347, T369–T371) | Vb mod 2 | 2e₂ ≡ 0. The admissible witness k=3, m=25, n=11 (ratio 9) gives Vb = 2e₃ ≡ 0. So no 𝔽₂ certificate can separate N=4 from a representable N. |
| ℤ-linear system Vb = 2e₂ with free b ∈ ℤ^X (SNF/HNF of the truncation V_X) | the exact target 2e₂ | Solvable: b = e₄ − e₁. SNF decides only ℤ-solvability. |
| ℤ-lattice spanned by admissible witnesses (T230-type closure) | exact multiplicities | 2e₂ = Vb(k=2,n=0,m=6) − Vb(k=2,n=1,m=5): 56/2 = 4·7 and 42/6 = 7. |
| Finitely many exact prime-power layers (SEP-002-type) | exact v_p for p ∈ S | L5. |
| Exact multiplicities at **all** primes + interval constraint | everything | This *is* the equation (L0). |

So the obstruction does not come from GF(2) specifically. Every linear or local relaxation loses it. Only the non-linear
interval constraint, coupled with unbounded primes and archimedean size, can carry a proof.

## 3. Recovered material

- **SEP-002**: tonnestate/FruitStack-Eval, commit 05643657218f6a80bc99ac3d975e68b12bfac155 (2026-12-15),
  `research/SEP/methods/SEP-002-prime-layer-certificate.md`.
  - Content: a peeling certificate for distinct reciprocal subset sums (top p-valuation layer; injectivity of residue sums
    mod p^r). It is a sufficient test for one fixed finite set A.
  - Transfer to #686: a universal version over all (k,m,n) would be a finite-prime-layer certificate, which O1/L5 rules out.
    For a single fixed (k,m,n) it adds nothing over direct evaluation.
  - Not a proof of JSP-000558, and no earlier JSP-000558 proof is contained in it.
- **T372**: absent in tonnestate/PNP-001-research on both branches (main, recovery-2026-12-05) and in the local tree
  /root/fruits/research/PNP-001.
- **Integer operators in PNP-001**: T230 (integral-lattice self-completion, exact integer echelon form) and T291 (global
  character compensation). Both are linear over ℤ or characters, so O2 applies.

## 4. Literature (status: EXTERN unless marked)

Primary source actually read: the erdosproblems.com/686 page and its forum thread (fetched 2026-12-17). From the forum:
- N=4 is not representable for k ≤ 4. k=3 via Chan's method plus Bennett's explicit approximation bounds. k=4 reduces to
  k=2, because P_4(x) = (x²+5x+4)(x²+5x+6) = 4(y+1)(y+2) with y = (x²+5x)/2 + 1.
- k=3 also excludes 25, 36, 49, 64, 81, 100.
- Vjeko_Kovac / vilc: if N = a^k with a a prime power, then N is not representable with that k. The argument is an explicit
  bound n ≪ a·k² from the expansion of P^{1/k} plus a p-adic bound. It does not apply to N=4 for k ≥ 3, because 4 is not
  a k-th power there.
- Even k: Runge gives an effective bound for each fixed k, "but not one uniform in k" (forum, consistent with README k=16).
- Rakaczki, Theorem B (per Tao's comment): finitely many solutions for fixed N and each k > 2. Based on Beukers–Shorey–
  Tijdeman 2001. Not read; ineffective/effective status unknown.
- Saradha–Shorey 1990 and the EMS note "On equal products of consecutive integers": found, not read.

No uniform-in-k result for C(m+k,k) = N·C(n+k,k) was found. This is a negative search result, not a proof of absence.

## 5. Exact missing lemma

L1–L4 constrain solutions only from below (n ≥ k²/3 − k, both intervals prime-free, rough parts matched). O1 shows that
local information cannot close the gap. By L6, the archimedean constraint alone is a Dirichlet-exponent approximation to
4^{1/k}, which irrationality measures with exponent > 2 cannot exclude.

> **Missing Lemma (uniform Thue-type bound for H_k).** There are k₀ and an explicit H(k) < k²/3 − k (k ≥ k₀) such that
> H_k(X) = 4H_k(Y), X ≡ Y ≡ k+1 (mod 2), X ≥ Y+2k implies Y ≤ 2H(k) + k + 1.

Equivalently: an effective lower bound for |X − 4^{1/k}Y| along the specific sequence forced by L6, uniform in k, that beats
the main term (k²−1)(4^{2/k}−1)/(6X).

This must combine the archimedean term with infinitely many primes (O1). Natural carriers:
- L2/L3: prime-free blocks of length k at both n and m.
- L4: rough parts dividing ∏_{|t|<k} (d+t).

**Why the upper bound is not the only route.** An alternative would be a global incompatibility between L4 (the rough
parts of two k-blocks embed into 2k−1 consecutive integers around d) and L3 (both blocks prime-free). This needs a uniform
smooth-number or Sylvester–Schur-type lemma for short intervals, e.g. "the k-rough part of P_k(x) cannot divide
∏_{|t|<k}(d+t) for d ≍ x/k". That lemma is also OPEN here. A first size heuristic forces n ≳ k^{3−o(1)} and no
contradiction.

The finitely many k < k₀ would then remain as separate curves (k ≤ 4 known; k=16 in README; others open).

## Status labels
- L0, L1: BEWIESEN (classical/elementary).
- L2: BEWIESEN, known (forum).
- L3, L4, L5, L6-exact: BEWIESEN (derivation, quantifiers re-checked, not in Lean).
- O1, O2: BEWIESEN.
- L6 expansion, n ≳ k^{3−o(1)}: heuristic.
- Missing Lemma and the alternative lemma: OFFEN.
- No novelty claim. Prior-art search was limited to the #686 thread and a web search (§4).

## 6. Route 1 tested: Runge threshold for even k (2026-12-17)

Script: `skripte/runge_even.py`. Output: `daten/runge_even_k4-60.txt`. Exact rational arithmetic; no search for solutions.

**Congruence step.** For every even k from 4 to 60, D·G(X) mod M on odd X is constant c = M/2. So G(X) − 2G(Y) ≠ 0 and
|G(X) − 2G(Y)| ≥ M/(2D). Status: verified for k ≤ 60; whether it holds for all even k is a conjecture (not proved).

**Threshold.** The leading-term estimate (not rigorous) for the n above which Runge excludes solutions grows
exponentially, roughly 10^{0.3k}. The lower bound from L1 grows only like k²/3. Examples:
- k = 4: below 0
- k = 8: about 0.15
- k = 12: about 45 (lower bound 36)
- k = 16: about 207
- k = 20: about 1.9·10⁴
- k = 40: about 3·10⁹
- k = 60: about 5·10¹⁷
For k ≡ 2 (mod 4) it is much worse, because D grows.

**Verdict.** Route 1 (uniform Runge + L1) is **FALSIFIED** as a uniform proof strategy, which matches the forum remark.
Per k it remains effective. For k = 4 and 8 it would close directly once the estimate is made rigorous; for k = 12 and 16
only a small finite range remains.
