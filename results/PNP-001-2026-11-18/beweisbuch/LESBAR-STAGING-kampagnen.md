PROOF LEDGER of this problem (kept across missions; 20693 entries from 6376 missions). It records what is PROVED, what is only observed and what is open. RULE: a statement that is not PROVED or CITED here must never be used as an established premise. You may use it as an explicitly named OPEN ASSUMPTION - your result is then conditional on it.
PROVED (the proof tool supported them over their whole domain):
  - statement: Let L_* be a language with L_* notin E. If for some fixed k, L_* belongs to Sigma_k E, and P=NP implies Sigma_k E=E, then P != NP.
derivation: Assume P=NP. By the stated collapse, Sigma_k E=E. The assumed membership L_* in Sigma_k E therefore implie
  - T66 sec.10 Thm 10.1: for u'=Au, v'=Bv+h(Au)-Bh(u) with arbitrary h, w=v-h(u) satisfies w'=Bw, v_T=B^T(v_0-h(u_0))+h(A^T u_0) (also time-dependent A_t,B_t and towers). Thm 10.4: pulse h(u)=[u=e] on a primitive n-bit LFSR has Hankel rank exactly 2^n-1 over every
  - T66 sec.9 Thm 9.3: the absorbing halting observation a_t=[t>=tau] has infinite Hankel rank exactly tau+1 over every field (anti-triangular submatrix, determinant +-1; Kronecker for the eventually-constant generalisation: rank tau+1 iff c != 0 and a_{tau-1} != 
  - T66 sec.9 Thm 9.1 (O(rC+M(r)(log r+log T)) for scalar observations with promised Hankel rank r via BM on 2r terms + Bostan-Mori, promise/field/uniformity audited) and Thm 9.2: if the promise r is computed in time t_rho then for the diagonal language t_rho + rC
  - T66 sec.8 Thm 8.1 (symmetric-square lift): V K-invariant of dim r over F_3 (any field), W=span({1} u {fg:f,g in V}); then dim W<=1+r(r+1)/2, K W<=W (K ring homomorphism), every h in W has h(F^t x) satisfying the order-dim W recurrence of char poly of K|_W (Cay
  - T66 sec.7 CORRECTION (owner order): Thm 7.1 holds for the GLOBAL nilpotency index r_g (period of the function-valued sequence, lcm over x), not per trajectory. Thm 7.1a (trajectory): a_T=g(F^T x) is purely periodic with p-power period iff Newton coefficients D
CONDITIONAL (verified steps resting on open assumptions):
  - NONLINEAR/BOOLEAN FORM OF THE QUOTIENT IDENTITY (owner derivation, checked). (i) S=F[x], R=S[z], ideals I_i of R: the module theorem of 18308 applies with pi:R->R/S (S-linear, kernel S); (sum I_i)∩S / sum(I_i∩S) = A/B, i.e. it compares the elimination ideal of
  - CORRECTION to 18312 (2): over F2 a valid certificate sum a_i f_i=1 has, at every point, an ODD number of active summands (a_i f_i=1); exactly one active summand is the special case of a choice function. Choice functions embed injectively into certificates (sig
  - NEW DERIVATIONS (own, instance-verified; novelty vs literature unchecked). (1) h is a Boolean-pivot algebraic-Morse contraction: on the region b_i f_i the constraint f_i is a unit so the pair cancels; elsewhere f_i=0 and e_i survives; critical cells exist only
  - ELEMENTARY IDENTITIES (verified independently; not cited, not claimed new). R=F2[x]/(x_i^2-x_i) is a Boolean ring (every element idempotent). D=prod(1-f_i) is the indicator of V(f), idempotent; E=1-D idempotent; DE=0; R=DR+ER; b_i=prod_{j<i}(1-f_j) gives b_i-b
CITED from the literature (not machine-checked here):
  - Marker sentence number 0 of the synthetic service check carries no mathematics. Marker sentence number 1 of the synthetic service check carries no mathematics. Marker sentence number 2 of the synthetic service check carries no mathematics. Marker sentence numb
  - Marker sentence number 0 of the synthetic service check carries no mathematics. Marker sentence number 1 of the synthetic service check carries no mathematics. Marker sentence number 2 of the synthetic service check carries no mathematics. Marker sentence numb
  - Marker sentence number 0 of the synthetic service check carries no mathematics. Marker sentence number 1 of the synthetic service check carries no mathematics. Marker sentence number 2 of the synthetic service check carries no mathematics. Marker sente. Depend
  - Provenance semirings: N[X] is the universal commutative semiring and semiring homomorphisms commute with positive relational algebra; hypergraph categories; factor graphs; FAQ InsideOut O~(N^faqw) (Green-Karvounarakis-Tannen 10.1145/1265530.1265535 (Crossref o
  - KNOWN_COROLLARY (owner novelty check): gap multiway decomposition - independent aligned blocks f_j, local exact tests C(f_j)<=s+c combined by AND, decides Gap-MCSP[s,t] when t>d(s+c+1); direct consequence of Shannon decomposition and monotonicity of circuit co
  - Nilpotent groups: a language is recognised by non-uniform automata over a nilpotent group of class m and exponent q iff by a degree-m polynomial over Z_q^k (subword counting); no AND at any size; equivalent length O(n^m). Our unitriangular degree lemma is the 
  - Exact De Morgan formula size of PARITY_n for n=2^l+k, 0<=k<2^l is n^2+k*2^l-k^2 (relayed; statement not read). Own check: equals the unit-weight XOR-tree optimum 4^l+3k2^l for all 2<=n<3000; supersedes the T73 range n^2<=L<=... (T. Lee, A New Rank Technique fo
  - Weighted XOR-tree optimisation min sum w_i 2^{d_i} with the greedy merge of the two smallest into 2(a+b) is the exponential-cost generalisation of Huffman coding (prior art). Our T72 Thm 7.1 / T73 6.4 proofs are re-derivations; greedy = optimum over all binary
  - OPS21 (ToC v017a011, abstract-page theorem, numbering as Thm 1.4 unconfirmed): exists c>=1; if exists eps>0 such that for every small enough beta>0 Gap-MCSP[2^{beta n}/(cn), 2^{beta n}] notin Circuit[N^{1+eps}] then NP notsubset Circuit[poly] (hence P != NP) (
  - Thm 4.1, Thm 5.4, Cor 6.2 of the owner's paper (as stated there). PAPER SETTING: G=(V,E) finite graph, F field, K subspace of F^I, blocks I_v; pi_X: K -> prod_{v in X} F^{I_v}. (R) rank pi_X >= d|X| for all X subset V; (L) z,z' in K with z|v != 0 != z'|v => su
HYPOTHESES on file, not proved:
  - For deterministic one-pass transducers with fixed suffix and list outputs of size at most b, the number of post-prefix states is at least ceil(|g(X)|/D_b), where D_b is the sum of the b largest counts of g-values related to any output symbol.
  - For every n,s and prefix level t, the number d_t of distinct residual functions of EXT_{n,s} is at most 2^{poly(s,log n)}; if true, the one-hot residual transition lemma gives a transition circuit of size at most 2^{poly(s,log n)}, though this is not necessari
  - Some independently surviving SLOT FORWARD or D7 result can be instantiated as a transcript generator for L_* with outer transcript length 2^{O(m)}, induced query count and generation time 2^{O(m)}, query length O(m), and a fixed-level checker for each claimed 
  - For any deterministic one-pass transducer, fixed suffix z, finite input set X, list output L(x) of size at most b, and relation R such that each x is R-related to some y in L(x), if each output y is R-related to at most a elements of X, then each post-prefix s
  - For every finite language F subset {0,1}^N and each layer, the minimal update gate count among one-hot live-prefix membership encodings is at most L_{t+1}, and this sharper bound is attained by some languages/layers under the specified AND/NOT basis.
  - For a finite set X and a relation R between g(X) and output symbols, let d(y)=|{v in g(X):(v,y) in R}| and let D_b be the sum of the b largest d(y). In any deterministic one-pass transducer with a fixed suffix, if each x outputs at most b symbols and its list 
REFUTED:
  - Proposed coupling 'gate-ideal saturation / canonical selector structure forces small space for the selector' is refuted as a route.
  - T59 s7 R3 'no bound better than s*N'; T59 s10(1) 'affine selector => cost-free projection'; T59 s5 'equivalent forms MT/E.4/kappa~1'; T59 s10(4) 'single term'.
  - ERRATUM to Proofbook 17584 (construction text, not the representation theorem). The AND gadget as written there, EO(t,u,~a), EO(t,v,~b), EO(u,v,w) with fresh Boolean t,u,v,w, has a unique internal extension for every input (4/4) but computes XNOR(a,b), not AND
  - D6 (seq 16770) counting claim: 'reused gates with d_g <= N^{1-beta-eta} contribute <= N^{-2eta}, so only wide reused gates survive the restriction' - REFUTED. The per-gate bound Pr <= p^2 d_g^2/2 is right; the number of narrow reused gates is not bounded. Coun
APPROACHES already examined (do not repeat one without a new idea):
  - None -> None
  - None -> None
  - None -> EXHAUSTED: TURN_LIMIT
  - None -> None
  - None -> None
  - None -> None
  - None -> EXHAUSTED: TURN_LIMIT
  - None -> None
NUMERICAL EVIDENCE on file: 3595 entries (finite cases; they prove nothing about all cases). Latest: None
OPEN RESEARCH QUESTIONS (derived from this ledger; questions, not facts):
  - Q-3e39eb588c [MISSING_PROOF, PURSUED] PRIORITY (owner 2026-11-30, PROOF-SPACE SLOT BRIDGE): Bridge both fronts and the direct routes: take statements produced by SLOT BACKWARD (needed) and SLOT FORWARD (derivable) and the D7 direct routes outside Search-MCSP
  - Q-ab188e6912 [MISSING_PROOF, PURSUED] PRIORITY (owner 2026-11-30, PROOF-SPACE SLOT FORWARD): Forward proof from all surviving own results: systematically combine 2-3 surviving graph results (different documents/mechanisms) and derive new statements; prefer c
  - Q-bb62d9ea21 [MISSING_PROOF, PURSUED] PRIORITY (owner 2026-11-30, PROOF-SPACE SLOT BACKWARD): Backward proof from the EXPTIME contradiction: L_* in DTIME(2^{m^2})\E, and under P=NP E=NE=Sigma_kE. Determine the weakest statements S (in any of the five resourc
  - Q-05e1188990 [MISSING_PROOF, PURSUED] PRIORITY (owner 2026-11-30, FINAL SYNTHESIS, contract /root/contracts/PNP-001-FINAL-SYNTHESIS-G1-G2-2026-11-30.md, direction D8 SYNTHESIS): Combine at least two PROVED theorems from different documents (graph seqs or T-n
  - Q-d0a077b90b [MISSING_PROOF, OPEN] PRIORITY (owner 2026-11-30, FINAL SYNTHESIS, contract /root/contracts/PNP-001-FINAL-SYNTHESIS-G1-G2-2026-11-30.md, direction D7 DIRECT): A route to P!=NP that uses neither B nor Search-MCSP (Search-MCSP is sufficient, no
STOPPED BRANCHES (no new information after a bounded escalation; reopen only under the stated condition):
  - RECON-REMAINDER Route G (owner 2026-11-23, target (8)): PIT, GCT, permanent/determinant, algebraic natural proofs, Williams-type transfers, algebraic vs Boolean -> reopen if: A source-checked polynomial-size conversion preserving the Boolean-cube identity predicate, together with a transfer theorem matching its ex
  - CLOSURE (owner 2026-11-26) O*-CE: Core obligation O* of route M (results/PNP-001-2026-11-26/closure/PNP-001-PROOF-CLOSURE-REPORT.md (FruitStack-Eval branch cc/p -> reopen if: None
  - COMPRESS-D (owner 2026-11-28) TIME-BOXED EXCESS QUESTION (subordinate): does f(J)=2r(J)-|J|>=0 with unique S(x) force e* >= c*s for circuit-evaluation systems?  -> reopen if: Obtain exact definitions of J, r(J), S(x), e*, s and a circuit-specific derivation of a surplus-to-overlap bound strong enough to apply S000
  - COMPOSE (owner 2026-11-28, pure composition) VERIFY (independent, other model family than the proposer; derive and compute yourself, do not read the proposer's  -> reopen if: The desk assigns an unpursued COMPOSE question or makes an eligible independent review available.
NEXT PROOF GAP: Prove or refute this open assumption: 18308  (a verified step rests on it: proving it turns a conditional result into a proved one)