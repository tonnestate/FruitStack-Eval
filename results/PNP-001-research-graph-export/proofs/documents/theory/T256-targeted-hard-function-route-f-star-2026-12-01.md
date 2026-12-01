# T256 — The targeted route through f* (owner correction of 2026-12-01): exact form, logical status, combinations

**Source.** Owner message 2026-12-01 §4, correcting my reply of the same day.
**Worked by** Claude (Opus 5.5). NOT independently reviewed.
**Builds on** T183 Lemma 183.75, T171 Thm 171.1, T254 §2–§6, T255 row 2, BOUNDS-LEDGER L4/L5.

## 1. Correction accepted

- My reply said: "for exactly this f no upper bound CC(f_n) < s(n) is possible".
- That was an unjustified strengthening. The correct reading:
  - an unconditional upper bound is impossible by definition;
  - a derivation of an upper bound **from P = NP** is exactly a contradiction, so it is admissible.
- The uniform statement P = NP ⇒ DTIME(2^{c(a)n}) ⊆ SIZE(s(n)) is **sufficient, not necessary**. Under P = NP, f* ∈ DTIME(2^{c(a)n}), so the uniform statement implies the targeted one. The converse is not known.

## 2. Exact form, with fixed measures (same on both sides)

- **Basis and measure:** fan-in-2 circuits over all binary gates (B₂); size = number of gates.
- **Threshold:** s(n) = 2^n/(2n).
- **Input length:** f*_n : {0,1}^n → {0,1}. The same n on both sides.
- **Definition:** f*_n is the lexicographically first truth table of length 2^n with CC(f*_n) > s(n).
  - It exists for all n ≥ n₀ by Shannon counting.
  - f* does **not** depend on the SAT algorithm.
- **Membership (183.75):**
  - The predicate is "∃ truth table ∀ circuits C of size ≤ s(n): C ≠ table", with lexicographic minimality.
  - It is Δ₃ over objects of size 2^n.
  - Under P = NP with a fixed SAT algorithm A of exponent a, padding gives f* ∈ DTIME(2^{c₃(a)n}), with a computing machine M*_A.
  - Only the time exponent and M*_A depend on A.
- **Quantifier order of the targeted contradiction:** ∀A (SAT ∈ DTIME(m^a) via A) ∃ infinitely many n: CC(f*_n) ≤ s(n).
  - Infinitely many n suffice, because the defining hardness of f* holds at **every** n ≥ n₀.

## 3. Logical status (PROVED; elementary)

- CC(f*_n) > s(n) holds unconditionally for all n ≥ n₀. So "P = NP ⇒ CC(f*_n) ≤ s(n) for infinitely many n" is logically equivalent to P ≠ NP.
- The uniform statement is also equivalent to P ≠ NP, given 183.75.
- Both are therefore target formulations, not reductions (T183 §43, rule "reformulation is not reduction").
- This is not an assessment of difficulty. It says where the work lies: in an intermediate statement X with:
  - (i) P = NP ⇒ X derivable;
  - (ii) X combined with f*'s definition (or another proved consequence of P = NP) gives ⊥.
- X is a genuine reduction step only if (i) and (ii) are each separately smaller than the target. Every candidate X must be tested for this, not assumed.

## 4. Combinations (status of each)

| # | Combination | Content | Status |
|---|---|---|---|
| 1 | 183.75 × T171.1 | T171.1: OBL-166 for the sweep diagonaliser M_f (f ∈ E) gives circuits for f_N of size 2^{O(√N)}. Targeted: only M_{f*_A} is needed. Because f* is hard at every length, OBL-166 for M_{f*_A} at **infinitely many** k suffices; the all-large-N form of T171.1 is not needed. | PROVED (from the stated T171.1 readout, re-read l.13–17); the intermediate X = "OBL-166(M_{f*_A}) i.o." still needs test §3 |
| 2 | f* × T254 §2 / T255 row 2 | M*_A's explicit tableau has about 2^{2c₃(a)n} ≫ s(n) cells. By T255 row 2, explicit recovery costs Ω(L). This rules out **only** circuits that write the tableau. It is **not** a lower bound on implicit representations: a circuit for f*_n outputs one bit per z. | PROVED (explicit scope only) |
| 3 | Lupanov × shared extension definitions | Lupanov's (k,s) construction gives CC ≤ (1+o(1))·2^n/n for every function. Its savings are shared sub-results: each shared column function is one (Def) block of T254 §2. The target s(n) lies a factor 2−o(1) below Lupanov. Counting shows that for a fraction 1−o(1) of functions no construction reaches s(n). For f*, the saving would therefore have to come from the structure of M*_A, i.e. from P = NP, not from generic sharing. | OPEN; no construction |
| 4 | Ω-algebra / Q4 decision-preserving transformations on M*_A | A Q4 transformation keeps the decision on z and may change the tableau representation. Needed: under P = NP, a sequence of such transformations that maps M*_A's acceptance condition on input length n to a (Def)/(Res) block structure with ≤ s(n) gates, in the same B₂ measure. | OPEN; not constructed |
| 5 | L4 × L5 (BOUNDS-LEDGER) | L4 (K_lok(H) > B on the diagonal of D_U) and L5 (CC(f*) > s) are lower bounds on different objects: D_U's run versus f*'s truth table. Composing them needs a map from M*_A's run to D_U's diagonal with matching input lengths (n ↦ k, n² clock) and the same measure. | OPEN; the map is not defined |

## 5. Status

- No new exclusion, no new bound.
- The correction in §1 is accepted.
- §3 is elementary logic.
- Combination 1 is a scoped strengthening of the use of T171.1: i.o. suffices for f*.
- **P ≠ NP is NOT established.**

COMBINATIONS:
- #1 × §3: test whether "OBL-166(M_{f*_A}) for infinitely many k" is derivable from P = NP more cheaply than D_U ∈ DTIME(2^{o(n²)}). It must at least be checked against 183.60, since M_{f*_A} is a budget-checkable structure on its own diagonal.
- #3 × #4: write Lupanov's column-sharing as a Q4 transformation of M*_A's lexicographic search. The search queries "∃ extension ∀ C". Check whether, under P = NP, the shared column functions of the first 2^n/(2n) output bits are computed by the A-calls themselves. That is a concrete, testable sub-question in the same B₂ measure.

## 6. Owner's factorization (2026-12-01, same day), checked

- **Mechanism already on file.** Counting plus zero padding of the lex-first hard prefix is T129 Package B: hard-prefix lemma (s = n²), Lean `hard_prefix` / `hard_prefix_padded`. The **application to f\* at s = N/(2n)** is not on file. Grep of theory/ for lexicographic and prefix: T60, T128, T129. It is not new as a mechanism.
- **Count.** Take an output-rooted DFS encoding. Gates not reachable from the output are dropped. Each tree edge costs O(1) bits; at most s+1 edges are pointers of log₂(n+s) bits.
  - This gives log₂ A(n,s) ≤ (s+1)·log₂(n+s) + O(s).
  - Equivalent to the Shannon count with the s! symmetry, which is standard.
  - PROVED in outline. The DFS details have not been rewritten here.
- **Owner's statement (VERIFIED).** log₂ A(n,s) ≤ N/2 − N·log₂n/(2n) + O(N/n) < N/2 for large n.
  - The 2^{N/2} tables with prefix 0^{N/2} are exactly the lex-smallest 2^{N/2} tables.
  - One of them is hard, so f\* is one of them: f\*(0,x′) = 0 and f\* = x₁ ∧ g, where g(x′) = f\*(1,x′).
  - Ordering: positions by val(x) with x₁ most significant, and 0 < 1.
- **Sharper form (PROVED, same argument).** Let m := ⌈log₂(A(n,s)+1)⌉. Then f\* vanishes on the first N−m positions.
  - So f\*(x) = [val(x) ≥ N−m] ∧ h(x), with m = (N/2)(1 − log₂n/n + O(1/n)) < N/2.
  - The comparator costs O(n) gates.
  - Within the half x₁ = 1, a further zero prefix of length about N·log₂(2n)/(2n) follows. It is not a subcube.
- **Upper bound (owner).** CC(f\*) ≤ 1 + CC(g) ≤ (1+O(log n/n))·2^{n−1}/(n−1), by Lupanov.
  - Target: s = 2^{n−1}/n.
  - The leading terms agree (ratio n/(n−1) → 1). VERIFIED.
  - The gap is a relative factor 1 + Θ(log n/n) at second order.
  - With the sharper support: the residual h is a function supported on m points. The bound for such functions is (1+o(1))·m/log₂m (FROM MEMORY: Nechiporuk/Lupanov for partial domains, NOT REVIEWED), and m/log₂m = s·(1+o(1)). Again only the second-order terms differ.
- **Logical position.**
  - CC(f\*) > s holds by definition at every n. So no unconditional construction closes the second-order gap (owner says the same).
  - The gap must be closed by a consequence of P = NP acting on the m-point residual h. That is §3 again, now localized: the target object has shrunk from 2^n truth-table bits to m < N/2 bits.
  - Status: OPEN.

COMBINATIONS (§6):
- §6 × #3: Lupanov's column sharing on the m-point support. Write h's support [N−m, N) as a union of O(n) subcubes (binary decomposition of N−m). Measure the extra cost per subcube against the second-order term Θ(s·log n/n). This is an exact accounting question; it can be settled unconditionally and does not contradict the definition, since it only fixes the constant.
- §6 × 183.75 search: under P = NP, M*_A finds the m relevant bits by m adaptive Δ₃ prefix queries (T129 (2) pattern). Test whether the A-calls' own circuit (size poly in N under P = NP) shares sub-results across consecutive prefix queries. That is the concrete place where a P = NP consequence could enter the second-order term.

## 7. Second owner note (ChatGPT/Google input, 2026-12-01), checked

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | K(f*_n \| n) = O(1). Under P = NP, K^{2^{cn}}(f*_n \| n) = O(1). | The first holds by the fixed definition. The second follows from 183.75/183.37: f* ∈ DTIME(2^{c₃(a)n}). Unconditionally the same holds with a Σ₂ oracle (Δ₃E). Short description, exponential time and near-maximal CC together are **not** a contradiction. Any proof must break exactly this triple with P = NP. | VERIFIED; known type, no new bound |
| 2 | For every non-empty A ⊆ I (the ones of f*), CC(f* ⊕ 1_A) ≤ s. | Clearing ones at A makes the table lex-smaller at min A. The strongest form: for every one-position p, **every** table with prefix f*[0,p), then 0, then anything, has CC ≤ s. | VERIFIED (follows from the definition) |
| 3 | index(f*) ≤ A(n,s), and Z_n ≥ N/2 + N·log₂n/(2n) − O(N/n). | Identical to §6 (m = N − Z_n). | VERIFIED; already in §6 |
| 4a | CC_{B₂}(x₁ ∧ g) = CC(g) + 1 for g on x₂..x_n. | Upper bound: one AND gate. Lower bound: substitute x₁ = 1. Some gate G is fed by x₁, since the function depends on x₁. G becomes a unary function of its other input or a constant, and is absorbed into its successors; B₂ is closed under input/output negation. If G is the output, g would be a literal or constant, which contradicts CC(g) ≥ 1. Holds for **every** g with CC(g) ≥ 1, not only "sufficiently complex" g. | PROVED (standard one-gate elimination; the technique is T129's) |
| 4b | F(n,s) = x₁ ∧ F(n−1, s−1). | Valid exactly when A(n,s) < 2^{N/2}. Then F(n,s) lies among the zero-first-half tables, and the lex order of x₁∧g equals the lex order of g. With 4a, CC(x₁∧g) > s ⇔ CC(g) > s−1. | PROVED **for one level only** |
| 4c | "exact recursive dimension reduction" | A second level needs A(n−1, s−1) < 2^{N/4}. But log₂A(n−1, s−1) ≈ (N/2)(1 − (1+log₂n)/n) > N/4. **The recursion does not iterate** at s = N/(2n). After one step the residual F(n−1, s−1) sits at s−1 ≈ (1 − 1/n)·2^{n−1}/(n−1), i.e. near the maximum for n−1 variables. Beyond that, only the comparator form [val ≥ N−m] ∧ h of §6 holds. | REFUTED as an iteration |

- **Logical position unchanged (§3).** P = NP ⇒ CC(F(n−1, s−1)) ≤ s−1 is still equivalent to P ≠ NP.
- **What is new and usable.**
  - The object is F(n−1, s−1): the lex-first function on n−1 variables above (1 − 1/n) times the Shannon–Lupanov level.
  - Claim 2 gives an exact family of easy neighbours (every one-position branch). This is a concrete candidate input for a P = NP-driven compression: the A-calls of M*_A decide exactly these branch questions.
- **No contradiction. P ≠ NP is NOT established.**

COMBINATIONS (§7):
- 2 × §6 search: M*_A's prefix search answers, at each one-position p, "is some extension of prefix·0 hard?" with NO. By claim 2 every such NO comes with ≤ s-size circuits for all extensions. Test whether, under P = NP, A's witnesses for these NO answers can be merged into one circuit for F(n−1, s−1), using shared (Def) blocks across the branches. Measure the gate cost per branch against the second-order budget Θ(s·log n/n).
- 4b × T128 §6 (one-bit diagonalization): T128's one-bit step is claim 2 restricted to |A| = 1. Check whether T128 §6's cost accounting transfers to the whole branch family; that would be the first quantitative statement beyond T128.

## 8. Third external note ("flip boundary"), checked

Setting: B₂ (all binary gates), size = number of gates, s = ⌊2^n/(2n)⌋, positions ordered by val(x) with x₁ most significant, 0 < 1.

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Clearing a one at position i gives g_i <_lex f*, so CC(g_i) ≤ s. | Special case of §7 claim 2. | VERIFIED |
| 1′ | (quantitative, added) s < CC(f*) ≤ s + n, and CC(g_i) ∈ (s − n, s] for every one-position i. | f* = g_i ∨ [x = i], and the minterm costs n−1 gates plus one OR. Conversely g_i = f* ∧ ¬[x = i]. The (s, s+n] window is already in T128 l.121 (for D*). | PROVED; known type |
| 2 | Clearing the half x_j = 1−b gives CC(x_j^b ∧ f*\|_{x_j=b}) ≤ s, hence CC(f*\|_{x_j=b}) ≤ s − 1. | Lex-smaller only if the cleared half contains a one. The step "drop the outer gate" is §7 4a with x_j fixed. **Exception: j = 1, b = 1.** The half x₁ = 0 is already zero (§6), so there is no bound there, consistent with CC(g) = CC(f*) − 1 > s − 1. For every j ≥ 2 with both halves non-zero, both restrictions have CC ≤ s − 1. | PROVED (with the exception) |
| 3 | A contradiction arises if f* is built from a neighbour plus a few correction gates with ≤ s gates in total. | This **cannot** happen unconditionally. A neighbour has CC ≥ CC(f*) − n > s − n by 1′. "Neighbour + k gates ≤ s" needs a neighbour of CC ≤ s − k, and with k ≥ 1 that contradicts CC(f*) > s directly. The step names the target, not a route to it: the gap must come from a P = NP consequence (§3). | REFUTED as a proof step; correct as a description of the target |

- **Net gain.** The easy neighbours of f* are exactly pinned: every one-flip neighbour lies in (s − n, s], and every codimension-1 restriction except x₁ = 1 lies in [·, s − 1].
- The Shannon split f* = MUX_{x_j}(f*\|_{x_j=0}, f*\|_{x_j=1}) costs ≤ 2(s − 1) + 3. That is far above s, so no contradiction.

COMBINATIONS (§8):
- 1′ × §7 combination 1: a single P = NP-derived saving of n + 1 gates on **one** one-flip neighbour g_i suffices, since CC(f*) ≤ CC(g_i) + n. Precise target: P = NP ⇒ ∃ i ∈ I: CC(g_i) ≤ s − n − 1. This is equivalent to the target (§3), but it is localized to one neighbour and a saving of n + 1 gates.
- ~~2 × Lupanov on the restrictions … If ≥ s − n − 2 gates can be shared under P = NP, the MUX gives ≤ s.~~ **WITHDRAWN (arithmetic error, owner 2026-12-01):** 2(s−1) + 3 − c ≤ s needs c ≥ s + 1. Shared gates satisfy c ≤ min(a, b) ≤ s − 1, so the MUX route cannot reach s by sharing alone. See §9.

## 9. Owner note: OR construction and shared-gate bound, checked

Setting: g = F(m, r), m = n − 1, r = s − 1. By §7 4b, g is itself lex-first on m variables with CC(g) > r. I = set of one-positions of g.

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | For every non-empty A ⊆ I: CC(g ⊕ 1_A) ≤ r. Only the top element of the subset lattice exceeds r. | Clearing ones makes the table lex-smaller (§7 claim 2), applied to g. | VERIFIED |
| 2 | Bit balance: neighbour description plus address uses about r·log₂(r+m) + O(r) + m bits. That is a saving of Ω(2^n log n / n) bits over the explicit table. | Correct arithmetic. It is description compression only, as the owner says. K(g \| n) = O(1) holds anyway, so it is not a bound on gates. | VERIFIED; no gate consequence |
| 3 | For i ≠ j in I: g = g_i ∨ g_j, so CC(g) ≤ a + b − c + 1. | Pointwise: position i is a one of g_j, and j is a one of g_i. One OR gate merges two circuits that share c gates. | PROVED |
| 4 | Unconditionally c ≤ a + b − r, i.e. c ≤ r − d_i − d_j. | From CC(g) ≥ r + 1. A cleaner equivalent: the **two-output** complexity satisfies CC(g_i, g_j) ≥ CC(g) − 1 ≥ r for every pair i ≠ j. With §8 1′ (g = g_i ∨ minterm, m gates), d_i < m. So r − m < CC(g_i) ≤ r and CC(g_i, g_j) ≥ r. | PROVED (elementary; same mechanism as §8 1′) |
| 5 | Correction of my MUX condition: c ≥ s + 1, not s − 2. | Correct. My chat reply said s − 2, and the file (§8) said s − n − 2. Both are wrong. With c ≤ min(a, b) ≤ s − 1 the MUX route is impossible through sharing alone. | ACCEPTED; §8 corrected |
| 6 | Needed: a P = NP-derived coupling that forces c ≥ a + b − r + 1 for one pair. | By item 4 this is false unconditionally, so it is the target again (§3). Localized form: **P = NP ⇒ ∃ i ≠ j ∈ I: CC(g_i, g_j) ≤ r − 1** (two-output, B₂). Equivalent to P ≠ NP, now on a pair of neighbours and one gate. | OPEN |

- Not found in the corpus (grep of theory/ for gate sharing and two-output complexity of lex-neighbours, 2026-12-01). The multi-output view is new in this form; the mechanism (one-gate merge) is elementary.
- **P ≠ NP is NOT established.**

COMBINATIONS (§9):
- 4 × M*_A's prefix search: M*_A fixes the ones of g one at a time. Each NO answer certifies that the cleared branch is easy, and A can output a witness circuit of size ≤ r (search-to-decision). Two consecutive ones i < j give witnesses C_i and C_j produced by the same A on instances that differ only in the prefix up to j. Measure how many gates of C_i and C_j coincide when A's witnesses are produced by a fixed self-reduction. The target is CC(g_i, g_j) ≤ r − 1, a saving of one gate over item 4.
- 4 × T128 §6: T128's one-bit diagonalization gives single neighbours. Item 4 is its two-output version. Check whether T128's cost accounting (CC in (s, s+n]) has a two-output analogue that is tighter than r.
