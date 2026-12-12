---
title: "Temporal Algebraic Complexity and the EXPTIME Route to P versus NP"
subtitle: "Structural compression, uniform construction, and the missing temporal transfer"
project: PNP-001
version: "0.92.0-draft"
date: 2026-11-30
status: "Research manuscript — central separation theorem remains open"
---

# Temporal Algebraic Complexity and the EXPTIME Route to P versus NP

**PNP-001 research manuscript · Version 0.4.0 · 30 November 2026** (v0.3 preserved unchanged)

*Working draft. Author list and contribution statements are to be confirmed before submission. This manuscript does not claim a proof of P ≠ NP.*

## Abstract

We investigate the relation between the structural expansion of a computation, the algebraic complexity of its compressed representation, its execution time, and the uniform cost of constructing its computational transitions. Our starting point is the unconditional deterministic time hierarchy, rather than a conjectured lower bound for a restricted circuit model. We give an exact extension-space characterization of multiplicative complexity on reachable-state domains, decompose it into visible output-space growth and necessary auxiliary dimensions, and derive a telescoping balance for sequential Boolean computations. We distinguish these identities from runtime lower bounds, establish their limitations under changes of representation, and exhibit a family whose local transition complexity vanishes despite nonpolynomial uniform evaluation complexity. An explicit polynomial-space algorithm for bounded search circuit minimization establishes an unconditional exponential update-time upper bound. In conjunction with the streaming compression result of McKay, Murray and Williams, these observations isolate a sufficient route to P ≠ NP through a nonrelativizing temporal transfer. We also prove an output-specific succinct no-skip equivalence with P = NP, distinguish it from the trivial promised search relation, and reproduce the conditional incompressibility of accepting computation tableaux. A counting obstruction for positive exact-one satisfiability illustrates the importance of choosing an algebraic representation without confusing proof-system limitations with computational hardness. The final temporal transfer remains open; its exact assumptions, resource requirements, and oracle obstruction are stated separately from the proved results. This revision incorporates T154, the two corrections in the independently retrieved GitHub commit `1d637d54a6d09e4f9fbd031f14dcbf32fccb087e`, and a correction distinguishing independent truth-table evaluation from joint construction. The reported CherryMe review does not certify the full proof.

**Keywords:** P versus NP, EXPTIME, time hierarchy, Search-MCSP, uniform complexity, multiplicative complexity, algebraic compression, care sets, computation graphs.

## 1. Introduction

The distinction between the complexity of an object and the complexity of its construction is central to this investigation. A graph may possess a short description while the computation that establishes the description or evaluates its semantics remains expensive. Conversely, an exponentially expanded representation may admit a small executable directed acyclic graph (DAG). Neither structural size nor compression alone determines the time required to obtain a correct answer.

The PNP-001 programme investigates this distinction through universal graph representations (UGR), algebraic representations of computations (UAF), structural complexity conservation (USCCL), and the temporal algebraic balance (TACCL). These names identify internal research directions, not assumed general-purpose complexity theorems. Only explicitly stated mathematical results are used below. The audited scopes in internal T86 [P1], T93 [P2], and T95 [P5] are preserved; the exact source records and content hashes appear in Appendix B.

The strategy begins with a known separation between exponential time scales. We then ask whether the assumption P = NP, together with a uniformly constructible compressed representation, could force a computation across that separation. This approach must account for the costs of producing the representation, executing or bypassing the computation, and recovering the answer. In particular, it cannot derive a separation solely from the existence of a compact graph.

### 1.1 Contributions and status

The following results are established in the specified models:

1. An extension-space characterization of Boolean multiplicative complexity on a finite care set, and an exact decomposition into target-space and auxiliary dimensions.
2. A sequential balance relating algebraic innovation, linear dimension loss, and locally minimal nonlinearity costs.
3. An affine-restriction lower bound and its limitation by the input dimension; an exact quadratic reference family.
4. A counterexample separating local transition complexity from uniform evaluation complexity, and a conditional uniform construction lemma.
5. A polynomial-space upper bound for bounded search circuit minimization, a sufficient temporal transfer for separating P and NP, and an explicit relativization obstruction.
6. A modular exact-one counting obstruction, illustrating that the same Boolean problem can be easy to refute in one characteristic and difficult for a particular proof mechanism in another.
7. A self-contained proof of the ordinary Search-MCSP streaming implication; a precise output-specific no-skip characterization; and a conditional accepting-tableau incompressibility theorem, with the remaining nonrelativizing transfer isolated in the proof-dependency ledger.

8. A corrected hierarchy-hardness criterion, an explicit care-set reachability obstruction, and a resource-accounting analysis of the failed easiness-amplification transfer in T154.

These contributions include elementary identities and reformulations of established notions. No priority claim is made for multiplicative complexity, affine restriction arguments, temporal accounting identities, the standard time hierarchy, or the cited compression theorems.

## 2. Computational models and time scales

Write

$$
\mathrm E=\bigcup_{c\ge 1}\mathrm{DTIME}(2^{cn}),\qquad
\mathrm{NE}=\bigcup_{c\ge 1}\mathrm{NTIME}(2^{cn}),
$$

$$
\mathrm{EXP}=\bigcup_{k\ge 1}\mathrm{DTIME}(2^{n^k}),\qquad
\mathrm{NEXP}=\bigcup_{k\ge 1}\mathrm{NTIME}(2^{n^k}).
$$

We use EXP and EXPTIME synonymously. Time bounds refer to standard uniform machine models with their simulation overheads accounted for. A fixed finite Boolean gate basis is used for circuit size. All polynomial exponents are constants independent of the input length.

**Proposition 2.1 (Hierarchy and padding; classical).**

$$
\mathrm P\subsetneq\mathrm E\subsetneq\mathrm{EXP}.
$$

Moreover,

$$
\mathrm P=\mathrm{NP}\implies
\mathrm E=\mathrm{NE}\quad\text{and}\quad
\mathrm{EXP}=\mathrm{NEXP}.
$$

*Proof.* The strict inclusions follow from the deterministic time hierarchy theorem. For the second inclusion, every fixed bound $2^{cn}$ is eventually dominated by, for example, $2^{n^{3/2}}$, and a time-constructible bound of order $2^{n^2}$ dominates the latter by the hierarchy margin. For padding, let a nondeterministic computation run in $2^{O(n)}$ time. Padding an input to length $2^{O(n)}$ yields an NP language. Under P = NP its padded version has a deterministic polynomial-time decider; constructing the padding and simulating that decider take $2^{O(n)}$ time on the original input. The same argument with padding length $2^{n^{O(1)}}$ establishes the EXP/NEXP implication. For the hierarchy we use the standard multitape deterministic time hierarchy with the time-constructible larger bound and the logarithmic simulation margin (classical background [6,9]). ∎

In particular, fix a language

$$
L_*\in\mathrm{DTIME}(2^{n^2})\setminus\mathrm E.
$$

Such a language exists unconditionally. We do not assume that it belongs to NP, NE, or any other smaller class.

### 2.1 Four exponential horizons

For $i\in\{1,2,3,4\}$ define

$$
\tau_i(n)=2^{n^i}.
$$

For every fixed $c>0$ and $i<4$,

$$
\frac{\tau_i(n)^c}{\tau_{i+1}(n)}
=2^{cn^i-n^{i+1}}\longrightarrow 0.
$$

Thus each subsequent horizon eventually absorbs every fixed polynomial in the preceding horizon. The parameter $n$ must retain its meaning across comparisons. Replacing it by $n^2$, for example, converts the first horizon into the second and cannot be counted as a speedup.

The four horizons are analytical budgets. They are distinct from the four resource perspectives introduced in Section 6. No correspondence between a resource perspective and a particular exponent is assumed.

## 3. Structural and algebraic accounting

### 3.1 Fixed membership spaces

This accounting model is a separate elementary identity, not an attribution of a time lower bound to the representation-width USCCL of [P1, §2]. Let $Z_1(t),\ldots,Z_m(t)$ be subspaces of fixed finite-dimensional ambient vector spaces, with respective capacities $d_1,\ldots,d_m$. Suppose that all updates are monotone inclusions. Define

$$
R(t)=\sum_{i=1}^m\dim Z_i(t),\qquad
R_{\max}=\sum_{i=1}^m d_i,\qquad
\Phi(t)=R_{\max}-R(t).
$$

**Proposition 3.1 (Rank-capacity balance).**

$$
R(t)+\Phi(t)=R_{\max},\qquad
R(t+1)\ge R(t).
$$

If each successful elementary insertion adds exactly one dimension to one local space, the number of such insertions up to time $T$ equals $R(T)-R(0)$ and is at most $R_{\max}-R(0)$.

*Proof.* The first equality is definitional. The other assertions follow from monotonicity and the dimension increment of a linearly independent insertion. ∎

This proposition counts local dimensions, not necessarily distinct global semantic information. It bounds successful independent insertions, not the cost of discovering, checking, or representing them. If multiple characteristics are used, dimensions may be summed as an accounting quantity, but the resulting sum is not the rank of a single common vector space.

### 3.2 DAG reuse and structural unfolding

Let an acyclic computation have a specified output, and count only its reachable computational nodes. Each distinct node $v$ has fixed evaluation cost $c_v>0$ and occurs with multiplicity $\mu_v$ in the fully unfolded computation tree. Assume identical occurrences can be evaluated once and reused exactly. Define

$$
G=\sum_v\mu_vc_v,\qquad W=\sum_vc_v,\qquad C=\frac GW.
$$

Let $H\ge 0$ denote the additional costs of graph construction, reuse, storage and other overhead in the same model, and set $T=W+H$.

**Proposition 3.2 (DAG accounting identity).** For $W>0$,

$$
G-W=\sum_v(\mu_v-1)c_v,
\qquad (T-H)C=G,
$$

and $1\le C\le\max_v\mu_v$.

*Proof.* The identities follow by subtraction and substitution. The ratio $C$ is a weighted mean of the multiplicities with weights $c_v/W$. ∎

For a depth-$k$ recurrence with two references per level to the same preceding computation and unit node costs, the unfolded tree contains $2^{k+1}-1$ nodes, whereas its shared DAG contains $k+1$. The ratio is exponential up to a linear factor. This is a result about the specified recurrence, not a general lower bound or speedup theorem. The cost of discovering a shared representation is not eliminated by the identity.

## 4. Temporal Algebraic Complexity Conservation Law (TACCL)

### 4.1 Multiplicative complexity on care sets

Let $\varnothing\ne X\subseteq\mathbb F_2^m$ be a finite care set. The algebra of all Boolean functions on $X$ is $\mathcal A_X=\mathbb F_2^X$, with pointwise operations. Set

$$
V_0=\operatorname{span}\{1,x_1,\ldots,x_m\}|_X.
$$

Let $W\subseteq\mathcal A_X$ be the span of a finite collection of required output functions. Denote by $M_X(W)$ the minimum number of binary AND gates in an XOR–AND–constant circuit computing all required outputs on $X$. Affine combinations are free for this complexity measure only.

### 4.2 Extension-chain theorem

**Theorem 4.1.** The quantity $M_X(W)$ is the least length $k$ of a strictly increasing chain

$$
V_0\subset V_1\subset\cdots\subset V_k,
$$

where $V_{i+1}=V_i+\langle a_ib_i\rangle$ for $a_i,b_i\in V_i$, and $W\subseteq V_k$.

*Proof.* Every such chain can be implemented by one AND gate for each independent product, with the factors and final outputs realized through affine combinations. Conversely, order the AND gates of an optimal circuit topologically. Before each gate, all available affine expressions belong to the span of the inputs, constant, and preceding gate outputs. If the next product belongs to that span, its gate can be removed and its output replaced by an affine combination on $X$. Optimality therefore ensures strict dimension growth at each gate. The spans give a chain of length exactly $M_X(W)$. ∎

For $E\supseteq V_0$, define the restricted closure operator

$$
\mathcal C_E(V)=V+\operatorname{span}\{ab:a,b\in V,\ ab\in E\}.
$$

The condition $ab\in E$ concerns each product individually. Write $\mathcal C_E^\infty(V_0)$ for the fixed point reached by monotone iteration.

**Theorem 4.2 (Extension-space characterization).**

$$
M_X(W)=\min_{\substack{E\supseteq V_0+W\\
W\subseteq\mathcal C_E^\infty(V_0)}}
\bigl(\dim E-\dim V_0\bigr).
$$

*Proof.* An optimal chain supplies an admissible space $E=V_k$, so the minimum is at most $M_X(W)$. Conversely, within each closure round select an independent subset of the eligible products extending the current basis. They can be appended one at a time because their factors already belonged to the previous space. The resulting chain reaches the fixed point and uses at most $\dim E-\dim V_0$ products. Its final space contains $W$, so Theorem 4.1 gives the reverse inequality. ∎

### 4.3 Visible and auxiliary dimensions

Define

$$
D_X(W)=\dim(V_0+W)-\dim V_0,
$$

and let

$$
J_X(W)=\min_E\dim\bigl(E/(V_0+W)\bigr),
$$

where $E$ ranges over the admissible spaces of Theorem 4.2.

**Corollary 4.3.**

$$
\boxed{M_X(W)=D_X(W)+J_X(W)}.
$$

Furthermore,

$$
D_X(W)\le M_X(W)\le |X|-\dim V_0,
$$

$$
0\le J_X(W)\le |X|-\dim(V_0+W).
$$

*Proof.* Apply the dimension formula for the nested subspaces $V_0\subseteq V_0+W\subseteq E$. For the upper bound, take $E=\mathcal A_X$: restricted coordinate monomials span all functions on $X$, as can be seen by constructing indicators of individual points. ∎

The auxiliary quantity $J$ is the optimal excess dimension of an admissible intermediate space over the required target span. It does not necessarily equal the number of individual gates whose outputs lie outside that span. It is not a measure of uniform circuit discovery time.

### 4.4 Affine restrictions and a sharp reference family

For $x^*\in X$, let $\operatorname{cod}_X(W;x^*)$ be the least number of affine equations, all satisfied by $x^*$, such that each target function agrees with an affine function on the restricted care set. Let $\operatorname{cod}_X(W)$ be the maximum over $x^*\in X$.

**Proposition 4.4.**

$$
\operatorname{cod}_X(W)\le M_X(W),\qquad
J_X(W)\ge\operatorname{cod}_X(W)-D_X(W).
$$

*Proof.* Starting from an optimal circuit, restrict one factor of its first AND gate to the factor's value at $x^*$. On that slice the gate is affine. Proceed in topological order: after the preceding gates have become affine, a factor of the next gate has an affine representation on the current slice. Impose one additional equation fixing its value at $x^*$. After at most one equation per gate, every output is affine. The slice remains nonempty because it contains $x^*$. ∎

The restriction bound is always at most $m$: fixing the $m$ input coordinates leaves a singleton. This specific technique therefore cannot give superpolynomial local bounds when $m$ is polynomial in the original parameter.

For $k\ge1$, consider the quadratic Boolean function on $\mathbb F_2^{2k}$

$$
f_k(a,b)=\sum_{i=1}^k a_ib_i.
$$

**Corollary 4.5.** $D=1$, $M=k$, and $J=k-1$ for the single output $f_k$.

*Proof.* The upper bound uses the $k$ displayed products. The polar form of $f_k$ is nondegenerate alternating of rank $2k$. If $f_k$ is affine on an affine space with direction $U$, the polar form vanishes on $U\times U$. Hence $U$ is totally isotropic and $\dim U\le k$. At least $k$ independent affine constraints are needed to obtain such a slice. Apply Proposition 4.4. The output is nonaffine, so $D=1$. ∎

The argument is classical in substance (see [3,4]). A constant output rank and constant algebraic degree are compatible with arbitrarily large auxiliary dimension. This family establishes a linear, not superpolynomial, lower bound in its input dimension.

## 5. Sequential temporal balance

Consider a fixed deterministic bit-stream computation on the full domain of input histories, with state $q_t$ after reading $t$ bits. Let $V_t$ be the span of the constant function and the state-coordinate functions. Pull earlier functions back to the current history space by forgetting later bits. Let $b_t$ be the newly read bit and put

$$
U_t=V_{t-1}+\langle b_t\rangle,
$$

$$
D_t=\dim V_t-\dim(V_t\cap U_t),\qquad
L_t=\dim U_t-\dim(V_t\cap U_t).
$$

The transition care set is the exact image of histories under the map to $(q_{t-1},b_t)$. Define $M_t$ and $J_t$ for its output coordinates as in Section 4.

**Theorem 5.1 (Temporal balance).**

$$
D_t-L_t=\dim V_t-\dim U_t.
$$

For a full stream of $N$ freely varying input bits,

$$
\sum_{t=1}^N D_t=\dim V_N-\dim V_0-N+\sum_{t=1}^N L_t,
$$

and

$$
\boxed{\sum_{t=1}^N M_t=
\dim V_N-\dim V_0-N+\sum_{t=1}^N(L_t+J_t).}
$$

*Proof.* Subtract the definitions of $D_t$ and $L_t$. On the full history domain, the new bit is independent of every function of the previous history; hence $\dim U_t=\dim V_{t-1}+1$. Sum the dimension differences. Pullback from the care set into the history space is injective because the history-to-care-set map is surjective, so the local target-space increment in Section 4 agrees with $D_t$. Apply Corollary 4.3 and sum. ∎

For unrestricted new blocks of $r_t$ bits, replace the increment $1$ by $r_t$. For restricted input domains or correlated blocks, use the actual dimension increment $\dim U_t-\dim V_{t-1}$ instead. This accounts for blockwise streaming without assuming independent bits where none exist.

If the state has at most $S$ bits, $\dim V_t\le S+1$. Consequently $\sum_tD_t\le N(S+1)$. Linear dimension loss $L_t$ is not necessarily semantic information loss: nonlinear encodings can preserve a state partition while altering its linear span. The sum of locally optimal AND counts is also not a uniformly executable algorithm; circuit construction, XORs, memory access, initialization and output remain outside this identity.

## 6. Four resource perspectives and uniform construction

We distinguish (I) structural expansion, (II) algebraic intermediate-space growth, (III) execution cost, and (IV) uniform construction cost. They are complementary descriptions of a computation, not four automatically additive costs.

A transition family is written

$$
q_{t+1}=\Delta(n,t,q_t,b_t).
$$

A fixed-time slice $\delta_{n,t}$ may have small nonuniform complexity even when computing its behavior uniformly from $(n,t)$ is difficult.

**Proposition 6.1 (Local versus uniform complexity).** There exists a computable transition family all of whose fixed-index slices have multiplicative complexity zero, while its joint evaluation is not polynomial-time computable in the index length.

*Proof.* Choose a decidable language $H\notin\mathrm P$ by the deterministic time hierarchy. For a binary index string $u$, define $\delta_u(q,b)=\chi_H(u)$. Every fixed slice is a constant. A uniform polynomial-time evaluator on $(u,q,b)$ would decide $H$ by fixing $q,b$ to zero. This contradicts the choice of $H$. ∎

This example demonstrates a distinction of models. It does not show that a correct Search-MCSP algorithm must compute such a difficult family. In a fully uniform implementation, a polynomial-time constructor followed by a polynomial-time evaluator is itself a polynomial-time algorithm. A fast direct algorithm may also be converted into a uniformly generated circuit with polynomial overhead in the usual simulation model. Thus a separate construction perspective does not create a new complexity-class separation by itself.

**Proposition 6.2 (Conditional uniform synthesis).** Suppose $X_{n,t}$ is a care set of polynomial-bit strings, the target relation specifies unique polynomial-bit outputs on this set, both membership in $X_{n,t}$ and the target relation are uniformly in PH on inputs $(1^n,t,\ldots)$ with $t$ in binary of length $O(n)$, and a known polynomial in $n$ bounds the size of a correct circuit. If P = NP, a correct circuit can be constructed uniformly in polynomial time in $n$. The unary presentation of $n$ here makes the parameter and quantifier bounds explicit; equivalently the constructor has a polynomial-in-$n$ resource bound.

*Proof.* Under P = NP, all fixed levels of PH equal P. Existence of a circuit of the prescribed size with a prescribed description prefix and correctness on every care-set element is a polynomially bounded existential-universal predicate with a polynomial-time matrix. It therefore belongs to PH and becomes polynomial-time decidable. Bitwise prefix extension constructs a valid circuit in polynomially many such queries. ∎

The hypotheses are essential. Reachability of arbitrary algorithm states is not assumed to be in PH. The proposition is not a general uniformization theorem for arbitrary nonuniform circuit families.

### 6.1 Encoding changes

Let $\phi_t$ be a bijection of reachable states at time $t$; the transformed transition is $\phi_t\circ\delta_t\circ(\phi_{t-1}^{-1},\mathrm{id})$. Composition gives upper bounds on its multiplicative complexity by the sum of the constituent complexities. Reverse composition gives the corresponding reverse inequality involving the inverse encodings. For instance, the Toffoli map $(x,y,z)\mapsto(x,y,z+xy)$ is an invertible nonlinear map of multiplicative complexity one. It can change the state-coordinate span without changing the state partition.

A uniform asymptotic transfer must pay for both directions of any required recoding and their construction or evaluation. Polynomial nonuniform size alone does not ensure uniform polynomial cost.

### 6.2 Arbitrary reachable states need not admit PH-definable semantics

**Proposition 6.3 (Reachability obstruction; corrected T153, Proposition 3a).** There exists a correct deterministic ordinary Search-MCSP one-pass algorithm with polynomial working space whose uniformly defined reachable-state relation belongs to PH only if $PH=PSPACE$. The construction adds polynomial-space bookkeeping to an otherwise correct algorithm; it does not establish a lower bound for every correct encoding or for B.

*Proof.* Let $M$ be a fixed deterministic polynomial-space decider for TQBF. On inputs $w$ of length $r$, choose a strictly increasing integer-valued polynomial $p(r)$, sufficiently large that $M$ uses at most $p(r)$ bits of auxiliary storage and reaches a halting state within $2^{p(r)}$ steps, including cleanup. Such a bound follows from the number of configurations of a halting polynomial-space machine. Modify $M$ to preserve a copy of $w$, clear its scratch storage before terminating, and enter a canonical accepting or rejecting configuration. After termination the corresponding configuration remains unchanged. Denote the accepting configuration with the retained input $w$ by $c_{\mathrm{acc}}(w)$; this string is computable from $w$ in polynomial time, whether or not $w$ is true.

Take $n=p(r)+2$ (increasing $p$ if necessary so that $r+2^{p(r)}\le 2^n$). The input-length parameter $r$ can be recovered uniformly from these chosen $n$ values by inverting the fixed increasing polynomial; define arbitrary harmless behavior at other lengths. Start with the correct polynomial-space streamer in Proposition 7.1. Extend its state by a side register that records the first $r$ bits of the stream and then simulates one step of $M$ on that recorded string per subsequent read event. The additional state and update overhead are polynomial in $n$. Its final output ignores the side register, so the correctness of the underlying streamer is preserved. The underlying streamer need not have polynomial update time; only polynomial space and the overhead of the extension are asserted.

At the fixed read index $t=r+2^{p(r)}$, the side register contains $c_{\mathrm{acc}}(w)$ on some stream if and only if $w\in\mathrm{TQBF}$. Indeed, the side register retains precisely its own input, and all its post-halt transitions are absorbing. Let $X$ be the uniform reachable-state relation of the extended streamer, and let $Y$ be its projection onto the side-register coordinates at the specified time. The mapping $w\mapsto(1^n,t,c_{\mathrm{acc}}(w))$ is polynomial-time computable: $t$ is encoded in binary and has $O(n)$ bits. If $X\in PH$, existential projection over the remaining polynomial-length state coordinates yields $Y\in PH$. This places TQBF in PH, hence $PSPACE\subseteq PH$ by PSPACE-completeness, and the reverse inclusion is standard. ∎

The corrected repository note [P4, P8] uses an exactly padded halting time; the absorbing-state construction above needs only a known upper bound. No assumption of exact exponential-time padding is necessary. In particular, this proposition does not exclude PH-definable semantics for a different algorithm, and dropping the side register removes the artificial reachability obstruction. It cannot provide B.

## 6A. Central direction: Three-Clock Quantified Boundary Reduction (T124, T155)

*Status:* the closing contradiction is PROVED; the representation is OPEN (OBL-155). Search-MCSP is not used in this section.

**Setting.**
- Clocks $\tau_1=2^n$, $\tau_2=2^{n^2}$, $\tau_3=2^{n^3}$, plus the construction clock $C_4$ (§6), counted as a cost only.
- Target: $D\in\mathrm{DTIME}(2^{n^3})\setminus\mathrm{DTIME}(2^{n^2})$ with $x\in D\iff\exists u\,\forall j\,\exists v\,R(x,u,j,v)$, $|u|,|v|\le 2^{O(n)}$, $|j|=O(n^3)$, $T_R=2^{O(n)}$.

**Theorem 6A.1 (closing contradiction; T124 §1).** If the representation exists, then P $\neq$ NP.

*Proof.*
1. Pad to $M=2^n$; the padded language is in $\Sigma_3^P$.
2. P = NP gives $\Sigma_3^P=$ P, hence $D\in\mathrm{DTIME}(2^{O(n)})\subseteq\mathrm{DTIME}(2^{n^2})$, a contradiction. ∎

**Proposition 6A.2 (the recursive construction is unsound in $\exists\forall\exists$ form).**
- Put the midpoint path into $j$ and the midpoint configurations of that path into $v$. This replaces $\exists M\,\forall b$ by $\forall b\,\exists M$.
- The resulting predicate accepts every target in the image of the transition map.
- Computed (T155 §A): on random functional graphs with $N=16,\dots,128$, it accepts about $0.63N$ targets instead of 1.
- *Consequence:* consistency across $j$ must be forced by $u$.

**Proposition 6A.3 (space is forced; correction of T124 §3).**
- $\Sigma_k\mathrm{TIME}(2^{O(n)})\subseteq\mathrm{DSPACE}(2^{O(n)})$, so $D$ must lie in ESPACE.
- That ESPACE $\not\subseteq\mathrm{DTIME}(2^{n^2})$ is not a hierarchy fact: P = PSPACE would give ESPACE = E.
- The existence of a usable $D$ is therefore part of the open obligation.

**Proposition 6A.4 (explicit depth).**
- For $D\in\mathrm{DTISP}(2^{n^3},2^{O(n)})$, $b$-ary checkpoint recursion with $b=2^n$ gives $D\in\Sigma_{2n^2}\mathrm{TIME}(2^{O(n)})$.
- The depth equals $\log_{\tau_1}\tau_3=\log\tau_2$.

**Lemma 6A.5 (sound form: single-valued projection gives $\Sigma_3$).** Let the following hold:
- every $x$ has an implicit representation $u_x$ with $|u_x|\le2^{O(n)}$;
- a relation $W(u,(t,p),\sigma,w)$ is decidable in time $2^{O(n)}$ and is single-valued in $\sigma$;
- for $u=u_x$ it certifies exactly the tableau symbols.

Then $D\in\Sigma_3\mathrm{TIME}(2^{O(n)})$ with $|j|=n^3+O(n)$:
- $u$ is the representation;
- $j=(t,p)$ is a window;
- $v$ is the four window symbols with their witnesses.

*Proof.*
1. Single-valuedness defines a function $F_u$.
2. The window checks for all $j$, together with the input-row check, make $F_u$ the true tableau, by induction on $t$.
3. $T_R=2^{O(n)}$.
4. If $W$ is evaluation of a circuit $u$, then $\Sigma_2$ suffices. ∎

**Cost table.**

| Quantity | Size | Clock |
|---|---|---|
| $\lvert u\rvert$, $\lvert v\rvert$, $T_R$ | $2^{O(n)}$ | $\tau_1^{O(1)}$ |
| range of $j$ | $2^{n^3+O(n)}$ | $\tau_3$ (never enumerated) |
| explicit construction of $u$ | *no bound*: running $D$ yields the history, not $u$ (Correction A, §6B) | — |
| construction of $u$ under P = NP (prefix search on the $\Sigma_3$ predicate PRE, Correction C) | $2^{O(n)}$ | $C_4$ collapses to $\tau_1$ |

**Obligation OBL-155 (four-clock separation).** There is $D\in\mathrm{DTISP}(2^{n^3},2^{O(n)})\setminus\mathrm{DTIME}(2^{n^2})$ whose tableaux have implicit representations of size $2^{O(n)}$ with single-valued NP-access in time $2^{O(n)}$. In clock terms: structure clock $\tau_1^{O(1)}$, construction clock $\ge\tau_2$.

- OBL-155 $\Rightarrow\Sigma_3\mathrm{E}\not\subseteq\mathrm{DTIME}(2^{n^2})\Rightarrow$ OBL-3C $\Rightarrow$ P $\neq$ NP.
- **OPEN**, and at least as strong as OBL-3C.
- It fails relative to TQBF. A proof must therefore use the concrete structure of the freely chosen $D$.

**Proposition 6A.6 (compression must be non-compositional).**
- If the jump maps $\Delta^{(2^i)}$ have circuits of size $s$ obtained by squaring, then $C_4\le n^3\cdot\mathrm{Time}_{\min}(2s\to s)+\mathrm{poly}(s)$.
- Algebraically closed jumps, such as affine maps or iterates of bounded degree, are uniformly squarable. They put $D$ in E.
- So OBL-155 forces circuit minimization of circuit-given inputs of size $2^{O(n)}$ to take time $\ge 2^{n^2}/n^3$. This is a $\Sigma_2$-type problem, not Search-MCSP on truth tables.
- *Corrected in v0.6 (§6B, Thm 6B.3):* recursive composition is not excluded. Only recursion-compatible block sharing, whose existence already yields uniform construction, is excluded.

Full derivations: `theory/T155-three-clock-sound-quantified-representation-2026-11-30.md`; computation `theory/T155/swap.py`.

## 6B. Unrestricted-space tableau representation (T156)

*Status:* NOT independently reviewed. Derived by Claude (Opus 5.5); full proofs in `theory/T156-unrestricted-tableau-representation-2026-11-30.md`.

**Lemma 6B.1 (unrestricted space; PROVED).**
- Model: $D\in\mathrm{DTIME}(2^{n^3})\setminus\mathrm{DTIME}(2^{n^2})$ via a one-tape machine $M'$:
  - time $T'=O(2^{2n^3})$ (Hartmanis–Stearns, quadratic overhead accounted for);
  - halting normalised to an absorbing state on cell 0;
  - space $\le T'$.
- Addresses $(t,p)$ give $|j|\le 4n^3+O(1)$.
- Representation: $u$ with $|u|\le2^{O(n)}$, uniform access relation $W$ with $|w|,T_W\le2^{O(n)}$.
- The window relation $R$ checks:
  - address validity;
  - four witnessed symbols;
  - the radius-1 transition with a wall at $p=0$;
  - the initial row at $t=0$;
  - acceptance at $(T',0)$.
- Case (a), $W$ syntactically single-valued: $x\in D\iff\exists u\,\forall j\,\exists v\,R$ with $|j|=O(n^3)$.
- Case (b), otherwise: the single-valuedness test joins the universal block, which then has length $2^{O(n)}$. The formula is still $\Sigma_3^P$ after padding.
- Soundness holds for every $u$, by induction on $t$ from the forced unique function $F_u$. Completeness holds via $u_x$. $T_R=2^{O(n)}$.
- Consequence: by exhaustive evaluation, a successful representation forces $D\in\mathrm{DSPACE}(2^{O(n)})$. This is proved from the construction, not assumed.

**Corrections (v0.6).**
- *(A)* Running $D$ does not construct $u_x$.
- *(B)* Validity is $\forall j\,R$ (coNP-type) for deterministic projection, and $\forall j\,\exists v\,R$ ($\Pi_2^P$ after padding) for witnessed projection.
- *(C)* PRE$(x,y):=\exists u\sqsupseteq y\;\forall(j,\dots)\;\exists v\;[R\wedge SV]$ is $\Sigma_3$ in the padded length.
  - Under P = NP, $s$ calls construct a valid $u$ in time $2^{O(n)}$ *if one exists*.
  - It never establishes existence.

**Theorem 6B.3 (recursive block composition is uniformly constructible; PROVED).**
- Consider any locally checkable representation that composes overlapping $2^k$-blocks (RESULT = the middle half after $2^{k-2}$ steps).
- Each class must determine the classes of its halves, so its size is at least $Q_{\mathrm{norm}}(x)$.
- Memoised recursion decides $D(x)$ in time $\tilde O(Q_{\mathrm{norm}}(x)\log T')$.
- *Corollary:* for hierarchy-hard $D$, such representations have size $\ge 2^{n^2}/\mathrm{poly}(n)$ infinitely often. Shared recursive substructure in this canonical form cannot reach $2^{O(n)}$.

*Computed:* canonical shared size $Q$ is $\Theta(\log T)$ for linear rule 90 ($Q=16K-33$ exactly); grows like $(\text{area})^{0.7..0.87}$ for rule 30; saturates for rule 110 with a small seed.

**Lemma 6B.4 (size stability).** Over $2n^3$ squaring levels, the geometric-mean growth per level must be $1+O(1/n^2)$.

**Lemma 6B.5 (jump maps).** Jump-map composition needs $\forall$ over configurations. It is admissible only for space $2^{O(n)}$.

**Two choices of $D$, computed end to end.**
- *Search-structured $D$:* the representation succeeds ($|u|=n^3$, $\Sigma_2$). Hardness is not given by the hierarchy, and it alone already implies P $\neq$ NP. The route adds nothing.
- *Universal $D_U$:* hardness is given. The representation is equivalent to $\mathrm{DTIME}(2^{n^2})\subseteq\Sigma_3\mathrm{E}$, which forces $\mathrm{DTIME}(2^{n^2})\subseteq\mathrm{DSPACE}(2^{O(n)})$ (far beyond Hopcroft–Paul–Valiant). OPEN.

**Obligation OBL-156 (smallest remaining).**
- Some hierarchy-hard $D$ has, for every $x$, a single-valued nondeterministic representation of $\mathrm{Tab}_x$ of size $2^{O(n)}=2^{O(N^{1/3})}$ ($N$ = address length).
- The representation must be of a type not covered by Thm 6B.3.
- Algebraic form OBL-156-alg: the low-degree extension of $\mathrm{Tab}_x$ has arithmetic circuits of size $2^{O(n)}$ over some $\mathbb{F}_p$.
- Status: OPEN. OBL-156 $\Rightarrow$ OBL-3C $\Rightarrow$ P $\neq$ NP.
- False relative to TQBF. The non-relativizing step must be the existence proof of the representation; every later step relativizes.

## 6C. Dependency-driven extension operator (T157)

*Status:* NOT independently reviewed. Derived by Claude (Opus 5.5). Full proofs: `theory/T157-dependency-driven-extension-operator-2026-11-30.md`.

**Definition 6C.1 (system and operator).**
- State $G_t=(V_t,E_t,\mathcal A_t,\mathcal D_t)$: objects, argument edges, semantics, dependencies.
- Basis $B$: Boolean gates, $\mathbb F_p$-gates for fixed primes, and the cell rule $\delta$.
- Operator $\mathcal E=\mathcal E_3\circ\mathcal E_2\circ\mathcal E_1$:
  - $\mathcal E_1$: dependency-driven definitions $z:=f(y)$, admitted by Adm;
  - $\mathcal E_2$: identification, syntactic or certified-semantic;
  - $\mathcal E_3$: elimination of unrequested objects.
- Adm$(G,z,f)=1$ iff $f\in B$, the arguments are present, the pair $(f,\text{args})$ is new, $z$ is dependency-required, and $z$ is fresh. Adm is uniform and decidable in $\tilde O(|G|)$.
- Factor, parity and counting definitions are instances of $\mathcal E_1$.
- Semantics is preserved (conservative extension; certified merges).

**Theorem 6C.2 (relation to Extended Frege; PROVED).**
- Definitions, syntactic identification and substitution are p-simulated by EF.
- Semantic identification is an EF step iff it carries an EF proof. Otherwise it is a coNP-type algorithmic check.
- As a *representation*, every $G_t$ is a circuit over $B$. For fixed $p$ this is a Boolean circuit up to poly$(\log p)$ (Lemma 6C.3); unbounded integers violate $T_W$.
- No representational power beyond circuits is claimed.

**Growth law.**
- $S_T=S_0\prod(1+\varepsilon_i)$ telescopes. A concentration lemma bounds the number of steps with $\varepsilon_i\ge\delta$ by $(cn+L_-)/\log(1+\delta)$.
- *Theorem 6C.4 (PROVED):* for a uniform deterministic $\mathcal E$, cumulative work $W$ plus access time is $\ge 2^{n^2}/\mathrm{poly}$ infinitely often. So $C_4\ge\tau_2$ is forced, while retained size $S\le\tau_1^{O(1)}$ is *not* excluded.
- *Theorem 6C.5 (PROVED):* online development with $S_t\le2^{O(n)}$ is a $2^{O(n)}$-memory streaming algorithm with random access to the past.

**Theorem 6C.6 (global consistency for graph representations; PROVED).**
- With $u$ a DAG over address bits and $W$ = evaluation trace, $W$ is syntactically single-valued.
- Lemma 6B.1(a) then gives soundness for every $u$, with $|j|=O(n^3)$ and $T_R=2^{O(n)}$.

**Semantic identification.**
- *Lemma 6C.7:* interleaved-order OBDD nodes are the distinct aligned space-time blocks.
- *Computed (exact):* $S=6.5N-18$ for rule 90; about $(2^N)^{0.77}$ for rule 30; about $(2^N)^{0.4}$ for rule 110.
- *Prop. 6C.8:* linear (automatic) tableaux have $O(wN)$ size via Lucas' theorem and are uniformly accessible, hence never hierarchy-hard.
- *Lemma 6C.9:* size $\ge R/S'$ (non-repetition). The machine must use space $\approx$ time; a write-once normalisation achieves this.
- *Lemma 6C.10:* construction from 1D contexts costs $\tilde O(Q_{1D})\ge S$. The gap $S\ll Q_{1D}$ is not excluded by Thm 6B.3.

**Proposition P157 (OPEN; the smallest remaining statement).**
- Some $D\in\mathrm{DTIME}(2^{n^3})\setminus\mathrm{DTIME}(2^{n^2})$ has, for every $x$, a Boolean circuit of size $2^{O(n)}$ for $(t,p)\mapsto\mathrm{Tab}_x(t,p)$.
- Chain: P157 $\Rightarrow$ OBL-156 $\Rightarrow$ OBL-3C $\Rightarrow$ P $\neq$ NP.
- Variant P157-Q (OBDD/quadtree form): OPEN.
- Failing lines:
  - syntactic sharing: Thm 6B.3;
  - semantic sharing for $D_U$: no bound derived;
  - cross-characteristic: Lemma 6C.3;
  - LDE: OBL-156-alg.
- $\mathcal E$ relativizes, so the non-relativizing mechanism is not a property of $\mathcal E$.

## 6D. Residual-function law for tableau OBDDs (T158)

*Status:* NOT independently reviewed. Derived by Claude (Opus 5.5). Full proofs: `theory/T158-residual-function-law-2026-11-30.md`. Check: `theory/T158/triple_memo.py`.

**Proposition 6D.1 (Rule 90, Lucas; PROVED).**
- (a) For $f(t,k)=\bigwedge_i(\neg k_i\vee t_i)$ in interleaved order, the reduced OBDD has exactly $2m$ inner nodes.
- (b) In the address $(t,x)$ with $x=2k-t$, the carry and parity states give $O(1)$ nodes per level.
- (c) For a seed of width $w$, every level with $2^j\ge w$ has at most $c_0^2$ residuals, so $S=O_w(m)$.

**Lemma 6D.2 (triple determination).** An aligned $2^b\times2^b$ block is a function of the aligned triple $(L,C,R)$ at its base. Hence $K_b\le N3_b\le(K_b+1)^3$.

**Theorem 6D.3 (Hashlife law; PROVED).**
- Statement: for every $x$, a memoised light-cone recursion decides $x$ in time $\mathrm{poly}(n,m,\max_b K_b(x))$, without prior knowledge of $K_b$.
- Corollary: if $D\notin\mathrm{DTIME}(2^{n^2})$, then $\max_b K_b\ge 2^{\varepsilon n^2}$ infinitely often.
- So $S(Q)\le 2^{O(\sqrt[3]{\log Q})}$ is impossible.

**Corollary 6D.4 (orders).**
- *Interleaved (quadtree) order:* $\max_i K_i\ge 2^{\varepsilon n^2}$, so **P157-Q is REFUTED**.
- *$t$-first order:* the number of distinct rows equals running time $+1$, so this form is REFUTED.
- *$p$-first order:* the $p$-levels are at most $s+2$ for $D\in$ ESPACE; the $t$-levels are OPEN.
- *Arbitrary/LSB orders and general circuits:* OPEN.

**Correction:** Lemma 6C.10's gap $S\ll Q_{1D}$ is closed for interleaved OBDDs, since the triple construction costs at most $m(S+1)^3$.

**Connection to OBL-155.**
- Every representation whose size bounds $K_b$ is self-constructing. It therefore yields $D\in$ E, which contradicts hierarchy-hardness unconditionally.
- OBL-155 survives only for representations exponentially smaller than the aligned-block count. That is the circuit form of P157 (OPEN), and it requires a non-relativizing property, since Thm 6D.3 relativizes.

## 6E. Shared algebraic generators and certified temporal access (T159)

*Status:* NOT independently reviewed. Derived by Claude (Opus 5.5). Full proofs: `theory/T159-shared-algebraic-generators-certified-access-2026-11-30.md`. Exact computation: `theory/T159/anf_degree.py`. Files are not committed to Git (repository `/root`, HEAD 544c9aa at time of writing). No Proofbook entries were written by the author; graph synchronisation goes through `pnp001-graph-sync.service`.

**Verified scope of Thm 6D.3.**
- All six owner checks pass:
  - memo keys are occurring triples;
  - hash-consed identification is exact and is charged as dictionary cost;
  - the initial row is built in $O(n+m)$;
  - the output is recovered by $m$ descents;
  - the exponent is uniform;
  - boundary and padding are handled.
- Bound: $T_A(x)\le C(n+m)^3(K(x)+1)^{10}$.
- *Correction:* the remark that Thm 6D.3 relativizes is withdrawn. It is a locality theorem.

**Theorem 6E.1 (accepting inputs; PROVED).**
- With $\varepsilon=1/20$, infinitely many **accepted** $x$ have $K(x)>2^{\varepsilon n^2}$.
- Proof: otherwise A, clocked at $2^{n^2/2+O(\log n)}$ and rejecting on timeout, decides $D$ in DTIME$(2^{n^2})$.
- Scope: aligned kernels only.

**Definition 6E.2 (temporal generator system).** $(\mathfrak B,\Phi,\Theta)$:
- generators $B_\ell$;
- reconstruction $\Phi$, which is linear, an arithmetic circuit, or a witnessed relation;
- parameter map $\Theta$, which is part of $u$ and charged in full.

**Theorem 6E.3 (generator equivalence; PROVED).**
- Deterministic generator systems are circuits, up to $O(S\log S)$.
- Witnessed single-valued systems are exactly the access of Lemma 6B.1.
- Hence OBL-155 $\Leftrightarrow$ a witnessed generator system of size and access $2^{O(n)}$ exists for each accepted $x$. No stronger obligation is substituted.

**Proposition 6E.4 (rank versus count; PROVED).**
- At the $t$-first cut, the count equals running time $+1$, while $\mathrm{rank}_F\le 1+|\Gamma|(s(x)+2)$. So dependency can beat identification exponentially.
- However, the coefficient vector $c(t)$ *is* the configuration at time $t$. A single-cut factorisation moves the whole computation into the coefficient matrix, so it gives no access gain.
- Only small rank at **all** interleaved cuts gives a gain, because a quadtree tensor train is a circuit of size $O(m r^2)$.

**Obligation P159-TT (OPEN).**
- Statement: some hierarchy-hard $D$ has quadtree TT-ranks $\le 2^{O(n)}$ on accepted inputs.
- It is not refuted by Thm 6E.1, since $K\le q^{r}$ forces only $r\ge\varepsilon n^2/\log q$.
- Chain: P159-TT $\Rightarrow$ P157 $\Rightarrow$ OBL-155.

**Proposition 6E.5 (exact obstruction to a rank-Hashlife).**
- The light-cone map is nonlinear on one-hot coordinates, so the span at level $b+1$ is not a function of the span at level $b$.
- Exact ANF of the $k$-step centre cell: rule 30 has degree $2k-1$ for $k\le10$ ($324{,}572$ monomials at $k=10$); rule 110 has degree $18$ at $k=10$.
- Polynomial generators of the input therefore do not compress time.
- Linear rules propagate spans; this is the automatic case.

**Theorem 6E.6 (constructive collapse; PROVED).**
- If every round of a deterministic extension operator costs polynomially in its retained size, and the retained size stays $\le 2^{O(n)}$, then $D\in$ E.
- So a compact route for hierarchy-hard $D$ must contain a super-polynomial search or certification rule. Such a rule collapses under P = NP, which is consistent with the closing contradiction.

**Theorem 6E.7 (certified access; PROVED form).**
- For a witnessed generator system, $W$ is made single-valued inside the existing $\forall$ block, so the form stays $\Sigma_3$.
- Soundness holds for every $u$: consistency is forced by $u$, never by $v$.
- Completeness is exactly OBL-155 (OPEN).

**Non-relativizing location.**
- Oracle answer cells break finite-radius locality, which is the step that fails relative to TQBF.
- The missing theorem must combine locality with a concrete algebraic property $X$ of $F_D$ that yields all-cuts rank $\le 2^{O(n)}$ without bounded-degree closure.
- No such $X$ is established.

## 6F. Temporal Exact-One certificates (T160)

*Status:* NOT independently reviewed. Derived by Claude (Opus 5.5). Full proofs: `theory/T160-temporal-exact-one-certificates-2026-11-30.md`. Not committed to Git.

**Recovered foundations (not new).**
- Gate algebra and unique extension: `formal/temporal/TEOSC.lean` (`G_eq_nor`, `and/or/xor_via_G`, `gadget_unique`). Lean, no axioms; T130 items 1–5.
- TEOSC affine normal form and fibre bounds: T130, known results, formalised.
- Complement wires: T101.
- D-018: register line 57, proved on paper and replicated (D-018b). It is **not** Lean-formalised: `formal/exactone/ExactOneEquiv.lean` proves only `four_forms`.
- T140 identity $\sum q_iP_{i-1}=1+P_m$ in $\mathbb F_2[y]$.
- T150/T151 (no new proof class).

**Definition 6F.0.** The temporal Exact-One system $E_x$:
- uniform gadget circuits per tableau cell;
- addresses of length $O(n^3)$;
- succinct row/column map in time poly$(m)$;
- defined by $x$ alone, not part of $u$.

**Theorem 6F.1 (LP exactness; PROVED).**
- One gadget with Boolean inputs has the single nonnegative solution $p_{11}=ab$, because $\max(0,a+b-1)\le c\le\min(a,b)$.
- By topological induction, $\{z\ge0: A_xz=b_x\}=\{z^*\}$.
- Hence each false cell value has a Farkas certificate. This holds only for deterministic gate systems with fixed inputs.

**Theorem 6F.2 (certified access, $\Sigma_2$; PROVED form).** A certificate is $w=(Y,S,\lambda)$: a circuit for $y$ and a prefix-sum circuit $S$. The verifier checks:
- $\forall$ column: $(A^\top y+\lambda e_X)_c\ge0$;
- $\forall$ prefix: $S(\pi)=S(\pi0)+S(\pi1)$, with leaves $b_rY(r)$;
- root: $S(\varepsilon)+\lambda(1-\sigma)<0$.

Properties:
- *Soundness* holds for every $w$ by LP duality and Thm 6F.1. No representation consistency is needed.
- *Single-valuedness* is automatic.
- Only the halt cell needs certification.

**Obligation OBL-160 (OPEN).**
- Statement: some hierarchy-hard $D$ has, for every accepted $x$, such certificates with circuits of size $2^{O(n)}$ and values of bit-length $2^{O(n)}$.
- Chain: OBL-160 $\Rightarrow D\in\Sigma_2\mathrm E\setminus\mathrm{DTIME}(2^{n^2})\Rightarrow$ OBL-3C $\Rightarrow$ P $\ne$ NP.

**Exact failing propositions (PROVED).**
- (6F.3) The canonical propagation certificate has path-count multipliers, of bit-length up to $2^{\Theta(n^3)}$. Compact certificates need cancellation; no law for it is known.
- (6F.4) $b^\top y=\sum_c g_cz^*_c-\lambda\sigma$: the exact sum is the computation, unless the certificate is tight or has compact prefix sums. Both are inside OBL-160.
- (6F.5) T140 transfer: the identity is succinct, but $P_m\equiv0$ in $R_d$ quantifies over assignments of length $\tau_3$. The ordinary-ring repair needs compact Boolean-axiom multipliers $B_j$, which is not known.
- (6F.6) Over $\mathbb F_2$ and $\mathbb F_3$ the linear gadget rows leave $p_{11}$ free. Exactness comes from nonnegativity, not from the characteristic.
- (6F.7) DAG-like proofs of $E_x$ have lines $X_{t,p}=\mathrm{Tab}_x(t,p)$. Compressing them is OBL-155.

**Non-relativizing step.** Thm 6F.1 uses bounded gadgets with nonnegative one-hot auxiliaries. Oracle answer bits admit no such gadget. Only certificate *existence* is proved; the size bound OBL-160 is open.

## 6G. Local forcing certificates (T161)

*Status:* NOT independently reviewed. The definition and soundness proof are the owner's (2026-11-30), verified by Claude (Opus 5.5); the consequences are Claude's. Full text: `theory/T161-local-forcing-certificates-2026-11-30.md`. Not committed to Git.

**Corrections to §6F (owner review).** The following are withdrawn as overstated:
- Prop 6F.3 ("compact certificates need cancellation");
- Prop 6F.4 ("the exact sum is the computation");
- Prop 6F.7 ("DAG proofs = OBL-155").

**Definition 6G.0.** A labelling $L:V(G_x)\to\{0,1,*\}$ is given by a circuit $C_L$. For each labelled gate, every completion of its $*$-predecessors must yield $L(g)$.

**Theorem 6G.1 (soundness; PROVED).** Every labelled gate carries its true value. The proof is by induction along the topological order fixed by $x$. No coefficients, multiplicities or sums are used.

**Theorem 6G.2 ($\Sigma_2$; PROVED).**
- Form: $x\in D\iff\exists C_L\,\forall g$ LocalForcing $\wedge\ L(\text{halt})=1$.
- Resources: $|C_L|\le2^{O(n)}$, $|g|=O(n^3)$, check time $2^{O(n)}$.
- **OBL-161** (OPEN): some hierarchy-hard $D$ has such $C_L$ for every accepted $x$. OBL-161 $\Rightarrow$ P $\neq$ NP.

**Theorem 6G.3 (sandwich; PROVED in outline).** $\mathrm{NE}[n^3/2]\subseteq$ LFC-class $\subseteq\Sigma_2\mathrm E$.
- Construction: an oblivious clocked enumerator. OR $=1$ is forced by the one accepting branch, so *partiality is nondeterminism*.

**Corollary 6G.4 (exact position; PROVED).**
- Chain: $\mathrm{NE}[n^3/2]\not\subseteq\mathrm{DTIME}(2^{n^2})\Rightarrow$ OBL-161 $\Rightarrow\Sigma_2\mathrm E\not\subseteq\mathrm{DTIME}(2^{n^2})$. Both ends are open and imply P $\ne$ NP.
- Hardness is provable only for deterministic diagonal $D$ (no OR-shortcut).
- Compactness is provable only for existential $D$ (hardness open).
- The nondeterministic hierarchy fails: its witnesses have length $2^{n^3}$, and $\mathrm{NE}\subseteq\mathrm{NTIME}(2^{n^2})$.

**Relations.**
- P157 $\Rightarrow$ OBL-161.
- OBL-155 $\Rightarrow$ the witnessed variant of OBL-161.
- No implication between OBL-160 and OBL-161 is proved.
- The LFC format relativizes, so OBL-161 needs a non-relativizing property of $D$.

## 6H. Relational forcing certificates (T162)

*Status:* NOT independently reviewed. The relational rule, the XOR example and the $\exists\forall$ idea are the owner's (2026-11-30); their verification, semantics and class consequences are by Claude (Opus 5.5). Full text: `theory/T162-relational-forcing-certificates-2026-11-30.md`. Not committed to Git.

**Correction to §6G.** The claim that diagonal $D$ admit "no OR-shortcut" is withdrawn as unproved.

**Theorem 6H.1 (soundness and $\Sigma_2$; PROVED).**
- Lines are bounded-width relations derived from ranked premises and local gate equations.
- Soundness follows by induction on rank.
- Form: $x\in D\iff\exists C_R\,\forall\ell$ Check.
- Unbounded-support $\mathbb F_2$-linear relations (the Res$(\oplus)$ case) remain $\Sigma_2$.
- **OBL-162** (OPEN) implies P $\neq$ NP.

**Proposition 6H.2 (strict local gain; PROVED).**
- For XOR$(c,c)$ built from the Exact-One gadget $G$, local forcing certificates must certify $c$.
- Three relational lines give $z=0$ without $c$.

**Theorem 6H.3 (semantics; PROVED).**
- A valid relational certificate proves that halt is constant over every assignment that satisfies the used gate equations and the labels, with all other gates free.
- Only cancelling dependencies can be eliminated. Genuine semantic dependencies must be carried.
- Affine elimination is the linear case. The irreducible content is the multiplicative skeleton of halt's semantic dependency.

**Theorem 6H.4 ($\Sigma_2\mathrm E[n^3/3]\subseteq$ LFC; PROVED in outline).**
- Construction: an oblivious clocked double loop.
- All $V(x,y^*,z)$ runs are labelled by one circuit of size $2^{O(n)}$ that simulates $V$.
- A third quantifier fails at the Skolem labelling.

**Theorem 6H.5 (format independence; PROVED).**
- Every circuit-certificate format with $\forall$-local checks and unconditional soundness lies in $\Sigma_2\mathrm E$. Hence
$$\Sigma_2\mathrm E[n^3/3]\not\subseteq\mathrm{DTIME}(2^{n^2})\Rightarrow\text{OBL-161}\Rightarrow\text{OBL-162}\Rightarrow\Sigma_2\mathrm E\not\subseteq\mathrm{DTIME}(2^{n^2}).$$
- Both ends are open and imply P $\neq$ NP.
- More expressive certificates move the obligation only within this sandwich. They supply the certificate, not the lower bound.

## 6I. The concrete diagonal machine under witnessed relational certificates (T163)

*Status:* NOT independently reviewed. Derived by Claude (Opus 5.5) on owner order. Full text: `theory/T163-diagonal-machine-relational-certificates-2026-11-30.md`. Not committed to Git.

**Owner corrections accepted.**
- The Skolem obstruction of Thm 6H.4 belongs to the deterministic format only. It is not a limit of the target $\exists u\forall j\exists v$.
- *Witnessed relational certificates* (WRFC): single-valuedness is checked in the $\forall$ block, whose length grows to $2^{O(n)}$. The form is $\Sigma_3$, and padding still closes the contradiction. PROVED form.

**Definition 6I.0.** The sparse diagonaliser $D_{sp}$:
- on $\langle i,1^k\rangle$ it runs $M_i$ for $2^{n^2}n$ steps on an oblivious clocked universal machine and accepts iff $M_i$ did not accept;
- $D_{sp}\notin\mathrm{DTIME}(2^{n^2})$ (standard).

**Lemma 6I.1 (overhead elimination; PROVED).**
- Input, code, clock, control and sweep gates have local forcing labels given by circuits of size poly$(n)$.
- Every WRFC for $D_{sp}$ restricts to a WRFC for "$M_i$ does not accept". $D_{sp}$ adds no algebraic structure beyond universality.

**Theorem 6I.2 (universality reduction; PROVED).**
- Compact WRFCs for $D_{sp}$ imply that tally-$\mathrm{DTIME}(2^{k^2/2})\subseteq\Sigma_3\mathrm{TIME}(2^{O(k)})$.
- In binary form: $\mathrm{DTIME}(2^{4^\ell/2})\subseteq\Sigma_3\mathrm{TIME}(2^{O(2^\ell)})$.

**Corollary 6I.3 (PROVED).**
- (i) The diagonal route needs a speedup of deterministic time $t$ to $\Sigma_3$ time $2^{O(\sqrt{\log t})}$.
- (ii) It also needs tally time $2^{k^2/2}$ to fit in space $2^{O(k)}$; this refines §6B.
- (iii) This conclusion implies P $\ne$ NP by itself, via the tally time hierarchy. The whole burden lies in the existence hypothesis.
- (iv) The checkpoint construction achieves only $\tau_2^{1/(2j)}$ times the required bound at depth $\Sigma_{2j}$. This root of the second clock is the exact missing factor.
- (v) The reduction relativizes. Its conclusion fails relative to TQBF. Since $D_{sp}$ contributes nothing beyond universality, the non-relativizing property must hold for arbitrary deterministic tableaux.

**Elimination on the residual (PROVED).**
- For universal $M_i$, including running-parity machines, no dependency cancels (Thm 6H.3).
- Affine elimination leaves the AND skeleton.
- Relations act only on step-local blocks.
- A coupling law across distant steps is not excluded; its existence is OPEN.

**OBL-163 (OPEN):** compact WRFCs exist for $D_{sp}$. This is the diagonal form of OBL-155.

## 6J. Event representation with last-access links (T164)

*Status:* The derivation in this section is the owner's own (2026-11-30): the diagonal language with budget $2^{2n^2}$, $U=HA$, the $\mathbb F_2$ elimination of tape variables, last-access links, and the binary-counter check. Claude (Opus 5.5) verified it on paper and derived the consequences. NOT independently reviewed. Full text: `theory/T164-event-representation-last-access-2026-11-30.md`. The event/last-access device itself is classical, from quasi-linear Cook–Levin reductions (cited from memory).

**Verification.** The following were checked on paper and are correct:
- $\sum U=1$;
- the $\mathbb F_2$ tape recursion and its closed form;
- the last-access formula and its consistency checks;
- $s(v)=4v-2\,\mathrm{popcount}(v)$ (Legendre).

$T(r)$ and $N_j$ depend on the owner's machine convention and were not re-derived.

**Proposition 6J.1 ($\Sigma_2$ form; PROVED).** Compact event and link circuits give $\exists(E,\Lambda)\,\forall(t,s)$ with check time $2^{O(n)}$.

**Proposition 6J.2 (equivalence; PROVED).**
- Event compactness is equivalent to OBL-155, up to poly factors and one quantifier.
- Explicit size drops from $T^2$ to $T$, but the compactness question is unchanged.

**Proposition 6J.3 (transfer; PROVED).** By universality, compact events for the diagonal $D$ imply tally-$\mathrm{DTIME}(2^{k^2})\subseteq\Sigma_2\mathrm{TIME}(2^{O(k)})$. That conclusion implies P $\neq$ NP by itself.

**Theorem 6J.4 (no uniform derivation; PROVED).**
- No procedure running in time $2^{\varepsilon n^2}$ outputs compact event circuits for $D$. Evaluating the circuit at $t=T$ would decide $D$.
- The counter's closed forms belong to the structured regime. For $D$, existence can only be non-constructive; this is the fourth clock in event form.

## 6K. Interval interface algebra and the interface-count law (T165)

*Status:* The interface algebra in this section is the owner's own derivation (2026-11-30): interval interfaces $(h^\pm_I, P_I, R_I, W_I)$, exact composition, the $\mathbb F_2$ form, associativity and the closed parity evolution. Verification and Theorem 6K.1 are by Claude (Opus 5.5). Not independently reviewed.

**Interfaces.** For $I=[a,b)$ let $P_I$ be the visited positions, $R_I$ the first-read symbols and $W_I$ the last-written symbols on $P_I$. Composition $I\circ J$ is admissible iff $h^+_I=h^-_J$ and $W_I=R_J$ on $P_I\cap P_J$. Over $\mathbb F_2$ with visit indicators $v$:
$v_{IJ}=v_I+v_J+v_Iv_J$, $R_{IJ}=R_I+(1+v_I)R_J$, $W_{IJ}=W_J+(1+v_J)W_I$, with compatibility $v_Iv_J(W_I+R_J)=0$. The operation is associative; interfaces with a zero element form a monoid. (Verified; prior art: crossing-sequence/transfer-function view, Hashlife.)

**Correction to §6I.** The claim that a certificate must carry the halt bit's dependency on every step is withdrawn: dependencies must be covered, not represented step by step (the closed parity evolution $a_t=a_0+(t \bmod 2)$ is a counterexample). The factor $\tau_2^{1/(2j)}$ is the cost of the checkpoint construction, not a lower bound.

**Theorem 6K.1 (memoised interface evaluation; proved).** With $K_k(x)$ the number of distinct occurring translation-normalised level-$k$ interfaces and $s_k(x)\le\min(2^k+1,\text{space})$ their maximal footprint, $\mathrm{Time}(x)\le \mathrm{poly}(n,m)\sum_k(2K_{k+1}(x)+1)s_k(x)$ (one trie per level keyed by start state and first-read symbols; misses $\le K_k$).

**Corollary 6K.2 (proved).** If $D\notin\mathrm{DTIME}(2^{n^2})$, then for some $\varepsilon>0$ and infinitely many $n$ some accepted $x$ has $\sum_k K_k(x)s_k(x)\ge 2^{\varepsilon n^2}$. Compression of the interface tree by identification of equal interfaces is therefore impossible for hierarchy-hard $D$.

**Position.** Interfaces are the jump maps $\Delta^{2^k}$ restricted to the actual run. Algebraically closed jump families (the parity regime) give $D\in\mathrm E$; equal-interface sharing is excluded by Cor. 6K.2; the remaining regime, shared generators for distinct interfaces, is OBL-155 in interface coordinates (Thm 159.3) and cannot be produced in time $2^{\varepsilon n^2}$ (as Thm 164.4). **OBL-165: OPEN.** P ≠ NP is not claimed.

## 6L. Memory conditions without last-access functions and the sweep reduction (T166)

*Status:* Contiguous footprints, the dyadic descent and memory conditions A/B are the owner's derivation (2026-11-30); verification and Proposition 6L.1 by Claude (Opus 5.5). Not independently reviewed.

For one-tape machines $P_I=[l_I,r_I]$ with $l_{I\circ J}=\min$, $r_{I\circ J}=\max$. $W_I,R_I$ are recovered by dyadic descent on block bounds, so interfaces are equivalent to the event data of §6J. The memory conditions (A) $a_t\ne A_0(p_t)\Rightarrow\exists s<t\,p_s=p_t$ and (B) $s<t\wedge p_s=p_t\wedge w_s\ne a_t\Rightarrow\exists r\in(s,t)\,p_r=p_t$ force the true run by joint induction on $t$; the certificate $\exists C\,\forall(t,s)\,\exists(r,s')$ is $\Sigma_3$ with $O(n^3)$-bit inner blocks. (A lookup lemma, 165.3, confirms Thm 6K.1 without partial-key search.)

**Proposition 6L.1 (proved in outline).** A sweep implementation of the diagonaliser (triangle-wave head over $S=2^{n^2}\mathrm{poly}(n)$ cells, $\mathrm{poly}(n)$ sweeps per simulated step, time $\le 2^{n^3}$) has $p_t$, $\ell(t)$, $l_I$, $r_I$ given by uniform $\mathrm{poly}(n)$-size arithmetic formulas. The only non-uniform object is the temporal string $\sigma_x(t)=(q_t,a_t)$, and $x\in D\iff\exists\sigma\,\forall t$ (local check) is $\Sigma_2$. Hence OBL-155/163/165 reduce exactly to $\mathrm{CC}(\sigma_x)\le 2^{O(n)}$, which by universality is a statement about all deterministic $2^{k^2}$-time computations in sweep normal form. OPEN; P ≠ NP is not claimed.

## 6M. Temporal integration and the NE form of the tensor-train route (T167)

*Status:* The time-address basis $B_j(t)=\prod_{j_i=1}t_i\equiv\binom tj \bmod 2$, the summation operator with $\mathcal S B_j=B_{j+1}$, $B_iB_j=B_{i\vee j}$, the tensor-train integration rule (rank $\le 2r$) and the $\mathbb F_2$ memory formula are the owner's derivation (2026-11-30). Verification, Lemma 6M.1 and Theorem 6M.2 are by Claude (Opus 5.5). Not independently reviewed.

The TT rank of $\sigma_x$ at a cut is the $\mathbb F_2$-dimension of the span of its block event functions, i.e. shared linear generators (regime (c) of §6K). Counting (Cor. 6K.2) does not exclude low rank.

**Lemma 6M.1 (proved; constructions checked).** In sweep normal form with $S=2^d$, the tape-equality kernel is equality or complement of the low $d+1$ time bits. Shift $t\mapsto t+1$, the memory sums, and constant-degree transition polynomials map TT rank $r$ to $\mathrm{poly}(r)$.

**Theorem 6M.2 (proved).** If every accepted $x$ has an event string $\sigma_x$ of TT rank $\le R$, then $D\in\mathrm{NTIME}(\mathrm{poly}(R,n))$. To decide, guess the TT, build the consistency TT, and zero-test it deterministically. With $R=2^{O(n)}$ this gives $D\in\mathrm{NE}\setminus\mathrm{DTIME}(2^{n^2})$, hence $\mathrm{NE}\neq\mathrm E$ and P ≠ NP.

The route therefore requires a hierarchy-hard deterministic language inside NE (the lower end of the §6F–6G sandwich). TT-rank lower bounds hold for other languages via the nondeterministic time hierarchy. **OBL-167: OPEN.** P ≠ NP is not claimed.

## 6N. The joint event tensor and Hashlife linearisation (T168)

*Status:* The joint event tensor $E_{q,a}(t,p)$, the memory law $A_b=A_{0,b}+\mathcal S_tV_b$, the head equation, $E=H\cdot A$, uniqueness, the symbolic zero test and the halting-signal argument are the owner's derivation (2026-11-30). Verification and the placement relative to §6B (Hashlife law) are by Claude (Opus 5.5). Not independently reviewed.

**Theorem 6N.1 (proved).** If every accepted run of a $2^{n^3}$-time one-tape machine for $D$ has a joint event tensor of interleaved TT rank $\le R$, then $D\in\mathrm{NTIME}(\mathrm{poly}(R,n))$. No sweep normal form is needed. Hence rank $2^{O(n)}$ for a hierarchy-hard $D$ implies $\mathrm{NE}\neq\mathrm E$ and P ≠ NP.

**Placement (proved).** At level $b$, $\log_2 K^E_b\le\mathrm{rank}_b\le K_b$, where $K_b$ counts distinct aligned space-time blocks. The Hashlife law forces $K_b\ge 2^{\varepsilon n^2}$ but leaves rank $2^{O(n)}$ open. TT rank is the $\mathbb F_2$-linear relaxation of block identification. The Hashlife recursion does not linearise (rank$^{c^m}$), so small rank cannot be self-constructed (Thm 164.4). **OBL-168: OPEN.** P ≠ NP is not claimed.

## 6O. Order-independent TT lower bound, universality, and the circuit content of the diagonal route (T169)

*Status:* The hypercube function $F_G=\prod_{\{i,j\}\in E(Q_h)}(1+x_ix_j)$ with $N=2^h=\Theta(n^2)$ and its lower bound $r_{\mathrm{TT}}\ge 2^{\Omega(N/\log^2N)}$ for every variable order (induced matching, $[[1,1],[1,0]]^{\otimes k}$) are the owner's derivation (2026-11-30). The universality transfer and Theorem 6O.1 are by Claude (Opus 5.5). Not independently reviewed. Clock convention: representation and verification within $\tau_1^{O(1)}$, computation within $\tau_3$.

**Refutation (proved).** A simulated machine writes the table of $F_G$ (pre-composed with the simulation layout) and rejects. The universal diagonaliser then accepts, and its joint event tensor has rank $\ge 2^{\Omega(n^2/\log^2 n)}$ for every bit order. OBL-167/168 are refuted for every universal diagonaliser with an efficient layout.

**Theorem 6O.1 (proved).** By the same transfer, with sweep readout, $\mathrm{CC}(\sigma_x)\le 2^{O(n)}$ for the sweep diagonaliser implies $\mathrm E\subseteq$ i.o.-$\mathrm{SIZE}(2^{O(\sqrt N)})$. The universal diagonal route therefore requires sub-exponential circuits for E, contrary to the standard hardness hypothesis used in derandomisation. This is not a refutation, but the route's remaining content is exactly a circuit upper bound for E. P ≠ NP is not claimed.

## 6P. Product-compatible observation quotients (T170)

*Status:* The identification $E_{q,a}=B_{(q,a)}$, $B_b=A_b+\sum_qE_{q,b}$ (hence OBL-168 $\Leftrightarrow$ P159-TT) and the compatibility condition $\mu(K,V)+\mu(V,K)\subseteq K$ are the owner's (2026-11-30). Theorem 6P.1 is by Claude (Opus 5.5). Not independently reviewed. §6N's rank/count placement restates §6A (T159).

**Theorem 6P.1 (proved).** For a unital subalgebra $V\subseteq\mathbb F_2^X$ under the pointwise product, a linear quotient is product-compatible iff it is a restriction to a set of atoms of $V$. Equivalently, it is a partition of $X$ together with forgetting some blocks, and $\dim Q$ is a number of classes. Exact observation quotients (T76) therefore reduce to counting (Hashlife law, interface-count law), to partiality (LFC), or to a certified quotient map (OBL-155). Quotients compatible with the time shift that preserve $[t\ge h]$ need $\ge h+1$ classes. The two-class acceptance quotient always exists, and its evaluation is the decision problem itself.

Via §6O, P159-TT is refuted over every field for universal diagonalisers with efficient layouts. P ≠ NP is not claimed.

## 6Q. Trace versus acceptance (T171)

*Status:* The almost-everywhere strengthening and the distinction between hardness of the computation and hardness of its acceptance proof are the owner's (2026-11-30). Theorem 6Q.2 and the layout correction are by Claude (Opus 5.5). Not independently reviewed.

**Theorem 6Q.1 (owner; verified).** If the sweep diagonaliser's event strings have circuits of size $2^{O(n)}$, then $\mathrm E\subseteq\mathrm{SIZE}(2^{O(\sqrt N)})$ for all large $N$. This contradicts even infinitely-often exponential circuit hardness of E.

*Correction to §6O.* The order-free TT refutation holds for power-of-two block layouts, which the diagonaliser may use. For general efficient layouts only the circuit statement is layout-free.

**Theorem 6Q.2 (proved).** For the binary-input diagonaliser $D_U$, compact sound acceptance certificates in any $\Sigma_k$ format exist iff, up to constants in the exponent, $\mathrm{DTIME}(2^{n^2}\cdot n)\subseteq\Sigma_k\mathrm E$. Partial certificates need not represent the trace, so §6O does not apply to them. Universality acts on decisions, not traces, and the remaining statement conflicts with no standard hardness hypothesis. OPEN; P ≠ NP is not claimed.

## 6R. The single obligation OBL-Ω (owner focus, 2026-11-30)

The programme has one central open obligation. For the universal diagonaliser and every accepted $x$, it asks for $\exists u\,\forall j\,\exists v\,R(x,u,j,v)$, where:
- $u$ ($2^{O(n)}$ bits) describes a set of Exact-One statements with efficiently checkable membership and rank;
- $j$ ($O(n^3)$ bits) addresses a statement;
- $v$ supplies a derivation of $\varphi_j$ from members of lower rank.

Soundness follows by induction on rank. No single-valuedness check is needed, because statements are fixed by their addresses (owner scheme, verified). TT ranks, Hashlife, quotients and full event circuits (§6K–§6P) are alternative mechanisms, not further obligations.

*Corrections.* "Non-constructive" in §6J–§6Q means "not constructible in time below $2^{n^2}$". Constructions of $u$ in time $\tau_3$ are admissible. In Theorem 6Q.2 only the direction OBL-Ω $\Rightarrow \mathrm{DTIME}(2^{n^2/2})\subseteq\Sigma_3\mathrm{TIME}(2^{O(n)})$ is proved for the Exact-One format; it is a necessary consequence, not an added hypothesis. OBL-Ω: OPEN. P ≠ NP is not claimed.

## 6S. Backward algebraic refutation and its duality with forcing certificates (T172)

*Status:* The elimination of the TEOSC gadget to $ab+c$ (degree 3), the three-gate elimination identity, the deviation calculus $d_g=r_g+z_bd_a+\hat z_ad_b$ and the refutation $1=r_{\mathrm{reject}}+\sum_g\lambda_gr_g$ are the owner's derivation (2026-11-30). Verification and Proposition 6S.1 are by Claude (Opus 5.5). Not independently reviewed.

The weights $\lambda_g$ are reverse-mode adjoints (Baur–Strassen), so the refutation has size $O(G)$. True values are needed only on the support of $\lambda$. Placing a 0-valued input in the first slot of an AND gate removes the other branch from the support.

**Proposition 6S.1 (proved in outline).** Refutations of this form with locally checked supports are equivalent to LFC certificates (support = labelled set). Purely symbolic cancellations correspond to RFC. They therefore form a $\Sigma_2$ format inside OBL-Ω. Without local structure, verifying a succinct sum identity is a parity statement, outside the classes that collapse under P = NP. On the Universal Blow-Up Graph, which is implicit and of $O(n^3)$-bit addresses, the support is a set of universal-graph addresses. Self-completion may spend up to $\tau_3$ in construction, but its certified output must have size $2^{O(n)}$. OBL-Ω: OPEN. P ≠ NP is not claimed.

## 6T. Coefficient extraction over $\mathbb F_3$ (T173)

*Status:* The blow-up kernel $M^{\otimes k}$ (rank $2^k$), the filter $Q_G(\lambda)=\prod_i(z_{0,i}+(B\lambda)_i-2)^2$, $D(x)=\sum_\lambda z_oQ_G$ and $D(x)=(-1)^r[\lambda_1^2\cdots\lambda_r^2]\,\mathrm{red}(z_oQ_G)$ are the owner's (2026-11-30). Verified by Claude (Opus 5.5); not independently reviewed.

The identity is exact, by unique exact-one continuation and Chevalley–Warning summation. Certifying the coefficient reaches the three-clock contradiction only through a local $2^{O(n)}$ certificate, which is OBL-Ω. Certified instead as a sum identity, the check is a $\mathrm{Mod}_3$-counting or interactive statement. Neither class is known to collapse under P = NP, and sum-check would need evaluations of a product of $2^{\Theta(n^3)}$ factors. OBL-Ω: OPEN. P ≠ NP is not claimed.

## 6U. Local $\mathbb F_3$ elimination and the three faces of one certificate (T174)

*Status:* The local selector $W(a,b,c)=\chi(a)\chi(b)(1-(c-ab)^2)$, the elimination $\sum_c(1-(c-ab)^2)F(c)=F(ab)$ and the triangular contraction $D(x)=\sum_{\mathbf c}o(\mathbf c)\prod_g(1-(c_g-a_gb_g)^2)$ are the owner's (2026-11-30). Verification, Lemma 6U.1 and Proposition 6U.2 are by Claude (Opus 5.5). Not independently reviewed.

**Lemma 6U.1 (proved).** Gates whose outputs are not used outside a set $T$ contract to the factor 1. Under an AND gate forced to 0, the cone of the other input does so without evaluation.

**Proposition 6U.2 (proved in outline).** Forcing labels (§6F), backward adjoint refutations (§6S) and partial $\delta$-contractions are the same $\Sigma_2$ certificate. In each, values are needed exactly on a set $S$, and semantic merges give the relational extension. OBL-Ω asks for a $2^{O(n)}$ description of $S$ for the universal diagonaliser. OPEN; P ≠ NP is not claimed.

## 6V. The telescoping acceptance identity and the location of OBL-Ω (T175)

*Status:* The recursion $F_{g-1}=F_g|_{c_g=h_g}$, the factorisation $F_g-F_{g-1}=(c_g-h_g)L_g$ with $L_g=\beta_g+\gamma_g(c_g+h_g)$, the telescoping identity $o(\mathbf c)-D_U(x)=\sum_g(c_g-h_g)L_g$, the subgraph elimination criterion $\Delta_iH_T\equiv0$ and the ranked statement set $(S_u,\rho_u)$ are the owner's (2026-11-30). Verification (244200 exact checks over $\mathbb F_3$), Lemmas 6V.1–6V.2 and Remark 6V.3 are by Claude (Opus 5.5). Not independently reviewed.

**Lemma 6V.1 (proved).** On the honest trajectory $\mathbf c^*$ every local check is vacuous ($F_g(\mathbf c^*)=D_U(x)$ for all $g$). Off it, $F_g(\mathbf c)$ is the acceptance bit of the computation restarted from the planted configuration, which for a universal machine is the universal acceptance problem.

**Lemma 6V.2 (proved).** If the identity is checked only at points $\mathbf c\neq\mathbf c^*$ with locally supplied multipliers, a prover passes on rejected inputs: set $\lambda_g=(1-o)/(h_g-c_g)$ at the first deviating gate. A sound verifier must either use $\mathbf c^*$ on a support $S$ (the ranked statement set) or a global constraint on the multipliers (identity testing, interactive; §6T). The composition law $C_{s,t}=C_{s,m}+C_{m,t}$ is the checkpoint structure and adds no compression beyond it.

**Remark 6V.3 (proved).** All Möbius coefficients $q_A$, $A\neq\varnothing$, vanish iff $\Delta_iH_T\equiv0$ for each $i$ separately. Joint elimination has no stronger criterion; any gain lies in the description of the eliminable set.

**OBL-Ω (final form, OPEN).** For accepted $\langle i,y\rangle$ there is a ranked statement set $(S_u,\rho_u)$, with membership and rank decidable from $u$ in time $2^{O(n)}$ and every local Exact-One derivation witnessed in size $2^{O(n)}$. P ≠ NP is not claimed.

## 6W. Exact algebraic temporal aggregation (T176)

*Status:* The aggregation $\mathcal A=\prod_g(1-E_g^2)$, its space-time and interval forms, and the quantifier aggregation $\mathcal A(x,u)=\prod_j[1-\prod_v(1-R(x,u,j,v))]$ are the owner's (2026-11-30). Verification (exhaustive) and Remarks 6W.1–6W.2 are by Claude (Opus 5.5). Not independently reviewed.

Over $\mathbb F_3$, $1-E^2$ is the indicator of $E=0$. Hence $\mathcal A=1$ iff all $E_g=0$, and $\mathcal A(x,u)=1$ iff $\forall j\exists v\,R(x,u,j,v)$.

**Remark 6W.1 (proved).** $\exists u\,\mathcal A(x,u)=1$ is an exact arithmetisation of the $\Sigma_3$ form of OBL-Ω. Its direct evaluation costs $2^{|j|+|v|}T_R$, which is doubly exponential. It restates OBL-Ω; it does not reduce it.

**Remark 6W.2 (proved).** Cancellation-freeness does not give soundness off $\mathbf c^*$ (Lemma 6V.2). The space-time product over all gates is a full-trace check. Restricted to $S_u$, the open part is again the description of $S_u$. OBL-Ω remains OPEN; P ≠ NP is not claimed.

## 6X. Temporal closure, rank, and inductive invariants (T177)

*Status:* The closure operator $\mathcal C_x$, the least fixpoint $S_\infty(x)$, the stage rank $\rho_x(j)=1+\min_{P\vdash\varphi_j}\max_{p\in P}\rho_x(p)$, the decomposition $\rho=B_n\tau+\sigma$ and the sufficiency of non-minimal ranks are the owner's (2026-11-30). Two owner corrections to §6V are accepted: a verifier needs statements true at $\mathbf c^*$, which may be relational, not values; and a short uniform description is not a compact certificate. Proposition 6X.1 and Lemma 6X.2 are by Claude (Opus 5.5). Not independently reviewed.

**Proposition 6X.1 (proved).** If all derivations are time-compatible, the rank $B_n\tau(j)+\sigma(j)$ is read from the address in time $O(n^3)$. OBL-Ω then reduces to membership in $S_u$ plus local derivations.

**Lemma 6X.2 (proved).** Time-compatible certificates are exactly inductive invariants $(\Phi_t)$ of the universal computation: conjunctions of local address-fixed statements with $\Phi_0$ true at the start, closure under one step, and $\Phi_T\Rightarrow$ accept. OBL-Ω in this regime asks for a coarse, succinctly decidable invariant. It is OPEN; P ≠ NP is not claimed.

## 6Y. Temporal activation and rank normalisation (T178)

*Status:* The time-indexed membership $B_u(j,t)=[j\in S_u][\rho_u(j)\le t]$, the activation $A_u=B_u(\cdot,t)-B_u(\cdot,t-1)$, the local formula $V$, unconditional soundness by induction on $t$, and rank reconstruction by binary search are the owner's (2026-11-30). Verification (exhaustive over $\mathbb F_3$) and Remarks 6Y.1–6Y.2 are by Claude (Opus 5.5). Not independently reviewed.

**Remark 6Y.1 (proved).** $B_u$ and $(S_u,\rho_u)$ are polynomially equivalent at the first clock. This is a normalisation inside $\Sigma_3$, not a compression.

**Remark 6Y.2 (proved).** For time-compatible derivations, $\rho_u$ is read from the address (§6X). OBL-Ω is then exactly a $2^{O(n)}$-time membership function $S_u$, i.e. a coarse, succinct inductive invariant of the universal computation. Backward-in-time derivations are the only case in which the schedule carries extra information. OBL-Ω remains OPEN; P ≠ NP is not claimed.

## 6Z. Bidirectional invariants and boundary block checks (T179)

*Status:* The backward recursion $Q_t=U_t^{-1}(Q_{t+1})$, the coupling $P_m\subseteq Q_m$, the implication identity $\widehat q(1-q\circ U)\equiv0$ and the block check $\forall b\,E_H(b)=0$ are the owner's (2026-11-30). Verification and Propositions 6Z.1–6Z.3 are by Claude (Opus 5.5). Not independently reviewed.

**Proposition 6Z.1 (proved).** A forward over-approximation and a backward under-approximation joined at a seam form one forward inductive invariant (§6X). Backward construction adds no verification power for set-valued statements.

**Proposition 6Z.2 (proved).** Since the $\forall$ block may have length $2^{O(n)}$ after padding, the boundary enumeration $2^k$ moves into the $\forall$ block. The binding parameters are the internal cost of a block and the boundary bit length.

**Addendum 6Z (owner, verified).** Under the $\forall$ quantifier, case-wise derivations per boundary assignment $b$ are sound by induction on rank: the true assignment $b^*$ is covered, and the verifier never learns it. The selectors $\Delta_b$ partition exactly the Boolean cube. The boundary $\partial H_j$ must be fixed by $(x,u,j)$ before $b$ is chosen. Case splitting adds format flexibility but no verification power beyond block checks (Remark 179.4).

**Proposition 6Z.3 (proved).** For time slabs of length $\tau_1$, boundaries are configurations. The required space bound is already a necessary consequence of OBL-Ω (§6I). OBL-Ω becomes: coarse cut predicates with $2^{O(n)}$-time membership that form an inductive invariant. It is OPEN; P ≠ NP is not claimed.

## 6AA. Exact semantic cut reduction (T180)

*Status:* The projected cut predicate $\widehat P_t(a)=\exists b\,P_t(a,b)$, the safety criterion $\pi_S(P_t)\cap\pi_S(B_t)=\varnothing$, its characterisation by transversals of the difference hypergraph $\mathcal H_t$, and the $\mathbb F_3$ selector $J_s$ are the owner's (2026-11-30). The 52488 exhaustive checks were reproduced. Two owner corrections to §6Z are accepted: the space bound concerns the language, not the concrete diagonaliser, and "deciding $\{z^*_t\}$ costs $t$ steps" is an upper bound only. Remarks 6AA.1–6AA.2 are by Claude (Opus 5.5). Not independently reviewed.

**Remark 6AA.1 (proved).** The verifier checks inductiveness of the coarse predicate $\widehat P_t$ directly. Projection safety is a construction-time guarantee and never requires evaluating the fine predicate.

**Addendum 6AA (owner, verified).** Witnessed cut predicates $I_t(z)=\exists w\,A_t(z,w)$ with the certificate $\exists(u,w_0)\,\forall(t,z,w)\,\exists w'$ stay in $\Sigma_3$ and are sound by induction. Only $A_t$ must be cheap. The owner's exhaustive enumeration (524288 systems, 52272 valid certificates, 0 false accepts) was reproduced exactly. Witnessing removes the cost of the projection, not that of the fine predicate. Checkpoint certificates are an instance, so the known construction is subsumed but not improved (Remarks 180.4–180.5).

**Remark 6AA.2 (proved).** Coordinate projections of the exact invariant are trace values on supports $S_t$. This is the support of §6U, now with the exact optimality criterion that $S_t$ be a minimum transversal of $\mathcal H_t$. OBL-Ω in this regime asks for a $2^{O(n)}$-time evaluation of $(t,i\in S_t)\mapsto z^*_t(i)$. Relational coarsenings are not covered. OBL-Ω is OPEN; P ≠ NP is not claimed.

## 6AB. Relational (affine) cut reduction (T181)

*Status:* The affine cut predicates $[A_tz=b_t]$, the kernel safety criterion, the degree-2 coefficient test with $1+s+\binom s2$ evaluations, the polar-form basis criterion and the extension rule are the owner's (2026-11-30). The 16384 exhaustive checks were reproduced. Lemma 6AB.1 and Proposition 6AB.2 are by Claude (Opus 5.5). Not independently reviewed.

**Lemma 6AB.1 (proved).** On an affine space, the product of two affine inputs $\alpha_0+L_1$ and $\beta_0+L_2$ is affine iff $L_1=0$, $L_2=0$, or $L_1=L_2$.

**Proposition 6AB.2 (proved).** Affine invariants pass an AND gate only by forcing, tying or cancellation of quadratic parts. They are therefore the closure of the existing Exact-One mechanisms, not a new representation class. With the deterministic coefficient test the certificate takes the $\Sigma_2$ form $\exists u\,\forall t\,R$. The right-hand sides $b_t=A_tz^*_t$ are linear sketches of the trace. OBL-Ω in this regime asks for $2^{O(n)}$-time access to $t\mapsto(A_t,b_t)$ along such a chain. It is OPEN; P ≠ NP is not claimed.

**Addendum 6AB (owner, verified).** For a step with one AND gate, the preimage of an affine invariant is the union of at most six affine components given by the cases $a$, $b$ or $a+b$ constant. Every affine subspace of the preimage lies in one of them; the owner's 417792 checks were reproduced. Valid affine chains therefore normalise to a choice word $\kappa\in\{0,\dots,6\}^T$. Its nonzero entries are forcing or tying facts of the trace at the relevant multiplicative gates: the affine form of the support of §6U. In this regime OBL-Ω requires a succinct $\kappa$ together with a $2^{O(n)}$-time evaluation of the backward linear recursion $t\mapsto(A_t,c_t)$. It is OPEN.

## 6AC. Inductive invariants parametrise the acceptance certificate (T182)

*Status:* Claude (Opus 5.5), on the owner's instruction to return to the acceptance certificate $1-o=\sum_g(h_g-c_g)\lambda_g$ and its space $\mathcal Z(x)=\mathbf L+\operatorname{Syz}$ (§6V; sign corrected in §6AD). Not independently reviewed.

**Theorem 6AC.1 (proved).** Let $(\chi_t)$ be an inductive invariant of a layered circuit: $\chi_0(x)=1$, $\chi_t(z)=1\Rightarrow\chi_{t+1}(U_t z)=1$ for all $z$, and $\chi_T\Rightarrow o$. Put $\Pi_t=\prod_{s\le t}\chi_s(z_s)$ and $\lambda^\chi_g=(1-o)\,\Pi_t\,D_g\chi_{t+1}$, where $D_g$ is the coordinate finite difference at gate $g$. Then $1-o=\sum_g(h_g-c_g)\lambda^\chi_g$ on the whole Boolean cube, so $\lambda^\chi\in\mathcal Z(x)$. (Checked on 166144 assignments with no failure.)

**Consequences (proved).** The trace invariant and the exact backward invariant give the two extreme certificates (§6U, §6V). Every invariant of §6X–§6AB gives a point of $\mathcal Z(x)$. The identity is never expanded: its validity follows from the local invariant checks, which are exactly the global constraint required by Lemma 6V.2. OBL-Ω asks for a point $\lambda^\chi$ with $\chi$ checkable in $2^{O(n)}$. Whether $\operatorname{Syz}$ contains compact certificates that do not arise from invariants is not examined. OBL-Ω is OPEN; P ≠ NP is not claimed.

## 6AD. The global acceptance certificate and the residual theorem (T183)

*Status:* The explicit representative $\lambda^*_g=(1-o)\,r_g\prod_{i<g}(1-r_i^2)$, with $r_g=h_g-c_g$, and the complete generators $\operatorname{Syz}(\mathbf r)=\langle r_ie_j-r_je_i,\ (1-r_i^2)e_i\rangle$ with a constructive proof are the owner's (2026-11-30). The sign correction ($\mathcal Z(x)=\mathbf L+\operatorname{Syz}$), Theorem 6AD.1, Corollaries 6AD.2–6AD.3 and the exact finite extraction are by Claude (Opus 5.5). Audited read-only by a Claude subagent (same model family; not independent verification); overclaims corrected.

**Theorem 6AD.1 (residual theorem, proved).** For every input $x$ and every $\boldsymbol\lambda\in\boldsymbol\lambda^*+\operatorname{Syz}$, $1-o-\sum_g r_g\lambda_g=(1-D(x))\,\delta_{\mathbf c^*}$. The residual vanishes off $\mathbf c^*$; its only possibly nonzero value is $1-D(x)$ at $\mathbf c^*$. Since $\mathbf r(\mathbf c^*)=0$, the value at $\mathbf c^*$ is $1-D$ for every $\boldsymbol\lambda$, so the theorem is elementary.

**Corollary 6AD.2 (proved, weak form).** Syzygy transformations do not change the residual, so the certified truth value does not depend on the representative. This does not imply equal verification cost across representatives. The known compactly checkable representatives are invariant-induced (§6AC); that only these can be compact is not proved. The owner's $\lambda^*$ is the trace extreme. The open statement is $\forall x\in D_U\ \exists\boldsymbol\lambda\in\mathcal Z(x)\ \exists u:\ \mathrm{CertCost}(u,\boldsymbol\lambda)\le 2^{Cn}$.

**Corollary 6AD.3.** Because the closing argument relativizes, a proof of OBL-Ω must be non-relativizing (proved, given T163). If the implication OBL-Ω ⇒ P ≠ NP holds relative to every Aaronson–Wigderson oracle pair, OBL-Ω also has no algebrizing proof (heuristic barrier; algebrization is not known to compose).

**Lemma 6AD.4 (sensitivity lower bound, proved).** Call gate $g$ sensitive for accepted $x$ if changing $c_g$ and recomputing later gates honestly makes the output $\ne1$. Then every $\boldsymbol\lambda\in\mathcal Z(x)$ has $\lambda_g\not\equiv0$ for every sensitive $g$: at that point only $r_g\ne0$, so $1-o=r_g\lambda_g\ne0$. Hence any explicitly listed representative has at least $s(x)$ nonzero multipliers. If $s(x)>2^{Cn}$ for $D_U$ (not determined), OBL-Ω requires an implicit, uniformly described representative. Exhaustive checks: owner sweep reproduced (630/180/17); all 22,680 four-gate circuits, no violation; equality fails in 42 redundancy cases.

**Lemma 6AD.5 (proved, given $D_U\notin\mathrm{DTIME}(2^{O(n)})$).** No computation-derived 3-colouring graph $G_x$ for $D_U$ has a tree decomposition with width $O(n)$ and $2^{O(n)}$ bags computable in time $2^{O(n)}$. Dynamic programming would decide $D_U$ in $2^{O(n)}$; independently, $N_B(w+1)\ge|V(G_x)|\ge2^{n^2}$.

**Lemma 6AD.6 (proved for standard wire-gadget reductions).** If each wire of $D_U$'s computation has a vertex whose colour is the wire value, every proper colouring restricted to wire vertices is the honest trace. A colouring function with $|u|,T_C\le2^{Cn}$ is then a $2^{O(n)}$-size trace circuit. By §6Q (T171 Thm 171.1) this yields $\mathrm E\subseteq\mathrm{SIZE}(2^{O(\sqrt N)})$ almost everywhere. Compact acceptance certificates must therefore not determine $\mathbf c^*$ locally.

**Theorem 6AD.7 (owner; proved).** Let $\mathcal H_x=([G],\{E(\mathbf c):o(\mathbf c)\ne1\})$ with $E(\mathbf c)=\{g:r_g(\mathbf c)\ne0\}$. Then $\min_{\boldsymbol\lambda\in\mathcal Z(x)}|\operatorname{supp}\boldsymbol\lambda|=\tau(\mathcal H_x)$, attained by $\lambda^S_g=(1-o)r_g\prod_{i\in S,i<g}(1-r_i^2)$ for a minimum transversal $S$. Listing $S$ gives a $\Sigma_2$ verifier with cost $\mathrm{poly}(n,\tau)$.

**Lemma 6AD.8 (proved under the standard tableau encoding).** For infinitely many $n$ there is an accepted $x$ with $\tau(\mathcal H_x)\ge s(x)\ge2^{\Omega(n^2)}$. Take $M_x$ a parity machine: every accumulator wire is sensitive. Hence no explicitly listed support or multiplier list meets $\mathrm{CertCost}\le2^{Cn}$ for all accepted $x$. Only implicit, uniformly described representatives remain, and they must not determine $\mathbf c^*$ locally (Lemma 6AD.6).

**Example 6AD.9 (owner).** For the chain $c_0=1$, $c_g=c_{g-1}^2$, the canonical certificate $\lambda_g=h_g+c_g$ ($g<G$), $\lambda_G=1$ has support $G=2^{n^2}$ yet local verification cost $\mathrm{poly}(n)$, since $r_g\lambda_g=c_{g-1}^2-c_g^2$ telescopes. Exponential support is therefore no obstacle per se; Lemma 6AD.8 excludes only explicitly listed supports.

**Lemma 6AD.10 (proved).** Every $\boldsymbol\lambda\in\mathcal Z(x)$ has potentials $Q_g=1-\sum_{i\le g}r_i\lambda_i$ with $r_g\lambda_g=Q_{g-1}-Q_g$, $Q_0=1$, $Q_G=o$. On points where all gates after $g$ are honest, $Q_g$ equals the honest-continuation output $F_g$. A compactly evaluable potential thus yields a compactly evaluable future-output function. For $D_U$ this is the compact inductive invariant of §6AC, so the potential route coincides with OBL-Ω.

**Example 6AD.11 (owner).** The toggle chain $c_g=1-c_{g-1}$ ($G$ even) has the degree-0 certificate $\lambda_g=(-1)^{G-g+1}$ with poly($n$) verification, despite $2^{n^2}$ sensitive gates. It is the affine case, with trivial suffix parity $p_g=(G-g)\bmod2$.

**Lemma 6AD.12 (proved; conditional consequence).** For an accumulator over a nontrivial stream $f$, a cut-local potential (depending only on the step-$g$ configuration and evaluable in $2^{Cn}$ from $|u|\le2^{Cn}$) computes the suffix parities $p_g=\bigoplus_{i>g}f(i)$ by Lemma 6AD.10. By universality this gives $\oplus\mathrm E\subseteq\mathrm{SIZE}(2^{O(\sqrt N)})$ on the relevant lengths, hence the conflict of §6Q. Compact potentials for $D_U$ must therefore be non-cut-local.

**Example 6AD.13 (owner; checked).** For a palindromic stream $s_g=s_{G+1-g}$, pairing gates $k$ and $G+1-k$ with $B_k=c_G(a_kd_{k-1}+d_k)$ ($a_k=1-2s_k$, $d_k=c_k-c_{G-k}$) gives $\sum_gr_g\lambda_g=c_G$ with constant local checks. This is a compact non-cut-local potential: the elimination order may differ from the time order. However, the honest output is forced ($c_G=0$ by symmetry), so the outcome does not depend on the stream.

**Remark 6AD.14 (relativized barrier).** If the stream is read from an oracle and acceptance is parity $0$, a $\Sigma_3\mathrm{TIME}(2^{O(n)})^A$ certificate yields depth-4 circuits of size $2^{2^{O(n)}}$ for parity of $2^{n^2}$ bits, which Håstad's bound excludes for suitable $A$. Compact certificates for non-forced parity streams must use the concrete generator's structure. Explicitly (owner): with bit-query access only, expanding $\exists u\forall j\exists v$ and the depth-$B$ decision tree gives depth-4 circuits of size $2^{O(B)}$. Håstad then forces $B=\Omega(N^{1/3})=2^{\Omega(n^2)}$, for any local witnesses.

**Remark 6AD.15 (owner white-box route; checked).** For the parity accumulator, $c_G=\tfrac{1-\prod_gA_g}{2}-\sum_gr_g\prod_{i>g}A_i$ ($A_g=1-2s_g$) is a uniform polynomial identity. Acceptance therefore reduces to $\prod A=1$, certified by $\exists(f_1,\dots,f_m)\,\forall a:\ f(a)=\bigoplus_if_i(a_{-i})$, which exists iff the parity is even (top ANF coefficient $0$). With white-box access to the generator the black-box bound of Remark 6AD.14 does not apply. The route needs, for every even-parity generator $f_x$ arising from an input $x$ ($m=n^2$ address bits), a decomposition with circuits of size $2^{O(\sqrt m)}$; this implies (but is not shown equivalent to) a $\Sigma_2$ verifier within that budget. It is OPEN; known decompositions cost $|\mathrm{ANF}(f)|$ or $2^{\Theta(m)}$.

**Lemma 6AD.16 (proved, given $D_U\notin\mathrm{DTIME}(2^{O(n)})$).** If every accepted $x$ reduced in time $2^{O(n)}$ to a generator parity whose Exact-One system has a tree decomposition of width $O(n)$ computable in $2^{O(n)}$, model-counting dynamic programming would decide $D_U$ in $2^{O(n)}$. Bounded-width separator methods can therefore serve only as verification subroutines, not as the construction of $u$.

**Remark 6AD.17.** Since $\Sigma_3\mathrm{TIME}(t)\subseteq\mathrm{DSPACE}(t)$, OBL-Ω implies $D_U\in\mathrm{DSPACE}(2^{O(n)})$, i.e. universal simulation of $2^{n^2}$-time computations in space $2^{O(n)}$. Williams (STOC 2025) gives space $2^{n^2/2+O(\log n)}$. OBL-Ω thus implies a time–space simulation exponentially stronger than the best known in this regime; no contradiction with known results is known.

**Proposition 6AD.18 (proved).** Let $H$ be any statement implying $D_U\in\Sigma_k\mathrm{TIME}(2^{O(n)})$ for a fixed $k$ (e.g. OBL-Ω, compact traces, cut-local potentials). Then $(\mathrm P=\mathrm{NP}\Rightarrow H)\iff \mathrm P\neq\mathrm{NP}$. Indeed, $\mathrm P=\mathrm{NP}$ gives $\Sigma_k\mathrm E=\mathrm E$ by padding, so $H$ would contradict the time hierarchy. Assuming $\mathrm P=\mathrm{NP}$ therefore lowers the strength of the obligation by nothing.

**Lemma 6AD.19 (standard, Kannan-type).** $\mathrm P=\mathrm{NP}$ implies that $\mathrm E$ contains a language of circuit complexity $>2^N/(2N)$ at every length $N$. Consequently, under $\mathrm P=\mathrm{NP}$:
- the full-trace circuit route (§6Q, Thm 171.1) is refuted;
- cut-local potentials (Lemma 6AD.12) are refuted.

**Remark 6AD.20.** Under $\mathrm P=\mathrm{NP}$ these obstacles vanish:
- the quantifier gap;
- the construction cost of $u$ (search-MCSP $\in\mathrm P$);
- the verifier format.

These remain:
- the sensitivity and explicit-support bounds;
- the black-box Håstad bound;
- the bounded-width obstruction.

The single remaining step, $\mathrm P=\mathrm{NP}\Rightarrow D_U\in\mathrm{DTIME}(2^{O(n)})$, fails relative to TQBF, so it must be non-relativizing; by Aaronson–Wigderson it must also be non-algebrizing. No derivation is known. OBL-Ω remains OPEN.

**Lemma 6AD.21 (proved).** Under $\mathrm P=\mathrm{NP}$, every argument system for $D_U$ with a deterministic or constant-round public-coin verifier of time $2^{Cn}$, sound against $2^{O(n)}$-time provers (possibly via commitments or hashes, as in folding-based IVC such as Nova), is perfectly sound. Accepting transcripts and commitment collisions are found in $\mathrm E$ after padding. The system is therefore a statement $H$ in the sense of Proposition 6AD.18, and replacing cryptographic binding by exact binding is exactly OBL-Ω. The folding identity $F(z_1+rz_2,u_1+ru_2)=E_1+rK+r^2E_2$ holds but yields no compression without binding.

**Lemma 6AD.22 (proved for systematic encodings).** Prover strategies in no-signaling MIPs for $\mathrm{EXP}$ (Kalai–Raz–Rothblum) answer queries of length $\ge n^2$. A $2^{O(n)}$-size description of them yields $2^{O(n)}$-size trace circuits, refuted under $\mathrm P=\mathrm{NP}$ by Lemma 6AD.19. Folding, sumcheck and arithmetization algebrize, so by Remark 6AD.20 they cannot by themselves supply the remaining step.

**Lemma 6AD.23 (proved).** In $R=\mathbb F_3[c]/(c^3-c)$ every function $\mathbb F_3^G\to\mathbb F_3$ is a polynomial. Since $D(c^*)=1-o(c^*)$ for every $\lambda$, for accepted $x$ and every $S\not\supseteq\mathbb F_3^G\setminus\{c^*\}$ there is a certificate $\lambda$ for which $1-o-\sum_g r_g\lambda_g$ is nonzero but vanishes on $S$. Pointwise verification of the acceptance identity for arbitrary $\lambda$ therefore requires all $3^G$ points. Since $G=2^{\Theta(n^2)}$, compact verification is possible only for restricted certificate classes. (The finite folding counts $3^{G-k}-1$ and the full rank $2^d$ of $\bigl(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\bigr)^{\otimes d}$ express the same fact for the residue vector.)

**Remark 6AD.24.** Under $\mathrm P=\mathrm{NP}$, Lemma 6AD.19 together with Impagliazzo–Wigderson yields explicit hitting sets with $O(n^2)$-bit seeds for size-$2^{O(n^2)}$ restricted certificates. The remaining cost is the evaluation of $\sum_{g<G}r_g(c)\lambda_g(c)$, a $\mathrm{Mod}_3$ sum over $2^{n^2}$ indices, which $\mathrm P=\mathrm{NP}$ does not collapse. OPEN.

**Lemma 6AD.25 (proved).** For $\lambda\in\lambda^*+\mathrm{Syz}$, one has $1-o-r^\top\lambda=(1-o(c^*))\,\delta_{c^*}$. Every step is a uniform symbolic identity (syzygy invariance, telescoping $P_g=P_{g-1}(1-r_g^2)$) except the atom $o(c^*)=1$. A compact symbolic acceptance proof is therefore exactly a compact proof of $D_U(x)=1$.

**Lemma 6AD.26 (proved).** Merging block statements by intermediate configurations gives $B_{k+1}\le B_k+|m|+O(1)$ (Savitch/alternation). It costs one quantifier alternation per level ($n^2$ in total), and it needs configurations of size $2^{O(n)}$, i.e. $D_U\in\mathrm{DSPACE}(2^{O(n)})$. Since $\mathrm P=\mathrm{NP}$ collapses only constant depth, the additive law $B_{k+1}\le B_k+2^{cn}$ is needed at constant depth. There it is a statement $H$ as in Proposition 6AD.18, equivalent in strength to OBL-Ω. OPEN.

**Remark 6AD.27 (soundness).** For every $x$, $1-o-r^\top\lambda^*=(1-D_U(x))\,\delta_{c^*}$. Therefore any point set avoiding $c^*$ also accepts the canonical certificate of a *rejected* input. Lemma 6AD.23 describes accepted inputs only. Pointwise verification is sound iff $c^*$ is checked, and checking $c^*$ is the computation of $D_U(x)$.

**Lemma 6AD.28 (counting reductions).** Assume #CNF with $N$ variables and $O(N)$ clauses is solvable in $2^{O(N/\sqrt{\log N})}$ (external claim, not verified here). Then there is no $2^{O(n)}$-time reduction of $D_U$ to such instances with $N=O(n\sqrt{\log n})$; otherwise $D_U\in\mathrm{DTIME}(2^{O(n)})$. Encoding the acceptance sum itself needs $N\ge n^2+\Omega(s)$ for summand circuits of size $s$. By Remark 6AD.27, faster summation does not affect soundness in any case.

**Remark 6AD.29.** A Boolean accelerator that iterates across scales (a $2^{k+1}$-step block in time $2^{(1-\varepsilon)(k+1)}$) contradicts the hierarchy. Deriving it from $\mathrm P=\mathrm{NP}$ is a statement of the type of Proposition 6AD.18. Collapse costs $t\mapsto t^a$ per level (Lemma 6AD.26), and graded formal-polynomial arguments do not transfer to $\mathbb F[x]/(x^2-x)$. A single-stage scale transfer from $2^{cn}$ to $2^{n^2}$ violates the precondition $(\log v)^{C\alpha}\le v$, since $\log(cn)\le Hc^2/C$ fails for large $n$ (owner's check). Constant-$\alpha$ multi-stage transfers satisfy it, so the binding constraint is the existence of a base accelerator.

**Theorem 6AD.30 (variable depth; proved).** Assume $\mathrm P=\mathrm{NP}$. There is a constant $a$ such that, uniformly for computable $k(n)$, $\Sigma_{k(n)}\mathrm{TIME}(2^{Cn})\subseteq\mathrm{DTIME}(2^{O(n\,a^{k(n)})})$. Proof: repeatedly eliminate the innermost block via Cook–Levin and the fixed SAT algorithm, so that $\log T_k\le a^k(\log t+O(1))$. Hence, for the diagonal clock $2^{nh(n)}$, a sound and complete depth-$k(n)$ certificate of size $2^{O(n)}$ with $a^{k(n)}=o(h(n))$ contradicts the time hierarchy. In particular $k(n)=o(\log n)$ suffices for $h(n)=n$.

**Proposition 6AD.31.** The variable-depth requirement remains equivalent in strength to $\mathrm P\ne\mathrm{NP}$ when conditioned on $\mathrm P=\mathrm{NP}$, and it fails relative to TQBF. Unconditionally it implies $\mathrm{DTIME}(2^{nh/2})\subseteq\mathrm{DSPACE}(2^{O(n)})$.

**Lemma 6AD.32 (proved).** For certificates that list boundary configurations in each $\exists$-block (alternation trading, Savitch), one level maps time $T$ to $bS+T/b$ with $b\le 2^{Cn}$. Reaching $2^{O(n)}$ therefore needs $k\ge(h-O(1))/C$, so $a^{k}\ge a^{\Omega(h)}$, which is not $o(h)$. A certificate meeting the target must instead reduce the time exponent by a constant factor per level without listing boundary configurations. No such scheme is known. OPEN.

**Lemma 6AD.33 (heterogeneous elimination; proved).** Under $\mathrm P=\mathrm{NP}$, eliminating a block of $b_i$ bits gives $L_{i+1}\le\min\{L_i+b_i,\,aL_i\}+O(1)$, so $a^\ell(L_0+q+k)=o(n^2)$ suffices. For the temporal Exact-One certificate $\exists u\,\forall j\,\exists v\,R$:
- the global $u$ and the address $j$ are eliminated multiplicatively;
- the local witness $v$ is also eliminated multiplicatively, since brute force stays within budget only if $|v|=o(n^2)$.

Hence $L_{\mathrm{final}}=O(a^3 n)$, and the elimination budget is not binding; soundness with $|u|\le2^{Cn}$ is.

**Lemma 6AD.34 (address consumption; proved).** Consider certificates in which each level's $\exists$-block lists $2^{s_i}$ subclaims and a $\forall$-block selects one (Savitch, alternation trading, sumcheck/GKR). In such certificates either the brute-forced bits sum to $q\ge n^2/2$, or $\ell\ge n/(2C)$. In both cases the target fails.

**Remark 6AD.35 (cutting into pieces, read directly).**
- The cutting theorems (Def. J.1, Thms. J.3–J.4 of the VP$\neq$VNP manuscript) hold only under that paper's contracting hypothesis. They express weighted sums with cancellation over a ring, not existential statements.
- With the scale $v=\tau^\beta$ (necessarily $\beta<1/256$), the first-level cut packets amount to $\tau^{1-236\beta}\ge2^{0.078n^2}$ bits. As a quantified certificate this violates Lemma 6AD.33.
- The only remaining form commits implicitly, through circuits of size $2^{O(n)}$, to $2^{\Omega(n^2)}$ subclaims. For subclaims that soundness forces to equal computation contents, this is refuted under $\mathrm P=\mathrm{NP}$; for non-content subclaims it is OPEN.

**Proposition 6AD.36 (choice of the hard language).**
- Existence of some $D\in\Sigma_3\mathrm E\setminus\mathrm E$ is equivalent to $U_3\notin\mathrm E$ for the universal $\Sigma_3\mathrm E$ language $U_3$ under linear-length reductions. Hence it is equivalent to $\Sigma_3\mathrm E\ne\mathrm E$, whichever $D$ is chosen.
- A $D$ designed so that $D\in\Sigma_3\mathrm E$ is easy moves the difficulty to $D\notin\mathrm E$. If that is shown by diagonalisation, it requires $\mathrm{DTIME}(2^{cn})\subseteq\Sigma_3\mathrm{TIME}(2^{Cn})$ for a fixed $C$ and all $c$, which is the three-clock obligation again.
- Any other proof must be non-relativising.

**Remark 6AD.37 (degree route).** The unconditional degree bound $D_{\mathrm{PC}}=\Omega(N)$ for the Exact-One encoding of random 3-CNF (T138, via Alekhnovich–Razborov) can yield a contradiction with $\mathrm P=\mathrm{NP}$ only through a derivation of low-degree refutations from $\mathrm P=\mathrm{NP}$; that implication is equivalent to $\mathrm P\ne\mathrm{NP}$. Existence of small circuits or proofs does not suffice: the pigeonhole principle has polynomial-size Frege refutations but linear Polynomial Calculus degree. OPEN.

**Remark 6AD.38 (decision degree vs. step degree).** (a) The solver function of Positive 1-in-3-SAT has degree $\ge N/4$ on formula inputs over every field (owner): $m$ disjoint copies of the gadget $t+f+g=t+f+h=t+g+h=1$ (unique solution $(1,0,0,0)$), each with a selectable clause $f+g+h=1$, give $S(s)=\prod_i(1-s_i)$. (b) With extension variables $y_g=y_ay_b$, $y_g=1-y_a$, every size-$s$ circuit has a degree-2 encoding with $s$ variables, so step degree carries no information and the measure is size. (c) PC degree is a minimum over all derivations, cancellations included; the unconditional $D_{\mathrm{PC}}=\Omega(N)$ therefore excludes low-degree PC refutations independently of P vs NP. The degree route thus reduces to an extended-refutation size bound. A contradiction with $P=NP$ would need $P=NP\Rightarrow$ short $S$-proofs of the correctness of the solver circuit for a system $S$ with a known lower bound; no such implication is available. Status: (a)–(c) proved; route open only in the size form.

**Remark 6AD.39 (saturation exponent, owner).** In $R=\mathbb F_2[t,Y]/(Y_i^2-tY_i)$ (T54/T60), let $J=(t^2q_i(Y/t))_i$ for the T138 residues $q_i$. Since $t$ is a non-zero-divisor and dehomogenisation is bijective on each graded piece, $t^D\in J$ is equivalent to a Nullstellensatz refutation of degree $\le D$. Hence $cN\le D_{\min}$. The product $\prod_i(t^2-H_i)$ vanishes in $R$, which gives $D_{\min}\le 2r$. So $D_{\min}=\Theta(N)$ (proved). Because $D_{\min}$ is a fixed invariant of the family, "$P=NP\Rightarrow D_{\min}=o(N)$" is equivalent to $P\ne NP$. The only nontrivial form is the size of extended refutations (6AD.38(b)).

**Theorem 6AD.40 (dual Reed–Muller form; invisibility of dual witnesses).** Let $F_i=\{q_i=1\}$ be affine flats of codimension $k_i\le2$ covering $\mathbb F_2^d$, and $W_D=\sum_i\mathbf 1_{F_i}RM(D-k_i,d)$. (a) $W_D^\perp=\{f:\deg(f|_{F_i})\le d-D-1\ \forall i\}$, $W_D$ is spanned by indicators of codimension-$D$ flats inside some $F_i$, and $D_{\min}=d-\mu$ (owner; verified). (b) For $D<D_{\min}$, every odd dual witness $f$ satisfies $\langle f,\sum_{I:\operatorname{codim}F_I>D}\mathbf 1_{F_I}\rangle=1$; in particular $D_{\min}\le\max_y\operatorname{codim}F_{I(y)}\le 2\Delta$. (c) If $|Q|<2^{d-D}$, the values of odd dual witnesses on $Q$ are arbitrary: $RM(d-D-1,d)$ interpolates on $Q$ because its dual has minimum weight $2^{d-D}$, and its even-weight words preserve both parity and the local degree bounds. Hence polynomially many primal witnesses, including the exclusive points $q_j(p_i)=\delta_{ij}$ of a minimal cover that $P=NP$ makes computable, cannot force $1\in W_D$ for $D\le d-\omega(\log N)$. Under $P=NP$ the hypothesis-dependent information is the solver circuit. Its use requires short proofs of the per-length consistency tautologies in a system with a known lower bound, which is not available. Status: (a)–(c) proved; contradiction not derived.

**Remark 6AD.41 (witness space; owner).** For $1\notin W_D$ the odd dual witnesses form $f_0+V_D^\perp$, $V_D=W_D+\langle1\rangle\subseteq RM(D,d)$, of size $2^{2^d-\dim W_D-1}$. Some witness has support $\le\dim W_D+1$, inside $\{|y|\le D\}$. For $D\ge2$: $2^{D-1}+1\le\min|\operatorname{supp}f|\le\dim W_D+1\le\sum_{j\le D}\binom dj$. Disjoint affine covers (affine hitting proofs) are the disjoint case of the flat characterisation in 6AD.40(a).

**Remark 6AD.42 (P = NP as a witness source).** Under $P=NP$, a basis of $\operatorname{span}\Phi(X)$ for a poly-time feature map $\Phi:X\to\mathbb F_2^K$ is found with $K+1$ search calls (owner). Dually, $f\in W_D^\perp$ iff $f$ has even weight on every $(d-D)$-dimensional flat inside some $F_i$. Hence every dual condition is a parity over $2^{d-D}$ points. Basis construction, approximate counting, uniform sampling and canonical witnesses (all available under $P=NP$) yield either spaces of polynomial dimension ($D=O(1)$) or polynomially many points, which 6AD.40(c) shows to be uninformative. They yield no parities. A contradiction would require the solver to lie in a class against which the degree bounds hold; this is not available.

**Remark 6AD.43 (hard tables against compact verification).** Under $P=NP$ the lexicographically first table of circuit complexity $>2^m/(cm)$ is constructible in time $2^{O(m)}$ (it is $\Sigma_2$ in the table length). With $m=\varepsilon n^2$, a machine within the diagonal clock writes such a table, so its tableau has circuit complexity $2^{\Omega(n^2)}>2^{Cn}$. Any $2^{Cn}$ certificate for $D_U$ must therefore avoid committing to tape content. Moreover, compact verification of $D_U$ together with $P=NP$ contradicts the hierarchy. Witness search under $P=NP$ therefore cannot construct it: its existence must be proved unconditionally, and then it alone yields $P\ne NP$.

**Remark 6AD.44 (witness principle and existence invariance).** Witness sets of fixed polynomial-time (or fixed-depth PH) relations do not depend on whether $P=NP$. Combinations of witnesses therefore yield contradictions with $P=NP$ only through properties specific to $P=NP$: bounded resource-bounded description complexity of canonical witnesses, uniformity, or polynomial-size witness-selecting circuits. Each must be opposed by a lower bound on that same resource; the static degree bounds of 6AD.38–6AD.42 do not qualify.

**Remark 6AD.45 (counter-witness identity; search reflection).** With $R(F,y)=\prod_i(1-q_i(y))$ and, under $P=NP$, a counter-witness finder $A$, the identity $(1-e_C)R(F,y)(1-R(F,C(F)))=0$ holds on all Boolean points (owner). For a correct search circuit $C$ it is the correctness statement $\mathrm{Corr}^s_n(C)$. A size-$\pi$ proof of $\mathrm{Corr}^s_n(C)$ in an extended system gives every unsatisfiable $F$ a degree-2 refutation of size $O(|C|)+\pi$. Because extension makes degree free, T138 does not apply. The required opposing bound is a proof-size lower bound for an extended system (EF/IPS strength), which is not available.

**Remark 6AD.46 (self-verified shared solver).** Guessing one SAT circuit $S$ and checking the residuals $s+s_0+s_1+s_0s_1=0$ and $S(Q,p)=Q(p)$ universally turns $\exists u\forall j\exists v$ into $\exists(u,S)\forall w$ with $T_V=2^{O(n)}$ (owner). Soundness is unconditional; completeness needs SAT circuits of size $B^{O(1)}$, which exist under $P=NP$. Under $P=NP$, padding already gives $\Sigma_k\mathrm{TIME}(2^{O(n)})=E$ for fixed $k$, so the reduction leaves the only open premise unchanged: the existence of a $2^{Cn}$ certificate $u$ for $D_U$ (OBL-$\Omega$).

**Remark 6AD.47 (approximate halving).** Under $P=NP$, Stockmeyer counting of the consistent circuits $\{C:|C|\le s,\ C(x_i)=b_i\}$ (indicator $\prod_i(1+C(x_i)+b_i)$) yields a majority predictor. Each counter-witness removes at least $1/5$ of the candidates, so $O(s\log(n+s))$ rounds suffice (owner; verified). With self-chosen labels this constructs a partial table refuting all circuits of size $s=2^{cn}$ in time $2^{O(n)}$, the partial-table form of Lemma 183.37. A contradiction would require $E\subseteq\mathrm{SIZE}(2^{cn})$. For $D_U$, counter-witnesses require $D_U$ values, which again leads to OBL-$\Omega$.

**Remark 6AD.48 (degree-faithful back-transfer).** For every circuit $C$, the error system $\mathrm{Bad}(C)$ (selector, Exact-One, gate and output axioms) restricts under a variable/constant substitution to the T138 instance $F_N$, so $D_{\mathrm{PC}}(\mathrm{Bad}(C))\ge D_{\mathrm{PC}}(F_N)\ge cN$ (owner; verified). The bound is unconditional and independent of $C$. Extension variables depending only on $F$ preserve it; extension variables of degree $\le\delta$ in $y$ give $D\delta\ge cN$, which is again the T138 target form $\max(D\delta,B)$. Nothing derived from $P=NP$ bounds $\delta$.

**Remark 6AD.49 (self-referential counter-witnesses).** Under $P=NP$ a fixed machine running approximate halving on its own inputs $\langle i,y_t\rangle$ halts in $2^{O(n)}\ll\tau_2$, so $D_U$ takes the self-chosen labels there (T171). This yields a $2^{O(n)}$-constructible set of true $D_U$-values that refutes every circuit of size $2^{cn}$; hence $D_U\notin\mathrm{SIZE}(2^{cn})$ at length $n$ (owner; verified). There is no contradiction: that would need $D_U\in\mathrm{SIZE}(2^{cn})$. Completion rules of size $\le2^{cn}$ fail on these inputs, and values at other machine indices are unrelated, so no transfer beyond OBL-$\Omega$ results.

**Remark 6AD.50 (monomial count of extension functions).** Back-substituting extension functions with at most $K$ monomials turns an extended PC refutation of size $L$ and degree $D$ into a PC refutation with $\mathrm{poly}(N,L)K^{O(D)}$ monomials. Together with $M_{\mathrm{PC}}\ge2^{\Omega(N)}$ (degree bound plus the size–degree relation) this gives $\log L+D\log K=\Omega(N)$ (owner; verified). A single $\mathrm{OR}_{\Omega(N)}$ extension variable already has $K=2^{\Omega(N)}$, so the bound restricts only structurally limited extensions. Short extended proofs (e.g. for PHP) satisfy it automatically, and nothing derived from $P=NP$ bounds $K$ or $\delta$.

**Remark 6AD.51 (joint structure of extension functions; affine invariance).** Splitting products of extension functions into variable-disjoint components gives exact multiplicativity of monomial counts. The pattern algebra $\{\chi_b\}_{b\in\operatorname{Im}\Phi}$ has dimension $|\operatorname{Im}\Phi|$. Together these yield $\log L+W(\pi)=\Omega(N)$ and $\log L+\log|Q|+\log K_Q=\Omega(N)$ (owner; verified). Affine changes of coordinates are degree-preserving automorphisms of the Boolean ring. They preserve PC degree, so the size–degree bound and both joint bounds hold in every affine coordinate system. A single $\mathrm{OR}$ extension satisfies all three bounds, and none uses $P=NP$.

**Remark 6AD.52 (halving over representation classes).** For efficiently evaluable extension functions and a class $\mathcal R_B$ of $B$-bit representations, $P=NP$ yields in polynomial time one of: (a) a correct member of $\mathcal R_B$, (b) a correct improper majority predictor after $O(B)$ rounds, or (c) $O(B)$ counter-witnesses refuting $\mathcal R_B$. A dichotomy without (b) is false: the class of point indicators against $f\equiv0$ needs $2^n$ refuting points. None of the cases supplies the existence of short structured extended refutations that a contradiction with T138 would require.

**Remark 6AD.53 (error-rank verification sets).** Greedy search for errors vanishing on the current test set builds, under $P=NP$, a complete verification set $H$ with $|H|\le\rho=\dim\operatorname{span}\{e_r\}$ in time $\mathrm{poly}(N,B,\rho)$ (owner; verified). Unconditionally, an information set of size $\rho$ exists that is injective on the whole error space. Under $P=NP$, direct verification is already polynomial. In a proof, using $H$ requires proving the injectivity tautology, which is the same proof-size gap as for $\mathrm{Corr}^s_n$.

**Remark 6AD.54 (exact hitting sets for sparse $\mathbb F_2$ polynomials).** A nonzero polynomial with at most $K$ ANF monomials is nonzero at some point with at most $\lfloor\log_2K\rfloor$ zero coordinates, since its coefficient vector lies in $RM(N-r,N)$ with $2^r\le K$. Point indicators show that the set of all such points is the exact minimum hitting set, even for adaptive black-box tests: $\sum_{i\le\lfloor\log_2K\rfloor}\binom Ni$, i.e. $2^{\Theta(\log^2N)}$ for $K=N^c$ (owner; verified; likely classical). Under $P=NP$ the $\Sigma_2$ search decides sparsity directly in $\mathrm{poly}(N,K)$. The bound is unconditional and yields no contradiction.

**Remark 6AD.55 (skeleton factorization; gate-local composition).** Schur-complement search under $P=NP$ yields in exactly $\rho$ steps the rank factorization $E=AM^{-1}B$ of the error matrix. Gate-local product identities $b_{u,i}b_{v,j}=\sum_kT_{ijk}b_{g,k}$ assemble a global certificate of size $\mathrm{poly}(L_{\mathrm{base}}+\sum_g\rho_u\rho_v\rho_g+\sum\ell)$ (owner; verified). For variable-disjoint predecessors the pairwise products are linearly independent, so $\rho_g\ge\rho_u\rho_v$ and ranks multiply along formulas. Small local ranks therefore require bounded parameter dependence. Ranks and local proof lengths are existence-invariant, so $P=NP$ does not bound them.

*Remark 6AD.56 (weakened temporal requirement; T183 §32).* If a uniform sound verifier with bound B(n)=2^{o(n^2)} is complete for D_U on infinitely many canonical diagonal inputs of the index k obtained from it under P=NP, then P=NP is contradictory (PROVED). On x_{k,n} this requirement is equivalent to a Σ3 speedup of the solver's own run from B^a to B (Lemma 183.45); it does not follow from known alternation-trading tools and must be non-relativizing (Lemma 183.46). Status: OPEN.

*Remark 6AD.57 (reachable tensor space; T138 (o)).* The product rank equals dim span{a(r)⊗c(r)} ≤ dim A_r, not the product of leaf ranks; the shared exact-one parameter gives rank m for k factors (example, exact check m=k=3). The earlier few-leaves claim is withdrawn. Status: PROVED; the needed small coefficient algebra for P=NP-built witnesses is OPEN.

*Remark 6AD.58 (checkpoint certificates; T183 §33).* Checkpoint certificates verify a run of time T and space S in Σ2-time Õ(√(TS)), so a+σ<2 would suffice for (W). But a+σ<2 is excluded for every Σ2 solver unconditionally by the Σ2 time hierarchy (classical time-space lower bound), independently of P=NP; under P=NP the solver has T·S ≥ B^{2−o(1)}. Closing (W) needs a certificate format beating √(TS) for the specific solver run. Remark 6AD.56 is corrected: the Buss–Williams limit 2cos(π/7) is a limit of the method, which also covers space n^ε. Status: PROVED; (W) OPEN.

*Remark 6AD.59 (alternation depth versus compression; T183 §34).* Under P=NP, k-block elimination costs B^{a_k} with a_k=Θ(a^k) (a_k ≤ a(1+a_{k−1})+O(1)); a Σ_k-TIME(2^{εn^2}) certificate structure for D_U with ε·a_k<1 yields a contradiction, so any such simulation compatible with P=NP needs k(ε) ≥ log(1/ε)/log a − O(1). Shared range-avoidance counter-witnesses against all n^d-time machines exist unconditionally and are constructible under P=NP (Lemma 183.50); the opposite order ∀A∃C holds trivially (Lemma 183.51), so the exponent mismatch is consistent. External alternation-speedup results are cited as NOT REVIEWED. Status: PROVED; bounded k(ε) OPEN.

*Remark 6AD.60 (locally decodable boundary states; T183 §35).* A Σ2 certificate storing compressed boundary states (length c, decoder size A, local decoding time d) of a local 1D computation of length T and checking one dependency cone of length ℓ is sound and costs Õ(A+Tc/ℓ+ℓd+ℓ²); with T=B^a, c=B^γ, d=B^η it fits budget B iff a+γ−1<min(1/2,1−η) and A≤B. The uniform version for all runs of any Σ2 solver is excluded unconditionally by the Σ2 time hierarchy (Lemma 183.53); only the run-specific version on the diagonal inputs remains, equivalent to (W). Status: PROVED; run-specific structure OPEN.

*Remark 6AD.61 (selective space-time certification; T183 §36).* For a multitape TM run of length T, a Σ2 certificate with boundary descriptions of length c, a decoder of size A and local decoding time d costs Õ(A+√(Tcd)) (Theorem 183.54); this recovers checkpointing (c=S, d=Õ(1)) and improves on it iff c·d<S. The ℓ² term of the cellular formulation disappears in the head model. The condition a+γ+η<2 is excluded uniformly for every Σ2 solver (Lemma 183.55); under P=NP the solver's own diagonal runs satisfy c·d ≥ B^{2−a−o(1)} (Lemma 183.56); any proof of the opposite bound must be non-relativising (Lemma 183.57). Linear local rules (rule 90) are maximally selectively compressible (c=n, d=Õ(n); exact check). Status: PROVED; the closing direction OPEN.

*Remark 6AD.62 (shared space-time decoder and self-reference; T183 §37).* A decoder Dec(u,t,p) for state, heads and cells, checked by local transition identities, certifies a TM run in Σ2-time Õ(|u|+k·d+log T) (Lemma 183.58). Under P=NP, the solver for 'a decoder of size and query time B=2^{⌈n^{3/2}⌉} certifies non-acceptance' rejects its own diagonal input, so its history has K=O(log n) but local description complexity >B (Lemma 183.59). The argument applies to every sound verifier format with budget 2^{o(n^2)} (Lemma 183.60): changing the certificate format does not weaken the remaining gap. The real-time CA simulation of multitape TMs claimed in 183.52 is withdrawn as unproved. Status: PROVED; no contradiction.

*Remark 6AD.63 (one-sided relational doubling; T183 §38).* Relations C_0,…,C_L with R_0⊆C_0, C_k∘C_k⊆C_{k+1} and C_L(x_0,·)·A≡0 certify non-acceptance within 2^L steps in Σ2 form with size O(L·s·log(m+s)) (Lemma 183.61); exact doubling is Σ3. Under P=NP, uniform polynomial exact doubling is equivalent to P=PSPACE, and uniform polynomial one-sided certificates imply PSPACE⊆Σ2^P. Applied to its own diagonal, the format is incomplete under P=NP (Lemma 183.62): small relations for the diagonal run of the format's own solver provably do not exist under P=NP. Status: PROVED; no contradiction.

*Remark 6AD.64 (memory as an observable; T183 §39).* A run visits ≤T+1 configurations (index of O(n^2) bits, decodable only by simulation), and z_T=z_0⊕⊕Δ_t holds by telescoping for every dynamics; the observation of the permanent acceptance bit has at most one relevant change, and certifying its absence is non-acceptance, so 183.60 applies. In a TM run the causal past of the decision contains every step through the control-state chain. Status: PROVED; no compression results.

*Remark 6AD.65 (inductive invariants; T183 §40).* A counter machine scanning all assignments of an unsatisfiable exact-one instance has the one-bit degree-1 invariant 1+a, whose inductivity is the unsatisfiability statement with PC degree Ω(N): invariant size, semantic check and formal proof length are independent. Under P=NP, uniform polynomial inductive invariants for safe succinct systems are equivalent to P=PSPACE. In the Σ2 diagonal architecture only invariant size and per-branch evaluation count, and by 183.60 the format's own diagonal run has no inductive invariant within budget B under P=NP (Lemma 183.65). Status: PROVED; no contradiction.

*Remark 6AD.66 (format families and reflection; T183 §41).* A disjunction of sound formats is one sound format, so under P=NP all formats of any bounded family fail together on the joint solver's diagonal (Lemma 183.66). Inside the reductio, adding the old diagonal to the verifier is sound but creates a new diagonal; the limit verifier that includes its own diagonal is unsound (Lemma 183.68), the resource-bounded analogue of Löb/Gödel II. Formally certified meta-verifiers fail likewise, assuming the theory is sound (Lemma 183.69). Hence a contradiction from P=NP cannot come from certificate completeness on the diagonal. The time-index decoding remark of 6AD.64 is an upper bound only. Status: PROVED; no contradiction.

*Remark 6AD.67 (structural candidates for the solver; T183 §42).* Under P=NP the diagonal run is longer than B up to polylog factors, so its configuration needs ≥ n^{3/2}−O(log n) bits (Lemma 183.70). Depth-D addressable circuits give single-bit access in O(g·f^D) (Lemma 183.71); periodic affine transition laws give access in O((p+log T)h^ω), sufficient if π+ωρ<1 (Lemma 183.72). Every such structure is budget-checkable via the local identities of Lemma 183.58 and is therefore excluded on the diagonal of its own solver under P=NP (Lemma 183.73). Status: PROVED; no contradiction.

*Remark 6AD.68 (reflection exponents; circuit consequence; T183 §43).* Correction to 6AD.66: diagonal incompleteness under P=NP does not exclude certificate completeness as a proof route; deriving completeness from P=NP is equivalent to deriving a contradiction, so the route is a reformulation, not a reduction. The reflection chain E_j=E_0∨⋁_{i<j}1_{H_i} keeps the running-time exponent a for every fixed j (Lemma 183.74), so it gives no exponent growth. Under P=NP, E ⊄ SIZE(2^n/(2n)) by direct Δ3 diagonalization (Lemma 183.75); a Williams-type transfer yields E ⊄ P/poly, consistent and not contradictory. Status: PROVED; no contradiction.

*Remark 6AD.69 (uniform constant; correction to 6AD.67).* Every fixed member of the reflection chain runs in time ≤ 2C·B(n)^a for n beyond a member-dependent threshold. Lemma 183.73 excludes budget-checkable structures on their own diagonal under P=NP; it does not exclude deriving them from P=NP as a proof strategy, since that derivation is the contradiction itself. Status: PROVED.

*Rule search K1 (finite, exact).* Typed pair-local rules generalise Example 6AD.13: a pairing $\pi$, multipliers of degree $\le2$ in $c_{g-1},c_g,c_{\pi(g)-1},c_{\pi(g)},c_G$, and coefficients depending only on local stream bits, order and boundary flags. For the parity accumulator with $G=6$, none of the 15 pairings admits one rule valid for all accepted streams. Three pairings admit a rule for palindromic (forced) streams. The class is refuted at $G=6$; other rule languages are not excluded.

*Finite extraction.* On 33 instances (12 accepted, 21 rejected), using exact $\mathbb F_3$ elimination, no rejected input received a certificate. The residual equals $(1-D)\delta_{\mathbf c^*}$ in every case, and the syzygy generators are complete at every point. Canonical and minimum Nullstellensatz degrees are at most 2, while $\lambda^*$ has degree $2G$ with pointwise support 1. The certificate $\Omega_x=(u,\boldsymbol\lambda^*,R)$ is sound and complete without the resource bound. The bound $|u|,|j|,|v|,T_R\le2^{Cn}$ is OPEN, so OBL-Ω is not closed and P ≠ NP is not claimed.

## 7. Search-MCSP and the exponential time hierarchy

### 7.1 Streaming compression

Let $n$ denote the number of variables of a Boolean truth table and $N=2^n$ its length. Given the truth table in a specified order, $\mathrm{SearchMCSP}[s(n)]$ outputs a circuit of size at most $s(n)$ computing it, if one exists, and otherwise reports failure.

Theorem 1.3 of McKay, Murray and Williams [1, §1.1 and §5], specialized to the ordinary oracle-free circuit class and $s(n)=n^2$, gives the following implication:

$$
\mathrm P=\mathrm{NP}\implies
\mathrm{SearchMCSP}[n^2]\in
\mathrm{Streaming}[\operatorname{poly}(n),\operatorname{poly}(n)].
$$

Here the two bounds concern working space and update time in a deterministic one-pass algorithm. The proof uses the efficient oracle streaming construction of [1] and the collapse of PH under P = NP. Theorem 4.1 gives a linear-time oracle implementation with space $O(s\log s)$; the oracle output bits lie in PH in the unrelativized setting. Its input processing is blockwise. These are cited results, not claims of novelty in PNP-001. The cited statement is checked against the author-hosted PDF, PDF pp. 2 and 8 (Theorems 1.2, 1.3, 4.1 and Algorithm 1). The ordinary-circuit case is rederived below.

### 7.1.1 A self-contained proof of the ordinary-circuit streaming implication

The following proof establishes the specialization used in this paper without treating the entire MMW construction as an unexplained black box. It uses the elementary prefix invariant underlying [1, §4, Algorithm 1]. MMW also treat oracle circuits and obtain sharper oracle-resource bounds; those additional results are not needed for this proof.

Fix a complete finite bounded-fan-in basis and a deterministic encoding of circuits with $n$ inputs and at most $s=n^2$ gates. Descriptions can be padded to a uniform length $\ell=O(s\log(n+s))$. Given a circuit description $C$ consistent with the first $t$ truth-table bits, the next bit $b$, and a description prefix $w$, define

$$
Q(n,t,C,b,w)\iff \exists D\succeq w:\quad |D|_{\rm gates}\le s,\quad
\forall u\in\{0,1\}^n\;[u<t\Rightarrow D(u)=C(u)],\quad D(t)=b.
$$

Here $u$ and $t$ are interpreted as lexicographic truth-table indices; $0\le t<2^n$. The existential quantifier ranges over $\ell$-bit descriptions, the universal quantifier ranges over $n$-bit strings, and validity, size and evaluation of a candidate are checked in time polynomial in $n+s$. Thus $Q\in\Sigma_2^P$ for the ordinary basis. The circuit $C$ is an input to this predicate, not a purported proof that the original stream has the advertised prefix.

**Lemma 7.1a (Prefix invariant).** If a candidate $C$ agrees with all bits already read, then the witnesses $D$ of $Q(n,t,C,b,\epsilon)$ are exactly the size-$s$ circuits agreeing with the extended prefix. If no witness exists, no full extension of that prefix has a size-$s$ circuit.

*Proof.* For every earlier index $u<t$, the hypothesis gives $C(u)=T[u]$, so the equality with $C$ is exactly the required equality with the observed truth table. The constraint at $t$ checks the new bit. Inconsistency on a prefix cannot be cured by adding more constraints. ∎

**Theorem 7.1b (Uniform streaming implication).** If $P=NP$, then bounded ordinary Search-MCSP with $s=n^2$ is solvable by a deterministic uniform one-pass algorithm with polynomial space and polynomial worst-case update time in $n$.

*Proof.* Initially the empty prefix is consistent with the constant-zero circuit. At each read, decide $Q$ with an empty description prefix. On failure mark the stream permanently inconsistent. On success extend the description one bit at a time by testing whether a witness exists with the current prefix followed by zero; choose one if zero is impossible. The invariant guarantees a witness throughout this reconstruction, so after $\ell$ decisions a valid description is obtained. Under $P=NP$, the fixed level $\Sigma_2^P$ collapses to $P$. The number of queries, their input lengths, the stored descriptions and the time and space of the decision procedure are polynomial in $n$. After the last bit, output the retained circuit or failure. Induction using Lemma 7.1a proves correctness on every input; the last output and initial state take polynomial time. This proves the claimed implication. ∎

Consequently a general lower bound excluding *all* uniform algorithms with these simultaneous resource bounds would imply $P\ne NP$. Showing merely that this particular prefix-selection implementation is slow is not enough to prove the general streaming lower bound, although a proof that this fixed $\Sigma_2^P$ search procedure is not in FP would separately separate $P$ from $NP$.

The explicit quantifier predicate also specifies the precise source of uniform work: deciding whether there is a small circuit that agrees with all previous observations. It gives no unconditional polynomial-time implementation of that predicate. It is not permissible to charge only the length of the returned description.

### 7.2 Unconditional upper bound

**Proposition 7.1.** For a fixed finite bounded-fan-in Boolean basis, $\mathrm{SearchMCSP}[n^2]$ has an unconditional deterministic one-pass algorithm using $\operatorname{poly}(n)$ working space and update time at most $2^{O(n^2\log n)}$.

*Proof.* Maintain a size-$s$ circuit $C$ that agrees with the prefix read so far, or a failure flag if no such circuit exists. When a new bit arrives, enumerate all candidate circuits $D$ of size at most $s$. Evaluate each $D$ on every earlier input position and compare it with $C$; check the new bit separately. Retain the first candidate satisfying all comparisons, or set the failure flag. Any matching candidate agrees with the actual prior prefix because $C$ did. Once failure occurs no extension can restore consistency. A circuit description has length $O(s\log(n+s))$; enumeration, counters and circuit evaluation need only polynomial space in $n+s$. Each trial costs at most $2^n\operatorname{poly}(n+s)$ time, and at most $2^{O(s\log(n+s))}$ candidates are tested. Substitute $s=n^2$. At the end, the maintained circuit or failure flag is a correct answer. ∎

The upper bound is below $2^{n^3}$ for sufficiently large $n$. The factor $\log n$ cannot be omitted when comparing this enumeration with $2^{n^2}$. The algorithm is a theoretical resource bound, not a proposal for exhaustive proof search or an efficient SAT implementation.

### 7.3 A sufficient temporal transfer

Use $m$ for the input length of the hierarchy language $L_*$, to avoid confusing it with the truth-table variable count $n$.

**Open obligation B (streaming lower bound).** No correct uniform deterministic one-pass algorithm solves $\mathrm{SearchMCSP}[n^2]$ with both working space and update time bounded by fixed polynomials in $n$.

By [1], B implies P ≠ NP. It does not follow from Sections 3–6.

**Theorem 7.2 (Conditional temporal separation).** Suppose there is a uniform reduction deciding the fixed hierarchy language $L_*$ of Section 2, using any correct polynomial-space, polynomial-update-time Search-MCSP algorithm as a subroutine, such that on an input of length $m$:

- the queried truth tables have $n=O(m)$ variables;
- total query stream length, including all calls, is $2^{O(m)}$;
- constructing the streams, preprocessing, managing the calls, and reconstructing the final decision cost at most $2^{O(m)}$ time;
- the polynomial-update implementation of the subroutine, including initialization and output, is used with no hidden nonuniform advice or oracle.

Then P ≠ NP.

*Proof.* Assume P = NP. By [1], choose the corresponding uniform streaming algorithm. Its polynomial resource factors in $n=O(m)$ are absorbed by the $2^{O(m)}$ budget. The reduction and calls decide $L_*$ in E, contradicting $L_*\notin\mathrm E$. ∎

The conclusion is conditional on the existence of the stated reduction. A succinct description of a long computation does not establish that its answer can be extracted from circuit minimization. A reduction that emits a table with $n=\Theta(m^2)$ variables already consumes a second-horizon-sized stream and does not satisfy this theorem.

An alternative sufficient route is a uniform nondeterministic $2^{O(m)}$-time verifier for $L_*$, with witnesses and verification costs within the same bound. Its existence would place $L_*$ in NE, contradicting E = NE under P = NP. Again, a representation alone is insufficient to obtain such a verifier.

### 7.4 The compressed-tableau transfer and its exact direction

The time hierarchy can be used without appealing to the existence of any conjectured circuit lower bound. However, the direction of the resulting implication matters. We reproduce the argument of internal T127 §1 [P3] with explicit bounds.

Fix a deterministic decider $M$ for the hierarchy language $L_*$, running in time at most $T(m)=2^{m^2}$ on inputs of length $m$. Use a fixed local cellular encoding of a multitape Turing computation, with a constant number of bits per cell (or a polynomial-time simulation by such an encoding; choose a correspondingly enlarged fixed exponent in $T$ if necessary). A complete padded tableau can be described by a Boolean function of a time address, a position address, and a constant-size component address. The total address length is $O(m^2)$. The local successor rule, initial row, and accepting halt condition are uniformly checkable in time polynomial in $m$ and the circuit description length. A machine may be modified to latch its result at a specified cell and thereafter remain stationary; any overhead is included in the chosen tableau horizon.

For an input $x$ and unary size budget $1^B$, let $A(x,1^B)$ mean that there is a circuit of at most $B$ gates describing a valid accepting tableau. More precisely, quantify existentially over its complete padded circuit encoding and universally over all local addresses; check the initial row, legal local transitions, and final acceptance. The deterministic local update and fixed initial row imply uniqueness of the legal computation by induction on time. Consequently $A(x,1^B)$ implies $x\in L_*$. Conversely every accepted $x$ has some finite tableau circuit, but this argument does **not** bound its size by $B$.

**Theorem 7.3 (Conditional incompressibility of accepting tableaux).** Let $B(m)\ge m^2$ be time-constructible and $B(m)=2^{O(m)}$. If $P=NP$, infinitely many accepted inputs $x$ of $L_*$ require tableau circuits of size greater than $B(|x|)$.

*Proof.* The padded predicate $A$ is in $\Sigma_2^P$: the circuit description has length polynomial in the padded input length, the addresses have polynomial length, and the check at any address evaluates a constant number of circuit outputs. Under $P=NP$, $A$ is decidable in polynomial time in $m+B(m)$. Writing the padding and performing this computation cost $2^{O(m)}$. If all but finitely many accepted inputs had circuits within the budget, this decision would agree with $L_*$ except on finitely many inputs, which can be handled by a fixed finite exception table. Then $L_*\in E$, contradicting Proposition 2.1. ∎

Theorem 7.3 is a consequence of the hypothesis $P=NP$, not a contradiction to it. A contradiction would require a separately established **upper** bound on accepting tableau circuit sizes for this same machine or another complete temporal reduction. Universal description of a tableau, the existence of its local rule, and the short length of its addresses do not imply this upper bound. In particular, streaming all tableau addresses of length $O(m^2)$ requires the second horizon, not the first. This accounts explicitly for the obstruction in T127 and T153 and prevents the hierarchy argument from being circular.

### 7.5 Exact no-skip theorem and the missing implication

The following result is based on T153, Theorem 4 and Corollary 4 [P4]. It is important to distinguish a fixed extensional output function from the multivalued search relation.

For a deterministic correct algorithm $A$ on explicit truth tables let $O_A(T)$ denote its final output string. Define an output-specific skip algorithm to be a uniform polynomial-time algorithm on circuit descriptions $D$ with $n$ inputs and at most $n^2/2$ gates, which computes exactly $O_A(\operatorname{tt}(D))$. The time bound is polynomial in $n$ (equivalently polynomial in $n$ plus the encoding length). The skip algorithm must give the same answer on distinct descriptions of the same truth table. Merely returning any valid circuit does not meet this definition.

**Theorem 7.4 (Extensional no-skip characterization).** The following statements are equivalent:

1. $P=NP$.
2. There exists a correct deterministic ordinary Search-MCSP algorithm with polynomial-space and polynomial-update streaming implementation that has an output-specific polynomial-time skip algorithm.
3. There exists any correct deterministic ordinary Search-MCSP algorithm, without resource restrictions on its explicit implementation, that has such a skip algorithm.

*Proof.* (2) implies (3) immediately. To prove (3) implies (1), take a Boolean SAT instance $\varphi$ of description length $r$. Pad its variable list with unused variables to obtain a circuit $D$ with $n$ inputs, where $n$ is polynomial in $r$ and the number of gates is at most $n^2/2$ (e.g. choose $n$ at least a sufficiently large constant multiple of $r+1$). The constant-zero circuit $D_0$ is in the same promise. Both truth tables have valid size-$n^2$ representations. If $\varphi$ is unsatisfiable, the truth tables are identical, so determinism gives $O_A(\operatorname{tt}(D))=O_A(\operatorname{tt}(D_0))$. If $\varphi$ is satisfiable, the truth tables differ, and a single valid circuit description cannot compute both functions; therefore these output strings differ. Computing and comparing the two skip outputs decides SAT in polynomial time. Hence $P=NP$.

For (1) implies (2), use Theorem 7.1b with the prefix-search rule that chooses the lexicographically least valid padded description. At the final prefix this rule chooses a circuit depending only on the complete truth table. Alternatively, canonicalize its final circuit by a separate prefix search. Given a succinct input $D$, the predicate that a candidate $C$ of size at most $n^2$ extends a description prefix and satisfies $\forall u\,C(u)=D(u)$ is in $\Sigma_2^P$. Under $P=NP$ the same bitwise search computes that canonical output in polynomial time. The streamed algorithm and this skip procedure have identical final outputs. ∎

**Boundary case.** If the task is merely to return some circuit of size at most $n^2$ for the truth table of an input circuit already promised to have at most $n^2$ gates, the input circuit itself is a valid answer. That succinct search relation is trivial to solve by copying. Accordingly T153 §5c cannot be used as a hardness claim with that literal definition; a canonical-output, minimum-size, or other explicitly nontrivial requirement is necessary. For the same reason the no-skip theorem is not a lower bound for arbitrary succinct search relations.

The equivalence proves a global obstruction, not an update-time obstruction. For example OR of a truth table has a one-bit state and constant-time updates, yet on succinct input it decides SAT. A deterministic exact count of ones uses $n+1$ state bits and polynomial update time, yet on succinct input yields #SAT. Consequently the missing implication is not Theorem 7.4 itself; it is a problem-specific construction that turns efficient streaming of Search-MCSP into efficient extensional skipping (or into a separate hierarchy-violating reduction). A generic statement of that form for all stream functions would already imply a collapse via OR, and must not be assumed.

### 7.6 Joint truth-table construction and the temporal cost correction

T154 §2 [P7] treats independent evaluation of all $2^n$ inputs as though it supplied a general lower bound on constructing a complete truth table. This inference is invalid. The distinction matters for graph sharing and for the cost of constructing the input to Search-MCSP.

Fix a uniform deterministic decider $A$ for a language $L$. Let $T_A(n)\ge 1$ be its worst-case running time on inputs of length $n$, and let $T_{\mathrm{tab}}(n)$ be the cost of a specified uniform procedure that emits the entire truth table in lexicographic order. In a sequential bit-output model any such procedure needs at least $\Omega(2^n)$ time. An independent-evaluation procedure exists with time $O(2^n(T_A(n)+n))$, including input enumeration and output. Thus, for the best attainable uniform table construction, the following are a universal output lower bound and an achievable upper bound, respectively:

$$
\Omega(2^n)\le T_{\mathrm{tab}}(n)\le O\big(2^n(T_A(n)+n)\big).
$$

Here the upper bound is existential: not every table producer attains it. If $T_A(n)\ge n$ or input generation is already charged, the right-hand expression is $O(2^nT_A(n))$. No product lower bound follows. The same qualification applies to building a joint computation DAG: its construction, evaluation and output must all be charged.

**Proposition 7.5 (Counterexample to the independent-evaluation lower bound).** Let $H\subseteq\{0\}^*$ be any decidable unary language with a fixed decider $M_H$ of running time $T_H(n)\ge n$ on $0^n$, with $T_H(n)\to\infty$. Define

$$
L_H(x)=\begin{cases}\chi_H(0^n),&x=0^n,\\0,&x\ne0^n,\end{cases}\qquad n=|x|.
$$

A decider for $L_H$ that checks whether the input is all zero and calls $M_H$ only in that case has worst-case time $\Theta(T_H(n)+n)$. A uniform joint table producer evaluates $M_H(0^n)$ exactly once, emits its answer at the first lexicographic position, and emits zeros at all remaining positions. A binary output counter can be incremented with amortized constant bit cost, giving total time $O(T_H(n)+2^n)$ in a standard sequential output model (or $O(T_H(n)+n2^n)$ with a naive counter). In the former model,

$$
\frac{T_H(n)+2^n}{2^nT_H(n)}=2^{-n}+T_H(n)^{-1}\longrightarrow0.
$$

Thus the product is not a necessary construction cost relative to the fixed decider. ∎

The example does not reduce the one hard evaluation of $H$, nor does it construct a hierarchy-violating reduction. It refutes only the claimed multiplicative lower bound. Conversely, from any fast uniform explicit table producer one obtains a fast single-input decider by extracting the requested position, with the input-address bookkeeping charged. For $L_*\notin E$, a uniform producer of its complete $n$-variable slices in time $2^{O(n)}$ is therefore itself impossible. A successful transfer must construct different, efficiently generated tables with a proved answer-recovery relation, or use a conditional speedup with all hypotheses justified.

**Lemma 7.6 (table-to-single transfer; PROVED).** For every uniform deterministic producer $P_L$ that emits the complete $n$-variable truth table of $L$ in lexicographic order within time $T_{\rm tab}(n)$, there is a decider for $L$ with time $T_{\rm single}(n)\le T_{\rm tab}(n)+O(n\,2^n)$ on a multitape machine. Hence
$$\max\big(\Omega(2^n),\,T_{\rm single}^{\min}(n)-O(n2^n)\big)\le T_{\rm tab}(n)\le O\big(2^n(T_{\rm single}(n)+n)\big).$$
*Proof.* On input $x$ of length $n$, run $P_L(1^n)$ while maintaining an $n$-bit position counter; return the emitted bit when the counter equals $x$. Counter maintenance costs $O(n)$ per emitted bit. ∎

**Proposition 7.6b (joint-computation routes collapse into G1; PROVED).** Let $L_*\notin E$. (i) By Lemma 7.6 no uniform producer of the slices of $L_*$ runs in time $2^{O(m)}$. (ii) Therefore any route through a jointly computed table must instead produce, within $2^{O(m)}$, tables of other functions and recover $L_*(x)$ from a Search-MCSP answer. That is exactly a reduction in the sense of Theorem 7.2, i.e. the open obligation G1. Shared DAGs, merging of equivalent states, and algebraic compression of transition families change only $T_{\rm tab}$ and $T_{\rm construct}$, which are bounded from below by (i). ∎

The surviving joint-computation question is whether a suitable family of related intermediate computations can be constructed and evaluated under the smaller time budget, without assuming the very circuit-existence or speedup statement to be proved. The accounting identity in §3.2 is applicable to a specified shared DAG, not to the optimal joint computation without a construction theorem.

## 8. Barriers and the nonrelativizing requirement

### 8.1 State size and local circuit complexity

A small state space need not have an efficiently computable uniform transition family. Conversely, a representation-dependent hard transition does not establish a lower bound against all algorithms. The extension-space theorem characterizes a nonuniform gate measure and therefore does not resolve these problems.

For a vector-valued function with $m$ inputs, $k$ AND gates and $\ell$ output coordinates, the affine factors and outputs can be realized using a total of $O((m+k+1)(k+\ell))$ ordinary bounded-fan-in gates. Conversely, every circuit in a fixed complete binary basis can be simulated by XOR–AND–constant gates with constant overhead per gate. Thus polynomial multiplicative complexity and polynomial circuit size are equivalent when input and output lengths are polynomial. This is a nonuniform equivalence.

Under the alternative, weaker-than-P=NP hypothesis NP ⊆ P/poly, fixed levels of PH have polynomial-size circuits: inductively simulate lower-level oracle calls with polynomial-size circuits supplied as advice, then use NP ⊆ P/poly. The PH oracle operations in [1] can consequently be replaced by small nonuniform circuits. An encoding-independent superpolynomial circuit-size lower bound for all corresponding streaming transition families would therefore imply NP ⊄ P/poly. The intended uniform streaming lower bound does not require that stronger conclusion.

### 8.2 Oracle obstruction

**Proposition 8.1.** Relative to a PSPACE-complete oracle $A$ (e.g. TQBF),

$$
\mathrm P^A=\mathrm{NP}^A=\mathrm{PSPACE}.
$$

*Proof.* PSPACE-completeness yields PSPACE ⊆ P^A. A polynomial-time deterministic oracle computation can be simulated in polynomial space by answering queries sequentially. A nondeterministic polynomial-time oracle computation can likewise be simulated in polynomial space using PSPACE algorithms for its queries and NPSPACE = PSPACE. The reverse inclusions follow from the class definitions. ∎

The deterministic time hierarchy continues to hold in the corresponding standard oracle-machine model. Thus a proof combining only statements that remain valid uniformly relative to arbitrary oracles cannot establish P ≠ NP. The streaming-compression construction of [1] has an oracle formulation; a proposed temporal reduction must be checked against the exact relativized circuit and oracle conventions. In particular, replacing Boolean circuits by unrestricted oracle gates can destroy assumptions used in a size bound or construction lemma.

This is an obstruction to fully relativizing proof chains, not an impossibility theorem for all extensions of UGR, UAF, USCCL or TACCL. The final proof must identify a substantive step that does not relativize.

### 8.3 Uniform circuit composition

Murray and Williams [2] establish nonrelativizing lower bounds for particular uniform circuit models using easiness amplification and general circuit composition. Their results provide a relevant precedent for connecting temporal block structure to uniform circuit lower bounds. The stated lower bounds have specific size and uniformity hypotheses; they cannot be substituted directly for B, which quantifies over every fixed polynomial update exponent.

The research question is whether a mathematically valid transfer from their composition setting to the streaming model can cover these arbitrary fixed exponents without enlarging the time parameter so much that the hierarchy gap is lost. No such transfer is established here.

### 8.4 The precise scope of the four-clock comparison

T153 §2 [P4] identifies a polynomial equivalence between uniform transition execution and uniform circuit construction followed by evaluation. The statement needs a common clocked model and a full-domain time bound (or an explicitly totalized transition). If the machine uses a polynomial number of steps and a polynomial-size configuration, the standard tableau circuit for one transition can be emitted uniformly in polynomial time. Conversely, if a uniform constructor emits a polynomial-size circuit in polynomial time, constructing it and evaluating its gates sequentially takes polynomial time and polynomial working space. Thus existence of a polynomial-resource implementation is preserved in both directions. This argument does not preserve a prescribed exact space bound or a prescribed polynomial exponent. The constructor and evaluator must be charged, including memory for the circuit.

This explains the difference between the fourth perspective and a new resource separation: both views coincide at the level of existence of polynomial-resource uniform implementations, but a fixed-index circuit family may be nonuniform or expensive to generate. Proposition 6.1 remains a valid separation of local circuit size from uniform family evaluation. It does not show that an optimal correct Search-MCSP algorithm must incur such a gap.

### 8.5 Exact literature constraints on easiness amplification

The full CCC 2017 paper [2] gives the following relevant, distinct statements:

- Definition 1 and §2: circuit iteration and general circuit composition.
- Theorem 2 (§1.1, p. 8:3; proof in §3): for fixed $0<\varepsilon<1$, general composition of $n^\varepsilon$ circuit copies lacks logarithmic-space-constructible circuits of size $n^{1+o(1)}$. This is explicitly nonrelativizing.
- Lemma 4 (§3): nearly linear-size circuits for the stated composition problem imply nearly linear-size circuit simulations of bounded-space computations over larger polynomial time budgets. Its hypotheses constrain both composition circuit size and space.
- Theorem 14 (§2): an almost-linear-time reduction from time $n^{1+\varepsilon}$ to the corresponding general circuit-composition problem.

The key missing premise is an efficient, uniform composition construction of the requisite size. A Search-MCSP algorithm retrieves a circuit when one exists; it does not ensure that a long composition has a small circuit. Even if a polynomial-size composition circuit were known, the fixed near-linear bound of Theorem 2 would not automatically apply. Neither padding nor the choice of a larger exponential horizon can be invoked without checking the new input length and uniformity. This is the exact limitation on importing [2] into Theorem 7.2, not a claim that the CCC result is incorrect.

Williams [7] supplies additional fixed-exponent uniform lower bounds. The abstract already distinguishes a language depending on the exponent from a single problem that resists every exponent; the full proof is not imported here. The locality results of [8] provide a further comparison for small-fan-in oracle gates. We use only the explicit oracle obstruction in Proposition 8.1 and the following elementary specialization, not an unverified universal locality theorem.

**Proposition 8.2 (Explicit oracle stress test).** With access to TQBF, the ordinary-circuit prefix predicate $Q$ of §7.1.1 and its prefix reconstruction can be evaluated within polynomial space and polynomial oracle-update time.

*Proof.* $Q\in\Sigma_2^P\subseteq PSPACE$, and TQBF is PSPACE-complete under polynomial-time reductions. Replace each prefix decision by its reduction and one oracle query. The number and lengths of queries are polynomial and the prefix invariant is unchanged. ∎

The deterministic oracle time hierarchy continues to hold. Thus any proposed temporal reduction whose correctness, time bounds and source hardness remain valid for the corresponding relativized hierarchy language would imply a contradiction in this oracle world. Such a reduction must use a genuinely nonrelativizing step. This argument excludes a proof composed exclusively of relativizing steps; it does not exclude arbitrary new mathematical uses of the existing representations.

### 8.6 T154: the nonrelativizing composition step and its missing premise

The full-text analysis in T154 §1 [P7] identifies three ingredients of the proof of [2, Theorem 2]: (i) temporal block decomposition and completeness of general circuit composition (Theorem 14, pp. 8:10–8:11); (ii) easiness amplification through repeated composition on small configurations (Lemma 4, pp. 8:11–8:13); and (iii) compression of the uniform generator via advice, followed by a time-hierarchy contradiction (proof of Theorem 2, pp. 8:13–8:14). The nonrelativizing ingredient is Lemma 4, as discussed by the authors and in their fixed-exponent oracle construction (Appendix A, Theorem 19, pp. 8:19–8:20). The amplification uses a fixed number of iterations for each fixed polynomial exponent. Neither its size bound nor the advice argument has been transferred to arbitrary polynomial update exponents in B.

**Proposition 8.3 (Corrected T154, Theorem 8).** Let $t$ be a time-constructible superpolynomial function, in the sense that $t(n)/n^c\to\infty$ for each fixed $c>0$. Let $F\in FP^{\Sigma_3^P}$ be a fixed total function. If every language in $\mathrm{DTIME}(t)$ has a polynomial-time Turing reduction to $F$, then $P\ne NP$.

*Proof.* Suppose $P=NP$. The polynomial hierarchy collapses to P, and $F\in FP$. Simulating any of the stated reductions yields $\mathrm{DTIME}(t)\subseteq P$. This contradicts the deterministic time hierarchy: for example, the standard hierarchy theorem with larger time bound $t$ and smaller bound $\lfloor\sqrt{t}\rfloor$ yields a language in $\mathrm{DTIME}(t)$ not in $\mathrm{DTIME}(\lfloor\sqrt{t}\rfloor)$, since the smaller bound times its logarithm is $o(t)$. Every polynomial running time is eventually bounded by $\lfloor\sqrt{t}\rfloor$, so $P\subseteq\mathrm{DTIME}(\lfloor\sqrt{t}\rfloor)$. Equivalently, one can diagonalize against clocked polynomial-time machines with the larger time budget. This is a contradiction. ∎

The correction is essential: there is no fixed $c$ with $P\subseteq\mathrm{DTIME}(n^c)$. The repository patch [P8] replaces that invalid assertion and specifies the reduction quantifiers. Proposition 8.3 explains why assigning unrestricted superpolynomial-time completeness to a single PH-computable merge operation already asks for a separation. It does not show that the full sequence of streaming updates has no other useful temporal reduction.

**Missing easiness premise.** Let $\neg B$ assert the existence of an efficient ordinary Search-MCSP streamer. It guarantees the ability to find a circuit within the prescribed budget when one exists, not the existence of a small circuit for a general composed computation. In particular it does not entail the near-linear nonuniform existence hypothesis of [2, Lemma 4] by definition. Thus the specific three-ingredient transfer attempted in T154 does not close. The table-construction cost cannot be used to dismiss every alternative joint construction, as §7.6 establishes. A new valid implication from $\neg B$ to a suitable easiness premise, or a different nonrelativizing transfer, would still be needed.

### 8.7 Restricted alternating-time calculation and reduction boundaries

T154 §3 considers a specific alternating-simulation estimate, conditional on its time-space and simulation hypotheses. If a computation of time $2^{n^2}$ and space $2^{O(n)}$ is simulated in $2k$ alternating phases with base time $2^{n^2/k+o(n^2)}$, and the subsequent deterministic simulation raises that time bound to the power $c^{2k}$, its resulting exponent is $(c^{2k}/k)n^2+o(n^2)$. A strict exponent improvement in this calculation requires $c<k^{1/(2k)}$. For positive integer $k$,

$$
\max_{k\ge 1}k^{1/(2k)}=3^{1/6}\approx1.20094.
$$

*Proof of the numerical maximum.* The logarithm of the expression is $\log k/(2k)$. Its derivative for positive real $k$ is $(1-\log k)/(2k^2)$, so the maximum on the reals is at $e$. On the integers it suffices to compare $k=2,3$ (and $k=1$); $3^{1/6}>2^{1/4}$ follows from $3^2>2^3$. ∎

This is a limit of the stated simulation estimate, not a universal bound on alternation trading and not an unconditional SAT lower bound. The required alternating-time inclusion, its conversion costs, and the time-space hierarchy instance must be justified before using the calculation for a machine lower bound. The fixed-exponent issue is not repaired by adding more exponential horizons.

For reductions of the forms examined in T154 §4, the following scoped observations hold:

- **Polynomial-length explicit tables.** If the table length is $N=\operatorname{poly}(m)$ in the source length $m$, bounded ordinary Search-MCSP with $s=(\log N)^2$ is deterministically solvable by candidate enumeration in $N2^{O(\log^2N\log\log N)}=2^{\operatorname{polylog}(m)}$ time. A polynomial-time reduction of SAT to this problem would therefore imply $NP\subseteq QP$. This is an unknown consequence, not a proof of impossibility.
- **Succinctly specified tables.** When each bit is computable uniformly in polynomial time from the source input and its address, the existence of an equivalent bounded circuit is an existential-universal predicate in PH. With a fixed polynomial description bound in the source length, the search can be performed by prefix queries in $FP^{\Sigma_2^P}$. A hardness claim for a hierarchy language would require additional justification; the promised arbitrary-output search relation in §7.5 must not be confused with canonical or minimum-size output.
- **Sequentially generated tables.** The generation cost and all downstream processing must be charged as in §10.2. A polynomial-space generator alone does not ensure the required time bound. Short $\Sigma_3$ queries give the MMW oracle upper bound, not an unconditional speedup for arbitrary small-space computations.

These cases are not a proved exhaustive classification of all possible reductions. In particular, the statement that $\Sigma_k E\ne E$ for a fixed $k$ implies $P\ne NP$ follows by padding; a strict logical separation in strength between the two conjectures has not been established here. An asserted hierarchy transfer may require such a separation, but the assertion is not a general necessity theorem for every EXPTIME approach.

**Open obligation OBL-154b.** T154 leaves unresolved the applicability of the cited SAT time-space lower-bound methods to machines equipped with short $\Sigma_3$ queries. Neither the primary proofs nor a valid parameter-preserving reduction settling that question have been supplied in the reported review. Proposition 8.2 remains the explicit oracle test used in this manuscript. No affirmative or negative answer to OBL-154b is claimed.

## 9. Algebraic representation stress test: positive exact-one satisfiability

Consider a positive exact-one instance with distinct variables in each three-variable clause. Let $A$ be its integer clause-incidence matrix and $x\in\{0,1\}^v$. Satisfaction is equivalent to $Ax=\mathbf1$ over the integers.

Over $\mathbb F_2$, clause parity alone admits both one and three true variables. On the affine parity solution space, imposing one pair-product equation per clause excludes the all-one assignment on that clause. Over $\mathbb F_3$, the linear equation already forces exactly one true variable provided that the variables remain Boolean, because among the possible integer sums $0,1,2,3$ only $1$ is congruent to $1$ modulo $3$.

**Proposition 9.1 (Modular inconsistency certificate).** If there exists a vector $\lambda$ over $\mathbb F_3$ such that

$$
\lambda^\top A=0,\qquad \lambda^\top\mathbf1\ne0,
$$

then the exact-one instance is unsatisfiable.

*Proof.* Multiply the necessary modular clause equations by $\lambda^\top$. The left side is zero and the right side is nonzero. ∎

The T150 counting family $\mathrm{CNT}_r(p)$ contains $p$ positive-side clauses and $p-r$ negative-side clauses. Each of $r$ special variables occurs three times on the positive side and nowhere on the negative side. Every other variable occurs once on each side. Subtracting the negative-side clause equations from the positive-side equations yields the integer identity

$$
3\sum_{i=1}^r z_i=r.
$$

When $3\nmid r$, the instance is unsatisfiable. The same contradiction is a modular certificate of Proposition 9.1. It is detected by ordinary modular Gaussian elimination without a special-purpose recognition rule for this family.

The internal T150 note reports saturation without refutation for the particular instance CNT2_p36_s0 (104 variables) under its T149/T150 mechanisms. This is a reported experimental limitation of those implementations, not a general lower bound for exact-one SAT. Subsequent T151 reports describe successful modular certificates for this family. No numerical experiment is used as a premise of the EXPTIME transfer.

For the nonlinear coupling rule used in T150,

$$
PQ=Q(aP)+P((1+a)Q)
$$

holds in characteristic two. Its reported width inequality $w_{\rm new}\le w_1+w_2-2$ rules out width growth when both input widths are at most two. It does not imply width monotonicity for arbitrary initial widths; the proof and admissibility of any wider composition require separate analysis.

This example motivates representation-aware analysis. It neither implies a new general proof system nor establishes that modular coupling can overcome relativization or yield a time-hierarchy contradiction.

## 10. Central proof obligation and dependency structure

The remaining objective of the EXPTIME route is a nonrelativizing reduction satisfying Theorem 7.2, or a separate sufficient transfer with equally explicit resource accounting. The reduction must exploit the semantics of ordinary computation, not just the numerical size of a graph or the formal separation of time horizons.

The following dependency structure distinguishes unconditional results from the open step:

```mermaid
flowchart TD
  A[Deterministic time hierarchy: fixed L outside E]
  B[UGR / UAF: explicit model and representation assumptions]
  C[USCCL / TACCL: proved accounting identities]
  D[Four resource perspectives and uniform construction]
  E[Nonrelativizing temporal transfer - OPEN]
  F[MMW: P = NP implies efficient streaming Search-MCSP]
  G[Uniform E-time decision for L - CONDITIONAL]
  H[Contradiction and P != NP - CONDITIONAL]
  A --> E
  B --> E
  C --> E
  D --> E
  E --> G
  F --> G
  G --> H
  A --> H
```

Only proved model-specific propositions enter the graph as established premises. The graph does not assert that the listed internal frameworks collectively imply the open transfer.

### 10.1 Proof dependency audit

The principal chain is the following. Write $H$ for $P=NP$ and $B$ for the universal streaming lower bound.

| ID | Exact statement | Dependencies | Status |
|---|---|---|---|
| A1 | A fixed language $L_*\in\mathrm{DTIME}(2^{m^2})\setminus E$ exists. | Classical deterministic time hierarchy; §2 | Proved / cited classical theorem |
| A2 | $H\Rightarrow E=NE$ and $EXP=NEXP$. | Padding; Proposition 2.1 | Proved |
| A3 | $H\Rightarrow\neg B$. | [1, Thm. 1.3]; independently specialized in Theorem 7.1b | Proved |
| A4 | $B\Rightarrow P\ne NP$. | Contrapositive of A3 | Proved |
| A5 | Under $H$, not every accepting tableau of $L_*$ has a circuit of size $2^{O(m)}$ for any fixed chosen exponential budget. | Theorem 7.3 | Proved, conditional on H |
| A6 | $H$ iff some deterministic correct explicit Search-MCSP algorithm has an output-specific polynomial-time skip algorithm. | Theorem 7.4; precise promise and canonical output | Proved |
| A7 | $B$ fails in the TQBF-relative model while a corresponding time hierarchy holds. | Proposition 8.2; oracle hierarchy | Proved, relative model |
| A8 | A reduction satisfying every condition of Theorem 7.2 implies $B$ and therefore $P\ne NP$. | A1, uniform simulation of a hypothetical efficient streamer | Proved implication |
| A9 | Arbitrary polynomial-space implementations can have PH-hard care-set reachability in the sense of Proposition 6.3. | T153 Proposition 3a, corrected; explicit TQBF projection | Proved implication; no universal reachability bound |
| A10 | Hierarchy-hardness of a fixed PH function as in Proposition 8.3 implies $P\ne NP$. | T154 Theorem 8, corrected; time hierarchy | Proved implication; hardness premise open |
| A11 | Independent evaluation is an achievable upper bound, not a general product lower bound for table construction. | Proposition 7.5 and §7.6 | Proved in the stated output model |
| G1 | Existence of that reduction, or another sufficient nonrelativizing temporal transfer. | No established derivation | **OPEN** |
| G2 | An easiness consequence of $\neg B$ sufficient for the actual hypotheses of [2, Lemma 4]. | T154 §2, §7 | **OPEN**; one possible route to G1 |
| G3 | SAT time-space lower-bound transfer with short PH oracle queries and the necessary reduction. | T154 OBL-154b; §8.7 | **OPEN**; not needed by all routes |

A8 follows directly by assuming $\neg B$ and simulating the promised subroutine within the reduction's resource bounds; the resulting $E$ algorithm contradicts A1. Combining A8 and A4 yields the target theorem **only if G1 is proved**. A5 does not supply G1. A6 supplies a different equivalent formulation of the separation, not a proof of it. None of the representation/accounting theorems supplies G1. G2 and G3 are candidate sufficient routes only if their full quantitative and logical transfers are proved; neither is a necessary condition for all conceivable proofs.

### 10.1b Bidirectional search: complete list of sufficient contradiction premises (v0.4)

Write $H$ for P = NP. Forward closure of $H$ with proved consequences: PH = P; $\Sigma_kE=E$ for fixed $k$; E = NE; EXP = NEXP; $\neg B$ [1, Thm 1.3]; a skippable canonical Search-MCSP algorithm (Thm 7.4); tableau incompressibility (Thm 7.3); EXP $\not\subseteq$ P/poly [cited: Kannan 1982 / Karp–Lipton–Meyer]. A contradiction needs a proved statement $F$ with $H\Rightarrow\neg F$. Backward search over all premises $F$ that the research graph and the literature above supply:

| $F$ | Contradicts | Class of the open part | Status |
|---|---|---|---|
| F1: reduction of Theorem 7.2 | $\neg B$ + hierarchy | the central reduction | **OPEN = G1** |
| F2: $L_*\in NE$ (NE verifier) | E = NE | NE ≠ E; stronger than P ≠ NP [cited: Hartmanis–Immerman–Sewelson] | OPEN, stronger target |
| F3: $L_*\in\Sigma_kE$ | $\Sigma_kE=E$ | OBL-3C (T124); fails relative to TQBF | OPEN, stronger target |
| F4: tableau circuits of $L_*$ of size $2^{O(m)}$ | Thm 7.3 | circuit **upper** bound for $2^{m^2}$-time computations | OPEN, major unknown upper bound |
| F5: B | $\neg B$ | central obligation T127.B(b)/(40a); sub-routes G2, G3, corrected T153 §5c, T154 Prop 14b | OPEN |
| F6: no correct algorithm is skippable | Thm 7.4 | equivalent to P ≠ NP | **circular — excluded** |
| F7: EXP ⊆ P/poly | Kannan / KLM | major upper bound, believed false | OPEN, excluded as route |
| F8: PRF in SIZE($n^2$) secure against poly-time distinguishers | $\neg B$ ⇒ natural property | cryptographic assumption, implies P ≠ NP | OPEN, stronger |

Joint-computation routes collapse into F1 by Proposition 7.6b. Every row is open, circular, or a stronger or major-upper-bound statement. The shortest remaining open premises are **G1** (F1) and **G2** (the easiness premise of [2, Lemma 4] from $\neg B$). *Correction (owner 2026-11-30):* G1 is **not** shown to be no stronger than P ≠ NP. **Proposition 10.1c.** If G1 holds with a $2^{O(m)}$-time reduction making Search-MCSP calls on tables with $n=O(m)$ variables, then $L_* \in \Sigma_k\mathsf{E}$ for a fixed $k$, hence $\Sigma_k\mathsf{E}\neq\mathsf{E}$ (OBL-3C). *Proof.* Replace each call by the MMW oracle algorithm (Σ₃SAT queries of length $\tilde O(n^2)$); existentially guess all $2^{O(m)}$ answers, universally choose one query and verify its answer in Σ₃/Π₃; the simulation runs in time $2^{O(m)}$ with $O(1)$ alternations. Since $L_*\notin\mathsf{E}$, $\Sigma_k\mathsf{E}\neq\mathsf{E}$. ∎ Consequently G1 is at least as strong as OBL-3C and must be non-relativizing ($\Sigma_3\mathsf{E}^{TQBF}=\mathsf{E}^{TQBF}$). The strength of G2 relative to P ≠ NP is uncharacterized (OPEN). Parallel directions D1–D8: `/root/contracts/PNP-001-FINAL-SYNTHESIS-G1-G2-2026-11-30.md` (ledger seq 20417–20424). This table is the result of the backward search over the documented premises; it does not exclude premises not yet formulated.

### 10.2 Mandatory quantitative proof certificate

Any proposed completion must specify a fixed source language and machine, a uniform reduction, and the following bounds in terms of the **original** source input length $m$:

$$
T_{\rm complete}(m)\le T_{\rm prep}(m)+T_{\rm emit}(m)+\sum_{j=1}^{k(m)}(T_{\rm init,j}+N_j U_j+T_{\rm out,j})+T_{\rm recover}(m).
$$

Here $N_j=2^{n_j}$ and $U_j$ is a worst-case update bound, not an amortized oracle-query count. A reduction using explicit streams must satisfy $\sum_jN_j\le2^{O(m)}$ and $n_j=O(m)$. If it bypasses explicit streams, it must prove the bypass's correctness and cost rather than silently using the no-skip conclusion as a premise. It must also pay for any compact representation, any witness construction or verification, and any re-encoding. A polynomial factor in $m$ or in $n_j=O(m)$ is admissible in $E$; a factor of $2^{m^2}$ is not. Any constant exponent must be independent of $m$.

A completed proof must name the exact step that fails under the relativization in Proposition 8.2, with a mathematical reason why the ordinary model permits that step. Merely labelling an identity nonrelativizing is insufficient. Neither a fixed-polynomial lower bound nor a lower bound for one encoding discharges the universal quantifier over algorithms in B.

### 10.3 Final proof slot (not yet established)

**Target theorem:** $\mathrm P\ne\mathrm{NP}$.

**Required additional lemma:** Exhibit and prove the nonrelativizing temporal reduction of Theorem 7.2, or another implication sufficient for B. State its machine model, uniformity, source and target length parameters, construction costs, certificate semantics, and worst-case time bounds.

**Conditional completion:** Once this lemma is proved and independently validated, Theorem 7.2 supplies the contradiction. Until then, the target theorem is not a theorem of this manuscript.

## 11. Conclusion

The algebraic accounting identities rigorously separate output-space growth from auxiliary dimensions and local nonlinearity from uniform execution. They clarify why static representation measures do not automatically yield the lower bound required by the streaming compression approach. The deterministic exponential time hierarchy supplies a secure starting point, while the required nonrelativizing temporal transfer remains an unresolved mathematical obligation. T154 identifies why the particular easiness-amplification transfer fails, rather than a theorem ruling out every future temporal argument. The corrected hierarchy quantifiers, explicit reachability projection, and joint-construction accounting remove specific invalid or underspecified inferences without closing the central obligation. Establishing that transfer, rather than adding further restricted-model benchmarks, is the central objective of the programme.

## References

1. Dylan M. McKay, Cody D. Murray, and R. Ryan Williams. *Weak Lower Bounds on Resource-Bounded Compression Imply Strong Separations of Complexity Classes*. Proceedings of STOC 2019, 11 pages. [DOI 10.1145/3313276.3316396](https://doi.org/10.1145/3313276.3316396); [author-hosted full text](https://people.csail.mit.edu/rrw/MCSP-MKTP-stoc19.pdf). §1.1, Thms. 1.2–1.3 (PDF p. 2); §4, Algorithm 1 and Thm. 4.1 (PDF p. 8); §5, proof of Thm. 1.3. Statements and PDF pages checked.
2. Cody D. Murray and R. Ryan Williams. *Easiness Amplification and Uniform Circuit Lower Bounds*. CCC 2017, LIPIcs 79, 8:1–8:21. [DOI 10.4230/LIPIcs.CCC.2017.8](https://doi.org/10.4230/LIPIcs.CCC.2017.8); [publisher full text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol079-ccc2017/LIPIcs.CCC.2017.8/LIPIcs.CCC.2017.8.pdf). Definition 1, Theorem 2 (p. 8:3), Lemma 4, Theorem 14, §3 and Appendix A. Relevant statements checked in the preceding draft; T154 reports reading the full original paper, including Lemma 4, Theorems 2 and 14, and Appendix A, Theorem 19. The detailed analysis in §8.6 is attributed to that record. No new extension of their proof is claimed.
3. Joan Boyar, René Peralta, and Denis Pochuev. *On the Multiplicative Complexity of Boolean Functions over the Basis (AND, XOR, 1)*. Theoretical Computer Science 235(1), 43–57 (2000). [DOI 10.1016/S0304-3975(99)00182-6](https://doi.org/10.1016/S0304-3975(99)00182-6). Bibliography and definition checked; full-text priority comparison pending.
4. Joan Boyar and Magnus Gausdal Find. *Multiplicative Complexity of Vector Valued Boolean Functions*. Theoretical Computer Science (2018), pp. 36–46. [Publisher record](https://www.sciencedirect.com/science/article/pii/S0304397518301208); [arXiv:1407.6169](https://arxiv.org/abs/1407.6169). Bibliography checked; full-text priority comparison pending.
5. Theodore Baker, John Gill, and Robert Solovay. *Relativizations of the P =? NP Question*. SIAM Journal on Computing, 4(4), 1975. [doi:10.1137/0204037](https://doi.org/10.1137/0204037).
6. Juris Hartmanis and Richard E. Stearns. *On the Computational Complexity of Algorithms*. Transactions of the American Mathematical Society, 117, 1965. [Full text](https://www3.risc.jku.at/people/schreine/courses/compcomp/HartmanisStearns1965.pdf). Classical time hierarchy background.
7. Ryan Williams. *Uniform Circuits, Lower Bounds, and QBF Algorithms*. ECCC TR12-059 (2012). [Report and abstract](https://eccc.weizmann.ac.il/report/2012/059/). Cited for the fixed-exponent uniformity distinction; full proof not imported.
8. Lijie Chen, Shuichi Hirahara, Igor C. Oliveira, Jan Pich, Ninad Rajgopal, and Rahul Santhanam. *Beyond Natural Proofs: Hardness Magnification and Locality*. ITCS 2020, LIPIcs. [DOI 10.4230/LIPIcs.ITCS.2020.70](https://doi.org/10.4230/LIPIcs.ITCS.2020.70); [arXiv:1911.08297](https://arxiv.org/abs/1911.08297). Context for locality; not used as an unproved premise.
9. F. C. Hennie and R. E. Stearns. *Two-Tape Simulation of Multitape Turing Machines*. Journal of the ACM (1966). [Full text](https://www.khoury.northeastern.edu/home/viola/classes/papers/HennieStearns66.pdf). Standard time-hierarchy simulation background.

## Appendix A. Internal provenance and verification register

| Research record | Use in this draft | Status |
|---|---|---|
| T150, 29 November 2026 | Counting family, coupling identity, width limitation | Original Markdown available; mathematical counting argument reproduced; experimental claims attributed |
| T151 | Modular certificates and characteristic transfer | Reported results and supplied test artifacts; no new run performed for this draft |
| T152, 30 November 2026 | Extension spaces, $M=D+J$, restriction bound, temporal balance, nonuniformity | Original Markdown available; core arguments rewritten in Sections 4–5 |
| T153, 30 November 2026 | Uniform temporal transfer, oracle obstruction, four-clock interpretation, care-set reachability | Original export retrieved; §6.2 incorporates corrected Proposition 3a from [P8], with a bounded-time absorbing-state construction. Corrections to §5c remain explicit. |
| T154, 30 November 2026 | Failed composition transfer, hierarchy-hardness criterion, restricted exponent calculation, reduction cases | Original export retrieved [P7]; corrected Theorem 8 from [P8]. §§7.6 and 8.6–8.7 qualify overgeneralized cost and method claims. B remains open. |
| v0.4 corrections, 30 November 2026 | T153 §5c vacuous under the promise $|D|\le n^2$, corrected to $|D|\le n^3$; T154 §2 multiplicative table-cost bound replaced by Lemma 7.6; §10.1b added | Corrections in research notes, synced to the research graph; NOT REVIEWED by CherryMe |
| CherryMe Mission 18 | Independent-review attempt on T153/T154 | Reported review unconfirmed; two corrections incorporated and their commit retrieved; W6 objection unresolved. No full independent proof certification. |
| CherryMe Mission 19 (first run) | Assigned: check X1–X4 (v0.4 corrections) | **REVIEW_FAILED, NOT REVIEWED.** None of X1–X4 examined; only an unrelated parity toy computation. A failed review is not a refutation and not a confirmation; rerun once pending. Mission 18 objections W2/W6/W7 without stated failing line likewise count as unsubstantiated, not as refutations. |
| CherryMe Mission 19 (rerun) | Same assignment | **REVIEW_FAILED, NOT REVIEWED** again (all claims UNKNOWN). Not a refutation. |
| v0.5 / T155, 30 November 2026 | §6A added (central three-clock direction); T124 §3 corrected (Prop 6A.3) | Derived personally by Claude (Opus 5.5); NOT independently reviewed. |
| v0.6 / T156, 30 November 2026 | §6B added (Lemma 6B.1 unrestricted space, Corrections A–C, Thm 6B.3, OBL-156); §6A cost table and Prop 6A.6 corrected | Derived personally by Claude (Opus 5.5); NOT independently reviewed. |
| v0.7 / T157, 30 November 2026 | §6C added (extension operator, EF relation, growth law, consistency theorem, semantic identification, P157) | Derived personally by Claude (Opus 5.5); NOT independently reviewed. |
| v0.8 / T158, 30 November 2026 | §6D added (Rule 90 exact OBDD count; Hashlife residual-function law; P157-Q and t-first form refuted; Lemma 6C.10 gap closed) | Derived personally by Claude (Opus 5.5); NOT independently reviewed |
| v0.9 / T159, 30 November 2026 | §6E added (verified scope of Thm 6D.3 with explicit exponents; accepting-input bound; generator equivalence; rank vs count; P159-TT; constructive collapse; certified access form); T158 relativization remark withdrawn | Derived personally by Claude (Opus 5.5); NOT independently reviewed |
| v0.10 / T160, 30 November 2026 | §6F added (recovered Exact-One/TEOSC foundations; LP exactness; Σ2 Farkas certified access; OBL-160; exact failing propositions; D-018 formal status corrected) | Derived personally by Claude (Opus 5.5); NOT independently reviewed |
| v0.11 / T161, 30 November 2026 | §6G added (local forcing certificates: soundness, Σ2 form, sandwich NE[n³/2] ⊆ LFC ⊆ Σ2E, exact position of OBL-161); §6F Props 6F.3/6F.4/6F.7 withdrawn after owner review | Owner definition + Claude (Opus 5.5) derivation; NOT independently reviewed |
| v0.12 / T162, 30 November 2026 | §6H added (relational forcing certificates: soundness, strict local gain, semantics, Σ2E[n³/3] ⊆ LFC, format independence sandwich); §6G "no OR-shortcut" withdrawn | Owner rule + Claude (Opus 5.5) derivation; NOT independently reviewed |
| v0.13 / T163, 30 November 2026 | §6I added (WRFC Σ3 form; sparse diagonaliser; overhead elimination; universality reduction to tally speedup; gap τ2^{1/(2j)}; OBL-163) | Derived personally by Claude (Opus 5.5); NOT independently reviewed |
| v0.14 / T164, 30 November 2026 | §6J added (owner event representation verified; Σ2 form; equivalence with OBL-155; universality transfer; no uniform derivation) | Owner derivation + Claude (Opus 5.5) verification; NOT independently reviewed |
| v0.15 / T165, 30 November 2026 | §6K added (owner interval interface algebra verified; interface-count law Thm 6K.1/Cor 6K.2; T163 corrections; OBL-165 open) | Owner derivation + Claude (Opus 5.5) verification |
| v0.16 / T166, 30 November 2026 | §6L added (owner contiguity, descent, memory conditions A/B verified; sweep reduction to one temporal string) | Owner derivation + Claude (Opus 5.5) verification |
| v0.17 / T167, 30 November 2026 | §6M added (owner temporal integration and TT rule verified; TT-closure in sweep form; NE form of the TT route) | Owner derivation + Claude (Opus 5.5) verification |
| v0.18 / T168, 30 November 2026 | §6N added (owner joint event tensor verified; NE form for arbitrary one-tape machines; TT rank as linear relaxation of Hashlife) | Owner derivation + Claude (Opus 5.5) verification |
| v0.19 / T169, 30 November 2026 | §6O added (owner order-independent TT bound verified; OBL-167/168 refuted for universal diagonalisers; OBL-166 ⇒ E ⊆ i.o.-SIZE(2^{O(√N)})) | Owner derivation + Claude (Opus 5.5) verification |
| v0.20 / T170, 30 November 2026 | §6P added (OBL-168 ⇔ P159-TT; P159-TT refuted for universal D over every field; compatible quotients = partition+restriction) | Owner derivation + Claude (Opus 5.5) |
| v0.21 / T171, 30 November 2026 | §6Q added (owner a.e. form of Thm 169.1; T169 layout correction; acceptance route ⇔ DTIME(2^{n²}·n) ⊆ Σ_kE) | Owner derivation + Claude (Opus 5.5) |
| v0.22, 30 November 2026 | §6R added (single obligation OBL-Ω; non-unique derivations; construction-cost and Thm 6Q.2 corrections) | Owner + Claude (Opus 5.5) |
| v0.23 / T172, 30 November 2026 | §6S added (owner backward refutation verified; adjoint/IPS form; duality with LFC/RFC) | Owner derivation + Claude (Opus 5.5) |
| v0.24 / T173, 30 November 2026 | §6T added (owner F_3 coefficient extraction verified; verifier-class condition) | Owner derivation + Claude (Opus 5.5) |
| v0.25 / T174, 30 November 2026 | §6U added (owner F_3 local elimination verified; partial-contraction lemma; three faces of one Σ2 certificate) | Owner derivation + Claude (Opus 5.5) |
| v0.26 / T175, 30 November 2026 | §6V added (owner telescoping identity and subgraph elimination verified; point dichotomy; OBL-Ω final form) | Owner derivation + Claude (Opus 5.5) |
| v0.27 / T176, 30 November 2026 | §6W added (owner exact F_3 aggregation verified; equivalence with Σ3 form; no reduction) | Owner derivation + Claude (Opus 5.5) |
| v0.28 / T177, 30 November 2026 | §6X added (owner closure/rank verified; owner corrections to §6V accepted; rank from addresses; certificates as inductive invariants) | Owner derivation + Claude (Opus 5.5) |
| v0.29 / T178, 30 November 2026 | §6Y added (owner temporal activation verified; equivalence with (S_u,ρ_u); reduction to S_u membership) | Owner derivation + Claude (Opus 5.5) |
| v0.30 / T179, 30 November 2026 | §6Z added (owner bidirectional invariants and block checks verified; seam = forward invariant; 2^k into ∀ block; slab form of OBL-Ω) | Owner derivation + Claude (Opus 5.5) |
| v0.31 / T179 addendum, 30 November 2026 | Addendum 6Z (owner universal boundary certification verified; boundary consistency condition; case split adds no power) | Owner derivation + Claude (Opus 5.5) |
| v0.32 / T180, 30 November 2026 | §6AA added (owner cut reduction and transversal criterion verified, 52488 checks reproduced; owner corrections to §6Z accepted) | Owner derivation + Claude (Opus 5.5) |
| v0.33 / T180 addendum, 30 November 2026 | Addendum 6AA (owner witnessed cut predicates verified; enumeration reproduced) | Owner derivation + Claude (Opus 5.5) |
| v0.34 / T181, 30 November 2026 | §6AB added (owner affine cut reduction verified, 16384 checks reproduced; AND-gate lemma; Σ2 format) | Owner derivation + Claude (Opus 5.5) |
| v0.35 / T181 addendum, 30 November 2026 | Addendum 6AB (owner affine preimage decomposition verified, 417792 checks reproduced; chain normalisation; choice word as trace information) | Owner derivation + Claude (Opus 5.5) |
| v0.36 / T182, 30 November 2026 | §6AC added (invariant-induced multipliers in Z(x); invariant checks as the global constraint) | Claude (Opus 5.5) |
| v0.37 / T183, 30 November 2026 | §6AD added (owner explicit certificate and complete syzygies; residual theorem; exact failure point; sign correction of §6V/§6AC) | Owner + Claude (Opus 5.5) |
| v0.38 / T183 audit, 30 November 2026 | §6AD wording corrected after audit (Thm 6AD.1 elementary; Cor 6AD.3 algebrization part heuristic) | Claude (Opus 5.5) |
| v0.39 / T183 correction, 30 November 2026 | Cor 6AD.2 weakened (owner review): residual invariance does not imply equal verification cost; open statement stated as CertCost bound | Owner + Claude (Opus 5.5) |
| v0.40 / T183 §8, 30 November 2026 | Lemma 6AD.4 (sensitivity lower bound); owner brute-force sweep reproduced; 4-gate exhaustive extension | Owner (archive) + Claude (Opus 5.5) |
| v0.41 / T183 §9, 30 November 2026 | Lemmas 6AD.5–6AD.6: blow-up/colouring route assessed (DP route impossible for $D_U$; compact colouring = trace route) | Owner (route) + Claude (Opus 5.5) |
| v0.42 / T183 §10, 30 November 2026 | Thm 6AD.7 (owner: min support = transversal number, explicit-support verifier); Lemma 6AD.8 (explicit supports refuted for $D_U$ via parity machine) | Owner + Claude (Opus 5.5) |
| v0.43 / T183 §11, 30 November 2026 | Example 6AD.9 (owner chain: exponential support, poly(n) verification); Lemma 6AD.10 (potentials forced on honest-suffix points) | Owner + Claude (Opus 5.5) |
| v0.44 / T183 §12, 30 November 2026 | Example 6AD.11 (owner toggle chain); Lemma 6AD.12 (cut-local potentials force ⊕-compression) | Owner + Claude (Opus 5.5) |
| v0.45 / T183 §13, 30 November 2026 | Example 6AD.13 (owner mirror-pair certificate; outcome forced by symmetry); Remark 6AD.14 (relativized parity barrier) | Owner + Claude (Opus 5.5) |
| v0.46 / T183 §14, 30 November 2026 | Rule search K1 (typed pair-local uniform rules) refuted at G=6 for non-forced parity | Claude (Opus 5.5) |
| v0.47 / T183 §15, 30 November 2026 | Remark 6AD.14 made explicit (owner: black-box parity bound for arbitrary local witnesses) | Owner + Claude (Opus 5.5) |
| v0.48 / T183 §16, 30 November 2026 | Remark 6AD.15 (owner white-box generator decomposition; exact checks; open compactness statement) | Owner + Claude (Opus 5.5) |
| v0.49 / T183 §17, 30 November 2026 | Remark 6AD.15 corrected (implication, not equivalence; scope = generators from inputs); Lemma 6AD.16 (separator DP cannot construct u for $D_U$); Remark 6AD.17 (OBL-Ω vs Williams 2025) | Owner + Claude (Opus 5.5) |
| v0.50 / T183 §18, 30 November 2026 | Prop 6AD.18 (conditioning on P=NP does not weaken the obligation); Lemma 6AD.19 (E-hardness under P=NP refutes trace/cut-local routes); Remark 6AD.20 (obstacle classification under P=NP) | Owner + Claude (Opus 5.5) |
| v0.51 / T183 §19, 30 November 2026 | Lemma 6AD.21 (binding collapses under P=NP; Nova folding), Lemma 6AD.22 (no-signaling MIP oracles; algebrization) | Owner + Claude (Opus 5.5) |
| v0.52 / T183 §20, 30 November 2026 | Lemma 6AD.23 (no pointwise hitting set for the acceptance identity), Remark 6AD.24 (P=NP gives hitting sets; Mod_3 summation remains) | Owner + Claude (Opus 5.5) |
| v0.53 / T183 §21, 30 November 2026 | Lemma 6AD.23 corrected (owner: $S=\mathbb F_3^G\setminus\{c^*\}$ suffices); Lemma 6AD.25 (symbolic derivation reduces to the atom $o(c^*)=1$); Lemma 6AD.26 (additive recursion = alternation or small space) | Owner + Claude (Opus 5.5) |
| v0.54 / T183 §21, 30 November 2026 | Remark 6AD.27 (owner: point checks avoiding $c^*$ are unsound for rejected inputs) | Owner + Claude (Opus 5.5) |
| v0.55 / T183 §22, 30 November 2026 | Lemma 6AD.28 (ETH-refutation counting cannot reduce $D_U$), Remark 6AD.29 (accelerator scaling under P=NP) | Owner + Claude (Opus 5.5) |
| v0.56 / T183 §22, 30 November 2026 | Remark 6AD.29 extended (single-stage scale transfer violates precondition; multi-stage does not; base accelerator binding) | Owner + Claude (Opus 5.5) |
| v0.57 / T183 §23, T124/T171 addenda, 30 November 2026 | Thm 6AD.30 (P=NP collapse with variable depth, owner bound verified), Prop 6AD.31, Lemma 6AD.32 (configuration-guessing needs depth $\Theta(h)$) | Owner + Claude (Opus 5.5) |
| v0.58 / T183 §24, 30 November 2026 | Lemma 6AD.33 (heterogeneous elimination; Exact-One structure), Lemma 6AD.34 (address consumption), Remark 6AD.35 (Appendix J read directly) | Owner + Claude (Opus 5.5) |
| v0.59 / T183 §24 corr., 30 November 2026 | Lemma 6AD.33 corrected (owner): all three blocks eliminated multiplicatively, $2^{O(a^3n)}$ | Owner + Claude (Opus 5.5) |
| v0.60 / T183 §26, 30 November 2026 | Prop 6AD.36 (freedom in choosing $D$ does not lower the target; diagonal half returns to OBL-Ω) | Owner + Claude (Opus 5.5) |
| v0.61 / T138 addendum, 30 November 2026 | Remark 6AD.37 (degree route via T138: equivalence; small proofs do not bound degree) | Owner + Claude (Opus 5.5) |
| v0.62 / T138 addendum (b), 30 November 2026 | Remark 6AD.38 (decision degree ≥ N/4; extension makes step degree free; PC cancellations priced in) | Owner + Claude (Opus 5.5) |
| v0.63 / T138 addendum (c), 30 November 2026 | Remark 6AD.39 (saturation exponent D_min = Θ(N) via T54/T60 + T138) | Owner + Claude (Opus 5.5) |
| v0.64 / T138 addendum (d), 30 November 2026 | Theorem 6AD.40 (dual RM form, truncation lemma, invisibility of dual witnesses to poly-many points) | Owner + Claude (Opus 5.5) |
| v0.65 / T138 addendum (e), 30 November 2026 | Remark 6AD.41 (witness space count, small-support witnesses, support sandwich, affine hitting) | Owner + Claude (Opus 5.5) |
| v0.66 / T138 addendum (f), 30 November 2026 | Remark 6AD.42 (P = NP witness sources; basis theorem; flat-parity form of dual witnesses) | Owner + Claude (Opus 5.5) |
| v0.67 / T183 §27, 30 November 2026 | Remark 6AD.43 (hard tables under P = NP; tableau incompressibility; witness search cannot build the verification structure) | Owner + Claude (Opus 5.5) |
| v0.68 / T183 §28, 30 November 2026 | Remark 6AD.44 (owner witness principle; existence invariance; necessary condition) | Owner + Claude (Opus 5.5) |
| v0.69 / T138 addendum (g), 30 November 2026 | Remark 6AD.45 (counter-witness identity; search reflection; gap = extended proof size of Corr^s) | Owner + Claude (Opus 5.5) |
| v0.70 / T183 §29, 30 November 2026 | Remark 6AD.46 (self-verified shared solver, Σ3→Σ2; OBL-Ω unchanged) | Owner + Claude (Opus 5.5) |
| v0.71 / T183 §30, 30 November 2026 | Remark 6AD.47 (approximate halving; partial hard tables; transfer to D_U = OBL-Ω) | Owner + Claude (Opus 5.5) |
| v0.72 / T138 addendum (h), 30 November 2026 | Remark 6AD.48 (back-transfer D_PC(Bad(C)) ≥ cN; extension degree δ gives Dδ ≥ cN) | Owner + Claude (Opus 5.5) |
| v0.73 / T183 §31, 30 November 2026 | Remark 6AD.49 (self-referential counter-witnesses for D_U; no transfer beyond OBL-Ω) | Owner + Claude (Opus 5.5) |
| v0.74 / T138 addendum (i), 30 November 2026 | Remark 6AD.50 (monomial count K: log L + D log K = Ω(N); met by a single OR extension) | Owner + Claude (Opus 5.5) |
| v0.75 / T138 addendum (j), 30 November 2026 | Remark 6AD.51 (joint extension structure W, pattern algebra Q; affine invariance) | Owner + Claude (Opus 5.5) |
| v0.76 / T138 addendum (k), 30 November 2026 | Remark 6AD.52 (representation-class halving: corrected trichotomy) | Owner + Claude (Opus 5.5) |
| v0.77 / T138 addendum (l), 30 November 2026 | Remark 6AD.53 (error-rank verification sets; injectivity tautology = Corr gap) | Owner + Claude (Opus 5.5) |
| v0.78 / T138 addendum (m), 30 November 2026 | Remark 6AD.54 (exact sparse hitting sets; adaptive black-box optimality) | Owner + Claude (Opus 5.5) |
| v0.79 / T138 addendum (n), 30 November 2026 | Remark 6AD.55 (skeleton factorization; gate-local composition; tensor growth) | Owner + Claude (Opus 5.5) |
| v0.80 / T183 §32, T138 (o), 30 November 2026 | Remarks 6AD.56–6AD.57 (weakened temporal requirement; reachable tensor space) | Owner + Claude (Opus 5.5) |
| v0.81 / T183 §33, 30 November 2026 | Remark 6AD.58 (checkpoint certificates; a+σ<2 unconditionally excluded) | Owner + Claude (Opus 5.5) |
| v0.82 / T183 §34, 30 November 2026 | Remark 6AD.59 (alternation depth versus compression; shared range-avoidance counter-witnesses) | Owner + Claude (Opus 5.5) |
| v0.83 / T183 §35, 30 November 2026 | Remark 6AD.60 (locally decodable boundary-state certificates) | Owner + Claude (Opus 5.5) |
| v0.84 / T183 §36, 30 November 2026 | Remark 6AD.61 (selective space-time certification; forced incompressibility under P=NP) | Owner + Claude (Opus 5.5) |
| v0.85 / T183 §37, 30 November 2026 | Remark 6AD.62 (shared space-time decoder; diagonal local-complexity separation; format independence) | Owner + Claude (Opus 5.5) |
| v0.86 / T183 §38, 30 November 2026 | Remark 6AD.63 (one-sided relational doubling; P=PSPACE equivalence; diagonal incompleteness) | Owner + Claude (Opus 5.5) |
| v0.87 / T183 §39, 30 November 2026 | Remark 6AD.64 (memory as an observable; telescoping; causal relevance) | Owner + Claude (Opus 5.5) |
| v0.88 / T183 §40, 30 November 2026 | Remark 6AD.65 (inductive invariants; one-bit invariant with hard inductivity) | Owner + Claude (Opus 5.5) |
| v0.89 / T183 §41, 30 November 2026 | Remark 6AD.66 (format families; reflection chain; certified meta-verifiers) | Owner + Claude (Opus 5.5) |
| v0.90 / T183 §42, 30 November 2026 | Remark 6AD.67 (space, depth and periodic affine decoders; diagonal exclusion) | Owner + Claude (Opus 5.5) |
| v0.91 / T183 §43, 30 November 2026 | Remark 6AD.68 (constant reflection exponents; E circuit bound under P=NP; correction of 6AD.66) | Owner + Claude (Opus 5.5) |
| v0.92 / T183 §43 addendum, 30 November 2026 | Remark 6AD.69 (uniform constant in the reflection chain; correction to 6AD.67) | Owner + Claude (Opus 5.5) |
| USCCL / UGR / UAF | Programme context, graph/rank accounting | Chat-defined identities proved with explicit hypotheses; no uninspected general theorem imported |
| T127.B(b)/(40a) | Central streaming lower-bound obligation B | Open; labels inherited from the project |
| Research Graph | Reported T153 sync seq 20394 (`4c4dfe0ae9`), T154 sync seq 20406 (`fa39e04e09`); correction commit `1d637d54a6` | Correction commit and both file diffs retrieved directly [P8]. Sequence numbers and earlier synchronization reports are attributed to the project; the full graph inventory was not audited. |

### A.1 CherryMe iteration 18: review and correction log

The project reports the following outcomes; the review transcript itself was not independently retrieved for this revision. The correction commit [P8] has been retrieved and contains the two stated changes.

| Review item | Reported review outcome | Treatment in this manuscript |
|---|---|---|
| W1 (No-Skip) | Not checked; requested finite calculation not executed | Retain the self-contained extensional theorem in §7.5; no independent validation label. |
| W2 (T154 Theorem 8) | Missing hypotheses / quantifier objection | Corrected in Proposition 8.3; no fixed polynomial time bound for all of P. |
| W3 (T154 Proposition 11), W4 (Proposition 13) | Not checked | No independent confirmation; short-table bound derived in §8.7; Prop. 11 not used as a premise. |
| W5 (restricted exponent calculation) | Supported | Maximum derived in §8.7; scope limited to the specified simulation estimate. |
| W6 (TQBF relativization) | Unspecified hypothesis / quantifier objection; author reports finding no error | **Unresolved review objection.** Only the explicit ordinary-circuit oracle construction and its scoped implication are used in §8.2/§8.5; no claim that the full T153 relativization theorem has been independently certified. |
| W7 (T153 Proposition 3a) | Missing hypotheses / quantifier objection | Corrected in §6.2; explicit parameter choice, computable accepting configuration and projection. |

CherryMe did not report a completed computational verification. The two corrected arguments do not resolve B, T127.B(b), (40a), or P versus NP. In particular the implication $B\Rightarrow P\ne NP$ is already established by Theorem 7.1b and its contrapositive, while B itself is open.

### A.2 Material needed before submission

- The T153 source has been recovered and the exact extensional No-Skip theorem is now proved in §7.5. Retain its output-specific definition; do not promote the unrestricted succinct search relation into a hardness statement.
- Reconcile notation and theorem numbering with the existing PNP-001 manuscript and original UGR/UAF/USCCL records; this standalone draft does not replace them.
- Complete the full-text novelty comparison with the multiplicative-complexity and uniform-composition literature and verify the final bibliography.
- Insert the proved nonrelativizing transfer if obtained; obtain independent mathematical review before claiming the separation.
- Confirm author list, contributions, licenses, and research provenance before public release.

**Current verdict:** the central P versus NP separation is open. The manuscript is prepared to incorporate a complete, verified proof, not to assert one prematurely.


## Appendix B. Internal source locator and evidence boundary

The following links were retrieved from the connected GitHub repository during this revision. The recorded Git blob SHA identifies the content read; branch links can change. The source notes are research records, not automatically independently peer-reviewed theorems.

- **[P1]** [T86-mathematical-overall-synthesis-2026-11-29.md](https://github.com/tonnestate/FruitStack-Eval/blob/cc/pnp001-research-graph-export-20261127/results/PNP-001-research-graph-export/proofs/documents/theory/T86-mathematical-overall-synthesis-2026-11-29.md); Git blob `953c5dea58be84b93e8c47ab14294fb7059e2632`. §0a, §2: audited premise restrictions and USCCL scope; not a general time law.
- **[P2]** [T93-bingo-reconstruction-2026-11-29.md](https://github.com/tonnestate/FruitStack-Eval/blob/cc/pnp001-research-graph-export-20261127/results/PNP-001-research-graph-export/proofs/documents/theory/T93-bingo-reconstruction-2026-11-29.md); Git blob `190de674debb757bd1d537825ca405c59718a1cb`. §12, TEST 2: time-free invariants do not capture temporal costs.
- **[P3]** [T127-closure-mission-temporal-transition-complexity-2026-11-29.md](https://github.com/tonnestate/FruitStack-Eval/blob/cc/pnp001-research-graph-export-20261127/results/PNP-001-research-graph-export/proofs/documents/theory/T127-closure-mission-temporal-transition-complexity-2026-11-29.md); Git blob `e98156af3f07215d44c12f75e1e31bb7ec4aaeaf`. §1 tableau argument; §§3–5 state factorization, fixed update, temporal iteration.
- **[P4]** [T153-four-clock-temporal-conservation-uniform-diagonalization-2026-11-30.md](https://github.com/tonnestate/FruitStack-Eval/blob/cc/pnp001-research-graph-export-20261127/results/PNP-001-research-graph-export/proofs/documents/theory/T153-four-clock-temporal-conservation-uniform-diagonalization-2026-11-30.md); Git blob `e584938d1c2222ba3ed630ef341d6f095c2b721b`. §2 K1–K3; §5 Thms. 4–5c; §6 oracle barrier; §8 open transfer.
- **[P5]** [T95-evasion-ledger-2026-11-29.md](https://github.com/tonnestate/FruitStack-Eval/blob/cc/pnp001-research-graph-export-20261127/results/PNP-001-research-graph-export/proofs/documents/theory/T95-evasion-ledger-2026-11-29.md); Git blob `6337778f9fc671ad147a9efc18dfc296c9e2cb3a`. E1–E3, E9, E11: restricted bounds and representation-to-cost evasion.
- **[P6]** [T122-transcript-lemma-syndrome-compression-2026-11-29.md](https://github.com/tonnestate/FruitStack-Eval/blob/cc/pnp001-research-graph-export-20261127/results/PNP-001-research-graph-export/proofs/documents/theory/T122-transcript-lemma-syndrome-compression-2026-11-29.md); Git blob `f92f4d2796caeef2327074eb13e2bb0ff8be85bf`. §§1–4: transcript/syndrome restrictions. Not a general care-set lower bound.

- **[P7]** [T154-final-closure-nonrelativizing-temporal-transfer-2026-11-30.md, corrected revision](https://github.com/tonnestate/FruitStack-Eval/blob/1d637d54a6d09e4f9fbd031f14dcbf32fccb087e/results/PNP-001-research-graph-export/proofs/documents/theory/T154-final-closure-nonrelativizing-temporal-transfer-2026-11-30.md). Original export Git blob `a7062315bfdfb2cc26910f39d546fbf3a36d9c4e` (before the patch). §§1–3, §4, §5, §7: full-text composition analysis, Theorem 8, scoped exponent calculation, reduction cases, no-skip check and remaining obligations. The original note's product table-construction lower bound is corrected separately in §7.6 of this manuscript.
- **[P8]** [Correction commit 1d637d54a6d09e4f9fbd031f14dcbf32fccb087e](https://github.com/tonnestate/FruitStack-Eval/commit/1d637d54a6d09e4f9fbd031f14dcbf32fccb087e). Retrieved through the connected repository; its two relevant diffs correct T153 Proposition 3a and T154 Theorem 8. [Corrected T153](https://github.com/tonnestate/FruitStack-Eval/blob/1d637d54a6d09e4f9fbd031f14dcbf32fccb087e/results/PNP-001-research-graph-export/proofs/documents/theory/T153-four-clock-temporal-conservation-uniform-diagonalization-2026-11-30.md). The commit verifies the edits, not the independent mathematical validity of every claim in the notes. The separate truth-table-cost correction and the CherryMe status table in this manuscript are not asserted to be part of that commit.

The two supplied T150 and T152 Markdown notes are the local primary sources for §§4–5 and 9. Their original filenames are `T150-recursive-nonlinear-self-completion-2026-11-29.md` and the supplied T152 snapshot headed `T152 — Temporal Algebraic Complexity Conservation Law (TACCL) (2026-11-30)`. The internal note labels must not be treated as external peer-reviewed citations. The rank-capacity and DAG cost identities are stated and proved directly in §3; they are not attributed to an unverified original USCCL theorem. T86 §0a specifically restricts the older USCCL and representation-width claims; T95 E9/E11 records why width does not imply general computational cost. The previous PNP-001 manuscript and all of its supporting records have not been comprehensively cross-checked in this revision.

**Submission gate:** G1 must be discharged with a complete verified mathematical argument before this document is presented as a solution of P versus NP.
