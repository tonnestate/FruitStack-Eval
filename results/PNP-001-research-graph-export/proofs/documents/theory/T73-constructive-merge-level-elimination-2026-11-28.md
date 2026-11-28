# T73 — Constructive merge-level elimination (owner order 2026-11-28; continues Q-e6509d0ab9)

Tags: [U] proved on paper here, [V] checked by script in `verify-T73/`, [?] open, [R] literature. Scripts: `direct_block.py`, `register.py`, `architecture.py`. Source read: `literature/sources/mmw19/paper.txt`, Lemma 3.1 (MMW19 = McKay–Murray–Williams). Stock check: no earlier note contains a direct block construction below the merge tree (T26 restates the leaf-per-bit construction; grep of theory/ for multiplexer / bottom layer finds only EGC-001 unrelated MUX remarks).

## 1. Direct block construction [U, V]

**Setting (MMW19 L3.1).** T ∈ {0,1}^N, N = 2^n; s = s(n) ≥ n; ℓ ≥ s²; d = ℓ/(100 s log s). Leaves D^0_j (n-input constant circuits, D^0_j ≡ T(j)); a d-ary tree of Circuit-Min-Merge^A gates G^i_j; G^i_j gets D^{i-1}_{jd..jd+d-1} with the ordered interval pairs and outputs D^i_j (size ≤ s, matching T on [jd^i,(j+1)d^i)) or the failure string; first output bit = success; the final AND of all first bits is 1 iff T has a size-≤s circuit.

**Construction.** Fix k with b = 2^k and 3(b−1) < s (choose b = largest power of two ≤ s/4). For block index j ∈ [0, N/b) let B_j be the n-input circuit: a multiplexer tree on the LOW k bits x_0..x_{k−1} of x, leaves = constants t_0..t_{b−1} := T(jb..jb+b−1); node (sel, lo, hi) = (¬sel∧lo)∨(sel∧hi).

**Lemma 1.1 (exactness, fixed topology) [U, V].** (a) For every x whose position x lies in [jb,(j+1)b): B_j(x) = T(x) (induction on levels: level-ℓ node selects by bit ℓ). (b) The gate list and wiring depend on k only; the table enters only as the b constant leaves. (c) Size 3(b−1) gates, 3b−2 formula leaves (b constants + 2(b−1) selector literals); description length Θ(b log(s+n)) ≤ 100 s log s for b ≤ s/4. (d) No search, no canonical choice, no minimization: description bits are constants (wiring) or single table bits. [V] exhaustive: all 2^b tables × all block indices × all positions for (k,n) = (1,3),(2,4),(3,5),(4,5) (b ≤ 16, 131 072 (block,table) pairs), topology string identical across tables.

**Prop 1.2 (MMW induction survives) [U].** Replace the leaves by the N/b circuits B_j and run the d-ary tree over them (arity ≤ d at the last level of each layer, i.e. a gate with fewer children = the same gate with dummy children and empty interval pairs; roundoff: pad N/b to d'^h with empty intervals).
- Base: B_j has size ≤ s and matches T on its interval (Lemma 1.1). The MMW induction hypothesis "each input circuit has size ≤ s and matches T on its assigned interval" holds verbatim.
- Step (unchanged text of MMW): D^i_j matches each child on the child's interval, hence T.
- Completeness (T has a circuit C of size ≤ s ⇒ every gate succeeds): C matches T everywhere, hence matches every input circuit on its interval; the merge exists. This uses only "the inputs match T on their intervals", **not** which circuit a lower gate returned — so no canonical output is needed anywhere (non-canonical candidate selection is admissible, §3).
- Soundness (all remaining first bits 1 ⇒ T has a size-≤s circuit): root output matches T on all N bits. Unchanged.
- The removed gates are exactly those whose interval length is ≤ b; every one of them succeeds on every T (the mux is a witness), so their first bits are the constant 1 and dropping them from the final AND changes nothing. Elimination is exact, not a heuristic.

**Remaining depth with rounding.** Layers over N/b = 2^{n−k} leaves: h = ⌈log_d(N/b)⌉ (d ≤ d_max = ℓ/(100 s log s)); to avoid padding choose d' = 2^{⌈(n−k)/h⌉} ≤ d_max, ℓ' = 100 d' s log s so that d'^h = N/b exactly. Success bits: the final AND ranges over the remaining gates only; the leaf layer contributes none.

## 2. Accounting [U for the identity, V numerics, hypothesis explicit]

Model: merge function of cost F(ℓ') (De Morgan leaves for one output bit), unfolded tree costs F^h per top bit; total Σ_i (N/(b d'^i)) F^{i−1}F_1 ≈ F^h when F > d'. **No assumption that F is small: F(ℓ) = ℓ^a is a parameter, a hypothesis not a property of H.**

**Prop 2.1 [U].** With F = ℓ^a, d'^h = N/b: F^h = (100 s log s)^{ah}·(N/b)^a. The old tree (b = 1): (100 s log s)^{ah₀}·N^a. At equal h the direct blocks save exactly the factor b^a (≈ (s/4)^a); if h < h₀ they additionally save (100 s log s)^{a(h₀−h)}.
**Reading [V, `architecture.py`].** In the exponent of N for s = N^ε the gain is ≈ aε at equal h (more only if h drops) — e.g. (n=200, ε=0.1, c=6, a=2): 2.939 → 2.759; (n=400, ε=0.05, c=6, a=2): 2.774 → 2.699; gain 0 when rounding keeps h and d' unchanged (e.g. n=200, ε=0.05, c=3). Levels drop by 1–2 only when ℓ ≈ s² (c = 2), where the absolute exponent (≈ 8–9) is far outside the CJW budget. For s = poly(n) the gain is a factor poly(n) = polylog N. **Conclusion: the elimination is real and exact, but it shifts the exponent of the unfolding criterion by O(aε); the threshold of Prop 7.2 (merge must be ≈ quadratic in ℓ) is unchanged as ε→0.**
**Partial evaluation [U].** The level-1 gate sees d'·b free table bits (wiring bits are constants); restriction never increases De Morgan size, so F_1 ≤ F(ℓ'). The restricted function is exactly "∃ circuit of size ≤ s agreeing with T on aligned windows of length d'b" = Window-MCSP on d'b ≈ ℓ'/(400 log s) bits: the same problem on a shorter input, not a simpler one. For a power law the extra gain is ≤ (400 log s)^a (polylog), not credited above.

## 3. Root simplification, selection, verification [U for the definitions, ? for sizes]

Decision-MCSP needs only the first bit of each gate; the root's remaining ℓ−1 output bits (candidate description) are never read. In per-bit counting (F per output bit) this changes nothing by itself; it only lets the **root** use F_dec(ℓ) = formula size of the decision "∃ matching circuit" instead of a candidate-producing function. Gain = F_m/F_dec ≥ 1, value unknown [?] (search ≤ decision·length holds for circuits, not for formula size).
**Non-canonical selection [U].** Correctness (Prop 1.2) needs only that a non-root gate outputs *some* valid matching circuit when one exists. So F_sel(ℓ) := min over all valid selectors, never above the lex-min selector; no claim that F_sel is small [?]. **Independent consistency verification [?]:** a verifier V(D, window) would test "D agrees with the window" (evaluates an s-gate circuit on d'b points); with a verifier the gate becomes ∃-guess+check, costing F(verify) per candidate bit — not analysed, listed as OBL-VERIFY, no claim.

## 4. Structural limit of any direct construction [U, V numerics]

**Prop 4.1 (counting).** There are at most (3(s+n)²)^s size-s circuits, so ≤ 2^{O(s log(s+n))} distinct window patterns are realisable by size-s circuits. For a window of B > C·s log(s+n) bits some pattern is unrealisable; a gate over such a window can fail, i.e. carries decision content. Hence **no table-independent (direct) construction of the success bit exists above B = Θ(s log s)**; mux reaches Θ(s), content-dependent Lupanov-type circuits reach Θ(s log s) but have table-dependent topology (not fixed; a further log-factor only). `architecture.py` prints the ceiling log₂(2·s·log s…) vs mux log₂(s/4).
**Consequence.** Remaining depth ≥ log_d(N/(C s log s)). The levels above the ceiling are the decision problem itself; no direct construction removes them. The gain of §2 is therefore capped at ((C s log s)^a).

## 5. Further merge operations?

T52 / T48 / T72 / weighted XOR / structural composition act on a merge function **that has the corresponding structure** (affine support, Boolean cancellable pairs, reference graph). For the worst-case T the merge function of §1 has no established such structure, and §4 shows its decisional core cannot be constructed directly. **Result: no further complete level elimination established; elimination above the ceiling holds only for promise classes** (T with a compressed algebraic/periodic/affine description) where the window circuit is constructed directly from the description — a restriction of MCSP, not the CJW20 problem [?]. Nothing here uses or implies H giving small merge formulas.

## 6. Proof-register corrections [U, V]

1. **Parity.** Khrapchenko: every De Morgan formula for XOR_n has ≥ n² leaves for all n. Equality holds for n a power of two (recursion L(n) = 2(L(a)+L(b)): 4, 16, 64, …). For general n equality is **not** proved and fails already at n = 3: exhaustive DP over all 256 three-variable truth tables gives min leaves(XOR_3) = **10 > 9** [V]. Balanced/greedy recursion for n = 1..8: 1, 4, 10, 16, 28, 40, 52, 64. Valid statement: n² ≤ L(XOR_n) ≤ min(2n² (Thm 7.1 with unit weights), 4^{⌈log₂ n⌉} (restriction of the next power of two)). Optimality of the greedy class for general n is not claimed.
   **Correction 2026-11-28 (T76 §10) [R,V]:** the weighted-XOR tree optimisation Σ w_i 2^{d_i} with merge rule a,b → 2(a+b) is PRIOR ART (generalised Huffman for exponential cost: Hu–Kleitman–Tamaki 1979; Humblet 1981; Parker 1980 — titles/DOIs verified via Crossref, full texts not read); our proof is a re-derivation, not a new result. The exact parity formula size is n²+k·2^l−k² for n=2^l+k, 0≤k<2^l (attributed to T. Lee, STACS 2007, doi 10.1007/978-3-540-70918-3_13: identifier/title verified, statement NOT read — relayed by the owner); it equals the unit-weight greedy value 4^l+3k·2^l for all 2≤n<3000 [V, verify-T76/degree.py], so the range "n² ≤ L ≤ …" above is superseded by the exact value (values 1,4,10,16,28,40,52,64 for n=1..8).

2. **Prop 7.2 of T72.** N^{log_d F_m} is the leaf count of **one specific construction (unfolding the d-ary merge tree gate by gate)**: a *sufficient* bound for MCSP formula size, not a necessary condition and not an "iff" for CJW20 — other formulas need not unfold gate by gate; additionally roundoff (⌈·⌉ in h and d), padding, the success-bit AND and arity < d must be counted (§1, §2). The sentence "met iff a ≤ …" is withdrawn; it holds only as "this unfolding meets the budget iff …".
3. **T07.** Graph row `T07-LEMMA`: "L(C) ≤ 2^r(2S+1) for every De Morgan circuit with r gates of fan-out > 1" (ASSESSOR_UNVALIDATED). With r = number of shared gates the **unfolding-level** statement is false [V]: C = AND_j(z ∨ y_j), z a tree cone of m leaves, f = m uses: r = 1, S = 3m−2, unfolded leaves f·m+f = m²+m exceeds 2(2S+1) for m ≥ 50 (m = 50: 2550 > 594; m = 100: 10100 > 1194). The function there has a small formula (z ∨ ⋀y_j), so this is not a counterexample to a *function-level* L(C), and I could not prove the function-level statement either; **status: unproved as stated, withdrawn from the chain.** Restored correct parameter, the **total excess fan-out** r' = Σ_g max(0, fanout(g)−1) = E−V+1.
   **Lemma 6.1 (path lemma) [U, V].** In a single-source DAG with r' = E−V+1, the number of root→v paths is ≤ 2^{r'} for every v, hence the unfolded formula has ≤ 2^{r'}·(S+1−r') ≤ 2^{r'}(S+1) leaves (fan-in 2, S gates: E = 2S, n_in = S+1−r'). Proof: choose a spanning arborescence A (one incoming edge per non-root node); X = E∖A, |X| = r'. A root→v path is determined by the set of X-edges it uses (their order is forced by topological order of the tails; between consecutive X-edges the path follows A and is unique), so ≤ 2^{|X|} paths. Tight on diamond chains. [V] 4000 random DAGs + diamond chain (`register.py`).
4. **Greedy weighted XOR tree (analytic).** Cost of a full binary tree with leaf weights w_i at depth d_i: C = Σ w_i 2^{d_i} (leaf copied 2^{d} times; De Morgan XOR duplicates both operands). *Claim: merging the two smallest a ≤ b into one leaf of weight 2(a+b) and recursing is optimal.* (i) In an optimal tree a deepest leaf has a leaf sibling (full tree). (ii) **Exchange:** if leaf u (weight w_u at depth D, deepest) and leaf v (weight w_v at depth d' ≤ D) with w_v ≤ w_u… swap: change = (w_v − w_u)(2^D − 2^{d'}) ≤ 0 when the lighter leaf goes deeper; so the two smallest weights may be placed as the deepest sibling pair (move a into the deepest slot, then b into its sibling) without raising C. (iii) **Contraction:** siblings a,b at depth D contribute (a+b)2^D = 2(a+b)·2^{D−1}: replacing them by a leaf of weight 2(a+b) at depth D−1 leaves C unchanged, a bijection between optimal trees with a,b deepest siblings and trees on the contracted multiset. Induction on the number of leaves. ∎ [V] equals exhaustive optimum on 600 random weight vectors (k ≤ 8).

## 7. Explicit revised architecture and CJW20

Φ_s(T) = ⋀_{i=1}^{h} ⋀_{j=1}^{N/(b d'^i)} first(G^i_j), leaves of layer 0 = mux blocks B_j (table bits only), unfolded size S_new = Σ_{i=1}^{h} (N/(b d'^i))·F_1·F^{i−1}, with h = ⌈log_{d_max}(N/b)⌉, d'^h = N/b, F = F(100 d' s log s). Relative to the unblocked tree it is smaller by b^a at equal h (§2). **Applicability to CJW20 gap/decision MCSP:** requires F(ℓ) ≈ ℓ^{2+β−o(1)}·(1+o(1))-type bound for the merge function (Prop 7.2 criterion, now with N/b). Not established; the Håstad–Tal sub-cube observation of T72 §7 (an Andreev-type function of formula size ℓ^{3−o(1)} embedded in the merge) is untouched [?]. Relativizing: both Lemma 1.1 and the induction relativize; the barrier remains.

## 8. Status

| Item | Status |
|---|---|
| Direct mux block, exactness, fixed topology | [U,V] |
| Bottom merge levels (interval ≤ b) removable exactly; their success bits ≡ 1 | [U] |
| Gain: factor b^a at equal h, O(aε) in exponent of N | [U,V numerics]; does not move the CJW threshold |
| Limit B = Θ(s log s) for any direct success-bit construction | [U] counting |
| Further merge levels removable | none established; promise classes only |
| Root = pure feasibility, non-canonical selection, verifier | definitions [U]; sizes [?] |
| Parity n² only a lower bound; XOR_3 = 10 | [V] |
| T07 old form withdrawn (unfolding false, function-level unproved); r' path lemma | [U,V] |
| Greedy weighted XOR tree analytic proof | [U,V] |
| Merge formula small enough for CJW20 | [?] open; no assumption made |
