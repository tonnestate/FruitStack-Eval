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
Reading (binding addendum sec. 1/5): this is NOT progress and NOT a replacement of B.
"U* not in FP" is a Case-II quantity (F03): a PH function that H puts in FP. Proving it is a P-vs-PH separation for one function, which is an almost-equivalent reformulation.
It is the internal content of the MMW Thm 1.3 proof, so it is known implicitly. It is recorded only as the MINIMAL BREAK POINT.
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

## 8. Binding addendum (2026-11-29): Lean, filters, outcome
Lean (formal/temporal/Temporal.lean, Lean 4.35 + Mathlib) compiles with no sorry. `#print axioms` shows only propext, Quot.sound and Classical.choice.
- compress_barrier (Formalization A, abstract logic): L4, under ComplexityModel.collapse.
- temporal_lower_bound_abstract / _T1 (Formalization B, conditional computational): L4.
  Imported assumptions: DTIME monotonicity, the PH collapse, and hpad (padding + Sigma_2 encoding + tableau uniqueness + H). The hierarchy enters as the hypothesis D not in DTIME(T2).
  The infinitely-often conclusion is derived from the finite-exception contradiction (Set.Infinite := not Finite), as required.
- clock_absorb ((n + 2^n)^c <= 2^(n^2) for n >= c+1): L5. It is pure arithmetic, fully verified.
- Complete computational formalization: L0 (NOT STARTED). Mathlib has no DTIME/P/NP/Sigma_2/tableau model.
Lemma novelty: KNOWN CONSEQUENCE (padding + Karp-Lipton-Meyer pattern). There is no novelty claim.

Filters F01-F08 applied to the surviving candidates:
- USCCL-LIN widths (tw/pw of G[K_m]):
  F03 Case I (representation-dependent; H does not bound them).
  F01: PARITY and IP have small circuits but can have large widths in suitable bases, so width => time is invalid (USCCL-COST refuted).
  Outcome: BARRIER for any time use. Valid as a structural statement only.
- QE* / (40a) / G0004 (update time):
  F04: cut/state arguments are capped (sec. 3; MMW Thm 1.2 gives poly states).
  F05: the MMW oracle U* is fine; the candidate must fail for it.
  F06: the middle step must be non-relativizing (T127.B(a)).
  F07: the target needs ALL exponents and ALL encodings. Outcome: OPEN; smallest form = T127.B(b).
- T119 / temporal evaluator (degree, affine reduction):
  F03 Case I/III. F01: degree over F_2 is <= n for everything, so it is not a time measure.
  Outcome: REFUTED as a lower-bound measure; valid as an exact representation.
- Chevalley-Warning affine bound:
  F05 passes, because it does not apply to the nonlinear U*. F07 fails as a target: it covers affine U only.
  Outcome: BARRIER (restricted model). Not a replacement for B.
- Temporal tableau lemma / COMPRESS:
  F03 Case II. A consequence of H, so it cannot contradict H.
  F08: the clocks are operational here (clock_absorb is the actual inequality). Outcome: PROVED; BARRIER for the COMPRESS route.
- Jump complexity H127.1:
  F03 Case II/other (PSPACE-level iteration). F08 is operational (time = number of iterations).
  Registered hypothesis, OPEN; a finite test may only check it on exact residual automata.

Smallest surviving computational obligation: T127.B(b). It is an invariant mu with mu(uniform poly-size update circuits) small and mu(every correct search-MCSP[n^2] update) large, for all encodings and all exponents.
That invariant must be non-relativizing (false relative to TQBF) and non-localizing (false for small-fan-in Sigma_3 oracle gates).
Its existence is OPEN. Outcome of this mission: MINIMAL BREAK POINT; no closure.
