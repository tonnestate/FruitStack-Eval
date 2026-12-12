# Literature map: analytic rank 2 => Mordell-Weil rank 2, Sha control (state of the art as read 2026-12-11)

Labels: ZITAT = read in primary text (arXiv full text via alphaXiv / local file), section given. EXTERN = claim of a cited
third party, not checked. OFFEN/Vermutung = my own inference. No theorem here is mine.
Not read: arXiv 2611.11566 (rank-1 p-converse, only cited via the Burungale-Tian notes); the OpenAI papers OA1/OA2 themselves.
Notation: s_p(E)=corank_{Z_p} Sel_{p^inf}(E/Q); r_p^+ = corank of Sel(Q,E[p^inf]) in Kim's notation.

## 1. Kim, arXiv 2609.15328 (Kolyvagin's conjecture, Sha via Heegner points)
Standing hypotheses (ZITAT, Intro + 1.5): E/Q non-CM, p>=5 good, E[p] surjective ("large image"); supersingular p: E semistable.
K imaginary quadratic: (generalized) Heegner hypothesis, p splits, twist E^K has analytic rank <=1 (so w(E/K)=-1); in the
supersingular case further: odd disc < -4, nu(N^-) even, 2 splits, etc. (1.5.2). Note: the Selmer rank hypothesis is on E/Q.
- Thm 1.1 (ZITAT): assume r_p^+ >= 2. TFAE: (1) Sha(E/Q)[p^inf] finite; (2) for every k>=1 with p^{k+d-1}Sel(K,E[p^inf])/div=0 and every
  n_k with nu(n_k)=r_p^+-1, the derived Heegner point P_{n_k} lies in p^d(E(Q)+p^k E(K[n_k])); (3) same for the specific points
  P_{n_{k,i}}, i=1..r_p^+ of (1.1). Here d=d(kappa^Hg) is the invariant (2.3). It is an EQUIVALENCE, not an unconditional
  finiteness theorem; it never assumes or yields analytic rank information.
- Thm 4.1 (Kolyvagin, ZITAT, citing [Kol91a Thm4],[Zha14]): under Kolyvagin's conjecture (nonvanishing of kappa^Hg), r_p^+ = ord(kappa^Hg)+1,
  ord = min{nu(n): kappa_n != 0}. So Selmer corank 2 <=> kappa_1 (Heegner class) =0 and some kappa_l != 0 for a single Kolyvagin prime l.
- Thm 4.4 (ZITAT): existence of r_p^+ derived Heegner points with nu = r_p^+-1 generating p^d Sel(K,E[p^{k+d}]) = (Z/p^k)^{r_p^+}
  (construction of Selmer classes; these are cohomology classes, not shown to be images of points).
- Cor 1.2 (ZITAT): IF Sha[p^inf] finite THEN the derived Heegner points mod p^{k+d} equal the image of p^d E(Q); i.e. Heegner points give a p-adic approximation of E(Q).
- Thm 1.4 (BCGS, Kim, ZITAT): Kolyvagin's conjecture holds for non-CM, good ordinary p>=5, large image, K as above.
  Thm 1.5 (ZITAT, new): same for semistable E at good supersingular p>=5. Cor 1.6: (str) module structure of Sel and (constr) Sel contained in
  the span of kappa^Hg, for semistable E, every good p>=5 with irreducible E[p].
- Thm 1.7 / Cor 1.8 (ZITAT): partial Ciperiani-Wiles: elements of Sha[p^inf], (N,p)=1, split in a ring class extension of an imaginary quadratic field.
- Intro remark (ZITAT, 1.1.1): "almost no theoretical result towards finiteness of Sha[p^inf] when analytic rank >1 [Coa12]"; for corank<=1 finiteness follows from the strong p-converse.
ANSWER to the question for analytic rank 2: (i) Selmer rank <=2: NO, nothing in Kim bounds s_p by analytic data; (ii) Sha[p^inf] finite: only as the
equivalence (1)<=>(2)/(3), i.e. conditional on an unproved Heegner-point divisibility statement in E(K[n_k]) (needs r_p^+>=2 as input, i.e. Selmer rank already known);
(iii) construction of points: no, only Selmer CLASSES (Thm 4.4), shown to come from points iff Sha finite (Cor 1.2, one direction conditional).
Kolyvagin-system nonvanishing (kappa^Hg != 0) is already a theorem in the stated cases; the missing inputs are (a) kappa nonvanishing at level nu=1 is NOT automatic: it is
equivalent to r_p^+=2, and (b) divisibility (2).

## 2. Fornea, Plectic Heegner classes, arXiv 2603.28327
Setting (ZITAT, 1.1): F totally real, E/F CM quadratic, A/F modular elliptic curve, conductor unramified in E, n^- squarefree, rho_bar has image containing SL_2(F_p), p>=5 (Ass 1.1, 1.4).
- Thm A (ZITAT): construction of a plectic Heegner class kappa_{A,S}^chi in H^1_f(E^{(x)S},V_p A) (x) H^1(L_c,V_p A)^chi (Cor 4.24). Unconditional construction (given Ass 1.1, 1.4). NOT shown Selmer.
- Thm B (ZITAT; F=Q,S={p}; Ass 1.1,1.4,1.5): (1 - eps_p sigma_p) kappa = mock plectic invariant Q^chi_{A,S} of Darmon-Fornea.
- Thm C (ZITAT; Ass 1.1,1.4,1.5,1.7): loc_w(kappa) lies in H^1_f and equals the plectic Heegner point P^chi_{A,S} of [FG23b].
- Thm D (ZITAT): plectic Abel-Jacobi map on CM points.
- Conj 1.9 (ZITAT, conjecture): chi primitive: kappa Selmer <=> r_an(A/E,chi) >= r; if r_an < r then kappa != 0.
- Conj 1.10 (ZITAT, conjecture): if r_alg(A/E,chi) >= r then kappa != 0 <=> r_alg = r; and kappa = det(w), w in wedge^r A(L_c)^chi, where
  det(P_1^...^P_r) = determinant of the r x r matrix with rows (iota_{p_1}(P_i),...,iota_{p_{r-1}}(P_i), Kummer(P_i)) (local logs / Kummer images at the r-1 primes of S, one global Kummer entry).
Rank 2 (r=2, F=Q, S={p}): conjecturally kappa = det of a 2x2 matrix [log_p(P_i), K(P_i)] i.e. a regulator-type pairing of two independent points (OFFEN reading of the definition; Fornea-Gehrmann Conj 2.16 states it as image of wedge^2 E(H_c)^chi). Proven: construction and comparison (Thm A-D) only; no nonvanishing, no link to L'' (no plectic Gross-Zagier proven), no rank statement.

## 3. Fornea-Gehrmann, arXiv 2311.03100 (Iwasawa theory and mock plectic points)
Hypotheses (ZITAT, Ass 1.1, 1.2): p inert in K, E/Q multiplicative at p, N unramified in K, N^- squarefree with even number of prime factors (so root number of E/K is +1), K != Q(i),Q(sqrt-3); p>5, rho_bar surjective, rho_bar ramified at l | N^- with l^2 = 1 mod p.
- Thm 1.3 (= Thm 3.4, ZITAT): suppose L(E/K,1)=0 and the mock plectic invariant Q_K != 0. Then r_p(E/K)=2 (Selmer corank over K) and max{r_p(E^+/Q)+delta^+, r_p(E^-/Q)+delta^-}=2, delta^pm=1 iff a_p(E^pm)=+1. Proof: one inclusion of Perrin-Riou's Heegner point main conjecture (multiplicative p) via bipartite Euler systems (Thm 3.3).
  Hence: CONDITIONAL on Q_K != 0 (they state "we do not yet know how to check non-vanishing of Q_K numerically"); gives Selmer corank (<=2 / =2), not Mordell-Weil rank and not Sha finiteness (Rem 1.4: Sha[p^inf] finite would turn it into rank).
- Conj 2.13 (ZITAT, conjecture): L(E/K,chi,1)=0: Q_chi != 0 <=> r_alg-type quantity = 2. Conj 2.16: Q_chi in image of the regulator wedge^2 E(H_c)^chi -> ... : P^Q -> K(P)(x)K_p^{-a_p}(Q) - K(Q)(x)K_p^{-a_p}(P).
  (the 2x2 determinant; conjectural). Examples 1.5-1.7 (37a over Q(sqrt-2), 109 over Q(sqrt-2), 817 over Q(sqrt-7)) only "expected" Q_K != 0.

## 4. Castella-Sano, arXiv 2611.34704 (equivariant Heegner main conjecture, Darmon's refined BSD for Heegner points)
- Conj B (ZITAT, 3.10, equivariant Heegner point main conjecture) proved as Thm 3.15 for p>2 good ordinary, p split in K, "mild hypotheses".
- Thm 2.6 (ZITAT) hypotheses: L/K ring class ext of admissible conductor m; (a) good ordinary at p; (b) p does not divide h_K; (c) rho_{E,p}|G_K surjective; (d) p splits in K;
  (e) E(F_p)[p]=0; (f) E(F_{l^2})[p]=0 for l|m; (g) E[p] ramified at all l|N. Also (Conj 2.2 setup) Sha(E/K) finite assumed and r=rank E(K). Output: Darmon's theta-element theta_L lies in E(L)^{(x)2} (x) I^{r-1}
  (order of vanishing, part (i)), and the leading term = unit * c_phi^2/u_K^2 * #Sha(E/K) * R_L (p-part of Darmon's leading coefficient formula, part (ii)), R_L Darmon's enhanced regulator.
  Relevance: gives a Heegner-point formula for the REGULATOR-and-Sha leading term in higher rank, but presupposes r = rank E(K) and Sha finite; it does not prove either. Rank-2 over Q (via E/K with E^K rank 0 or 1) not addressed there.

## 5. Naccarato, arXiv 2611.21447 (prescribed analytic rank >= 2)
- Thm 1 (ZITAT): assuming RH for all L(E_d,s), infinitely many quadratic twists of any E/Q have analytic rank 2 or 4. Thm 2 (ZITAT): RH for twists of y^2=x^3-x: infinitely many with odd analytic rank in [3,17].
- Mechanism (ZITAT, 2.3, 4.3): a non-torsion point (Le Boudec) plus Gross-Zagier-Kolyvagin forces r_an>=1 (BSD known for r_an<2), root number +1 forces r_an>=2; explicit formula gives average r_an<6. Pure statement on r_an; no r_alg = r_an for rank 2.
- EXTERN (cited there): Zywina proved infinitely many E/Q with rank exactly 2 (arXiv 2502.01957), rank 3,4 later; Smith: BSD => Goldfeld.
- Statement (ZITAT, 1.1): "we cannot currently prove that a single elliptic curve E/Q has analytic rank r for any r>3"; "difficulties arise only when r_an >= 2".

## 6. Burungale-Tian, arXiv 2612.09147 (notes on p-converse as announced by OpenAI)
- Announced theorem (ZITAT, Intro; EXTERN as to OpenAI's OA1): for every E/Q, every prime p, r in {0,1}: s_p(E)=r => ord_{s=1}L(E,s)=rank E(Q)=r and Sha(E/Q) finite. OA2 (EXTERN) treats p=2 and announces Goldfeld's conjecture.
- What Burungale-Tian prove (ZITAT, Abstract): the Galois-cohomological steps, period-logarithm comparison at every reduction type, and deduce the converse for ODD p from the "automorphic lower bound of OA1 [OA1, 5-9]" (NOT proven in the notes; theta lift on unitary groups, congruences with cusp forms; Sections 6-7 only describe it). So the odd-p converse is conditional on OA1's unreproved automorphic lower bound. Method: tame deformation along ring-class characters ramified at auxiliary primes; two auxiliary imaginary quadratic fields (OA1 via Goldfeld; here via classical non-vanishing + mixed moment, Sec 9).
- Statement is for corank r in {0,1} ONLY. No corank-2 statement anywhere in the notes (grep for rank-two/corank-2: none).
- Known earlier (ZITAT, Intro 1.1): Skinner, W. Zhang, Skinner-Urban, Burungale-Skinner-Tian-Wan (BSTW), Castella-Wan for rank 1; Kim 2609.15328 invokes them. Rank-0 converse: Skinner-Urban/Kato for good ordinary; additive primes out of reach before OA1.

## 7. What is proven / conjectural for rank 2
PROVEN (ZITAT): BSD rank<=1 (GZK, Kolyvagin); Kolyvagin conjecture for non-CM good ordinary / semistable supersingular (Kim 1.4, 1.5); Thm 4.1 r_p^+=ord(kappa)+1 (given kappa!=0); existence of
derived Heegner classes generating Sel (Thm 4.4); Sha finite <=> Heegner divisibility (Thm 1.1); Q_K!=0 => s_p(E/K)=2 (FG 1.3, mult. p inert); plectic classes constructed (Fornea).
CONJECTURAL (ZITAT as conjecture): plectic Selmer-ness and rank <-> nonvanishing (Conj 1.9, 1.10, 2.13, 2.16); Darmon's leading coefficient formula in general (proved p-part only with finiteness of Sha and r=rank, CS Thm 2.6).

## 8. Gap list: minimal open statements for  L''(E,1) != 0 (ord_{s=1}L = 2)  =>  rank E(Q)=2  (OFFEN; my analysis, not from any source)
Let E/Q with ord_{s=1}L(E,s)=2 (root number +1). Pick K as Kim 1.5.2 (E^K of analytic rank 1, Heegner hypothesis); then ord_{s=1}L(E/K)=3.
G1 (analytic -> Selmer upper bound, the crux): L''(E,1)!=0 => s_p(E)<=2 for some good p. No source gives it. Heegner points give a bound only via kappa_1!=0 (rank 1); for rank 2 one would need
   kappa_l != 0 for a single prime l from an analytic non-vanishing: a "higher-level Gross-Zagier / Waldspurger" (Darmon's or plectic Gross-Zagier: Q_K != 0 <=> L''-type non-vanishing). Unproved; FG 1.3 needs Q_K!=0 as hypothesis.
G2 (Selmer lower bound, optional): s_p>=2 follows from parity + parity-type results (p-parity, Nekovar/Dokchitser) once s_p<=2 is shown only if s_p is even; (EXTERN to be checked: p-parity for E/Q).
G3 (Selmer -> MW rank): s_p(E)=2 => rank E(Q)=2 <=> Sha[p^inf] has no divisible part; no theorem. Kim 1.1 converts finiteness into Heegner divisibility (2)/(3) (open) but only for r_p^+>=2.
   Alternative: exhibit 2 independent points (e.g. via plectic Conj 1.10 / Darmon Stark-Heegner: unproven).
G4 (analytic <- algebraic, other direction): rank E(Q)=2 => L''!=0 not needed here, but G1 needs the p-converse for corank 2 (nothing exists; BT/OA1 are r<=1).
Minimal set: G1 + G3. Nothing in the six papers proves either; Kim 2609.15328 + Fornea-Gehrmann come closest (Selmer-side control under extra hypotheses, Q_K!=0 / Heegner divisibility).
Caveat: Zywina (EXTERN) gives rank exactly 2 for infinitely many curves unconditionally by 2-descent, which is unrelated to L''.
