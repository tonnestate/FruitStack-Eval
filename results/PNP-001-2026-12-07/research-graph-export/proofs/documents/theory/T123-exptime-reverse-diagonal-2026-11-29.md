# T123 - EXPTIME reverse diagonal ("P=NP => compact EXP tableaux => P=EXP => contradiction"): exact status (Opus 5.5, 2026-11-29)

Owner order 2026-11-29 (Prio 0: "EXPTIME Reverse Diagonalisation and Universal Computational Reduction").
Numbering note: the owner's "T119 affine gate reduction" is NOT the file T119 (rooted rank-2 determinant).
It is recorded here as sec. 1.

## 1. Affine gate reduction (owner; CORRECT, classical)
Replace every AND output by a new variable z_j. Then all wires are affine over F_2 in (x, z), and the circuit is equivalent to the
quadratic system z_j = a_j(x,z) b_j(x,z). For each x there is exactly one solution (induction along the topological order).
Classical: circuits as MQ systems over F_2 / Tseitin-type encodings [R]. Same mechanism as T52 elimination and the T84
uniqueness decoder. Novelty not claimed.

## 2. The reverse diagonal, as specified
Scheme: an EXP-complete D (Lemma E of T27: the universal and diagonal languages U, D are EXP-complete) and a poly-size circuit C
that returns single tableau bits of the run on x. Verification: EXISTS C FORALL i Consistent(C, i), a Sigma_2 statement.
Under P=NP, Sigma_2 P = P, so D would be in P, contradicting the time hierarchy.
Owner (correct): the existence of C does not follow from P=NP; that is the open obligation Q.

## 3. Theorem (classical; the obligation Q is FALSE under P=NP, so Q is equivalent to P != NP)
Claim: P=NP => EXP is not contained in P/poly. In particular, under P=NP no EXP-complete D has poly-size tableau-bit circuits C.
Proof [R: Karp-Lipton-Meyer; Babai-Fortnow-Lund]:
- EXP in P/poly => EXP = Sigma_2 P (Meyer). The tableau-bit circuit C is exactly the object guessed by the Sigma_2 verifier.
- P=NP => Sigma_2 P = P.
- Together EXP = P, contradicting the time hierarchy theorem.
Consequences:
- Q ("P=NP => compact tableaux for some EXP-complete D") implies, under P=NP, its own negation. So Q holds iff P != NP
  (vacuously). Q is a REFORMULATION of the target, not a step towards it (memory rule).
- The chain points the other way: P=NP FORCES incompressibility of EXP tableaux. Quantitatively (= T93 sec. 10 LEMMA KR, cost return):
  if SAT is in DTIME(n^k), then Sigma_2 TIME(s) is in DTIME(s^{O(k^2)}). So E needs circuits of size 2^{Omega(n/k^2)}, and
  Sigma_2 E = E needs 2^l/l (Kannan).
- Provenance: the same route as T27 D1 / Lemma E ("a certificate mechanism for D would prove NP = EXP", T117 sec. 3: D1 closed as a
  route). Rediscovery with the Sigma_2 strengthening; not new.

## 4. Barrier check (owner sec. 9)
- Relativisation: with A = TQBF, P^A = NP^A = PSPACE, the hierarchy holds relative to A, and EXP^A = EXP is not in P^A.
  So any proof of "P=NP => D in P" for D in EXP \ P is non-relativising.
- Algebrisation: the same with the multilinear extension of TQBF (T93 sec. 11). Non-algebrising.
- Which D can work at all: if D is in PH, then "P=NP => D in P" is immediate, and D notin P is the same as P != NP.
  If D notin PH, the implication needs P=NP to collapse more than PH, which no known technique gives.
  So the completion criterion of sec. 11 ("P=NP => D in P with D in EXP \ P") is satisfiable only by proving PH != P in another form.

## 5. What is salvageable (rescue attempts, owner rule)
- R1 (turn the direction around). Under P=NP, compactness fails for EXP, but P=NP makes other objects compact.
  Search, approximate counting (Stockmeyer), Kt/pK^t, MCSP in P, learning of P/poly.
  A contradiction needs an UNCONDITIONAL lower bound for one of those objects. Target B is exactly such a pair: MMW Thm 1.3 proves
  "P=NP => search-MCSP[n^2] in Streaming[poly,poly]", and B is the unconditional lower bound to prove.
  The EXPTIME architecture does not replace B; it reproduces B's shape.
- R2 (fine-grained clock gap; T118/T122). The [HC] two-clock diagonal needs a public gap n^{2b}. Under P=NP the overhead exponent k
  is unknown (owner's barrier "unknown polynomial running-time exponents"). A Boolean diagonal works only if the P=NP simulation
  overhead lands in the PRIVATE budget (H122.1). That is the only place in the stock where "P=NP makes something cheaper"
  and "hierarchy makes it expensive" meet at the same resource.
- R3 (description vs circuit, owner sec. 3). EXP tableaux always have short DESCRIPTIONS (Kt = O(n)), but under P=NP no short
  random-access CIRCUITS (sec. 3). The gap between description length and evaluation cost is the content of Kt vs pKt.
  Under P=NP, pKt ~ Kt for poly-time-bounded descriptions [R, from memory], but not for exponential time bounds.
  Hypothesis H123.1: a USCCL-type invariant should measure "evaluation cost of the best short description". On EXP tableaux it is
  provably exponential under P=NP (sec. 3). The question is whether it is preserved by the reductions of the search-MCSP streamer
  (MMW Thm 1.3). If yes, it gives a lower-bound measure for B whose largeness on EXP tableaux is already proved conditionally.

## 6. Status for the completion criterion
No complete chain. The EXPTIME reverse diagonal in the specified form is provably equivalent to P != NP (sec. 3), so it is not a
sufficient chain. Open and live: H122.1 (private gap decision) and H123.1 (evaluation-cost invariant transported along MMW Thm 1.3).
