# T125 - Proof systems x SAT speed-up x Exact-One over F_3 (owner, 2026-11-29): checks, one correction, one obstruction (Opus 5.5, 2026-11-29)

Check script: checks/T125_exact_one_f3_rank_check.py. 400 random positive 1-in-3 instances (m <= 12), all passed:
- clause equivalence x_i + x_j + x_k = 1 (F_3) <=> exactly one;
- m <= 3r (max d/m observed = 2/3, so the bound is attained);
- 2^d enumeration count = brute-force count (289 SAT, 111 UNSAT);
- F_3 certificate checked pointwise on 46 UNSAT instances.

## 1. Owner's statements, checked
- Cook-Reckhow [R]: a p-bounded propositional proof system exists <=> NP = coNP. Owner's reading correct.
  Under P=NP such a system exists, but not every concrete system has short proofs.
- Exact-One as Ax = 1 over F_3: correct. Hardness lies in the restriction to {0,1}.
- m <= 3r: CORRECT. Every row in the span of r basis rows has support inside the union of their supports (<= 3r variables).
  So d = m - r <= 2m/3 and #SAT is in O(2^{2m/3} poly). The owner rightly does not claim a record: exact 3-SAT is known in
  ~1.1^n [R, Wahlstroem-type bounds, from memory].
- Residual = AND of conditions [p_i(z) != 2] with p_i affine over F_3: an AND-of-MOD_3 circuit (depth 2, ACC^0). Correct.
  Williams' ACC-SAT [R] gives 2^{d - d^eps}. The composition is correct as an algorithm.
- Certificate 1 = sum_a 2 delta_a(z) Q_{i(a)}(z) mod <z_j^2 - z_j> over F_3, with Q = p^2 - p: CORRECT.
  At a Boolean point exactly one delta_a is 1, and 2 * Q = 2 * 2 = 1. But it is the truth-table (brute-force) certificate of
  size 2^d, with no compression. In IPS terms it is the trivial upper bound. Grochow-Pitassi [R]: superpolynomial IPS lower bounds
  imply VP != VNP. The external VP != VNP results do NOT give IPS lower bounds (wrong direction).

## 2. Correction to owner sec. 5 ("the decisive transfer to P != NP")
Williams' algorithmic method turns a nontrivial SAT algorithm for a class C (2^n / n^{omega(1)} for poly-size C) into
NEXP not in C, and for C = P/poly into NEXP not in P/poly [R, Williams 2010/2011].
That is a circuit lower bound for NEXP. It does NOT imply P != NP; it does not even imply NEXP != EXP or P != NP in any known way.
So the chain "Exact-One translation + ACC-SAT => P != NP" is not a sufficient chain. At best it gives NEXP not in P/poly,
which is a different target (neither B nor P != NP).

## 3. Obstruction to the required translation (new here; elementary, uses Razborov-Smolensky [R])
Owner's requirement: a resource-preserving translation of general circuits C (n inputs) into Exact-One systems with
d <= n + o(n^eps) free binary coordinates.
- Functional form (the free coordinates contain the inputs x, plus s = o(n^eps) extra free bits). Then
  C(x) = OR over the 2^s extra bits of AND_i [p_i(x, w) != 2], an AC^0[3] circuit of depth 3 and size 2^{o(n^eps)} poly(n).
  Take C = PARITY (linear size). Razborov-Smolensky: depth-k AC^0[3] circuits for PARITY need size exp(Omega(n^{1/(2(k-1))})).
  For depth 3 that is exp(Omega(n^{1/4})). So for eps <= 1/4 the functional translation is IMPOSSIBLE, unconditionally.
- Non-functional form (only satisfiability preserved, free coordinates unrelated to x). This is a fine-grained reduction
  Circuit-SAT(n) -> AND-MOD_3-SAT(n + o(n^eps)). Not refuted here. If it existed, Williams would give Circuit-SAT in 2^{n - n^{eps'}},
  hence NEXP not in P/poly (sec. 2), still not P != NP.
- Where d grows (owner's own diagnosis, made precise): an XOR or AND gate output is uniquely determined by its inputs, but not
  F_3-affinely. Each such gate adds free coordinates. By the PARITY argument, any encoding with o(n^eps) extra free coordinates
  per circuit must fail for XOR-heavy circuits.

## 4. What survives (hypotheses)
- H125.1 (rank as a proof-complexity measure). For UNSAT Exact-One systems, the F_3-rank deficit d bounds the size of the
  truth-table certificate (2^d). Test: is d a lower bound for some natural proof system on these instances?
  Candidates: degree in Polynomial Calculus over F_3, where linear algebra is free (Gaussian elimination is degree-1).
  Expected: PC-degree lower bounds via expansion are classical [R]. The new content would be a relation of those bounds to d.
- H125.2 (joint compression of algorithm and proof, owner's main idea). Under P=NP, Cook-Reckhow gives some p-bounded proof system
  S. Combined with T122: a certificate is a public transcript, so its length is bounded below by the transcript lemma for every
  cancellation-free S. Algebraic systems (IPS) may use cancellation. Test: does the T118 six-party motif give a separation between
  cancellation-free (Resolution-like) and algebraic (IPS-like) certificates of the same EQUALITY constraints?
  Expected yes: rank vs nondeterministic cover. That would be a proof-complexity reading of 155/72 and the transcript lemma,
  not a step to P != NP.
- Relation to target B: none direct. A one-pass streamer over a truth table is not an Exact-One system. Record as a side route.
