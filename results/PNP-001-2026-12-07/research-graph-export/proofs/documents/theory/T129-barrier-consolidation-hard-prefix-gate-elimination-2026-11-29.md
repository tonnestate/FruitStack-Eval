# T129 - Targeted closure and barrier consolidation: Package A/B/C (owner, 2026-11-29) (Opus 5.5, 2026-11-29)

Register: T129 was free. Lean modules: formal/temporal/Temporal.lean, Jump.lean and Counting.lean.
All compile; 4 + 7 + 5 theorems; 0 sorry; axioms only propext, Classical.choice, Quot.sound.
Source read in the original: Mishra-Santhanam, ECCC TR26-260 rev. 1 (copy: literature/sources/eccc26-260/paper.txt),
sec. 1.2 (Thm 1.1), 1.3 (previous work), 1.4 (techniques), 1.5 (barriers).

## Package A - consolidated results
| Item | Status | Where | Lean level |
|---|---|---|---|
| One-bit lemma: s < CC(D*) <= s + n (B2) | PROVED; independently reviewed (CONFIRMED) | T128 sec. 6 | combinatorial core L5 (`first_empty`, `diagonal_flip`); the s+n count is paper-only (L1/L2) |
| Resource-preserving absorption of the one-bit diagonal (general form: any mechanism forcing CC(D*) <= s) | BARRIER | T128 sec. 7 + correction (8) | - |
| Joint compression C -> J -> W_C -> E_C -> pi_C under H | KNOWN CONSEQUENCE of the PH collapse (Case II); relativizes (T128.R, BGS core CONFIRMED by review) | T128 sec. 5 | - |
| COMPRESS barrier | PROVED (abstract L4) | T126/T127 | `compress_barrier` L4 |
| Temporal tableau lemma | PROVED, known consequence (conditional computational L4) | T127 sec. 1 | `temporal_lower_bound_abstract/_T1` L4; `clock_absorb` L5 |
| Jump function core (monotone K, path independence, block update, absorbing ⊥, monotone J) | PROVED; reviewed | T128 sec. 1 | L5 |
| Hard-prefix core (counting + zero padding) | PROVED | Package B | `hard_prefix`, `hard_prefix_padded` L5 |

Axiom audit: `#print axioms` was run on all 16 theorems; the result is standard axioms only. The independent review of T128 is done; corrections are applied in T128 sec. 12.
The review of the T129 additions is still PENDING.

## Package B - F16 and hard prefixes
### F16 corrected (explicit lower bound)
The best explicit lower bound for B2 circuits is now 4n - O(log n) (Mishra-Santhanam TR26-260 rev. 1, Thm 1.1, read in the original).
- It holds for a function in P: any affine disperser for dimension d gives 4n - O(d), and Li's disperser [37 there] gives d = O(log n).
- Older cites are OUTDATED: 3.1n - o(n) Li-Yang (T39, T43) and the "≈3n" in T23. T43 had already reported the owner's pointer but could not locate it; it is now located and read.
- U2 basis: 5n - o(n) (cited there, not read here).
F16 now distinguishes five things:
- (E) existence;
- (K) construction cost;
- (V) verification cost;
- (X) explicit function family (which class);
- (C) circuit size achieved.
Example: TR26-260 gives (X) P, (C) 4n - O(log n). Counting gives (E) only.
F16 (binding form, owner sec. 3), hard prefixes:
- Unconditional:
  - E: counting;
  - K: exhaustive enumeration in 2^{O(n^2 log n)};
  - V: the predicate is in coNP, and full candidate check runs in 2^{O(n^2 log n)};
  - X: a uniform EXPTIME-constructible family;
  - C: n^2 < CC <= 4k + n.
- Under H:
  - E: unchanged;
  - K: poly time;
  - V: poly time;
  - X: a P-uniform family;
  - C: poly construction and evaluation of the size-O(k) representation.
A certified NO instance is NOT a lower bound for a correct streamer: once p is seen, an absorbing NO state suffices.
The remaining difficulty lies in the consistent prefixes and in detecting the transition to inconsistency (T128 jump point t*).

### Hard-prefix lemma (s = n^2): PROVED
Count: B2 circuits with n inputs and <= s gates number at most (16 (n+s)^2)^s, i.e. at most 2^{s(4 + 2 log(n+s))}.
Set k := s(6 + 2 floor(log2(n+s))) + 1 = O(n^2 log n). This is the Lean `k_suffices` choice and is used throughout.
Then k <= N = 2^n holds iff n >= 12 (checked: n = 11 gives k = 2421 > 2048; n = 12 gives k = 2881 <= 4096). The truth-table reading and the 4k + n bound need k <= 2^n, so n >= 12.
- (0) Existence: some p in {0,1}^k is consistent with no circuit of size <= s.
  Proof: each circuit fixes exactly one length-k prefix, and there are fewer circuits than 2^k prefixes (Lean `hard_prefix`, L5).
  Every truth table extending p is a NO instance of MCSP[s] (Lean `hard_prefix_padded` gives the core).
- (1) Construction by full enumeration: 2^k prefixes × 2^{O(s log s)} circuits × poly(k, s) evaluation = 2^{O(n^2 log n)}. PROVED.
- (2) In FP^{Sigma_2}: find the lex-first hard prefix bit by bit using the formula ∃ p' ⊇ π, |p'| = k, ∀ D ∈ Circ_s: D ≠ p' on [0,k).
  The matrix is poly(k, s), since all k points are evaluated. That is k adaptive Sigma_2 queries. PROVED.
- (3) Under H: in FP (time poly(n) with the unknown exponent; F13 note as in T128 correction (3)). PROVED.
- (4) Verification of a given p: ∀ D ∈ Circ_s ∃ i < k: D(i) ≠ p(i). The inner ∃ is a poly-size disjunction, so this is coNP; under H it is in P. PROVED.
- (5) Padding: f(x) = p[x] for x < k, else 0. Every circuit for f is consistent with p, so CC(f) > s = n^2 (Lean core `hard_prefix_padded`).
  Quantitative upper bound, owner 2.3 (VERIFIED, elementary, basis B2, gates counted, no constants as free nodes):
  - Set m = ceil(log2 k) and pad p with zeros to length 2^m. Then 2^m < 2k.
  - A function of m variables costs T(m) <= 2^{m+1} - 3. Proof: T(1) <= 1 (a constant or a negation is one gate g(x,x)).
    Shannon split f = (x_m AND f1) OR (NOT x_m AND f0) costs 3 B2 gates, so T(m) <= 2T(m-1) + 3.
  - Zero test of the n - m high bits: n - m - 1 OR gates, plus one gate (NOT h) AND g.
  - Total: CC(f) <= 4k + n.
  With the Lean-verified choice k = s(6 + 2 floor(log2(n+s))) + 1 (`k_suffices`) and s = n^2:
  n^2 < CC(f) <= 4n^2(6 + 2 floor(log2(n + n^2))) + n + 4 = O(n^2 log n). PROVED.
  The earlier claim "<= (2+o(1)) n^2 via Lupanov" is WITHDRAWN, for two reasons:
  (i) the rounding 2^m < 2k was ignored (it can double the table);
  (ii) the Lupanov error terms were not checked.
  Only O(n^2 log n) is registered. A coefficient-level Lupanov bound would need its explicit remainder in the original [R], which was not checked here.
  Distinctions (owner 2.2):
  - single value f(x): poly(n) under H (compute p, then read one bit); 2^{O(n^2 log n)} unconditionally;
  - prefix construction: as in (1)-(3);
  - circuit representation: the size-O(k) circuit above, built in time poly(k) once p is known;
  - full truth table: length 2^n, always exponential output.
  Novelty: KNOWN. The hard prefix is the textbook counting step of Kannan's proof and the canonical Range-Avoidance instance. No new theorem is claimed.
- (6) No contradiction with H. Items (2), (4) and (5) are unconditional; (3) and the H versions of (4)/(5) are consequences of H. All of them relativize (oracle circuits: the same count, the same Sigma_2^O formula). So by T128.R no contradiction can follow. Status: META-ARGUMENT (relativization, BGS), not a theorem.
Relation:
- (2) plus H is exactly Kannan's argument (Sigma_2 P not in SIZE(n^k); [R, Kannan 1982, UNVERIFIED in the original]). H gives the P-uniform family f with n^2 < CC(f) <= 4k + n = O(n^2 log n) (n >= 12).
- (2) is the canonical Range-Avoidance instance (the map Circ_s -> {0,1}^k, which stretches).
- [R, from memory, UNVERIFIED]: Korten (FOCS'21) relates FP^NP algorithms for it to E^NP lower bounds. Chen-Hirahara-Ren and Li (STOC'24) give single-valued FS_2P algorithms, hence S_2E not in SIZE(2^n/n).
- The unconditional FP^NP construction of length-poly(s) hard prefixes is OPEN. It would give E^NP lower bounds. That is a different target, not B.

## Package C - does the TR26-260 parameter-space gate elimination transfer to the streaming update? (label RECHENZEIT)
What the technique is (from the original):
- An injective map Phi from a parameter space to the input space, updated dynamically (affine reparameterisation).
- Gates are eliminated by affine substitutions on parameters.
- A minimal AND whose two inputs are unpaired parameters is fixed WITHOUT substitution by pairing the two parameters, with the promise that one of them is later set to 0. That eliminates 2 gates.
- At the end, the image of the parameter space contains a large affine subspace, so an affine disperser is non-constant there.

C1 (link to T119, PROVED as a correspondence; Case I).
- T119 writes a circuit as affine relations plus z_j = a_j · b_j with affine a_j, b_j. A minimal AND with parameter inputs is an equation z = a·b with a, b affine in the parameters.
- Mishra-Santhanam's pairing restricts to the variety {a·b = 0} = {a = 0} ∪ {b = 0} and defers the choice of branch.
- So their argument runs exactly inside T119's representation. The potential decrease is a statement about how many z-equations become constant per parameter dimension spent.
- This is a representation correspondence (Case I). It is not a cost transfer.

C2 (scale barrier, PROVED, elementary).
- B requires: for every k, no streamer with S <= n^k and |U| <= n^k.
- Any lower bound |U| >= c·(S+1) that is linear in the number of inputs of U rules out nothing, since S = n^k and |U| = c n^k <= n^{k+1}.
- More generally, a bound |U| >= g(S) excludes nothing unless g is superpolynomial.
- The technique yields <= linear bounds. Its known limits [Golovnev-Hirsch-Knop-Kulikov, cited in TR26-260 sec. 1.5; not read in the original] say that plain substitution cannot exceed 5n. For the parameter-space version the authors state that the limits are unknown.
- Outcome: BARRIER by scale, for every linear-yield method.

C3 (encoding scope, PROVED, elementary).
- For a bijective re-encoding E' = pi ∘ E of the semantic states, U_{E'} = pi ∘ U_E ∘ (pi^{-1} × id). Arbitrary pi has no small circuit, so circuit size is not encoding-invariant.
- Gate elimination bounds the circuit of ONE fixed function. Any transfer to "all encodings" needs a lower bound on min over pi of |pi ∘ U ∘ pi^{-1}|, a conjugacy-invariant circuit complexity.
- Neither TR26-260 nor anything here bounds that quantity. Scope of any transfer: a FIXED encoding only, which is not admissible as a replacement for B (addendum sec. 5).

C4 (barrier profile; positive point recorded).
- TR26-260 sec. 1.5 states that gate elimination exploits the gate structure and does not work for oracle gates. CORRECTION (review): the paper says this about KNOWN fixed-polynomial lower-bound techniques in general, not about gate elimination specifically. Failing for oracle gates is not BGS non-relativization. No distinction is claimed for this technique.
- Its yield is linear (C2), and its behaviour under the CHOPRS locality barrier is UNVERIFIED here (the fan-in-factor claim is withdrawn).
- H129.1 (OPEN, registered): is there a parameter-space gate elimination with superpolynomial yield on a function family whose truth tables are canonical Stream-Merge update tables?
  Any yes would ALSO give a superpolynomial B2 lower bound for a P^{Sigma_2} function, i.e. P^{Sigma_2} not in P/poly, PROVIDED the canonical Stream-Merge update tables are P^{Sigma_2}-computable (not shown here). That is a much stronger statement than needed, but it is not a replacement target; it is a consequence of the method.
  Necessary test before any work: a potential function whose per-step decrease grows with the number of parameters already eliminated. (The claim "GHKK force non-locality" is withdrawn: UNVERIFIED.)
- C2' (multiple outputs, owner C2): U has poly(n) output bits. Linear bounds in the input length can follow from the input/output model alone (every relevant input must be read). Such bounds carry no superpolynomial content.
- Outcome Package C: the direct transfer of TR26-260 to T127.B(b) is a BARRIER (scale, multiple outputs, encoding scope). No further worker time is allocated (owner decision).
  The barrier concerns this concrete mechanism only. It is not an impossibility proof for every future development of gate elimination.
  H129.1 is archived (owner sec. 8). It is not active. T127.B(b) stays OPEN under the label RECHENZEIT. No transfer was found.

## Filter summary for T129
- F01: the hard-prefix f has CC in (n^2, 4k + n] for n >= 12; it is consistent with parity/IP controls. The gate-elimination bounds hold for affine dispersers only; parity is not one (it is constant on affine subspaces), so there is no false bound.
- F02: the affine-disperser property is dense, and its constructivity is unclear (TR26-260 sec. 1.5: N^{O(log log N)} check). Bounds are linear, so Razborov-Rudich relevance is UNCLEAR at this scale (per the paper; Miles-Viola caveat: no natural proofs against n log^c n under their OWF assumption).
- F03: the hard prefix is Case II. Widths / C1 are Case I.
- F04: n/a.
- F05: gate elimination fails for oracle gates. Pass (C4).
- F06: the hard prefix relativizes; gate elimination does not.
- F07: all encodings: not covered (C3).
- F08: no clocks used.
- F09-F12: n/a or pass. F12: the hard prefix needs no succinct input.
- F13: noted.
- F14: no circularity.
- F15: n/a.
- F16: applied.

## TR26-260 reading completed (owner sec. 4; literature only, no research mission)
- Thm 4.1 (read): any affine disperser f in P for dimension d has B2 size >= 4n - 10d. The proof is CONSTRUCTIVE: given C0 with |C0| < 4n - 10d, it finds x with C0(x) != f(x) in poly(n, 2^d) time.
  With Li's d = O(log n) this is Thm 1.1, 4n - O(log n), with a poly-time refuter.
- Potential (sec. 1.4, eq. (5)): W = s + 4q + sum over unpaired x of wt(x), where wt = 6 if deg(x) >= 1 and 0 otherwise; i.e. s + 4q + 6I.
- Lemma 4.2: while a = m - q > d, each step either finds a d-dimensional affine subspace on which C0 is constant, or reaches m'+s' < m+s with Delta a in {0, -1} and Delta W <= 10 Delta a.
- Summation: W0 <= |C0| + 6n < 10(n - d), so a > d throughout, which forces a constant affine subspace and a contradiction with the disperser property.
- Remark 4.3 (read): for potentials s + beta q + alpha I, the weights alpha = 6, beta = 4 are optimal for this analysis. No reweighting improves the coefficient 4.
- Parameter space: Phi is an injective affine map from parameters to inputs, updated by affine reparameterisation. Pairs P have the promise "one of the two is later set to 0" and replace the quadratic substitutions of [20, 34, 39]. All actual substitutions are affine.
- Fair semi-circuit = an affine system plus an acyclic part.
- Common ground with T119: the affine system plus AND gates with affine inputs is the T119 normal form z = a·b.
- Differences from T119:
  (i) T119 is a static, exact, global representation of the whole circuit. MS is a dynamic restriction to shrinking affine subspaces.
  (ii) MS needs the disperser property of the FUNCTION. T119 needs no property of the function.
  (iii) MS pairs (a, b) to the variety a·b = 0 without committing to a branch. T119 keeps z = a·b exact.
- Barrier context (sec. 1.5, read): relativization is irrelevant because the technique fails with oracle gates. Natural-proofs relevance at linear size is unclear; affine-disperser checking takes N^{O(log log N)}. GHKK give a 5n limit for plain substitution, and a potential-function argument whose limit depends on the potential (paper lines 544-549).
The sec. 1.5 relativization remark concerns known techniques in general. Pairs carry the promise that AT LEAST one parameter is set to 0. Eq. (5) is in sec. 3.

## Status after the owner's consolidation order (2026-11-29)
- T127.B(b): OPEN, label RECHENZEIT. NO VIABLE CANDIDATE REGISTERED. Paused until a new, precisely stated, testable mechanism exists (owner sec. 7).
- Closed routes (no further worker time):
  - one-bit absorption (BARRIER);
  - general recursive proof compression and proof fixed points (KNOWN CONSEQUENCE / T128.R);
  - direct gate-elimination transfer (BARRIER);
  - pure state-size and pure information-flow lower bounds (REFUTED for general algorithms, T127 sec. 3).
- Registered statuses (owner table):
  - COMPRESS barrier: PROVED.
  - Temporal tableau lower bound under H: CONDITIONAL.
  - Clock inequality: L5.
  - Canonical jump function under H: CONDITIONAL.
  - Joint compression under H: CONDITIONAL / KNOWN CONSEQUENCE.
  - One-bit lemma: PROVED.
  - General one-bit diagonalisation: BARRIER.
  - TR26-260 transfer: BARRIER.
- Lean (formal/temporal/):
  - Temporal.lean: L01/L02, abstract and conditional L4; clock_absorb L5.
  - Jump.lean: L03 combinatorial core L5; abstract hard prefix L5.
  - Counting.lean: L04/L05, i.e. non-surjectivity, card of descriptions = (16(n+s)^2)^s, and hard_prefix_circuits.
    The choice of k is L5. The claim "every size-<=s circuit has an exactly-s description" is paper-only (L1).
  - The quantitative CC upper bounds (s+n, 4k+n) are paper-only (L1/L2); there is no gate-level semantics proof in Lean.

## Independent review of T129 (2026-11-29, separate agent, read-only, Lean recompiled)
- CONFIRMED: items (1)-(4); the bound CC(f) <= 4k + n (Shannon recursion, rounding, zero test, ordering), conditional on n >= 12; Lean fidelity and compilation (no sorry, standard axioms); most TR26-260 attributions; and the C2, C2' and C3 barriers.
- WRONG (fixed): "k <= N for n >= 7" (correct: n >= 12); the leftover "(2+o(1))n^2" claims; "GHKK plain substitution only".
- GAP (fixed): unconditional vs. H items in (6); "no contradiction" relabelled as a meta-argument; C4 overstated (softened); F02 "irrelevant" changed to "unclear".
- UNVERIFIED (kept as such): Kannan 1982, Korten FOCS'21, Chen-Hirahara-Ren / Li STOC'24, GHKK details, Lupanov remainders, the CHOPRS fan-in claim.
- Lean caveat: `hard_prefix_circuits` has no hypothesis k <= 2^n. For k > 2^n, `inputOf` aliases, and the statement stays true but is not a truth-table prefix.
