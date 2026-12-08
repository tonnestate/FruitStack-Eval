# T120 - Owner uploads 2026-11-29 (cycle synthesis, static overlap): HC-set-indicator control, overlap transfer, quantifier obligation (Opus 5.5, 2026-11-29)

Uploads: check.py, results_2.json, static_overlap.py, static_overlap_results.json. Copies are in checks/owner_2026-11-29/
(output path patched; run isolated with python3 -I). Reproduced exactly:
- check.py: {graphs 4676, gluing_checks 9352, soft_checks 200, monotone_masks 4112, monotone_projection_checks 68,
  circuit_trials 240, truth_table_points 10036, violations 0}.
- static_overlap.py: {circuits 240, assignments 10072, stored_gate_contexts 1915, max_k 4, violations 0}.

External bound, now read in the original ([HC] Thm 1.1, openai/math 2026-11-24, not human-checked).
For every characteristic and N >= N0: L_F^{[N]}(HC_N) >= exp(c (log N)^2/(loglog N)^2); the same for Per_N if char != 2.
L^{[N]} is the DEGREE-COMPONENT BORDER SIZE: the least circuit size whose degree-N output component has HC_N in its Zariski closure.
Other degree components are arbitrary. The owner's quoted bound is CORRECT (it was marked unverified in T93 sec. 16 / T118).
Everything below that uses it is CONDITIONAL on [HC] Thm 1.1.

## 1. What the uploads contain (read in full)
- (a) Cycle elimination. All (m-1)! candidate Hamiltonian cycles are threaded as one nilpotent cycle of length N_w + 1. The Schur
  complement onto the candidates present in g is again a cycle (exact), and it is consistent under two-stage elimination
  (gluing a > g). Weighted form: the path transfer with row weights q_C = 1 - w_C gives prod_C (1 - w_C).
  With w_C = x^C this is 1 - h on the cube: the Boolean EXISTS of HAM as an iterated product, an ABP of length (m-1)!.
- (b) Monotone slice control. f on 2M variables (M = number of arcs) is a slice function: 0 below the M-slice, 1 above, and on
  the slice 1 iff (x,y) is not a transversal or x is a Hamiltonian cycle. f is monotone and in P. Its degree-M coefficients after
  y = 1 satisfy Q - e_M + prod(x+1) = HC (checked for n <= 3).
- (c) Multilinearisation by overlap splitting. From a Boolean NOT/AND/OR/XOR circuit, the exact multilinear (subset-zeta)
  polynomial is computed by Shannon expansion on the variables shared by the two children of an AND. Static version: ancestor
  overlap sets B_g with k = max |B_g|, one stored context per (gate, assignment of B_g).

## 2. Consequences (analysis here)
- C1 (HC-set-indicator control; elementary + [HC] Thm 1.1). Let g(x) = [x is exactly the arc set of a Hamiltonian cycle].
  g is in P unconditionally (check in/out-degree 1 and one cycle). Every HC arc set has exactly N arcs, so the Moebius coefficients
  vanish below degree N and equal g(1_S) at |S| = N: [ĝ]_N = HC_N over every field, INCLUDING char 2.
  So any map "Boolean circuit of size s for f => algebraic circuit for ĝ_f (or for any polynomial with the same degree-N component)"
  of size poly(s) contradicts Thm 1.1. Hence T50 MT, read as a general principle, is FALSE under Thm 1.1.
  This control is stronger than the matching control (T93 16.2): it needs no permanent and also bites in char 2.
  The owner's slice function (b) shows the same for MONOTONE Boolean circuits.
  Consequence for T119/H16.3: char 2 is no escape from the control; add g and f(b) to the control classes (H_n, H'_n, NOR, matching).
- C2 (what a transfer may use). Under P=NP both h (HAM) and g have poly-size circuits, and [ĥ]_N = [ĝ]_N = HC_N.
  So no transfer whose only premise is Boolean circuit size, and no property of the degree-N component, can separate h from g.
  The only difference is h = EXISTS-closure of g: h(x) = OR_{T <= x} g(1_T). A transfer must use that P=NP collapses the EXISTS in
  this closure. The algebraic counterpart of the EXISTS is the sum sum_T g(1_T) x^T (VNP).
  Obligation QT (quantifier transfer): "Boolean EXISTS over this closure poly-time => the algebraic sum has poly-size
  (degree-component border) circuits". Since HC is VNP-complete, QT for this closure is equivalent to "P=NP => HC_N has small
  degree-component circuits". REFORMULATION, not a reduction (memory rule). But it is the precise remaining content of the
  MT/O-ML line. Upload (a) is the concrete object: compressing the length-(m-1)! witness ABP prod_C (1 - x^C).
- C3 (overlap transfer; construction from upload (c), cost bound INFERRED from the code, proof to be written).
  A Boolean circuit of size s with static overlap k yields an algebraic circuit for its multilinear polynomial of size about
  s * 8^k * O(k): per gate 2^{|B_g|} contexts, per AND context <= 2^{|J|} * 2^{|extra|} terms, delta factors of <= k linear forms.
  With C1 and Thm 1.1: every Boolean circuit of size s for g (or for f(b)) has overlap
  k >= Omega((log N)^2/(loglog N)^2) - O(log s). For poly-size circuits that is superlogarithmic.
  This is a conditional STRUCTURAL lower bound on Boolean circuits for an easy function: the external algebraic bound transferred to
  a Boolean syntactic measure. Direction: algebraic-hard => Boolean-structure (consistent with H16.1). Novelty not claimed;
  Shannon-expansion multilinearisation is standard.
- C4 (target B). Overlap is a static, syntactic measure. For one-pass streamers (Streaming[poly,poly]) every state bit is a gate
  re-reading all earlier state, so k is huge, and C3 gives nothing for B directly.
  Possible use: a streaming-adapted overlap (variables shared across the update of one step only) combined with the T117 sec. 5
  degree test. Open.

## 3. Hypotheses (testable)
- H120.1 (overlap lower bound, explicit). Compute the minimum static overlap of small circuits for g at m = 3..5 (exhaustive search
  over small circuits is infeasible; use known circuits plus local search). Compare with the growth predicted by C3.
  Prediction under Thm 1.1: unbounded in m.
- H120.2 (witness-ABP compression). Upload (a) has length (m-1)!. Known exact algorithms (inclusion-exclusion, 2^m) give ABPs of
  length 2^m for prod_C (1 - x^C) on the cube [R, Karp/Bax-type inclusion-exclusion, from memory].
  Test: is there any family of witness-ABPs for HAM on the cube of length 2^{o(m)} whose degree-N component stays HC_N?
  By C1 this is forbidden for poly length (Thm 1.1). Between poly and 2^m: Thm 1.1 only excludes exp(c (log N)^2/(loglog N)^2).
  That gap is where QT lives.
- H120.3 (quantifier step localised). Write h = 1 - prod_C (1 - g_C) as an iterated Schur complement (upload (a), gluing exact).
  Does P=NP (search for C in poly time) allow eliminating all but poly-many candidate nodes while keeping the degree-N component?
  The control: the same elimination applied to g's closure is the same object, so the step must use the search oracle, not
  circuit size. Black-box limit (T119 sec. 2, owner): existence queries alone cannot fix sums.
