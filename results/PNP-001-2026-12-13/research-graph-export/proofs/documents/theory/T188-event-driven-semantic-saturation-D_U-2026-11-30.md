# T188 — Event-driven semantic saturation in the diagonal machine D_U (2026-11-30)

Owner order (2026-11-30): integrate event-driven semantic saturation into the existing D_U and test the premises of the conditional running-time derivation one by one. Worked by Claude (Opus 5.5). Recorded separately; manuscript v0.92 is unchanged; 40A is not reopened.

Bases:
- T155 (D ∈ DTISP(2^{n³}, 2^{an}); B3; Lemma C1 Σ_3);
- T156 (D_U = {(i,x,pad): M_i accepts x within 2^{|x|²} steps});
- T163 (checkpoint certificates);
- T177 Lemma 177.2 (time-compatible certificates are inductive invariants);
- T180 (minimal transversal = minimal cut width);
- T183 Lemma 183.10 (parity machine: 2^{n²}/poly sensitive wires);
- T185 (q), T186 Lemma K, T187.

Evidence: `checks/T188/saturation.py`, output in `saturation.out` (exact).

## Model

Time-addressed blocks B_k, k ∈ [K], |k| = O(n²) bits. A common boundary assignment a ∈ A. Constraints C_k ⊆ A with "a ∈ C_k ⟺ ∃v_k R(x,a,k,v_k)", and D_U(x) determined by [⋂_k C_k ≠ ∅].
- Saturation: R_0 = A, R_k = R_{k−1} ∩ C_{π(k)}.
- A block is non-redundant if R_k ≠ R_{k−1}.
- Saturated means R_k stays fixed under every further block.

## Answers to questions 1–7

**(1) Blocks as successive restrictions of one boundary relation: YES, formally (PROVED).** But the size of A depends on the choice of a.
- (1a) Take a = the tuple of all time-cut interfaces (z_{t_0}, …, z_{t_K}). Then C_k is the "block k correctly connects z_{t_{k−1}} with z_{t_k}" check. This is exact, and the C_k commute: ⋂ is independent of the order.
- (1b) Size: each interface is a configuration, of size S = 2^{an} for T155's D (≤ 2^{n²} for T156's D_U).
  - A block can be checked with ∃v_k in time 2^{O(n)} only if its length is L ≤ 2^{O(n)}. Then K ≥ T/L.
  - So |a| ≥ (T/2^{O(n)})·S, which is ≥ 2^{n³ − O(n)} bits for T = 2^{n³}.
  - This is the T155 B3 law, and **REFUTES** the explicit interface tuple as a small common boundary.

**(2) One shared a carries global consistency while the v_k are reconstructed independently: only under single-valuedness (PROVED necessary).**
- Independent ∃v_k per k do not enforce that the witnesses of neighbouring blocks agree. Without single-valuedness the Σ_3 form is unsound (T155 C1; T180 Remark 180.4; owner counterexample F(s) = s, T185).
- With single-valuedness (W(a,k,·) has at most one witnessed value, the true one) the form is sound. This is exactly T155 Lemma C1.
- For D_U this is the existence of an implicit u of size 2^{O(n)} (or 2^{o(n²)}) with single-valued local access: **OPEN** (OBL-Ω).
- For the parity subfamily, single-valued access to the prefix parity at boundary k means a short proof of the parity of a sequentially generated stream of length 2^{Θ(n²)}. P = NP does not supply this (⊕-type / succinct reachability; neither FP = #P nor efficient succinct reachability is assumed).

**(3) Number of relevant restrictions ≤ number of admissible boundary assignments: YES (PROVED).**
- Each non-redundant restriction removes at least one element. So #non-redundant ≤ |A| − |R_final|, for every order.
- A rejection certificate (⋂ = ∅) needs at most |A| blocks (greedy).
- However, |A| = 2^{|a|}. For a time bound 2^{O(n)} this needs |a| = O(n) bits, not 2^{O(n)} bits.
- Parity family check (exact; L = 1..10 steps; blocks = L + 2):
  - every block is essential (minimal unsatisfiable core = L + 2, checked L ≤ 7);
  - saturation needs exactly L + 2 events.
  - Proof: the blocks are one XOR chain whose sum gives 0 = 1, and every proper subset is a forest of independent equations, hence satisfiable.
  - In the explicit wire boundary there is therefore no redundant block. With Lemma 183.10, ≥ 2^{n²}/poly(n) non-redundant events infinitely often.

**(4) Under P = NP, directly find the index of the next non-redundant block: YES conditionally, if R_{k−1} is explicit and small (PROVED).**
- Query: "∃k' ∈ (k, k_1] ∃a ∈ R_{k−1}: a ∉ C_{k'}". This needs ∀v, i.e. Σ_2 given explicit R_{k−1}; it lies in PH, which equals P under P = NP. Binary search over n² address bits costs poly(|R_{k−1}|, n, check time).
- No predecessor blocks are executed.
- Requirement: R_{k−1} explicit, so |A| small (see 3).
- If R_{k−1} is only implicit (the state after k−1 blocks), the query needs the state itself. That is succinct reachability over 2^{Θ(n²)} steps and is not supplied by P = NP: **NOT DERIVABLE**.
- For the explicit tableau boundary, skipping is **REFUTED**: there are no redundant blocks (3, Lemma 183.10).

**(5) Certify permanent saturation by one universal check over all future blocks: YES (PROVED), with exactly the premises of (4).**
- The check is ∀k ∀a ∈ R: a ∈ C_k, i.e. Π_2 with explicit R. It is non-circular only with a correct base R (the base case of T187 (C0)). This is the inductive-invariant form of T177 Lemma 177.2 / T187.
- Growth, reordering or reconnection of the graph afterwards is harmless as long as these are (B)-substitutions (T187 §2).

**(6) Which proven laws give a small common boundary? None to the required size (PROVED, by inspection of each law).**
- Blow-up kernel: dim K_G = 2|V| (T138). This is linear in the explicit instance, 2^{Θ(n²)}, and gives no succinct reduction.
- Bernoulli contraction / folding (T138 (p.8)): it removes only bridges and 2-edge cuts. Time cuts of the tableau have width S (one wire per cell), which is not removable unless S ≤ 2. Treewidth stays essentially unchanged (tw(G_I) ≥ tw(G) − 1; min_B tw(H_B) = 2·tw + 1).
- Exact two-terminal relations (T185 (q)): 4 relations for k = 2, and 2^{(3^k+3)/6} for k terminals. Time cuts have k = S = 2^{an} terminals.
- Cut reduction (T180): minimal cut width = minimal transversal, which is ≥ 2^{n²}/poly for the parity family (183.10).
- Mal'tsev / F_3 laws (T184, T186): structure-blind or modular. They yield no decision boundary.
- So all proven laws act on the **explicit** instance. A small boundary would have to be implicit. That is exactly (2): T155 C1 / OBL-Ω.

**(7) Full cost.**

Under P = NP and the premises below, the algorithm is: R_0 = A explicit; repeat (find the next non-redundant k' via (4), update R); finish with the (5) check.

| Item | Cost |
|---|---|
| Addressing (binary search, n² queries) | n²·poly |
| Construction of A | |A| |
| Witness search (inside the queries) | poly |
| Consistency (5) | poly(|A|) |
| Boundary updates | ≤ |A| events · |A| |
| **Total** | **poly(|A|, n)** |

Premises:
- (P1) A explicit with |A| = 2^{O(n)} (or 2^{o(n²)}), that is |a| = O(n) (or o(n²)) bits;
- (P2) a ∈ C_k decidable via ∃v_k in time 2^{O(n)} (or 2^{o(n²)}), single-valued;
- (P3) ⋂ C_k ≠ ∅ ⟺ D_U(x) = 1.

Gives T_total = 2^{O(n)} (respectively 2^{o(n²)}) ⇒ contradiction with D_U ∉ DTIME(2^{o(n²)}).

Status of the premises, one by one:
- (P3): PROVED for every representation of the kind in (1a); preserved under (B)-substitutions.
- (P2): PROVED for (1a) with block length ≤ 2^{O(n)}. For small implicit a, single-valuedness is OPEN (2).
- (P1): REFUTED for every explicit representation considered:
  - interface tuple: |a| ≥ 2^{n³−O(n)} by (1b);
  - wire boundary: 2^{Ω(n²)} essential blocks, hence |A| ≥ 2^{Ω(n²)} elements by (3);
  - all proven elimination laws: no reduction, by (6).
- (P1) is OPEN for implicit boundaries. Note that (P1) ∧ (P2) ∧ (P3) put D_U ∈ Π_2/Σ_3 TIME(2^{O(n)}) unconditionally, which is a strengthened form of T155 C1.

## Verdict

- Event-driven saturation is correct and saves exactly the redundant blocks; the counting law (3) is proved.
- In D_U's explicit representations there are no redundant blocks that could be skipped (parity family: all blocks essential; Lemma 183.10).
- P = NP finds the next non-redundant block directly only on an explicit small boundary. Such a boundary does not exist in any representation obtainable with the proven laws. A small implicit boundary with single-valued access is T155 C1 = OBL-Ω: OPEN.
- No contradiction; P ≠ NP not claimed. Return to OBL-Ω.

> Review note (2026-11-30): see T189 §6 for the independent review and accepted corrections.
