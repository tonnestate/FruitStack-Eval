# Cocircuit Selection for Positive Exact-One Residuals: Dual Form, Exact Hardness, Feasibility-Preserving Reductions and the Augmentation Barrier

*Björn Tonn — PNP-001, 6 December 2026*

## Abstract

The residual equations of Positive Exact-One take the form "choose $s_j\in\{a_j,b_j\}$ with $e\notin\operatorname{span}(s_1,\dots,s_m)$". We prove that this is equivalent to:
- a linear functional with $f(e)=1$ that vanishes on one element of every pair (L);
- a cocircuit of the linear matroid on $\{e,a_1,b_1,\dots,a_m,b_m\}$ that contains $e$ and meets every pair at most once.

We then prove the following:
- **Hardness.** A direct, witness-preserving reduction from Positive Exact-One shows that *cocircuit selection* (COSEL) over $\mathbb F_2$ is NP-complete. The reduction uses dimension $n+1$ and $4m$ pairs, and its solution sets are in bijection (L).
- **Equivalence with P = NP.** The proposed uniform polynomial cocircuit selection theorem is therefore equivalent to P = NP.
- **Mechanisms.** Every established mechanism applies with feasibility preserved and explicit cost. These are the observational quotient, linear and parallel pairs, syndrome compensation, fixpoint closure and witness lifting.
- **Augmentation barrier.** Deciding feasibility after adding *one linear pair* to an instance with a *known* feasible cocircuit is NP-hard. Consequently no polynomial augmentation or exchange step that is complete for one-pair extensions exists unless P = NP.
- **Matroid parity.** Polynomial linear matroid parity cannot be adapted to COSEL unless P = NP.

The universal selection theorem is stated separately as a proposal and is **not established**.

---

## 1. Setting

Let $K$ be a field (in the application $K=\mathbb F_2$), let $V$ be a $K$-vector space, and let $e,a_1,b_1,\dots,a_m,b_m\in V$.

**COSEL** (cocircuit selection) asks:
$$\exists s_j\in\{a_j,b_j\}\ (j\le m):\quad e\notin\operatorname{span}(s_1,\dots,s_m).$$
A *witness* is the selection vector $c\in\{a,b\}^m$.

*Established input.* After affine normal form and defect elimination, a Positive Exact-One instance becomes an affine space minus affine defects of codimension $\le2$ [Tonn-CC, §3]. The residual class is NP-complete [Tonn-CC, §3.1]. Section 3 below gives a self-contained proof of the hardness of COSEL.

---

## 2. Dual and cocircuit forms (established)

**Theorem 2.1 (dual form; L).** For $S\subseteq V$: $e\notin\operatorname{span}S$ if and only if there is a linear functional $f$ with $f(e)=1$ and $f|_S=0$.

*Proof.*
- ($\Rightarrow$) $V/\operatorname{span}S$ is free over a field. A functional on it is nonzero on the class of $e$; normalise it to $f(e)=1$.
- ($\Leftarrow$) $f$ vanishes on $\operatorname{span}S$ by linearity, but $f(e)=1$. $\square$

**Theorem 2.2 (selection–functional equivalence; L).**
$$\exists c:\ e\notin\operatorname{span}\{s_j(c)\}\iff\exists f\in V^*:\ f(e)=1\ \wedge\ \forall j\ \bigl(f(a_j)=0\vee f(b_j)=0\bigr).$$
Given $f$, the selection $c_j=a$ if $f(a_j)=0$, and $c_j=b$ otherwise, is a witness. Reading it off costs $O(m\cdot\dim V)$ field operations.

*Proof.* Apply Theorem 2.1 to the selected set. For the converse, the read-off selection lies in $\ker f$. $\square$

Over $\mathbb F_2$ the condition reads $f(e)=1$ and $f(a_j)\,f(b_j)=0$ for all $j$. These are the product defects of the residual.

**Theorem 2.3 (cocircuit form).** Let $M$ be the linear matroid on the multiset $E=\{e,a_1,b_1,\dots,a_m,b_m\}$. Then COSEL is solvable if and only if $M$ has a cocircuit $C^\*$ with
$$e\in C^\*,\qquad |C^\*\cap\{a_j,b_j\}|\le1\quad\forall j.$$

*Proof.*
1. *($\Rightarrow$).* Let $S$ be a feasible selection, so $e\notin\operatorname{cl}(S)$. Extend $S$ greedily: scan $E\setminus\{e\}$ and add $x$ whenever $e\notin\operatorname{span}(H\cup\{x\})$. The result $H\supseteq S$ is a maximal subset whose span avoids $e$. For every $x\in E\setminus H$ we have $e\in\operatorname{span}(H\cup\{x\})$ and $e\notin\operatorname{span}H$, so the exchange property gives $x\in\operatorname{span}(H\cup\{e\})$. Hence $\operatorname{cl}_M(H)$ is a hyperplane of $M$ avoiding $e$, and $C^\*=E\setminus\operatorname{cl}_M(H)$ is a cocircuit containing $e$ that omits every $s_j$. The scan costs $2m$ incremental rank tests (L: `maximal_avoiding_is_hyperplane`, `exists_maximal_avoiding` in `PNP_Exchange.lean`).

   *Correction.* An earlier version took $H=E\cap\ker f$ for a separating functional $f$. That set is a flat avoiding $e$, but in general it is not a hyperplane of $M$. For example, if $E=\{e,r\}$ is independent and $f(r)=1$, then $E\cap\ker f=\varnothing$ has rank $0$, while $r(M)=2$. The maximal extension above repairs the argument.
2. *($\Leftarrow$).* $H=E\setminus C^\*$ is a hyperplane (a flat) with $e\notin H$, and every pair has an element in $H$. Choosing that element gives $\operatorname{span}S\subseteq\operatorname{span}H$, and $e\notin\operatorname{span}H$ because $H$ is closed. $\square$

All three forms are interconvertible in $O(m\dim V\cdot\operatorname{rank})$ field operations. They have the same witnesses up to the free choice on pairs that lie entirely in $H$.

---

## 3. Exact hardness (established)

**Theorem 3.1 (witness-preserving reduction; L).** Let $F$ be a Positive Exact-One instance on $x_1,\dots,x_n$ with clauses $E(x_a,x_b,x_c)$. Put $V=\mathbb F_2^{\,n+1}$ with basis $\varepsilon_0,\dots,\varepsilon_n$, and let $e=\varepsilon_0$. For each clause, add the four pairs
$$(\varepsilon_a,\varepsilon_b),\ (\varepsilon_a,\varepsilon_c),\ (\varepsilon_b,\varepsilon_c),\ (v,v),\qquad v=\varepsilon_0+\varepsilon_a+\varepsilon_b+\varepsilon_c.$$
Then $x\mapsto f_x$, where $f_x(\varepsilon_0)=1$ and $f_x(\varepsilon_i)=x_i$, is a bijection from the solutions of $F$ onto the feasible functionals of Theorem 2.2.

*Proof.*
- Every functional with $f(e)=1$ equals $f_x$ for $x_i=f(\varepsilon_i)$.
- The four pair conditions become $x_ax_b=x_ax_c=x_bx_c=0$ and $(1+x_a+x_b+x_c)^2=0$.
- Over $\mathbb F_2$ these four equations are equivalent to "exactly one of $x_a,x_b,x_c$ is $1$" (`clause_gadget`, verified exhaustively). $\square$

**Corollary 3.2.** COSEL over $\mathbb F_2$ is NP-complete. This holds even when every vector has at most four nonzero coordinates and every pair is either a pair of basis vectors or a repeated vector.

*Proof.* Membership in NP: verify a selection by one rank computation. Hardness: Theorem 3.1 and [Sch78]. $\square$

**Corollary 3.3.** A uniform procedure that decides COSEL and constructs a cocircuit in polynomial bit complexity exists if and only if P = NP.

*Proof.*
- ($\Rightarrow$) Corollary 3.2.
- ($\Leftarrow$) Under P = NP, search reduces to decision by fixing one selection bit at a time. $\square$

---

## 4. Feasibility-preserving transformations (established)

In this section $d=\dim\operatorname{span}E\le2m+1$, and $\omega\le3$ is the matrix multiplication exponent. Costs are in field operations; over $\mathbb F_2$ these equal bit operations.

**Lemma 4.1 (observational quotient).** Replace $V$ by $W=\operatorname{span}E$. This preserves feasibility, and witnesses correspond.

*Proof.* A functional on $W$ extends to $V$ over a field. Conversely, restriction preserves every condition. $\square$

*Cost.* Computing a basis of $W$ costs $O(m\,d^{\,\omega-1})$.

**Lemma 4.2 (loops, parallel pairs, linear pairs; L for item 2).** Let $L=\operatorname{span}\{a_j:a_j\parallel b_j\}$. Here $a\parallel b$ means $b=\lambda a$ with $\lambda\ne0$; this includes $a_j=b_j$.
1. A pair with $a_j=0$ or $b_j=0$ is always satisfied and can be deleted.
2. A parallel pair imposes the linear condition $f(a_j)=0$.
3. If $e\in L$, the instance is infeasible.
4. Otherwise, feasibility is preserved by passing to $V/L$, with $e,a_j,b_j$ replaced by their classes.

*Proof.*
1. Item 1 is immediate.
2. For item 2, $f(b_j)=\lambda f(a_j)$, so $f(a_j)=0\vee f(b_j)=0$ is equivalent to $f(a_j)=0$.
3. For items 3 and 4: the functionals vanishing on $L$ are exactly the functionals on $V/L$, so $f(e)=1$ is impossible if $e\in L$. $\square$

*Cost.* $O(m\,d^{\,\omega-1})$ per application.

**Lemma 4.3 (syndrome compensation and forcing).** Work in $V/L$.
- If the class of $a_j$ is $0$, the pair is satisfied and can be deleted.
- If the classes of $a_j$ and $b_j$ become parallel, the pair becomes linear and joins $L$.

Each round of Lemmas 4.2–4.3 either increases $\dim L$ or stops. The fixpoint is therefore reached after at most $d$ rounds, at total cost $O(m\,d^{\,\omega})$.

At the fixpoint, $e\notin L$, and every remaining pair $(a_j,b_j)$ is *genuinely quadratic*: in $V/L$, $a_j$ and $b_j$ are nonzero and not parallel.

*Proof.* The conditions are unchanged by quotienting, by Lemma 4.2. $\dim L\le d$ bounds the number of rounds. $\square$

The fixpoint is the residual of the established reduction cycle, written in matroid language: affine closure corresponds to $L$, pivot elimination to forcing, and blocked residuals to genuinely quadratic pairs.

**Lemma 4.4 (lifting).** A feasible functional $\bar f$ on $V/L$ at the fixpoint lifts to $f=\bar f\circ\pi$ on $V$. This yields:
- the selection, by Theorem 2.2, in $O(md)$;
- a cocircuit, by applying the greedy extension of Theorem 2.3 to $E\cap\ker f$, in $O(m\,d^{\,2})$. The support $\{x\in E:f(x)\ne0\}$ alone is a union of cocircuits containing $e$. In general it is not a single cocircuit; the earlier version of this lemma claimed it was;
- for instances from Theorem 3.1, the Exact-One witness $x_i=f(\varepsilon_i)$, in $O(n)$.

*Proof.* Composition with the projection preserves all conditions, and deleted pairs are satisfied by construction. $\square$

**Theorem 4.5 (established pipeline).** On every COSEL instance, Lemmas 4.1–4.4 run in $O(m\,d^{\,\omega})$. They either decide the instance or reduce it, preserving feasibility and witnesses, to a fixpoint with $q$ genuinely quadratic pairs in dimension $d'=d-\dim L$.

A terminal search over the selections of those pairs costs $O(2^{q}\,q\,d'^{\,\omega-1})$. The total is
$$O\bigl(m\,d^{\,\omega}+2^{q}\,q\,d'^{\,\omega-1}+md\bigr).$$
This is polynomial whenever $q=O(\log(md))$.

The $2^q$ term is not removed by any established mechanism. By Corollary 3.2 it cannot be removed in general unless P = NP.

---

## 5. Augmentation and exchange (established)

Matroid intersection and linear matroid parity [Lov80†] are solved by *augmentation*: a current solution is changed along a short exchange sequence when a new element arrives. The next theorem shows that no step of this kind can be complete for COSEL unless P = NP.

**Theorem 5.1 (one-pair augmentation is NP-hard; L for the construction).** The following problem is NP-complete:

> Given a COSEL instance $P$, a feasible functional $f_0$ for $P$, and one additional pair $(u,u)$, decide whether $P\cup\{(u,u)\}$ is feasible.

*Proof.*
1. *Construction.* Let $I=(V,e,(a_j,b_j))$ be any COSEL instance. Form $P$ on $V\oplus K u$ with
$$e'=e+u\quad\text{and pairs }(a_j,b_j)\text{ unchanged}.$$
2. *Known solution.* $P$ has the feasible functional $f_0$ given by $f_0|_V=0$ and $f_0(u)=1$. Indeed $f_0(e')=1$, and $f_0$ vanishes on every $a_j,b_j$. This $f_0$ is computed in linear time.
3. *Effect of the added pair.* The pair $(u,u)$ forces $f(u)=0$. Under this condition $f(e')=f(e)$, and the feasible functionals of $P\cup\{(u,u)\}$ are exactly the extensions by $f(u)=0$ of the feasible functionals of $I$.
4. *Conclusion.* So $P\cup\{(u,u)\}$ is feasible if and only if $I$ is feasible. The construction is polynomial, and Corollary 3.2 applies. $\square$

**Corollary 5.2.** Suppose a polynomial-time procedure maps (instance, feasible cocircuit, one new pair) either to a feasible cocircuit of the extended instance or to a correct report of infeasibility. Then P = NP. The same holds when the procedure is restricted to exchange sequences of polynomial length that are found in polynomial time.

*Proof.* Theorem 5.1. $\square$

**Remark 5.3 (matroid parity).** Linear matroid parity asks for the maximum number of pairs whose *union* is independent. It is solvable in polynomial time [Lov80†]. COSEL asks for one element of *each* pair, avoiding $e$ in the span. By Corollary 3.2, no polynomial reduction from COSEL to linear matroid parity exists unless P = NP. Parity structure helps only on sub-instances that the fixpoint of Lemma 4.3 has already made linear.

**Remark 5.4 (global selection vectors and compensation).** A global selection vector is a witness of COSEL, by Theorem 2.2.
- Exact syndrome compensation is Lemma 4.3.
- Shared-direction compensation [Tonn-CC, Thm 6.1] decides in polynomial time the special case where all genuinely quadratic pairs share one direction, $a_j=\varepsilon$ for all $j$. In that case $f(\varepsilon)=0$ settles every pair; otherwise the residual condition on $f(b_j)$ is linear.
- Integral lifting to $\mathbb Z$ leaves the gadget of Theorem 3.1 valid on $\{0,1\}$-points. It therefore does not change Corollary 3.2.

None of these mechanisms constructs a globally consistent cocircuit without exploring the $2^q$ selections of the remaining pairs in the worst case. Unless P = NP, none can: Corollaries 3.3 and 5.2.

---

## 6. The proposed universal selection theorem (not established)

**Proposed Theorem U.** There is an algorithm that, for every COSEL instance over $\mathbb F_2$, decides feasibility and outputs a cocircuit as in Theorem 2.3 in time polynomial in $m\cdot\dim V$.

**Status.**
- By Corollary 3.3, Theorem U is *equivalent* to P = NP.
- By Theorem 5.1, any algorithm proving it cannot be complete through one-pair augmentation in polynomial time, unless P = NP.
- Theorem U is neither proved nor refuted here.

---

## 7. Formal verification

`PNP_Cocircuit.lean` (Lean 4, Mathlib) compiles with no `sorry`. It uses only `propext`, `Classical.choice` and `Quot.sound`. It contains:
- `not_mem_span_iff`: Theorem 2.1, over an arbitrary field and vector space;
- `selection_iff`: Theorem 2.2;
- `clause_gadget`, `clause_reduction`, `functional_of_assignment`, `functional_ext`: Theorem 3.1 at the functional level. The clause conditions are equivalent to Exact-One, every assignment is realised by a functional, and the realisation is injective, so the correspondence is a bijection;
- `parallel_pair`: Lemma 4.2, item 2;
- `escape_feasible`, `augmentation_iff`: the construction of Theorem 5.1. The escape instance has the known solution, and adding $(u,u)$ makes it equivalent to the original instance.

Proved on paper only:
- the matroid wording of Theorem 2.3. Its linear core, maximal avoiding set ⇒ hyperplane, is verified in `PNP_Exchange.lean`;
- Lemmas 4.1 and 4.3–4.4 and the cost bounds of Theorem 4.5;
- the complexity-class conclusions of Corollaries 3.2–3.3 and 5.2.

No Rust experiment was required: every statement is either proved or exactly equivalent to P = NP.

---

## 8. Summary

| Statement | Status |
|---|---|
| Dual and selection forms (Thms 2.1–2.2) | proved (L) |
| Cocircuit form (Thm 2.3) | proved; hyperplane step corrected (L) |
| Witness-preserving reduction; COSEL NP-complete (Thm 3.1, Cor 3.2) | proved (reduction L) |
| Feasibility-preserving pipeline with cost $O(md^{\omega}+2^q q d'^{\omega-1})$ (Thm 4.5) | proved |
| One-pair augmentation NP-hard (Thm 5.1) | proved (construction L) |
| Universal polynomial cocircuit selection (Theorem U) | equivalent to P = NP; not established |

---

## References

References marked † were cited from the standard literature and not re-read for this document.

- **[Lov80†]** L. Lovász. Matroid matching and some applications. *J. Combin. Theory Ser. B* 28 (1980), 208–236.
- **[Sch78]** T. J. Schaefer. The complexity of satisfiability problems. *Proc. 10th ACM STOC* (1978), 216–226.
- **[Tonn-CC]** B. Tonn. Constructive closure for Positive Exact-One. PNP-001, 6 December 2026 (`PNP-001_CONSTRUCTIVE_CLOSURE_EN.md`).
