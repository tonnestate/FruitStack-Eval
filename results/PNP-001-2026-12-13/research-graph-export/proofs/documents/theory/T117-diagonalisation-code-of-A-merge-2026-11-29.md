# T117 - Merge of T5, T21-T37, T43, T45, T61-T71, T81 with T93 sec. 9-12 (Opus 5.5, 2026-11-29)

STATUS: merge + two new analytic checks (sec. 4, 5). Same model family, NOT_REVIEWED. Sources read in full by two
read-only extraction agents (Sonnet), conclusions here checked against the quoted lines; T27 and T5 sec. 4 read directly.

## 1. Repeated work (today vs. earlier notes)
| T93 item (2026-11-29) | earlier source | relation |
|---|---|---|
| sec. 9 Q-C short-witness brute force (NP in SUBEXP) | T5 U3 (11-16, VALID, folklore) | rediscovery |
| sec. 11 "algorithm as proof object", Pi criterion | T67 Q4/Prop 7.1, T68 Prop 4 + O3, T69 sec. 6, T70 l.22, T71 l.23, T81 (11-28) | same programme; candidates there all [?] |
| sec. 10/12 "derivation from H is already a proof of not-H" | T68 Cor. 3 | same test |
| relativization of P=NP constructions | T68 Prop 4, T27 (BGS) | same |
| sec. 12 no-amortization reading of SoI | T66 sec. 3, Thm 10.6 (representation relocates cost) | related, not identical |
New today (no earlier counterpart found): algebrization of B (T93 sec. 11), cost-return lemma (sec. 10, scoped), SoI tests 1-4
(sec. 12), owner's approximate-degree control class H'_n, owner's CHMY exponent bound and compression barrier.

## 2. "Three diagonals"
RECONSTRUCTED ASSIGNMENT (owner 2026-11-29: fits the research architecture of the time, but even after a targeted chat search the
owner can NOT confirm that these are exactly the three diagonals originally meant; the phrase occurs nowhere in theory/ or
proofbook.jsonl). Reconstruction from T27, not a quoted source, not confirmed. T27 holds exactly three diagonal constructions:
(D1) direct time-hierarchy diagonal D (EXP-complete, Lemma E: D in NP <=> NP = EXP);
(D2) reverse architecture P=NP => DTIME(t) in DTIME(t^{1/2}) => hierarchy contradiction, needs Lemma S (DTIME(t) in Sigma_k TIME(t^eps));
(D3) indirect diagonalisation / alternation trading (ceiling 2cos(pi/7), Buss-Williams).
Status: reconstructed assignment, unconfirmed; nothing else in the stock matches.

## 3. Diagonal constructions and where each stops
- D1: relativizes; certificate mechanism for D is stronger than P != NP. Closed as a route.
- D2: Lemma S open; SAT tableau gives no speed-up (T27 l.28-29). Under P=NP only T66 sec. 3 [D]: DTISP(T,S) in DTIME((TS)^{k^2/2}).
- D3 / PO-U (T5 sec. 4): the check "does alternation trading survive small-fan-in oracles" was never done (T5 l.78-80); see sec. 4.
- Code-of-A (T67-T71, T81): D(<F>) blocked by Prop 7.1 (global dimension >= 2^m); surviving form = T68 sandwich R in C in W (O1-O4 open);
  T71 relativizes; T81 collisions = O* (MMW premise), failure points F1-F5.
- Space-hierarchy after information transfer (T35 K1/D1): only non-SAT languages; D1(a)+(b) open.

## 4. PO-U check (new, partial; PO-U stays OPEN)
Alternation trading proves NTIME[n] not in DTISP[n^c, n^{o(1)}] and transfers it to SAT through quasi-linear reductions with
polylog-time bit access. Murray-Williams (CCC 2015, ToC 2017) [R] show MCSP is not NP-hard (not even PARITY-hard) under local
reductions computable in time n^{1/2-eps}. CORRECTION (owner 2026-11-29): this excludes only those time-bounded projections.
For logtime-uniform AC0 reductions Murray-Williams give only conditional consequences (NP-hardness of MCSP under them would imply
new circuit/uniform lower bounds, not a contradiction; exact consequence list to be quoted from MW sec. 1 before use [R, unchecked here]). So the route
"SAT hardness of MCSP + alternation trading" is NOT closed; it is open under reductions outside the excluded class.
Sub-questions: (a) does alternation trading survive oracle tapes of length <= space (INFERRED plausible, not proved; if it
relativizes there, MMW Thm 1.2 blocks that variant, T5 l.78-80); (b) which reduction class between local-n^{1/2-eps} and
logtime-uniform AC0 suffices for the transfer into Streaming[poly,poly], and what does MW give conditionally for it.
The earlier wording "blocked unconditionally" overstated the scope and is withdrawn.

## 5. Degree test for the Pi candidates of T69-T71 (new)
T93 sec. 11: B fails relative to TQBF and to its multilinear extension A~, with oracle fan-in L = poly(s) = poly(n).
An oracle gate of fan-in L is a single gate of F2-degree (or real multilinear degree) up to L = polylog N.
Hence any argument that uses only "each gate satisfies a polynomial relation of degree <= d with its inputs" for d >= L applies to
the oracle streamer as well and cannot prove B. T69 (masked-affine gate relations), T70 (residual q_g = w_g + gate_g(w_a,w_b)) and
T71 (degree-2 relation between three copies of S) pass this test ONLY if the global argument
(a) uses the constant gate degree (<= 2) essentially, and
(b) is not invariant under replacing a sub-circuit by one gate of degree poly(n).
(b) is locality in another form: an oracle gate is a collapsed super-polynomial sub-circuit. No note yet states which global
composition step uses (a) and (b); this is the precise open obligation for T68 O2/O3 and T69 sec. 6.

## 6. Open, in order of what blocks the most routes
1. A global composition step with properties 5(a)+(b) (blocks T68 O2/O3, T69-T71, T81 F1).
2. PO-U: proof or refutation that alternation trading relativizes for short oracle tapes (closes or reopens D3).
3. T27 Lemma S and T35 D1 (both non-relativizing; D1(a) alone gives P != PSPACE).
4. 32 earlier refutations not re-audited (T64).
