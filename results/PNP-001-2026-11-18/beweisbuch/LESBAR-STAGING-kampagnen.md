PROOF LEDGER of this problem (kept across missions; 20071 entries from 6203 missions). It records what is PROVED, what is only observed and what is open. RULE: a statement that is not PROVED or CITED here must never be used as an established premise. You may use it as an explicitly named OPEN ASSUMPTION - your result is then conditional on it.
PROVED (the proof tool supported them over their whole domain):
  - T66 sec.10 Thm 10.1: for u'=Au, v'=Bv+h(Au)-Bh(u) with arbitrary h, w=v-h(u) satisfies w'=Bw, v_T=B^T(v_0-h(u_0))+h(A^T u_0) (also time-dependent A_t,B_t and towers). Thm 10.4: pulse h(u)=[u=e] on a primitive n-bit LFSR has Hankel rank exactly 2^n-1 over every
  - T66 sec.9 Thm 9.3: the absorbing halting observation a_t=[t>=tau] has infinite Hankel rank exactly tau+1 over every field (anti-triangular submatrix, determinant +-1; Kronecker for the eventually-constant generalisation: rank tau+1 iff c != 0 and a_{tau-1} != 
  - T66 sec.9 Thm 9.1 (O(rC+M(r)(log r+log T)) for scalar observations with promised Hankel rank r via BM on 2r terms + Bostan-Mori, promise/field/uniformity audited) and Thm 9.2: if the promise r is computed in time t_rho then for the diagonal language t_rho + rC
  - T66 sec.8 Thm 8.1 (symmetric-square lift): V K-invariant of dim r over F_3 (any field), W=span({1} u {fg:f,g in V}); then dim W<=1+r(r+1)/2, K W<=W (K ring homomorphism), every h in W has h(F^t x) satisfying the order-dim W recurrence of char poly of K|_W (Cay
  - T66 sec.7 CORRECTION (owner order): Thm 7.1 holds for the GLOBAL nilpotency index r_g (period of the function-valued sequence, lcm over x), not per trajectory. Thm 7.1a (trajectory): a_T=g(F^T x) is purely periodic with p-power period iff Newton coefficients D
  - T66 sec.7 (comp:koopman-lucas-period-duality, discovery mode): Thm 7.1 minimal period of T->g(F^T x) is exactly p^ceil(log_p r) for nilpotency index r (proof via Thm 6.2 + Lucas; 60 random unipotent systems + counters m=2..4 exact); Thm 7.2 K unipotent iff all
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
  - Some T68 O2 block-certificate interfaces may admit a fixed linear map A with affine input-dependent right-hand side and nullity O(log n), enabling polynomial-size selector composition by the fixed-matrix affine-fiber lemma.
  - For the canonical local verifier H_C of a deterministic fan-in-two circuit C, eliminating the verifier's gate-value witness by separately enumerating witness strings is unnecessary: existential projection over (suffix, gate values) has an explicit circuit of s
  - For SC_{n,s} witness-output transducers, the final-state cardinality bound alone does not imply a per-step update-gate lower bound; any such implication would need an additional constraint linking the fixed (S,D) encoding to transition complexity.
  - For L=Im(Eval_{n,s}) with k distinct circuit truth tables, its exact depth-tagged prefix automaton admits a state encoding of ceil(log2((N+1)(k+1))) bits, hence O(log N+s log(n+s)) bits under the standard circuit-count upper bound k<=2^{O(s log(n+s))}; this en
  - For some T68 O2 local-certificate relations, both consecutive-block invariants may admit Boolean rectangle factorizations with polynomially many terms and a polynomial-time computable compatibility matrix G_ab.
  - Some T68 O2 block certificates may expose, for each outer state x in their domain, a polynomial-size explicit list of polynomially many possible interface states y=g_j(x), making composition with a following circuit relation polynomial-size by bounded-list sub
REFUTED:
  - Proposed coupling 'gate-ideal saturation / canonical selector structure forces small space for the selector' is refuted as a route.
  - T59 s7 R3 'no bound better than s*N'; T59 s10(1) 'affine selector => cost-free projection'; T59 s5 'equivalent forms MT/E.4/kappa~1'; T59 s10(4) 'single term'.
  - ERRATUM to Proofbook 17584 (construction text, not the representation theorem). The AND gadget as written there, EO(t,u,~a), EO(t,v,~b), EO(u,v,w) with fresh Boolean t,u,v,w, has a unique internal extension for every input (4/4) but computes XNOR(a,b), not AND
  - D6 (seq 16770) counting claim: 'reused gates with d_g <= N^{1-beta-eta} contribute <= N^{-2eta}, so only wide reused gates survive the restriction' - REFUTED. The per-gate bound Pr <= p^2 d_g^2/2 is right; the number of narrow reused gates is not bounded. Coun
APPROACHES already examined (do not repeat one without a new idea):
  - None -> EXHAUSTED: TURN_LIMIT
  - None -> None
  - None -> None
  - None -> None
  - None -> None
  - None -> EXHAUSTED: TURN_LIMIT
  - None -> None
  - None -> EXHAUSTED: MODEL_SUPPLY_SILENT
NUMERICAL EVIDENCE on file: 3536 entries (finite cases; they prove nothing about all cases). Latest: None
OPEN RESEARCH QUESTIONS (derived from this ledger; questions, not facts):
  - Q-cabba769ee [MISSING_PROOF, OPEN] CLOSURE (owner 2026-11-28) Constructive merge-level elimination (T73, continues Q-e6509d0ab9). The bottom layers of the MMW tree are replaced exactly by fixed mux blocks; remaining depth ceil(log_d(N/b)); levels above Th
  - Q-1e4d5d7658 [MISSING_PROOF, OPEN] CLOSURE (owner 2026-11-26) REGEX-001 weighted reference reconstruction on the MMW merge tree (extends Q-8a5babaa8d; T72 sec.7). Unfolding the d-ary MMW tree (d = l/(100 s log s), l = s^c) costs N^{log_d F_m} where F_m is
  - Q-99bf5bbf32 [MISSING_PROOF, OPEN] CLOSURE (owner 2026-11-26) REGEX-001 simultaneous reference elimination on the MMW merge architecture (T72 sec.6). Collapse all affine regions of the Stream-Merge circuit simultaneously ((I+A)^{-1}, path-parity cancellat
  - Q-9854c8f7f3 [MISSING_PROOF, PURSUED] UNIFORM-QE (owner 2026-11-26) REGEX-001 derivative update (T72 sec.1). The Nerode index of alive prefixes is <= 2^{O(s log s)}, so space is not the issue; the obligation is the poly(s) update class(u)->class(ub) without 
  - Q-040e7e3854 [MISSING_PROOF, PURSUED] CLOSURE (owner 2026-11-26) REGEX-001 reference elimination for the R10 x CJW20 bridge (T72). Arden/Kleene elimination removes recursion but the expression-tree (formula) size duplicates shared results (T72 sec.2d, comple
STOPPED BRANCHES (no new information after a bounded escalation; reopen only under the stated condition):
  - RECON-REMAINDER Case E (owner 2026-11-23, target (8)): recover proofs left unextracted in FINAL outputs (research R*.json, proofbook FINAL entries); list statem -> reopen if: None
  - RECON-REMAINDER Route G (owner 2026-11-23, target (8)): PIT, GCT, permanent/determinant, algebraic natural proofs, Williams-type transfers, algebraic vs Boolean -> reopen if: A source-checked polynomial-size conversion preserving the Boolean-cube identity predicate, together with a transfer theorem matching its ex
  - CLOSURE (owner 2026-11-26) O*-CE: Core obligation O* of route M (results/PNP-001-2026-11-26/closure/PNP-001-PROOF-CLOSURE-REPORT.md (FruitStack-Eval branch cc/p -> reopen if: None
  - COMPRESS-D (owner 2026-11-28) TIME-BOXED EXCESS QUESTION (subordinate): does f(J)=2r(J)-|J|>=0 with unique S(x) force e* >= c*s for circuit-evaluation systems?  -> reopen if: Obtain exact definitions of J, r(J), S(x), e*, s and a circuit-specific derivation of a surplus-to-overlap bound strong enough to apply S000
NEXT PROOF GAP: Prove or refute this open assumption: 18308  (a verified step rests on it: proving it turns a conditional result into a proved one)