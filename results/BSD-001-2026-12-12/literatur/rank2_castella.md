# State of the art: "analytic rank 2 => algebraic rank 2" for CM curves (Castella 2204.09608v3; Calonge Fabregat 2611.09192v1)

Labels: ZITAT = read in primary text (section given); EXTERN = a claim the paper attributes to others, not checked by me;
OFFEN/Vermutung = my own reading. Source: the downloaded text files only (no PDF page numbers; section numbers used).
Only the Introductions, theorem/conjecture statements and the Section 9 remarks of paper 2 were read. Long proofs were skipped.

## Paper 1: F. Castella, "Generalised Kato classes on CM elliptic curves of rank 2", arXiv 2204.09608v3 (13 Feb 2026)

Setting [ZITAT, Abstract, Sect. 1.2, Sect. 6.1]: E/Q has CM by the maximal order O_K. p >= 5 is a prime of good ordinary
reduction, so p splits in K (p = p p-bar). L(E,s) has root number +1. The class number of K is assumed prime to p (Sect. 1.1, stated for Thm A).
V_pE = Q_p-Tate module of E. Sel(Q,V_pE) is the Bloch-Kato Selmer group, with
0 -> E(Q) (x) Q_p -> Sel(Q,V_pE) -> Q_p (x) Ta_p Sha(E/Q) -> 0  [ZITAT, Sect. 1].
So dim Sel = rk E(Q) + corank of Sha[p^inf]. This exact sequence is the only link between Selmer and MW rank.

### Theorem A [ZITAT, Sect. 1.1; same as Thm 5.2.1]
(phi,g,h) = (theta(lambda_0), theta_{lambda_1}(S_1), theta_{lambda_2}(S_2)) is a triple of CM (by K) Hida families with
chi_{l0} chi_{l1} chi_{l2} = eta_{K/Q}. Assume (i) lambda_i(p) !≡ lambda_i(p-bar) (mod p), i=0,1,2;
(ii) sign(lambda_0 lambda_1 lambda_2) = sign(lambda_0 (lambda_1 lambda_2)^{c-1}) = sign(lambda_0 lambda_2^{c-1}) = sign(lambda_0 lambda_1^{c-1}) = +1.
Then kappa(phi,g,h) is not R_phgh-torsion, Sel_bal and X_bal both have R-rank 1, and
char_R(X_bal,tors) = char_R(Sel_bal / R*kappa)^2. Gives: the two-variable big-diagonal-class main conjecture (Conj. A).
Status: PROVEN theorem (via Rubin's CM main conjecture, Agboola-Howard, Arnold, Hsieh's p-adic triple product L-function).
It is about the Hida family, not about E(Q).

### Theorem B [ZITAT, Sect. 1.2; same as Thm 6.3.1]
Suppose L(E,s) vanishes to positive even order at s=1. Let lambda_0, lambda_1, lambda_2 satisfy (1.5):
psi_E = lambda_0 lambda_1^c lambda_2^c and L(psi_E^{-1} lambda_1^{c-1},0) L(psi_E^{-1} lambda_2^{c-1},0) L(psi_E^{-1}(lambda_1 lambda_2)^{c-1},0) != 0,
and conditions (i)-(ii) of Thm A. Let kappa_p in H^1(Q,V_pE) be the generalised Kato class (it lies in Sel(Q,V_pE) when L(E,1)=0).
Then:
(a) kappa_p != 0  ==>  dim_{Q_p} Sel(Q,V_pE) = 2.
(b) If dim Sel(Q,V_pE) = 2, then kappa_p != 0  <=>  res_p: Sel(Q,V_pE) -> E(Q_p) (x)^ Q_p is nonzero.
Gives: Selmer dimension only (not MW rank, not Sha). Unconditional theorem (no unproven conjecture assumed).
Existence of triples (lambda_i): nonvanishing of Greenberg/Rohrlich [EXTERN].
Remark 1.3 [ZITAT]: kappa_p spans ker(res_p) whenever nonzero, and kappa_p == kappa*_p = log_{E,p}(Q) P - log_{E,p}(P) Q (mod Q_p^x) for a Q_p-basis (P,Q) of Sel.
Remark 6.3.2 says it confirms Darmon-Rotger [DR16] conjectures [ZITAT, only the first line read].

### Theorem C [ZITAT, Sect. 1.3]
Hypotheses of Thm B, plus (1) Sha(E/Q)[p^inf] finite, and (2) (1.6) ord_{s=1} L_p(s) = 2 and ord_{s=1} L*_p(s) = 1.
Here L_p(s) = L_p(psi_E <psi_E>^{s-1}) and L*_p(s) = L_p(psi_E^c <psi_E^c>^{s-1}) are restrictions of Katz's two-variable p-adic L-function.
Conclusion: Sel(Q,V_pE) = Q_p kappa_p + Q_p x_p^(2) is 2-dimensional (x^(2) = "derived elliptic unit" of Rubin).
Proof sketch [ZITAT]: ord L_p = 2 gives r <= 2 (Rubin main conjecture [Rub91 Thm 4.1] + Perrin-Riou [PR84 Ch. IV Thm 22]).
r >= 2 follows from Coates-Wiles [CW77] + p-parity [Guo93]. res_p(x^(2)) != 0 is Rubin [Rub92 Thm 9.5(ii)]. Then Thm B.
Note: Thm C is stated for the p-adic L-function orders. It does NOT start from complex L''(E,1) != 0.
Sha[p^inf] finite is needed only to turn dim Sel = 2 into rk E(Q) = 2 (via the exact sequence). The text says "assume in addition"; I did not locate where it is used in the proof.

### Remark 1.3.1 [ZITAT]: the exact logical status of the p-adic BSD in rank 2
- "ord L_p(s) = 2 ==> dim Sel = 2": known (= the proof of Thm C).
- "dim Sel = 2 ==> ord L_p >= 2" [PR84 Thm 22], with equality iff the p-adic height pairing of [PR84 Ch. IV] for psi_E is non-degenerate.
- For L*_p: dim Sel = 2 ==> ord L*_p >= 1 [Rub94 Thm 5], with equality iff: height pairing non-degenerate AND #Sha[p^inf] < inf AND <kappa*_p, kappa*_p>_p != 0.
- Both converses are predicted by the p-adic BSD conjecture [BGS84, Rub94] and are OPEN (conjectures).

### Numerical examples in paper 1
None found (grep for example / curve labels / y^2 returned nothing).

## Paper 2: M. Calonge Fabregat, "Elliptic units, derived Heegner classes and the p-adic BSD quotient of CM elliptic curves of rank two", arXiv 2611.09192v1 (Nov 2026)

Setting [ZITAT, Abstract, Sect. 1.1]: E = E_D: y^2 = x^3 - Dx (D fourth-power-free, K=Q(i)), rank E(Q) = 2 ASSUMED. p ≡ 1 (mod 4), good reduction.
q_inf = L''(E,1)/(2 Omega_E Reg_inf); q_p = c_2(p) / ((1-alpha^{-1})^2 Reg_gamma) (c_2 = coefficient of T^2 of the Mazur-Tate-Teitelbaum
cyclotomic p-adic L-function; Reg_gamma = cyclotomic p-adic regulator).
IMPORTANT: this paper presupposes algebraic rank 2. Nothing in it proves analytic rank 2 => rank 2. Its subject is the identity q_p = q_inf.
[ZITAT Sect. 1.1] "X is not known to be finite for a single curve of analytic rank at least two [25]".

- Conjecture 3.8 [ZITAT, Sect. 3.4]: E = E_D of rank two, p ≡ 1 (4) of good reduction, det H != 0. Then q_inf in Q and q_p = q_inf in Q_p. OFFEN.
  Given complex BSD (q_inf = A_E) it is the exact p-adic BSD of [MTT]. Verified mod p^3 for 5520 pairs (E,p), conductors up to 3.9e12 (Sect. 1.3).
- Theorem A (Thm 3.5, Cor 3.6, Thm 3.7) [ZITAT, Sect. 1.2]: assume Sha(E/Q(i))[p^inf] finite and det H != 0 (H = cyclotomic p-adic height matrix of generators
  P_1, P_2). Then the quadratic term of the Katz measure at psi_E is q_p times an explicit quadratic form in (a,b) involving det H and j (anticyclotomic height).
  If p is non-anomalous and a_p !≡ 1 (mod p): M' ≡ -c q_p j'^2 (mod p). If v_p(j)=1: values M_1..M_m determine q_p mod p^m.
  Hypotheses finite Sha and det H != 0 are NOT proven in general. Gives: q_p computed from critical Hecke L-values (not an existence-of-points statement).
- Theorem B (Thm 4.2, 4.3) [ZITAT, Sect. 1.2]: assume Sha(E/Q(i))[p^inf] finite, det H != 0, Delta = det H - j^2 != 0 (p may be anomalous).
  Rubin's rank-two elliptic-unit class x* in E(K)(x)Q_p equals q_p * (explicit vector adj(H + iota_p(i)^{-1} J) l) in a basis of E(Q)(x)Q_p, so its position is determined by q_p.
  Uses Rubin [47 Thm 2.5, Prop 9.4, Thm 9.5] and the exact constant of Thm A. Relies on Castella [22]: kappa_p spans the line of vanishing logarithm.
- Theorem C (Thm 5.9, 6.2, 6.4) [ZITAT, Sect. 1.2; statement summarised]: hypotheses 5.1 (below): D = zeta * Q_v, zeta in Q_p^x.
  Consequence: q_p * s_F in (Q_p^x)^2, and q_p in prod c_v(E) * (Q_p^x)^2. So q_p/A_E is a square when Sha is finite. Unconditional given H1-H6.
  Hypotheses 5.1 [ZITAT, Sect. 5.1]: (H1) rk E(Q) = 2 = ord L(E,1) and ord L(E^chi,s)=1; (H2) p ≡ 1 (4), p !| N_E;
  (H3) -d odd fundamental discriminant, all primes dividing N_E and p split in F=Q(sqrt -d); (H4) p !| 6 h^-_K D_{F+};
  (H5) c_2(p) != 0; (H6) Q_2 != 0 (a certain computable quantity; defined in (5.1), not read). Each is a finite computation.
  (H1) ASSUMES the rank. Examples: E_56 with F=Q(sqrt -31), Heegner points of conductor 25 and 125, checked mod 25; E_{-289} with F=Q(sqrt -111), mod 5 (Sect. 1.3).
- Theorem D (Thm 7.4, 7.6, Cor 7.5) [ZITAT, Sect. 1.2]: assuming additionally log_E(Q_v) != 0 (nonvanishing of the formal log of derived Heegner class)
  L_p^BDP vanishes to order exactly 2, and the Agboola-Castella formula holds up to a p-adic unit; integral anticyclotomic main conjecture holds
  (with Burungale-Castella-Skinner [17 Thm 1.2.4(a)]).
- Sect. 9.1 [ZITAT]: "In rank two the p-adic objects that we control (Rubin's class, the derived Heegner class, Kato's derived class) lie on lines of E(Q)(x)Q_p that
  are not defined over Q, and no archimedean formula for them is known." Open question 9.3(1): archimedean (Gross-Zagier type) formula for D or x*.
- Numerical examples [ZITAT, Sect. 1.3]: 5941 pairs (E_D, p), p <= 41, N_E <= 3.9e12; q_p = q_inf mod p^3 in all 5520 pairs where Thm A applies;
  226 curves with Sha_an = 4, 20 with Sha_an = 9; E_56 at p=5: q_5 ≡ 1 (mod 5^12); E_17 at p=5 (Bernardi-Goldstein-Stephens [9]).

## The logical gap: L(E,1)=L'(E,1)=0, L''(E,1) != 0  ==>?  rk E(Q)=2 (OFFEN; my reading of the above)

Known pieces (CM, p splits in K, p >= 5 ordinary; "known" = theorems quoted above):
 1. Sign +1 and L(E,1)=0 give ord >= 2 (parity), and kappa_p lies in Sel(Q,V_pE).
 2. Thm B: kappa_p != 0 ==> dim Sel(Q,V_pE) = 2.
 3. Thm C: ord_{s=1} L_p(s) = 2 (+ ord L*_p = 1 + Sha[p^inf] finite) ==> Sel is 2-dim (and rank 2 via Sha finiteness).
Gaps, each concretely:
 G1. Complex -> p-adic: nothing links L''(E,1) != 0 (complex) to ord_{s=1} L_p(s) = 2 or to kappa_p != 0. Needed: "q_inf != 0 finite  <=>  q_p != 0 finite", i.e. precisely
     Conjecture 3.8 (q_p = q_inf) or a weaker nonvanishing form: c_2(p) != 0 (H5) and the p-adic regulator Reg_gamma != 0. Paper 2 says this is open even in the CM
     rank-2 case; in rank 1 it is the Perrin-Riou/Rubin theorem since a Heegner point computes both sides. In rank 2 no such point exists (Sect. 1.1).
 G2. Nonvanishing of kappa_p (equivalently, given dim Sel=2, res_p != 0, i.e. some Selmer class not in ker of the localisation map; conjecturally log_{E,p} is injective on
     the rank-2 part) is not known unconditionally. kappa*_p != 0 is the p-adic analogue of the regulator.
 G3. Direction analytic -> Selmer: L_p ord = 2 is a statement about p-adic L, not about L(E,s). To get ord L_p = 2 one needs the p-adic height pairing
     <,>_p to be non-degenerate (Remark 1.3.1; det H != 0 in paper 2, conjectural) and p-adic BSD.
 G4. Selmer -> Mordell-Weil: needs Sha(E/Q)[p^inf] finite (open for every curve of analytic rank >= 2, paper 2 Sect. 1.1 citing [25]). Without it only
     rk E(Q) <= dim Sel = 2, and rk >= ... not available. 
 G5. Rank >= 2 side: Coates-Wiles + p-parity give Selmer dimension >= 2 only (r >= 2 in Thm C is for dim Sel, NOT for E(Q)). Actual rational points of rank 2 would need a
     Gross-Zagier-type construction/formula; paper 2 Sect. 9.3 lists it as open.
 Conclusion: neither paper proves "analytic rank 2 => rank 2". Best available (Thm C) is: p-adic analytic rank 2 data + Sha[p^inf] finite => dim Sel = 2.
 The complex statement requires G1 and G4 (and G2/G3) -- the quantity to show nonzero is q_p (leading p-adic coefficient/regulator) and its relation to q_inf = L''(E,1)/(2 Omega Reg_inf).
