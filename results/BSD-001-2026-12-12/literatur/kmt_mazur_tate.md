# K-MT' vs. Mazur-Tate literature (read 2026-12-11 via alphaXiv full text)

Sources: BKS = Burns-Kurihara-Sano, arXiv 2103.11535 ("On derivatives of Kato's Euler system and the Mazur-Tate Conjecture").
BH = Bullach-Honnor, arXiv 2511.07203 v1 ("On the refined BSD type conjectures of Mazur and Tate").
Status labels: ZITAT = read in primary text. OFFEN = my reading.

## BKS (ZITAT)
Thm 1.1: E/Q, F finite real abelian, (a) conductor m of F squarefree and coprime to N; (b) [F:Q] coprime to 6*m*N*Tam(E) and to #E^ns(F_p) for every prime p | m*N*[F:Q]; (c) for each p | [F:Q], Gal(Qbar/Q) acts surjectively on E[p].
Then Mazur-Tate Conjecture (Conj 2.3: theta_{F,S} in I^r and theta_{F,S} = (-1)^{nu(m)} L^alg_S R_F in I^r/I^{r+1}) holds for E,F/Q provided (d) E validates BSD over Q AND (e) (r>0) Generalized Perrin-Riou Conj (Conj 3.1) for the cyclotomic Z_p-extension, each p | [F:Q].
Thm 4.1: Hypothesis 2.2 [(i) m squarefree; (ii) (m,N)=1; (iii) p !| 6 m N #E(Q)_tors Tam(E) prod_{l|pmN} #E^ns(F_l); (iv) rho_{E,p} surjective] + r>0 + Algebraic GPR Conj 3.4 => p-primary part of Conj 2.3.
Lemma 3.5: BSD => Conj 3.1 <=> Conj 3.4.
Cor 1.2: unconditional only for ord_{s=1}L=1 (r=1), conductor squarefree, supersingular at p | [F:Q]; leading term only "up to an automorphism of Gal(F/Q)".
L^alg_S (eq. 2, Remark 2.1) = BSD algebraic constant incl. #Sha(E/Q), Tamagawa, torsion (sect 2.1 eq 9: ...#Sha * J_S * R_S). Constant is the full BSD one, NOT a free unit.
Remark 2.8: methods neglect 2,3-parts; need (N,m)=1.

## BH (ZITAT)
Hyp (1.2): p>3; (i) image rho_{E,p} contains SL_2(Z_p); (ii) (a) K has no primitive p-th root of 1, or (b) pot. good red at p and no point of order p in E~(F_p); (iii) additive at p => p unramified in K. Holds for all but finitely many p.
Thm (1.4): K abelian conductor m, (K,p) satisfies (1.2): (a) theta^MT_K in I^{r_p + sp(m) + 2c^(p)(K)}_{Z_p,G}, r_p = rank_Zp Sel_p^vee(E/K) (Selmer corank, NOT Mordell-Weil rank); (b) theta^# in Fitt^0(Sel^vee_{p,E/K}). Weak main conjecture p-part. Uses Burns-Bullach [BB25] "one inclusion of eTNC" -- no BSD, no finiteness of Sha assumed.
Thm (1.7): leading term ONLY for split-multiplicative primes (Conj 1.6, mod I^{sp(m')+1}); Remark 1.8(b): "If E(Q) has positive rank r>0, Thm 1.7 is trivial"; finer congruence mod I^{r+sp+1} (MT Conj 4) is NOT proved; they "expect" combination with BKS gives it "up to a unit in Z_p^x if BSD holds, without ambiguity if GPR holds", needing an extension of height-pairing comparison [BMC24, Thm 10.3]. (r=1, sp=0 results: BKS25 only.)
Cor 1.9: p>=11, semistable non-CM: p-parts of MT Conj 1,3,4(order of vanishing),6. Leading term here = split-mult case only.
No mention of Kolyvagin primes / Kurihara numbers / 389a1 (grep).

## Application to 389a1, K-MT' (OFFEN, my reading)
1. Order of vanishing: BH Thm 1.4(a) gives only theta in I^{r_p+...}; r_p = 2 + (Sha[p^inf] corank) -- unconditional, but it is a lower bound of the form (Selmer corank), and Sha=0 is what we want to prove. Does not give leading term in I^2/I^3.
2. Leading term for r>0: BKS only (needs BSD (d) + GPR, or Alg GPR 3.4) and r_prior only fully for r=1. 389a1 has r=2: Cor 1.2 does not apply. BSD for 389a1 unproven (rank 2; Sha finiteness unknown) => BKS Thm 1.1 hypothesis (d) is circular w.r.t. Sha[p]=0.
3. Kolyvagin primes are excluded: BKS (b)/Hyp 2.2(iii) demand p !| #E^ns(F_l) for all l | m; for a Kolyvagin prime l, p | #E(F_l) (E(F_l)[p] cyclic of order p). So F = subfield of Q(l1 l2) of degree divisible by p is outside the theorem. Setting is genuinely different (this is Kolyvagin/Kurihara/Mazur-Rubin-type, p | l-1, "tame regulator" h_l from Selmer-structure change at l, not MT's biextension pairing R_F in the good-reduction-coprime-to-p regime). BH (1.4)'s "C_x" condition: for l with l=1, a_l=2 mod p, l == zeta(a_l-zeta) with zeta=1 so l not in C_x; not useful to leading term anyway.
4. Constant: in BKS the right side is (-1)^nu L^alg_S R_F, L^alg containing #Sha[p^inf]*Tam/torsion; R_F = Mazur-Tate regulator (biextension). Analytic C_inf = L''/(2 Omega+ Reg) enters only via BSD. Not shown a unit without BSD; under BSD it is exactly the stated algebraic value.
5. Circularity: BKS Thm 1.1 assumes BSD(d); Thm 4.1 assumes Alg GPR 3.4 (an algebraic Kato-zeta/Bockstein statement, "equivalent to GPR iff BSD"), neither proven for 389a1. BH Thm 1.4 does not assume BSD but proves no leading term for r>0.

## Verdict
(c) NOT covered. Neither paper proves K-MT' (delta_{l1 l2} = c*M(l1,l2)) for 389a1, any p. Nearest: BKS Thm 4.1 (conditional on Alg GPR, excludes Kolyvagin primes, uses MT biextension pairing); BH Rem 1.8(b) explicitly leaves r>0 leading term open.
Remaining obligation: prove the Kurihara-number leading term identity delta_{l1 l2} == tame-regulator form (mod p, up to a p-adic unit independent of p-condition on Sha) at Kolyvagin primes directly -- e.g. via Kolyvagin/Kato Kolyvagin-system derivative classes (Kurihara's "Iwasawa theory and Fitting ideals"/Kataoka/Sakamoto Stark-system machinery) comparing kappa_{l1l2} with h-pairings; the cited papers do not supply this. Also unchecked (EXTERN): Kurihara, Kataoka papers on Kurihara numbers/Fitting ideals; Burns-Macias Castillo [BMC24] Thm 10.3 not read.
