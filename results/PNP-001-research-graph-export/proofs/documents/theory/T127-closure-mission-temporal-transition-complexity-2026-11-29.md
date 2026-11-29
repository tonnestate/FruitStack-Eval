# T127 - Closure mission "Temporal Computational Complexity" (owner, 2026-11-29): results, break point (Opus 5.5, 2026-11-29)

Register check: T120-T126 are taken. The files verify-T120..T123*.py from another session are a NAME COLLISION with
T120-T123 here; they have different content. This note is T127. Status words: PROVED / CONDITIONAL / REFUTED / OPEN.
Nothing here is INDEPENDENTLY VERIFIED by a second party.

## 1. Temporal Lower Bound Lemma (owner sec. 5): PROVED, classified as KNOWN CONSEQUENCE
Setting: D in DTIME(T3) \ DTIME(T2) [time hierarchy, R], machine M, L_x(t, i), s_M(x) = min circuit size of L_x.
Claim (general B): let B be time-constructible with n^3 <= B(n) and B(n)^c = o(T2(n)) for every fixed c (B = T1 is allowed).
Under H, infinitely many ACCEPTED x have s_M(x) > B(|x|).
Proof:
- (i) R(x, C, t, i) checks three things: the input row equals x and the blank tape; the window rule of M at (t, i); and the accept state in the last row.
  If R holds for all (t, i), C equals the true tableau (induction on t). So accepting C exists iff x in D. Rejected x need no circuit.
- (ii) L' = {x # 1^{B(|x|)} : exists C, |C| <= B, for all (t, i) R} is in Sigma_2 P, since (t, i) has O(n^3) <= B bits.
- (iii) Under H, a Sigma_2-complete problem is in DTIME(m^c) for a FIXED c, so L' in DTIME(B^{O(1)}).
- (iv) If all but finitely many accepted x had s_M(x) <= B, then D = L' up to a finite table. So D is in DTIME(B^{O(1)}), which is in DTIME(T2). Contradiction.
Classification: this is the padded form of "H => EXP tableaux are not compressible" (Karp-Lipton-Meyer style [R]). It is the same as T126 L126.1/L126.2 and T124.
It is not a new theorem. Direction: it is a CONSEQUENCE of H, so by itself it can never contradict H (T126 sec. 2).

## 2. Universal (temporal) blow-up widths (owner sec. 7/8): formula CHECKED, the proof is from the literature
checks/T127_blowup_width_check.py computes exact subset-DP treewidth and pathwidth.
It covers 8 base graphs (paths, cycles, K3, star, K4-e, tree) with m in {2, 3, 4} and 22 instances up to 16 vertices.
Result: tw(G[K_m]) = m(tw(G)+1) - 1 and pw(G[K_m]) = m(pw(G)+1) - 1 hold in all 22 cases, with 0 mismatches. For m = 2^k this is the owner formula.
Status: CONDITIONAL on the literature proof (lexicographic product with K_m; Bodlaender et al. [R, from memory, not read here]). Finite check only.
The owner's caveat holds. Widths are representation measures. USCCL-COST stays REFUTED (K_{a,b}, K_n/K_4, prisms). The widths give no time bound.

## 3. State factorization (owner sec. 12): information routes are REFUTED for general algorithms
- Myhill-Nerode residual classes of prefixes are the exact state factorization for decision MCSP (G0010: standard).
  For search MCSP, the classes are refined by the sets of admissible outputs.
- PROVED from MMW Thm 1.2 [R]: an oracle streamer with poly(n) space exists. So the residual factorization needs only 2^{poly(n)} classes, UNCONDITIONALLY.
  Every lower bound that counts states or counts information (T82, T122 transcript, Chevalley-Warning beyond affine) is therefore
  incapable of B for general algorithms. The affine Chevalley-Warning bound stays valid for affine U. It does not exclude the oracle
  algorithm, because that U is not affine. So it passes the locality acceptance condition, but only as a restricted-model bound.

## 4. Main result: B reduces to ONE explicit update function (sharpening of G0004/G0005)
Let E* be the state encoding of the MMW Thm 1.2 streamer and U* its update map (state, bit, t) -> state.
U* is in FP^{Sigma_3 P} [R, MMW Thm 1.2].
T127.A (PROVED, elementary): B => [U* not in FP] => P != NP.
- B => [U* not in FP]: if U* were in FP, E* would be a poly-space, poly-update streamer, contradicting B.
- [U* not in FP] => P != NP: H gives FP^{Sigma_3 P} = FP.
Reading: "U* not in FP" is a sufficient target that is WEAKER than B. It fixes one encoding instead of all encodings, so it is admissible under the owner rule.
It is exactly the internal content of the MMW Thm 1.3 proof, so it is known implicitly, not new.
T127.B (barriers, PROVED):
- (a) The statement "U*^A not in FP^A" is false for A = TQBF. So every proof of T127.A's middle statement is NON-RELATIVIZING.
- (b) The owner's sec. 14 question "which property of real computation does a free oracle transition lack" has an exact answer
  for this target. The property must separate FP from FP^{Sigma_3 P} on the fixed function U*. Every candidate invariant mu must satisfy
  mu(FP functions) small and mu(U*) large. That is a P-vs-PH separation for one explicit function, which is the SMALLEST BREAK POINT found.
- (c) Locality [R, Chen-Hirahara-Oliveira-Pich-Rajgopal-Santhanam]: mu must not hold for circuits with small-fan-in Sigma_3 oracle gates,
  because U* has them.

## 5. Temporal iteration (owner sec. 6/9/12): what "time" adds
J_A(C, t) := state after t steps of a poly streamer A on tt(C), where |C| <= n^2.
J_A is in PSPACE for every poly-space A (simulate t <= 2^n steps). For a GENERIC poly circuit U, iterating 2^n times is PSPACE-complete
[R, succinct iteration]. So "efficient jump operators" are equivalent to P = PSPACE in general. H does not give P = PSPACE.
- H127.1 (OPEN, the real temporal object): under H, is J_{A*}(C, t) in FP for A* = (E*, U*)?
  If yes, the time dimension adds nothing for the canonical streamer.
  If one could show J_{A*} is PSPACE-hard for EVERY correct poly streamer, then H => P = PSPACE would be forced. That is still no contradiction,
  but it is a first time-sensitive consequence. The test is cheap on small (n, s): measure the circuit size of t -> J(C, t) for the exact residual automaton.
- T119 temporal (owner sec. 9): stacking t steps z_{j,t} = a b gives formal degree up to 2^t. Over F_2 on {0,1}^n the degree is <= n,
  so degree growth is NOT a time measure (REFUTED as a lower-bound measure). Jump operators are the T5 object above.

## 6. SAT algorithm as proof generator (owner sec. 10)
Covered in T125: Cook-Reckhow is CORRECT; the EF simulation does not follow (owner correct); Williams gives NEXP not in C, not P != NP.
Easy witness [R, IKW]: NEXP in P/poly => NEXP = EXP = MA. Under H, MA = P, so H & NEXP in P/poly => NEXP = P, contradicting hierarchy.
So H => NEXP not in P/poly. That is the T123/T126 pattern again (a consequence of H, not a contradiction).

## 7. Status table for this mission
- Temporal Lower Bound Lemma: PROVED (known consequence).
- Blow-up width formula: CONDITIONAL (literature) + finite check 22/22.
- Information / state-count routes to B: REFUTED for general algorithms.
- T127.A (B => U* not in FP => P != NP): PROVED. Middle statement: OPEN, must be non-relativizing and non-localizing.
- H127.1 jump complexity under H: OPEN.
- Closure (complete chain to P != NP): NOT ACHIEVED. Smallest break point: T127.B(b).
