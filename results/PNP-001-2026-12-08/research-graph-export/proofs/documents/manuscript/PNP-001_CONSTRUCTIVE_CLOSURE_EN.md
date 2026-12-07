# Constructive Closure for Positive Exact-One: Exact Reductions, Compensation, Amortized Reconstruction and the Closure Theorem

*Björn Tonn — PNP-001, 6 December 2026*

## Abstract

We combine the exact reduction mechanisms developed for Positive Exact-One into one composition theorem with explicit witness lifts and an explicit cost bound. The mechanisms are:
- algebraic existential projection;
- observational quotients;
- polar (nonlinear) contraction;
- shared-direction and plane compensation;
- bounded-rank linearisation;
- amortized reconstruction.

The composition theorem is unconditional. It turns any measure-decreasing family of certified steps that ends in a class with a solver into a correct witness procedure whose cost is the terminal cost plus the step cost times the initial measure. Instantiated with the established mechanisms, it yields an exact procedure that is polynomial on explicitly described classes of unbounded size.

We then determine the exact strength of the remaining premise. *Polynomial closure data exist for Positive Exact-One if and only if P = NP* (Theorem 9.3). The premise is therefore neither weaker nor stronger than the target, and this paper does not establish it.

Two further results relate sparse sets to the collapse of exponential classes:
- $\mathrm{EXP}=\mathrm{NEXP}$ if and only if every sparse NP set lies in quasipolynomial time.
- A density-transfer theorem shows that $\mathrm E=\mathrm{NE}\Rightarrow\mathrm P=\mathrm{NP}$ holds if and only if, under $\mathrm E=\mathrm{NE}$, SAT is Turing reducible to a sparse NP set.

Every statement is labelled *unconditional* or *conditional*. Formally verified statements are marked (L).

**No proof of P = NP is claimed. The results below do not establish P = NP, and they do not refute it.**

---

## 1. Setting

**1.1 Problem.**
- An instance $F$ of *Positive Exact-One* is a finite list of clauses $E(x_a,x_b,x_c)$ over Boolean variables $x_1,\dots,x_n$.
- A clause is satisfied when exactly one of its three variables is $1$. A *witness* satisfies all clauses.
- $N$ denotes the bit length of $F$, and $m$ the number of clauses.
- Positive Exact-One is NP-complete [Sch78].

**1.2 Certified reductions.** Let $\mathrm{Sat}(F,w)$ denote "$w$ is a witness of $F$". A *certified step* is a pair $(\mathrm{red},\mathrm{lift})$ with:
- *soundness:* $\mathrm{Sat}(\mathrm{red}\,F,w)\Rightarrow\mathrm{Sat}(F,\mathrm{lift}(F,w))$;
- *completeness:* $(\exists w\ \mathrm{Sat}(F,w))\Rightarrow\exists w\ \mathrm{Sat}(\mathrm{red}\,F,w)$.

**Lemma 1.1 (composition; unconditional; L).** Certified steps compose: $\mathrm{red}=\mathrm{red}_t\circ\mathrm{red}_s$ and $\mathrm{lift}(F,w)=\mathrm{lift}_s(F,\mathrm{lift}_t(\mathrm{red}_sF,w))$. A finite chain of certified steps followed by one complete witness call on the final instance decides $F$ and constructs a witness.

*Proof.* Soundness and completeness are each preserved under composition, by applying the two properties in sequence. The chain statement follows by induction on its length. $\square$

**Lemma 1.2 (exact quotients are certified steps; unconditional; L).** Let $\pi$ be an instance map and $\ell$ a witness map. Suppose that:
- witnesses of $\pi F$ are mapped by $\ell(F,\cdot)$ to witnesses of $F$;
- $\pi F$ is satisfiable whenever $F$ is.

Then $(\pi,\ell)$ is a certified step. $\square$

All transformations below are certified steps in this sense. Their lifts are explicit.

---

## 2. Exact algebraic projection

**Theorem 2.1 (existential elimination with explicit lift; unconditional; L).** Let $u_1,\dots,u_k,v_1,\dots,v_k\in\{0,1\}$, and put $q_i(a)=v_i$ if $a=1$ and $q_i(a)=u_i$ if $a=0$. Then
$$\exists a\ \forall i\ q_i(a)=0\iff\forall i,j\ \neg(u_i\wedge v_j),$$
and in that case $a^\*=\bigvee_iu_i$ is a solution.

*Proof.*
1. If $a=0$ works, all $u_i=0$. If $a=1$ works, all $v_j=0$. Either way no pair $u_i\wedge v_j$ holds.
2. Conversely, if some $u_i=1$, then every $v_j=0$ and $a=1$ works. If all $u_i=0$, then $a=0$ works.
3. In both cases $a=a^\*$. $\square$

Applied coordinatewise to a system in which a variable $a$ enters only through such selectors, Theorem 2.1 eliminates $a$:
- the projected system is the conjunction of the pairwise conditions;
- the eliminated value is reconstructed explicitly from the remaining ones.

---

## 3. Affine normal form and observational quotients

**3.1 Affine normal form.** Over $\mathbb F_2$, a clause $E(x,y,z)$ is equivalent to the conjunction of:
- the affine equation $x+y+z=1$;
- the three products $xy=xz=yz=0$.

Of these, $xy=0$ and $xz=0$ already imply $yz=0$ on the affine plane.

Let $\mathcal A$ be the affine solution space of all linear equations. Each product constraint removes from $\mathcal A$ a *defect* $B_j$, which is an affine subspace of relative codimension $\le2$. Thus
$$W(F)=\mathcal A\setminus\textstyle\bigcup_jB_j.$$
The following rules preserve $W(F)$ exactly [Tonn28, Thm 5.8]:
- remove empty defects;
- reject if some defect equals the space;
- replace the space by the complementary hyperplane of every codimension-1 defect.

The residual class (an affine space minus codimension-$\le2$ affine defects) is NP-complete [Tonn28, Prop. 5.9].

**3.2 Observational quotient.** Let $K$ be a field, and let two parts of a system interact only through a bilinear pairing $\langle Ua,Vb\rangle=a^{\top}U^{\top}Vb$, where $a\in K^p$ is a left state and $b\in K^q$ a right state. Call $a\sim a'$ if they produce the same interaction with every right state.

**Lemma 3.1 (unconditional).** $a\sim a'$ if and only if $V^{\top}U(a-a')=0$. The quotient of left states by $\sim$ is isomorphic to $\operatorname{im}(V^{\top}U)$ and has dimension $\operatorname{rank}(V^{\top}U)$.

*Proof.* $a\sim a'$ means $(a-a')^{\top}U^{\top}Vb=0$ for all $b$. This is equivalent to $V^{\top}U(a-a')=0$. The map $a\mapsto V^{\top}Ua$ is linear with fibres the equivalence classes. $\square$

**Lemma 3.2 (exact quotient dynamics; unconditional).** Let $C\colon K^p\to K^r$ and $D\colon K^p\to K^p$ be linear. Then there exists $M$ with $MC=CD$ if and only if $\ker C\subseteq\ker CD$.

*Proof.*
1. ($\Rightarrow$) If $Cx=0$, then $CDx=MCx=0$.
2. ($\Leftarrow$) Define $M$ on $\operatorname{im}C$ by $M(Cx)=CDx$. This is well defined, because $Cx=Cx'$ implies $x-x'\in\ker C\subseteq\ker CD$. It is linear, and it extends to $K^r$ by choosing a complement. $\square$

Lemma 3.2 says that a linear dynamics descends to the observation $C$ exactly when it does not mix unobservable directions into observable ones.

**Lemma 3.3 (factorised powers; unconditional).** If $A=UV$ with $U\in K^{p\times r}$ and $V\in K^{r\times p}$, then
$$A^t=U(VU)^{t-1}V\quad(t\ge1).$$
Hence $A^t$ costs $O(r^{\omega}\log t)$ field operations plus one product with $U$ and one with $V$.

*Proof.* Induction on $t$: $A^{t+1}=U(VU)^{t-1}V\,UV=U(VU)^tV$. Use repeated squaring on the $r\times r$ matrix $VU$. $\square$

Lemma 3.3 counts field operations. Bit cost grows with the size of the entries.

---

## 4. Nonlinear contraction

Let $S$ be the current affine space in free coordinates $x\in\mathbb F_2^n$, and let the defects be products $q_j=f_jg_j$ of affine forms with independent linear parts. Write $\Delta_d\phi(x)=\phi(x+d)+\phi(x)$, and let $Q|_S$ be the span of the $q_j$ restricted to $S$, with $h=\dim Q|_S$.

**Theorem 4.1 (polar contraction; unconditional).** Let $d$ be a direction, $\lambda$ a linear form with $\lambda(d)=1$, and $q^\star\in Q|_S$ with $\Delta_dq^\star\equiv1$. On $H=\ker\lambda$ put
$$q_j'(y)=q_j\bigl(y+q^\star(y)d\bigr).$$
Then:
- $x\mapsto x+\lambda(x)d$ is a bijection from the common zero set $\mathrm{Sol}$ onto the common zero set $\mathrm{Sol}'$ of the $q_j'$ on $H$, with inverse $y\mapsto y+q^\star(y)d$;
- $\dim H=n-1$;
- $q_j'=q_j+q^\star\,\Delta_dq_j$ on $H$;
- the linear map $q\mapsto q+q^\star\Delta_dq$ kills $q^\star$, so the phase dimension drops: $h'\le h-1$.

*Proof.*
1. For $x\in\mathrm{Sol}$, $q^\star(x)=0$. With $y=x+\lambda(x)d$ we get $q^\star(y)=\lambda(x)$, because $\Delta_dq^\star\equiv1$. Hence $y+q^\star(y)d=x$ and $q_j'(y)=0$.
2. Conversely, for $y\in\mathrm{Sol}'$ put $x=y+q^\star(y)d$. Then $q^\star(x)=0$, $q_j(x)=0$ and $x+\lambda(x)d=y$.
3. Since $q^\star(y)\in\{0,1\}$, $q_j(y+q^\star(y)d)=q_j(y)+q^\star(y)\Delta_dq_j(y)$.
4. Linearity of the map is immediate, and $q^\star+q^\star\cdot1=0$. $\square$

The contraction is a certified step (Lemma 1.2). Its lift is one evaluation of $q^\star$, costing $O(mn)$. It preserves the product form and does not increase the number of defects.

**Theorem 4.2 (reduction cycle; unconditional) [Tonn28, Thm 7.10].** Iterate:
1. affine closure;
2. elimination of new affine equations;
3. complete pivot search;
4. polar contraction.

Then:
- at most $n+1$ rounds occur;
- the lexicographic potential $(\kappa,h,n)$ decreases strictly;
- the process ends in a *blocked residual* that is equisatisfiable with $F$;
- total cost is $O(m^4n^3+m^3n^4)$ bit operations, witness reconstruction costs $O(mn^2)$, and working space is $O(mn^2)$. $\square$

---

## 5. Bounded-rank linearisation

**Theorem 5.1 (bounded-rank linearisation; unconditional; L).** Let $\mathcal V$ be an $\mathbb F_2$-space of symmetric $n\times n$ matrices, each of rank $\le2k$. Let $s\ge1$ satisfy $2ks+2<2^s$. Then there is a subspace $W\le\mathbb F_2^n$ with:
- codimension $\le2ks^2$;
- $W$ totally isotropic for every $C\in\mathcal V$.

*Consequence.* If the polar forms of a quadratic system span such a $\mathcal V$:
- fixing the $\le2ks^2$ linear forms that cut out $W$ makes every quadratic affine on each coset $t_0+W$, because $q(t_0+u)=q(t_0)+q(u)+q(0)+B_q(t_0,u)$ and $B_q|_{W\times W}=0$;
- the system is decided, with a witness, by $2^{2ks^2}$ affine systems.

The result is polynomial when $k$ is bounded.

*Proof.* Formally verified (§11). The consequence is the displayed identity together with $B_q|_{W\times W}=0$. $\square$

---

## 6. Compensation

**Theorem 6.1 (shared-direction compensation; unconditional).** Let $V$ be an $\mathbb F_2$-space, $e,v_1,\dots,v_J,t\in V$, and $S_j=\{0,e,v_j\}$. Then
$$\exists s_j\in S_j:\ \textstyle\sum_js_j=t\iff\exists(b,c)\in\mathbb F_2^J\times\mathbb F_2:\ \textstyle\sum_jb_jv_j+ce=t\ \text{and}\ (b,c)\ne(\mathbf1,1).$$
*Lift:* $s_j=v_j$ where $b_j=1$. If $c=1$, put $s_{j_1}=e$ for one index with $b_{j_1}=0$. All other $s_j=0$.
*Attainable set:* let $\Phi(b,c)=\sum b_jv_j+ce$ and $U=\operatorname{im}\Phi$. Then $\Sigma=\{\sum s_j\}$ equals $U$ if $\ker\Phi\ne0$, and $U\setminus\{e+\sum v_j\}$ otherwise.

*Proof.*
1. A choice $s_j\in\{0,e,v_j\}$ is encoded by $b_j=[s_j=v_j]$ and $c=\#\{j:s_j=e\}\bmod2$. This gives $\sum s_j=\Phi(b,c)$. The pair $(b,c)=(\mathbf1,1)$ is impossible, since $c=1$ needs some $s_j=e$ while $b=\mathbf1$ forces all $s_j=v_j$.
2. Conversely, every $(b,c)\ne(\mathbf1,1)$ is realised by the lift.
3. The attainable set is $\Phi(\mathbb F_2^{J+1}\setminus\{(\mathbf1,1)\})$. It omits $r^\*=\Phi(\mathbf1,1)$ exactly when $r^\*$ has no other preimage, that is, when $\ker\Phi=0$. $\square$

Exponentially many interface choices are thus decided by one Gaussian elimination. With $r$ shared directions, $3^r$ eliminations suffice.

**Lemma 6.2 (plane compensation; unconditional).** Let $P\le V$ be a subspace, $X\subseteq a+P$ and $Y\subseteq b+P$. If $|X|+|Y|>|P|$, then $X+Y=a+b+P$.

*Proof.* For $z\in a+b+P$, the sets $X$ and $z-Y$ both lie in $a+P$, and $|X|+|z-Y|>|a+P|$. By pigeonhole they intersect: $x=z-y$. $\square$

**Lemma 6.3 (cumulative node accounting; unconditional; L).** In a maximally shared expression DAG, let $C$ be the number of created nodes and $D$ the number of discarded ones. Then:
- the node count satisfies $S'+D=S+C$;
- restricting a variable never increases the node count;
- eliminating $x$ by $\exists x\,c=c|_{x=0}\vee c|_{x=1}$ increases it by at most $M_x(c)+1$, where $M_x(c)$ is the number of distinct nodes mentioning $x$;
- over an elimination order, $\mathrm{dist}\le\mathrm{dist}(c_0)+\sum_i(M_i+1)$.

The identity $(A\vee B)(A\vee C)=A\vee BC$ compensates repeated factors.

*Scope.* This is an accounting identity. In the purely syntactic model without simplification, $\sum_i(M_i+1)$ grows exponentially in $m$ on variable-disjoint clauses (L). Polynomiality is therefore a property of a representation, not a consequence of the identity.

---

## 7. Amortized reconstruction

**Theorem 7.1 (telescoping; unconditional; L).** Let $w_i,\Psi_i,u_i\in\mathbb Z$ and $Q\in\mathbb Z$ satisfy
$$w_i+\Psi_{i+1}-\Psi_i\le Q\,(u_i-u_{i+1})\qquad(i<t).$$
Then $\sum_{i<t}w_i\le Q(u_0-u_t)+\Psi_0-\Psi_t$.

*Proof.* Sum the inequalities. The left side telescopes in $\Psi$ and the right side in $u$. $\square$

**Proposition 7.2 (the premise alone carries no information; unconditional; L).** Every finite run satisfies the premise with $Q=0$, $u\equiv0$ and $\Psi_i=\sum_{j\ge i}w_j$.

Hence a cost bound follows from Theorem 7.1 only through a potential $(\Psi,u)$ that is bounded independently of the run.

**Witness reconstruction.** Each transformation of §§2–6 has an explicit lift, and lifts compose (Lemma 1.1). Reconstruction after the decision costs $O(N+mn^2)$ [Tonn28, Thm 8.6].

---

## 8. Global selection vectors

A *selection vector* for $F$ assigns to each clause one of its three variables. It is *consistent* if:
- no variable is selected by one clause while it occurs in another clause that selects a different variable;
- equivalently, the induced assignment ($x=1$ iff $x$ is selected somewhere) satisfies every clause exactly once.

**Lemma 8.1 (unconditional).** $F$ is satisfiable if and only if it has a consistent selection vector. Witnesses and consistent selection vectors are in bijection, up to the values of variables that occur in no clause.

*Proof.* A witness selects in each clause its unique true variable. A consistent selection induces such a witness. $\square$

Selection vectors therefore form an exact, polynomial-size representation of witnesses. Deciding the existence of a consistent one is the original problem.

---

## 9. The closure theorem and its exact strength

**Definition 9.1.** *Closure data* for a class $\mathcal L$ consist of:
- a measure $\mu\colon\text{instances}\to\mathbb N$;
- for each $F\notin\mathcal L$, a certified step $s_F$ with $\mu(\mathrm{red}_F\,F)<\mu(F)$;
- a solver that is sound everywhere and complete on $\mathcal L$.

The data are *polynomial* if, for inputs of size $N$:
- $\mu(F)\le\mathrm{poly}(N)$;
- each step and lift costs $\le Q(N)=\mathrm{poly}(N)$;
- the solver costs $\le C(N)=\mathrm{poly}(N)$ on $\mathcal L$;
- all intermediate instances have size $\mathrm{poly}(N)$.

**Theorem 9.2 (closure; unconditional; L).** Given closure data, the procedure "step while $F\notin\mathcal L$, then solve, then lift back":
- returns only witnesses;
- returns a witness whenever $F$ is satisfiable;
- has cost $\le C+Q\cdot\mu(F)$.

*Proof.* Strong induction on $\mu(F)$:
- If $F\in\mathcal L$, the solver is sound and complete there.
- Otherwise apply $s_F$, use the induction hypothesis for $\mathrm{red}_F\,F$, and lift. Soundness and completeness of the step carry the two correctness properties.
- For the cost, $Q\mu(\mathrm{red}_F F)+Q\le Q\mu(F)$. $\square$

**Instantiation (unconditional).**
- The reduction cycle of Theorem 4.2 is closure data with $\mu=$ number of remaining rounds $\le n+1$, and $\mathcal L$ the class of blocked residuals.
- Theorem 9.2 then gives cost $O(m^4n^3+m^3n^4)+C$, where $C$ is the cost of the terminal solver on the blocked residual.
- Exact terminal solvers are given by:
  - Theorem 5.1;
  - Theorem 6.1 and Lemma 6.2;
  - inclusion–exclusion over defects;
  - a Fourier evaluation over the dual space.
- Each is exponential only in an explicit parameter: rank, dual dimension, phase dimension, packing number, number of shared groups or interface dimension [Tonn28, Thm 9.2].
- Consequently the procedure decides and constructs witnesses in polynomial time on every class where one of these parameters is $O(\log N)$, and where the rank bound of Theorem 5.1 is constant [Tonn28, Thm 9.3].

**Theorem 9.3 (exact strength of the closure premise; unconditional; L for the abstract converse).** The following are equivalent:
1. Positive Exact-One has polynomial closure data with $\mathcal L$ arbitrary.
2. Positive Exact-One has polynomial closure data with $\mathcal L$ = blocked residuals and the reduction cycle as steps.
3. P = NP.

*Proof.*
- (2 ⇒ 1) is immediate.
- (1 ⇒ 3): by Theorem 9.2 and NP-completeness [Sch78].
- (3 ⇒ 2): if P = NP, a polynomial witness procedure exists by self-reducibility. Use it as the solver on $\mathcal L$ and keep the reduction cycle. This needs only soundness on all inputs and completeness on $\mathcal L$.
- The abstract form, in which any correct solver yields closure data with $\mathcal L=$ all instances and $\mu\equiv0$, is formally verified. $\square$

**Consequence.** The missing connection is a polynomial solver for blocked residuals. Equivalently, it is polynomial closure data in any form. By Theorem 9.3 this is exactly as strong as P = NP. The mechanisms of §§2–8 establish every other component: correctness, lifts, composition, cost accounting and reduction to the residual. They establish polynomiality on the classes listed above and on no larger class. This paper does not prove the missing statement.

---

## 10. Density and the exponential classes

Let:
- $\mathrm E=\bigcup_c\mathrm{DTIME}(2^{cn})$, and NE analogously;
- $\mathrm{EXP}=\bigcup_k\mathrm{DTIME}(2^{n^k})$, and NEXP analogously;
- $\mathrm{QP}=\bigcup_c\mathrm{DTIME}(2^{(\log n)^c})$.

A set is *sparse* if it has at most polynomially many strings of each length. Padding gives $\mathrm P=\mathrm{NP}\Rightarrow\mathrm E=\mathrm{NE}\Rightarrow\mathrm{EXP}=\mathrm{NEXP}$ [Aar16, Prop. 17].

**Theorem 10.1 (unconditional).**
- (a) $\mathrm E=\mathrm{NE}$ if and only if every sparse NP set lies in P [HIS85, Thm 1]. In [HIS85] "EXPTIME" denotes E.
- (b) $\mathrm{EXP}=\mathrm{NEXP}$ if and only if every sparse NP set lies in QP.

*Proof of (b).*
- ($\Leftarrow$) For $A$ accepted in nondeterministic time $2^{n^k}$, put $A'=\{x10^{2^{|x|^k}}:x\in A\}$.
  - $A'$ is in NP and sparse: it has at most $N$ strings of length $N$ (L).
  - A QP algorithm for $A'$ runs in $2^{O(\log N)^c}$, with $\log_2N\le n^k+n+1$ (L). This decides $A$ in exponential time.
- ($\Rightarrow$) Let $S\in\mathrm{NP}$ with $|S^{=m}|\le p(m)$. The sets $\{\langle m,i\rangle:|S^{=m}|\ge i\}$ and $\{\langle m,c,i,k,d\rangle:\exists x_1<\dots<x_c\in S^{=m},\ \text{bit }k\text{ of }x_i\text{ is }d\}$ have $O(\log m)$-bit inputs and lie in NE $\subseteq$ NEXP $=$ EXP.
  - Each query therefore costs $2^{(\log m)^{O(1)}}$.
  - $p(m)+1$ queries give the census $c$.
  - With the exact census, a guessed list is all of $S^{=m}$ (L). So $cm$ queries reconstruct $S^{=m}$ and decide membership.
  - Polynomially many QP queries cost QP time (L). $\square$

**Theorem 10.2 (density transfer; conditional).** Suppose SAT is decided by a polynomial-time machine with oracle access to a sparse $S\in\mathrm{NP}$. Then:
- $\mathrm E=\mathrm{NE}$ implies $\mathrm P=\mathrm{NP}$, with witnesses;
- $\mathrm{EXP}=\mathrm{NEXP}$ implies $\mathrm{NP}\subseteq\mathrm{QP}$.

*Proof.* Replace oracle calls by the census algorithm of Theorem 10.1. The cost is bounded by Theorem 7.1 with $\Psi\equiv0$ and $u$ the number of remaining sub-queries. Witnesses follow by self-reducibility. $\square$

**Corollary 10.3 (unconditional).** $\mathrm E=\mathrm{NE}\Rightarrow\mathrm P=\mathrm{NP}$ holds if and only if $\mathrm E=\mathrm{NE}$ implies that SAT is polynomial-time Turing reducible to a sparse NP set.

*Proof.* "If" is Theorem 10.2. For "only if", P = NP gives $S=\emptyset$. $\square$

*Remarks.*
1. For many-one reductions the oracle hypothesis alone implies P = NP [Mah82]. For Turing reductions it implies $\mathrm{PH}\subseteq\mathrm P^{\mathrm{NP}[O(\log n)]}$ [Kad89]; it is not known to imply P = NP.
2. Relative to an oracle with $\mathrm E^A=\mathrm{NE}^A$ and $\mathrm P^A\ne\mathrm{NP}^A$ (attributed to Wilson in [HIS85]), the hypothesis fails. A proof of $\mathrm E=\mathrm{NE}\Rightarrow$ hypothesis cannot relativize.

**Lemma 10.4 (witness-preserving representations; unconditional; L).** Let $f$ be a map with $\mathrm{Sol}(F)=R(f(F))$ for some decoder $R$. Then the number of distinct solution sets is at most the number of distinct values of $f$. Moreover $k$ variable-disjoint clauses realise $2^k$ distinct solution sets (L).

Hence such maps with polynomially bounded output length cannot take values in a sparse set. The lemma does not apply to decoders that also read $F$, as in Theorem 10.2.

---

## 11. Formal verification and computation

The following are verified in Lean 4 with Mathlib, without `sorry`, using only the axioms `propext`, `Classical.choice` and `Quot.sound`:
- Lemmas 1.1 and 1.2;
- Theorem 2.1;
- Theorem 5.1;
- Lemma 6.3 and its syntactic counterexample;
- Theorem 7.1 and Proposition 7.2;
- Theorem 9.2 and the abstract converse in Theorem 9.3;
- in §10: the arithmetic of both directions of Theorem 10.1, census uniqueness, sparsity of the padded set, and Lemma 10.4.

The class-level statements of §10 use a Turing-machine model that is not formalised. Their proofs are given in full above.

**Computation (exhaustive, deterministic).** The number of distinct solution sets realised by Positive Exact-One instances on $n$ variables is:

| $n$ | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| distinct solution sets | 2 | 16 | 147 | 1 498 | 18 713 | 299 820 |

For $n\le5$ the count was cross-checked against enumeration of all clause sets. These numbers are evidence consistent with Lemma 10.4, not a proof of growth.

---

## 12. Conclusion

**Unconditional.**
- Exact projection, observational quotients, quotient dynamics, factorised powers, polar contraction, bounded-rank linearisation, shared-direction and plane compensation, node accounting, telescoping amortisation and selection-vector representation all compose into certified reductions with explicit lifts (Theorem 9.2).
- The resulting procedure is exact for every input, with explicit cost $O(m^4n^3+m^3n^4)$ plus a terminal cost.
- The procedure is polynomial on explicitly described classes of unbounded size.
- $\mathrm E=\mathrm{NE}\iff\mathrm{NP}\cap\mathrm{SPARSE}\subseteq\mathrm P$, and $\mathrm{EXP}=\mathrm{NEXP}\iff\mathrm{NP}\cap\mathrm{SPARSE}\subseteq\mathrm{QP}$.
- The premise of the closure theorem, in polynomial form, is equivalent to P = NP (Theorem 9.3).

**Conditional.**
- Theorem 10.2.

**Not established.**
- A polynomial solver for blocked residuals, equivalently polynomial closure data. By Theorem 9.3 this is P = NP itself.
- This paper therefore does not prove P = NP.

---

## References

- **[Aar16]** S. Aaronson. P $\stackrel{?}{=}$ NP. In *Open Problems in Mathematics*, Springer, 2016. Proposition 17.
- **[HIS85]** J. Hartmanis, N. Immerman and V. Sewelson. Sparse sets in NP−P: EXPTIME versus NEXPTIME. *Information and Control* 65 (1985), 158–181. doi:10.1016/S0019-9958(85)80004-8.
- **[Kad89]** J. Kadin. P^{NP[O(log n)]} and sparse Turing-complete sets for NP. *J. Comput. System Sci.* 39 (1989), 282–298. doi:10.1016/0022-0000(89)90024-X.
- **[Mah82]** S. R. Mahaney. Sparse complete sets for NP: solution of a conjecture of Berman and Hartmanis. *J. Comput. System Sci.* 25 (1982), 130–143. doi:10.1016/0022-0000(82)90002-2.
- **[Sch78]** T. J. Schaefer. The complexity of satisfiability problems. *Proc. 10th ACM STOC* (1978), 216–226.
- **[Tonn28]** B. Tonn. PNP-001, Version 28: Positive Exact-One — exact reductions, compensation and witness reconstruction. Manuscript, 6 December 2026.
