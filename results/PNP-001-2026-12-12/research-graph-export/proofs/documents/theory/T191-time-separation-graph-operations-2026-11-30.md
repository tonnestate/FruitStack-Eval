# T191 — Separating external time from graph operations in Ω (2026-11-30)

Owner order "Trennung von globaler Zeit und algebraischer Graphentwicklung". Ω is kept: it is not replaced by a configuration graph and gets no additional temporal unfolding. Worked by Claude (Opus 5.5); independent review requested. Manuscript v0.92 is unchanged; 40A is not touched.

Evidence: `checks/T191/fillin.py` → `fillin.out`.

## 1. Formalisation (PROVED, definitional)

- Ω_{i+1} = O_i(Ω_i) and Ω(t) = Ω_{k(t)}, with k non-decreasing. Without an operation, Ω stays unchanged.
- The cost of a run is Σ_{i<k} cost(O_i). Elapsed time t never enters the semantics of Ω, only k and the O_i do.

## 2. Answers

1. **Time-independent laws.** All algebraic laws of Ω are statements about static structures and hold independently of t:
   - blow-up kernel (T138);
   - folding (bridges and 2-edge cuts);
   - (B)-substitution and total expansion (T187 §2, T189 §2);
   - Mal'tsev identities (T184);
   - F_3 / LUV identities (T186 §1);
   - two-terminal relations (T185 (q)).
2. **Bounds that arise only from encoding time as structure:**
   - T188 (1b): an interface tuple of ≥ 2^{n³−O(n)} bits;
   - T183 Lemma 183.10 and T188 (3): sensitive tableau wires and essential blocks counted per time layer;
   - T190 §6: 1 bit of entropy per explicit block.

   Bounds that are **not** encoding artefacts:
   - the time hierarchy (D_U ∉ DTIME(t) for t·log t = o(2^{n²}), multitape). It holds for every algorithm, whatever its representation;
   - T186 Lemma K, an intrinsic property of (F, h).
3. **Clocks as external control.**
   - The clocks can stay external: T_2 enters as one parameter of n² + log n bits, with no layers and no algebraic variables.
   - The clock is still **semantically essential**. For every B there are machines M_i that accept at exactly step B + 1, so D_U's answer flips at B. Without the bound the problem is the halting problem. A decision procedure must therefore use B to full precision (n² bits), which is cheap. It needs no time layers.
4. and 6. **Number of graph operations.**
   - For oracle-free operations of cost ≥ 1, the time hierarchy forces k ≥ 2^{n²}/polylog infinitely often for any correct procedure. This holds even when Ω is kept static and every operation is semantic. The cause is intrinsic, not an encoding artefact.
   - k decouples from B only with operations that answer Σ_j queries of length ≤ 2^{o(n²)}. That is possible iff D_U ∈ Σ_jTIME(2^{o(n²)}), i.e. T190 (B) (Thm 190.2).
5. **Reordering, merging, replacing and reusing operations.**
   - (B)-substitutions form a congruence and are freely replaceable and reusable (T187 §2).
   - Operations commute whenever they act on disjoint parts with fixed interfaces.
   - General reordering of non-commuting operations is not semantics-preserving.
   - Merging consecutive operations is exact (relation composition, T189 §3).
7. **What remains without full transition matrices, global boundary tables or global certificates:**
   - the time hierarchy for oracle-free procedures;
   - quantified witnesses of length ≥ εn² infinitely often (T190 §2(a));
   - a non-relativising proof requirement (T190 Cor 190.3).

   The "lower bound" Ω((2^S)^ω) is wrong: ω is the exponent of an upper bound, and no full matrix multiplication is required.
8. **The four measures are distinct:**
   - **Kolmogorov:** K(R_t) ≤ K(F) + O(log t) + O(log S). For D_U this is O(n²), because R_B is given by (program, x, B). Levin's Kt ≤ K + log(time) is also O(n²). Neither measure obstructs anything.
   - **Circuit size:** the minimal circuit for (x ↦ D_U(x)) at length n. It is unknown, and its link to P = NP is in T192 §3.
   - **Evaluation complexity / running time:** Θ̃(B) for oracle-free algorithms on D_U (hierarchy, infinitely often).
   - Summary: a short description does not give fast evaluation (owner, correct). A large explicit relation does not give large description complexity (owner, correct).
9. **Fill-in for eliminating an independent set: the claim that it is fill-in-free is REFUTED (exact).**
   - Eliminating a vertex v of degree d gives R(N(v)) = "N(v) uses ≤ 2 colours".
   - d = 1, 2: trivial (3/3 and 9/9).
   - d = 3: 21/27; d = 4: 45/81; d = 5: 93/243. These are genuine d-ary constraints.
   - Eliminating an independent set I is therefore exact and order-independent, but it creates one hyperedge per v ∈ I with deg v ≥ 3. Degree ≤ 2 is fill-in-free; this is the owner's R∘R ≡ TRUE and T138 (p.6).
10. **Combination of our laws under P = NP.** No law reduces the operation count on D_U (T188 (6) for the listed laws, T189 §6.5). Direct decision in 2^{o(n²)} remains equivalent to T190 (B). No contradiction.

The owner's reformulated question ("why B operations?") has this answer:
- Not B, but ≥ 2^{n²}/polylog oracle-free operations. This is forced by the hierarchy and is intrinsic, not representational.
- With oracle operations, the number required is exactly what (B) governs.
