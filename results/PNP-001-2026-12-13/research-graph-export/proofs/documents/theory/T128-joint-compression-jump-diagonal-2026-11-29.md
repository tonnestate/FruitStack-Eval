# T128 - Joint computational and proof compression, jump function, diagonal flip (owner mission 2026-11-29) (Opus 5.5, 2026-11-29)

Register: T128 was free. Lean: formal/temporal/Jump.lean compiles; the axioms are standard only.
Status words follow the binding addendum. "PROVED" means proved by the author. An INDEPENDENT REVIEW is PENDING for every item.
Source checked in the original: MMW STOC'19, literature/sources/mmw19/paper.txt, sec. 4 (Stream-Merge, Algorithm 1, Thm 1.2/4.1) and sec. 1 (P=NP sketch).

## 1. Jump function (mission sec. 4)
Setting:
- Circ_s = circuits of size <= s (fan-in-2 basis B2), with a fixed encoding of length l = O(s log s).
- Total order: by size first, then by the lexicographic order of encodings. This is MMW's "lexicographically first minimum-size".
- T = tt(C) for a circuit C with n inputs and |C| = m. Positions are i = 0..N-1 in lexicographic order of x.
- K_t(C) is as in the owner's definition. J(C, t) = min K_t(C), or ⊥ if K_t(C) is empty.

Items:
- **(1) Monotonicity: PROVED, L5.** K_{t'} ⊆ K_t for t <= t' (Lean `K_mono`).
  Two consequences are also L5:
  - J is monotone non-decreasing in the order while it exists (`J_monotone`).
  - ⊥ is absorbing (`J_none_mono`).
- **(2) MMW correspondence: PROVED, with combinatorial core L5.** Lean: `K_path`, `K_block`. Block length b = 100 s log s.
  - Claim: MMW's state C_i equals J(T, i*b) for every i >= 1 up to the first failure. At i = 0, MMW's C is the constant-0 circuit, while J(T,0) = min Circ_s. After the first failure, MMW outputs 0^b and halts; this is ⊥.
  - Proof by induction:
    - Path independence: K_{ib}(T) = K_{ib}(C_i), because C_i ∈ K_{ib}(T).
    - Stream-Merge(C_i, x_{ib+1}, y) = min{E : E = C_i on x < x_{ib+1}, E = y on the block} = min K_{(i+1)b}(T) (`K_block`).
    - Base case: the first call has "for all x < x_1" vacuous, so the trivial start circuit is irrelevant and C_1 = J(T, b).
  - Corrections to the MMW text:
    - (a) N/b is not an integer in general. The last block has length N - floor(N/b)*b; `K_block` holds for every b, so the argument survives.
    - (b) Algorithm 1 is printed with "Circuit-Min-Merge" in the loop, but the proof uses Stream-Merge. The correspondence holds for Stream-Merge.
    - (c) The sec. 1 sketch for P=NP uses Circuit-Min-Merge(C, DNF of block). It outputs SOME consistent circuit, and the correspondence with J needs the canonical (lex-min) variant.
  - Semantic state vs. machine configuration: inside a block, the configuration is (C_i, buffer y_1..y_j, oracle work). The semantic state J(T, ib+j) is a function of that configuration, but it is NOT stored.
- **(3) Existence: PROVED.** "K_t(C) is nonempty" is the formula ∃D (|D| <= s) ∀i < t: D(i) = C(i). This is Sigma_2 in the input (C, t) of length m + n.
  It is coNP-hard already for fixed D and t = N, because the inner check is prefix equivalence with an arbitrary C. So Sigma_2 is the natural level.
- **(4) Canonical choice in FP^{Sigma_2}: PROVED.** This is adaptive prefix search:
  - Find the minimum size k <= s with "∃D of size k in K_t" (s+1 queries).
  - Then find the encoding bit by bit with "∃D of size k, encoding prefix π, D ∈ K_t" (l queries).
  - Total O(s log s) Sigma_2 queries of length O(m + n + s log s).
  Sharpening vs. MMW: MMW place single bits of a fixed C' in Sigma_3. Their Sigma_3 comes from "∀C'' < C' not consistent" and is needed for NON-adaptive oracle gates. With adaptive queries, Sigma_2 suffices. This is a standard technique, not new.
- **(5) Under H, J ∈ FP: PROVED.** Assume Sigma_2-SAT ∈ DTIME(L^k) for some k (k unknown, F13).
  Then J(C, t) is computable in time O(s log s * (m + n + s log s)^{k'}), where k' = O(k) is the reduction overhead.
  Generality:
  - The argument holds for every time-constructible s(n) <= poly(n).
  - It holds for every succinct input representation with poly-time bit access (circuit, TM with time bound, KT; MMW Thm 4.2 analog).
  - It holds for every semantic state defined by a Sigma_j formula over (C, t), which lands in FP^{Sigma_j}.

## 2. W_C (mission sec. 5): bounds, and why no fixed-exponent bound follows from H
- **Under H: PROVED, but with an unknown exponent.**
  Write q(m) = s log s * (m + n + s log s)^{k'} for the running time of J from sec. 1 (5).
  Then |W_C| = O(q(m)^2) by the standard TM-to-circuit translation, or O(q(m) log q(m)) by the oblivious simulation [R, Pippenger-Fischer].
  W_C has n+1 inputs and l+1 outputs, and is constructible from C in poly time.
- **F13: ARGUMENT BARRIER (an observation, not a theorem; corrected after review).** H is a qualitative statement. It implies no bound with a FIXED exponent: the exponent k of the hypothetical Sigma_2 algorithm is a free parameter of H.
  So "a precise quantitative bound sufficient to diagonalize against fixed n^2" CANNOT be derived from H alone.
  A fine-grained hypothesis (an explicit k) would be a different, stronger assumption.
- **Unconditional alternative.** Only J's jump points matter.
  Let L(C) = #{t : J(C, t+1) ≠ J(C, t)} (the mind changes of the canonical consistent learner).
  - Then |W_C| <= O(L(C) * (n + s log s)) unconditionally (comparator lookup table), for the encoding of W_C as a function of t.
  - Bound on L: L(C) <= min(N, |Circ_s|) = min(2^n, 2^{O(s log s)}).
  - H128.1 (OPEN, registered): max_C L(C) <= poly(s)? Planned test: exact enumeration for n = 3, 4 and small s. This needs the size-ordered circuit list, which already exists in prior checks (cf. G0026 residual counts).
  - If H128.1 holds, W_C is small UNCONDITIONALLY, so H would not be needed here at all.
- The algebraic tools (T119 elimination, T74/T76 quotients) can shrink the evaluation of C inside W_C. They cannot remove the dependence on k: F13 stands.

## 3. Error circuit E_C (mission sec. 6): PROVED, at a precise scope
- Definition: tau ranges over block indices 0..ceil(N/b)-1, encoded in n bits. Set beta(tau) = (C(x_{tau b+1}), ..., C(x_{tau b+b})); the last block is shorter (padding flag).
- E_C(tau) = 1 iff any of the following holds:
  - tau = 0 and W_C(0) ≠ the start state;
  - tau is a valid index and W_C(tau+1) ≠ U(W_C(tau), beta(tau), tau);
  - W_C(tau) is not a valid encoding;
  - W_C(tau) = ⊥ and W_C(tau+1) ≠ ⊥ (absorption).
- Lemma: E_C is unsatisfiable iff W_C(0), ..., W_C(last) is the U-run on tt(C). Proof by induction on tau (correct start, correct step).
- Size: |E_C| = O(|W_C| + |U| + b*m + n). U is MMW's update, poly-size under H with the same unknown exponent.
- Scope (F09/F15): E_C certifies the CONSISTENCY of the represented run only. It does not certify U's semantic correctness.
- Is the construction possible without reconstructing all states? YES. E_C evaluates W_C at two points only.
- Verification cost: UNSAT(E_C) is coNP for an explicit poly-size circuit, so it is in P under H (no F09 problem: E_C is explicit).
- T119: the affine reduction gives an equivalent F_2 system of the same size order, with no asymptotic gain. One effect is that the check "W(tau+1) = U(W(tau), ...)" becomes a system of quadratic equations z = a*b. That is a representation change (Case I), not a cost change.

## 4. Proof systems (mission sec. 7): exact scope
- **P_A: CORRECT under H, but F10 applies.** Under H take a poly-time SAT algorithm A. Define P_A(E, π) = 1 iff A(E) = UNSAT.
  This is a Cook-Reckhow system with EMPTY proofs [R, Cook-Reckhow 1979, definition].
  Its soundness IS the correctness of A. So "proof compression" is trivial inside P_A, and all content sits in the soundness of A (F10).
- **EF: OPEN.** EF p-simulates P_A iff the reflection principle of P_A has poly-size EF proofs. That follows if a weak theory (PV / S^1_2) proves "A is correct" [R, Cook 1975; Krajicek-Pudlak 1990, from memory; to be read in the original].
  H does NOT give that provability. Whether H implies EF is p-bounded is open.
  If it did: H => NP = coNP is consistent, but EF superpolynomial lower bounds are open, so this would also give no contradiction.
- **Krajicek implicit proofs (iEF):** relevant when proofs are exponential but succinctly described. Here P_A proofs are empty, so there is nothing to make implicit. The interesting object would be EF proofs of correctness of U for ALL truth tables (a Pi_1 statement), not of a single run.
- **IP / sum-check for coNP (LFKN/Shamir); not log-randomness PCP:** unconditional and probabilistic, with statistical soundness. Under H they are not needed.
  IVC/SNARKs need cryptographic assumptions and are EXCLUDED from an unconditional proof (mission rule).
- **PC / IPS:** see T125. IPS lower bounds imply VP != VNP, not P != NP.

## 5. Joint compression and recursion (mission sec. 8): BARRIER, PROVED
- T128.R (relativization of the whole chain). Each step of C -> J -> W_C -> E_C -> π_C relativizes:
  - J is in FP^{Sigma_2^A};
  - circuit simulation works with A-gates;
  - E_C is an A-circuit;
  - P_A is a Cook-Reckhow system relative to A.
  The time hierarchy and the PH collapse also relativize.
  Baker-Gill-Solovay [R] gives an oracle A (e.g. PSPACE-complete) with P^A = NP^A.
  Hence H^A holds together with all relativized lemmas. So the chain plus hierarchy CANNOT derive a contradiction from H.
  If it did, it would refute the true statement P^A = NP^A.
- Algebrization [R, Aaronson-Wigderson]: arithmetizing E_C (T119, sum-check) gives at best an algebrizing argument, and algebrizing arguments cannot prove P != NP. So arithmetization alone does not escape the barrier.
- Recursion control: under H, the recursion "proof of the proof generation" collapses at level 1.
  The only nontrivial object is a proof that A is correct, i.e. a Pi_1 arithmetic sentence. That is not a finite resource object.
  A "resource-bounded fixed point" exists in the form "PV proves A correct". Its consequence would be that EF is p-bounded, which is OPEN and does not contradict H.
- Shared substructure: computation and proof share all structure (the proof is empty). Joint representation gives no stronger bound than separate representation. The answer to the mission's central question is NO, for this chain.

## 6. Diagonal flip (mission sec. 10): PROVED, with combinatorial core L5
- Let t* = min{t : K_t(T) = ∅}. It exists if CC(T) > s, since K_N = ∅ and K_0 = Circ_s ≠ ∅ (Lean `first_empty`).
- Let D = J(T, t*-1) and D* = D XOR [i = t*-1]. Then:
  - D(t*-1) ≠ T(t*-1);
  - D* = T on [0, t*);
  - no circuit in Circ_s agrees with D* on [0, t*). This is the Lean `diagonal_flip`, so CC(D*) > s.
- Upper bound: CC(D*) <= CC(D) + n <= s + n in the basis B2.
  - (x == a) for a constant a is an AND of n literals: n-1 gates, with literals absorbed into B2 gate types.
  - The XOR adds 1 gate.
  - In the De Morgan basis with counted NOTs: <= s + 2n + 3 (corrected after review). Status: PROVED (paper proof; not in Lean).
- Cost: t* is found by binary search with Sigma_2 queries (K_t is monotone), so it is in FP^{Sigma_2}, and in FP under H. Then D = J(T, t*-1), and D* is uniform.

## 7. Resource-preserving diagonalization (mission sec. 11): the one-bit route is REFUTED as a closure route; the strongest known mechanism is recorded
- REFUTED (proof): "s < CC(D*) <= s + n" is an UNCONDITIONAL theorem (sec. 6).
  Every mechanism that would make the upper bound incompatible with the lower bound would refute a true statement. So it cannot exist, with or without H.
  H can enter only through ANOTHER bound on the same object. H gives time bounds, never circuit sizes <= s for a function with CC > s.
  This kills the absorption, gate-reuse, T119-saving and self-reference variants of this route, all of which would make CC(D*) <= s.
- Strongest known diagonal mechanism [R, Kannan 1982]: Sigma_2 P ⊄ SIZE(n^k) for every fixed k. So H => P ⊄ SIZE(n^k).
  The exponential form is E^{Sigma_2} ⊄ SIZE(2^n / (2n)). Under H this gives a function in E with near-maximal circuit complexity, and then BPP = P via [R, Impagliazzo-Wigderson]; that also follows from H directly.
  Our sec. 6 construction is the succinct, prefix-local version of this mechanism: from any succinct C with CC > s, H computes in poly time an explicit function D* with CC in (s, s+n].
  All of these are CONSEQUENCES of H and consistent with it. By T128.R they relativize, so none can contradict H.
- MINIMAL BREAK POINT (unchanged from T127.B(b), now confirmed from a second direction): every closure needs a NON-RELATIVIZING and NON-ALGEBRIZING step.
  The present architecture (jump, W_C, E_C, π_C, one-bit diagonal, three clocks) contains NONE. It is not repaired by adding arithmetization.

## 8. Three clocks (mission sec. 9), operational check (F08)
- Clock 1 is operational: the stream length N = T1, and W_C covers the time axis [0, T1).
- Clock 2 is operational only in the T126/T127 tableau lemma (clock_absorb). In this chain it is NOT operational. Everything is poly(m, n, s) under H, so there is no T2-scale object. REMOVED per F08.
- Clock 3 is not operational in this chain: the diagonal of sec. 6 costs FP^{Sigma_2}, not T3. REMOVED per F08.
- "A real reduction between the clocks" through joint compression: none. T128.R forbids a contradiction, and F13 forbids fixed exponents.

## 9. Streaming target (mission sec. 12)
The canonical J describes ONE encoding (MMW). T127.B(b) concerns ALL encodings. Joint compression adds no representation-independent transfer: it is a statement about canonical semantic states only.
Status of (40a)/QE*: OPEN. G0004: OPEN. G0005: OPEN. Its acceptance condition (fail for the oracle) is met by nothing new here.

## 10. Filters F01-F15 (summary)
- F01: D* is a parity-free construction; constants, projections and parity are unaffected. The measure "CC around s" is exact, so there is no false lower bound.
- F02: there is no new property. Kannan's argument is non-natural (it is a diagonal, not a large property).
- F03: J, W_C and E_C are Case II, in PH => FP under H. L(C) is Case I.
- F04: not applicable (there is no cut argument).
- F05: the MMW oracle algorithm is exactly J, so nothing excludes it. Pass.
- F06: everything RELATIVIZES. This is the main barrier (T128.R).
- F07: k is unknown and the encodings are not all covered. Recorded.
- F08: clocks 2 and 3 are removed in this chain.
- F09: E_C is explicit (it is not a succinct SAT instance). Pass.
- F10: P_A soundness = correctness of A. Recorded.
- F11: D* costs n extra gates, all counted. Pass.
- F12: the succinct input C is kept throughout. For arbitrary T, J needs the stream itself (MMW).
- F13: fixed-exponent bounds cannot be derived from H. BARRIER.
- F14: no circularity. The chain proves consequences of H and never assumes P != NP.
- F15: state reconstruction, run consistency and algorithm correctness are kept separate (sec. 3, sec. 4).

## 11. Outcome
- Sec. 1 (1)-(5): PROVED.
- Sec. 6: PROVED.
- Joint compression as closure: BARRIER (T128.R).
- One-bit diagonal as closure: REFUTED.
- H128.1: OPEN.
- Minimal break point: a non-relativizing, non-algebrizing step against all encodings (T127.B(b)).
- Independent review: PENDING.

## 12. Independent review (2026-11-29, separate agent, read-only, Lean recompiled) and binding corrections
Verdicts:
- CONFIRMED: sec. 1 (3)/(4), the BGS core of T128.R, the existence of t*, CC(D*) in (s, s+n] (B2), the binary search, the sec. 7 refutation (narrow scope), and the Lean fidelity (L5 core; no sorry; standard axioms).
- GAP (fixed below): sec. 1 (2), sec. 1 (5), sec. 3 E_C, and the algebrization claim.
- WRONG (fixed in place): the F13 label and the De Morgan count.
Corrections:
- (1) C_i = J(T, ib) holds for i >= 1 only. The last partial block needs a Stream-Merge query with |y| < b.
  Correction (c) is SOFTENED: the sec. 1 sketch canonicalizes via "for all C'' < C' not consistent".
  MMW's own Thm 1.2 proof is already adaptive ("O(t) sequential calls"), so Sigma_3 there is loose. That is not a new insight.
- (2) H is fixed as "Sigma_2-SAT in DTIME(L^k)". If H = "SAT in DTIME(n^k)", the Sigma_2 cost is n^{O(k^2)}.
  coNP-hardness: for fixed s (s = 0), C = F AND y AND z is ≡ 0 iff F is unsat.
- (3) F13 is not a theorem. If P != NP, "H => any bound" is vacuously true. The correct reading is that THIS argument yields no fixed exponent.
- (4) E_C fixes:
  - ⊥ is a valid encoding, and U(⊥, ·) = ⊥;
  - the validity clause applies to valid tau only;
  - W_C is indexed by block tau, so W_C(tau) = J(C, tau*b);
  - size O(|W_C| + |U| + b(m+n) + n^2).
- (5) De Morgan: s + 2n + 3, or s + O(n).
- (6) Sentence fix: "H implies NP = coNP outright; whether EF is p-bounded under H is open." The PCP claim is dropped.
- (7) The algebrization remark is HEURISTIC (not PROVED). T128.R holds for the chain WITHOUT the optional T119 arithmetization step.
  The oracle in T128.R is renamed O, because A denotes the SAT algorithm.
- (8) The sec. 7 REFUTED verdict concerns contradictions about CC(D*) only. All other contradictions are excluded by T128.R.
- (9) UNVERIFIED until read in the original: Cook 1975, Krajicek-Pudlak 1990, Kannan 1982 (the original is the stronger Sigma_2 ∩ Pi_2 not in SIZE(n^k)), Aaronson-Wigderson, Grochow-Pitassi, Impagliazzo-Wigderson.
