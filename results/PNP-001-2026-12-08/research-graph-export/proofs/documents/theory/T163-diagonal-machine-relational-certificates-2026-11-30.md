# T163 - The concrete diagonal machine under witnessed relational certificates: overhead elimination, universality reduction, and the exact speedup it requires (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), derived personally (owner order 2026-11-30: "Diagonal D + RFC is the target; pick a concrete hierarchy-hard machine; derive the compression itself"). NOT independently reviewed. No experiments. No claim that P != NP is proved.
Base: T155 (target form, B3 checkpoint depth, C1), T156 (C1′ b; §"universal D_U needs DTIME(2^{n²}) ⊆ Σ3E ⊆ ESPACE"), T160 (E_x via TEOSC gadgets), T161 (oblivious clocked design, uniform labels), T162 (RFC soundness and semantics).

## 0. Owner corrections accepted
- **(a) The Skolem obstruction is format-specific** (T162 Thm 162.5 limit).
  - The original target ∃u ∀j ∃v needs no compact Skolem function. The inner ∃v supplies local witnesses, and consistency is forced by u.
  - T162's statement "a third quantifier fails" applies to the *deterministic* LFC/RFC format only. It is not a limit of the three-clock hypothesis.
- **(b) Witnessed relational certificates (WRFC; PROVED form).**
  - A line ℓ is certified by W(u, ℓ, R, w), and the ranks are checked.
  - Single-valuedness [W(u,ℓ,R,w) ∧ W(u,ℓ,R′,w′) ⇒ R = R′] goes into the ∀ block, whose variables (ℓ, R′, w′) then have length 2^{O(n)}.
  - Soundness: induction on rank, using T162 Thm 162.1 per line and the T156 C1′(b) argument for single-valuedness.
  - Form: Σ3 with all blocks of length 2^{O(n)} and T_R = 2^{O(n)}. After padding to M = 2^n this is still Σ3^P, so the closing contradiction is unaffected.
  - The O(n³) address bound becomes 2^{O(n)} for the ∀ block. This is harmless for padding, as the owner noted.
- **(c) No further certificate formats.** WRFC is the most general format used below, and nothing below depends on format details beyond (b).

## 1. The concrete hierarchy-hard machine
**Definition (sparse diagonaliser D_sp).**
- Inputs of the form w = ⟨i, 1^k⟩, where i is a machine code with |i| ≤ log k; all other inputs are rejected. n = |w|.
- D_sp(w) runs the universal machine U on (M_i, w) for exactly 2^{n²}·n steps, with a clock.
- It accepts iff M_i has not accepted w within that budget.
- Running time 2^{n²+O(log n)} ≤ 2^{n³}.
- **Hardness (PROVED, standard):** D_sp ∉ DTIME(2^{n²}). If M_i decided D_sp in time 2^{n²}, then for large k the simulation finishes on w = ⟨i, 1^k⟩ and D_sp(w) = ¬M_i(w). Overhead per simulated step is poly(log n).

**Exact-One equations of D_sp (T160 §1 compile).**
- U is chosen oblivious and clocked (T161 §2). Its tape holds the regions described below.
- Every cell's update is the TEOSC multiplexer compile of a fixed transition circuit C_U, built from `gadget` (AND/NOR) and complement wires. Its addresses are (t, p, gate) of length O(n²).
- D_sp's tape regions:
  - (R1) input;
  - (R2) code region holding i;
  - (R3) a binary clock counter of n² + O(log n) bits;
  - (R4) the simulation region: M_i's tape symbols, each in a block of b_i = O(|i|) cells, plus the head marker and M_i's state;
  - (R5) a result flag.
- U performs every simulated step by an oblivious sweep, so the time map step ↦ (t-interval) is a uniform formula.

## 2. Overhead elimination (PROVED)
**Lemma 163.1 (all D_sp-specific dependencies are compact).** For every w, there is a labelling of the following gates by a circuit of size poly(n), all satisfying LocalForcing (T161 §1):
- (R1) and (R2) at all times (persisting values);
- (R3) the clock value as a function of t, together with every increment gate, forced from labelled counter bits as in T161 Thm 161.3 (iii);
- U's control state and the head position of the oblivious sweep, as uniform formulas in t (clocked control);
- the copy/multiplexer gates of every non-active cell (head_any = 0 forces AND(head_any, ·) = 0).

Proof: each item is a closed formula in (t, p) of size poly(n). The local forcing checks are those of T161 §2 for oblivious clocked machines.

**Consequence.** After Lemma 163.1, the gates of D_sp that remain unlabelled are exactly the simulation gates in (R4) and (R5). Their values are an encoded copy of M_i's tableau on w.
- The local relations among them are the TEOSC compile of M_i's transition function δ_i applied blockwise. Each simulated step is O(|i|)-local in the encoding.
- **So every WRFC for D_sp on w restricts, by deleting the overhead lines, to a WRFC for the statement "M_i does not accept w within 2^{n²}·n steps" over the encoded tableau of M_i.** Restricted lines remain sound: Thm 162.1 uses only the lines and equations present.
- **Elimination on D_sp therefore reduces exactly to elimination on an arbitrary machine M_i.** D_sp contributes no algebraic structure beyond universality.

## 3. Universality reduction (PROVED)
**Theorem 163.2.**
- Statement: suppose D_sp has, for every accepted w, a WRFC of size 2^{O(n)} (owner §2 format, Σ3). Then every tally language T ∈ DTIME(2^{k²/2}) lies in Σ3TIME(2^{O(k)}). Equivalently, in binary form (Book's tally translation, ℓ = log k):
  - DTIME(2^{4^ℓ/2}) ⊆ Σ3TIME(2^{O(2^ℓ)}).
- Proof.
  - Let M decide the complement of T in time 2^{k²/2}. Let M_i ignore the prefix i and run M on 1^k, with i fixed.
  - For large k: n = k + O(log k), and 2^{k²/2} ≤ 2^{n²}·n, so the budget suffices.
  - Then 1^k ∈ T ⇔ M_i rejects w ⇔ D_sp accepts w ⇔ (by assumption and WRFC soundness) ∃u ∀(ℓ, R′, w′) ∃v R. The verifier works on w, which is computable from 1^k in time poly(k), in time 2^{O(n)} = 2^{O(k)}.
  - The binary form follows by the standard tally/binary correspondence: length k ↔ length log k.
- Only the ⇒ direction is claimed. A Σ3 witness for M_i's rejection is not by itself a WRFC over D_sp's own gate graph.

**Corollary 163.3 (what the diagonal route requires; PROVED).**
- (i) **Speedup shape.** Deterministic time t must be simulated in Σ3 time 2^{O(√log t)}, i.e. t^{o(1)}, at least on tally inputs.
- (ii) **Space consequence** (refines T156): Σ3TIME(s) ⊆ DSPACE(O(s)), so the tally form needs DTIME(2^{k²/2})_{tally} ⊆ DSPACE(2^{O(k)}).
- (iii) **Self-consistency with the closing argument.**
  - Under P = NP, Σ3TIME(2^{O(k)}) on tally sets equals DTIME(2^{O(k)}).
  - Then (i) contradicts the tally time hierarchy, which is unconditional: there is a tally set in DTIME(2^{k²/2}) \ DTIME(2^{k²/4}).
  - So Thm 163.2's conclusion implies P ≠ NP **by itself**. This is the expected place for the contradiction, not a circularity. It shows the entire burden sits in the hypothesis "D_sp has compact WRFCs".
- (iv) **Exact quantitative gap to known constructions.**
  - The checkpoint certificate (T155 B3) is a WRFC of depth Σ_{2j}. For a computation in DTISP(t, s) it has size and verification time t^{1/j}·s·j.
  - For the tally inputs above, t = 2^{k²/2} and s ≤ t (no space assumption). At fixed depth this gives 2^{k²/(2j)}·s ≥ 2^{k²/(2j)}.
  - **Missing factor: 2^{k²/(2j)} = τ2^{1/(2j)}.** The generic construction is off by a fixed root of the second clock. Closing the diagonal route means removing exactly this factor for every deterministic M, which is the Three-Clock statement at its sharpest.
- (v) **Relativisation.** Relative to TQBF the conclusion of Thm 163.2 is false: Σ3TIME^{TQBF}(2^{O(k)}) = DTIME^{TQBF}(2^{O(k)}), and the tally hierarchy relativizes. The universality reduction and overhead elimination relativize. **So a proof of compact WRFCs for D_sp must use a non-relativizing property of arbitrary deterministic tableaux.** By Lemma 163.1 nothing D_sp-specific is left to use.

## 4. Where the elimination rules actually act (PROVED)
Applied to the residual (R4)/(R5) gates, i.e. to an arbitrary M_i:
- **Values that can be eliminated:** only dependencies that cancel (T162 Thm 162.4). For a universal simulation, M_i ranges over all machines, including M_i whose halt bit depends on every step, e.g. a running parity of all visited symbols, compiled into the state. For such M_i no subcomputation is semantically irrelevant.
  - Hence for those i the WRFC must carry the full dependency of the halt bit on all 2^{k²/2} steps. The only remaining lever is **witnessed** local access (inner ∃v), as in T155 C1. Its existence for arbitrary M_i is exactly Thm 163.2's conclusion.
- **Affine elimination** (TEOSC `nf_affine`) removes the XOR structure but keeps the AND skeleton. For the parity machine the skeleton is the simulation control itself, which is linear in the number of steps.
- **Relations between distinct objects** (T159 rank, T162 relations) act per simulated step on O(|i|)-size blocks. Without a law that couples distant steps, which would be a property of all M_i, they do not shorten the 2^{k²/2}-step dependency chain below the checkpoint bound of §3 (iv).
- **Not proved:** that no such coupling law exists. That would be an unconditional lower bound for Σ3 time against deterministic time, far beyond the present tools. The statement is left OPEN, not REFUTED.

## 5. Status
- §0 (a)(b): accepted. WRFC soundness and Σ3 form: PROVED (C1′ b transfer).
- D_sp hardness: PROVED (standard).
- Lemma 163.1, Thm 163.2, Cor 163.3 (i)–(v), §4 reductions: PROVED.
- Relation to T156: T156 already recorded "universal D_U needs DTIME(2^{n²}) ⊆ Σ3E ⊆ ESPACE". New here:
  - the sparse/tally sharpening;
  - overhead elimination (D_sp adds no structure);
  - format independence within WRFC;
  - the exact τ2^{1/(2j)} gap to the checkpoint construction.
- **OBL-163 (OPEN; diagonal form of OBL-155).**
  - Statement: compact WRFCs exist for D_sp. This implies tally-DTIME(2^{k²/2}) ⊆ Σ3TIME(2^{O(k)}), which itself implies P ≠ NP.
  - Exact failing point: no known mechanism removes the factor τ2^{1/(2j)} for arbitrary deterministic tableaux, and any such mechanism must be non-relativizing.
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-WRFC+T156-C1'(b)+T162-Thm162.1 -> RESULT (Σ3 WRFC soundness); D_sp+T161-oblivious-clocked -> RESULT (Lemma 163.1 overhead elimination); Lemma163.1+WRFC+tally translation -> RESULT (Thm 163.2); Thm163.2+T155-B3 -> RESULT (gap τ2^{1/(2j)}); T162-Thm162.4+parity M_i -> RESULT (no cancelling dependencies for universal M_i); coupling law for arbitrary tableaux -> NOT_EXAMINED (would be an unconditional alternation lower/upper bound; OPEN)

## Corrections 2026-11-30 (owner review; T165 §0)
- §4, "the WRFC must carry the full dependency of the halt bit on all steps": WITHDRAWN as overstated. Dependencies must be covered, not represented step by step. The owner's closed parity evolution is a counterexample to the stronger reading.
- Cor 163.3 (iv): τ2^{1/(2j)} is the cost of the checkpoint construction, not a lower bound for alternative constructions.
- The coupling law: owner interface algebra and the interface-count law are in T165.
