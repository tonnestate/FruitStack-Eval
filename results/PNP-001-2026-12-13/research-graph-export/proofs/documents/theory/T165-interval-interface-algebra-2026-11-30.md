# T165 - The interval interface algebra (owner) and the interface-count law for hierarchy-hard computations (Opus 5.5, 2026-11-30)

Origin:
- §1–§5 of the owner's message of 2026-11-30 are the **owner's own analytic derivation**: interval interfaces (P_I, R_I, W_I, h^±), exact composition, the F_2 form, associativity, and the closed parity evolution.
- Verification, corrections and §3–§5 below: Claude (Opus 5.5). NOT independently reviewed. No experiments.
- No claim that P != NP is proved.

## 0. Corrections to T163 (owner review, accepted)
- **T163 §4** "the WRFC must carry the full dependency of the halt bit on all steps": WITHDRAWN as overstated.
  - T162 Thm 162.4 only requires the dependency to be **covered** (the relevant gates in U, or linked by relations). It does not require it to be **represented step by step**. Shared algebraic laws may cover many steps at once.
  - The owner's closed parity evolution (§2) is a counterexample to the stronger reading.
- **T163 Cor 163.3 (iv)** "missing factor τ2^{1/(2j)}": this is the cost of the **checkpoint construction**, not a lower bound for alternative constructions. The text already said "gap to known constructions"; the sentence "closing the diagonal route means removing exactly this factor" is to be read relative to that construction only.

## 1. Verification of the interface algebra (owner)
- **Interface of I = [a,b):** I(I) = (h_I^-, h_I^+, P_I, R_I, W_I), with R_I (first read) and W_I (last write) defined on P_I.
- **Composition:** I(I∘J) is given by the owner's case formulas.
  - It is admissible iff h_I^+ = h_J^- and W_I = R_J on P_I ∩ P_J.
  - Correct: a position read in J that I visited holds I's last write; otherwise it holds its pre-I content, which is the composite's first read.
- **F_2 form (binary symbols, zero-extended):**
  - v_{IJ} = v_I + v_J + v_I v_J (OR);
  - R_{IJ} = R_I + (1+v_I) R_J;
  - W_{IJ} = W_J + (1+v_J) W_I;
  - compatibility v_I v_J (W_I + R_J) = 0.
  - All correct, by checking the four cases of (v_I(p), v_J(p)).
- **Associativity:** both bracketings give R_I + (1+v_I)R_J + (1+v_I)(1+v_J)R_K and W_K + (1+v_K)W_J + (1+v_K)(1+v_J)W_I.
  - Correct. Interfaces with a zero element for incompatibility form a **monoid**, the monoid of partial tape transformations with read/write footprints.
- **Parity evolution:** a_t = a_0 + (t mod 2); Σ_{t<L} a_t = (L mod 2) a_0 + (⌊L/2⌋ mod 2). Correct.
  - This is an affine single-cell map of period 4, so its jump maps Δ^{2^k} are closed (constant size).
- **Prior art (cited from memory, not re-read):** interval summaries of this kind are the crossing-sequence / transfer-function view of one-tape computations (Hennie; Hartmanis). Composition of summaries is the time-only form of Gosper's Hashlife. The F_2 form and its use here are the owner's.

## 2. Interface-count law (PROVED)
- Fix a one-tape machine M for D, with T′ = 2^m.
- For a level k, the level-k intervals are [j 2^k, (j+1) 2^k).
- K_k(x) = number of distinct occurring level-k interfaces, taken relative to the start head position (translation-normalised).
- s_k(x) = max |P_I| over level-k intervals, so s_k ≤ min(2^k + 1, space used).

**Theorem 165.1 (memoised interface evaluation).**
- Statement: Time(deciding x) ≤ poly(n, m) · Σ_{k ≤ m} (2 K_{k+1}(x) + 1) · s_k(x).
- Proof.
  - Keep the tape as a hash-consed balanced tree (O(m) per read/write).
  - For each level k keep a trie T_k of known interfaces, keyed by (start state, then the sequence of first-read symbols). A node determines the next relative position to read, because M is deterministic.
  - Eval(k, config):
    - Walk T_k, reading the current tape at the positions the trie asks for (≤ s_k reads).
    - On a hit, apply the interface: write W on P, set h^+ (≤ s_k writes).
    - On a miss, call Eval(k−1) twice, compose (owner §1), and insert the result into T_k.
  - Misses at level k are at most K_k. Lookups at level k are at most 2·(misses at level k+1) + 1. Each lookup or apply costs O(s_k · m).
  - Correctness follows from the composition law: a level-k interval's behaviour is determined by its start state and the first-read contents.

**Corollary 165.2 (hierarchy-hard D).**
- Statement: let D ∉ DTIME(2^{n²}). Then for a fixed ε > 0 and infinitely many n, some **accepted** x of length n has Σ_k K_k(x) s_k(x) ≥ 2^{εn²}.
- Proof: otherwise clock Thm 165.1 at 2^{n²/2 + O(log n)}, reject on timeout, and hard-wire finitely many exceptions. That decides D in DTIME(2^{n²}). This is the same argument as T159 Thm 159.1.
- **Meaning:** for every hierarchy-hard computation, the owner's interval interfaces are either **many** (K_k large) or **large** (s_k large, i.e. space ≥ 2^{εn²}/poly).
  - Compression of the interface tree by **identification** (sharing equal interfaces) is therefore excluded as soon as both counts and sizes are 2^{O(n)}.
  - This is the time-only counterpart of T158. **This answers the T163 entry "coupling law for arbitrary tableaux" for the identification case.**

## 3. Interfaces as jump maps (PROVED; connection to existing results)
- The interface of [t, t+2^k) is the restriction of the jump map Δ^{2^k} (T155 Prop D1) to the configuration that actually occurs, read through its footprint.
- The owner's recursion B_{k+1,j} = B_{k,2j} ∘ B_{k,2j+1} is jump-map squaring along the actual run. Two closure regimes:
  - **(a) Algebraically closed jumps** (affine/bounded degree, as in the parity example; automatic tableaux): uniform squaring without minimisation gives D ∈ E (T155 D1, T157 Prop 157.6). This is impossible for hierarchy-hard D.
  - **(b) Equal-interface sharing:** Cor 165.2 excludes it below 2^{εn²}.
- **Remaining case (c): shared algebraic generators for distinct interfaces** (owner §5, "the decisive next step").
  - By T159 Thm 159.3, a representation of all level-k interfaces by generators and parameters, with the parameter map charged, is a circuit for the map (k, j) ↦ I(B_{k,j}). With single-valued witnesses it is exactly OBL-155 in interface coordinates.
  - It is not excluded by Thm 165.1. The memoised evaluation needs equal interfaces, and generator sharing gives no lookup key.
  - Exactly as for event circuits (T164 Thm 164.4), no 2^{εn²}-time procedure can **produce** such generators for D: evaluating the top interface decides x. Existence would have to be non-constructive.

## 4. What the parity calculation establishes
- It disproves the inference "dependence on all steps ⇒ representation of all steps". The T163 sentence is withdrawn (§0).
- It is regime (a): a closed affine jump family. Such closure provably cannot occur for the whole computation of a hierarchy-hard D. It can occur for sub-computations, e.g. counters and parity accumulators in D's bookkeeping, which T163 Lemma 163.1 already eliminates.

## 5. Status
- Owner derivations (interface algebra, F_2 form, associativity, parity closed form): VERIFIED by Claude (paper check).
- T163 corrections §0: applied.
- Thm 165.1, Cor 165.2, §3 (a)(b) and the non-constructivity of (c): PROVED.
- **OBL-165 (OPEN; OBL-155 in interface form).**
  - Statement: some hierarchy-hard D has, for every accepted x, a representation of size 2^{O(n)} of its interface tree by shared generators (regime c) with single-valued certified access.
  - It is necessarily non-constructive, with K_k s_k ≥ 2^{εn²} at some level.
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-interface-algebra+Hashlife(time-only) -> RESULT (Thm 165.1, Cor 165.2); owner-interface-algebra+T155-D1 -> RESULT (interfaces = restricted jump maps; regime a gives E); owner-interface-algebra+T159-Thm159.3 -> RESULT (regime c = OBL-155 in interface coordinates); owner-parity+T162-Thm162.4 -> RESULT (T163 §4 overclaim withdrawn)

## Addendum 2026-11-30 (owner question: cost of the partial-key search in Thm 165.1)
**Lemma 165.3 (the trie needs no partial-key search; PROVED).**
- Statement: fix the level k and the start state q. Then all interfaces in T_k that agree on the first j first-read symbols have the **same** (j+1)-th first-read relative position, or all end before it.
- Proof:
  - M is deterministic. From (q, relative head 0), its run up to the moment it first touches an unvisited cell depends only on the symbols already first-read. Visited cells hold M's own writes, which are determined by the same data.
  - So the next new position, or the end of the interval, is a function of the path.
- Consequence:
  - Every trie node stores one position. A lookup reads at most s_k cells and makes no comparison against several candidate key sets. The bound of Thm 165.1 stands as stated.
  - The owner's fallback (linear search over all stored interfaces, time polynomial in their total explicit size) also suffices for Cor 165.2.
