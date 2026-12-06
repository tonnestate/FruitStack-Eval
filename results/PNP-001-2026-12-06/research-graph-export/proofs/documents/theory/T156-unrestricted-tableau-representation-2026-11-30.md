# T156 - Unrestricted-space tableau representation: Lemma C1', corrected accounting, recursive composition (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), personally derived (owner order "Final Temporal Proof Closure: Unrestricted Tableau Representation"). Continues T155.
Computation: `T156/ugr_quotient.py`. Statuses follow the PNP-001 rules. NOT independently reviewed. P != NP is NOT claimed.

## 1. Lemma C1' (unrestricted space) - PROVED

**Machine model.**
- By the deterministic time hierarchy, fix D ∈ DTIME(2^{n^3}) \ DTIME(2^{n^2}) (multitape).
- One-tape simulation (Hartmanis–Stearns) costs O(T^2) time, so T_1 = O(2^{2n^3}). The time bound is NOT preserved, but only the address length matters.
- Normalisation to M', at most doubling the time:
  - on halting, M' walks to cell 0;
  - it then repeats an absorbing state q_acc or q_rej forever.
- With T' = c·2^{2n^3}, it suffices to check the symbol at (T',0) (state component ∈ {q_acc, q_rej}).
- Space S' ≤ T'. A tableau address is (t,p) ∈ [0,T'] × [0,T'], so **|j| ≤ 2·ceil(log T') = 4n^3 + O(1) = O(n^3)**.
- Cells range over the finite alphabet Γ ∪ (Q × Γ). The transition of a one-tape TM is a radius-1 local rule δ: cell (t+1,p) is determined by (t,p-1), (t,p), (t,p+1), with a fixed wall symbol at p = -1.

**Statement.**
- Assumptions:
  - for every x a string u_x with |u_x| ≤ 2^{O(n)};
  - a uniform relation W(u,t,p,σ,w) with |w| ≤ 2^{O(n)} and T_W = 2^{O(n)};
  - the intended property ∃w W(u_x,t,p,σ,w) ⇔ σ = Tab_x(t,p).
- Define R(x,u,j,v) for j = (t,p) and v = (σ_L, σ_C, σ_R, σ_N, w_L, w_C, w_R, w_N):
  - (i) **address validity**: if (t,p) ∉ [0,T'-1] × [0,T'], then R = 1 (vacuous);
  - (ii) **witnesses**: W(u,t,p-1,σ_L,w_L), W(u,t,p,σ_C,w_C), W(u,t,p+1,σ_R,w_R), W(u,t+1,p,σ_N,w_N). At p = 0 the left value is the wall and is not witnessed;
  - (iii) **transition**: σ_N = δ(σ_L, σ_C, σ_R);
  - (iv) **initial row**: if t = 0, then σ_C = Init_x(p) (start state on cell 0, x, blanks);
  - (v) **acceptance**: for the fixed address (T',0), R requires a witnessed symbol with state q_acc. This check is part of every j, through extra fields of v.
- **(a) W syntactically single-valued** (for example, w determines σ by a deterministic function, or W evaluates a circuit): then x ∈ D ⇔ ∃u ∀j ∃v R, with |j| = O(n^3).
- **(b) W not syntactically single-valued:** use
  x ∈ D ⇔ ∃u ∀(j, t,p,σ,σ',w,w') ∃v [R(x,u,j,v) ∧ ¬(W(u,t,p,σ,w) ∧ W(u,t,p,σ',w') ∧ σ ≠ σ')].
  - This is still ∃∀∃.
  - The universal block has length 2^{O(n)} (not O(n^3)); after padding to M = 2^n it is poly(M), so the formula is still Σ3^P.
  - The closing contradiction (T124 §1) is unaffected. The owner's form |j| = O(n^3) holds exactly in case (a).

**Proof of soundness (every u, including adversarial).**
1. Suppose ∃u with ∀∃ true.
2. By (ii) applied to all valid windows, every cell (t,p) with t ≤ T' has some witnessed symbol.
3. Single-valuedness (syntactic in (a), checked in (b)) makes that symbol unique. Call the resulting function F_u.
4. By (iv), F_u(0,·) = Init_x.
5. By (iii) and induction on t, F_u(t,·) = the true configuration C_t for all t ≤ T' (the wall convention covers p = 0, and p = T' is never reached since S' ≤ T').
6. By (v), C_{T'} has q_acc at cell 0. By the absorbing normalisation, M' accepts x. ∎

**Proof of completeness.**
- Take u = u_x. By the intended property, every cell has exactly its true symbol witnessed. Then (ii) and (iii) hold because the tableau is legal, (iv) and (v) hold because x ∈ D, and (b) holds by single-valuedness.
- For x ∉ D the true cell (T',0) has q_rej. By soundness, no u satisfies (v). ∎

**Time.** T_R = 4·T_W + O(n^3) + O(1) = 2^{O(n)}, which lies in the first clock.

**Consequence: D ∈ ESPACE (via the construction, not assumed).**
- Evaluating ∃u ∀j ∃v by exhaustive enumeration needs space |u| + |j| + |v| + space(R) = 2^{O(n)}.
- The enumeration of j costs O(n^3) space, although j has 2^{O(n^3)} values.
- Hence a successful representation forces D ∈ DSPACE(2^{O(n)}), even though M uses space 2^{n^3}.
- Removing the space restriction on the MACHINE therefore does not remove it from the LANGUAGE.

## 2. Corrected accounting (applies to T155 and manuscript §6A)
- **Correction A (construction).**
  - Running D yields the explicit history (2^{4n^3} cells), not a compact u_x.
  - T155's table entry "explicit construction of u = 2^{n^3+O(n)}" is withdrawn.
  - A construction bound for u_x needs a separate argument (§3 gives one for recursive block composition).
- **Correction B (verification).**
  - Deterministic projection (case a, W = circuit evaluation): validity of u is ∀j R, a coNP-type predicate after padding.
  - Witnessed projection: validity is ∀j ∃v R, which is **Π2^P after padding**, not coNP. T155 table entry corrected.
  - Under P = NP both are in P.
- **Correction C (prefix search; exact predicate).**
  - PRE(x,y) := ∃u (|u| ≤ s(n), y prefix of u) ∀(j,…) ∃v [R ∧ SV], with s = 2^{O(n)}.
  - This is Σ3 in the padded length M. Under P = NP, PRE ∈ P (Σ3^P = P), and s calls construct some valid u in poly(M) = 2^{O(n)} time.
  - This proves only: *if* valid u exist for x, *then* one is constructible under P = NP. It does not establish existence.

## 3. Recursive composition (correction of T155 D1)

**Correction.** T155 D1's conclusion "the compression must be non-compositional" is too strong and is withdrawn. What is excluded is exactly the following:
a recursive representation whose existence already yields an efficient uniform construction.

**Theorem 156.1 (recursive block composition is uniformly constructible).**
- Setting:
  - the tableau of M' as a radius-1 local rule;
  - the overlapping-block recursion: RESULT of a 2^k-block = its middle 2^{k-1} cells after 2^{k-2} steps, computed from five RESULT calls on (k-1)-blocks (Gosper's Hashlife scheme);
  - a representation = a DAG of classes with a composition table and result pointers, checked locally (leaves directly; every table entry by the recursion).
- Statement: let Q*(x) be the minimum size of a locally valid representation of this type for the run of M' on x. Then:
  - Q*(x) ≥ Q_norm(x), the number of distinct blocks after replacing each base block by its class under the (constant, machine-fixed) base congruence;
  - there is a uniform algorithm computing D(x) in time O(Q_norm(x) · log T' · polylog Q_norm).
- Proof.
  1. RESULT of (q0 q1 q2 q3) uses the classes of the cross-boundary blocks (q1 q2).
  2. Hence a recursion-compatible table must determine, from the class of a block, the classes of its two halves. Otherwise the lookup for (right(B), left(C)) is ambiguous, and the local check cannot certify RESULT.
  3. By induction from the base level, a class therefore determines the full sequence of base classes. So classes are injective on normalised content, which gives Q* ≥ Q_norm.
  4. Run Hashlife on normalised content. The base congruence is a fixed finite relation of M' and is hard-coded. Memoisation creates each distinct normalised block and result once.
  5. For the time bound: there are K = log T' + O(1) levels, and each creation costs O(1) table operations. ∎
- **Corollary 156.2.** If D ∉ DTIME(2^{n^2}·poly(n)), then for infinitely many x, Q*(x) ≥ 2^{n^2}/poly(n).
  - So representations of the recursive-block type, the canonical form of shared recursive substructures (UGR/UBG sharing), **cannot** give |u| = 2^{O(n)} for a hierarchy-hard D.
  - For this type, existence and uniform construction coincide (structure clock = construction clock up to polylog).
- **Computed (T156/ugr_quotient.py, exact; small random seed in a zero background):**

| Rule | K | T | Area W·T | Canonical shared size Q |
|---|---|---|---|---|
| 90 (linear) | 10 / 12 / 14 | 256 / 1024 / 4096 | 2.6e5 / 4.2e6 / 6.7e7 | 127 / 159 / 191 |
| 30 | 10 / 12 / 14 | same | same | 4,536 / 50,438 / 352,085 |
| 110 | 10 / 12 / 14 | same | same | 2,136 / 5,038 / 5,345 |

  - Laws observed (discovery, not proof):
    - linear rule: Q = 16K - 33 = Θ(log T), exact on all three points;
    - rule 30: Q grows like (area)^{0.7..0.87};
    - rule 110 with a small seed saturates.
  - In every case Hashlife decides in Õ(Q). Small Q = fast uniform algorithm, which illustrates Thm 156.1.
- **Lemma 156.3 (size-stability law for composed operator descriptions; PROVED, arithmetic).**
  - Assume composition of two descriptions of size s gives at most 2s + O(1), and that there are L = log T' = 2n^3 + O(1) squaring levels.
  - Reaching size 2^{O(n)} from size s_0 ≥ 1 requires Π_i (s_{i+1}/s_i) ≤ 2^{O(n)}. So the geometric mean of the per-level growth must be ≤ 2^{O(n)/(2n^3)} = 1 + O(1/n^2).
  - Without a size-reduction step, generic composition reaches the budget only after O(n) levels, i.e. a jump of only 2^{O(n)} = τ1 steps.
- **Lemma 156.4 (jump-map composition needs bounded space; PROVED).**
  - Composition of jump maps J_{i+1} = J_i ∘ J_i is verified by ∀q: C_{i+1}(q) = C_i(C_i(q)), where q is a configuration of S' bits.
  - With unrestricted space S' = 2^{Θ(n^3)}, this universal block exceeds poly(M) after padding.
  - So jump-map composition is admissible only for S' = 2^{O(n)}, which is the T155 restriction. With unrestricted space the representation must be address-based (Lemma C1').
  - Composition may still be used *inside* u, but only in a form not covered by Thm 156.1.

## 4. Two concrete choices of D, computed end to end

**4.1 Search-structured D (representation succeeds; hardness is the gap).**
- Definition: x ∈ D iff P(x, z*), where z* is the lexicographically first z ∈ {0,1}^{n^3} with Test(x,z) = 1. Test and P run in time and space 2^{O(n)}, and the machine scans z = 0, 1, … with Test padded to a fixed length L = 2^{O(n)}.
- Representation: u = z* (n^3 bits), W = deterministic recomputation. For t = z·L + s, the cell is computed by running Test(x,z) for s steps. After z* it is the final phase, computed from z*.
- Costs: |u| = n^3, T_W = 2^{O(n)}, |j| = O(n^3), Σ2 (no ∃v needed). The windows at the end of each Test(x,z) with z < z* force Test(x,z) = 0, so the check "no earlier witness" is included.
- Failing line: D ∉ DTIME(2^{n^2}) does not follow from the hierarchy for this class.
  - Under P = NP, D ∈ P^{NP}-padded, which is in E.
  - So the hardness of D alone already implies P ≠ NP, directly by padding. **For this D the three-clock route adds no strength:** compressing the tableau moves all hardness into the short existential z*.

**4.2 Universal D_U (hardness given; representation is the gap).**
- Definition: D_U = {(i,x,pad) : M_i accepts x within 2^{|x|^2} steps}, suitably padded.
  - D_U ∈ DTIME(2^{n^3}) \ DTIME(2^{n^2}) (hierarchy).
  - D_U is hard for DTIME(2^{n^2}) under linear-length reductions computable in 2^{O(n)} time.
- Then D_U ∈ Σ3E ⇔ DTIME(2^{n^2}) ⊆ Σ3E, a constant-alternation speed-up from τ2 to τ1^{O(1)}.
- Necessary consequence (a validity test, derived in §1): DTIME(2^{n^2}) ⊆ DSPACE(2^{O(n)}).
  - This is a space compression t → t^{O(1/n)}, far beyond Hopcroft–Paul–Valiant (t/log t).
  - It is OPEN, and by Thm 156.1 it cannot come from recursive-block sharing.

## 5. Smallest remaining obligation
- **OBL-156.** There is D ∈ DTIME(2^{n^3}) \ DTIME(2^{n^2}) such that, for every x, Tab_x (a function of the address (t,p), N = 4n^3 + O(1) bits) has a single-valued nondeterministic representation of size 2^{O(n)} = 2^{O(N^{1/3})} with access time 2^{O(n)}, *of a type not covered by Thm 156.1*.
- Lemma C1' ⇔ OBL-156 (without the type clause). In circuit terms, Tab_D has NSV circuits of size 2^{O(N^{1/3})}.
- Tab_D is computable in time 2^{O(N)}, so the obligation is a **subexponential circuit upper bound for one specific E-computable function**.
- Related known statement: E ⊆ SIZE(2^{o(n)}) ⇒ P ≠ NP (Karp–Lipton–Meyer at exponential scale plus time hierarchy). That statement is OPEN.
- Status:
  - OBL-156 is OPEN.
  - OBL-156 ⇒ OBL-3C ⇒ P ≠ NP.
  - OBL-156 is false relative to TQBF, so a proof must be non-relativizing.
- Where the non-relativizing mechanism must sit: in the **existence proof** of the compact representation. Every step after that (Lemma C1', padding, collapse, hierarchy) relativizes.
- The known non-relativizing tool producing global-consistency certificates is arithmetization (low-degree extension of the tableau). Its failing line:
  - the LDE over H^m with |H|^m ≥ T'·S' has an explicit description of size ≥ T'·S';
  - it is compact only if the LDE has an arithmetic circuit of size 2^{O(n)} over F_p.
- This gives the algebraic form of the obligation:
  - **OBL-156-alg.** The LDE of Tab_x has arithmetic circuits of size 2^{O(n)} over some F_p.
  - OBL-156-alg ⇒ OBL-156 (deterministic evaluation; case a). It ties the obligation to UAF / cross-characteristic algebra.
  - OPEN.

## 6. Status summary
- PROVED:
  - Lemma C1' (cases a, b);
  - Corrections A, B, C;
  - Thm 156.1 and Cor 156.2;
  - Lemmas 156.3 and 156.4;
  - §4.1 representation and §4.2 equivalence.
- Corrected: T155 table rows (construction, verification); T155 D1 ("non-compositional").
- OPEN: OBL-156 and OBL-156-alg.
- No complete chain. P != NP is NOT claimed.
