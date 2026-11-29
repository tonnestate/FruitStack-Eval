# T93 — Bingo reconstruction and executed compositions (2026-11-29; Claude, same family; every item below is CLAIMED unless a script is named)
Scripts: /tmp/claude-0/-root/5714c268-5024-4035-86e9-ea07eff7a9fa/scratchpad/bingo/{gf3,synd,koop2,koop3,rstar}.py (scratchpad is session-local; copy before reuse).

## 0. Inventory (what exists; count by VALUE, not by name)
- research_graph.duckdb graph_nodes: 832 `MECHANISM mech:*` (426 distinct ids, 221 ids duplicated), 8 graph_hyperedges rule_type BINGO_COMPOSITION
  (~4 distinct compositions), 5 TRANSFER nodes; all CLAIMED / NOT_REVIEWED (838 INSUFFICIENT_EVIDENCE, 3 QUARANTINED_RETRACTED). No node cites a cm- run id.
- proofbook.jsonl: 18277 entries, 332 CONNECTION (T1 Satz 1/2 cut-rank = TT width, #F mod p in O(m n R*^3); MMW/CJSW source checks; K9-K13), 3 with field `bingo`.
- Not searched in full: lab-tools-trace.jsonl (1321 lines), 2.3 GB desk/, state/runs (3721 files; keyword check only: ML model runs), 165 theory notes (only T41,T52,T66,T76,T86,T87,T92 opened).
## 1. Executed compositions
1. GF(3) elimination x binary restriction: count = #{u in {0,1}^d: pivots in {0,1}}, d = n - rank_3(A); 2^d candidates (owner correction of 3^d).
   gf3.py: 600 random positive 1-in-3 systems n=4..13, count == brute force in 600/600. Mean d = 0.38 n. Exact statement is elementary; gain is constant-in-exponent only; no lower bound.
2. Syndrome cut lemma: rank(M) = |U cap V| over every field (equality matrix [s(u)=t(v)]); |U cap V| <= 3^lambda, lambda = r_L + r_R - rank A; also <= min(2^|L|,2^|R|).
   synd.py: 3600 cuts, 14400 rank checks (GF(2),GF(3),GF(5),large prime), 0 deviations, strictly below 3^lambda in 92.36 %. Proof checked by hand. Specialisation of T1 Satz 1 (seq 74); novelty unchecked.
   LIMIT: unsatisfiable F has M = 0 (GF(3)-consistent but binary-unsat cores have rank 0 although 3^lambda > 0); the hardness lives in the clause prefixes F_j and in deciding U cap V (subset-sum-type). OBL-UNIFORM-QE untouched.
3. Koopman x Lucas: trajectory period = p^ceil(log_p r), r = nilpotency index of Delta = T - I on the trajectory. Proof (owner, checked): (I+D)^(p^j)=I+D^(p^j); returning N form a subgroup of Z.
   HYPOTHESIS ESSENTIAL: Delta nilpotent on v (counterexample x->2x mod 3, period 2). koop2.py: 900/900 trajectories. A-priori bound for unipotent triangular F (deg h_i <= d): D_1=1, D_i <= 1 + d max_{j<i} D_j, r <= D_k+1, P <= p^ceil(log_p(D_k+1)); koop3.py 900/900
   (first version with D_1=0 had 119 violations: my own error, fixed).
4. R* on n=6 cores (rstar.py, 150 sampled cores, 100 sampled variable orders each): min over orders of max prefix/cut |U cap V| is 2..3 for tw 3 and tw 4; no growth with tw at n=6. No signal; n=6 too small to separate.
## 2. Not done yet (no claim)
Compositions 2-4 of the graph (Hadamard x T52 x IE; Koopman-Hankel-BM-BostanMori; shear-decoupling x Hankel x T52), the 426-mechanism sweep, lab trace and desk/state reading, any step on the five obligations.
## 3. Status of the main goal
No proof of P != NP exists; none is claimed. Items 1-4 are algorithmic/structural facts and finite checks, none is a lower bound for a general model.

## 4. Synthesis attempt toward the main goal (2026-11-29; [E] own derivation, same family, NOT independently checked)
CORRECTION (owner 2026-11-29, accepted): the first version of this section replaced B by a stronger target. Valid statements only:
R1: B-negation (one-pass, deterministic, uniform, A empty, poly(n) space and poly(n) update time) => MCSP[n^2] in DTISP[N polylog N, polylog N] (one-pass is a special case).
   The converse does NOT hold: DTISP allows multiple input passes. A lower bound against DTISP would therefore IMPLY B but is strictly stronger; B itself is the weaker one-pass statement. B is NOT "a time-space lower bound for DTISP".
R2 (from T87 Q-world notes; not re-derived): MMW Thm 1.2 relativises, so B is false relative to Q; any proof of B must be non-relativising.
R3 (not source-checked): alternation-trading time-space bounds (Fortnow-van Melkebeek) target multi-access DTISP and need NTIME(N)-completeness; MCSP[n^2] encodes only polylog witness bits. This route is SUFFICIENT for B, not the natural one.
Open for B itself: a non-relativising lower bound for ONE-PASS update-time-bounded algorithms; tools suited to the one-pass model (Nerode residuals, one-way communication) bound space only; the update-time axis is untouched.
Role of the other mechanisms: residual/Nerode width = space only (consistent with MMW O~(s)); linear/affine-state isolation bounds are vacuous on the promise family (T86 S0); cut-rank/syndrome lemma concerns satisfying tensors (UNSAT => rank 0); its transfer to the update step is OPEN and is itself a research object (owner rule 2026-11-29: a missing transfer never excludes a direction).

## 5. Independent re-verification of T66 sec. 8-10 and a transfer to B (Opus 5.5, 2026-11-29; author of T66 = Claude family, so this is same-family, not independent in the K11 sense)
Fresh code T93-scripts/t66_indep.py (does not reuse verify-T66): Thm 8.1 300 random (F, sigma) over F_3, |X| = 9 or 27: dim bound, K-invariance, d-zero recurrence 0 violations; d-1 zeros insufficient seen 7 times (8.1(d) consistent).
Thm 9.3 (step sequence Hankel rank tau+1) over F_2,3,5,7,13, tau <= 24: 0 failures; 9.3a 200 random cases: 0. Thm 10.1 (shear identity) F_7, 50 systems, T = 299: 0. Thm 10.4 pulse of primitive LFSR n = 3..6: Hankel rank = 2^n - 1 over F_2, F_3, F_5 in all 12 cases.

**Lemma SK (sketch factorisation; Opus derivation, proof below; T93-scripts/shear_sketch.py checks the factorisation: 200 machines over F_2, 60064 inputs, 0 failures).**
Model: one pass over x in F_2^N (N = 2^n), state (u_t, v_1,t, .., v_k,t) with u_{t+1} = A_t u_t + x_t b_t + c_t (u of dimension k_u) and each v_i updated by a time-dependent coboundary tower
v_i,t+1 = B_i,t v_i,t + h_i,t+1(u_{t+1}, v_<i,t+1) - B_i,t h_i,t(u_t, v_<i,t) with ARBITRARY maps h_i,t (Prop 10.2, input-driven). Output = arbitrary function of the final state.
Claim: the final state is a function of u_N = L x + c alone; hence every correct search-MCSP[s] machine in this class has k_u >= rank L >= N - log2 |F_{n,s}| = N - O(s log(n+s)); for s = n^2: k_u >= 2^n - O(n^2 log n).
Proof. w_i,t := v_i,t - h_i,t(u_t, v_<i,t) satisfies w_i,t+1 = B_i,t w_i,t (no input), so by induction over i every v_i,N is a function of u_N (and the fixed v_0, u_0). u_N = L x + c with
L in F_2^{k_u x N}. |ker L| >= 2^{N - k_u}. The all-zero table is a yes-instance (constant circuit). If 2^{N - k_u} > |F_{n,s}| then some g in ker L has C(g) > s; g and 0 reach the same final state, so the machine outputs the same for both: wrong on one of them. QED.
Scope: closes the evasion mechanism "nonlinear redundant state encodings of coboundary/tower type" (mandate item 8) for the SPACE axis; it is the linear-kernel collision (S0032, T84 Thm 3) extended by T66 Thm 10.1-10.2.
OPEN TRANSFER (research object, not an exclusion): non-coboundary couplings v_{t+1} = B_t v_t + c_t(u_t, x_t). By Prop 10.3 the fibre value is the accumulator sum_t B^{N-1-t} c_t(u_t, x_t), which depends on the whole trajectory, not on u_N; the resonance/cohomology class of c measures exactly how far a machine escapes Lemma SK. General streaming machines are of this form with k_u small and c arbitrary, so the question "minimal (k_u, dim v) for an accumulator machine solving search-MCSP[s], and its update cost" is the next object; the MMW machine (state = consistent circuit) is the reference point.

## 6. Degree law for one-pass machines (Opus 5.5, 2026-11-29; checks T93-scripts/accum.py)
NOVELTY (literature check 2026-11-29, notes /root/research_notes/Transfer der Streaming Untergrenzen/novelty_degree_sketch.md): Lemma D = [R] folklore (Reed-Muller minimum distance / deg(1_YES) >= N - log2|YES|; one-pass structure unused). Lemma SK last step = [R] Kannan-Mossel-Sanyal-Yaroslavtsev (arXiv 1611.01879, Lemma A.3, F2-sketch size = Fourier dimension, citing MO09); only the coboundary reduction w = v - h(u) is project-specific and elementary. Theorem AC = [E] elementary corollary. NONE is MCSP-specific: all hold for NOR (indicator of x = 0), which one bit decides (b <- b AND NOT x_t, degree N).
Tool [R]: Warning's second theorem (1935): f_1..f_r in F_q[x_1..x_N], sum deg f_i < N, common zero exists => #common zeros >= q^(N - sum deg f_i). accum.py: 294 random systems over F_2, 0 violations.
**Lemma D (universal).** Let a one-pass machine (any update maps, nonuniform, no time bound) decide MCSP[s] on x in F_2^N, N = 2^n, output = function of the final state sigma(x) in F_2^S, and let d_i = F_2-degree of the i-th state bit as a function of x.
Then sum_i d_i >= N - log2 |F_{n,s}| = N - O(s log(n+s)).
Proof. V = {x : sigma_i(x) = sigma_i(0) for all i} contains 0, is cut out by S polynomials of degrees d_i; if sum d_i < N - log2|F_{n,s}| then |V| >= 2^(N - sum d_i) > |F_{n,s}|, so V contains g with C(g) > s; sigma(g) = sigma(0) and 0 is a yes-instance. QED.
**Theorem AC (layered accumulators).** State = linear sketch u (dim k, u_{t+1} = A_t u_t + x_t b_t + c_t) plus layers v^(1..l) (dims m_i), v^(i)_{t+1} = B^(i)_t v^(i)_t + c^(i)_t(u_t, x_t, v^(<i)_t), c arbitrary (any tables, time-dependent).
Degrees (accum.py: 239 coordinates, 0 violations): D_1 <= k+1, D_i <= (k+1+m_1+..+m_{i-1}) D_{i-1} (a function of r inputs of degree <= E has degree <= rE), so D_i <= (S+1)^i, S = k + sum m_i.
By Lemma D: (S+1)^(l+1) >= N - O(s log(n+s)). Hence for S = poly(n): **feedback depth l >= n / O(log n) - 1**; l = 0 (pure accumulators over a linear sketch) needs k + m(k+1) >= N - O(s log(n+s)). Lemma SK (sec. 5) is the case D_v = function of u_N.
**Limit (precise; it is the open transfer, not an exclusion).** Lemma D bounds only total degree; cheap updates create high degree (b_{t+1} = b_t AND x_t: one bit, one gate, degree t). So Lemma D gives no update-time bound, and Theorem AC needs the layered (no self-feedback) restriction.
Required object for the time axis of B: a measure mu of state maps with (i) mu forced >= N - o(N) by correctness (as degree is, via Warning) and (ii) mu growing at most additively/slowly under one update step computed by a circuit of size poly(n). Degree satisfies (i), fails (ii).
Candidates to test next: degree restricted to the promise family (Warning over the variety of compact tables), sparsity/rank of the extension matrix, Hankel rank of state-bit sequences (T66 sec. 9: halting/pulse observations show rank can be exponential while cost is poly - so rank fails (ii) too: T66 Thm 10.4 is a counterexample for Hankel rank).

## 7. Owner degree-rank lemma (owner 2026-11-29, uploaded verify.py/results.json) - check and ceiling (Opus 5.5)
Statements checked: (1) isolation sigma_t^{-1}(sigma_t(p)) = {p} for every completable prefix p (total search-MCSP, output = function of state + remaining input; = T84 Thm 1(b), condition Q1). (2) #{B subset [S]: deg q_B >= t-d} >= R_d(P_t), proof via moment matrix M_{A,B} = sum_x x_A q_B(x): CORRECT (indicator of the fibre of p is a polynomial in the q_i; sum over the cube of a degree < t polynomial vanishes).
(3) deg q_B <= g + |B| needs the classical fact deg f <= multiplicative complexity(f) + 1 (Schnorr) [R, cite]; g = AND gates of the UNROLLED t-step circuit (XOR-AND basis; B2 AND-type gates count as one). (4) Hamming ball radius n inside F_{n,n^2} (n minterms, n-1 gates each, n-1 ORs: n^2-1 gates) and R_d = sum_{j<=d} C(N,j) (inclusion matrix unitriangular): CORRECT; asymptotic g >= N - S + n(n - log n)/log2(S+1) - n CORRECT. (6) interval version with zero-fixed outside bits: CORRECT.
Re-execution: owner verify.py run isolated (python -I, copy) -> output identical to uploaded results.json. Independent: T93-scripts/degrank.py, 60 random isolating encodings (t = 6..8, Hamming balls + random extra prefixes), 240 (d, encoding) checks, 0 violations.
**Ceiling (Opus, proof).** Isolation forces distinct states on P_t, so R_d(P_t) <= |P_t| <= 2^S. The inequality sum_{j<=d+g+S-t} C(S,j) >= R_d is therefore always satisfiable with d+g+S-t <= S, i.e. the lemma can never force more than g >= t - d (and with d = 0 it gives t - S). Hence the method is capped at about N AND gates for the whole unrolled computation, i.e. O(1) per update step, for EVERY family P. It cannot separate poly(n) update time from anything larger.
**Second limit.** The Hamming-ball subfamily used in (4) has an easy streaming algorithm (store the <= n positions of ones: O(n^2) bits, poly(n) update), so any bound derived from that subfamily alone is satisfied by an efficient algorithm. A proof of B must use a part of F_{n,n^2} that no efficient encoding handles; by MMW (P = NP => not B) that ingredient is P != NP-strength.
Status: proved and checked; useful as an exact ACCOUNTING identity (degree x rank x space x multiplicative complexity); not a step toward B beyond the ceiling. The missing ingredient (owner rule: research object, not exclusion): a measure that is NOT bounded by |P_t| <= 2^S, i.e. one that charges per step rather than per final degree.

## 8. Owner control class H_n = A_n u B_n (owner 2026-11-29; check by Opus 5.5, T93-scripts/control_H.py)
A_n = tables of weight <= n (n^2-1 gates); B_n = programmable multiplexers f(a,y) = y_{j(a)}, r = floor(log2(n^2/4)) control (high-order, stream-major) and k = n-r data variables, |B_n| = k^(2^r) = 2^Theta(n^2 log n), mux tree 3(2^r-1) <= n^2 gates.
Analytic check: CORRECT (projections pairwise distinct => j -> table injective; 3 B2 gates per mux node; A_n gives R_d maximal for d <= n). Implementation n = 8 (N = 256, r = 4, k = 4, 45 gates <= 64): one-pass search for H_n with 102 state bits and <= 5 operations per bit, 300 tests (members, one-bit near misses, random tables), 0 errors; witness outputs re-evaluated against the table.
CONSEQUENCE (accepted): cardinality 2^Theta(n^2 log n), maximal prefix evaluation rank up to degree n, singleton isolation, maximal zero-fibre degree, and every bound of sec. 5-7 hold for H_n, which is in Streaming[poly(n), poly(n)]. These properties cannot force a superpolynomial update time.
Required property (research object): a property that separates F_{n,n^2} from every efficiently streamable subfamily such as H_n. Every candidate measure is first evaluated on H_n (control test). Note: by MMW (P = NP => not B) the separating property is P != NP-strength; and by the ceiling in sec. 7 any measure bounded by |P_t| <= 2^S is excluded.

## 9. Owner synthesis 2026-11-29 (route Q-C, CHMY parameter shift) - check (Opus 5.5, analytic, same-family, NOT_REVIEWED)
- General compression lemma (owner): correct. It is the MMW Thm 1.2 merge argument with an arbitrary bit-decodable description E(w,i) in PH; the query "exists w' forall i<=t E(w',i)=E(w_t,i) and E(w',t+1)=x_{t+1}" has poly(b) input bits. Not new as a technique [R: MMW]. A lower bound for Search_E still has to be non-relativizing (the lemma relativizes).
- MMW freedom in s (CORRECTED 2026-11-29 after owner objection): the earlier claim "for s = N^{Omega(1)} the statement is false" was wrong. Storing the input does not solve search-MCSP in the last update. For s = N^{Omega(1)} the bound is essentially "search-MCSP[s] not in P" (poly(s) = poly(N)): not false, but without any magnification gain. The interesting regime stays s = N^{o(1)}.
- OBSTRUCTION Q-C (short-witness brute force). PROVENANCE (added after merge T117): this is a rediscovery of T5 U3 (2026-11-16, VALID after review, folklore); not new. Transfer as stated: R bitwise in M^{o(1)}, D in DTISP[M^{1.7},M^{o(1)}], E in PH, |w| = b = M^{o(1)}, SAT(x) = D(x, Search_E(R(x))). Unconditionally run the MMW streamer and answer every PH query (input size poly(b)) by brute force in 2^{poly(b)} = 2^{M^{o(1)}}. Total time M^{1.7} * 2^{M^{o(1)}}, so SAT in DTIME[2^{M^{o(1)}}]; by padding NP is in SUBEXP; ETH fails. So a proof of the transfer theorem is a proof of NP in SUBEXP. Not a refutation of the route, but it needs a world with ETH false.
- Robustness: |w| = M^delta does not help. Under P=NP the update cost is b^c with c unknown; staying below the fixed exponent 1.8 needs delta*c < 0.1 for unknown c, so a family for every delta > 0, and that again gives SAT in the intersection of the TIME[2^{M^{O(delta)}}], i.e. SUBEXP. Root cause: a fixed-exponent unconditional bound (Williams 2cos(pi/7)) and the unknown exponent of the P=NP algorithm meet only through queries of size M^{o(1)}, and those can be brute-forced.
- Rescue directions not killed: (a) a target lower bound robust to arbitrary polynomial overhead in time AND space (none known for SAT besides hierarchy-type separations); (b) drop the short-query structure: the P=NP-dependent component must act on objects of size M^{Omega(1)}, and then the fixed exponent 1.8 no longer survives the unknown c. Killed: every variant in which all P=NP-dependent work is PH queries of size M^{o(1)} - brute force gives SUBEXP regardless of R, D, E.
- CHMY parameter shift (owner Sec. 6): the CHMY lower bound for mu > 1/2 localizes (holds with oracle gates). A black-box (relativizing/localizing) size reduction mu -> small would give an oracle-robust bound at small size, contradicting MMW Thm 1.2 with an oracle. So any parameter shift must itself be non-localizing; T52/T66/T74-76 compressions are black-box in the current form, so this condition is not met.
- CJW (owner Sec. 8): correct. NP not in NC^1 does not imply P != NP; only NP not in P/poly does (a stronger target, admissible only as an alternative sufficient chain).

## 10. Owner 2026-11-29: approximate degree + Oliveira transfer - check (Opus 5.5, analytic, same-family, NOT_REVIEWED)
- Approx degree (owner): correct. deg~(PARITY_N)=N with 1 bit/update. Kothari 2014 oracle identification with log K = O(n^2 log n) gives deg~(MCSP[n^2]) = O(sqrt(N n log n)) (query count only). Control class H'_n = {wt <= r}, r = floor(n b/4), b = floor(log2 n)-2: block-minterm circuit size ceil(n/b)(2^{b+1}+r) + r + n <= n^2 checked for all 8 <= n < 400; log|H'_n| = Theta(r n) = Theta(n^2 log n); Paturi gives deg~ = Theta(sqrt(N r)). Streamable by a counter plus stored positions. Conclusion: approximate degree is excluded as mu. Novelty unchecked.
- Oliveira ICALP 2019 read from the PDF (local copy in session scratchpad). Thm 11: MrKtP[beta,alpha,s] not in BPTIME[n^{polylog}] for n^gamma <= s <= n/2. Proof: L12 (BFNW, Thm 15: a 1/n-distinguisher T gives poly-size nonadaptive T-oracle circuits for f) gives BPE in SIZE(n^{(log n)^c}); L13 (IW, Thm 16, uniform reconstruction for random- and downward-self-reducible f; L_TV of Thm 17) gives PSPACE in BPTIME[qpoly]; padding puts L* of L14 (DSPACE[2^{n^{o(1)}}] minus SIZE[n^{(log n)^{omega(1)}}]) in BPE; contradiction. Generator: seed n^eps, output n, time exp(O(n^eps)); outputs have Kt_beta = O(n^eps) only because rKt charges log t.
- LEMMA KR (cost return). Let mu be any compression measure whose threshold problem has an NP verifier with verification time V(n) = poly(n) (MCSP, MKTP, K^{poly}, MCSP^A with A in PH). If mu(G_f(w)) <= theta for the seeds and mu(r) > theta for random r, then Thm 15 gives f in SIZE(poly(n))^{Pi_mu}; under P=NP that is f in SIZE(poly(n)). With f BPE-hard and P=NP (Kannan: Sigma_2 E = E needs circuits 2^l/l), f restricted to l = n^eps needs 2^{n^eps}/n^eps > poly(n). Hence under P=NP no NP-verifiable mu makes the BFNW outputs compressible: the MCSP/MKTP analogue of L12 is refuted under P=NP. Any proof of "P=NP => L12-analogue" is a direct proof of P != NP; the route adds nothing (reformulation, not reduction). SCOPE (corrected after owner check): proved only for the black-box BFNW route (Thm 15) and measures with poly-time NP verification; the earlier phrase "the window is empty" overstated this. rKt escapes because its verification costs 2^{O(theta)}.
- IW half under P=NP: "=>" (L13 analogue gives P = PSPACE) by Thm 16. "<=" shown only for mu = circuit size (L_TV in P makes every output bit a small circuit of the hard-wired seed); for a general mu it is open (owner). Open, and alone insufficient: relative to a PSPACE-complete oracle P=NP=PSPACE, so no relativizing continuation reaches a contradiction from P=NP plus the IW half.
- Rescue directions not killed: (a) replace Thm 15 by a non-black-box reconstruction that gains from the structure of the specific distinguisher (black box gives back only the class the test lives in); (b) a measure with super-polynomial verification but P=NP-collapsible by structure (not by simulation) - no candidate known.

## 11. Owner 2026-11-29: CHMY quantitative limit + compression barrier - check, and algebrization of B (Opus 5.5, analytic, NOT_REVIEWED)
- CHMY exponents (owner, from Cor. 22 seed sigma = O~(sqrt(T)(L+log T))): MCSP[s] separates G-outputs (circuit size ~sigma) from random when sigma < s, so T=N^tau, L=N^lambda, s=N^mu are excluded for tau/2+lambda < mu; superlinear needs mu > 1/2+lambda. Consistent with the earlier record (CHMY localizes, mu > 1/2); Cor. 22 not re-read by Opus.
- Compression barrier (owner): correct. The MMW streamer for any E-family (b = N^{o(1)}, PH bit-decoding) runs as a one-tape oracle machine with T = N^{1+o(1)}, L = N^{o(1)}; G fools it, so Pr[G(z) in E_N] <= eps + 2^{b+1-N}. This is the PRG form of the localization barrier (sec. 9), generalized by the owner from circuits to every short PH-decodable representation. Consequence: no localizing PRG technique reaches mu < 1/2 with ANY representation.
- ALGEBRIZATION OF B (new, Opus): let A = TQBF and A~ its multilinear extension. A~ agrees with A on Boolean points, so a streamer with A~ oracle simulates MMW Thm 1.2 (Sigma_3 queries of length poly(s), in PSPACE = P^{TQBF}). So search-MCSP[n^2] is in Streaming^{A~}[poly(n),poly(n)]: B fails relative to A~. Any proof of B is non-algebrizing; arithmetizing the update function (IP=PSPACE / PCP style alone) is not enough.
- Criterion for "algorithm as proof object" (owner sec. 6), derived from the above: the argument must use a property Pi of the update circuits that holds for every ordinary poly-size circuit and fails for some A~-oracle circuit of the same size. Excluded by this criterion: counting (oracle circuits are equally few), size/time bounds (KR, sec. 10), arithmetizability (algebrization). Not excluded: SAT-speedup properties in the sense of Williams (CircuitSAT of compositions of ordinary update circuits, versus PSPACE-hard SAT for TQBF-gate circuits). No construction yet.

## 12. Owner 2026-11-29: SoI route (Goldberg-Hu-Lu-Lyu-Oliveira, ECCC TR25-215 rev 1) - check (Opus 5.5, analytic, NOT_REVIEWED)
- Paper read from the PDF (local copy in session scratchpad). Thm 1.4: worst-case SoI pnKt(x,y) >= pnKt(x)+pnKt(y|x)-log^c n implies TAUT not in AMTIME[2^{log^d n}]. Thm 1.5: there is an oracle O under which SoI fails by eps*n for rKt, pKt, nKt, rnKt, pnKt. L5.4: B^SAT tests pnKt(x|y) <= m/2 versus > m/2 in time 2^{O(m)}. L5.5 (under SAT in coAMTIME[n^polylog]): ell = 2^{m^{1/d}} blocks with conditionals sum >= ell*m/2 and joint rnKt <= 2^{m^{1/d}}.
- Owner specialization (ell = m blocks, P=NP): correct. Under P=NP, B^SAT (time 2^{O(m)}, SAT queries of size 2^{O(m)}) is derandomized by Lautemann + collapse in 2^{O(m)}; picking the first accepted x gives pnKt(x_i|x_<i) > m/2; X is computed in m*2^{O(m)}, so pnKt(X) = O(m) while the sum is >= m^2/2. A restricted SoI pnKt(X) >= c*Sum - o(m^2) on this class implies P != NP.
- TEST 1 (Kt analogue): for Kt the same construction is DETERMINISTIC and unconditional (enumerate |Pi|+log t <= m/2, total 2^m steps), so the Kt version of the restricted SoI is false unconditionally (likely Ronneburger 2004, cited by the paper as [Ron04]). A proof of the restricted target must use exactly the nondeterministic/probabilistic part of pnKt.
- TEST 2 (time term): for the constructed X, K(X) = O(log m); every time-free measure (plain K, rank, width, USCCL-type structural widths) sees X as trivial. The m^2 vs m gap is only the difference between log(sum of block times) and sum(log of block times). USCCL in its time-free form therefore cannot supply the law; a conservation law has to carry a log-time term.
- TEST 3 (reformulation): if an algorithm with an O(log m)-bit description finds pnKt-random m-bit extensions in (pn-)time T(m), then pnKt(X) <= O(log m)+log(m*T(m)). So the restricted target forces log T(m) = Omega(m^2): finding pnKt-random extensions must cost 2^{Omega(m^2)}, i.e. sequential searches must compose MULTIPLICATIVELY (no amortization). Certifying pnKt-randomness is coNP-like (a forall over programs), so this is a scaled coNP-vs-AM lower bound in another form: the "upper bound task" (*) is a reformulation, not a reduction. Link to the mandate: the target is literally a no-amortization law, and amortization is one of the listed evasion mechanisms.
- TEST 4 (relativization): the P=NP construction relativizes (P^O = NP^O for a PSPACE-complete O), so the restricted target is non-relativizing as well, consistent with Thm 1.5.
- Open sub-question: Thm 1.5 says the oracle failure is Omega(n). Is there an oracle world in which P != NP but the restricted target still fails? That separates "no-amortization" from P != NP itself.

## 13. Owner 2026-11-29: oracle for "P != NP and not A_pnKt"; Gemini oracle; algebraic transfer (Opus 5.5, analytic, NOT_REVIEWED)
- Gemini fingerprint oracle (not recorded as a result): the owner's kernel argument (|ker h| >= 2^{N-b}, zero table valid) refutes it when invalid tables must be rejected. For a promise search version (output only on valid tables) a linear h injective on F_{n,n^2} exists already for b = O(n^2 log n), so there the remaining gap is the owner's second point (oracle entries leaking information). Relative to TQBF, streaming-MCSP is easy anyway (MMW Thm 1.2); such a construction only matters together with P^O != NP^O.
- Owner oracle O = R (+) H: sound as a sketch. Points to write out: (i) X_m is the lexicographically first valid sequence relative to O restricted to lengths <= 2^{m/2} (all programs with |Pi|+log t <= m/2 see only those lengths); (ii) BGS stage at length l: M_j (time l^c) reaches H only at L_m <= l^c, i.e. m <= (c log l)^{2/3}, and those X_m depend only on lengths <= 2^{m/2} = l^{o(1)} < l, which are fixed before stage l; every X_{m'} not yet fixed sits at L_{m'} > l^c. Result: P^O != NP^O and pnKt^O(X_m) = O(m^{3/2}) vs Sum >= m^2/2, so the restricted law fails. Consequence: "P != NP => A_pnKt" does not relativize; A_pnKt is a (relativizingly) strictly stronger sufficient target. Technique = storage at long addresses as in TR25-215 Thm 1.5 + independent BGS component (low novelty).
- External VP != VNP: anthropics/formal-math/vp-vnp exists (README: lower bound m^{c(log m)^{1/3}} for the Hamiltonian cycle polynomial over every field and for the permanent outside char 2, Lean 4, "no human mathematician has checked the proof"). Not verified here.
- Algebraic -> Boolean transfer, two tests (new as a test list; ingredients [R]):
  T-A (formal vs functional): VP != VNP is about formal polynomials. A Boolean circuit for HC on {0,1}^m gives an F_2-circuit for a Q with Q = HC only modulo x_i^2 - x_i. Only FUNCTIONAL lower bounds transfer (Forbes-Kumar-Saptharishi 2016 [R]: functional lower bounds over F_2 = Boolean lower bounds). A formal bound, even over F_2, gives nothing Boolean.
  T-B (counting vs deciding): even a functional F_2 bound for HC gives only parity-of-Hamiltonian-cycles not in P/poly, i.e. parityP not in P/poly. Valiant-Vazirani puts NP inside RP^{parityP}, so NP not in P/poly => parityP not in P/poly, the WRONG direction. P=NP does not collapse parityP or #P. A VNP-complete counting polynomial yields #P/parityP bounds, consistent with P=NP as far as known.
  Surviving form: a polynomial family whose Boolean-cube evaluation decides an NP-complete problem without cancellation. Over the Boolean semiring this is the monotone circuit model (Razborov-type bounds known; negation is the gap). So the transfer needs functional + decision + non-monotone simultaneously.

## 14. Owner 2026-11-29: spectral/partition-function form of MCSP (from the null-cone quantization paper) - check (Opus 5.5, analytic, NOT_REVIEWED)
- Gap: correct. |W| <= 2^b, beta = (b+3) ln 2, q = e^{-beta} = 2^{-(b+3)}: a correct circuit gives Z_T >= 1, none gives Z_T <= 2^b q = 1/8. Additive error < 7/16 decides MCSP; normalized by 2^b the gap stays a factor 8.
- Identity: H_T(w) = d_H(T, tt(C_w)), hence Z_T(beta) = sum_w q^{d_H(T, tt(C_w))} = (1+q)^N (T_rho g_F)(T), with g_F(f) = #{w : tt(C_w) = f} and rho = (1-q)/(1+q). The commuting product prod_i e^{-beta H_i} is exactly the Bonami-Beckner tensorization of the noise operator. The operator is trivial; all difficulty is in g_F, i.e. in F_{n,s} itself. In Fourier form, T_rho g = sum_S rho^{|S|} g^(S) chi_S, so this is the Fourier/degree view of T93 sec. 5-7, at noise rho ~ 1 - 2^{-b-2}.
- Direction: computing or approximating Z_T fast is an ALGORITHM for MCSP. Low-temperature partition functions are as hard as the ground state; as a tensor-network contraction every factor contains all b bits of w, so generic contraction costs 2^{Omega(b)}, which is brute force. For P != NP the mechanism enters as an evasion mechanism (resum before expanding: avoid exponential intermediates), the same type as the counter-models T66 Thm 10.4 and permanent aggregation. It belongs in the control battery: every candidate measure must also stay valid against algorithms that resum.
- Control test: for H'_n = {wt <= r}, Z_T is symmetric and computable in poly(N) by a weight count, so measures derived from Z_T (noise sensitivity, Fourier tail of g_F) are not separated from streamable classes without a further MCSP-specific property (cf. sec. 10, approximate degree).
- Paper (null-cone quantization) not checked by Opus; the Li_2 resummation (4.33/4.34) is a non-uniform interchange of limits, mathematically standard.

## 15. Chandrasekaran, arXiv 2611.34924 (null-cone quantization) - mechanism extraction (Opus 5.5, read sec. 4.4 in the PDF; physics not checked)
- Verified in the text: (4.29) composition over a cut = resolution of identity on Sigma; (4.30) Cauchy-Schwarz gives absolute convergence, bound sqrt(<phi|phi><psi|psi>), independent of dim Sigma; (4.33) sum = lim 2 sum_k (Delta q_k)^4 e^{-2ik/s} = Li_2(e^{-2i/s})/(2 s^2) with (Delta q_k)^2 = 1/(2sk); (4.34) the third G_N-derivative at G_N=0 gives -(i/s^3) sum 1/k = -(i/s^3)(log N + O(1)); resummed, that becomes the finite non-analytic term -i log s / s^3.
- M1 "sum before expanding": mathematical content = non-uniform limit; modes k ~ s carry O(1) phase and are invisible order by order (Clausen-type theta log theta term). Finite counterpart in MCSP: none. In Z_T (sec. 14) the expansion parameter is q = 2^{-(b+3)}, levels go only to |S| <= N, and 1/q >> N because b = Theta(n^2 log n); Z_T is a polynomial of degree N in q, so there is no non-analytic regime. M1 survives only as an algorithmic statement (order of summation decides intermediate size), i.e. as an evasion mechanism (sec. 14).
- M2 composition over a cut with a norm bound: the Boolean/linear-algebra counterpart is a factorization-norm bound (gamma_2, Linial-Shraibman [R]) in place of the rank bound of the syndrome cut lemma (sec. 1). New use: the right measure for APPROXIMATE counting across a cut (e.g. approximating Z_T). Limit: like rank, it bounds the communication/state across the cut, i.e. space, not update time; communication-type bounds treat updates as black boxes and are refuted by the oracle streamer (sec. 3 of the deep-research report). Fails test (ii).
- M3 constraint elimination before quantization (sec. 3.2-3.4): = reduced phase space / quotient by constraints; already present as T52, the GF(3) elimination (sec. 1, 2^d) and the observation quotients T74-T76. An upper-bound tool.
- Net: the paper supplies no ingredient for the open obligation of T117 sec. 5 (a global step that uses constant gate degree and is not invariant under collapsing a sub-circuit into one gate). Useful addition to the control battery: norm-based cut measures (M2) to test together with rank-based ones.

## 16. HC/matching identities, Z_m(x,z), and where the HC connectivity condition acts in the vp-vnp technique (2026-11-29)

Sources: owner message 2026-11-29; repo anthropics/formal-math, folder vp-vnp/Paper (read: HcGrid.lean, Grids.lean, Transfer.lean,
docstrings of Cuts.lean / Crossing.lean). The paper is not human-checked (README). The owner's claim about the OpenAI paper (24 Nov),
L(m) >= exp(c (log m)^2/(loglog m)^2), also for approximating the degree-m coefficients, is UNVERIFIED here (source not read).

16.1 Identities (classical-elementary; checked by executed code for m = 3, 4: checks/T93_s16_hc_identities_check.py, 0 mismatches).
- h = Boolean indicator "digraph on [m] has a Hamiltonian cycle", ĥ its multilinear extension, a_S = sum_{T<=S} (-1)^{|S|-|T|} h(1_T).
  No edge set of size < m contains a Hamiltonian cycle, so a_S = 0 for |S| < m and a_S = h(1_S) for |S| = m: [ĥ]_m = HC_m, over every field.
- Same argument for p = "bipartite graph has a perfect matching": [p̂]_m = Per_m.
- Z_m(x,z) = sum_pi z^{c(pi)} prod x_{i pi(i)} (alpha-permanent): Z(x,1) = Per, (-1)^m Z(x,-1) = det (sgn pi = (-1)^{m-c(pi)}),
  [z^1] Z = HC (one cycle = Hamiltonian cycle). m+1 evaluation points give [z^1] by interpolation; only z in {0,-1} are known easy,
  so interpolation from easy points does not reach HC.

16.2 Matching control (unconditional, elementary). p is in P, so p has poly-size Boolean circuits. Any general map
"poly Boolean circuit for f => poly algebraic circuit for the lowest homogeneous component of f̂" would give Per in VP in char != 2.
Hence a Boolean->algebraic transfer must use a property of h that p lacks. Over F_2 the control does not bite (Per = Det).

16.3 Evaluation obstruction (folklore-level; a consequence, not new). If P=NP => HC in VP_F with poly-size circuits and poly-bit
constants, then evaluating on 0/1 inputs gives #HAM in FP/poly (F = Q) or Mod_p HAM in P/poly (char p). So any such transfer first
proves "P=NP => #P resp. Mod_pP in P/poly"; that is open and does not follow from P=NP by known results (T-B, sec. 13).
Rescue directions (open, not refuted): (a) a decision-only object whose upper bound follows from P=NP; Stockmeyer approximate counting
gives "P=NP => (1+-1/poly)-approximation of #HAM in FP". The vp-vnp "approximation" is BORDER complexity
(Transfer.lean lem_transfer_approx: output in f + eps K[eps][x]), not multiplicative evaluation approximation, so the two notions do
not meet; a bridge between them is a missing transfer, to be constructed. (b) a lower bound robust to unbounded degree and to
agreement only on {0,1}^n would equal a Boolean circuit lower bound for HAM (reformulation, stronger than B; do not substitute for B).

16.4 Where the global connectivity condition of HC acts (read in the Lean source, not inferred from file names).
- Grids.lean prop_grid: a grid sum sum_x sum_r prod_n W_n(x_{v(n)}, r_{w(n)}) is a permanent of an S x S matrix (S >= 3|N|), with
  entries 0, +-1, +-1/2; needs an element 1/2 (char != 2).
- HcGrid.lean prop_hc_grid: the same grid sum is HC_S of a matrix with entries 0, 1 and single W-values, S >= 40|N|, in EVERY
  commutative ring. The proof threads all gadget segments by one global cycle (Finset.exists_cycleOn on the segment set).
- So in this technique connectivity is used for COMPLETENESS (grid sums, hence clause sums cor_clauses_hc, project to HC in every
  characteristic). It replaces the 1/2-weighted cancellation of unwanted cycle covers. It is not the source of the lower-bound measure.
  The measure lives on grid sums (spectral points phi of a "price", Crossing.lean prop_crossing; program cuts, Cuts.lean thm_cut).
- An earlier guess that "Cuts" means graph cuts crossed by the Hamiltonian cycle is FALSE: Cuts.lean def_cut is about programs that
  cut instances (tau,s) into pieces.

16.5 Hypotheses (testable).
- H16.1 (direction asymmetry). Every known Boolean<->algebraic bridge (Buergisser: VP=VNP collapses non-uniform counting classes)
  runs Boolean-hard => algebraic-hard. A converse for HC needs a P=NP-derived upper bound for an object the measure sees.
  Test: list the bridges and their direction; look for any bridge with a decision-only premise.
- H16.2 (clause sums are the interface). Clause sums sum_x prod_k (weight if clause k satisfied, else 1) are weighted #CSP, and their
  lower bound is HC's lower bound via cor_clauses_hc. The Boolean shadow is SAT counting. Under P=NP only approximate counting is
  available (Stockmeyer). Test: does the vp-vnp measure (spectral point phi on grid sums) bound border complexity of clause sums
  whose weights are restricted to {0,1} and evaluated only up to a (1+-eps) factor? If yes, this is a candidate decision-side bridge.
- H16.3 (char 2 is the clean test bed). Over F_2, Per = Det is in VP but HC is hard by the paper; the only difference is the single
  global cycle of prop_hc_grid. Test: rerun the T117 sec. 5 degree test over F_2 for update circuits of Streaming[poly,poly]
  (state bits as F_2 polynomials, Lemma D / the r004 eval_rank vs moment_rank data). Does a phi-type spectral measure separate
  the trie from the sticky-hash streamer, like moment_rank does at d >= 2?
- H16.4 (control). Every candidate measure must give a small value on Per over F_2 and on bipartite matching (16.2) and a large value
  on HC; add both to the control classes H_n, H'_n, NOR.

16.6 Owner round 2026-11-29 (b): "the identity connects T-A and T-B" - evaluation.
- Correct as an identity, and it does join the two tests: both now sit in ONE missing step.
  O-ML: from a poly-size Boolean circuit C for h_m, reach a poly-size algebraic circuit for ĥ_m, or only for [ĥ_m]_m.
  T-A (functional -> formal) is the passage from C (right values on the cube, wrong polynomial) to ĥ_m.
  T-B (decision -> counting) is the content of ĥ_m off the cube: ĥ(y) = sum_T h(1_T) prod_{e in T} y_e prod_{e notin T} (1-y_e).
  This is a weighted count of Hamiltonian edge sets. So O-ML contains a counting step and does not avoid T-B; it fuses the two.
- ĥ_m has degree <= m^2, so homogenisation extracts [ĥ_m]_m with poly overhead. So "ĥ_m in VP => HC_m in VP".
  Computing ĥ_m is therefore at least as hard as HC_m. Nothing is gained by targeting ĥ_m instead of HC_m.
- "Efficient reconstruction of the relevant coefficients suffices": not a gain. Every single coefficient of [ĥ_m]_m is h(1_S) for
  |S| = m, i.e. "is S a Hamiltonian cycle", decidable in P UNCONDITIONALLY (Valiant's criterion; true for every VNP family).
  The whole difficulty is the circuit size of the sum (cancellation / compression), not access to coefficients.
  So the transfer has to deliver a CIRCUIT, from P=NP.
- Approximation: the Lean formalisation's approximation is border (lem_transfer_approx: output in f + eps K[eps][x]).
  The OpenAI manuscript's "approximating the coefficients of the degree-m component" is not read here; its notion is unknown.
  Owner's bound exp(c (log m)^2/(loglog m)^2) is unverified here. If the notion is border, approximation does not soften O-ML.
  Reason: a border circuit still has to be produced from C.
- Matching control applied to the owner's building-block table. Any component that works equally for perfect matching
  (local constraint elimination T52, generic compression OFA/RSC, generic operator composition T66) cannot by itself be the
  transfer: for p it would give Per in VP (char != 2) from the P-algorithm for matching.
  The only load-bearing row is the one that must see the single global cycle ("USCCL: preservation of global structure").
  Note sec. 12 test 2: time-free USCCL cannot help on the SoI route. Whether a USCCL-type invariant sees connectivity is open.
- H16.5 (where connectivity can enter O-ML). In prop_hc_grid the global cycle is what removes the 1/2-weighted cancellation needed
  by the permanent gadget. Conjecture form: a Boolean circuit for h_m, composed with the grid gadget of prop_hc_grid, yields a
  Boolean circuit for the decision version of grid/clause sums (= SAT-type, consistent with NP-completeness).
  The missing step is again decision -> sum.
  Test of H16.5 = the matching control in char 2: over F_2 the 1/2 is unavailable, so permanent gadgets fail and HC gadgets work.
  A candidate invariant must be large on h_m composed with the HC grid gadget over F_2 and small on p_m (Per = Det).
- Status: O-ML is the single open obligation of the algebraic route; under it, T-A and T-B are one obligation, not two.
- PROVENANCE (owner 2026-11-29, checked): 16.1/16.3/16.6 repeat T50 (2026-11-27). There, MT = "Boolean size => arithmetic size for the
  multilinear representative" is the first unproved implication, and T50 B2 already states the Valiant-criterion / ParityP obstruction.
  O-ML of 16.6 = T50 MT. Not a new direction. Continued in T118.

## 17. Rooted rank-two determinant transfer -> see T119 (identity verified; rank-1/rank-2 = matching/HC; model bound K_m; hypotheses H119.1-3).
## 18. HC-set-indicator control, overlap transfer, quantifier obligation QT -> see T120. [HC] Thm 1.1 read in the original: the owner's bound
exp(c (log N)^2/(loglog N)^2) for degree-component border size is CORRECT (supersedes "unverified" in 16 and T118 sec. 1).
