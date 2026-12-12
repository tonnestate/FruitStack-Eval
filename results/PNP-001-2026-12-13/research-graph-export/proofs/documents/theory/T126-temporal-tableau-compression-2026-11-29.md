# T126 - Temporal structural complexity / tableau compression (owner proposal "T120 TSCC", 2026-11-29) (Opus 5.5, 2026-11-29)

Naming: the owner proposal is called "T120". T120 already exists (HC-set indicator control). It is filed here as T126.

## 1. Owner chain, checked
D in EXP \ P (time hierarchy [R]). C_x = circuit with n_t + n_i inputs that outputs bit (t, i) of the tableau of D on x.
R(x, C, t, i) = local window consistency at (t, i), the input row equals x, and the accept bit is at the end.
- If C_x of size q(|x|) exists for ALL x, then D in Sigma_2 P. CORRECT. (t, i) has poly(n) bits; R is checked in poly time.
- P=NP => Sigma_2 P = P [R]. CORRECT. Three-clock absorption T1^c = o(T2), T2^c = o(T3): CORRECT. It is not needed for this chain.

## 2. Status correction to the owner table: "polynomial tableau size under P=NP" is not open. It is REFUTED under P=NP.
L126.1 (elementary; same reasoning as Karp-Lipton-Meyer [R]): P=NP => for every D in EXP \ P and every polynomial q,
infinitely many x have no tableau circuit of size q(|x|).
Proof: otherwise sec. 1 gives D in Sigma_2 P = P, a contradiction. (The ON-PROMISE version requires correctness for all x of length n;
if C_x failed only for finitely many lengths, hard-wire them.)
So the obligation "P=NP => C_x small" is satisfiable only if its premise is false. It is EQUIVALENT to P != NP (vacuous form).
This is the same equivalence as T123 (EXPTIME bridge Q). Reformulation, not reduction.

L126.2 (explicit size, elementary): let D be in DTIME(2^{n^3}) \ DTIME(2^{n^2}) and assume P=NP. Padding [R] gives
Sigma_2 TIME(t) in DTIME(t^c) for a fixed c, for time-constructible t. Tableau circuits of size s(n) then put D in
Sigma_2 TIME(poly(n^3 + s)) in DTIME(poly(n + s)^c). Hence s(n) >= 2^{Omega(n^2)} for infinitely many n.
Reading: under P=NP, EXP tableaux are EXPONENTIALLY incompressible. That is the opposite of the needed transfer.

L126.3 (location between known classes): "all EXP tableaux have poly circuits" (TAB) satisfies
EXP in P/poly => TAB => EXP = Sigma_2 P.
The first implication holds because the tableau bit function (x, t, i) is in EXP. The second holds by sec. 1.
Whether TAB <=> EXP in P/poly holds is open here. H126.3 records it.

## 3. Barrier: the transfer must be non-relativizing
Time hierarchy, the Sigma_2 encoding and P=NP => PH=P all relativize. Take an oracle A with P^A = NP^A, e.g. A = TQBF [R, Baker-Gill-Solovay].
Relative to A, L126.1 holds. So every proof of "P=NP => TAB(D)" must FAIL relative to A.
Consequence: the temporal / Koopman / USCCL measure must use a non-relativizing property of P=NP.
The known non-relativizing tools are arithmetization (IP=PSPACE, MIP=NEXP [R]) and local checkability of the tableau (PCP [R]).
The local relation R in sec. 1 is itself a relativizing ingredient.

## 4. Rescue directions (hypotheses, not results)
- H126.1 (non-relativizing property). Find a property Pi of the low-degree extension of the tableau with two features:
  (a) it follows from P=NP;
  (b) Pi implies TAB for some D in EXP \ P.
  Necessary test: Pi must be FALSE relative to TQBF. Candidate: P=NP makes the PCP/sum-check prover for the tableau LDE poly-time
  on poly-size SUB-tableaux [check needed]. It does not give a poly-size whole tableau. That gap is the object.
- H126.2 (link to target B; side route). The tableau truth tables tt(T_D(x)) form a natural instance family F_D for MCSP.
  B restricted to F_D implies B, so it is a STRONGER target. It is admissible only as an extra sufficient route, not as a replacement for B.
  Under P=NP, L126.2 shows that these instances have exponential circuit complexity. Search-MCSP on F_D must therefore output large circuits.
  Test: is the MMW streaming algorithm under P=NP (Thm 1.3 direction) on F_D compatible with the row-by-row generation of tt(T_D(x))?
  A one-pass streamer over tableau rows is a time-ordered reader; this is where "time as structure" enters B.
- H126.3. Decide TAB <=> EXP in P/poly, or find an oracle separating them.
- Control: PARITY / matching / g (T120). In P, tableaux are poly-length, so TAB is trivial. No measure may call them hard (passes).
