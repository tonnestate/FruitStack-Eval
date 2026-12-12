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

## 10. Owner note: separating construction from evaluation, the selector H, SAT synthesis, T181 locality (checked)

Notation: q = s − 1, g = F(n−1, q), CC(g) > q. i ≠ j are one-positions of g, and d is a coordinate with i_d = 0, j_d = 1.

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Construction (M → C) and evaluation (C(x) → g(x)) are separate resources. M's gates are not counted in C. Existence of a small C needs a separate proof. | Standard (uniform construction time versus non-uniform size). | VERIFIED |
| 2 | If H(x,0) = g_j and H(x,1) = g_i, then g(x) = H(x, x_d), so CC(g) ≤ CC(H). | If x_d = 0, then x ≠ j (since j_d = 1) and g_j(x) = g(x). If x_d = 1, then x ≠ i and g_i(x) = g(x). Substituting y := x_d costs no gate. | PROVED |
| 2′ | (added) **CC(H) > q holds unconditionally for every such H.** | Immediate from 2: CC(H) ≥ CC(g) > q. More generally: every object from which g arises by a gate-free substitution or projection has size > q. | PROVED |
| 3 | Under P = NP, the Σ₂ synthesis ∃θ ∀x: H_θ(·,0) = C_j, H_θ(·,1) = C_i is decidable in time poly(2^n), and θ can be found by self-reduction. | Cost accounting correct: the matrix is polynomial in the explicit size. **But by 2′, no H with ≤ q gates exists, independent of P vs NP.** A correct search returns only objects that exist. So the synthesis answers "none of size ≤ q" at every n. | Accounting VERIFIED; as a source of the small circuit REFUTED (2′) |
| 3′ | (added) **Lemma (correct search does not create existence; PROVED, elementary).** If a procedure only returns objects it has checked to satisfy a specification, it cannot output a circuit of size ≤ q for g, because none exists (CC(g) is an absolute number). | — | PROVED |
| | Consequence for the route | P = NP provides objects that otherwise need not exist: the algorithm A itself (SAT circuits of size m^a) and the uniform collapses (Σ_kE = E). A contradiction must build a circuit for g, or for an object related to g by a cost-free map, **out of these objects**: e.g. A's circuit as a building block applied to an encoding of g's defining Δ₃ question. Search or synthesis by A only finds what exists. This is the content of the "simulation chain" the owner set aside. It is not proved necessary as a technique, but it is the only place where P = NP supplies existence. | Classification (rules 1–3: no route excluded; the search variant fails by 3′) |
| 4 | T181's coefficient test relies on degree ≤ 2 per gate layer (T181 l.10). Q(λ) = λ₁λ₂λ₃ vanishes on all points of weight ≤ 2 but Q(1,1,1) = 1. Oracle gates of arity k have degree up to k, so the test does not carry over. | Example correct. T181 l.10: "For one gate layer, Q_t has degree ≤ 2". | VERIFIED. This is a locality property that fails for wide oracle gates; like T254 §7(i), it escapes relativization only if a step of the argument **uses** it essentially. |

- Not found in the corpus: the selector composition g = H(x, x_d) (grep for selector and coordinate substitution of lex-neighbours, 2026-12-01). It is elementary.
- **P ≠ NP is NOT established.**

COMBINATIONS (§10):
- 3′ × A's own circuit: test whether A's circuit (size m^a), applied to a Σ₂ instance that encodes "g(x) = 1" (i.e. "the one at x survives the lex-first search"), yields a circuit for g after the T174 contraction. Measure the result against q in the same B₂ measure, as a function of a. This is the place where P = NP supplies existence; 3′ shows synthesis cannot.
- 4 × T254 §7(i): use degree ≤ 2 per layer inside a step that bounds the size of A's circuit on the encoding above. Only then does the locality property matter for the relativization barrier.

## 11. Owner note: algebraic merge of two neighbour circuits (checked)

Setting: r = s − 1, g = F(n−1, r), CC(g) > r, i ≠ j one-positions, g_i = g ⊕ δ_i, g_j = g ⊕ δ_j.
C_i, C_j: circuits for g_i, g_j with the same wiring, differing only in the type of one gate G (φ_i vs φ_j).
a(x), b(x): G's input functions, computed upstream and identical in both circuits.
R(x, z): the identical downstream part. c(x) := (a(x), b(x)) ∈ {0,1}².

**Lemma 256.11 (merge; PROVED).** If c(i) ≠ c(j), let φ* equal φ_i except φ*(c(i)) := φ_j(c(i)). Then R(x, φ*(c(x))) = g(x) for all x, so CC(g) ≤ |C_i|.
- *Proof.* Take x with c(x) = c(i). Then R(x, φ_j(c(i))) = C_j(x) = g_j(x), which equals g(x) because x ≠ j (j lies in the other fibre c(j)).
- Take any other x. Then R(x, φ_i(c(x))) = C_i(x) = g_i(x), which equals g(x) because x ≠ i.
- φ* is a binary gate, and B₂ contains all 16, so no gate is added. ∎
- The owner's wording ("position-j combination from φ_i, all others from φ_j") is the symmetric variant. Both are correct.

**Corollary 256.12 (PROVED, unconditional).** Let C_i, C_j have ≤ r gates, identical wiring and one differing gate type. Then c(i) = c(j): both cleared ones lie in the same fibre of that gate's input pair. In particular, no circuit of g_i with ≤ r gates turns into a circuit of g by changing one gate type at a gate that separates i from j.

**Owner's precision (ACCEPTED).** A NO answer in the prefix search ("no extension of prefix·0 is hard") is not itself a circuit. A circuit for a specific neighbour table needs a separate witness search. Under P = NP that search is in FP (MCSP search via self-reduction), but it is an additional step. My §9 combination phrase "A can output a witness circuit" is to be read in that sense.

- **Logical position.** "P = NP ⇒ some pair (i, j) has ≤ r-gate circuits with one differing gate and c(i) ≠ c(j)" contradicts Cor 256.12. So it is equivalent to the target (§3), now localized to a single gate fibre.
- **New and usable.** Cor 256.12 is an **unconditional structural constraint** on all near-threshold circuits of the lex-neighbours, which are exactly the objects A's witness search returns. Not found in the corpus (grep for gate type, fibre and merge, 2026-12-01).
- **P ≠ NP is NOT established.**

COMBINATIONS (§11):
- 256.12 × several differing gates: generalize to C_i, C_j differing in k gate types at G_1..G_k. Conjecture to test: if some G_t separates i from j and no other differing gate depends on G_t's output, the merge goes through at G_t. The exact condition is OPEN. Small cases (n ≤ 5, exhaustive B₂ circuits) can be checked by computation on the lab host; nothing has been run yet.
- 256.12 × T181 affine observations: c(x) = (a(x), b(x)) is a pair of upstream functions. For a near-threshold circuit of g_i, the fibre condition c(i) = c(j) for **all** one-positions j sharing a one-gate-difference partner forces those ones into one of four fibres of a single gate. Test whether T181's kernel criterion bounds the number of ones per fibre. If a fibre holds at most k ones and g has w ones, at most w·(k−1) neighbour pairs can be one-gate-adjacent.

## 12. Owner note: g as A(Φ₃(x)) and transfer through the nonlinear core (checked)

Notation (owner): m = n − 1, M = 2^m, q = ⌊M/(m+1)⌋ − 1 (= s − 1), g = F(m, q), CC_{B₂}(g) > q.
A is the SAT algorithm assumed under P = NP, taken as a circuit family.

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Three nested instances give g(x) = A(Φ₃(x)): Φ₁(T) "some ≤ q-gate C computes T"; Φ₂(T) "some T′ <_lex T has A(Φ₁(T′)) = 0"; Φ₃(x) "some T with T(x) = 1, A(Φ₁(T)) = 0, A(Φ₂(T)) = 0". A's circuits enter Φ₂ and Φ₃ through Tseitin encodings. | Correct. This is the standard P = NP ⇒ Δ₃ ⊆ P collapse, written circuit-wise. Φ₃ is a fixed template in which only the address bits of x vary, so the specialized circuit can be contracted (T174). This is the "A as building block" route of §10, not a search. | VERIFIED (sizes as stated are conservative upper bounds, not lower bounds) |
| 2 | **Transfer (affine normal form, T130).** A B₂ circuit with h AND gates gives CC ≤ h + B·2^ℓ + (2h+1)(B+1), with B = ⌈(m+h)/ℓ⌉. With ℓ = ⌊log₂(h+1)⌋ this is CC ≤ (3h+2)·⌈(m+h)/⌊log₂(h+1)⌋⌉ + 3h + 1. | Checked. There are 2h+1 affine forms over m+h variables. Per block, all 2^ℓ subset sums are computed with one XOR each, each subset as soon as its last variable is available, so causality holds. Each form then costs ≤ B+1 further gates. The arithmetic of the closed form matches. | PROVED. Known type (Lupanov-style shared linear parts; relation of multiplicative complexity to size, cf. Boyar–Peralta et al., FROM MEMORY, NOT REVIEWED) |
| 3 | h ≤ ⅓·2^{m/2} ⇒ CC(g) ≤ q for large m. | h = 2^{m/2}/3 gives B ≈ h/(m/2 − log₂3), so CC ≈ 6h²/(m − 3.17) = (2/3)·2^m/(m − 3.17) < 2^m/(m+1) for large m. | VERIFIED |
| 3′ | (added) **Unconditional consequence.** The multiplicative complexity of g (the minimum number of AND gates over all B₂ circuits) satisfies MC(g) > ⅓·2^{m/2} for large m. In particular the specialized circuit A(Φ₃(·)) has more than ⅓·2^{m/2} AND gates after **every** contraction, **for every** A. | Contrapositive of 3 with CC(g) > q. Consistent with counting: about 2^{2h(m+h)} XOR-AND circuits, so most functions need h ≳ 2^{m/2}/√2. | PROVED |
| 4 | Target: P = NP ⇒ h ≤ ⅓·2^{m/2}. | By 3′ this is false unconditionally, so it is equivalent to P ≠ NP (§3), now in the **multiplicative-complexity measure**. The contradiction closes in the same B₂ measure through item 2. | OPEN (target formulation) |

- **What is genuinely new here.**
  - The target moves from total size (≈ 2^m/m) to the nonlinear core (≈ 2^{m/2}).
  - The object is concrete: A(Φ₃(x)) with only x varying.
  - Every operator in the corpus that removes AND gates (T130 affine normal form, T174 contraction, T181 forcing/tying/cancellation) now has one measurable target: the AND count of the specialized A(Φ₃(·)).
- **Logical position unchanged.** CC(g) and MC(g) are absolute numbers. "P = NP ⇒ few ANDs" can only hold if P ≠ NP, and the derivation carries the whole difficulty. That is not a verdict on the route; it states where the work is.
- **Corpus.** The affine normal form is T130. The combination "A(Φ₃) plus transfer to MC" is not found (grep for multiplicative and nonlinear core, 2026-12-01).
- **P ≠ NP is NOT established.**

COMBINATIONS (§12):
- 3′ × A's structure: write A(Φ₃(x)) = A₃ ∘ Tseitin(A₂ ∘ …, A₁ ∘ …). Every AND gate of the specialized circuit descends from an AND gate of A's circuit at some instance length. Under P = NP, MC(A at length L) ≤ L^a. Test whether the AND gates fed only by constants after specialization can be counted. The surviving ANDs are bounded by the number of A-gates whose both inputs still depend on x. That is the concrete counting problem that would have to come out at ≤ ⅓·2^{m/2}. By 3′ it must fail unless P ≠ NP; the place where it fails is then a lower bound on A's x-dependent core.
- 3′ × §11 (merge lemma): apply Lemma 256.11 at the level of AND gates in affine normal form. Two neighbour circuits that differ in one AND gate's affine inputs give an affine version of the fibre condition. Test whether it bounds MC(g_i) from below by MC(g) − O(1).

## 13. Owner note: general merge theorem via a conflict graph (checked)

Setting: C_i (computes g_i) and C_j (computes g_j) have the same wiring and differ in the types of k gates v.
- c_v^i(x), c_v^j(x): the input pair of gate v on input x in C_i and in C_j. They may differ, since earlier changes propagate.
- D_v = {u : φ_v^i(u) ≠ φ_v^j(u)}, with |D_v| ≤ 4.
- A **trace-faithful merge** chooses for every x a side σ(x) ∈ {i, j}. The merged circuit (same wiring, new gate types) must reproduce at x the complete trace of C_{σ(x)}.

**Theorem 256.13 (merge ⇔ non-reachability; PROVED, owner, with two precisions).**
- S := {x : σ(x) = j} must contain i (at x = i only C_j outputs g(i) = 1) and must not contain j.
- Constraint: if y ∈ S, c_v^j(y) = u ∈ D_v and c_v^i(x) = u, then x ∈ S. Otherwise gate v would need both values at u.
- Define the edge y → x iff ∃v, u ∈ D_v: c_v^j(y) = u = c_v^i(x).
- **A trace-faithful merge exists ⇔ j is not reachable from i.**
  - (⇒) S is closed under the edges, so it contains everything reachable from i, and hence j would be in S.
  - (⇐) Take S = closure of {i}. Then φ*_v(u) is well defined: for u ∈ D_v only one side uses u. Induction in topological order shows that the merged circuit follows the trace of σ(x) at every x. Every chosen trace outputs g(x). ∎
- *Precisions.*
  - (1) The edge needs u ∈ D_v. For u ∉ D_v the two gate types agree and there is no conflict.
  - (2) The owner's orientation (x → y iff c_v^i(x) = c_v^j(y), "no path j ⇝ i") is the reverse of this one. The two statements are equivalent.
- Lemma 256.11 is the case k = 1 (then c^i = c^j = c). There, c(i) ∈ D automatically, because C_i(i) ≠ C_j(i).

**Compression (PROVED).**
- Nodes: conflict types (v, u) with u ∈ D_v, plus i and j.
- Edge (v, u) → (w, z) iff ∃x: c_v^i(x) = u ∧ c_w^j(x) = z.
- Reachability is preserved: within one type, every x with c_v^j(x) = u reaches every x′ with c_v^i(x′) = u in one step. So the type is a complete bipartite hub.
- |V| ≤ 4k + 2, |E| ≤ 16k² + 8k. Exact and decision-preserving (Q4).

**Corollary 256.14 (unconditional).** For any two neighbour circuits of g_i and g_j with ≤ r gates and the same wiring: j is reachable from i in K. This generalizes Cor 256.12. Not found in the corpus (grep for conflict graph and merge, 2026-12-01).

**Two points that do not hold as stated.**
- **(a) "k ≥ ⌈(d_K − 1)/4⌉" carries no information.** In any graph with ≤ 4k + 2 vertices a shortest path has ≤ 4k + 1 edges. The inequality holds for every pair of circuits, whether or not CC(g) > r. The content of Cor 256.14 is the **existence** of the path, not its length.
- **(b) "P = NP enters through the construction of K" does not hold.** Each edge question ∃x ∈ {0,1}^m is decided by brute force in time O(2^m · r). So K costs O(k² · M · r) deterministically, polynomial in the explicit size, without SAT. The SAT route O(k² (r log r)^a) is not cheaper: r log r ≈ M. And by §10 3′ the construction of K is a correct computation. It shows that a path exists; it cannot create a small circuit.

- **Usable content.**
  - Cor 256.14 is a structural invariant of all near-threshold neighbour circuits with shared wiring. Every such pair carries a conflict path i ⇝ j through at most 4k gate types.
  - Merges that are **not** trace-faithful (the merged circuit follows neither trace at some x) are not covered. They remain the open part of "two neighbours give a circuit of g".
- **P ≠ NP is NOT established.**

COMBINATIONS (§13):
- 256.14 × §12 (A(Φ₃)): the specialized circuits of g_i and g_j obtained from A share A's wiring and differ only in the constants of the instance. Test whether the instance constants that encode "clear position i" and "clear position j" change gate types only along a path in K. If the conflict path must pass through gates that depend only on instance constants, T174 contracts it. That would be a merge contradicting 256.14, so the place where this fails locates where A must carry x-dependence.
- 256.14 × non-trace-faithful merges: allow at each x the trace of i up to gate v and of j afterwards (trace switching). Characterize the switching merges by a 2-SAT instance on (x, cut position). Its unsatisfiability for all near-threshold pairs is again unconditional (CC(g) > r). Its smallest unsatisfiable cores are the next structural invariant to compute on small n.

## 14. Owner note: causal transfer, neighbour MC, pairwise differences (checked)

μ(f) = multiplicative complexity, the minimum number of AND gates over XOR/AND/constants circuits.

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | **Causal transfer.** AND gate j reads only m + j − 1 earlier variables. With ℓ = ⌊log₂h − log₂log₂h⌋: CC ≤ (1+o(1))·h²/log₂h. | Form costs: 2·Σ_j(⌈(m+j−1)/ℓ⌉ + 1) ≈ h²/ℓ. Block tables: ⌈(m+h)/ℓ⌉·2^ℓ ≈ (h/ℓ)(h/log h) = o(h²/ℓ). Causality: a subset sum is formed when its last variable is available. ℓ = log h·(1 − o(1)) gives (1+o(1))·h²/log₂h. | PROVED (owner); replaces §12 item 2 asymptotically |
| 1′ | μ(g) ≥ (1/√2 − o(1))·2^{m/2}. | From CC(g) > q ≈ 2^m/(m+1) and 1: h²/log₂h ≳ 2^m/m with log₂h ≈ m/2. Replaces §12 3′ (factor 1/3). | PROVED |
| 2 | \|μ(g) − μ(g_i)\| ≤ m − 1. | δ_i is the AND of m literals (m − 1 ANDs); XOR is free. | PROVED |
| 3 | μ(g_i ⊕ g_j) = μ(δ_i ⊕ δ_j) = m − 2 (m ≥ 2). | {i, j} = i + span(i ⊕ j) is an affine line, cut out by m − 1 independent affine equations. Upper bound: product of m − 1 affine forms, m − 2 ANDs. Lower bound: degree m − 1 (codimension), and t ANDs reach degree ≤ t + 1. | PROVED |
| 4 | Contrast: the whole family has exponential μ, pairwise differences have linear μ. | Correct. **But generic.** It holds for every function f with ≥ 2 ones and its one-flip neighbours. It contains no information specific to g or to P = NP. The owner states the same caution: small differences do not by themselves give a small common core. | VERIFIED; carries no g-specific content |

- **Owner's methodological rule (ACCEPTED, recorded).** No further equivalent targets. The open task is to derive a property of the assumed SAT algorithm A that is **not available without P = NP**, and to show that it violates a proved invariant: 1′, 256.12/256.14, or CC(g) > q.
- **Corpus.** The causal block transfer is not found as such. The h²-type relation between MC and size is a known type (FROM MEMORY, NOT REVIEWED).
- **P ≠ NP is NOT established.**

COMBINATIONS (§14), restricted to the owner's rule (only properties of A that need P = NP):
- **A's uniformity × 1′.** The only property of A available solely under P = NP is: one fixed program of constant size |A| decides SAT at every length in time L^a. In A(Φ₃(·)) the same constant-size program runs on three levels, i.e. the circuit is the unrolling of a fixed TM. Test whether unrolling a constant-size TM, after specialization to a fixed template with m free address bits, gives an AND count bounded by a function of (|A|, a, m) **below** the generic count. A tableau-local argument: each step is a constant-size local rule, so the x-dependent nonlinear core is confined to the light cone of the m address bits (cf. T89 light-cone isolation; T89 is CLAIMED with a 2026-11-29 correction, so re-check before use). The quantitative question is the width of that light cone in A's tableau. It must exceed (1/√2)·2^{m/2} AND gates by 1′. If a P = NP-specific bound on it exists, it contradicts 1′.
- **Light cone × T254 §7(ii):** the light-cone bound uses local checkability of the tableau through constant windows, i.e. candidate (ii) for escaping relativization. That is the step where a non-relativizing property would be used essentially.

## 15. Owner note: deviation decomposition of the specialized circuit (checked)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | T89 gives a time **lower** bound S(2vT+1)² ≥ N from information propagation, not an upper bound on the nonlinear core. | Correct (owner read T89 including the 11-29 correction). My §14 light-cone combination used T89 in the wrong direction. It is withdrawn as stated. | ACCEPTED; §14 combination 1 corrected |
| 2 | z_v(x) = z_v(0) ⊕ d_v(x). For AND z_c = z_a z_b: d_c = z_a(0)d_b ⊕ z_b(0)d_a ⊕ d_a d_b. | Expand (z_a(0) ⊕ d_a)(z_b(0) ⊕ d_b) ⊕ z_a(0)z_b(0). This is the discrete Taylor expansion around x = 0. | PROVED (elementary; known type) |
| 3 | No new AND is needed if d_a ≡ 0, d_b ≡ 0, d_a = d_b, or d_a·d_b ≡ 0 with both non-constant. | Correct. Uniform form (added): **all four cases mean the gate's input pair misses at least one of the 4 combinations over x ∈ {0,1}^m.** Any function on ≤ 3 points of F₂² is affine, since 3 points are affinely independent. So such a gate can be replaced by an XOR/NOT gate without changing any wire value. Cases 1–2 are T174 constant propagation, case 3 is T181 tying. Case 4 goes beyond T181 Prop 181.2: there the space is an affine subspace, here the reachable set is arbitrary. | PROVED |
| 3′ | (added) **Corollary 256.15 (unconditional).** Call a gate **full** if its input pair takes all four values over x. Then μ(f) ≤ number of full AND/non-affine gates of any circuit for f. With §14 1′: **every** B₂ circuit for g, in particular every specialized A(Φ₃(·)) for every A, has ≥ (1/√2 − o(1))·2^{m/2} full non-affine gates. | Replace non-full gates one at a time by affine gates. Wire values are unchanged, so later full/non-full status is unchanged. | PROVED |
| 4 | Uniformity and local rules alone do not suffice: a fixed TM can compute very complex functions. The semantic relations between the three SAT levels must be used. | Agreed. Besides uniformity, the P = NP-specific property is **correctness of A on all instances of Φ₁, Φ₂, Φ₃**. A(Φ₂(T)) = 1 ⇔ ∃T′ <_lex T with A(Φ₁(T′)) = 0. That is a constraint linking A's outputs across instance lengths, and it holds only because A is a correct SAT solver. | ACCEPTED |

- **Link to §11/§13.** "Full" is the fibre notion of Lemma 256.11 applied to x ∈ {0,1}^m. Lemma 256.11 needs c(i) ≠ c(j), i.e. a gate whose fibres separate i and j. ~~A non-full gate separates fewer pairs.~~ **WITHDRAWN (owner, §17):** pair separation depends on fibre sizes, not on the number of non-empty fibres. So 256.11/256.14 and 256.15 constrain the same object: the fibre structure of the gates over the address space.
- **Corpus.** Taylor decomposition and "AND on ≤ 3 points is affine" are elementary. The generalisation of T181's forcing/tying/cancellation from affine subspaces to arbitrary reachable sets is not found in this form (T181 §3 re-read l.30–42).
- **P ≠ NP is NOT established.**

COMBINATIONS (§15), within the owner's rule:
- **Correctness of A × 256.15 (precise form).**
  - In A(Φ₃(x)) the inner A-circuits of Φ₁ and Φ₂ are **not gates** of the final circuit. They are Tseitin clauses inside the formula Φ₃(x), i.e. constant input bits of the outer A.
  - x enters only through the encoding of the clause "T(x) = 1": O(m)·poly-log many input bits of the outer A_L (variable indices written in binary).
  - So the specialized circuit is A_L with all inputs fixed except those bits. Every full gate (256.15) lies in their forward cone.
  - Question: does A's correctness on the whole family {Φ₃(x)}, all satisfiable or unsatisfiable according to g(x), constrain how many gates in that cone can be full? 256.15 says ≥ (1/√2 − o(1))·2^{m/2}.
  - A P = NP-specific upper bound would have to come from A's correctness on the family, not from the cone's geometry (item 1).
- **256.15 × 256.11.** A pair (i, j) is separable at a gate only if the gate is full or separates them by a 2- or 3-point fibre. Count, for g's ones, how many pairs a non-full gate can separate. This gives a lower bound on the number of full gates needed to separate all one-pairs that 256.14 forces onto conflict paths.

## 16. Owner note: size accounting of the nested construction; where the route stands (checked)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Level 1: N₁ = Õ(M·q·(m+q)) = Θ̃(2^{3m}/m²). Levels 2/3 multiply exponents by a. The direct bound lies far above the MC budget (1/√2)·2^{m/2}. | Order of magnitude checked: q gates with selector width (m+q), evaluated on M points. | VERIFIED |
| 2 | Fixed mux encoding: K₁ = 2 + M(8·Σ_j 2^{b_j} + 4q + 1) = Θ(2^{3m}/m²). | Σ_j 2^{b_j} = Θ(q²), so K₁ = Θ(M·q²). Consistent. The constant 8 depends on the stated clause scheme, which I have not rederived. | VERIFIED (order); constant as stated |
| 3 | N(m) = 2^{o(m)} is sufficient, not necessary; N(m) ≤ 2^{(1/(2c) − ε)m} would do. | Correct as a sufficient condition for the generic bound μ ≤ N^c. | VERIFIED |
| 3′ | (added) **What such an encoding is.** A map x ↦ Φ(x) with g(x) = SAT(Φ(x)), computed by a circuit of size N′, with \|Φ(x)\| = N. Then CC(g) ≤ N′ + size(A_N). So the generic route needs **g ∈ Σ₃SIZE(2^{δm})** (or NSIZE) with δ < 1/(2c), *unconditionally*. P = NP then turns it into a small deterministic circuit. | The nested Φ₃ is such an encoding with N ≈ 2^{3m}: it must hold the table T of 2^m bits explicitly. A smaller one would have to avoid writing T. | — |
| 3″ | (added) **Logical position.** An unconditional g ∈ Σ₃SIZE(2^{o(m)}) together with CC(g) > q gives Σ₃SIZE(s) ⊄ SIZE(s^{ω(1)}). That implies NP ⊄ P/poly (with NP ⊆ SIZE(n^c), Σ₃ circuits collapse polynomially). So this sufficient condition is **strictly stronger than the target** as far as known, not weaker. It is not excluded. It is recorded so that no one treats it as a reduction. | — | PROVED (the implication); the condition itself OPEN |
| 3‴ | (owner correction 2026-12-01) **Quantifiers.** 3″ uses 2^{o(m)}, which absorbs every fixed collapse exponent c′ from NP ⊆ SIZE(n^c). A fixed bound Σ₃SIZE(2^{δm}) does **not** imply NP ⊄ P/poly: that needs δ·c′ < 1 with c′ unknown. The same holds for 3′. δ < 1/(2c) refers to the exponent c of the assumed A, which is fixed only after the encoding. A contradiction argument therefore needs encodings for **every** δ > 0, i.e. effectively 2^{o(m)}. | VERIFIED; 3′ restated |
| 4 | Return to D_U / T254 with budget B(n) = 2^{o(n²)}. Advantage: the diagonal clock n·2^{n²} absorbs every fixed exponent, since (2^{o(n²)})^c = 2^{o(n²)}. Here the MC budget fixes the exponent at 1/2. | Correct, and the structural difference is exact. In T254 any c(a) is absorbed by o(·); in T256 the threshold 2^{m/2} is rigid. Status there unchanged: diagonal completeness is OPEN (T254 §5–§8). 183.59 excludes explicit traces under P = NP, so only implicit certificates remain. | VERIFIED |

- **Status of T256 as a whole.**
  - Proved and kept: §6 factorization, §7 4a/4b, §8 1′/2, 256.11–256.15, §14 1′ (μ(g) ≥ (1/√2 − o(1))·2^{m/2}).
  - The targeted route through f*/g is not excluded.
  - Its generic-size variant needs 3′, which is stronger than the target (3″).
  - The owner moves the remaining work to T254 / Q4.
- **P ≠ NP is NOT established.**

COMBINATIONS (§16):
- 256.15 × T254 §5(c): the full-gate notion transfers to (Def) blocks of an implicit refutation. A (Def) block whose input pair misses a combination on the reachable configurations is affine. Count the full (Def) blocks an implicit refutation of M_k's run needs, and compare with the budget 2^{o(n²)}. Here the o(·) slack absorbs all constants, which T256 could not.
- 3″ × T254: the D_U route needs only uniform membership D_U ∈ Σ_kTIME(2^{εn²}) (F1), not a circuit statement. That is why it escapes the 3″ strengthening. Keep it as the main line.

## 17. Owner note: pair separation by fibre sizes; control family Ψ_h (checked)

| # | Claim | Check | Status |
|---|---|---|---|
| 1 | Let a gate have w_u ones of g in fibre u (Σw_u = w). It separates exactly D_v = ½(w² − Σ_u w_u²) one-pairs. A full gate need not separate more: with w = 8, (5,1,1,1) gives 18 and (3,3,2,0) gives 21. | Pairs in different fibres. Arithmetic checked. My §15 phrase "a non-full gate separates fewer pairs" is wrong and withdrawn. | PROVED; §15 corrected |
| 2 | **Control family.** For every h: {0,1}^m → {0,1}, let Ψ_h(y) = ⋀_{u: h(u)=0} (y ≠ u). Then SAT(Ψ_h ∧ y = x) = h(x). The family is decided by direct evaluation in time polynomial in its explicit length, **without P = NP**. Fixed template, varying address bits, correctness on the whole family, poly time and a unique satisfying assignment all hold, also for h = g. | Correct. With y fixed, the instance is satisfiable iff no clause excludes x, i.e. h(x) = 1. | PROVED |
| 2′ | **Lemma 256.16 (control test; PROVED).** Any argument that uses only properties which the evaluator for {Ψ_g ∧ y = x} also has cannot yield CC(g) ≤ q. It would apply to an algorithm that exists unconditionally, and CC(g) > q is a theorem. | Generalizes §10 3′. Consequence: the §15 combination "A's correctness on {Φ₃(x)} bounds the full gates" is **refuted as stated**. Correctness on one template family is not P = NP-specific. Every candidate property must fail on the evaluator. | PROVED; §15 combination refuted |
| 3 | What remains P = NP-specific: **universality**. One algorithm, polynomial on **all** instances, including instances that encode its own computation (self-reference). Owner: universal SAT × self-reference × Q4 on D_U (T254), where the n²-clock absorbs exponents (§16 item 4). | Agreed as the remaining candidate. It passes the control test: the evaluator is not universal. Constraint from the record: T254 §5(b) used A's correctness self-referentially and got back the identical obligation (G ⇔ ¬Prov_B(G)). The combination must use universality at a point where §5(b)'s decomposition does not apply, e.g. on instances that are **not** the format's own diagonal. | OPEN |

- **Corpus.** The pair-count formula is elementary. The control family Ψ_h and Lemma 256.16 are not found in this form; they are related in spirit to the "natural property" and relativization filters (T254 §7).
- **P ≠ NP is NOT established.**

COMBINATIONS (§17):
- 256.16 as a standing filter: before any new mission on T254/Q4, test the proposed P = NP property against the evaluator for Ψ_{D_U-slice}, i.e. the truth table of D_U at one length, written as a Ψ_h family. If the evaluator also has the property, the property is discarded **as a source of the contradiction**, not as mathematics.
- Universality × T254 §5(b): §5(b) applied A to the format's own predicate ∃(C,R)∀V. Use A instead on instances outside that predicate: Φ asks whether a different format V′ has a short certificate on x_{k,n}. Universality guarantees A answers those too. Test whether a chain V → V′ → V″ of formats, each decided by A on the next, avoids the fixed point G ⇔ ¬Prov_B(G) while staying within B = 2^{o(n²)}.
