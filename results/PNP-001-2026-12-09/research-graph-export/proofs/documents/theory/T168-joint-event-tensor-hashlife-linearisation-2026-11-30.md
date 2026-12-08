# T168 - Joint event tensor E_{q,a}(t,p) (owner): memory without position products, NE form for arbitrary one-tape machines, and its position as the F_2-linear relaxation of Hashlife (Opus 5.5, 2026-11-30)

Origin:
- §2–§9 of the owner's message of 2026-11-30 are the **owner's derivation**:
  - joint event tensor; memory A_b = A_{0,b} + S_t V_b;
  - interleaved TT integration;
  - head equation H_{q'}(t+1,p) = Σ E_{q,a}(t, p − d);
  - E = H·A; uniqueness; symbolic zero test; the halting-signal argument against Koopman.
- The owner reports exact checks: 8 TTs and 16 random machines, 8,192 + 32,768 values, 0 deviations (owner script, not in repo).
- Verification and §3–§4: Claude (Opus 5.5). NOT independently reviewed.
- No claim that P != NP is proved.

## 1. Verification (owner)
- **Memory with p as a coordinate:** A_b(t,p) = A_b(0,p) + Σ_{s<t} V_b(s,p). Correct (T167 §1 telescoping, now pointwise in p).
  - This removes the 2^d expansion of [P(s) = P(t)] for **every** one-tape machine.
  - It generalises T167 Lemma 167.1, which needed sweep normal form.
- **Interleaved integration:** N_i(b,c) gives S_t with rank ≤ 2r. Correct (the p bits ride along unchanged).
  - Precision: if positions range over [−T, 2T), use an offset encoding. The ±1 translations in p, and t ↦ t+1, are MSB-first increment automata of rank ≤ 2r (T167 Lemma 167.1 (i), re-checked there).
- **Rank of A_b:** r(A_b) ≤ r(A_{0,b}) + 2·|Q||Σ|·r_E = O(n + r_E). Correct (constants depend on the machine).
- **E_{q,a} = H_q A_a:** correct, giving rank ≤ r_H r_A. So E's rank is governed by r_E through H and A; the bound is polynomial (quadratic).
- **Head equation:** correct. Over F_2 the sum has at most one non-zero term, because of determinism and a single head.
- **Uniqueness:** correct, by induction on t. Initial H(0,·) and A(0,·) determine E(0,·), then H(1,·) and A(1,·), and so on.
  - The true run satisfies the F_2 system (one-hot, at most one term per sum). So any F_2 solution **is** the true run.
  - Exact-One needs no global count. Correct.
- **Zero test:** correct (Schützenberger 1961 / Tzeng 1992 type). Verification costs poly(n, m, r).
- **Halting signal:** [t ≥ h] needs a shift-invariant space of dimension ≥ h + 1 (triangular evaluation matrix), but has TT rank ≤ 2. Correct. This is the unary/binary distinction between Koopman/linear-recurrence representations and address-based ones.
- Owner's references (Anantharaman–Sule, Oseledets, Moore, Cook–Mertz, Williams): not checked here; none supplies the existence bound (owner's own statement).

## 2. Theorem 168.1 (NE form for arbitrary one-tape machines; owner §7, PROVED)
- Statement: let M decide D in time 2^{n³}. Suppose every accepted x has a joint event tensor E_x (interleaved MSB-first TT) of rank ≤ R. Then D ∈ NTIME(poly(R, n)).
- With R = 2^{O(n)} and D ∉ DTIME(2^{n²}): NE ≠ E, hence P ≠ NP.
- This supersedes T167 Thm 167.2 (no sweep normal form needed).

## 3. Position: TT rank = F_2-linear relaxation of Hashlife (PROVED)
- **Rank versus aligned blocks.** At the interleaved cut after level b, the TT unfolding matrix has rows = aligned 2^b × 2^b space-time blocks and columns = local coordinates. Hence:
  - **rank_b(E_x) ≤ K_b(x)** (distinct aligned blocks, T158). Identification of equal blocks is the special case of linear dependence.
  - **rank_b(E_x) ≥ log_2 K_b^E(x)**, where K_b^E counts distinct E-blocks. A span of dimension r contains at most 2^r distinct functions.
- T158 Thm 158.3 forces max_b K_b ≥ 2^{εn²} infinitely often for hierarchy-hard D. That excludes interleaved OBDD/quadtree forms, which **bound K_b**.
- TT rank does **not** bound K_b: K_b = 2^{εn²} is compatible with rank ≈ εn².
  - So the joint event tensor is exactly in the surviving class of T158 §"what remains for OBL-155": representations whose size does not bound the aligned-block count.
  - It is the first surviving representation in this programme with a **deterministic polynomial verifier** (Thm 168.1).
- **Why the Hashlife algorithm does not linearise (PROVED, negative):**
  - Hashlife computes a level-(b+1) result from its sub-blocks through the nonlinear local rule.
  - In TT form each level's result is a constant-degree product of sub-block functions, so rank_{b+1} ≤ (rank_b)^{c}.
  - Iterated over m = n³ levels this gives R^{c^m}. There is no closure.
  - So low rank gives **no self-constructing algorithm**. Consistent with T164 Thm 164.4: no 2^{εn²}-time procedure can output a rank-2^{O(n)} TT for hard D. Existence is necessarily non-constructive.
- **Lower end (T167 §4, unchanged):**
  - The route needs a hierarchy-hard deterministic language in NE.
  - TT-rank lower bounds hold for D′ ∉ NTIME(2^{n²}) (nondeterministic time hierarchy).
  - For D_sp, it is equivalent to the tally statement DTIME(2^{k²/2}) ⊆ NTIME(2^{O(k)}).

## 4. Exact open point
- **OBL-168 (OPEN):** for some hierarchy-hard D, every accepted run has a joint event tensor of interleaved TT rank 2^{O(n)}.
- Between the two counts: K_b ≥ 2^{εn²} is forced (T158), while rank ≥ log K_b is the only counting lower bound. The question is whether the aligned blocks of a hierarchy-hard run span a 2^{O(n)}-dimensional F_2-space at every level.
- Any proof must be non-constructive (§3) and non-relativizing (T167 §4).

## 5. Status
- Owner §2–§9: VERIFIED (paper check; the owner's numerical checks are reported, not re-run).
- Thm 168.1 and §3: PROVED. OBL-168: OPEN.
- P != NP is NOT claimed.

COMBINATIONS: owner-joint-tensor+T167-S/TT rules -> RESULT (Thm 168.1, NE form without sweep); joint-tensor+T158-Thm158.3 -> RESULT (rank between log K_b and K_b; survives the T158 refutation); Hashlife+Kronecker product rule -> FAILED_AT rank^{c^m} (no self-construction; consistent with Thm 164.4); owner-halting-signal -> RESULT (Koopman/shift-invariant spaces need dimension ≥ h+1, TT rank 2)
