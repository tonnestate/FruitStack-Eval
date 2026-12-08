# T154 — Final closure attempt: non-relativizing temporal transfer (Opus 5.5, 2026-11-30)

Register check: the ID T154 was free.

**Status.** B, T127.B(b), (40a) and P ≠ NP remain **OPEN**. No proof of P ≠ NP and no claim of one.
- New and **PROVED:** Thm 8, Prop 11, Prop 13, Prop 14, the method bound in §3, and the check of the no-skip theorem (§5).
- **[cited]** marks statements taken from the literature and not re-proved here.

**Adopted without re-examination:**
- Everything in T153.
- The owner identities (chat derivations, order §11), as bookkeeping identities:
  - For fixed membership spaces Z_i: R = Σ dim Z_i, Φ = R_max − R, hence R + Φ = R_max.
  - For a DAG with full reuse of identical subcomputations: G = Σ_v μ_v c_v, W = Σ_v c_v, C = G/W, T = W + H; for W > 0, (T − H)C = G.
  - Neither is a complexity lower bound.

**Primary source read in full (this session):** Murray–Williams CCC17, pdftotext.
- Def 1, Lemma 4 with proof (pp. 8:11–8:13).
- Thm 2 with proof (8:13–8:14).
- Def 13 and Thm 14 with proof sketch (8:10–8:11).
- Appendix A, Thm 19 (8:19–8:20).

MMW STOC19 and Williams TR12-059 were used as in T153; TR12-059 is downloaded but only its abstract statements are used.

## 1. Structure of the Murray–Williams proof (from the text)
Theorem 2 has three ingredients:
1. **Completeness (Thm 14).** Every L ∈ TIME[n^{1+ε}] reduces in Õ(n) time to General Circuit n^ε-Composition. The proof goes through the Lipton–Williams size reduction: an oblivious machine via Hennie–Stearns, made block-respecting via Hopcroft–Paul–Valiant with b(n) = O(n). This is the **temporal block decomposition**.
2. **Easiness amplification (Lemma 4).** C_{b+1}(x, c, i) := E(C_b(x, ·), c, i). A circuit for n^{εb} steps of a space-s machine is fed back into the assumed small composition circuit E. After b = k/ε iterations, TISP[n^k, s] ⊆ SIZE[n^{1+o(1)}].
3. **Uniform construction → advice → hierarchy.**
   - The LOGSPACE generator A gives the padded language L_α = {(1^{n^α}, n, i) : bit i of A(1ⁿ)}, which lies in LOGSPACE.
   - By (2), L_α has circuits of size m^{1+o(1)}; these serve as advice of length n^{ε/2+o(1)}.
   - So TIME[n^{1+ε}] ⊆ TIME[n^{1+ε/2+o(1)}]/n^{ε/2+o(1)}, which contradicts the time hierarchy with sublinear advice.

**The non-relativizing step (per the authors, 8:7–8:8):** Lemma 4. The composed circuit only ever processes a configuration of size s(n) = Õ(n) ("no room … to write down long oracle queries").
- Appendix A, Thm 19: for every fixed k there is an oracle B with TIME(n^k)^B ⊆ LOGSPACE^B-uniform O(n)-size B-circuits. Theorem 2 fails relative to B.
- The oracle uses the fixed exponent k ("relies on having a fixed polynomial upper bound").

**Fixed exponent (two reasons, both in the text):**
- (a) The number of iterations b = k/ε is constant. For unbounded b the size n^{(1+1/f)^{d^b}} grows without bound.
- (b) A uniform lower bound for a problem in TIME[t] is necessarily ≤ Õ(t), by its own simulation.

## 2. Transferring the three MW ingredients to B
**Thm 8 (completeness ingredient alone gives P ≠ NP; PROVED).**
- Let X ∈ FP^{Σ₃P}. If X is hard under poly-time reductions for DTIME(t) with time-constructible t = n^{ω(1)}, then P ≠ NP.
- Proof (corrected 2026-11-30 after the CherryMe iteration-18 objection): P = NP ⇒ Σ₃P = P ⇒ X ∈ FP ⇒ DTIME(t) ⊆ P. But for time-constructible t = n^{ω(1)} there is a language in DTIME(t) \ P: diagonalize against the clocked machines M_i with bound n^i, all of which run within t for large n. Contradiction. (The earlier wording 'P ⊆ DTIME(n^c)' was wrong; P is in no fixed DTIME(n^c).) Hypothesis made explicit: hardness means poly-time Turing reductions from every L ∈ DTIME(t).
- MMW's update problem Circuit-Min-Merge lies in FP^{Σ₃P}_∥ (MMW §4). So the analogue of ingredient (1) for the update step is itself at least P ≠ NP.
- **Applicability:** ingredient (1) can only be transferred to the N-step composition (the whole streaming run), not to the single update.

**Ingredient (2) for ¬B (proved part plus classification).**
- Easiness amplification needs a **nonuniform existence premise**: "composition has circuits of size n^{1+o(1)}".
- ¬B is a **search** premise: the algorithm A finds a circuit only for truth tables that have one. Proved: A creates no existence.
- **Corrected 2026-11-30 (manuscript v0.3 §7.6, Prop 7.5):** the multiplicative bound "≥ 2ⁿ·T_L(n)" is INVALID (counterexample L_H: joint table in O(T_H + 2ⁿ)). Valid bounds: max(Ω(2ⁿ), T_single(n) − O(n·2ⁿ)) ≤ T_table(n) ≤ O(2ⁿ(T_single(n)+n)). The lower bound holds because any uniform table producer yields a single-input decider by reading off position x.
- So for L ∉ E no uniform producer of the complete n-variable slices runs in 2^{O(n)}. Using A on such tables cannot place L in E, and the conclusion "no gain" remains valid with the corrected bound. Using a larger clock as free precomputation is excluded (order §5).
- The known unconditional nonuniform consequences of ¬B are **hardness** statements, not easiness: a natural property useful against SIZE(n²), hence learning and circuit lower bounds [cited: Razborov–Rudich; Carmosino–Impagliazzo–Kabanets–Kolokolova 2016]. They cannot serve as the amplification premise.

**Ingredient (3)** (padded generator language → advice) needs the circuits from (2) and therefore fails at the same point.

**Result:** the MW scheme does not carry over to B. Its non-relativizing core (iterated composition over small configurations) fits the streaming model formally (small state S = poly(n)), but it needs an easiness premise that ¬B does not supply.

## 3. EXPTIME route (order §4)
- Take L ∈ DTIME(2^{n²}) \ E (by the time hierarchy, T153 H2). By padding, P = NP ⇒ Σ_k E = E for every constant k, and E = NE, EXP = NEXP.
- A contradiction needs L ∈ Σ_k E, i.e. Σ_k E ≠ E. By Book 1974 [cited, T124] this is equivalent to a tally set in Σ_k P \ P: OBL-3C (T124). It implies P ≠ NP, is strictly the stronger target, and fails relative to TQBF.

**Method bound (alternation trading; PROVED for the parameters).**
- Use TISP(t, s) ⊆ Σ_{2k}TIME(O(k·s·t^{1/k})) [cited: Savitch-type, Kannan/Fortnow].
- Assume P = NP with SAT ∈ DTIME(n^c), and the most favourable compounding Σ_{2k}TIME(T) ⊆ DTIME(T^{c^{2k}}). Then TISP(2^{n²}, 2^{O(n)}) ⊆ DTIME(2^{(c^{2k}/k)·n²·(1+o(1))}).
- A contradiction with the hierarchy needs c^{2k}/k < 1, i.e. c < k^{1/(2k)}. Since max_k k^{1/(2k)} = 3^{1/6} ≈ 1.201 (at k = 3), the method excludes at most SAT ∈ DTIME(n^{1.2}) (with small space).
- It never excludes P = NP with an arbitrary exponent c ≥ 1.21. This is the exact form of the **fixed-exponent barrier** for this route.
- The literature value 2cos(π/7) [cited: Williams; Buss–Williams] comes from finer bookkeeping and is also known to be a limit of this method [cited].
- Moreover L must lie in TISP with small space; a general L ∈ DTIME(2^{n²}) \ E need not.

## 4. Reduction routes from search-MCSP to a hierarchy (complete case analysis)
**Prop 11 (PROVED).**
- The decision variant of search-MCSP[n²] on N = 2ⁿ bits lies in Σ₅TIME(N·polylog N).
- Proof: guess all oracle answers of MMW Algorithm 1 (Õ(s²) per update). Universally verify each "yes" answer via Σ₃ and each "no" answer via Π₃, each of length Õ(s) = polylog N.

**Prop 13 (short tables; PROVED).**
- search-MCSP[(log N)²] can be solved by brute force in time N·2^{O(log² N·log log N)}.
- So a poly-time reduction from L to search-MCSP[(log N)²] with N = poly(|x|) gives L ∈ DTIME(2^{polylog}).
- For L = SAT: NP ⊆ QP. A hardness route in this regime therefore needs a **major upper bound** on NP and is excluded as a proof of B in the sense of order §12.

**Prop 14 (long, generated tables; PROVED).** Let the reduction map x to a table T_x of length 2^{n}, n = poly(|x|).
- **(a) Succinct:** bit i = G(x, i), poly-time.
  - Then L ≤ SuccSearchMCSP ∈ FP^{Σ₂P}.
  - A contradiction with a hierarchy needs a hierarchy-hard language inside P^{Σ₂}: again of OBL-3C type, stronger than P ≠ NP, and false relative to TQBF.
- **(b) Generated in one pass by a poly-space machine:** then L ∈ PSPACE.
  - A contradiction needs L_h ∈ TISP(2ⁿ·n^{ω(1)}, poly) \ TISP(2ⁿ·poly, poly), reduced with **exponent-preserving** table length 2^{n+O(log n)}.
  - By MMW (Thm 1.2) this gives unconditionally L_h ∈ one-pass TISP^{Σ₃[poly(n)]}(2ⁿ·poly(n), poly(n)): deterministic small-space time 2ⁿ·n^{ω(1)} would be sped up to 2ⁿ·poly by Σ₃ queries of length poly(n).
  - This is a strong **upper bound** (time speedup by short alternations). By §3 (TISP ⊆ Σ_{2k}TIME(t^{1/k}·s)) it would need ω(1) alternations for t^{1/k} ≤ poly. It is not provable with constant alternations, and its truth is unknown.
- **(c)** Every other generation type uses at least the generation cost N (accounting lemma), or is skippable, which requires P = NP (T153 Thm 4).

So **every reduction route to a time hierarchy** needs one of:
- an upper bound NP ⊆ QP (13);
- OBL-3C, Σ_k E ≠ E (14a);
- a speedup of deterministic small-space time by short Σ₃ queries (14b).

The first and third are major upper bounds (not believed or unknown); the second is stronger than P ≠ NP and must not relativize (T124).

**Locality check:** MMW Thm 1.2 is unconditional with short Σ₃ queries. Every lower bound that also holds against one-pass machines with Σ₃ queries of length polylog N is **false** for search-MCSP[n²].
- In particular, a combination of route 13 with the SAT time–space lower bound [cited: Fortnow–Lipton–van Melkebeek–Viglas; Williams] would only give B if that lower bound does **not** extend to machines with short Σ₃ oracles.
- Whether it extends was not checked (proof texts not read): **OBL-154b**.

## 5. Check of the no-skip theorem (T153 Thm 4; order §8)
**Exact statement, with quantifiers.**
- For every deterministic algorithm A (any model, any resources) such that, for all n and all T ∈ {0,1}^{2ⁿ}, Out_A(T) is a circuit of size ≤ n² for T if one exists and ⊥ otherwise:
- if there are a polynomial p and a machine that, for every n and every circuit D with n inputs and |D| ≤ n²/2, computes Out_A(tt(D)) in time p(n),
- then SAT ∈ P.

**Compact representation:** Boolean circuits over {AND, OR, NOT}, of description length O(n² log n). Construction cost of the hard instances:
- A CNF ψ with L literal occurrences on m variables has ≤ 3L gates.
- Choose n = max(m, ⌈√(6L)⌉), so that 3L ≤ n²/2; the extra variables are dummies.
- Cost O(L + n).

**Direction ⇒ (proved):**
- If ψ is unsat, tt(ψ) = 0^N, so the inputs are equal and Out is identical.
- If ψ is sat, tt(ψ) ≠ 0^N and both have circuits of size ≤ n², so Out(tt ψ) and Out(0^N) are circuits for different functions and hence different strings.
- Two skip calls decide SAT.

**Direction ⇐ (P = NP ⇒ there is a skippable algorithm with poly space and update; proved):**
- MMW (update Õ(s²) plus Σ₃ queries, poly under P = NP) followed by the lexicographically smallest equivalent circuit of size ≤ s (Σ₂ prefix search; the ∀x ranges over n bits). Its output lexmin(T) depends only on T.
- Skip(D) = lexmin(tt(D)) by the same Σ₂ prefix search. ⊥ iff no circuit of size ≤ s is equivalent to D (Σ₂).

**Meaning of skipping:** computing the output of the τ₁ = 2ⁿ-step computation from a poly(n)-size description of the input. That is the whole C4 question of T153.

**Assessment:**
- The equivalence P ≠ NP ⇔ NonSkip(all correct algorithms) is correct.
- It **replaces P ≠ NP by an equivalent open statement**. Integrating it into the proof search would be circular (order §8).
- PNP-001 contains no statement that proves NonSkip without P ≠ NP.
- It is used only as a test: every candidate proof of B must also prove NonSkip, since B ⇒ P ≠ NP ⇒ NonSkip.

## 6. TQBF and barrier check of all chains in this note

| Chain | Relative to TQBF | Locality | Nonuniformity | Hidden precomputation |
|---|---|---|---|---|
| MW route (§2) | non-relativizing core present (Lemma 4) | — | needs nonuniform easiness from ¬B; not available | — |
| EXPTIME route (§3) | OBL-3C false relative to TQBF | — | — | fixed exponent bound c < 1.201 |
| Reduction routes (§4) | 14a false relative to TQBF | 13 + time–space lower bound only if it does not localize (OBL-154b) | — | 14b needs a speedup upper bound |
| Accounting / precomputation | — | — | — | generation cost ≥ N; a larger clock as precomputation is excluded (T153 §6) |

## 7. Remaining obligations (all immediately available closures checked)
B ⇒ P ≠ NP stays OPEN. A proof of B needs **at least one** of:
- **(I)** a non-relativizing **easiness** consequence of ¬B that is usable as the premise of MW Lemma 4. None is known; all known consequences are hardness statements.
- **(II)** OBL-3C (Σ_k E ≠ E), non-relativizing (T124); stronger than P ≠ NP.
- **(III) OBL-154b:**
  - a time–space lower bound for SAT that does **not** extend to one-pass machines with Σ₃ queries of polylog length,
  - together with a quasi-linear, small-space reduction SAT → search-MCSP[(log N)²].
  - Prop 13 shows that such a reduction implies NP ⊆ QP, so (III) is consistent only if NP ⊆ QP.
- **(IV)** a speedup of deterministic small-space time 2ⁿ·n^{ω(1)} to 2ⁿ·poly via Σ₃ queries of length poly(n) (Prop 14b) — an upper bound.

**Assessment:** (I) is the only route without a major unknown upper bound or a stronger target. It needs an unknown non-relativizing easiness consequence of ¬B and is the smallest remaining obligation.

**No proof of P ≠ NP. No manuscript, because the completion criterion (order §12) is not met.**
