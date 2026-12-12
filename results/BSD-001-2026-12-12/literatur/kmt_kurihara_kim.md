# Kurihara numbers / Kim structure theorem / Castella-Sano (read 2026-12-11)
Sources read in full text via alphaXiv: Kim arXiv 2203.12159 (v6 text, dated May 15 2025; Thm numbering as in that text) and Castella-Sano arXiv 2601.14504v1. BCGS = Burungale-Castella-Grossi-Skinner arXiv 2312.09301 (NOT read; only as described by the two papers => EXTERN).
Notation: N_1 = squarefree products of Kolyvagin primes l (l=1 mod p, l not| Np N, a_l = l+1 mod p); nu(n)=#prime factors; delta~_n in Z_p/I_n, I_n=sum (l-1, a_l-l-1); I_n inside pZ_p so "delta_n mod p" is defined.

## ZITAT Kim Thm 1.8 (sec 1.5.2)
Hyp: E/Q elliptic, p>=5, rho_bar_p surjective, Manin constant prime to p, ord(delta~)<inf (ord = min nu(n) with delta~_n != 0).
(1) cork_Zp Sel(Q,E[p^inf]) = ord(delta~).
(2) Fitt_i(Sel^vee)=p^{d^(i)-d^(inf)} Zp for i>=ord, i=ord mod 2 [d^(i)=min over nu(n)=i of max j with delta~_n in p^j].
(3) length_Zp Sel[p^inf]_/div = d^(ord) - d^(inf); Sel = (Qp/Zp)^ord (+) (+_i (Z/p^{..})^2).
If Sha[p^inf] finite: rk E(Q)=ord(delta~), Sha[p^inf] = sum (Z/p^{(d^(ord+2(i-1))-d^(ord+2i))/2})^2, length d^(ord)-d^(inf).
Conj 1.9 (OFFEN): d^(inf) = sum_{l|N} ord_p c_l.  Conj 1.7: ord(delta~)<inf follows from IMC (Thm 1.4 + Prop 3.13). Thm 1.1/Cor 1.5,1.6: p>=5 semistable, rho surj, IMC (Kato Conj 1.3) inverting p or ord_{s=1}L<=1 => Kato Kolyvagin system nontrivial & Thm 1.8 applies. IMC known: Skinner-Urban/Wan for good ordinary (cited as [Kat04,SU14,Wan15] in Cor 1.11 proof). Thm 1.10 (mod p, one n): needs also E(Q_p)[p]=0, Tamagawa prime to p.
Kim does not require anomalous-exclusion in Thm 1.8.

## ZITAT Castella-Sano
Conj A (Kurihara): p odd, (sur), p not| c_phi, p not| Tam_E => exists n in N with delta_n != 0 mod p.
Conj B (refined): M_inf(delta) = ord_p Tam_E, where M(n)=max{M: delta_n in p^M Z/I_n}, M_r = min_{nu(n)=r} M(n), M_r >= M_{r+2}, M_inf = lim over r with (-1)^r = root number eps. delta_n=0 unless (-1)^nu(n)=eps.
Quoted formula (Kim 1.8): ord_p #X_BK = M_rho - M_inf, rho = order of vanishing of delta, X_BK = Sel/Sel_div.
Thm A (p>3, sur, p not| c_phi): Conj B <=> IMC 2.2.2 (= Kato Conj 12.10 reformulated).  Cor A: for p not| Tam: exists n delta_n!=0 mod p <=> IMC.
Thm B: p>3, (sur), (p not| c_phi): Conj B (hence A) holds if p good ordinary (IMC: Wan15, BCS25), or p good supersingular and N squarefree (IMC: CLW22, BSTW24). Stated as proven (their proof is a 3-line citation; IMC citations EXTERN, not checked). BCGS26 earlier did good ordinary cases (and Kolyvagin conj).
=> Q1: "system not identically 0 mod p" PROVEN (given Thm B) for 389a1 at every p>3 with sur. It gives M_inf=0 i.e. some n with delta_n!=0 mod p at SOME (large, even) nu(n); NOT at minimal nu. Level nu=rho=cork is exactly what is unproven.

## Q2 equivalence (derivation from Kim 1.8; own deduction, status: BEDINGT/derived, not in either paper verbatim)
E=389a1, rank 2, eps=+1, p>=5 with sur, p not| c_phi (389 prime, optimal curve, p^2 not| N => Mazur).
(<=) If exists n, nu(n)=2, delta_n != 0 mod p: then ord(delta~)<=2 <inf; cork Sel >= rank =2 so ord=2=cork; d^(2)=0 => d^(inf)=0, finite part length 0 => Sel = (Qp/Zp)^2; E(Q)(x)Qp/Zp (corank 2) injects, divisible of same corank => equal => Sha[p^inf]=0. Needs ONLY Kim Thm 1.8 hypotheses (sur, Manin, p>=5); no IMC, no Tamagawa, no ordinary. Also gives rank=2 consistent.
(=>) Sha[p^inf]=0 => cork=2=rho and M_2 = M_inf (length formula; Sel_div = whole Sel). Need M_inf=0: Thm B (good ord., or supersingular+N squarefree) plus p not| Tam (Tam(389a1)=1: Delta=389, type I_1, c=1 -- own computation from Delta, OFFEN-verify in LMFDB). Then M_2=0 => exists n nu(n)=2 with delta_n !=0 mod p. So EQUIVALENT for all p>=5 with sur (p>3 in CS). (nu(n)=2 with delta_n unit; n=l1 l2, l_i in N.)
Note M_2 =0 also equivalently "d^(2)=0"; Ш[p]=0 vs Ш[p^inf]=0: Kim formula is for p^inf; Ш[p]=0 <=> Ш[p^inf]=0 trivially (p-group).

## Q3 hypotheses for 389a1 (partly own knowledge: OFFEN unless noted)
- non-CM, semistable (conductor 389 prime), no rational isogeny (single curve in class) => rho_p irreducible all p; Serre/Mazur: semistable+irreducible => surjective for p>=5 (check p=5,7 computationally e.g. Sage E.galois_representation().non_surjective() -> expect []). Excluded: p=2,3 (Kim needs p>=5, CS p>3). Possible finite exceptions: none expected beyond 2,3.
- good ordinary: IMC via Skinner-Urban/Wan (EXTERN). Supersingular p: CS Thm B covers since N squarefree (EXTERN IMC). Anomalous p (p | #E(F_p)): not excluded in either Thm 1.8 or Thm B (as stated).
- Manin constant: prime to p for p odd, p^2 not| N (CS cite Mazur78 Cor 4.1).  Tamagawa=1.
- Kim Thm 1.8 also needs ord(delta~)<inf: automatic from Thm B / or from a single nonzero delta_n.

## Q4 unconditional Sha finiteness?
No. Kim Cor 1.11 / Thm 1.2: only rank-0 ("p-converse": Sel finite <=> L(E,1)!=0). For rank 2: Thm 1.8 gives cork Sel = rho (exact, finite for good ordinary p>=5 sur) but rho unknown a priori; Sha[p^inf] finite <=> rho = 2 (=rank, itself unproven to equal analytic rank 2 p-adically... rank is known =2 for 389a1 by Gross-Zagier-Kolyvagin? no: ord_{s=1}L=2, rank=2 is established numerically/Cremona; algebraic rank 2 known via points, but algebraic rank<=2 needs cork=2). Neither paper gives Sha[p]=0 for almost all p.
Exact remaining obligation (per p): exhibit l1,l2 in N (l=1 mod p, a_l=l+1 mod p) with delta_{l1 l2} != 0 mod p  [equivalently M_2=0]. For "almost all p": prove  exists such n=l1l2 for every p>=p_0 -- an analytic nonvanishing of second-order Mazur-Tate/Kurihara numbers uniformly in p. Not in literature read. Per-p, it is a finite computation (modular symbols for 389a1, Ghitza's code https://github.com/aghitza/kurihara_numbers cited by Kim).
Caveat: finitely many p can be checked, infinitely many cannot by computation alone; need an Iwasawa-theoretic/analytic argument (e.g. via Mazur-Tate elements' second derivative / BDP-type nonvanishing) -- OFFEN.
