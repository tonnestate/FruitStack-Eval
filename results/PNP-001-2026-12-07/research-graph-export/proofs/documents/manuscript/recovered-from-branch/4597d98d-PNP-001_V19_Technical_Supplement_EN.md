# PNP-001 — V19 Technical Supplement and Research Record

**Björn Tonn · Germany · 2 December 2026 · Companion to the V19 mathematical preprint**

This supplement preserves the complete supplied V17 (2,455 lines) as a research record, with its original theorem numbers, experiments, caveats, historical hypotheses and operational provenance. The V19 paper is the authoritative current formulation; V18 is preserved as the previous editorial revision. The archived V17 text below is not presented as a newly independently verified or corrected edition of every statement. In particular, historical descriptions of the author's automatic-attainment argument are retained for provenance, not accepted as a proof of P = NP.

## V19 revision note

The public paper now identifies Björn Tonn as author, Germany as location, and discloses AI assistance in its author-contribution statement. No DOI has been assigned to this paper. Fable's editorial review prompted the restored occurrence-two perfect-matching proof (Proposition 3.4), the component-parity quotient (Proposition 3.5, archived below as Theorem 9.15), the expanded extremal-rank argument, the definition and spectral verification of vertex expansion, and the expanded recursive interface proof. The public paper uses the directly verified bipartite Ramanujan existence result of Marcus, Spielman and Srivastava. Its general bounds are not claimed to improve the known general Exact-3-SAT algorithms. The operational history has been moved out of the public mathematics. The original V17 and previous notes remain archived below.

## Editorial corrections and crosswalk

The following supersede the corresponding archived passages. The main paper supplies complete arguments for its central claims.

| V17 location | V18 treatment |
|---|---|
| §§1–5, 9.6–9.7 | §2 and §4: one-byte generator, time-zero semantics, support overlap and finite structural induction. |
| §§9.17, 9.19–9.21, 9.30 | §3: occupancy, sharp rank, equality classification and rank surplus. Original counts require occupancy multiplicity weights. |
| §§9.22–9.29, 9.31–9.33 | §4: exact RGB symmetry, domination, expander separation, interpolation and tensor transfer. For arbitrary explicit RGB joins, output size alone is not a proved work bound; use a child-table pair bound. |
| §§9.34–9.36 | §§4–5, 7–8: exact composition, defect representation, support cancellation and its construction cost. Syntax is polynomial-size in an explicit bit encoding, not necessarily O(m+n) bits when variable identifiers are charged. |
| Theorem 9.54 and §§9.37–9.38 | §5: all nonempty defects of a ternary Exact-One clause in its parity space have codimension at most two, also after further affine restriction. A codimension-three case applies to more general affine avoidance problems, not to this specific reduced Exact-One system. |
| Theorem 9.55 and 9.60 | §6: explicit Fourier proof and exact integer accumulation; branching bound and combined work bound. |
| Theorem 9.56 | §7: factor-respecting independent blocks; retain the correction already present in V17. |
| Theorem 9.57 and Proposition 9.62 | §7: width of a collection of complete factor spans, rather than unrestricted row-matroid branch-width. With a supplied decomposition, child-pair merges cost at most 2^(2w) times polynomial factors. A bare sum of 2^lambda per cut requires a separate join-cost proof. |
| Proposition 9.59 and W[1]-hardness remark | §6.1: original general-subspace codimension differs from occurrence-port codimension; the latter is FPT by the dual algorithm. NP-hardness of the special paired-port language follows independently from the Exact-One reduction. |
| Proposition 9.61 | §6.2: quadratic-phase grouping by the rank of the quadratic Boolean functions, with a complete Gauss-sum evaluation argument. |
| Proposition 11.8 | §8: finite-prefix work certificate. In the converse direction for a polynomial-time algorithm use a fixed polynomial upper bound on its runtime as the initial counter, not the runtime function itself unless it is polynomial. |
| Appendix A | Operational appendix reproduced below: iter33 failed without producing the result file; no independent FruitStack verification from it is claimed. |

**Further scope corrections.** Explicit support cardinality, raw global nullity and algebraic separator dimension do not impose lower bounds on arbitrary symbolic algorithms. Small-support existence after arbitrary basis selection does not imply a cheap transformation. Exact counts and decision bits have different complexity requirements; all unweighted Fourier and phase sums in the main paper count assignments of the currently reduced formula. For the original formula after occupancy compression, one must include weights or lift witnesses separately. The conditional implications from exact positive-weight or modular evaluations in the archived manuscript must be read with their stated reduction and nonvanishing hypotheses; they are not necessary conditions for decision. The main paper's theorem 6.3 does not rely on those claims.

This supplement includes no newly executed experiments, no autonomous missions and no assertion that all ancillary historical results have been reverified. External source checks concern public metadata and abstracts, not priority or a complete proof audit.

---

## Part I. V17 consolidation notes (preliminary record)

# PNP-001 — V17 Consolidation Notes

**2 December 2026 · Editorial and mathematical addendum**

**Scope.** These notes concern the supplied V17 handover summary, not an inspection of the full 2,455-line manuscript. They are intended for insertion into the original manuscript after its receipt. No new experiments or FruitStack missions were executed. The statements below do not establish P = NP or P ≠ NP.

## A. General 2-Sub-Sat versus paired affine defect instances

Arvind and Guruswami establish NP-hardness of general 2-Sub-Sat and W[1]-hardness parameterized by the codimension of the input affine subspace [AG21]. This result must not be interpreted as a lower bound for the particular paired-coordinate Fourier algorithm of T271.

Let a reduced defect system have m codimension-two defects. Write its affine parameterization as

$$z=Lt+b,\qquad t\in\mathbb F_2^d,$$

where $L$ has $2m$ rows and rank $\rho$. Its local factors $g_j$ are functions of separate pairs of port coordinates. Define $C=\operatorname{im}L$ and $d_D=2m-\rho$. Absorb $b$ into the local factors. The exact character expansion is

$$\#F=2^{d-2m}\sum_{\lambda\in C^\perp}\prod_{j=1}^m\widehat g_j(\lambda_j),$$

with the unnormalised Walsh transform. Thus the paired-port problem admits a deterministic $2^{d_D}\operatorname{poly}(N)$ algorithm, and is fixed-parameter tractable with respect to its own port-space codimension. Integer arithmetic remains polynomial per term because the coefficient magnitudes are bounded by four and the final count has at most $d+1$ bits.

**Parameter comparison.** Consider a general 2-CNF formula on $n$ variables, all occurring in the formula, with $m$ binary clauses and an affine restriction of dimension $r$. Duplicate each variable into its clause-occurrence ports. The resulting affine embedding into $\mathbb F_2^{2m}$ is injective, so the resulting codimension is

$$d_D=2m-r=(n-r)+(2m-n).$$

The extra term records duplicated occurrences. It need not be bounded by a function of the original codimension $n-r$. Hence the W[1]-hardness result for the original parameter does not directly transfer to this port-space parameter. Unary clauses and unused variables can be treated separately; the displayed formula assumes binary clauses and that every variable is used. There is no contradiction between the cited hardness theorem and T271's FPT bound.

**Combined work bound.** For $\rho$ effective primal coordinates, branching on a codimension-two forbidden state gives at most three allowed affine slices, each lowering the dimension by two. Repeating polynomial-time elimination yields $O^*(3^{\rho/2})$ deterministic work. Taking the cheaper of this and the dual enumeration gives

$$T(F)\leq \operatorname{poly}(N)\min(3^{\rho/2},2^{2m-\rho}).$$

Writing $a=\tfrac12\log_2 3$, the maximum of the smaller exponent over $0\leq\rho\leq 2m$ is attained at the intersection $a\rho=2m-\rho$. Consequently

$$T(F)\leq 2^{\gamma m}\operatorname{poly}(N),\qquad \gamma=\frac{2\log_2 3}{2+\log_2 3}<0.885.$$

This is an upper bound, not a lower bound or a general polynomial-time result. The elementary deterministic three-way recursion is justified independently here; the faster randomised algorithm reported in [AG21] is not needed for this derivation.

## B. Quadratic phase grouping

Use $\rho$ independent primal coordinates $t$. Write every residual forbidden-state indicator as a quadratic Boolean function $q_j(t)$, with the Boolean relations $t_i^2=t_i$ imposed. The allowed-state indicator is

$$g_j(t)=\tfrac12(1+(-1)^{q_j(t)}).$$

Let $Q=\operatorname{span}_{\mathbb F_2}\{q_1,\ldots,q_m\}$ as a vector space of Boolean functions, with $h=\dim Q$. Gaussian elimination on the coefficient vectors of the multilinear monomials $1,t_i,t_it_j$ determines $h$ and a basis in polynomial time.

**Proposition (Exact phase grouping).**

$$\#F=2^{d-\rho-h}\sum_{q\in Q}\sum_{t\in\mathbb F_2^\rho}(-1)^{q(t)}.$$

**Proof.** Expand the product of the $m$ local factors. Each subset $S\subseteq[m]$ contributes the character of $\sum_{j\in S}q_j$. The linear map from subset indicator vectors to $Q$ is surjective, and every fibre has cardinality $2^{m-h}$. Therefore the original factor $2^{-m}$ becomes $2^{-h}$. Finally, each effective primal assignment corresponds to $2^{d-\rho}$ assignments in the original affine space. This proves the formula. Each quadratic character sum is evaluated in polynomial time by reducing its associated alternating bilinear form to paired coordinates, evaluating the resulting two-variable sums, and checking the remaining linear terms. All computations use exact integers. □

It follows that phase grouping has work $O^*(2^h)$ and can be evaluated without enumerating all $2^m$ subsets. Equivalently, the conjunction $q_j(t)=0$ for every $j$ is precisely the conjunction of the equations for any vector-space basis of $Q$. This is an exact redundancy reduction. It is not a claim that $h$ is logarithmic on every input. Nor does grouping equal quadratic phases imply opposite-coefficient cancellation: their coefficients before summation are positive multiplicities. Cancellation can occur between the signed character sums themselves. This distinction matters when comparing the phase expansion with the alternating Möbius expansion of T269.

Taking the cheapest of the verified global algorithms yields, under the same reduced-pair assumptions,

$$T(F)\leq \operatorname{poly}(N)\min\{3^{\rho/2},2^{2m-\rho},2^h\}.$$

No uniform polynomial bound for this minimum is established.

## C. Matroid decomposition with coupled local factors

The algebraic intersection dimension for a split of local factor blocks is

$$\lambda(A,B)=\dim(U_A\cap U_B),$$

where each $U_A$ is the span of all linear forms used by the factors in the subsystem. The identity $\lambda=\dim U_A+\dim U_B-\dim(U_A+U_B)$ is standard. Code and matroid decompositions provide relevant existing machinery [K07, F11, JKO21].

A valid decomposition must keep both ports of each irreducible local factor together, or explicitly carry that factor as a dependency across the cut. For example, the rows of $I_2$ are independent, but $1-xy$ does not factor into a product of two unary functions. Indeed its truth matrix has determinant $-1$ over the rationals. A decomposition of individual rows alone does not establish a factor-respecting computation plan.

For a supplied factor-respecting binary decomposition of width $w$, a direct exact dynamic program uses tables indexed by assignments to the shared linear forms. Each table has at most $2^w$ entries; combining two child tables can enumerate at most $2^{2w}$ pairs, reject inconsistent linear assignments and project to the parent interface. Gaussian elimination handles the consistency and projection. Thus a polynomial-size supplied decomposition admits work $2^{O(w)}\operatorname{poly}(N)$. This conservative bound does not assume that a single $2^w$ factor covers all merge costs. For counting, affine-extension multiplicities must be included; existential decision uses only consistency and Boolean OR.

The existence of a 2- or 3-sum decomposition of a binary matroid does not alone give a bounded-width decomposition of this coupled-factor problem. The factor grouping, terminal pieces, and construction costs must also be verified. No claim is made here that arbitrary reduced Exact-One instances admit such a decomposition.

## D. Source verification and provenance

- [AG21] V. Arvind and V. Guruswami, *CNF Satisfiability in a Subspace and Related Problems*, IPEC 2021, DOI: https://doi.org/10.4230/LIPIcs.IPEC.2021.5. Official abstract verifies general NP-hardness and W[1]-hardness in the original codimension parameter. Preprint: https://arxiv.org/abs/2108.05914.
- [F11] G. D. Forney Jr., *Codes on Graphs: Duality and MacWilliams Identities*, IEEE Transactions on Information Theory, 2011. Publisher: https://ieeexplore.ieee.org/document/5715623/; MIT repository: https://dspace.mit.edu/entities/publication/3abae6d2-00e7-4a5c-88d5-33705ce2c0fa. The abstract confirms factor-graph partition-function duality and generalised weight enumerators.
- [K07] N. Kashyap, *A Decomposition Theory for Binary Linear Codes*, preprint https://arxiv.org/abs/cs/0611028. The abstract confirms the use of matroid decomposition for particular efficiently decodable code families, not general Exact-One satisfiability.
- [JKO21] *Finding Branch-Decompositions of Matroids, Hypergraphs, and More*, DOI: https://doi.org/10.1137/19M1285895. The abstract states the branch-decomposition problem for a collection of finite-field subspaces, matching the factor-grouped formulation.
- [ABM] A. Al-Bashabsheh and Y. Mao, *Normal Factor Graphs and Holographic Transformations*, https://arxiv.org/abs/1004.3833. The preprint abstract confirms the generalised Holant transformation framework.
- [NST26] *A Deterministic $O^*(2^{n/2})$-time Algorithm for 2-CNF Satisfiability in a Subspace*, IEICE, 21 May 2026: https://www.ieice.org/publications/ken/summary.php?contribution_id=143690&expandable=3&ken_id=COMP&lang=en&presen_date=2026-05-21&schedule_id=8980&society_cd=ISS&year=2026. The official title and abstract are verified; the full proof is not verified here.

These bibliographic checks concern public source metadata and abstracts, not a comprehensive originality review. FruitStack experiment status and OGI provenance should remain separate from mathematical proof status. Do not mark the queued iter33 as a completed independent verification. Preserve the existing three-paragraph introduction when inserting this addendum into the complete V17 manuscript.


---

## Part II. Complete V17 source manuscript (archived verbatim)

# Evolutionary Universal Blow-Up Hypergraphs: XOR Algebra and Recursive Exact Decision

**PNP-001 — Mathematical preprint, version 17.0**  
**2 December 2026**  
**Research lineage:** *Every Basis Sees the Blow-Up*, v4 (22 November 2026).  
**Results:** Exact structural and rank bounds, a classification of the extremal rank case, and explicit polynomial-time operators with verified local work inequalities. The RGB symmetry quotient, exact relative-permutation contraction, multilinear interpolation, transfer operators and exact tensor-train evaluation extend the explicit operators. The general decision procedure retains its exponential worst-case upper bound; polynomial time on all inputs remains open.

## Abstract

The one-byte Exact-One generator specifies an NP-complete constraint language. We distinguish its time-independent semantics from executed work, prove a sharp parity-rank bound after occupancy compression, and classify the entire equality case as cycle components with possible additional triangle constraints. A second polynomial reduction applies to the Exact-One encoding of cone graphs, including cones over bounded-degree expanders with linear parity nullity. For both classes we give explicit schedules, progress counters and local amortized inequalities. We also derive exact RGB orbit composition, automatic alignment along clique interfaces, and a polynomial reduction for dominating-triangle colourings. We further connect the Exact-One byte to exact multilinear interpolation, prove conditional composition across shared variables and give polynomial evaluation for supplied low-rank rational tensor trains. An exact RGB transfer operator and a colouring-preserving independent-fibre blow-up separate exponential refinement from executed work. The general uniform decision procedure retains a polynomial-space exponential-time fallback.

## 1. Introduction

Our investigation of Positive 1-in-3-SAT began with the Universal Blow-Up Theorem, which establishes an unavoidable structural invariant of the colouring kernel, not an unrestricted computational lower bound. The byte `0x16` specifies the Exact-One relation; its finite compositions with arbitrary sharing generate the NP-complete language. The NP-completeness statement is the established starting point of the investigation, not a new complexity classification.

The relation, its recursive closure and the truth value of each finite instance are defined independently of an evolutionary clock. This time-zero existence layer separates mathematical denotation from the work of obtaining a decision. The unbounded language requires neither an infinite computation nor enumeration of all its SAT or UNSAT instances: the relevant universal statements admit finite proofs by structural induction and input-relative cost analysis.

Combining XOR, symbolic contraction and occupancy compression gives the sharp bound $d\leq\lfloor n/2\rfloor$. We classify its equality case and derive a second exact reduction for highly connected colouring encodings. Explicit deterministic schedules and their local work bounds establish polynomial time on these classes even with linear nullity. RGB equality partitions and relative colour permutations provide a further exact contraction law, and a dominating triangle gives a concrete reduction to 2-SAT. Multilinear interpolation and exact tensor transfer further identify when a large RGB or Boolean space can be evaluated through a compact representation. The general objective is to extend polynomial recursive evaluation to arbitrary Exact-One inputs without constraining the size of the mathematical universe.

## 1.1. Logical preliminaries

Let $Q$ denote the proposition $P=NP$. The two classical alternatives satisfy

$$
\boxed{(P=NP)\oplus(P\ne NP)=\top},\qquad Q\land\neg Q=\bot.
$$

The exclusivity is exact; it does not select either outcome. Independence from a given axiomatic system, if established, concerns provability, not an additional classical truth value. Let $\mathcal D$ be the set of uniform deterministic algorithms deciding the Positive Exact-One language, and let $N(F)=\max(2,|F|)$ be the encoded input length. By NP-completeness (Schaefer, 1978),

$$
\begin{aligned}
P=NP &\iff \exists D\in\mathcal D\;\exists C>0\;\exists k\in\mathbb N\;\forall F:\ T_D(F)\le C N(F)^k,\\
P\ne NP &\iff \forall D\in\mathcal D\;\forall C>0\;\forall k\in\mathbb N\;\exists F:\ T_D(F)> C N(F)^k.
\end{aligned}
$$

For an instance with satisfaction predicate $F(x)$, the distinct instance-level duality is

$$
D(F)=\bigvee_x F(x),\quad \overline D(F)=\bigwedge_x(1\oplus F(x)),\quad D(F)\oplus\overline D(F)=1.
$$

The class-level XOR, the instance-level XOR and Boolean-ring addition have different mathematical roles. The first is a logical alternative, the second is exact decision duality, and the third is a computational operation. NP-completeness is compatible with polynomial-time decidability precisely in the case $P=NP$; the reference language is not altered by a new algorithm.

## 1.2. The finite generator and the time-zero existence layer

Let $E:\{0,1\}^3\to\{0,1\}$ be the characteristic function of the positive Exact-One relation. With bit index $j=a+2b+4c$, its definition in the Boolean ring is

$$
E(a,b,c)=a\oplus b\oplus c\oplus abc,
\qquad
\operatorname{mask}(E)=\mathtt{0x16}.
\tag{ZE-1}
$$

Thus the byte specifies the relation $R_E=\{(1,0,0),(0,1,0),(0,0,1)\}$, not one particular global decision. Write $\operatorname{CSP}(\{\mathtt{0x16}\})$ for the language of satisfiable finite networks of this relation; the notation refers to the relation encoded by the byte, not to an eight-bit input language.

**Theorem 1.1 (One-byte generator of an NP-complete language).** The fixed relation $R_E$, together with variable naming, variable identification across clauses and finite conjunction, generates every positive Exact-One instance. The decision language $\operatorname{CSP}(\{\mathtt{0x16}\})$ is NP-complete. Every explicit instance has a representation of polynomial encoding size using this single relation as its only constraint type, independently of the size of its expanded truth table.

*Proof.* For an instance on variables $x_1,\ldots,x_n$ with $m$ clauses, encode the $j$th ordered triple of variable indices by $(i_j,k_j,\ell_j)$. Use one occurrence of the byte relation per clause and identify equal variable indices. The resulting predicate is

$$
F(x)=\prod_{j=1}^{m}E(x_{i_j},x_{k_j},x_{\ell_j}).
\tag{ZE-2}
$$

It equals one precisely on the satisfying assignments of the original formula. Conversely every network of the relation specifies a positive Exact-One formula. The encoding uses $O(m\log(n+1)+\log(n+1))$ bits under a standard self-delimiting list convention (or a polynomially equivalent encoding), with variables renumbered consecutively and unused variables omitted for decision. The reduction from Positive 1-in-3-SAT is therefore polynomial; its NP-hardness is the established Exact-One case of Schaefer's classification [Schaefer, 1978]. Membership in NP follows by checking all clauses of a proposed assignment in polynomial time. This proves NP-completeness of the generated language, and the representation claim follows from (ZE-2). The explicit global truth table, if constructed, has $2^n$ entries. $\square$

$$
\boxed{\operatorname{CSP}(\{\mathtt{0x16}\})\text{ is NP-complete}.}
$$

**Definition 1.2 (Time-zero existence).** Let $\mathcal U_E$ be the set of all finite well-formed expressions generated from $E$ by renaming, variable sharing, conjunction and existential projection, with their ordinary Boolean relation semantics. The definition of $\mathcal U_E$ includes expressions of every finite size; it is not an instruction to list or construct them all. For each such mathematical object $H$, define its semantic existence charge to be

$$
\tau_{\mathrm{exist}}(H):=0,
\qquad \mathcal E_0:=\{H\in\mathcal U_E:\tau_{\mathrm{exist}}(H)=0\}=\mathcal U_E.
\tag{ZE-3}
$$

We use the author's term *temporal zero class* for $\mathcal E_0$. This is a denotational layer and an explicit accounting convention, not a standard machine-time complexity class such as $\operatorname{DTIME}(0)$. Its objects are mathematical relations and expressions; their semantic existence does not supply their computed encodings, witnesses or decision bits.

**Proposition 1.3 (Time-independent existence and finite derivation).** Every finite explicit Exact-One instance $F$ admits a finite expression in $\mathcal U_E$ denoting its unique decision bit. This bit and its complement are independent of every correct representation or evolutionary stage used to determine them. In particular, if a sequence of effective transformations preserves satisfiability, then all its represented predicates have the same existential value as $F$.

*Proof.* Each clause is an instance of (ZE-1). Conjoin the $m$ leaves as in (ZE-2), then existentially quantify the $n$ Boolean coordinates. This is a finite expression with $m$ leaves, at most $m-1$ binary conjunctions for $m\ge1$, and $n$ projection nodes. The empty conjunction is true. Its denotation is

$$
D(F)=\bigvee_{x\in\{0,1\}^n}F(x),\qquad
U(F)=1\oplus D(F),\qquad D(F)\oplus U(F)=1.
\tag{ZE-4}
$$

For every finite sequence of satisfiability-preserving transformations, induction on the sequence gives the same value of $D(F)$ at every stage. No enumeration of all networks in $\mathcal U_E$ is part of this proof. The induction extends to arbitrary finite expressions by Proposition 5.2. $\square$

The semantic value is therefore fixed before any particular execution. The time-zero layer is already available as a mathematical specification at the initial stage; an explicit evolutionary implementation need not contain every member of that layer. In particular, the number of symbolic quantifier nodes is not a bound on the cost of evaluating them. The generator and semantic induction remove the need for any infinite *existence* search, while the actual work of constructing and evaluating a decision remains governed by Sections 11.2–11.5. The positive satisfiability language is NP-complete and its complement is coNP-complete; one exact total decision procedure suffices for both by (ZE-4).

**Scope of the existence principle.** A defined truth value is not an algorithm for determining it. The same semantic distinction applies even to the halting predicate, which has a definite truth value for every program/input pair but is not computable in general. Exact-One differs in that its finite assignments can always be checked and a total decision algorithm exists; its polynomial-time decidability is a separate question. SAT is NP-complete and its complement is coNP-complete. A single correct total SAT decision procedure decides UNSAT by complementing its output, with constant additional work. No separate enumeration of unsatisfiable formulas or independent proof of a second decision algorithm is required. The cardinality of the set of all formulas is not a running-time bound.

## 2. The Universal Blow-Up Theorem

### 2.1 Exact-one encoding of graph colouring

Let $G=(V,E)$ be a finite nonempty simple graph and $C=\{0,1,2\}$. Introduce Boolean variables $x_{v,c}$ and $y_{e,c}$ for vertices, edges and colours. The original encoding is

$$
\operatorname{EXACT1}(x_{v,0},x_{v,1},x_{v,2})\quad(v\in V),
$$

$$
\operatorname{EXACT1}(x_{u,c},x_{v,c},y_{e,c})
\quad(e=\{u,v\}\in E,\ c\in C).
$$

A satisfying Boolean assignment corresponds exactly to a proper 3-colouring, with uniquely determined slack variables. Three colours are the origin of this theorem, not a restriction on the arity or feature dimension of the proposed evolutionary hypergraph.

For any field $\mathbb F$, define $I_G=(V\times C)\sqcup(E\times C)$ and the homogeneous kernel

$$
K_G(\mathbb F)=\left\{z\in\mathbb F^{I_G}:
\sum_{c\in C}z_{v,c}=0\ (v\in V),\quad
z_{u,c}+z_{v,c}+z_{e,c}=0\ (e=\{u,v\},c\in C)\right\}.
$$

Set

$$
T_{\mathbb F}=\{(a,b,c)\in\mathbb F^3:a+b+c=0\}.
$$

Vertex triples are independent free coordinates, while edge coordinates are determined by $z_{e,c}=-z_{u,c}-z_{v,c}$. Hence the restriction map gives

$$
\boxed{K_G(\mathbb F)\cong T_{\mathbb F}^{V}},\qquad
\boxed{\dim K_G=2|V|}.
$$

The canonical local parametrization is

$$
\begin{pmatrix}a\b\\-a-b\end{pmatrix}=
\begin{pmatrix}1&0\\0&1\\-1&-1\end{pmatrix}
\begin{pmatrix}a\b\end{pmatrix}.
$$

The homogeneous kernel exists independently of Boolean satisfiability. It must not be identified with the set of valid Boolean witnesses.

### 2.2 The actual universal subgraph theorem

For a finite indexed spanning family $B=(b_j)_{j\in J}$ of $K_G$, define

$$
\operatorname{supp}(b_j)=\{i\in I_G:(b_j)_i\ne0\},
$$

$$
V(H_B)=J,\qquad
jk\in E(H_B)\iff j\ne k\text{ and }\operatorname{supp}(b_j)\cap\operatorname{supp}(b_k)\ne\varnothing.
$$

The lexicographic product $G[K_d]$ has vertices $(v,a)\in V\times\{1,\ldots,d\}$. Distinct vertices $(u,a)$ and $(v,b)$ are adjacent exactly when $u=v$ or $uv\in E(G)$. Each vertex becomes a clique and each original edge becomes a complete join between the corresponding cliques.

**Established result from the original preprint (Theorem 5.4 and Proposition 5.3):** For every field and every finite spanning family,

$$
\boxed{G[K_2]\hookrightarrow H_B}.
$$

The embedding is spanning for a basis, not necessarily induced. The canonical basis $B_{\mathrm{nat}}$ attains

$$
\boxed{H_{B_{\mathrm{nat}}}\cong G[K_2]}.
$$

This is the original Universal Blow-Up Graph; it is not a metaphor or a newly invented replacement.

### 2.3 Proof mechanism and abstract extension

The preprint isolates three properties of a block-indexed linear space $K$ with blocks $I_v$ and rank parameter $d$:

- **Rank:** $\operatorname{rank}\pi_X\ge d|X|$ for every $X\subseteq V$, where $\pi_X$ restricts to the corresponding blocks.
- **Local intersection:** vectors nonzero on the same vertex block have intersecting supports.
- **Edge intersection:** vectors nonzero on adjacent vertex blocks have intersecting supports.

For $S_v=\{j:b_j|_v\ne0\}$, the spanning condition gives

$$
\left|\bigcup_{v\in X}S_v\right|\ge d|X|.
$$

Local and edge intersection make $S_v$ and $S_u\cup S_v$ cliques for $uv\in E$. Hall's theorem yields disjoint sets $A_v\subseteq S_v$ of cardinality $d$. Choosing an enumeration of each $A_v$ gives an injection

$$
\iota:V\times\{1,\ldots,d\}\hookrightarrow J
$$

preserving all edges of $G[K_d]$. If $\dim K=d|V|$ and $B$ is a basis, the embedding is spanning.

For the colouring kernel, $d=2$. A nonzero vector in $T_{\mathbb F}$ has at least two nonzero coordinates, so two such triples intersect in support. Across an edge, if the vectors do not already intersect at a vertex, the forced slack coordinates produce the intersection. The independent vertex triples provide the rank condition.

The abstract theorem permits other values of $d$ **when its hypotheses are established**. Arbitrary hyperedge arity does not imply these hypotheses automatically. In particular, the preprint explicitly refutes the direct $(q-1)$-clique generalization for $q\ge4$ colours: on one vertex, the basis $(e_1-e_2,e_2-e_3,\ldots,e_{q-1}-e_q)$ has overlap graph $P_{q-1}$, not $K_{q-1}$. The evolutionary generalization must preserve this known counterexample rather than assume it away.

### 2.4 Structural conservation and its exact scope

For every subgraph-monotone graph parameter $p$,

$$
\min_B p(H_B)=p(G[K_2]).
$$

In particular,

$$
\begin{aligned}
\min_B\operatorname{tw}(H_B)&=2\operatorname{tw}(G)+1,\\
\min_B\operatorname{pw}(H_B)&=2\operatorname{pw}(G)+1,\\
\min_B|E(H_B)|&=|V|+4|E|,\\
\min_B\omega(H_B)&=2\omega(G),\\
\min_B\chi(H_B)&=\chi_2(G),
\end{aligned}
$$

where $\chi_2$ denotes the two-fold chromatic number. This is conservation under the specified basis changes and fixed encoding coordinates, not conservation under arbitrary nonlinear re-encodings. The original preprint reports Lean 4 formalization of the treewidth identity over $\mathbb F_3$; the general subgraph theorem is a paper proof, not independently certified here. The preprint also establishes that unbounded overlap treewidth does not imply long Resolution refutations.

A concrete illustration is $G=K_{r,r}$ for $r\ge1$. Its treewidth is $r$, hence its minimum basis-overlap treewidth is $2r+1$. Yet in a proper three-colouring at least one side is monochromatic. Inclusion–exclusion gives

$$
|\operatorname{Col}_3(K_{r,r})|=3\cdot2^r+3\cdot2^r-6=6\cdot2^r-6.
$$

A witness is immediately constructible. This illustrates the difference between a structural invariant and a universal computational obstruction; it is not evidence that arbitrary three-colouring is easy.

### 2.5 Recursive blow-up and additive kernel growth

Define the recursive geometric scaffold by

$$
G^{(0)}=G,\qquad G^{(t+1)}=G^{(t)}[K_2].
$$

Associativity of the lexicographic product yields

$$
\boxed{G^{(t)}\cong G[K_{2^t}]},\qquad
|V(G^{(t)})|=2^t|V(G)|.
$$

Writing $d=2^t$, the exact structural size and widths are

$$
|E(G^{(t)})|=|V|\binom d2+d^2|E|,
$$

$$
\operatorname{tw}(G^{(t)})=d(\operatorname{tw}(G)+1)-1,
\quad
\operatorname{pw}(G^{(t)})=d(\operatorname{pw}(G)+1)-1.
$$

If $G\subseteq G'$ is a graph extension, the canonical free-coordinate spaces give the natural decomposition

$$
\boxed{K_{G'}\cong K_G\oplus T_{\mathbb F}^{V(G')\setminus V(G)}},\qquad
\Delta\dim K=2|V(G')\setminus V(G)|.
$$

The splitting extends old vertex coordinates by zero and recomputes all slack coordinates, including newly added edge coordinates. This is not a claim that arbitrary zero-padding of the old full coordinate vector satisfies the new equations. Adding constraints to the represented system may remove Boolean witnesses even when homogeneous kernel dimension grows.

The lexicographic construction, tensor powers of algebraic operators, and semantic-preserving hypergraph extensions are three different operations. Their relationships must be proved, not assumed from similar exponential dimensions.

## 3. Semantic invariance and evolving representations

For a finite Boolean relational system $\mathcal S=(X,\mathcal R)$ with $X=\{x_1,\ldots,x_n\}$ and local relations $R_j$,

$$
W(\mathcal S)=\{x\in\{0,1\}^n: \forall j,\ R_j(x|_{\operatorname{scope}(R_j)})=1\},
$$

$$
F_{\mathcal S}(x)=\bigwedge_jR_j(x|_{\operatorname{scope}(R_j)}),\qquad
D(\mathcal S)=\bigvee_{x\in\{0,1\}^n}F_{\mathcal S}(x).
$$

SAT means $W\ne\varnothing$; UNSAT means $W=\varnothing$. The witness set is fixed by the system, regardless of the maturity of its graph representation. The proposed graph is a network that can cover a whole finite system, with relations between individual variables and recursively encoded groups of variables.

Distinguish semantic boundaries of the system, structural invariants within a specified representation, and computational resource bounds for a specified model. An unresolved computational bound is not automatically a semantic boundary of the system, nor a proven limit of every possible representation.

## 4. Boolean-ring foundations

Use the Boolean ring

$$
\mathcal B_n=\mathbb F_2[x_1,\ldots,x_n]/\langle x_i^2-x_i\rangle_{i=1}^n,
\qquad \boxed{\mathcal O_0=\{\land,\lor,\oplus,0,1\}}.
$$

The exact identities are

$$
a\land b=ab,\quad a\oplus b=a+b,\quad a\lor b=a+b+ab,\quad \neg a=1+a.
$$

Addition is modulo two here. Every Boolean hyperedge function has a unique algebraic normal form (ANF):

$$
H(x)=\bigoplus_{I\subseteq[n]}c_I\prod_{i\in I}x_i,\qquad c_I\in\mathbb F_2.
$$

The expansion may be exponentially long; use factored expressions, shared DAGs and recursive generators where possible. XOR is already definable using ordinary Boolean connectives. Its explicit presence does not change standard complexity classes, but exposes parity, linear dependencies and exact cancellation as first-class evolutionary operations.

For the original Exact-One reference relation,

$$
\boxed{E(a,b,c)=a\oplus b\oplus c\oplus abc}.
$$

| a | b | c | AND | OR | XOR | Exact-One |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 | 1 | 0 |

For a clause set $C$,

$$
F_C(x)=\prod_{(i,j,k)\in C}(x_i\oplus x_j\oplus x_k\oplus x_ix_jx_k).
$$

Equivalently,

$$
E(a,b,c)=1\iff\begin{cases}a\oplus b\oplus c=1,\ab\oplus ac\oplus bc=0.\end{cases}
$$

Substituting $c=1\oplus a\oplus b$ reduces the quadratic equation to $ab=0$. Linear XOR-SAT is polynomially solvable by Gaussian elimination; the nonlinear remainder is the actual research target. Positive 1-in-3-SAT is NP-complete (Schaefer, 1978) and remains so even if P = NP.

## 5. Evolutionary hypergraph construction

Introduce the proposed typed architecture

$$
\mathfrak G_t=(V_t,E_t,\mathcal H_t,\mathcal L_t;\iota_t).
$$

$V_t$ includes original variables, derived features, algebraic objects and references to subgraphs. $E_t$ includes binary dependencies. $\mathcal H_t$ contains finite-arity relations or functions with explicit scope and semantics. $\mathcal L_t$ contains verified reusable operators and generators. The map $\iota_t$ records the original blow-up scaffold within the typed architecture when the system has the colouring-kernel encoding. This is a proposed design invariant, distinct from the original theorem about $H_B$.

A hyperedge is not merely an edge with several endpoints. A **semantic hyperedge** is a relation or operator on its incident objects; its scope may include encoded subgraphs, other hyperedges, witness families or entire operators. Each encoded object has a finite description, with a defined evaluation semantics. There is no predetermined finite arity cap on the grammar as a whole; each individual construction has finite arity. Recursive descriptions must have defined semantics and terminating evaluation whenever used as decision operations.

The persistent repertoire grows conservatively:

$$
\boxed{\mathfrak G_{t+1}=\mathfrak G_t\cup\Delta\mathfrak G_t}.
$$

Here union means componentwise extension with typed, compatible objects. Physical representations may be replaced by equivalent compact forms. Candidate mutations may be rejected or removed from the working population, while the verified repertoire is retained. The architecture must not confuse persistence of verified capabilities with monotonicity of every speculative candidate.

For a feature map $\Phi(x)=(x,f_1(x),\ldots,f_k(x))$,

$$
W'=\{(x,y):x\in W(\mathcal S),\ y_i=f_i(x)\},\qquad \pi_X(W')=W(\mathcal S).
$$

This conservative extension is the foundation of evolution without changing the original system.

For $\mathcal R=\{R_1,\ldots,R_m\}$ write

$$
W(\mathcal S)=\Join_{i=1}^mR_i,\qquad
H_J=\pi_J\left(\Join_{i\in I}R_i\right).
$$

For a correctly typed projection onto variables $J$ in the selected scopes,

$$
\boxed{W(\mathcal S)\Join H_J=W(\mathcal S)}.
$$

**Proof.** Each global witness satisfies the selected relations; its restriction belongs to the projection. Joining a logical consequence back into the witness relation preserves every witness and introduces none. The construction may be repeated on already derived hyperedges.

For instance, from $x+a+b=1$ and $x+c+d=1$ over the ordinary integers with Boolean variables, eliminating $x$ gives the four-argument hyperedge $a+b=c+d\le1$. This exact projection is not a free computation: its creation and evaluation costs are part of the model.

### 5.1. Unbounded expressiveness and finite derivations

The system has no prescribed absolute maximum number of objects, hyperedge arity, dimensions or generations. This does not mean an individual input is infinite. We separate the abstract evolving universe, the finite derivation used for an input, and the work of executing that derivation.

Let $\mathfrak G_0\subseteq\mathfrak G_1\subseteq\cdots$ be an increasing sequence of finite stages, retaining verified objects and rules (or immutable versions of them). Define the abstract union

$$
\mathfrak G_\infty=\bigcup_{t\ge0}\mathfrak G_t.
\tag{UB-1}
$$

**Proposition 5.1 (Finite support of a finite derivation).** Every finite collection $H$ of objects, edges, hyperedges and rule instances in $\mathfrak G_\infty$ is contained in some finite stage. In particular, if a finite derivation uses only these objects and rule instances, the entire derivation is available at a finite stage.

**Proof.** For each element $h\in H$, choose a finite stage $t(h)$ at which it first appears. For nonempty $H$, take $t_H=\max_{h\in H}t(h)$; for empty $H$ take $t_H=0$. Monotonicity gives $H\subseteq\mathfrak G_{t_H}$. $\square$

This statement neither bounds $t_H$ polynomially nor provides an algorithm for finding $H$. It proves that correctness of a finite construction need not depend on constructing a global boundary or materializing the union. A finite symbolic description can also denote objects that are never explicitly enumerated.

**Proposition 5.2 (Structural induction without a global size cap).** Consider finite well-founded expressions with leaves given by exact local relations (in particular the Exact-One byte), and constructors given by sound renaming, conjunction, existential projection and any additional semantically verified transformation. A constructor may accept an arbitrary finite list of subexpressions, including entire previously constructed hyperedges. Suppose each constructor preserves the stated relation semantics for all admissible arguments. Then every expression constructed by finitely many such applications has its stated relation semantics, regardless of its arity, depth or potential denoted size.

**Proof.** Induct on the height of the finite expression (or a topological ordering of its finite dependency DAG). Leaves are exact by hypothesis. At an internal node all child relations are exact by the induction hypothesis. Substitution of those relations into the constructor's semantic identity gives the exact output relation; for RC-1 this follows directly from conjunction and existential projection over the shared variables. The induction uses only finite dependencies and does not assume a maximum height or arity valid for all expressions. $\square$

A newly evolved constructor is eligible for the induction once its semantic identity is established and it has an effective implementation; rules may themselves be generated recursively. Induction over the full derivation of the new rule replaces checking all future concrete applications. A cyclic dependency is not covered unless it has an independently justified fixed-point or well-founded semantics.

**Corollary 5.3 (Finite symbolic description of the decision on every input).** Write the explicit input as $F=\bigwedge_{j=1}^m E_j$ on $n$ Boolean variables. The expression

$$
D(F)=\exists x_1\cdots\exists x_n\ \bigwedge_{j=1}^m E_j
\tag{UB-2}
$$

is constructed with $m$ local leaves, at most $m-1$ binary conjunctions and $n$ unary quantifier nodes for $m\ge1$ (the empty conjunction is true). The expression has polynomial encoding size and is constructed in polynomial time from an explicit input. If existential projection is retained as a symbolic operator, $n$ symbolic projections suffice to obtain a nullary expression. Its evaluation is not necessarily polynomial: a nullary expression denoting an answer is not the answer bit itself. This separates the proved finite derivation and semantic induction from the unresolved cost of obtaining the bit.

The universal statement in Proposition 5.2 is a finite mathematical proof, not an infinite sequence of experiments. No upper bound on the global system size is a prerequisite for this proof. Theorem 1.1 supplies the fixed generator and Proposition 1.3 supplies the time-independent denotation: the increasing sequence of stages represents or discovers finite parts of the already defined semantic universe, rather than creating the truth values of its instances.

## 6. Additive growth, complete coverage and dual SAT/UNSAT grounding

For indicator functions $r_t$ of an explored region and $\delta_t$ of a new region in a common finite ambient space,

$$
\boxed{r_{t+1}=r_t\oplus\delta_t\oplus r_t\delta_t},\qquad
u_{t+1}=u_t(1\oplus\delta_t),\quad u_t=1\oplus r_t.
$$

The AND term corrects overlapping regions. XOR alone is symmetric difference and would erase common witnesses.

For the separate characteristic-three linear encoding of positive Exact-One, $Ax=b$ with $x\in\{0,1\}^n$ and columns $a_i$, exactly one true literal is equivalent to the corresponding sum being 1 modulo 3. Define

$$
R_0=\{0\},\quad R_i=\sum_{j=1}^i\{0,a_j\},\quad R_{i+1}=R_i\cup(R_i+a_{i+1}).
$$

In the fixed ambient space $V=\mathbb F_3^m$, $U_i=V\setminus R_i$ satisfies

$$
\boxed{U_{i+1}=U_i\cap(U_i+a_{i+1})}.
$$

Translation and complementation commute, giving the identity by De Morgan's law. At completion, $b\in R_n$ means SAT and $b\in U_n$ means UNSAT. A partial failure to reach $b$ is not an UNSAT proof.

The additive-saturation mechanism is exact: if a collection $I$ satisfies

$$
\sum_{i\in I}\{0,a_i\}=L
$$

for a linear subspace $L$, then $R_n=L+R_{\mathrm{rest}}$ and

$$
\boxed{b\in R_n\iff\pi_L(b)\in\pi_L(R_{\mathrm{rest}})}.
$$

Two nonzero parallel or antiparallel columns over $\mathbb F_3$ already saturate their line. A higher-rank example uses independent $a,b,c$ and the six existing directions $a,b,c,a+b,a+c,b+c$; their subset sums cover $\mathbb F_3^3$ in the corresponding basis. To verify, target vectors with no coordinate 2 use only singleton directions; those with a 2 and a nonzero second coordinate can use suitable pair directions plus singletons (with two 2s use their pair and both singletons); a target with just one 2 uses all three pairs plus singletons in the other two coordinates; the target with three 2s uses all three pairs. This is a local saturation example, not a restriction to dimension three. Arbitrarily large saturated subspaces may be quotient out if their existence and witness reconstruction are established efficiently. Crucially, one cannot add new *independent* selectable columns merely because they are sums of old columns: doing so may change the reachable set. New hyperedges must preserve original dependencies.

## 7. Hyperedge composition, cancellation and exact certificates

For Boolean equations $p_i(x)=0$, every identity

$$
p_{\mathrm{new}}(x)=\bigoplus_iq_i(x)p_i(x)=0
$$

is a valid consequence on the original witness space. The multipliers $q_i$ may be evolved functions. In particular $p\oplus p=0$ regardless of the size of the identical represented function. The equivalence of generators must be established, not inferred solely from equal sizes.

Existential elimination is the exact AND–OR–XOR operation

$$
\boxed{\exists z\,f(x,z)=f(x,0)\oplus f(x,1)\oplus f(x,0)f(x,1)}.
$$

It may be recursively composed on arbitrary finite sets of variables. If the required projection is constructed, the nullary hyperedge $\pi_\varnothing W$ is $\{()\}$ for SAT and $\varnothing$ for UNSAT.

A SAT grounding is a witness checked against the original constraints. An UNSAT grounding can be a sound derivation, for example

$$
1=\bigoplus_i q_i p_i\quad\text{in }\mathcal B_n.
$$

The telescoping identity

$$
\bigoplus_i p_i\prod_{j<i}(1\oplus p_j)=1\oplus\prod_i(1\oplus p_i)
$$

shows existence of such a Boolean-ring identity when the equations are inconsistent. Proving the right-hand expression identically 1 may itself be difficult. A syntactically short expression is not automatically a polynomially checkable UNSAT certificate. The architecture investigates both endpoints of the same system; it does not assume NP = coNP or a short efficiently checkable proof for every UNSAT instance.

## 8. XOR feature evolution in unrestricted finite dimension

Let $F:\mathbb F_2^n\to\mathbb F_2^m$ be explicitly represented by quadratic Boolean polynomials. Define its polar form

$$
B_F(x,u)=F(x\oplus u)\oplus F(x)\oplus F(u)\oplus F(0).
$$

It is bilinear. The common radical

$$
U=\{u:B_F(x,u)=0\ \forall x\}
$$

can be obtained by linear algebra from the quadratic coefficients. For $L(u)=F(u)\oplus F(0)$, $L|_U$ is linear and

$$
F(x\oplus u)=F(x)\oplus L(u)\quad(u\in U).
$$

Choose a complement $Y$ with $\mathbb F_2^n=Y\oplus U$ and the quotient map $\pi:\mathbb F_2^m\to\mathbb F_2^m/L(U)$. Then

$$
\boxed{\exists x:F(x)=b\iff\exists y\in Y:\pi(F(y))=\pi(b)}.
$$

**Proof.** Write $x=y\oplus u$. The equation is equivalent to $L(u)=b\oplus F(y)$, which has a solution in $U$ exactly when the quotient condition holds. Solve the resulting linear system to reconstruct $u$.

A $d$-dimensional radical accounts for $2^d$ input displacements. The research question is whether conservative, efficiently constructed feature transformations can systematically expose further eliminable directions in nonlinear systems. A feature must not be treated as an unconstrained new variable.

A complementary exact coordinate transformation is

$$
\Phi(x,y,b)=(x,y,b\oplus x\cdot y),\qquad \Phi^2=\operatorname{id}.
$$

The graph relation $b=x\cdot y$ becomes the coordinate equation $r=0$ after transformation. This illustrates representation-dependent algebraic complexity; the cost and effect on all other relations must still be accounted for. It does not show that arbitrary simultaneous nonlinear constraints become easy.

## 9. Exact projection, linearization and recursive contraction

### 9.1 Potential size versus materialization

The recursive graph from Section 2 already grows as $2^t|V|$. Define

$$
N_{\mathrm{pot}}(t)=|V(\mathfrak G_t^{\mathrm{pot}})|,\qquad N_{\mathrm{mat}}(t)=|V(\mathfrak G_t^{\mathrm{mat}})|.
$$

Potential size refers to the finite structure generated by a description; materialized size refers to explicitly constructed objects. Also account for hyperedge descriptions, their evaluation, dependencies and the cost of the generators. The hypothesis permits exponential potential growth; it does not grant unit-cost access to an arbitrary exponentially large object.

### 9.2 SAT tables as families of systems

For assignments $x$ and a fixed clause universe $C_1,\ldots,C_m$, the incidence table is $M_{x,j}=C_j(x)$. Selection bits $s\in\mathbb F_2^m$ encode entire systems:

$$
D_n(s)=\bigvee_{x\in\mathbb F_2^n}\prod_{j=1}^m\bigl(1\oplus s_j(1\oplus C_j(x))\bigr).
$$

The truth table of $D_n$ contains $2^m$ system decisions, distinct from the assignment table of one system. The existing exhaustive SAT tables are intended as material for discovering exact recurring laws between system sizes, not as a scalable lookup table. The precise current table inventory must be retrieved from the live research corpus before running new experiments.

For the original colouring family, the witness generating function

$$
U_G(X)=\sum_{\sigma\in\operatorname{Col}_3(G)}\prod_{v\in V}X_{v,\sigma(v)}
$$

symbolically represents all valid witnesses. Its integer-coefficient semantics differs from parity over $\mathbb F_2$: substituting 1 gives the exact number of colourings, while reduction modulo two can hide an even nonzero number. Existential decision must retain OR or equivalent noncancelling semantics.

### 9.3 Involutive Möbius transformation

For a Boolean function $f$ with truth vector $v_f$, the ANF coefficients are

$$
c_I=\bigoplus_{J\subseteq I}f(1_J).
$$

Let

$$
M=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad M_n=M^{\otimes n},\qquad c=M_n v_f.
$$

Over $\mathbb F_2$, $M^2=I_2$. The Kronecker mixed-product identity gives

$$
\boxed{M_n^2=(M^2)^{\otimes n}=I_{2^n}}.
$$

Two exponentially dimensioned transformations cancel exactly if their composition is known symbolically. This is the rigorous sense of exponential cancellation in this example. Computing one arbitrary transformed truth table is not made polynomial in $n$ by the identity. Nor is the tensor operator automatically the lexicographic blow-up graph; an explicit correspondence must be constructed for any proposed combined operator.

### 9.4 Dual XOR-direction projections

For $u\in\mathbb F_2^n$, write $\tau_u f(x)=f(x\oplus u)$. Define

$$
\mathcal E_u f=f\lor\tau_u f=f\oplus\tau_u f\oplus f\tau_u f,
\qquad \mathcal A_u f=f\land\tau_u f=f\tau_u f.
$$

The operators are idempotent and commute within their respective families:

$$
\mathcal E_u^2=\mathcal E_u,\quad\mathcal A_u^2=\mathcal A_u,\quad
\mathcal E_u\mathcal E_v=\mathcal E_v\mathcal E_u,\quad
\mathcal A_u\mathcal A_v=\mathcal A_v\mathcal A_u.
$$

For $U=\operatorname{span}(u_1,\ldots,u_r)$ with independent generators,

$$
\boxed{\mathcal E_U f(x)=\bigvee_{u\in U}f(x\oplus u)},\qquad
\boxed{\mathcal A_U f(x)=\bigwedge_{u\in U}f(x\oplus u)}.
$$

Each independent new generator doubles the subspace by a disjoint translate, establishing these formulas by induction. Complementation gives

$$
\boxed{1\oplus\mathcal E_U f=\mathcal A_U(1\oplus f)}.
$$

For the full space,

$$
D(C)=\mathcal E_{\mathbb F_2^n}F_C(x),\quad
1\oplus D(C)=\mathcal A_{\mathbb F_2^n}(1\oplus F_C)(x).
$$

The result is constant in $x$. This defines exact SAT and UNSAT grounding in the same algebra, not an efficient implementation of the projection for general $F_C$.

### 9.5 Exponential compensation as a quotient

Both projected functions are constant on cosets of $U$. For $\dim U=r$,

$$
\boxed{|\mathbb F_2^n/U|=\frac{2^n}{2^r}=2^{n-r}}.
$$

If $r\ge n-k\log_2 n$, then $2^{n-r}\le n^k$. This makes the intuition of exponential growth compensated by exponential reduction exact at the level of cardinality. Merely dividing exponential quantities does not prove a runtime bound. The class result must itself be constructed and evaluated without hiding the eliminated enumeration.

An exact useful special case is a given factorization $f(x)=g(Bx)$ with $B\in\mathbb F_2^{q\times n}$ of full row rank. Taking $U=\ker B$ gives $f(x\oplus u)=f(x)$ for every $u\in U$ and

$$
\boxed{\exists x:f(x)=1\iff\exists y\in\mathbb F_2^q:g(y)=1}.
$$

Each valid $y$ has $2^{n-q}$ preimages; a witness is recovered by Gaussian elimination. If the factorization is efficiently available, $g$ efficiently evaluable and $q=O(\log n)$, the decision is polynomial. The existence of such usable factorizations in general is not established.

The proposed evolutionary grammar investigates compact, verifiable forms of

$$
\Psi\circ\Phi=\operatorname{id},\qquad H\oplus H=0,\qquad \mathcal E_Uf=h\circ\pi_U,
$$

alongside saturation and recursive composition. These are explicit targets for exponentially structured compensation, not a universal rule that exponentials cancel.

### 9.6 The one-byte foundation: all local states simultaneously

The starting object is one byte, not a precomputed global decision table. Number the eight assignments by $j=a+2b+4c$, where $a,b,c\in\{0,1\}$. Store the characteristic function of a relation as the mask

$$
\operatorname{mask}(f)=\sum_{j=0}^{7}2^j f(j).
$$

Bit $j$ is the value at assignment $j$; display bytes from bit 7 to bit 0. Thus the variable masks and Boolean operations are

| Object | Binary | Hexadecimal |
|---|---|---|
| $A$ | `10101010` | `AA` |
| $B$ | `11001100` | `CC` |
| $C$ | `11110000` | `F0` |
| $A\land B\land C$ | `10000000` | `80` |
| $A\lor B\lor C$ | `11111110` | `FE` |
| $A\oplus B\oplus C$ | `10010110` | `96` |
| $E=A\oplus B\oplus C\oplus ABC$ | `00010110` | `16` |

Hence

$$
\boxed{\operatorname{mask}(E)=\mathtt{0x96}\oplus\mathtt{0x80}=\mathtt{0x16}.}
$$

The allowed bits are exactly $j\in\{1,2,4\}$. The forbidden mask is `0xE9`. The byte covers the complete local relation and its complement; the three satisfying assignments need not be examined separately.

For two masks on the same variables, AND is intersection, OR is union, and XOR is symmetric difference. In particular

$$
M\lor N=M\oplus N\oplus(M\land N),\qquad
M\oplus M=0,\qquad \overline M=M\oplus\mathtt{0xFF}.
$$

There are exactly $2^8=256$ Boolean functions on three inputs. Every one has a byte representation and an AND–OR–XOR expression with constants. This is finite local functional completeness. By Theorem 1.1 the relation encoded by the byte generates an NP-complete constraint language. The byte is the fixed generator, not a bound on the size of the instances. A fixed finite decision table is in P; this fact is distinct from uniform polynomial evaluation of the generated language.

### 9.7 The byte-to-system lifting theorem

For an instance $F$ with variables $x_1,\ldots,x_n$, let $C$ be its list of positive Exact-One clauses. Each local clause uses precisely the same relation $E$ above. For $c=(i,j,k)$, let $\rho_c(x)=(x_i,x_j,x_k)$ be the restriction map. Then

$$
\boxed{F(x)=\bigwedge_{c\in C}E(\rho_c(x))=\prod_{c\in C}E(\rho_c(x)).}
$$

Equivalently, if $M_c$ is the local byte, its lifted bit at global assignment $x$ is $M_c[\rho_c(x)]$. Local masks must be aligned on their shared variables before composition. The complete system can be represented initially by the clause incidence hypergraph and $m=|C|$ occurrences of the constant byte `0x16`; this requires only polynomial encoding size. The expanded global mask has $2^n$ bits, but its local-factor description need not be expanded.

For an arbitrary Boolean predicate $f$ on $d+1$ coordinates, let $f_0,f_1$ be its cofactors along the last coordinate. In the Boolean ring,

$$
f(x,z)=f_0(x)\oplus z\bigl(f_0(x)\oplus f_1(x)\bigr).
$$

The exact existential and universal projections are

$$
\boxed{\exists_z f=f_0\oplus f_1\oplus f_0 f_1,\qquad \forall_z f=f_0 f_1.}
$$

**Proof.** Substitution gives $f_0$ at $z=0$ and $f_1$ at $z=1$. The first projection is the Boolean OR of these two cofactors, the second is their AND. Repeating the operation eliminates any chosen set of coordinates. The final nullary predicate is the SAT bit; its complement is the UNSAT bit. $\square$

At the byte level, if $P_u$ permutes the bits by $j\mapsto j\oplus u$ for a coordinate direction $u\in\{1,2,4\}$, then the lifted existential projection is

$$
\operatorname{mask}(\mathcal E_u f)=M\oplus P_uM\oplus(M\land P_uM).
$$

Its paired bits agree, so one representative per pair suffices for the projected mask. Complementing before and after the operation gives the universal projection. This is the same algebra at every dimension, not a special operation restricted to one byte or three colours.

The growth step and elimination step can be described together:

$$
\mathcal G_{t+1}=\mathcal G_t\cup\Delta\mathcal G_t,
\qquad f_{t+1}=\mathcal E_{U_t}f_t.
$$

The first equation retains and extends the computational substrate. The second removes decision coordinates by an exact projection, where $U_t$ is a subspace of the current coordinate space and the result is represented on its quotient. These are distinct operations. A larger graph can carry a smaller unresolved decision space. A valid derived hyperedge must represent the projected predicate exactly and preserve existential satisfiability. No complexity reduction is inferred merely from writing the projection symbol.

### 9.8 Explicit one-byte grounding of the eight-variable blind core

The earlier PNP-001 XOR/carry investigation produced the positive Exact-One instance

$$
F_8=\{146,012,036,256,234,045,157\},
$$

where `146` denotes the clause on variables $x_1,x_4,x_6$ (indices start at zero). The seven parity equations reduce the 256 Boolean assignments to an affine space of dimension three. Enumerating its elements in increasing order of the integer $\sum_{i=0}^7 2^i x_i$ gives

$$
(7,49,82,100,156,170,201,255).
$$

In that order, bit $j$ of a violation mask is 1 exactly when the corresponding parity candidate violates the clause's remaining quadratic carry constraint (equivalently, all three clause variables are 1).

| Clause | Violation mask (binary) | Hex |
|---|---|---|
| 146 | `10000100` | `84` |
| 012 | `10000001` | `81` |
| 036 | `11000000` | `C0` |
| 256 | `10001000` | `88` |
| 234 | `10010000` | `90` |
| 045 | `10000010` | `82` |
| 157 | `10100000` | `A0` |

Their XOR is

$$
\boxed{\mathtt{84}\oplus\mathtt{81}\oplus\mathtt{C0}\oplus\mathtt{88}\oplus\mathtt{90}\oplus\mathtt{82}\oplus\mathtt{A0}=\mathtt{FF}.}
$$

For this particular instance, every parity candidate violates an odd number of constraints. Thus XOR of the seven violation predicates is the constant 1 on the entire affine candidate space. This is a sound UNSAT certificate; the OR of the masks is also `FF`. The XOR identity is sufficient but not necessary for UNSAT in general. For example, identical violation predicates can cancel in XOR while their union remains nonempty.

The original system is unchanged. The additional hyperedge represents a derived identity that grounds the UNSAT decision in one byte. This is a concrete example of an algebraic shortcut; no inference is made that every larger instance has an analogous certificate of polynomial description or derivation cost.

**Reproducibility.** The accompanying revision check recomputes these masks from the original clauses and exhaustively checks the byte projection identity for all 256 masks along all three coordinate directions (768 cases). All checks pass. These are exact finite checks, not an asymptotic proof.

### 9.9 Higher-dimensional XOR evolution: a constructive approximation theorem

Following linear parity elimination, every positive Exact-One clause reduces to a product of two affine forms $q_i(y)=\ell_i(y)\ell'_i(y)=0$ on $\mathbb F_2^d$. For a genuinely quadratic constraint let $P_i=\operatorname{span}(a_i,b_i)$ in the dual space, where $a_i,b_i$ are the independent linear parts of its two factors. A feature subspace $W$ linearizes all these products on each fibre of its feature map if $W\cap P_i\ne\{0\}$ for every such $i$: modulo $W$, the two factors have linearly dependent linear parts, and the Boolean identity $z^2=z$ makes their product affine. Conversely, if the intersection is trivial, the two restrictions have independent linear parts and their product is genuinely quadratic on every fibre.

Construct $W$ greedily from zero. Whenever $W\cap P_i=\{0\}$, adjoin $P_i$ to $W$. Every step adds exactly two independent dimensions. Let $W_*$ have minimum dimension among subspaces satisfying all the intersection conditions. If the greedy procedure adjoins $k$ planes, these form a direct sum. The nonzero vectors chosen by $W_*$ from each of these planes are independent, so $\dim W_*\ge k$. Consequently

$$
\boxed{\dim W=2k\le 2\dim W_*.}
$$

The construction is polynomial using Gaussian elimination. Fixing each of the $2^{\dim W}$ feature assignments leaves an affine system, decidable by Gaussian elimination; summing its solution counts gives the exact number of witnesses. Thus

$$
T(F)\le 2^{\dim W}\operatorname{poly}(N).
$$

This is a proved conditional acceleration: logarithmic minimum feature dimension is sufficient for polynomial decision. It does not assert logarithmic feature dimension for arbitrary instances. The evolution may search for other exact representations, cancellations and hyperedge operators rather than be restricted to this feature space.

**Recomputed finite results.** The existing `xor_hyperedge_backdoor.py` was rerun for this revision: all 800 seeded random small instances agreed with exhaustive enumeration (453 SAT and 347 UNSAT). On the shared-factor family $\operatorname{EXACT1}(x_0,x_i,x_{m+i})$ for $1\le i\le m$, the number of solutions is $2^m+1$: if $x_0=1$, the other variables are zero; if $x_0=0$, each pair has exactly two choices. At $m=1000$, the parity space has dimension 1001 and the greedy feature dimension is two, leaving four affine cases. This family demonstrates the mechanism at scale but is not a general hardness benchmark.

### 9.10 Affine exclusion hyperedges and exact counting

In the same parity space $A=\{x:Mx=\mathbf1\}$, the forbidden part of clause $i$ is $B_i=A\cap\{x_{a_i}=x_{b_i}=1\}$. Therefore

$$
W=A\setminus\bigcup_i B_i,\qquad |W|=\sum_{I\subseteq[m]}(-1)^{|I|}\left|\bigcap_{i\in I} B_i\right|,
$$

where the empty intersection is $A$. Every intersection is an affine space or empty. A consistent affine system of rank $r$ on $n$ variables has $2^{n-r}$ points. Canonicalizing its affine equations permits identical intersection hyperedges to be merged and their integer coefficients summed, deleting zero coefficients. Integer addition is essential here: reducing the count modulo two loses even nonzero witness counts. For each new exclusion $B$, the signed representation is updated by retaining every old term $c[H]$ and adding $-c[H\cap B]$.

If $\kappa$ is the maximum number of distinct nonzero affine terms retained during this procedure, its time is bounded by $m\kappa\operatorname{poly}(N)$, including canonicalization and integer arithmetic. This is an output-sensitive bound for the intermediate representation, not a universal bound on $\kappa$.

The existing `xor_affine_union_check.py` was rerun: all 800 seeded random tests agreed with the exact reference; the eight-variable core had zero witnesses, peak nine retained affine spaces and 33 intersection operations. The shared-factor/selector experiments also exhibit cases in which the number of retained spaces grows exponentially. Evolution must be permitted to discover a different representation for these cases; neither a successful small test nor the failure of this particular representation establishes a general complexity-class result.

### 9.11. Recursive hyperedge contraction

The global feature dimension of Section 9.9 controls the cost of one particular algorithm: enumeration of every joint feature assignment. It need not control a recursive algorithm which contracts local hyperedges and retains only their common interface. The distinction can be made exact without changing the underlying system.

**Proposition 9.11 (Exact recursive contraction).** Let $A$ and $B$ be finite relational subsystems with disjoint internal variables and a shared interface $Y$. Write $X$ and $Z$ for their respective external variables. Let $H_A(x,y)$ and $H_B(y,z)$ be the exact existential projections of the two subsystems onto their interfaces. The projected predicate of their union, after eliminating $Y$, is

$$
\boxed{H_{A\cup B}(x,z)=\bigvee_{y\in\{0,1\}^{|Y|}}\bigl(H_A(x,y)\land H_B(y,z)\bigr).}
\tag{RC-1}
$$

For exact counting, let $C_A(x,y)$ and $C_B(y,z)$ count their compatible internal assignments. Then

$$
\boxed{C_{A\cup B}(x,z)=\sum_y C_A(x,y)C_B(y,z).}
\tag{RC-2}
$$

**Proof.** With fixed interface values, assignments to disjoint internal variable sets are independent and concatenate uniquely. Existence therefore combines by conjunction, and counts multiply. Distinct interface assignments are disjoint cases; existential disjunction or integer summation gives the claimed projected relation or count. The same argument applies when a subsystem is itself the result of earlier contractions. $\square$

A contraction is a new hyperedge on the remaining boundary, and it may represent an entire subgraph. Neither the number of internal assignments nor the number of global feature combinations is its table size. For an explicitly given boundary of size $b$ and eliminated interface of size $s$, direct Boolean or counting contraction takes $O(2^{b+s})$ table operations. The cost of discovering an appropriate interface, obtaining the two input tables, and integer bit arithmetic must also be included. This is the standard relational/dynamic-programming composition law; its purpose here is to integrate exact recursive contraction into the evolutionary architecture, not to claim that variable elimination is new.

**Corollary 9.12 (Recursive interface bound).** Suppose a binary decomposition of the constraints into $L$ leaves is effectively constructed, with every internal combination involving at most $w$ distinct live boundary variables before eliminating their shared internal interface. The live boundary of each subsystem must contain all its variables shared with the rest of the system, so that a variable is eliminated only after all constraints containing it have been included. Given exact leaf tables, contraction evaluates the decision in $O(L2^w\operatorname{poly}(N))$ bit operations, including the cost of bounded-size table indexing. For counting, intermediate integers have at most $n+1$ bits when the original system has $n$ Boolean variables, since each entry counts a subset of assignments on a subset of those variables. Thus integer multiplication and addition add only a polynomial factor. With polynomial construction cost, polynomial $L$ and $w=O(\log N)$, the total cost is polynomial.

This sufficient condition is local, unlike the global feature-space requirement of Section 9.9. It does not assert that every instance admits such a decomposition, or that symbolic boundary representations must be explicit tables.

### 9.12. A connected Exact-One family separating global feature dimension from recursive work

For $r\ge1$, define $F_r$ on $4r-1$ distinct Boolean variables by

$$
\begin{aligned}
\operatorname{EXACT1}(a_i,b_i,c_i), &\quad 1\le i\le r,\\
\operatorname{EXACT1}(c_i,c_{i+1},d_i), &\quad 1\le i<r.
\end{aligned}
\tag{RC-3}
$$

The incidence graph is connected, and there are $2r-1$ clauses. Each block contains a local constraint and consecutive blocks are joined by a connector constraint.

**Theorem 9.13.** For the family $F_r$, the parity space has dimension $2r$, the minimum global linearizing feature dimension is exactly $r$, and the plane-greedy construction of Section 9.9, with local clauses processed before connectors, selects $r$ planes and has feature dimension $2r$. Nevertheless, the complete witness count is obtainable using a two-state recurrence in $O(r)$ integer operations and $O(r^2)$ elementary bit operations. The family and its recurrence are uniform in $r$.

**Proof (parity and global feature dimension).** The free coordinates are $a_i,c_i$ for $1\le i\le r$. The XOR equations uniquely determine

$$
b_i=1\oplus a_i\oplus c_i,\qquad d_i=1\oplus c_i\oplus c_{i+1}.
$$

Every local clause has residual product $a_ic_i=0$, and each connector has residual product $c_ic_{i+1}=0$. In the dual of the $2r$-dimensional free-coordinate space, let $\alpha_i$ and $\gamma_i$ be the coordinate functionals on $a_i$ and $c_i$. The local quadratic planes $P_i=\operatorname{span}(\alpha_i,\gamma_i)$ are a direct sum. Any global feature subspace $W$ that linearizes every local product on every fibre must meet each $P_i$ nontrivially. Choosing one nonzero vector in each intersection gives $r$ independent vectors in $W$, so $\dim W\ge r$. Conversely, $W_*=\operatorname{span}(\gamma_1,\ldots,\gamma_r)$ meets all local and connector planes, and $\dim W_*=r$. Hence

$$
\boxed{\dim W_*=r.}
$$

The greedy construction adds each independent local plane, reaching the entire dual space before it processes any connector. It therefore selects $k=r$ planes, and $\dim W=2r$. This forces $2^{2r}$ classes for that greedy global enumeration; even an optimal globally linearizing subspace has $2^r$ classes if all fibres are enumerated.

**Proof (recursive contraction).** Let $A_i$ and $B_i$ count assignments to the first $i$ blocks and their $i-1$ connectors conditional on $c_i=0$ and $c_i=1$, respectively. For the first block, $(A_1,B_1)=(2,1)$. A local clause has two extensions when $c_i=0$ and one when $c_i=1$. The connector has exactly one extension for each pair other than $(1,1)$, which has none. Therefore

$$
\boxed{\begin{aligned}
A_{i+1}&=2(A_i+B_i),\\
B_{i+1}&=A_i,
\end{aligned}}\qquad
\begin{pmatrix}A_{i+1}\B_{i+1}\end{pmatrix}
=\begin{pmatrix}2&2\\1&0\end{pmatrix}
\begin{pmatrix}A_i\B_i\end{pmatrix}.
\tag{RC-4}
$$

The count is $Z_r=A_r+B_r$. Each step is an instance of (RC-2) on a one-bit interface. At step $i$ the two integers are bounded by $2^{4i-1}$, so additions and multiplication by two cost $O(i)$ bit operations. The total is $O(\sum_{i=1}^r i)=O(r^2)$, with $O(r)$ bits of recurrence working storage apart from input and output. A witness, for example $c_i=0$, $a_i=1$, $b_i=0$, $d_i=1$, is also constructible in linear output work. $\square$

For $r\ge3$, the count itself obeys $Z_r=2Z_{r-1}+2Z_{r-2}$ with $Z_1=3$ and $Z_2=8$. In particular, its magnitude grows exponentially, while its bit length and exact evaluation cost remain polynomial. This is an explicit realization of exponential representational capacity with polynomial evaluation, not a division of formal cardinalities alone.

**Interpretation.** Global linearization dimension is not a necessary condition for efficient exact evaluation of a connected system. The implication “linear $k$ implies that every hypergraph approach is exponentially expensive” is false. The narrower implication “linear $k$ makes enumeration of every greedy global fibre exponential” is correct. The family is a structured path of blocks, and its efficient contraction is consistent with known bounded-width dynamic programming. It does not resolve high-width random or expander-based Exact-One instances, or establish that a suitable local decomposition can always be found.

### 9.13. Reproducible computational results

The script `recursive_hyperedge_test.py`, using the existing `xor_hyperedge_backdoor.py`, was rerun for this revision. It independently enumerates every Boolean assignment for $F_r$ with $1\le r\le5$ and verifies agreement with (RC-4). The larger connected systems verify the parity dimension and greedy selection count; their witness counts are obtained from the proved recurrence, not independent exhaustive enumeration.

| Variables $n$ | Blocks $r$ | Parity dimension | Greedy planes $k$ | Greedy feature dimension | Recursive states | Count bit length |
|---:|---:|---:|---:|---:|---:|---:|
| 99 | 25 | 50 | 25 | 50 | 2 | 37 |
| 199 | 50 | 100 | 50 | 100 | 2 | 73 |
| 499 | 125 | 250 | 125 | 250 | 2 | 182 |
| 999 | 250 | 500 | 250 | 500 | 2 | 363 |

For $n=999$, the explicit greedy enumeration would visit $2^{500}$ feature assignments; the recurrence has two scalar states at each of 250 stages.

A separate reproducible diagnostic samples ten random positive Exact-One formulas for each $n$, using `Random(259)` and $m=\operatorname{round}(0.62n)$ independently drawn triples of distinct variables (duplicate clauses across draws are permitted). All ten parity systems at each size were consistent. The experiment measures greedy planes, not the complete decision runtime.

| Variables | Trials | Minimum $k$ | Maximum $k$ | Mean $k/n$ (rounded) |
|---:|---:|---:|---:|---:|
| 100 | 10 | 7 | 11 | 0.091 |
| 200 | 10 | 14 | 24 | 0.093 |
| 500 | 10 | 44 | 51 | 0.094 |
| 1000 | 10 | 86 | 98 | 0.092 |

These measurements are compatible with linear growth of $k$ for this sampling protocol; they are not an asymptotic proof, a hardness classification, or a full solver benchmark. The density 0.62 is the experimental setting, not a phase-transition theorem established here. No SAT/UNSAT reference classification, affine-exclusion peak $\kappa$, full evolutionary work $W_g$, or expander benchmark was obtained for these 40 random formulas. No conclusion about H5 or H6 for arbitrary instances is drawn from these measurements.

### 9.14. Author's remark on linear growth of the feature parameter

The author rejects the extrapolation that the effective feature parameter of the evolving hypergraph must grow linearly with input size. The graph can introduce recursively defined hyperedges and change the mathematical operators themselves, rather than merely selecting additional planes in an unchanged dual space. In the author's interpretation, a persistent linear parameter after full algebraic evolution is incompatible with the proposed automatic compensation mechanism.

The original measured parameter $k$ must nevertheless retain its definition from Section 9.9: the number of planes selected by the specified global greedy construction on a given representation. For the connected family of Theorem 9.13,

$$
 k(F_r)=r=\frac{n+1}{4},\qquad \dim W=2r.
$$

Thus linear growth is possible for the original parameter, and no finite sampling argument is needed to establish that fact. What is not implied is linear growth of the number of globally enumerated features in a recursively contracted representation. To distinguish these quantities, let $k_{\mathrm{enum}}(F,D)$ count the global feature planes whose joint assignments are explicitly enumerated by a specified decision implementation $D$ (zero when no such enumeration is performed). For the recurrence (RC-4),

$$
 k_{\mathrm{enum}}(F_r,D_{\mathrm{RC}})=0,\qquad
 k(F_r)=\Theta(n).
$$

This separation is exact. The author's stronger assertion concerns the effective representation after evolution, not a denial of the established raw greedy calculation. In particular, the forty random measurements in Section 9.13 cannot establish a representation-independent linear lower bound. Conversely, eliminating explicit global enumeration alone does not bound the cost of the replacement operator; the uniform polynomial attainment assertion in Section 11.2 specifies the full claimed conclusion.

### 9.15. Symbolic hyperedges and the width objection

An explicit interface table has $2^w$ possible entries for $w$ Boolean variables. This is not a necessary storage or evaluation cost for a symbolic relation on those variables. A previously discussed example is the class of perfect-matching interfaces. A matching graph $M$ with labelled ports $B$ attached to its vertices defines

$$
H_M(x)=\mathbf1[\text{selected ports attach to distinct vertices and }M-S(x)\text{ has a perfect matching}],
$$

where $S(x)$ is the set of vertices attached to selected ports. Take two vertex-disjoint such graphs and replace each common pair of ports by an internal edge connecting its endpoints. Denote the resulting graph by $M_1\bowtie M_2$; parallel internal edges may be retained. Then

$$
 H_{M_1\bowtie M_2}(x,z)=\bigvee_y\bigl(H_{M_1}(x,y)\land H_{M_2}(y,z)\bigr).
$$

Indeed, selected connecting edges of a perfect matching determine a compatible common assignment $y$; deleting their endpoints leaves matchings in the two constituent graphs. Conversely, the constituent matchings and the connecting edges selected by $y$ form a perfect matching of the combined graph after removal of selected external port vertices. Its representation size is additive up to the number of connected ports, and perfect-matching decision is polynomial. This is a closure result for the specified class, not an assertion of novelty for matching or relational contraction.

Consequently neither the raw greedy parameter nor explicit boundary width alone measures the work of all evolved hyperedges. The result does not claim that arbitrary positive Exact-One formulas are matching interfaces: in particular an equality relation on three Boolean ports admits both even and odd weights, whereas a single matching signature has fixed parity. The distinction between the raw structural parameter and actual symbolic evaluation is the point of this remark.

### 9.16. Equality branches and XOR–matching contraction

Write $E(x,y,z)=\operatorname{EXACT1}(x,y,z)$. Over the Boolean ring, the three-port equality relation has the exact representations

$$
\begin{aligned}
Q(x,y,z)&=(1\oplus x\oplus y)(1\oplus y\oplus z)\\
&=1\oplus x\oplus y\oplus z\oplus xy\oplus xz\oplus yz,\\
Q(x,y,z)&=\exists a,b\,[E(x,a,b)\land E(y,a,b)\land E(z,a,b)].
\end{aligned}\tag{EQ-1}
$$

Its byte mask is `81`, in the bit order of Section 9.6. For the second identity, subtract the three integer Exact-One equations pairwise. Conversely, for $x=y=z=t$, choose $(a,b)=(1-t,0)$. Thus equality branches can be constructed within the same relation algebra. This is a decision-preserving gadget, not a parsimonious counting gadget: when $t=0$ there are two possible auxiliary assignments.

**Proposition 9.14 (Occurrence-two decision).** Positive Exact-One formulas in which every variable occurs at most twice admit polynomial-time decision.

*Proof.* Make one vertex per clause, an edge for every variable occurring in two distinct clauses, and one private dummy vertex and incident edge for every variable occurring once. Join all dummy vertices by a clique; if the total vertex count is odd, add one further dummy to that clique. A satisfying assignment chooses disjoint edges covering every clause vertex. The unused dummy vertices have even cardinality, so can be paired within the clique. Conversely, a perfect matching selects exactly one variable at every clause vertex. Isolated unused variables are irrelevant; clauses are assumed to contain distinct variables. Parallel variable edges can retain their labels for witness extraction. The constructed graph has polynomial size and perfect matching is decidable in polynomial time. $\square$

**Theorem 9.15 (Component-parity quotient for branching interfaces).** Consider a closed Exact-One network on $m$ clause vertices, with variables of occurrence two represented by ordinary edges of a graph $M$ and variables of occurrence three represented by sets $S_1,\ldots,S_b$ of three distinct clause vertices. Let $\mathcal C$ be the connected components of $M$ and define

$$
 A_{Cj}=|C\cap S_j|\bmod2,\qquad c_C=|C|\bmod2.
$$

If $At=c$ over $\mathbb F_2$ is inconsistent, the network is unsatisfiable. Otherwise, set

$$
 d=b-\operatorname{rank}_{\mathbb F_2}(A).\tag{EQ-2}
$$

For $t\in\{0,1\}^b$, define $U(t)=\bigcup_{j:t_j=1}S_j$. Then the exact decision is

$$
\boxed{D(F)=\bigvee_{t:At=c}
\left[\mathbf1[\{S_j:t_j=1\}\text{ is pairwise disjoint}]
\land\operatorname{PM}(M-U(t))\right].}\tag{EQ-3}
$$

Here $\operatorname{PM}$ is the perfect-matching decision predicate, including the empty graph. The selected family is indexed by $j$, so two selected variables with identical supports are also disallowed. With standard Gaussian elimination and polynomial-time matching, the total decision and witness-construction cost is $2^d\operatorname{poly}(N)$, polynomial when $d=O(\log N)$.

*Proof.* Fix the branch selection $t$. Selected branch variables cover their incident clause vertices; any overlap makes Exact-One impossible. In the disjoint case each remaining vertex must be covered by exactly one ordinary edge, which is precisely a perfect matching of $M-U(t)$. A perfect matching covers an even number of vertices in each original component $C$. Therefore $|C|-\sum_j |C\cap S_j|t_j$ is even, giving the linear system. Solving this system yields an affine space of $2^d$ branch selections; applying the disjointness and matching tests to each is necessary and sufficient. A successful matching together with the selected branches reconstructs a satisfying assignment. The inconsistent linear case requires polynomial work only. $\square$

The component-parity matrix is not in general the full clause-incidence parity matrix. When all variables have occurrence three, $M$ has only singleton components, so the two matrices coincide. For arbitrary mixtures, the component equations are necessary projections of the clause constraints; the matching test accounts for the remaining nonlinear conditions. Higher-arity branches can be treated by the same component-parity proof, with finite explicit incidence sets, but this alone does not bound $d$.

The implementation `pnp001/eq3_xor_matching.py` was rerun for this revision. It uses Gaussian elimination on bit masks and NetworkX maximum-cardinality matching. All 300 small mixed networks (4, 6 and 8 clause vertices; 100 per size) agreed with exhaustive assignment decision. The larger tests use cubic incidence networks with no ordinary edges and equal numbers $n=m=b$ of variables and clause vertices; ten random and ten planted satisfiable networks per size were generated with seed 301.

| $n=b=m$ | Random SAT / trials | Planted SAT / trials | Maximum consistent $d$ | Maximum random / planted candidates tested |
|---:|---:|---:|---:|---:|
| 99 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |
| 198 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |
| 501 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |
| 999 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |

All forty random parity systems were consistent. These are outputs of the exact decision algorithm, not independently benchmarked large-instance solver classifications. In these tests the potential $2^b$ branch assignments were reduced to at most four candidates by parity elimination. The observed small nullity is a property of the sampled matrices, not a universal bound. The original greedy plane count $k$, the graph width $w$, and this residual nullity $d$ are distinct parameters.

### 9.17. Occupancy quotients for repeated incidence columns

**Proposition 9.16 (Exact occupancy compression).** Let $J$ be a group of $s\ge1$ variables with identical nonzero clause-incidence columns in a positive Exact-One system with distinct variables in each clause. Replace all occurrences of the group by one occupancy variable

$$
 u_J=\sum_{j\in J}x_j\in\{0,1\}.\tag{OQ-1}
$$

The resulting Exact-One system, allowing reduced clause arities, is satisfiable if and only if the original system is satisfiable. Every reduced witness lifts to an original witness by assigning all group variables zero when $u_J=0$, or choosing one of the $s$ variables to be one when $u_J=1$. For disjoint groups of identical columns the exact original count is

$$
 \#F=\sum_{u\in W(F')}\prod_J |J|^{u_J}.\tag{OQ-2}
$$

Unconstrained variables, if retained in the input, contribute separate factors of two.

*Proof.* Every clause containing one member of $J$ contains all of them. At least one such clause exists and enforces $\sum_{j\in J}x_j\le1$. In each clause the group's total contribution is therefore exactly its occupancy. Substitution preserves every integer clause equation; the stated lift is independent between groups and accounts for precisely the stated multiplicity. Grouping incidence columns is polynomial in the explicitly encoded input size. $\square$

**Corollary 9.17 (Linear raw nullity with a one-bit occupancy quotient).** For $r\ge3$, consider the cubic family with indices modulo $r$,

$$
 E(a_i,b_i,c_{i+j}),\qquad 0\le i<r,\quad j=0,1,2.\tag{OQ-3}
$$

The full parity matrix has rank at most $2r$, because each pair $a_i,b_i$ has identical columns. Its nullity is at least $r$. Yet occupancy compression gives $u_i+c_{i+j}=1$ for each $i,j$. Subtracting the equations yields $c_i=c_{i+1}$ for every $i$, and therefore $c_i=t$ and $u_i=1-t$ for one Boolean $t$. There are exactly two quotient witnesses and $1+2^r$ original witnesses. Both decision and witness reconstruction take polynomial time; the explicit count has $O(r)$ bits. This is a concrete compensation of linear nullity without enumerating its $2^r$ or more parity candidates. It is not a bound for arbitrary rank-deficient networks.

### 9.18. Relation to established symbolic contraction methods

In the Holant formulation, a constraint network has partition function

$$
 Z(\Omega)=\sum_{\sigma:E\to\{0,1\}}\prod_{v\in V}f_v(\sigma|_{E(v)}).
$$

For nonnegative Boolean signatures, $Z>0$ is decision. In a signature network with compatible covariant and contravariant ports, inverse basis transformations cancel on contracted edges; this is the established holographic mechanism. The 2026 work on vanishing signatures and orbit closure gives a precise invariance setting, not a general polynomial evaluation theorem. Even delta-matroid edge CSPs provide a broader known tractable class, with explicit constraints in the cited algorithm. Equality saturation and Ruler supply established methods for retaining equivalent representations and deriving rewrite rules. Hypergraph rewriting, tensor-network contraction, knowledge compilation and fractional hypertree decompositions are further relevant precedents. The integration here concerns the original blow-up invariant, exact XOR operators and their evolutionary reuse; none of those established fields is claimed as new. In particular, adding unrestricted $EQ_3$ to a matching-signature grammar does not by itself prove tractable closure: Theorem 9.15 explicitly charges the residual branch search.

### 9.19. A sharp universal rank bound after occupancy compression

**Theorem 9.18 (Post-occupancy rank and nullity).** Let $F$ be any explicitly encoded finite positive Exact-One formula whose clauses contain at most three distinct variables. Remove variables of zero incidence and apply Proposition 9.16 to every class of identical nonzero incidence columns. Let $A\in\mathbb F_2^{m\times n}$ be the resulting clause-incidence matrix, where $n$ counts the remaining occupancy variables and $r=\operatorname{rank}_{\mathbb F_2}A$. Then

$$
\boxed{r\ge\lceil n/2\rceil,\qquad d:=n-r\le\lfloor n/2\rfloor.}
\tag{RB-1}
$$

If the parity equations $Ax=\mathbf1$ are inconsistent, the original formula is unsatisfiable. Otherwise, their solution space is affine of dimension $d$ and has exactly $2^d$ elements, so

$$
|\{x:Ax=\mathbf1\}|=2^d\le 2^{\lfloor n/2\rfloor}.
\tag{RB-2}
$$

*Proof.* Choose $r$ linearly independent rows of $A$ itself, not arbitrary linear combinations, and form the row-basis submatrix $B$. Each row of $B$ has Hamming weight at most three. Restriction to those rows preserves both nonzero columns and pairwise distinctness: if two columns agree on $B$, then they agree on every row of $A$, since every row of $A$ is a linear combination of rows of $B$. The same argument applies to a column agreeing with the zero column. Thus the $n$ columns of $B$ are distinct nonzero vectors in $\mathbb F_2^r$.

Let $s$ be the number of columns of weight one. There are exactly $r$ possible unit vectors, so $s\le r$. Counting nonzero entries of $B$ by rows and by columns gives

$$
3r\ge \|B\|_0\ge s+2(n-s)=2n-s\ge 2n-r.
\tag{RB-3}
$$

Hence $4r\ge2n$ and $r\ge\lceil n/2\rceil$. Rank-nullity gives the bound on $d$. Every exact-one witness satisfies the parity equations; an inconsistent parity system therefore has no exact-one witness. If consistent, the affine cardinality is $2^d$. The case $n=0$ satisfies the inequalities as well. $\square$

**Corollary 9.19 (Uniform bounded-space fallback).** With $N=\max(2,|F|)$ denoting the original encoded input length, there is a uniform exact deterministic decision algorithm with time

$$
T(F)\le \operatorname{poly}(N)\,2^{\lfloor n/2\rfloor}
\tag{RB-4}
$$

and polynomial working space in $N$. After polynomial occupancy grouping and Gaussian elimination, enumerate the affine parity candidates one at a time and test the original reduced *integer* exact-one equations. Stop on the first valid witness, or reject when the finite candidate set is exhausted. Proposition 9.16 gives witness reconstruction. The candidate counter, matrix, current assignment and input require polynomial space; there is no need to store the full candidate table. This is a proved fallback upper bound, **not** a polynomial-time claim and **not** an instruction to run that enumeration on large instances. It applies to the full reduced clause-incidence matrix, not automatically to the component-parity matrix of Theorem 9.15.

**Proposition 9.20 (Sharpness without exponential decision).** For every integer $h\ge3$, consider the connected cycle family with $2h$ variables $u_i,v_i$ and $h$ clauses, indexed modulo $h$:

$$
E(u_i,v_i,v_{i-1}),\qquad i=0,\ldots,h-1.
\tag{RB-5}
$$

The incidence columns for the $u_i$ are distinct unit vectors; those for the $v_i$ are distinct weight-two vectors supported on adjacent clause pairs. Hence the occupancy quotient does not identify any variables. The $u_i$ columns form an identity matrix, so the parity rank is exactly $h=n/2$ and the nullity is exactly $h$. Thus (RB-1) is sharp, even on connected systems.

Nevertheless, exact satisfaction is equivalent to choosing a Boolean sequence $(v_i)$ with no two cyclically adjacent ones, and setting

$$
u_i=1-v_i-v_{i-1}.
\tag{RB-6}
$$

Decision is immediate (all $v_i=0$, all $u_i=1$); the exact count is obtainable by a two-state transfer matrix:

$$
K=\begin{pmatrix}1&1\\1&0\end{pmatrix},\qquad \#F_h=\operatorname{tr}(K^h).
\tag{RB-7}
$$

Indeed, the trace sums products of transition entries over cyclic bit strings, admitting precisely the strings with no adjacent ones. Every such string determines a unique $u$-assignment. Iterated multiplication uses $O(h)$ integer operations and $O(h^2)$ elementary bit operations, since only addition is required at each multiplication by $K$, and the entries have $O(h)$ bits. The case $h\ge3$ is needed for distinct weight-two columns. $\square$

This family attains the largest permitted residual parity exponent while admitting polynomial recursive evaluation. Consequently, improving the rank bound alone cannot be a necessary condition for polynomial decision. The bound concerns the number of parity candidates, not the work of arbitrary symbolic hyperedge evaluation. No general polynomial-time result follows from (RB-1) alone.

### 9.20. Classification of the extremal parity-rank case

**Theorem 9.21 (Saturation of the rank bound).** Under the hypotheses of Theorem 9.18, suppose $n=2r$, where $n>0$. Choose any basis of $r$ original rows. Up to permutation of rows and columns, its matrix is $[I_r\mid B]$, where $B$ is the vertex-edge incidence matrix of a disjoint union of simple cycles. Every other original row is either a duplicate of a basis row or the sum of the three basis rows of one triangle component. In the latter case its support consists of the three singleton columns of that triangle. Every such formula is satisfiable, and an original witness can be constructed in polynomial time.

*Proof.* Write $s$ for the number of columns of weight one in the restricted basis matrix, and $I$ for the total number of its nonzero entries. The proof of Theorem 9.18 gives

$$
3r\geq I\geq 2n-s\geq 2n-r=3r.
\tag{ER-1}
$$

Thus all inequalities are equalities: $s=r$, every basis row has weight three, and every nonsingleton column has weight two. The singleton columns are distinct, so each row contains exactly one. The weight-two columns are also distinct. Interpreting each of them as an edge between its two row indices gives a simple graph in which every vertex has degree two. Its components are cycles of length at least three. This proves the claimed matrix form.

Any original row is the XOR of a unique subset $S$ of the basis rows. The singleton portion of this XOR has support $S$, while its edge portion is the cut $\delta(S)$ in the cycle graph. Its total weight is

$$
|S|+|\delta(S)|\leq 3.
\tag{ER-2}
$$

A nonempty original row has $S\ne\varnothing$. If $|S|=1$, its row is a basis row. If $|S|=2$, the cut is even and nonzero: a union of whole cycle components cannot contain just two vertices. Hence the weight is at least four, impossible. If $|S|=3$, the cut must be empty, so $S$ is exactly one triangle component. Larger $S$ is impossible. The triangle row has precisely its three singleton variables as support.

For a cycle component without an additional triangle row, set all edge variables to zero and all singleton variables to one. For a triangle with its additional row, choose one of its three edges, set its variable to one and the other edge variables to zero, and set the singleton of the unmatched vertex to one with the two other singletons zero. Each basis clause and each additional row is then satisfied as an integer Exact-One equation. Duplicate rows impose no new restriction. Finally lift the occupancy variables by Proposition 9.16. All steps involve polynomially many explicitly represented objects. $\square$

The result concerns the entire equality class, not merely the cycle example of Proposition 9.20. For $r=n=0$, a formula with no remaining constraints is true; an explicitly empty Exact-One clause is rejected separately. The theorem does not assert tractability of every formula near equality, or of all formulas with linear nullity.

### 9.21. A highly connected family with linear nullity

**Theorem 9.22 (Cone reduction to XOR).** Let $H=(V_H,E_H)$ be a nonempty finite simple graph on $h$ vertices and let $G$ be its cone, obtained by adding a vertex $a$ adjacent to all vertices of $H$. Let $F_G$ be the colouring encoding in Section 2.1. Its full clause-incidence parity matrix has nullity $2(h+1)$, yet $F_G$ is satisfiable if and only if $H$ is bipartite. A uniform deterministic polynomial-time algorithm decides this family and constructs a witness when one exists. If $H$ has bounded degree, the nullity is linear in the number of variables. In particular the statement applies to cones over bounded-degree expanders, not only chains and cycles.

*Proof.* For $v=|V(G)|=h+1$ and $e=|E(G)|$, the encoding has $3v+3e$ variables and $v+3e$ clauses. Each edge-colour clause contains its own unique slack variable. In a linear dependence among rows, the coefficient of every such row must therefore vanish. The remaining vertex-colour clauses have disjoint supports, hence are independent as well. The rank is $v+3e$ over $\mathbb F_2$ and the nullity is $2v$. All incidence columns are distinct and nonzero, since every vertex of a cone has an incident edge and each edge-colour slack column is private. Thus occupancy compression does not reduce this nullity.

A proper 3-colouring can be globally permuted so that $a$ has colour zero. Each of its neighbours then has colour one or two. Represent this choice by a bit $y_u$. Every edge of $H$ imposes precisely

$$
y_u\oplus y_v=1.
\tag{CR-1}
$$

Conversely a solution of (CR-1) defines a proper 3-colouring of $G$, and the slack variables are uniquely recovered by the original integer Exact-One equations. Gaussian elimination over $\mathbb F_2$ decides (CR-1) and recovers a solution if one exists. Equivalently, bipartiteness can be tested by graph traversal. For bounded-degree $H$, $e=|E_H|+h=O(h)$, so $3v+3e=\Theta(h)$ and $d=\Theta(h)$. $\square$

The cone condition is essential for this reduction; it is not assumed for an arbitrary expander colouring instance. Neither graph expansion nor the unrestricted colouring problem is solved by (CR-1). The algorithm does not enumerate its initial $2^{2v}$ parity candidates.

### 9.22. RGB spaces: finite colour generators and exact symmetry quotients

Write $\mathcal C=\{R,G,B\}$, identifying its members with the three one-hot vectors $(1,0,0),(0,1,0),(0,0,1)$. Each vertex has the same Exact-One signature $E=\mathtt{0x16}$. The edge constraint is inequality: $\operatorname{NEQ}(x,y)=1$ precisely when $x\ne y$. In Boolean coordinates it is $\prod_{c\in\mathcal C}(1\oplus x_c y_c)$ on one-hot inputs. These are finite generating relations for arbitrary finite graph-colouring instances; there is no restriction to a bounded number of RGB spaces. Their denotations belong to the time-zero existence layer of Section 1.2. Executing a contraction is a separate operation.

For a finite boundary $B$, two assignments $x,x':B\to\mathcal C$ are equivalent when $x'=\pi\circ x$ for some $\pi\in S_3$. Equivalently they induce the same partition $P(x)$ of $B$ into at most three nonempty colour classes. This follows because an equality-preserving correspondence between used colours extends to a permutation of all three colours. For an empty boundary there is one partition.

**Proposition 9.23 (Exact RGB orbit count).** For $b=|B|\ge1$, the number of equality partitions is

$$
K(b)=\sum_{j=1}^{3}{b\brace j}=\frac{3^b+3}{6},\qquad K(0)=1.
\tag{RGB-1}
$$

Here ${b\brace j}$ is a Stirling number of the second kind. For a partition with $j$ blocks, its orbit has $(3)_j=3!/(3-j)!$ labelled assignments.

*Proof.* The identity permutation fixes $3^b$ assignments, each of the three transpositions fixes exactly one assignment when $b>0$, and each of the two three-cycles fixes none. Burnside's counting lemma gives (RGB-1). The empty boundary is fixed by all six permutations. Assigning distinct colours to the $j$ blocks gives the orbit-size formula. $\square$

| Boundary size | Labelled states | RGB orbit states |
|---:|---:|---:|
| 0 | 1 | 1 |
| 1 | 3 | 1 |
| 2 | 9 | 2 |
| 3 | 27 | 5 |
| 4 | 81 | 14 |
| 5 | 243 | 41 |

This quotient is exact, but global colour symmetry alone saves at most a constant factor of six, not an exponential factor. Further compensation must arise from recursive structure or additional symbolic operators.

### 9.23. Recursive composition of RGB hyperedges

For a graph-colouring subsystem $A$, retain a boundary $B_A$ containing every vertex shared with constraints outside $A$. Let $H_A(x)$ indicate whether a boundary assignment $x:B_A\to\mathcal C$ extends to a proper colouring of $A$. With no externally fixed colour labels, $H_A$ is invariant under the simultaneous action of $S_3$, so it has a well-defined orbit signature $h_A(P(x))=H_A(x)$. A hyperedge may thus be represented by its attainable equality partitions, or by an exact symbolic evaluator of those partitions. This is a colour-symmetric specialization of RC-1, not a replacement for the general Boolean contraction.

**Theorem 9.24 (Exact relative-permutation contraction).** Let $A$ and $D$ be two subsystems whose common vertices are precisely the shared interface $S=B_A\cap B_D$; no common vertex is hidden in either interior. Put $U=B_A\cup B_D$, and let $B\subseteq U$ be the live boundary of their union, retaining all vertices needed outside the union. For each attainable partition $P$ of $B_A$ and $Q$ of $B_D$, choose representatives $x_P,x_Q$. Then the attainable partitions of $B$ are exactly

$$
\boxed{\left\{P\big((x_P\cup\pi x_Q)|_B\big):\ h_A(P)=h_D(Q)=1,\ \pi\in S_3,\ x_P|_S=(\pi x_Q)|_S\right\}.}
\tag{RGB-2}
$$

In this expression $P(\cdot)$ denotes the equality partition of a colouring, not the previously chosen partition variable. A pair admits an alignment if and only if $P|_S=Q|_S$. If this common restriction has $k$ blocks, there are exactly $(3-k)!$ compatible permutations, including six for $S=\varnothing$.

*Proof.* Necessity of equal restrictions follows because a colour permutation preserves equality. Conversely the matching blocks of the restriction define an injective correspondence between the $k$ colours used on the shared vertices. This correspondence extends to exactly $(3-k)!$ permutations of three colours. For any compatible alignment, choose extending proper colourings of the two subsystems, permuting the second colouring by $\pi$. They agree on every common vertex and their union satisfies every constraint of both subsystems. Restriction to $B$ therefore yields an attainable partition. Conversely any proper colouring of the union induces attainable child partitions. A common permutation can transform its first boundary to $x_P$; a relative permutation then aligns its second boundary with the representative $x_Q$. Its surviving partition consequently appears in (RGB-2). This proves both inclusions. The result remains valid when either input is itself an exact contracted hyperedge; structural induction proves correctness for every finite composition tree. $\square$

For explicit orbit signatures of sizes $s_A,s_D$, this algorithm examines at most $6s_As_D$ pairs with relative alignments. Using canonical restricted-growth strings (numbering blocks in order of first appearance) and deduplication, each output partition can be produced and compared with polynomial work in the live boundary size and the explicit signature sizes. If a binary composition tree has $L$ leaves and at most $w$ distinct live vertices at each combination, a direct implementation with a deterministic trie for output deduplication uses $O(L K(w)^2\operatorname{poly}(N))$ elementary work, where $K(w)$ is nondecreasing. This deliberately loose bound includes at most six alignments per pair. Given a polynomially constructed tree, $L=\operatorname{poly}(N)$ and $w=O(\log N)$ suffice for polynomial time. A polynomial symbolic evaluator may replace explicit orbit tables, but its construction, composition and evaluation costs must be proved separately. No bound on the arity of the mathematical universe is imposed.

**Corollary 9.25 (Automatic alignment on clique interfaces).** If the common interface $S$ is a clique of size at most three in both subsystems, each proper colouring induces the same partition on $S$, consisting of singleton blocks. Consequently their union is colourable if and only if each subsystem is colourable. This remains true for $S=\varnothing$. A supplied tree of such clique-sum decompositions, with the running-intersection property (the pieces containing each vertex form a connected subtree), admits independent local decision and recursive witness alignment without enumerating the product of local colourings.

*Proof.* A proper colouring assigns pairwise different colours to the clique. Theorem 9.24 therefore aligns any two proper colourings on the common interface. Recursively attach the pieces of the tree, preserving all previously assigned shared vertices using the running-intersection property. Each alignment uses at most six colour permutations; a representation containing $L$ pieces with total explicit size $M$ permits the alignment and witness assembly in polynomial work in $M+L$. The local decisions and their construction remain separate costs. $\square$

Thus recursive compensation need not depend on the total number of free colour coordinates: independent or automatically alignable pieces need not enumerate a global product of local states. An arbitrary nonclique interface may admit many distinct partitions and requires actual compatibility checks.

### 9.24. A concrete RGB-to-binary reduction beyond cones

**Theorem 9.26 (Dominating-triangle RGB reduction).** Let $G$ be a finite simple graph containing a triangle $T=\{r,g,b\}$ such that every vertex outside $T$ has a neighbour in $T$. Then a uniform polynomial-time algorithm decides 3-colourability of $G$ and constructs a proper colouring when one exists. The corresponding Exact-One colouring encoding is therefore decidable in polynomial time on this class, without a bound on global parity nullity or interface width.

*Proof.* Every proper colouring assigns distinct colours to the triangle. By a global permutation assume $r,g,b$ have colours $R,G,B$, respectively. For each vertex $v\notin T$ remove the colours of all its neighbours in $T$ from its list $L_v\subseteq\mathcal C$. By domination, $|L_v|\le2$. If some list is empty, reject. Otherwise represent each two-element list by one Boolean coordinate $z_v$ with a fixed bijection from $\{0,1\}$ to $L_v$; a singleton list is fixed. For an edge $uv$ outside the triangle and each common allowed colour $c\in L_u\cap L_v$, impose

$$
\neg\big(\operatorname{colour}(u)=c\big)\ \lor\ \neg\big(\operatorname{colour}(v)=c\big).
\tag{RGB-3}
$$

Each equality is a literal or a constant. These clauses, after constant simplification, form a 2-CNF formula with at most two clauses per non-triangle edge. They forbid exactly equal colours on adjacent vertices; the lists enforce all edges to the triangle. The standard implication-graph strongly connected component criterion decides 2-SAT and constructs a satisfying assignment in linear time in its explicit formula size. The bijections recover the colouring, and the original colouring encoding recovers edge slack variables from the vertex colours. A dominating triangle need not be supplied: enumerate at most $\binom{|V|}{3}$ vertex triples and check adjacency and domination in polynomial work, returning not-applicable if none exists. The reduction and witness construction on the indicated class are uniform and polynomial. $\square$

This is a finite RGB-to-binary transformation in the same one-hot algebra as the original generator. It extends the cone-to-XOR branch through a standard 2-SAT reduction, and does not claim that every graph has a dominating triangle or an equivalent efficiently discoverable anchor. In particular, a general Exact-One network is not automatically colour-symmetric under independent permutations of its Boolean variables; the RGB quotient here is applied only to actual colouring relations, or other signatures with a proved simultaneous $S_3$ symmetry.

### 9.25. RGB interpolation and the exact multilinear extension

The motivating display analogy separates an exponentially large potential space from the work of generating a particular output. With binary intensities, the three RGB channels form the cube $\mathbb F_2^3$, with eight states. The three one-hot primary colours form the Exact-One relation, not an XOR-closed subspace: for example, $(1,0,0)\oplus(0,1,0)=(1,1,0)$. The ambient cube is XOR-closed, and the one-hot relation is recovered by the characteristic function of the byte `0x16`. With eight bits per channel, an RGB pixel has $2^{24}$ possible values. A grid of $1920\times1080$ pixels, refined by doubling each spatial dimension at each stage, has $P_t=P_0 4^t$ pixels and a potential image space of cardinality $2^{24P_t}$. At $t=1$ the grid has $3840\times2160=8,294,400$ pixels and $2^{199,065,600}$ possible images. A fixed local interpolation rule may generate an output without enumerating these images. Ordinary image interpolation, however, cannot recover arbitrary absent information exactly; explicitly producing the output also requires work proportional to its pixel count. These observations motivate the following exact, rather than approximate, algebraic construction.

**Proposition 9.27 (Exact multilinear RGB interpolation).** Over the rationals, the unique multilinear polynomial agreeing with the Exact-One byte at all eight Boolean vertices is

$$
\boxed{\widetilde E(a,b,c)=a+b+c-2(ab+ac+bc)+3abc.}
\tag{MI-1}
$$

Its coefficient reduction modulo two is the previously established Boolean-ring polynomial $a\oplus b\oplus c\oplus abc$. For any Boolean predicate $F:\{0,1\}^n\to\{0,1\}$, its unique multilinear extension is

$$
\widetilde F(p)=\sum_{x\in\{0,1\}^n}F(x)\prod_{i=1}^{n}p_i^{x_i}(1-p_i)^{1-x_i}.
\tag{MI-2}
$$

Here factors are interpreted as $p_i$ when $x_i=1$ and $1-p_i$ otherwise, including at the endpoints. In particular,

$$
\boxed{\widetilde F(\tfrac12,\ldots,\tfrac12)=2^{-n}\#F,\qquad D(F)=\mathbf1[\widetilde F(\tfrac12,\ldots,\tfrac12)>0].}
\tag{MI-3}
$$

*Proof.* The three one-hot assignments have characteristic polynomials $a(1-b)(1-c)$, $(1-a)b(1-c)$ and $(1-a)(1-b)c$. Their sum expands to (MI-1). The basis products in (MI-2) have value one at exactly one Boolean vertex and zero at all others. They are $2^n$ linearly independent elements of the $2^n$-dimensional multilinear polynomial space. This proves existence and uniqueness. At the centre of the cube each basis product has value $2^{-n}$, giving (MI-3). $\square$

The centre is a single exact observation of the full space, not an already computed scalar. It equals the probability of satisfaction under independent uniform Boolean inputs. Its exact numerator is an integer of at most $n+1$ bits; the smallest positive value is $2^{-n}$. Thus an approximation with certified absolute error strictly less than $2^{-n-1}$ suffices for decision by comparison with $2^{-n-1}$, whereas a fixed-accuracy approximation does not in general distinguish zero from the smallest positive value. A compact scalar output is not itself a bound on the cost of obtaining it. The sum-check method of Lund, Fortnow, Karloff and Nisan [LFKN92] supplies interactive verification of suitable exponential sums, not a deterministic polynomial-time procedure for computing their unknown values.

**Proposition 9.28 (Exact interpolation across shared hyperedges).** Let $f(x,y)$ and $g(y,z)$ have disjoint private variable sets $X,Z$ and shared variable set $Y$. Let $p_X,p_Y,p_Z$ specify independent Bernoulli distributions. Then

$$
\widetilde{fg}(p_X,p_Y,p_Z)=\sum_{y\in\{0,1\}^{|Y|}}\mu_{p_Y}(y)\,\widetilde f(p_X,y)\,\widetilde g(y,p_Z),
\quad \mu_{p_Y}(y)=\prod_{j\in Y}p_j^{y_j}(1-p_j)^{1-y_j}.
\tag{MI-4}
$$

For $Y=\varnothing$ this becomes a product of the local interpolants. More generally, multilinearization of the product of interpolants, by reduction modulo the relations $p_i^2-p_i$, gives the exact interpolant of the pointwise product.

*Proof.* Condition on the shared assignment $Y=y$. Given that assignment, the private variables of the two factors are independent. Taking conditional expectations gives the product of the two conditional interpolants; averaging over $Y$ yields (MI-4). The quotient-ring assertion follows because reduction preserves every Boolean vertex value and yields the unique multilinear representative. $\square$

Equation (MI-4) is the weighted counting analogue of the recursive interface law (RC-2). It is not the product of two independently averaged interpolants when the factors share variables: already $f(y)=g(y)=y$ gives $\widetilde{fg}(p)=p$, rather than $p^2$. The decision analogue uses existential projection (RC-1), or support of nonnegative exact counts. This distinction preserves overlap consistency and prevents false interpolation-based cancellation.

### 9.26. Exact transfer operators on recursively refined RGB spaces

Let $A$ be the adjacency matrix of the three-colour compatibility relation, so that neighbouring colours must differ:

$$
A=\begin{pmatrix}0&1&1\\1&0&1\\1&1&0\end{pmatrix}=J-I,
$$

where $J$ is the $3\times3$ all-ones matrix. A path of $m$ edges with fixed endpoint colours $i,j$ has $(A^m)_{ij}$ valid colourings of its internal vertices.

**Theorem 9.29 (Exact RGB transfer under exponential refinement).** For every integer $m\ge0$,

$$
\boxed{A^m=2^m\frac J3+(-1)^m\left(I-\frac J3\right).}
\tag{MI-5}
$$

Equivalently, the diagonal entries are $(2^m+2(-1)^m)/3$, and the off-diagonal entries are $(2^m-(-1)^m)/3$. If the path has $2^t$ edges, its symbolic transfer can be obtained by $t$ squarings. For the decision signature, squaring over the Boolean semiring requires $O(t+1)$ constant-size matrix operations, or $O(\log(m+1))$ operations for an arbitrary binary-encoded $m$ by binary powering. In particular all endpoint colour pairs are compatible when $m\ge2$.

*Proof.* The matrices $P=J/3$ and $Q=I-P$ are complementary orthogonal idempotents: $P+Q=I$, $PQ=QP=0$. Hence $A=2P-Q$ and its powers have the claimed form. Matrix multiplication sums over the shared intermediate colour, so concatenation is exactly RC-2. Boolean matrix multiplication instead computes RC-1. Since $A^2$ has all entries positive, its Boolean support is the all-ones matrix and remains so upon further multiplication by $A$. Repeated squaring and binary powering give the stated decision-operation bounds. $\square$

This is an exact refinement operator, analogous to repeated spatial upscaling but preserving the relevant existential relation. It distinguishes succinct representation, actual work and expanded output. Computing and writing all integer entries of $A^m$ explicitly requires $\Theta(m)$ bits for $m\ge2$; the claim of logarithmic operation count for the decision signature does not treat arbitrary-size integer arithmetic as constant-time. The symbolic formula (MI-5) may retain the powers without evaluating them. Nor does a path transfer identity imply closure with constant-size matrices on arbitrary branching graphs.

### 9.27. Tensor trains and exact scalar observation

The characteristic tensor of a Boolean network has $2^n$ entries. A tensor train (TT) represents it by products of smaller cores:

$$
F(x_1,\ldots,x_n)=G_1[x_1]\cdots G_n[x_n],\qquad
G_i[x_i]\in\mathbb Q^{r_{i-1}\times r_i},\quad r_0=r_n=1.
\tag{MI-6}
$$

The core description contains $2\sum_i r_{i-1}r_i$ rational coefficients. For maximum rank $R$, this is $O(nR^2)$ rather than $2^n$. Quantics TT (QTT) applies this idea after splitting discretization indices into binary digits. Khoromskij [Khor11] establishes logarithmic-in-grid-size representations or approximation bounds for specified structured function families; Oseledets and Tyrtyshnikov [OT10] study tensor-train cross interpolation from selected entries. These are established representation techniques, with rank and reconstruction conditions, not unrestricted exact compression theorems for all Boolean predicates.

**Theorem 9.30 (Exact interpolation of a supplied tensor-train representation).** If (MI-6) is an exact representation, then

$$
\boxed{\widetilde F(p)=\prod_{i=1}^n\big[(1-p_i)G_i[0]+p_iG_i[1]\big].}
\tag{MI-7}
$$

In particular the unnormalized count is the scalar

$$
\#F=\prod_{i=1}^n\big[G_i[0]+G_i[1]\big].
\tag{MI-8}
$$

Given the cores, this scalar is obtained with $O(nR^2)$ rational arithmetic operations by successive row-vector/matrix multiplication. If each stored rational has bit length at most $L$, the evaluation has bit complexity polynomial in $n,R,L$.

*Proof.* Distributivity expands (MI-7) into the sum over all binary index choices, with the coefficient in (MI-2). Evaluating the resulting product from left to right maintains a vector of at most $R$ entries. For bit complexity, clear denominators in each core using a common positive integer denominator, for instance their product, of bit length at most $O(R^2L)$. The product of these denominators has bit length $O(nR^2L)$. The numerator of a partial product sums at most $R^{n-1}$ products of bounded-length integers, so its bit length is $O(nR^2L+n\log(R+1))$. Elementary exact integer arithmetic therefore suffices in polynomial bit complexity. Finally use (MI-3) or (MI-8) for the decision. $\square$

Thus an exact, polynomially constructible TT with polynomial ranks and coefficient lengths would supply one concrete realization of the contextual recursive-work criterion. A rank-one separable tensor uses only $2n$ coefficients. However, the rank of the composed network, rather than the rank of an elementary byte, controls this particular representation.

For example, consider the equality relation on two $k$-bit strings,

$$
H(x,y)=\prod_{j=1}^k\mathbf1[x_j=y_j].
$$

Each factor is a constant-size equality signature, expressible in Exact-One by projecting $E(x_j,a_j,b_j)E(y_j,a_j,b_j)$ over its private variables. For the TT order $(x_1,\ldots,x_k,y_1,\ldots,y_k)$, the middle unfolding is the $2^k\times2^k$ identity matrix. Since a TT with middle rank $r_k$ factors this unfolding through $r_k$ dimensions, $r_k\ge2^k$. For the interleaved order $(x_1,y_1,\ldots,x_k,y_k)$ the ranks are at most two, and direct factorization decides the relation without enumeration. This example proves neither a lower bound for all representations nor a universal efficient ordering algorithm. It demonstrates why the evolutionary selection of interfaces and representations matters, and why local interpolation alone does not establish a general polynomial rank bound.

### 9.28. A colouring-preserving exponential growth operator

The original Universal Blow-Up Theorem concerns the clique substitution $G[K_s]$ in the support-overlap graph. The following independent-set substitution has different semantics and must not be identified with that theorem.

**Proposition 9.31 (Independent-fibre blow-up).** For any finite simple graph $G$ and positive integer $s$, the lexicographic product with an edgeless $s$-vertex graph satisfies

$$
\boxed{\chi(G[\overline K_s])=\chi(G).}
\tag{MI-9}
$$

In particular, for $s=2^t$,

$$
|V(G[\overline K_{2^t}])|=2^t|V(G)|,\qquad
|E(G[\overline K_{2^t}])|=4^t|E(G)|.
\tag{MI-10}
$$

*Proof.* Assign every copy of $v$ the colour of $v$ in a proper colouring of $G$. No two copies within one fibre are adjacent; between fibres, adjacency is exactly inherited from $G$. This lifts every proper colouring. Conversely, selecting one representative per fibre gives an induced copy of $G$, so every proper colouring restricts to a colouring of $G$. The counts follow by replacing each vertex by $s$ vertices and each edge by $s^2$ edges. $\square$

The input-relative quotient is exact when the product is given by its generator $(G,s)$, and deciding the expanded graph reduces directly to deciding $G$ without constructing the fibres. If a graph is instead given explicitly without the decomposition, identifying an applicable quotient is a separate computational operation. This growth operator preserves the colouring decision; it does not assert that the original graph is easy to colour, or that its support-overlap clique blow-up preserves its chromatic number.

### 9.29. Integration with evolutionary work and the time-zero existence layer

The four operations in this section connect the finite byte generator to exact large-space observation: multilinear extension, conditional interpolation across shared variables, low-rank tensor contraction, and decision-preserving graph refinement. Each is a finite identity valid for unbounded finite parameter values. Holographic basis changes from Section 9.18 may be applied before contraction when their paired inverse transformations preserve the contracted quantity.

The semantic existence charge of the full interpolation remains zero in the sense of Definition 1.2. The potential state space may have $2^n$ elements, while a supplied tensor train admits the evaluation cost of Theorem 9.30. The construction or discovery of that representation is nevertheless a separate term of the work bound:

$$
T_D(F)\le T_{\rm construct}(F)+\sum_{H\in\mathcal H(F)} q_H\,T_{\rm exact}(H)+T_{\rm grounding}(F).
\tag{MI-11}
$$

For a tensor-based branch, $T_{\rm exact}(H)$ includes the ranks and bit lengths of the cores, exact composition and all required contexts. For a transfer-matrix branch, the relevant size is the retained interface operator, not the length of the path it denotes. For a refinement quotient, the costs of finding or reading the generator must be counted. These branches can be combined with the earlier XOR, matching, occupancy and RGB operators under their proved applicability conditions; they do not supply a polynomial construction or evaluation bound for every network. The general question is exact, efficiently constructible closure under overlapping hyperedges, not the numerical exhaustion of the interpolated universe.


### 9.30. The rank surplus and its transformation laws

Define the **rank surplus** $\Delta:=2r-n\ge0$ (Theorem 9.18). Fix a basis of $r$ original rows. Let $s$ be the number of weight-one restricted columns, and define
- $a=\sum_{\text{basis rows}}(3-|\text{row}|)$,
- $b=\sum_{\text{nonsingleton columns}}(w_c-2)$,
- $c=r-s$.

All three are nonnegative.

**Theorem 9.32 (Surplus decomposition).** For every basis, $2\Delta=a+b+c$. Moreover:
- $d=(n-\Delta)/2$, so (RB-4) equals $2^{(n-\Delta)/2}\operatorname{poly}(N)$;
- $\Delta$ and $d$ are additive over disjoint unions;
- adjoining the cycle family of Proposition 9.20 changes neither $\Delta$ nor satisfiability.

If all distinct rows are linearly independent, every variable of degree at least three contributes to $b$. Fixing those at most $2\Delta$ variables and deciding the remaining degree-$\le2$ system by matching then gives $T\le2^{2\Delta}\operatorname{poly}(N)$.

*Proof.*
- Count the nonzero entries $I$ of the restricted basis matrix twice: $I=3r-a$ by rows, and $I=2n-s+b$ by columns. With $s=r-c$ this gives $4r-2n=a+b+c$.
- Twin classes never cross components, so rank and the quotient are additive.
- The cycle family has $\Delta=0$ and is satisfiable.
- In the independent case the basis consists of all rows, so restricted and full degrees coincide. After fixing every variable of degree $\ge3$ (set to $1$: its clause partners become $0$; set to $0$: it is deleted), every remaining variable has degree $\le2$, and Theorem 3.2 applies. $\square$

Consequences of Theorem 9.21 and the reduction of Theorem 4.3:
- Every instance with $\Delta=0$ and $n>0$ is satisfiable. A satisfiability-preserving map into this class therefore cannot exist for unsatisfiable inputs.
- The 3-SAT reduction has $d\ge0.276\,n'$, hence $\Delta\le0.448\,n'$; bounded measurements give $\Delta/n\approx0.44$.
- Its unsatisfiable images are parity-consistent: each clause gadget has two private variables, and each literal pair shares the anchor $Z$ with $Z+T=1$. So step 4 of Proposition 11.6 tests $2^{\Theta(N)}$ candidates on them.
- Whether the number of degree-$\ge3$ variables is $O(\Delta)$ in general is open. Bounded searches observe at most $2\Delta+2$. Even fixed-parameter tractability in $\Delta$ would remain exponential on that family.

### 9.31. RGB work, branch decompositions and domination

**Theorem 9.33 (RGB work law).** For explicit orbit signatures and every composition tree $\mathcal D$ of Theorem 9.24,
$$T\le T_{\rm construct}+\operatorname{poly}(N)\sum_H\hat q_H,\qquad \hat q_H\le K(|B_H|),\qquad T\ge\max_H q_H.$$
If every vertex is eliminated after its last incident edge, then binary trees with edges at the leaves are exactly branch decompositions. Hence $\max_H|B_H|\ge\operatorname{bw}(G)\ge\tfrac23(\operatorname{tw}(G)+1)$ [Robertson–Seymour], which is linear on bounded-degree expanders.

*Proof.*
- Every evaluation writes every realised signature, which gives the lower bound.
- The upper bound sums the local costs of Theorem 9.24.
- A live boundary is the set of vertices incident to edges on both sides of a tree edge, which is the width of that edge in a branch decomposition. $\square$

**Theorem 9.34 (Domination branch).** Let $D$ be any dominating set of $G$. Then 3-colourability of $G$ is decided, with a witness, in time $K(|D|)\operatorname{poly}(N)$, where $K(|D|)=(3^{|D|}+3)/6$.

*Proof.*
- Enumerate one representative per $S_3$-orbit of colourings of $D$ that are proper on $G[D]$ (Proposition 9.23).
- For each, every vertex outside $D$ has a neighbour in $D$, so its list of allowed colours has at most two elements.
- List colouring with lists of size $\le2$ is 2-SAT, exactly as in Theorem 9.26.
- $G$ is colourable iff some orbit admits a list colouring. Global colour symmetry makes one representative per orbit sufficient. $\square$

Remarks:
- Theorem 9.26 is the case where $D$ is a triangle: proper colourings of $D$ form a single orbit.
- A graph without isolated vertices has a dominating set of size $\le v/2$ that is found greedily in polynomial time [Ore]. This gives $3^{v/2}\operatorname{poly}(N)$, which is not competitive with known exact algorithms.
- On bounded-degree graphs every dominating set has size $\ge v/(\deg+1)$, so this branch is exponential there.
- The Exact-One encoding of Section 2.1 (minimum degree $\ge1$) has $n=3v+3e$, $r=v+3e$, $d=2v$ and $\Delta=3e-v\ge v/2$. It is never in the extremal class, and the parity space has $4^v$ candidates against $\approx3^v/6$ orbits.

Verified with hard time and memory limits:
- 400/400 graphs for the domination branch (`checks/rgb_domination.py`);
- 300/300 graphs for exact RGB composition (`checks/rgb_composition.py`);
- the rank identities (`checks/delta_surplus.py`).

### 9.32. What an exact rational tensor train decides

**Proposition 9.35 (Counting strength of exact interpolation).** A uniform polynomial-time construction of exact tensor trains (MI-6) with polynomial ranks and coefficient lengths, for every positive Exact-One instance, would compute $\#F$ by (MI-8) in polynomial time.

*Proof.* (MI-8) evaluates the count with $O(nR^2)$ exact rational operations of polynomial bit length (Theorem 9.30). $\square$

Counting satisfying assignments of positive 1-in-3 formulas is #P-complete [Creignou–Hermann]. Such a construction would therefore give $\mathrm{FP}=\#\mathrm P$, which is stronger than $\mathrm P=\mathrm{NP}$.

The decision needs only the Boolean support (RC-1). Here the rank of the rational unfolding at a cut is at most the number of distinct rows, which equals the explicit interface relation size $q$. In bounded measurements on random instances ($n\le13$, every cut of the natural order, rank over $\mathrm{GF}(2^{31}-1)$), the two quantities coincided at every cut (`checks/tt_rank.py`). These finite samples show no rational compression beyond explicit relations. The interleaving effect of Section 9.27 concerns the *order*, not the field.

### 9.33. Exponential signatures with polynomial decision: the expander separation

The following theorem shows that the cardinality of explicit interface signatures is a property of a representation, not of the decision problem.

**Lemma 9.36 (Signature lower bound on bipartite graphs).** Let $G$ be bipartite and $E'\subseteq E$. Let $S$ be the set of vertices incident to edges both in $E'$ and in $E\setminus E'$. Then the number $q$ of equality partitions of $S$ induced by proper 3-colourings of $(V(E'),E')$ satisfies $q\ge i_G(S)/4$, where $i_G(S)$ counts the independent sets of $G$ contained in $S$. If $G$ has maximum degree $\Delta_G$, then $i_G(S)\ge2^{|S|/(\Delta_G+1)}$.

*Proof.*
- Let $(A,B)$ be the bipartition. For an independent $I\subseteq S$, colour $I$ with $3$, $A\setminus I$ with $1$ and $B\setminus I$ with $2$. This colouring is proper on $G$, hence on $E'$.
- On $S$ the colour-3 class is exactly $I$. Since $I$ is empty or one of at most three blocks of the induced partition, at most four sets $I$ share a partition.
- A greedy independent subset of $S$ has size at least $|S|/(\Delta_G+1)$, and all of its subsets are independent. $\square$

**Lemma 9.37 (Balanced middle sets in expanders).** Let $G$ be $d$-regular on $v$ vertices with vertex expansion $h>0$, i.e. $|N(U)\setminus U|\ge h|U|$ for $|U|\le v/2$. Then every full edge-based branch decomposition has a tree edge whose middle set has size at least $hv/(3(1+h))$.

*Proof.*
- A centroid tree edge splits the edge leaves into two sides, each holding at least $|E|/3$ of them.
- Let $U$ be the set of vertices all of whose edges lie in $E'$, $W$ the set of vertices all of whose edges lie outside $E'$, and $S$ the middle set. Then $V=U\sqcup W\sqcup S$, and no edge joins $U$ to $W$.
- Counting endpoints gives $|U|+|S|\ge2|E'|/d\ge v/3$, and likewise for $W$.
- The smaller of $U$ and $W$, call it $X$, has $|X|\ge v/3-|S|$ and $h|X|\le|S|$. Hence $|S|\ge hv/(3(1+h))$. $\square$

**Theorem 9.38 (Expander separation).** Let $(G_v)$ be bipartite 4-regular vertex expanders with expansion $h>0$. Such families exist: random bipartite 4-regular graphs, Morgenstern's Ramanujan graphs for $q=3$, and the bipartite Ramanujan graphs of Marcus, Spielman and Srivastava.

Then the following hold:
- **Explicit signatures are exponential.** Every full edge-based branch decomposition of $G_v$, equivalently every edge-leaf composition tree of Theorems 9.24 and 9.33, has a node with realised signature cardinality
  $$q\ge\frac{2^{\,hv/(15(1+h))}}{4}.$$
  Consequently every evaluator that writes out all realised signatures over such a tree has work $2^{\Omega(v)}$ on $G_v$.
- **The decision is linear.** The 3-colourability of $G_v$, and of every bipartite graph, is decided with a witness in time $O(v+|E|)$ by breadth-first 2-colouring. The answer is always yes.

*Proof.* The first item follows from Lemmas 9.37 and 9.36, the latter with $\Delta_G=4$, together with $T\ge\max_H q_H$ of Theorem 9.33. The second item is standard. $\square$

The argument was independently refereed. The local identity $q\ge i_G(S)/4$ was checked on 2218 small cases (`checks/expander_separation_lemma.py`); no scaling experiment was run.

**Consequence for the programme.**
- Polynomial explicit signature cardinality is *sufficient* for polynomial work (Theorem 9.33), but it is *not necessary* for polynomial decision. It is therefore not pursued as a necessary condition.
- The remaining requirement is a uniform **symbolic** evaluator: a representation of the realised signature sets, or directly of the decision, with proved polynomial construction, composition and evaluation costs.
- The proved symbolic branches of this paper are instances of exactly this kind:
  - XOR and 2-SAT on cones and dominating triangles;
  - transfer matrices;
  - bipartite 2-colouring;
  - matching;
  - tensor trains in a favourable order.
- Theorem 9.38 separates one method class from the decision problem. It is neither a lower bound for the problem nor a step toward one, and it does not imply P = NP.

### 9.34. The general composition law and its algebraic boundary

Let $\operatorname{Contract}(H_1,H_2;Y):=\exists Y\,(H_1\wedge H_2)$, where $Y$ consists of variables occurring in no constraint outside $H_1\cup H_2$. Occupancy, parity and matching steps may precede it.

**Theorem 9.39 (Exact composition law).** The composition law is proved by structural induction:
- **Base case.** The relation $\mathtt{0x16}$ is a constant-size representation, evaluable in $O(1)$.
- **Invariant.** If the inputs represent $\operatorname{Sol}(H_i)$ exactly, then the output represents $\operatorname{Sol}(\operatorname{Contract}(H_1,H_2;Y))$ exactly, for every representation class.

Every instance is the root of a composition tree with at most $m$ leaves, and it is satisfiable if and only if the root solution set is $\{()\}$.

*Proof.* The join is exact on the shared interface because internal variables are private, and existential projection commutes with restriction (Proposition 5.2, Theorem 9.24). The root has an empty interface. $\square$

Call a representation class $\mathcal C$ *admissible* if
- $\mathtt{0x16}\in\mathcal C$ at constant size, and
- Contract maps $\mathcal C\times\mathcal C$ to $\mathcal C$ with output size at most the sum of the input sizes plus $O(1)$, computed in polynomial time.

**Lemma 9.40 (Free compact composition).** The syntactic class $\mathcal U_E$ of Definition 1.2 is admissible. The root of $F$ has size $O(m+n)$.

*Proof.* Each contraction adds one conjunction node and $|Y|$ projection nodes (Proposition 1.3). $\square$

**Theorem 9.41 (Conservation of evaluation cost).** For every admissible $\mathcal C$,
$$T_D(F)\le T_{\rm construct}(F)+T_{\mathrm{Empty}_{\mathcal C}}(\mathrm{root}(F))+T_{\rm output}(F).$$
Moreover, the following are equivalent:
- (a) $\operatorname{CSP}(\{\mathtt{0x16}\})\in\mathrm P$;
- (b) some admissible class has a polynomial-time emptiness test on roots of polynomial size;
- (c) $\mathcal U_E$ has a polynomial-time emptiness test.

*Proof.*
- (b) implies (a) by the bound above.
- (a) implies (c), because a syntactic root converts back to the instance in linear time.
- (c) implies (b) with $\mathcal C=\mathcal U_E$. $\square$

A size-preserving symbolic composition law therefore exists trivially. All the work of a decision is concentrated in the evaluation of the root:
- explicit relations have constant-time evaluation and possibly exponential size (Theorem 9.38);
- the syntactic class has linear size, and evaluating its root is the original problem;
- exact rational tensor trains of polynomial rank for all inputs would give $\mathrm{FP}=\#\mathrm P$ (Proposition 9.35).

**Proposition 9.42 (Compensation identities, corrected in Version 16).**
1. *Blow-up distinction.* The clique substitution $G[K_{2^t}]$ of the Universal Blow-Up Theorem (Section 2.5) and the independent substitution $G[\overline K_{2^t}]$ of Proposition 9.31 are different constructions.
   - For $s\ge2$ and $E(G)\neq\varnothing$, $G[K_s]\supseteq K_{2s}$, so $G[K_s]$ is not $3$-colourable.
   - $\chi(G[\overline K_s])=\chi(G)$.
   - The occupancy quotient (Theorem 3.1, Proposition 9.16) acts on Exact-One variables with identical incidence columns. It applies to neither construction as such:
     - $G[K_{2^t}]$ is a structural invariant of the colouring kernel, not a formula with variable twins;
     - in the encoding of Section 2.1, the copies $(v,a)$ of $G[\overline K_s]$ carry distinct vertex clauses.
   - The exact reduction of $G[\overline K_s]$ to $G$ is Proposition 9.31, for input given by the generator $(G,s)$.

   No occupancy or colouring property transfers between the constructions without a separate proof. The Version 15 statement that $G_0[K_{2^t}]$ "replaces every variable by $2^t$ twins" is withdrawn.
2. *Formal cardinality versus effective support.* For every invertible $H$, $\sum_yf(y)g(y)=(Hf)^{\mathsf T}(H^{-\mathsf T}g)$. This preserves the value and the formal index set of $2^{|Y|}$ terms. It does **not** preserve the number of nonzero products or the work. For $H=\begin{pmatrix}1&1\\1&-1\end{pmatrix}$ and $f=g=(1,1)^{\mathsf T}$,
   $$Hf=(2,0)^{\mathsf T},\qquad H^{-\mathsf T}g=(1,0)^{\mathsf T},$$
   and under $t$-fold tensor powers the nonzero intersection support drops from $2^t$ to $1$, with the value $2^t$ preserved exactly. This is exact algebraic cancellation, not approximation (Section 9.36).
3. $D(F)=\mathbf 1[\widetilde F(\tfrac12,\ldots,\tfrac12)>0]$. Across a shared interface the centre value is such an interface sum (MI-4). Its *value* is basis-independent; its *effective support* is not.

*Proof.*
1. $K_{2s}$ lies in the union of two adjacent fibres. Proposition 9.31 gives the second statement, and the vertex clauses of distinct copies are distinct.
2. Insert $H^{-1}H$, then compute directly; tensor powers multiply.
3. This is (MI-3) and (MI-4). $\square$

**Proposition 9.43 (Polymorphisms of Exact-One).** Every polymorphism of $R_E=\{100,010,001\}$, of any arity $k$, is a projection.

*Proof.* Let $f:\{0,1\}^k\to\{0,1\}$ preserve $R_E$.

1. Every ordered partition $[k]=A\sqcup B\sqcup C$, with empty parts allowed, gives three argument vectors $\mathbf1_A,\mathbf1_B,\mathbf1_C$ whose coordinatewise triples lie in $R_E$. Hence
   $$f(\mathbf1_A)+f(\mathbf1_B)+f(\mathbf1_C)=1.$$
2. The partition $([k],\varnothing,\varnothing)$ gives $f(\mathbf0)=0$.
3. Define $\mu(A):=f(\mathbf1_A)$. Comparing the partitions $(A,B,C)$ and $(A\cup B,\varnothing,C)$ gives $\mu(A\cup B)=\mu(A)+\mu(B)$ for disjoint $A,B$.
4. So $\mu$ is a finitely additive $\{0,1\}$-valued measure with $\mu([k])=1$. Exactly one singleton $\{i\}$ has measure one, and $\mu(A)=[i\in A]$.
5. Therefore $f(x)=x_i$. $\square$

This finite additivity argument is the algebraic content of the known NP-completeness classification [Schaefer; Bulatov; Zhuk]. Its scope is limited in three ways:
- It establishes NP-completeness. It does **not** establish a superpolynomial lower bound, and the dichotomy theorem does not exclude $\mathrm P=\mathrm{NP}$.
- Polymorphisms act *coordinatewise on the original Boolean relation*. They say nothing about transformations of a *global symbolic representation*, such as quotients, basis changes, interpolants, tensor networks or recursive hyperedges.
- Proposition 9.43 therefore neither constrains nor rules out any candidate for (EVAL). The investigation concerns alternative computational representations of an NP-complete language, not the removal of its NP-completeness.

**Central theorem of the composition architecture.** Theorems 9.39 and 9.41 reduce the constructive proof of $\operatorname{CSP}(\{\mathtt{0x16}\})\in\mathrm P$, and hence of $\mathrm P=\mathrm{NP}=\mathrm{coNP}$, to exactly one implication:

> **(EVAL)** There is an admissible representation class containing $\mathtt{0x16}$, closed under contraction and under the occupancy, parity and matching operators at polynomial size, whose emptiness test runs in polynomial time on every root.

By Theorem 9.41, (EVAL) is equivalent to the target. No result of this paper implies it. Each concrete candidate fails at an identified point:

| Candidate | Where it fails |
|---|---|
| explicit relations | size (Theorem 9.38) |
| the syntactic class | its evaluation is the problem itself |
| rational tensor trains | would imply $\mathrm{FP}=\#\mathrm P$ (Proposition 9.35) |
| basis changes | the value is conserved, while the effective support can collapse; the transformation cost must be charged (Proposition 9.42, Theorems 9.47–9.48) |

The present work therefore does not establish $\mathrm P=\mathrm{NP}$.

### 9.35. XOR-compensated defect representation

Apply the occupancy quotient first; it removes variable twins exactly (Theorem 3.1). Put
- $\mathcal A=\{x:Ax\equiv\mathbf1\pmod 2\}$,
- $B_j=\{x\in\mathcal A:x_a=x_b=x_c=1\}$ for every three-variable clause $j=\{a,b,c\}$.

**Theorem 9.44 (XOR-defect identity).** $\operatorname{Sol}(F)=\mathcal A\setminus\bigcup_jB_j$. Every intersection $B_S=\mathcal A\cap\{x_{V(S)}=1\}$ is affine, and its cardinality is computed by Gaussian elimination in polynomial time.

*Proof.* On $\mathcal A$ every clause has odd weight. A clause has at most three variables, so its weight is $1$ or $3$, and Exact-One fails exactly when all three variables equal $1$. $\square$

Consequently $\widetilde F(\tfrac12,\ldots,\tfrac12)=2^{-n}\#F=2^{d-n}\Pr_{x\sim U(\mathcal A)}[x\notin\bigcup_jB_j]$. The parity layer removes the factor $2^{n-d}$ exactly. What remains is a defect probability under a product measure on the $d$ free coordinates of $\mathcal A$.

**Proposition 9.45 (Bonferroni hierarchy and derandomised witnesses).** Let $S_k=\sum_{|S|=k}|B_S|$. Then $\#F$ lies between consecutive alternating partial sums of $|\mathcal A|-S_1+S_2-\cdots$. Odd truncation orders give lower bounds and even ones give upper bounds. For every fixed $K$, the resulting sound decider runs in time $O(m^K)\operatorname{poly}(N)$:
- it accepts if some lower bound is at least $1$;
- it rejects if some upper bound is below $1$;
- otherwise it is inconclusive.

If $|\mathcal A|-S_1>0$, a witness is constructed deterministically by fixing coordinates so that the estimator $|\mathcal A_{\rm fix}|-\sum_j|B_j\cap\mathcal A_{\rm fix}|$ stays positive. Its two branches sum to its current value, so one branch stays positive. In particular, $\sum_j2^{-c_j}<1$ for the codimensions $c_j$ of $B_j$ in $\mathcal A$ implies satisfiability with a polynomial witness.

*Proof.* Apply the Bonferroni inequalities to $\#F=|\mathcal A|-|\bigcup_jB_j|$, and use the method of conditional expectations with this pessimistic estimator. $\square$

**Proposition 9.46 (Möbius compensation and composition).**
- Grouping by pinned sets gives $\#F=\sum_{U}c_U\,|\mathcal A\cap\{x_U=1\}|$, where $c_U=\sum_{V(S)=U}(-1)^{|S|}$ ranges over unions $U$ of clause triples.
- Distinct clause sets with equal unions cancel. The exact compensation thus has $|\{U:c_U\neq0\}|$ affine terms.
- The pair (affine space, list of pinned triples) is closed under conjunction at linear size, but not under existential projection.
- At the root no projection is required. The decision is therefore exactly the *affine pin cover* problem: is $\mathcal A\subseteq\bigcup_j\{x:x_{T_j}=111\}$?

*Proof.* Inclusion–exclusion, regrouped. Projection fails because $\exists y(\mathcal A\setminus\bigcup B)$ and $\pi(\mathcal A)\setminus\bigcup\pi(B)$ differ in general. $\square$

The affine pin cover problem is (EVAL) for this representation (Theorem 9.41) and is equivalent to the target. Its proved polynomial sub-branches are:
- the Bonferroni levels;
- the estimator witness;
- parity inconsistency;
- the extremal class $\Delta=0$.

Two sufficient routes remain open:
- a uniform bound on the separating Bonferroni level;
- a polynomial bound on, or a compressed evaluation of, the Möbius support.

All identities in this section were checked once with hard limits (`checks/xor_defect_identity.py`).

### 9.36. Exact algebraic cancellation and the effective-support law

For an interface contraction $Z=\sum_yf(y)g(y)$ and an invertible $H$, put $\widehat f=Hf$, $\widehat g=H^{-\mathsf T}g$ and $s=|\operatorname{supp}\widehat f\cap\operatorname{supp}\widehat g|$.

**Theorem 9.47 (Effective-support law).** Let $H=\bigotimes_{y\in Y}H_y$ with rational invertible $2\times2$ factors of bit size $O(1)$. Suppose $\widehat f$ is delivered as a sorted sparse list of length $L_f$ in time $T_f$, and $\widehat g$ either by point evaluation in time $\tau_g$ or as a sparse list of length $L_g$ in time $T_g$. Then $Z$ is computed exactly in time
$$
W=T_f+\min\bigl(L_f\tau_g,\;T_g+O((L_f+L_g)\log(L_f+L_g))\bigr)\cdot\operatorname{poly}(b),
$$
with coefficient bit length $b\le b_0+O(|Y|)$, and $D=\mathbf 1[Z>0]$ is read off exactly.

The support need not be small; a polynomial symbolic description with a polynomial summation rule suffices. For example:
- the Walsh–Hadamard support of the indicator of an affine $\mathcal A\subseteq\mathbb F_2^n$ of codimension $c$ is a coset of $\mathcal A^\perp$ of size $2^c$;
- contractions of affine indicators are nevertheless evaluated by Gaussian elimination in $\operatorname{poly}(n)$.

*Proof.* Merge the two lists or evaluate pointwise, in exact rational arithmetic. Each local factor changes magnitudes and denominators by $2^{O(1)}$ per coordinate. $\square$

**Theorem 9.48 (Adapted basis: cancellation exists, its cost is the work).** For every nonzero $f\in\mathbb Q^k$ there is an invertible $H$ with $Hf=e_1$. For every $g$ this gives $s\le1$, and the surviving coefficient is $(H^{-\mathsf T}g)_1=(H^{-1}e_1)^{\mathsf T}g=f^{\mathsf T}g=Z$.

*Proof.* Choose $H^{-1}$ with first column $f$, completed by unit vectors. $\square$

So the minimum effective support over all bases is at most one for every contraction, and effective support alone measures nothing. Only Theorem 9.47, which charges the transformation cost, is a work law. This is the representation-level analogue of Theorem 9.40.

**Theorem 9.49 (Boolean rigidity).** Over the Boolean semiring $(\{0,1\},\vee,\wedge)$ every invertible matrix is a permutation matrix. Since this semiring and $\mathbb R_{\ge0}$ are zero-sum-free, no linear map with entries in them cancels support.

*Proof.* Suppose $AB=BA=I$ and row $i$ of $A$ has ones in columns $k\neq k'$.
1. Since $(AB)_{ij}=0$ for $j\ne i$, rows $k$ and $k'$ of $B$ are supported in $\{i\}$.
2. They are nonzero, since $(BA)_{kk}=1$, so both equal $e_i$.
3. Then $(BA)_{kk'}=A_{ik'}=1$, a contradiction. Hence every row of $A$ has exactly one $1$, and symmetrically every column. $\square$

Hence exact cancellation requires a *ring lift* of the decision: a signature with support exactly $R_E$ and weights in $\mathbb Z$, $\mathbb Q$ or $\mathbb F_p$, giving $Z_w=\sum_{x\in\operatorname{Sol}(F)}\prod w(x)$.

**Proposition 9.50 (Ring lifts; conditional on the cited completeness theorems).**
- (a) For positive rational weights, $\mathbf 1[Z_w>0]=D(F)$ exactly. A uniform polynomial evaluator of $Z_w$, holographic or otherwise, would give $\mathrm{FP}=\#\mathrm P$:
  - for equal weights, $Z_w=w^m\#F$, and #Positive-1-in-3-SAT is #P-complete [Creignou–Hermann];
  - for general nonnegative weights, the weighted Boolean #CSP dichotomy [Dyer–Goldberg–Jerrum; Cai–Lu–Xia] applies, since $R_E$ is neither affine ($|R_E|=3$) nor of product type.
- (b) Over $\mathbb F_p$, $Z_w$ may vanish on satisfiable inputs. Parity counting for Exact-One is $\oplus\mathrm P$-complete [Faben], and isolation [Valiant–Vazirani] is randomised.

**Lemma 9.51 (Internal transforms cancel).** Place $H_e$ on one port and $H_e^{-\mathsf T}$ on the other of every contracted edge. The network value is unchanged, and the transformed signature of every composed hyperedge depends only on the transforms on its boundary edges. Recursive local basis changes therefore cost $O(2^{\mathrm{arity}})$ per local signature, and the support of an intermediate hyperedge is $\operatorname{supp}\bigl((\bigotimes_{y\in\partial H}H_y)\operatorname{Sol}_H\bigr)$.

*Proof.* On every internal edge $H_e^{-1}H_e=I$ appears inside the contraction. $\square$

**Proposition 9.52 (The Exact-One spectrum and the mixed basis).**
- The unnormalised Walsh–Hadamard transform of $E=\mathbf 1[|x|=1]$ is $\widehat E(z)=3-2|z|$, which has full support $8$.
- $E=P_{\rm odd}-\delta_{111}$, where $P_{\rm odd}$ has Walsh–Hadamard support $\{000,111\}$ and $\delta_{111}$ has primal support $1$.
- Composing $m$ signatures in this mixed basis gives three parts:
  - an affine parity part, summed by elimination;
  - pinned defect parts;
  - their cross expansion, which is exactly the Möbius expansion of Proposition 9.46.

*Proof.* Direct computation, and Theorem 9.44. $\square$

**Theorem 9.53 (Strongest justified bound from the actual operators).** For every $F$, the mixed-basis evaluator decides $F$ exactly in time
$$
W(F)\le\operatorname{poly}(N)\bigl(|\{U:c_U\neq0\}|+T_{\rm supp}(F)\bigr),
$$
where $T_{\rm supp}$ is the cost of producing the nonzero Möbius coefficients. $W$ is polynomial on the following proved classes:
- parity-inconsistent instances;
- $\Delta=0$ (Theorem 9.21);
- $\sum_j2^{-c_j}<1$ (Proposition 9.45);
- a bounded number of defect triples.

No proved result bounds the Möbius support on all inputs. By Proposition 9.50(a), the count-valued route cannot be uniformly polynomial unless $\mathrm{FP}=\#\mathrm P$.

*Proof.* Proposition 9.52 and Theorem 9.47 applied to Proposition 9.46. $\square$

The precise unresolved composition step is:

> **(CANCEL)** There is a polynomial-time computable family of boundary transforms, or a decision-preserving ring lift, such that every composed hyperedge of every Exact-One system has a polynomial symbolic effective support with a polynomial summation rule, and the decision bit is recovered exactly.

(CANCEL) is the form that (EVAL) takes for cancellation-based representations. Two constraints apply to any route to it:
- a route through an exact positive-weight value would also prove $\mathrm{FP}=\#\mathrm P$;
- any other route needs a deterministic non-vanishing modular lift or an exact non-count decision functional.

No such construction is known, and $\mathrm P=\mathrm{NP}$ is not established. All identities of this section were checked once, with hard limits, in `checks/effective_support.py`.

### 9.37. Primal–dual XOR compensation

Work in the parity space $\mathcal A$ after the occupancy and matching quotients. Each defect $B_j$ of Theorem 9.44 has a codimension $c_j\in\{0,1,2,3\}$ in $\mathcal A$, or is empty.

**Theorem 9.54 (Recursive defect elimination).** Iterate the following rules until none applies:
- if $c_j=0$, the formula is unsatisfiable;
- if $c_j=1$, replace $\mathcal A$ by $\mathcal A\cap\{x_v=0\}$ for a coordinate $x_v$ of clause $j$ that is non-constant on $\mathcal A$, and delete $j$;
- if $B_j=\varnothing$, delete $j$;
- if $c_j\in\{2,3\}$, keep $j$.

Every rule preserves $\operatorname{Sol}(F)$ exactly. The iteration stops after at most $m+d$ rounds of polynomial cost.

*Proof.* By Theorem 9.44, $\operatorname{Sol}=\mathcal A\setminus\bigcup_jB_j$. When $c_j=1$, $B_j=\mathcal A\cap\{x_v=1\}$, so removing it leaves $\mathcal A\cap\{x_v=0\}$. Each rule deletes a clause. $\square$

Write the final space as $x_0+Gz$ with $z\in\mathbb F_2^d$. Each residual defect becomes $\{L_jz=\beta_j\}$ with $L_j\in\mathbb F_2^{c_j\times d}$ of full rank. Stack the blocks into $L\in\mathbb F_2^{k\times d}$ with $k=\sum_jc_j$ ($k=2m$ when every residual has codimension two), and put $\rho=\operatorname{rank}L$. Define
$$
g_j(u)=1-[u=\beta_j],\qquad \widehat g_j(\lambda)=2^{c_j}[\lambda=0]-(-1)^{\lambda\cdot\beta_j}.
$$

**Theorem 9.55 (Primal–dual contraction).**
$$
\#F=2^{d-\rho}\sum_{u\in\operatorname{im}L}\prod_jg_j(u_j)=2^{d-k}\sum_{\lambda\in\ker L^{\mathsf T}}\prod_j\widehat g_j(\lambda_j).
$$
With $d_P=\rho$ and $d_D=k-\rho$ this gives $d_P+d_D=k$ and
$$T(F)\le2^{\min(d_P,d_D)}\operatorname{poly}(N)\le2^{k/2}\operatorname{poly}(N).$$
If $d_D=0$, the formula is satisfiable and a witness is found in polynomial time.

*Proof.*
- The map $z\mapsto Lz$ is $2^{d-\rho}$-to-one onto $\operatorname{im}L$.
- Fourier-expand each $g_j$ and use $\sum_z(-1)^{(L^{\mathsf T}\lambda)\cdot z}=2^d[L^{\mathsf T}\lambda=0]$.
- If $d_D=0$, the dual sum has the single positive term $\prod_j(2^{c_j}-1)$. $\square$

**Theorem 9.56 (Independent blocks).** If the residual defects split into groups $J_i$ with $\rho=\sum_i\operatorname{rank}L_{J_i}$, then $\#F=2^{d-\rho}\prod_i\Sigma_i$, where $\Sigma_i$ is the primal sum over $\operatorname{im}L_{J_i}$. Evaluating each factor on its cheaper side gives
$$\boxed{W\le\operatorname{poly}(N)\sum_i2^{\min(d_{P,i},d_{D,i})}},$$
and $F$ is satisfiable iff every factor is positive.

**Correction (owner, Version 17).** The groups $J_i$ are sets of *defects*. The rows of one defect always lie in the same group. Connected components of the row matroid of $L$ are therefore not, by themselves, independent computational components:
- *Example.* Let $L=I_2$ and let one defect be $g(x,y)=1-xy$.
- The two rows are linearly independent, so they form two matroid components.
- But $g$ does not factor as $g_1(x)g_2(y)$: $g(0,0)=g(0,1)=g(1,0)=1$ and $g(1,1)=0$ would force $g_1(1)g_2(1)=0$ while $g_1(1)g_2(0)=g_1(0)g_2(1)=1$.

The finest valid split has the following blocks. Form the hypergraph whose vertices are the matroid components and whose hyperedges are the defects, each defect joining the components that contain its rows. The blocks are the connected components of this hypergraph. It is computable in polynomial time.

*Proof.* Rank additivity is equivalent to $\operatorname{im}L=\bigoplus_i\operatorname{im}L_{J_i}$, so the sum over $\operatorname{im}L$ factorises. $\square$

**Theorem 9.57 (Primal and dual separators coincide).** For a split $X\sqcup Y$ of the residual defects with row spans $V_X$ and $V_Y$, both the primal and the dual contraction factor through the same interface space $V_X\cap V_Y$. Its dimension is the matroid connectivity $\lambda_L(X)=r_X+r_Y-\rho$.

Recursive evaluation along a branch decomposition, choosing the primal or dual side locally at the leaves, therefore costs
$$W\le\operatorname{poly}(N)\sum_t2^{\lambda_L(X_t)},$$
which is minimised by the matroid branch-width of $L$. No local primal/dual choice and no linear basis change reduces $\dim(V_X\cap V_Y)$. For the decision alone, the primal side over the Boolean semiring has the same tables, so the dual gives no width advantage there.

*Proof.*
- Primal: the image of $z\mapsto(\pi_Xz,\pi_Yz)$ is $\{(a,b):a|_{V_X\cap V_Y}=b|_{V_X\cap V_Y}\}$.
- Dual: $(\lambda_X,\lambda_Y)\in\ker L^{\mathsf T}$ iff $L_X^{\mathsf T}\lambda_X=L_Y^{\mathsf T}\lambda_Y\in V_X\cap V_Y$. $\square$

**Theorem 9.58 (A polynomial decision class; the full-space case of 2-SAT in a subspace, not new).** Suppose every residual defect has codimension two and the distinct rows of $L$ are linearly independent. Then, in coordinates adapted to these rows, each defect is a $2$-clause, and the decision is $2$-SAT, decided in linear time after elimination. Counting in this class remains #2-SAT, which is #P-hard [Valiant], so here the exact decision is strictly cheaper than the count.

**Integration.**
- *Möbius expansion.* Expanding $\widehat g_j=2^{c_j}\delta_0-\chi_{\beta_j}$ in the dual sum gives exactly the inclusion–exclusion of Theorem 9.44 (character $\leftrightarrow$ active defect). The primal sum, the dual sum and the Möbius expansion (Proposition 9.46) are three orderings of one sum.
- *Effective support.* $\ker L^{\mathsf T}$ is the affine symbolic support of Theorem 9.47, and Theorem 9.57 makes Theorem 9.48 concrete: no linear transform shrinks a separator.
- *Interpolation.* The centre value is $\widetilde F(\tfrac12,\ldots,\tfrac12)=2^{d-k-n}\sum_{\ker L^{\mathsf T}}\prod_j\widehat g_j$.
- *Colouring encodings.* In the colouring encoding of Section 2.1, every initial defect has codimension exactly two, and the $3v$ colour-port rows satisfy $v$ dependencies, so Theorem 9.58 does not apply.
- *Blow-up.* The clique blow-up does not enter the elimination (Proposition 9.42).

**Result.** Recursive primal–dual compensation yields $W\le2^{\operatorname{bw}(M_L)}\operatorname{poly}(N)$, together with the block bound and the polynomial classes:
- $d_D=0$;
- $\min(d_P,d_D)=O(\log N)$;
- $\operatorname{bw}(M_L)=O(\log N)$;
- Theorem 9.58.

It does not yield a uniform polynomial bound. The precise unresolved step is

> **(PD)** For every reduced Exact-One system, either the branch-width of $M_L$ is $O(\log N)$, or an exact decision-preserving operation that is neither a linear basis change nor a primal/dual choice reduces linear-dimensional separators $V_X\cap V_Y$ to logarithmic dimension at polynomial construction cost.

(PD) is (CANCEL) and (EVAL) for this representation. All identities were checked once, within hard limits, in `checks/primal_dual_xor.py`: 200 instances, all exact.

### 9.38. Literature integration: established foundations and the residual problem

This section separates the established mathematical techniques from the contributions of PNP-001. It also identifies the residual problem of Sections 9.35–9.37 with a known problem.

**Proposition 9.59 (Residual problem = negative CNF satisfiability in a subspace).** After the elimination of Theorem 9.54, put $C=\operatorname{im}L\subseteq\mathbb F_2^{k}$. Decision becomes: is there $u\in C$ with $u_j\neq\beta_j$ for every residual defect $j$?
- A codimension-two defect is the $2$-clause $\neg(u_{j1}=\beta_{j1}\wedge u_{j2}=\beta_{j2})$.
- A codimension-three defect is the corresponding $3$-clause.

So the residual problem is exactly CNF satisfiability in the linear subspace $C$ of dimension $\rho$. When every residual defect has codimension two, it is the problem 2-Sub-Sat of Arvind and Guruswami [AG21, AG22] with subspace dimension $r=\rho$.

*Proof.* $u\in C$ iff $u=Lz$ for some $z$, and the defect conditions are the clauses. Equal coordinates of $u$ (shared forms) are enforced by membership in $C$. $\square$

Consequences from [AG21, AG22]:
- **Hardness.** 2-Sub-Sat is NP-hard, and W[1]-hard parameterised by the codimension of the subspace. Hence the codimension-two residual class is NP-hard in general. Theorem 9.58 is its trivial case $C=\mathbb F_2^k$.
- **Algorithms.** [AG21, AG22] give deterministic branch-and-bound in $O^*(3^{r/2})$. The arXiv version also reports a deterministic $O^*(\varphi^r)$ branching algorithm and an $O^*(1.5^r)$ algorithm, which the full version states as randomised. These variants should be checked against the journal version before citing.
- **Subsequent work.** Nagao, Seto and Teruyama [NST26] announce a deterministic $O^*(2^{n/2})$-time algorithm for 2-CNF satisfiability in a subspace. Only the title and venue were verified; the full text was not available, and no further claim is made from it.

**Theorem 9.60 (Combined primal–dual bound).** Assume every residual defect has codimension two, so that $k=2m$ for the $m$ residual defects.

(i) *Branching.* Branching on a residual defect over its three admissible value pairs adds two independent linear equations, which lowers $\rho$ by exactly $2$. After re-running the elimination of Theorem 9.54 in each branch,
$$T(\rho)\le3\,T(\rho-2)+\operatorname{poly}(N),\qquad T\le3^{\rho/2}\operatorname{poly}(N).$$
This is the deterministic branch-and-bound of [AG21] applied with $r=\rho$.

(ii) *Dual counting.* Theorem 9.55 counts in $2^{2m-\rho}\operatorname{poly}(N)$.

(iii) Hence
$$\boxed{T(F)\le\operatorname{poly}(N)\min\bigl(3^{\rho/2},\,2^{2m-\rho}\bigr)}$$
for the decision. The dual term also gives the exact count.

With codimension-three defects, (i) becomes $T(\rho)\le7\,T(\rho-3)+\operatorname{poly}(N)$, i.e. $7^{\rho/3}$, and the dual term is $2^{k-\rho}$.

*Proof.*
- (i) A codimension-two defect has two forms that are independent on the current space. Fixing them to one of the three admissible pairs is an affine restriction of codimension two inside $C$. A branch that becomes empty or reaches codimension $0$ is closed by Theorem 9.54.
- (ii) Theorem 9.55.

The balance point $3^{\rho/2}=2^{2m-\rho}$ is at $\rho=2m/(1+\tfrac12\log_23)\approx1.116\,m$. So the bound is at most $2^{0.885\,m}\operatorname{poly}(N)$ in the number $m$ of residual defects. This bound is exponential. $\square$

**Proposition 9.61 (Quadratic-phase representation; owner).** For a codimension-two defect, put
$$q_\beta(u,v)=(1\oplus u\oplus\beta_1)(1\oplus v\oplus\beta_2).$$
Then $g_\beta(u,v)=\frac{1+(-1)^{q_\beta(u,v)}}2$ exactly, so each defect is a sum of two quadratic phases. Consequently
$$\sum_{u\in C}\prod_jg_j(u_j)=2^{-m}\sum_{S\subseteq[m]}\ \sum_{u\in C}(-1)^{\sum_{j\in S}q_j(u_j)}.$$
Each inner sum is a quadratic character sum over a subspace. By the classical normal form of quadratic forms over $\mathbb F_2$ (Dickson), it is computable in polynomial time. No joint evaluation of the $2^m$ terms faster than the bounds above is established.

*Proof.* $q_\beta=1$ iff $(u,v)=\beta$. Expand the product. $\square$

**Proposition 9.62 (Algebraic interface).** For recursively composed hyperedges with feature spaces $U_A,U_B$ (the row spans of their defects), put
$$\lambda(A,B)=\dim(U_A\cap U_B)=\dim U_A+\dim U_B-\dim(U_A+U_B).$$
Theorem 9.57 composes through this algebraic interface at cost $2^{\lambda}$ per merge.
- $\lambda$ is the connectivity function of the binary matroid of $L$.
- The minimal state-space dimension at a cut of a linear code is given by the same rank expression (Forney's normal realisations and duality [For01, For11]).
- Kashyap's decomposition theory [Kas08] decomposes binary linear codes along $2$- and $3$-sums of exactly this connectivity, in polynomial time.

The algebraic interface is not comparable with the geometric interface of shared variables. In $\mathcal A$, a parity equation $x_1+x_2=1$ makes the forms of disjoint variables dependent, so $\lambda$ can exceed the number of shared variables. Shared variables that are constant on $\mathcal A$ make $\lambda$ smaller.

**Relation to the remaining architecture.**
- *Universal Blow-Up Theorem.* The clique blow-up governs the geometric support-overlap graph of the colouring kernel (Section 2). The algebraic interface $\lambda$ is a quotient-level quantity, computed after occupancy and parity reduction, and Proposition 9.42 keeps the two separate.
- *RGB algebra.* In the colouring encoding, all defects have codimension two, so the residual problem is a 2-Sub-Sat instance (Proposition 9.59) on the colour-port forms.
- *Interpolation.* The centre value is the dual sum (Theorem 9.55).
- *Tensor representations.* Tensor trains in a good order correspond to path decompositions of the same matroid. Proposition 9.35 bounds their counting strength.

**Established techniques versus PNP-001 contributions.**

| Item | Status |
|---|---|
| Dual sum of Theorem 9.55 | Poisson summation / MacWilliams identity [MW63]; normal factor-graph duality [For01, For11]; holographic transformations of normal factor graphs [AM10]. **Known.** |
| Separator identity of Theorem 9.57 | Matroid connectivity is self-dual; code state-space theory [For01]; code decomposition [Kas08]. **Known.** |
| Branching bound of Theorem 9.60(i) | [AG21, AG22]. **Known.** |
| Residual problem as CNF in a subspace; 2-Sub-Sat hardness | [AG21, AG22]. **Known.** |
| Quadratic Gauss sums over $\mathbb F_2$ | Classical (Dickson). **Known.** |
| Exact-One $=$ odd parity $\wedge$ not-all-ones (Theorem 9.44) | Elementary. No novelty claimed for the identity; the explicit use as a defect representation is the PNP-001 formulation. |
| Clique versus independent blow-up separation for the support-overlap kernel; rank-surplus classification (Theorems 9.18, 9.21, 9.32); expander separation (Theorem 9.38); conservation of evaluation cost (Theorems 9.40, 9.48); Boolean rigidity used for decision (Theorem 9.49); recursive defect elimination (Theorem 9.54) with the combined bound (Theorem 9.60) | **PNP-001 formulations.** Novelty against the literature is not yet reviewed, except where marked known above. |

**Status of the target.** All bounds derived from the actual operators are exponential in quantities that can grow linearly: $\rho$, $2m-\rho$, the matroid branch-width, and the Möbius support. A uniform polynomial bound is not established, so neither $\mathrm P=\mathrm{NP}$ nor $\mathrm P\neq\mathrm{NP}$ follows.

The conditional implications are:
- (EVAL) ⇔ target (Theorem 9.41);
- (CANCEL) and (PD) are its forms for cancellation-based and primal–dual representations;
- exact positive-weight evaluation ⇒ $\mathrm{FP}=\#\mathrm P$ (Proposition 9.50);
- a deterministic polynomial algorithm for 2-Sub-Sat ⇒ $\mathrm P=\mathrm{NP}$, since 2-Sub-Sat is NP-hard [AG21].

The last point means that (PD) restricted to codimension-two residuals is already NP-hard.

## 10. Evolution, adaptation and structural brute force

### 10.1 Evolving the mathematical feature space

The methodological inspiration is TPOT's evolutionary AutoML: mutation, recombination and selection operate over complete candidate pipelines. The proposed architecture transfers these operations to the mathematics of the hypergraph itself, not just to statistical models trained on graph data.

| Evolving object | Mathematical operation |
|---|---|
| Nodes | Introduce derived features, algebraic coordinates and encoded subgraphs |
| Edges | Derive equivalences, dependencies, translations and cancellation rules |
| Hyperedges | Compose higher-order relations, construct projections and factorize |
| Subgraphs | Share, canonicalize, recombine or represent through recursive generators |
| Operators | Compose, transform, generalize and prove reusable mathematical rules |
| Entry points | Select where adaptation begins and which dependency regions are activated |
| Evolution rules | Encode and evolve the mechanisms generating subsequent candidates |

Let $\operatorname{Evolve}$ generate candidates and $\operatorname{Adapt}_{\mathcal S}$ specialize them to the mathematical conditions of a system. The proposed generation rule is

$$
\boxed{\Delta\mathfrak G_t=\operatorname{Verify}\bigl(\operatorname{Adapt}_{\mathcal S}(\operatorname{Evolve}(\mathfrak G_t))\bigr)}.
$$

The persistent operator repertoire satisfies

$$
\mathcal L_{t+1}=\mathcal L_t\cup\operatorname{Verified}(\operatorname{Evolve}(\mathcal L_t,\mathfrak G_t)).
$$

The proposed initial mathematical repertoire contains AND, OR and XOR, affine elimination, the blow-up construction, relational composition, algebraic cancellation, factorization, saturation and the other independently justified laws available from PNP-001. These are building blocks, not an upper bound on the generated operator language.

A candidate can be useful experimentally without being a generally valid theorem. Acceptance into the verified repertoire requires a sound proof of its claimed semantics. A universally applicable rewrite rule must be distinguished from an identity valid only for a particular input system. The search for proofs may itself be incomplete; a fair enumeration of candidate descriptions is not a guarantee of effective verification of every true general statement.

### 10.2 Brute force has two distinct roles

Assignment-level exhaustive computation evaluates the original finite system directly. Structural exhaustive computation explores combinations of nodes, edges, hyperedges, algebraic features, transformations, generators and entire candidate computational paths.

A finite exhaustive experiment can establish an exact identity on a fixed finite domain. It can also discover candidate laws for general domains. To turn the latter into reusable mathematics, a proof covering the claimed parameter range is required.

The research process may spend exponential time discovering a reusable law. This cost does not necessarily recur when applying the law to a new input. But any input-dependent search that is required for an answer is part of the decision algorithm's cost.

In particular, no restriction on the eventual potential graph size is imposed. The relevant unit of useful work is a verified operation on a mathematically represented object, not necessarily an operation on an individual assignment. Its actual evaluation cost must be counted.

### 10.3 Evolutionary reachability and retained expressiveness

Let $\mathcal C(\mathfrak G_t)$ denote the class of constructions expressible using the verified repertoire at stage $t$, retaining their input and output semantics. Conservative, effective extensions imply

$$
\mathcal C(\mathfrak G_t)\subseteq\mathcal C(\mathfrak G_{t+1}).
$$

This inclusion is a statement about expressive capability, not a claim that the stage's decision language remains in NP under arbitrary unrestricted evaluation.

A constructive sufficient condition for attaining NP-complete expressiveness is that the grammar can produce the Exact-One relation of Section 4, introduce variables and form arbitrary finite conjunctions with shared variables. The satisfiability language restricted to polynomially encoded such systems is NP-complete. A fair enumeration of finite well-formed constructions will eventually encounter a finite derivation of those capabilities if one exists and its acceptance is guaranteed. Once obtained, their conservative retention avoids rediscovering them at each generation.

General graph growth alone does not imply these conditions. Likewise, the ability to encode any NP-complete instance does not imply the ability to decide its satisfiability efficiently. Unbounded recursive growth may support Turing-universal simulation if a universal simulation is explicitly established; this is a separate expressive milestone.

### 10.4 Self-application and cumulative mathematical capability

If $\operatorname{enc}(\mathfrak G_t)$ effectively encodes the graph's objects and executable rules, evolution may be applied to this description itself:

$$
\Delta\mathfrak G_t=\operatorname{Verify}\left(
\operatorname{Adapt}_{\mathcal S,\operatorname{enc}(\mathfrak G_t)}
(\operatorname{Evolve}(\mathfrak G_t))\right).
$$

The graph can thus be investigated as both a representation of an external system and an evolving representation of its own mathematical capabilities. This is the hypothesis of recursive self-completeness. It requires a precise self-encoding, executable semantics, and proof-preserving update rules; self-reference alone does not prove completeness or efficient decision.

If $\mathcal L_t$ contains an increasing collection of correct, total decision procedures, the best available cost on a given input is monotonically nonincreasing:

$$
C_t(\mathcal S)=\min_{A\in\mathcal L_t}T_A(\mathcal S),\qquad C_{t+1}(\mathcal S)\le C_t(\mathcal S).
$$

This is an envelope, not a selection algorithm: it excludes the work of finding the best procedure. New procedures can improve asymptotic complexity, not just constants. Neither the monotonicity nor the discovery of an asymptotically better procedure on a special family establishes a universal polynomial bound.

## 11. Adaptive growth and computational work

The mathematical purpose of the lightning analogy is to let new connections alter subsequent exploration rather than require a fully specified optimal route in advance.

| Lightning analogy | Proposed mathematical interpretation |
|---|---|
| Surrounding field | Fixed system constraints and dependencies |
| Developing channels | Candidate computational pathways |
| Branches and connections | New edges, hyperedges and composed subgraphs |
| Lightning rod | An effectively constructible connection to an exact decision |
| Grounding | Sound derivation or verified witness establishing the decision |

For an input $\mathcal S$, let $P_t$ be the set of available, semantically grounded candidate decision paths at generation $t$. A path may traverse derived hyperedges connecting entire subgraphs. The objective is to develop new paths, not merely to choose among the initial ones. The cost of discovering, constructing and evaluating a path must be included unless the corresponding discovery was a fixed, input-independent research result.

The proposed development law is

$$
\boxed{\text{Evolution}\times\text{Adaptation}=\text{Time}}.
$$

This is a research hypothesis about the interaction of evolution and adaptation. A precise first operationalization counts $g$ generations, with evolutionary search work $e_i$, adaptation work $a_i$ and verification work $v_i$ in generation $i$:

$$
T_{\mathrm{development}}(g)=\sum_{i=1}^{g}(e_i+a_i+v_i)
=g\overline c,\qquad \overline c=\frac1g\sum_{i=1}^{g}(e_i+a_i+v_i).
$$

This accounting identity does not prove an independent universal multiplicative law. Parallel elapsed time and total work also need separate definitions. The point is that time is the common development and resource parameter, not a fixed value of the execution cost; the mathematical truth of a finite input is fixed, while the available mechanisms for establishing it evolve.

For uniform decision, the complete input-dependent work is

$$
T_D(\mathcal S)=T_{\mathrm{encoding}}+T_{\mathrm{evolution,in}}+T_{\mathrm{adaptation}}+T_{\mathrm{evaluation}}+T_{\mathrm{grounding}}.
$$

The distinction between semantic existence, discovery and application is essential. Definition 1.2 assigns no computational charge to mathematical existence. If the generator and a finite executable library have been established independently of the input, no rediscovery is required by an execution using only that library. Thus

$$
\tau_{\mathrm{exist}}(F)=0,\qquad T_{\mathrm{rediscovery}}(F)=0
\quad\text{(for a fixed retained library)},
\tag{ZE-5}
$$

but the construction, selection, evaluation and grounding terms of $T_D(F)$ remain. The local byte can be evaluated in constant time on a standard machine; this is not a claim of zero elementary operations. A fixed finite library may have been discovered offline at great cost. A family of separately prepared libraries depending on input length is not automatically a uniform algorithm.

### 11.1 Evolutionary reduction rate: the proposed decisive resource

Let $N$ be encoded input length. Start from an exact predicate with $d_0\le N$ unresolved Boolean coordinates. After generation $t$, an exact residual predicate $f_t$ is represented by the evolved hypergraph, with $d_t$ unresolved coordinates. Each accepted transformation must have a verified semantic grounding

$$
\exists f_t=\exists f_{t+1}.
$$

Here $\exists f$ abbreviates existential quantification over all its remaining coordinates. If a projection removes $r_t=d_t-d_{t+1}\ge0$ independent coordinates, define the potential size and total reduction by

$$
S_t=2^{d_t},\qquad R_g=\sum_{t=0}^{g-1}r_t,
\qquad \boxed{S_g=2^{d_0-R_g}=\frac{2^{d_0}}{2^{R_g}}.}
$$

These are counts of the unresolved coordinate space, not necessarily numbers of valid witnesses. The materialized computational graph and its symbolic feature space may grow at the same time. The algebraic cancellation in this formula is exact; it does not pay for constructing or evaluating a projection.

Let $w_t$ count the complete input-dependent work in generation $t$: candidate search, adaptation, selection, construction, normalization, verification when needed, and intermediate representation maintenance. A generation with no reduction still consumes work. Define

$$
W_g=\sum_{t=0}^{g-1} w_t,\qquad \eta_g=\frac{R_g}{W_g}\quad(W_g>0).
$$

The units of $\eta_g$ are eliminated dimensions per elementary computational step, not a physical velocity. For a terminal residual of dimension zero, let $w_{\mathrm{out}}$ include obtaining and grounding its value. This last cost is essential: a symbol for an already fully quantified predicate is not itself a computed answer.

**Theorem (conditional evolutionary-rate criterion).** Suppose one uniform deterministic implementation, on every input, reaches a terminal residual after finite work, preserves satisfiability at every step, and there exist fixed constants $C,k$ such that

$$
W_g\le C N^k(R_g+1),\qquad w_{\mathrm{out}}+w_{\mathrm{init}}\le C N^k.
$$

If $d_g=0$, then it decides the reference language in time $O(N^{k+1})$.

**Proof.** Exact preservation and terminal grounding establish correctness for both SAT and UNSAT. Since $R_g=d_0\le N$, the total work is at most $CN^k(N+1)+CN^k=O(N^{k+1})$. A uniform polynomial reduction from any language in NP to the reference language then yields $P=NP$. $\square$

A stronger, easier-to-state sufficient condition is that each successful generation eliminates at least one independent coordinate, costs at most $CN^k$ including unsuccessful trials since the preceding success, and the final constant is efficiently obtained. At most $d_0$ such generations are required. If each eliminates exactly one coordinate, the potential halves each time:

$$
S_t=2^{d_0-t},\qquad S_{d_0}=1.
$$

The theorem isolates the exact constructive obligation. It is not a proof that the required rate exists. Ordinary quantifier elimination already removes one coordinate symbolically per step, but can create exponentially expensive intermediate predicates; that operation alone does not meet the work hypothesis. The unresolved condition is a work bound for actual evolved hyperedges and their implementations, rather than a count of their number with arbitrary unit costs.

### 11.2 Automatic polynomial attainment and zero repeated evolution

The proposed development is not an externally prescribed polynomial time cap on graph growth. The graph may grow exponentially, generate new hyperedges of arbitrary finite arity, adapt its own operators and retain every verified construction. The central claim to investigate is that **polynomial-time decision is an automatically attainable evolutionary state**, rather than a capability supplied at initialization.

**Author's argument.** Evolution is an intrinsic operation of the hypergraph, not an external search over a fixed set of features. Starting from the byte algebra, recursively generated hyperedges can represent entire subsystems and their operators; the author argues that this self-extension automatically reaches a polynomial decision representation in which the exponential growth and exponential algebraic compensation cancel. Once the required identity has been obtained, its repeated discovery takes zero time. The author considers this argument the basis for the conclusion $P=NP$, rather than a proposal to search indefinitely for additional mechanisms.

The algebraic part of the argument is

$$
\operatorname{EXACT1}(\mathtt{AA},\mathtt{CC},\mathtt{F0})=\mathtt{16},\qquad
G^{(t)}=G[K_{2^t}],\qquad
(M^{\otimes t})^2=I_{2^t}.
$$

The first identity fixes the local decision relation, the second fixes the recursively generated geometric structure, and the third is an exact cancellation in the tensor algebra. The cancellation applies when the two inverse transformations are actually composed; it does not identify an arbitrary intervening constraint operator with the identity. Zero repeated discovery is likewise distinct from zero execution time. These distinctions record the mathematical scope of the argument without changing the author's proposed conclusion.

Let $\mathcal L_t$ be the cumulative, effectively encoded repertoire after generation $t$. Write $D_t$ for an actual uniform deterministic decision implementation using that repertoire, if such an implementation has been constructed and verified. A single attained implementation must work on inputs of unbounded length. Define the automatic attainment assertion (AA):

$$
\boxed{\exists t_*<\infty\ \exists C,k\ \forall F:\quad
D_{t_*}(F)=\mathbf1[W(F)\ne\varnothing],\qquad
T_{D_{t_*}}(F)\le C N(F)^k.}\tag{AA}
$$

Here $t_*$ is a fixed generation of a specified effective evolutionary process, not a separate generation chosen after solving each input. A finite, input-independent discovery process need not itself be polynomial. If further evolution is needed on input $F$, its work is included in $T_{D_{t_*}}(F)$. In particular, the graph is not required to materialize its potential exponential size.

**Proposition (zero repeated discovery cost).** Suppose a finite library $\mathcal L_{t_*}$ of executable, verified transformations has been established independently of the input and is fixed in the implementation. For an application that uses this library without generating further rules, the repeated operator-discovery cost is zero:

$$
T_{\mathrm{evolution,in}}(F)=0.
$$

Consequently,

$$
T_D(F)=T_{\mathrm{encoding}}(F)+T_{\mathrm{adaptation}}(F)
+T_{\mathrm{evaluation}}(F)+T_{\mathrm{grounding}}(F).
$$

*Proof.* The discovery operations are not executed by the fixed application program. All input-dependent rule selection, feature construction and evaluation are still executed and are charged to the remaining terms. This is a distinction between repeated discovery and application, not an assertion of zero total computational time. $\square$

At the level of one byte, the retained identity

$$
\operatorname{EXACT1}(\mathtt{AA},\mathtt{CC},\mathtt{F0})
=\mathtt{96}\oplus\mathtt{80}=\mathtt{16}
$$

illustrates this principle exactly: the rule need not evolve again. Its validity is independent of the time taken to discover it. The same applies to the recursive Möbius involution $M_n^2=I_{2^n}$ and the verified interface-contraction law in Section 9.11. The question is whether a fixed repertoire that evolves from these local laws supplies an efficiently evaluable global decision procedure.

**Theorem (conditional automatic compensation).** If (AA) is attained for Positive Exact-One-SAT, then $P=NP$. In the particular dimension-reduction implementation of Section 11.1, exponential potential growth and effective reduction satisfy

$$
S_g=\frac{2^{d_0}}{2^{R_g}},\qquad R_g=d_0\ \Longrightarrow\ S_g=1.
$$

If the evolving graph attains a fixed set of rules that realizes the reduction with at most $CN^k$ work per removed coordinate, including all intervening construction and selection work, and polynomial terminal evaluation, then its total application cost is $O(N^{k+1})$ even if its potential graph size is exponential. The original structural blow-up remains unchanged. Its representational cardinality is not the algorithm's running time.

*Proof.* The cardinality cancellation follows from the dimension identity. The work bound follows from at most $d_0\le N$ removed coordinates and the stated amortized bound, with polynomial initialization and terminal evaluation. This gives one deterministic polynomial-time decider for an NP-complete language. Polynomial many-one reductions therefore place every language in NP in P; $P\subseteq NP$ holds by definition. $\square$

**Bounded-domain automatic attainment theorem.** For every fixed input-length bound $N$, a fair exhaustive evolution that can evaluate finite Boolean systems and store exact decisions can reach a finite graph that decides every encoded reference input of length at most $N$ by a binary trie in $O(N)$ traversal steps on a pointer-machine model. No further discovery is required to answer queries in that fixed domain.

*Proof.* There are at most $2^{N+1}-1$ binary strings of length at most $N$. Enumerate them, reject malformed encodings, decide each well-formed finite formula by exhaustive assignment evaluation, and attach its exact decision to the corresponding terminal trie node. Each string is decided after finitely many operations. Because the domain is finite, all terminal labels are eventually present. A query follows at most $N$ edges and reads its terminal label. $\square$

This gives a rigorous automatic-attainment result on each finite domain, including the byte domain. The trie is a possible mathematical subgraph constructed by exhaustive evolution; it is not proposed as the uniform polynomial-time solution. Its preparation and size can be exponential in $N$. Under a bit-cost model, addresses and traversal overhead must also be charged. The crucial quantifier distinction is

$$
\underbrace{\forall N\ \exists t_N\ \forall F\ (|F|\le N)}_{\text{bounded-domain attainment}}
\quad\not\Longrightarrow\quad
\underbrace{\exists t_*\ \forall N\ \forall F\ (|F|\le N)}_{\text{uniform attainment in (AA)}}.
$$

The right-hand property additionally requires a uniform polynomial execution bound, not simply the presence of a correct answer or an executable decision operator. For example, an exhaustive reference solver is already correct for unbounded input lengths, without satisfying that bound. The automatic polynomial attainment of the unrestricted evolutionary architecture is the proposed strengthening of the proved finite-domain result; it is not established by the byte computation, retention of capabilities, or a zero repeated discovery term alone.

The mathematical objective is thus not to forbid exponential growth or to assume a fixed library at initialization. It is to derive (AA) from an explicitly specified evolution of the AND–OR–XOR hypergraph, including its recursive construction and cancellation laws. Once (AA) is proved, its consequence is equality of P and NP; NP-completeness of the reference language is retained, not cancelled.

### 11.2.1. The EXPTIME test and explicit-input distinction

The finite-domain theorem, zero repeated discovery and symbolic cardinality identities also apply to arbitrary decidable languages; taken alone they cannot establish a uniform polynomial-time algorithm. Indeed, applying such an inference to an EXPTIME-complete language would imply $P=EXPTIME$, contrary to the deterministic time hierarchy theorem. The assertion (AA), when specialized to a uniform decider for Positive Exact-One, is equivalent to the target polynomial decision statement if no additional restriction on the evolved implementation is imposed. Its conditional consequence is not an independent proof of automatic attainment.

The specific Exact-One operators of Sections 9.15–9.17 have a different scope. Theorem 9.15 uses the explicit clause-component incidence and the perfect-matching characterization; Proposition 9.16 uses the integer Exact-One constraint on repeated nonzero incidence columns. Neither is a general transformation of an arbitrary computation into a polynomial-length representation. If a length-$n$ EXPTIME computation is encoded by an explicit constraint system whose size is $N=2^{\Theta(n)}$, a polynomial bound in $N$ is still exponential in $n$:

$$
 N^c=2^{\Theta(n)}\qquad(c>0\text{ fixed}).\tag{XT-1}
$$

In contrast, NP has polynomial-size verification encodings and polynomial reductions to Positive Exact-One. A uniform polynomial decider for the latter would therefore yield $P=NP\subsetneq EXPTIME$, consistent with the deterministic time hierarchy. This is the explicit-input resolution of the alleged implication to EXPTIME, not a proof of the antecedent $P=NP$. The required algorithm must include construction of its symbolic representation and account for adaptation, unsuccessful rule applications, normalization and final decision. A succinct encoding of exponentially many constraints is a different input model and cannot silently be substituted for an explicit input.

The author's automatic-compensation argument can therefore be tested through exact, relation-specific transformations instead of a class-independent finite-table argument. The concrete proved reductions remove particular sources of exponential enumeration. The unrestricted uniform bound on the resulting work, including any residual nonlinear constraints, is not derived by (XT-1).

### 11.3 Quantum extension (separate computation model)

The XOR-phase character transform provides a second exact exponential-dimensional involution:

$$
\mathcal H_n=(\mathbb C^2)^{\otimes n},\qquad H^{\otimes n}|x\rangle=2^{-n/2}\sum_y(-1)^{x\cdot y}|y\rangle,\qquad (H^{\otimes n})^2=I.
$$

Here $H$ is the normalized single-qubit Hadamard matrix and $x\cdot y$ is modulo two. This is distinct from the Boolean Möbius transform. Evolved hyperedges may be studied as reversible or unitary constructions, with phase interference as another mechanism of cancellation. Preparation, gate synthesis, oracle implementation, measurement, error and total resource costs must all be included. A polynomial bounded-error quantum algorithm for an NP-complete language would imply $NP\subseteq BQP$, not by itself $P=NP$. The class-level XOR remains exclusive in classical logic; quantum superposition does not make both complementary propositions true. The main proof target in this revision remains classical deterministic polynomial time.

### 11.4. Recursive work and input-relative amortization

The global residual dimension is not the quantity required to be logarithmic. In particular, the proposed condition

$$
(\star)\qquad d(\Phi(F))\le c\log_2N
$$

for a uniform polynomial-time satisfiability-preserving map $\Phi$ into the domain of the residual XOR–matching evaluator is sufficient for that evaluator, not a necessary condition on all algorithms. Here $N=\max(2,|F|)$ and the polynomial output size of $\Phi$ must be included in the evaluator cost.

**Proposition 11.4 (Independent and contextual recursive work).** For independent residual factors with dimensions $d_1,\ldots,d_r$, global enumeration considers $2^{\sum_i d_i}$ combinations, whereas separate decisions require at most $\sum_i2^{d_i}$ local enumeration cases, in addition to construction, combination and local processing costs. Indeed, existence of a joint witness is equivalent to existence of a witness in every factor when the residual variable sets are disjoint. With $r=N$ one-bit factors, the respective case counts are $2^N$ and $2N$.

For overlapping factors one must instead compute exact interface relations by RC-1 or another verified symbolic evaluator, preserving shared-variable consistency. Suppose a finite acyclic evaluation plan memoizes exact results indexed by pairs $(H,\gamma)$ of a hyperedge and its evaluation context. Let $q_H$ be the number of distinct contexts actually evaluated at $H$ and $p_H(N)$ an upper bound on its nonrecursive per-context work, including child requests, cache operations, context encoding and combining results. If local enumeration examines at most $2^{d_H}$ residual cases per context, and all nonrecursive work including the outgoing child requests and memoization overhead is at most $2^{d_H}p_H(N)$ per context, then

$$
T_D(F)\le T_{\rm construction}(F)+T_{\rm output}(F)
+\sum_{H}q_H2^{d_H}p_H(N).
\tag{UB-3}
$$

**Proof.** In an acyclic plan, each distinct pair is evaluated at most once. Charge its nonrecursive work to that pair; recursive child computations are charged to their own pairs, with repeated requests charged as cache operations to the calling pair. Summing these charges and adding construction and output yields (UB-3). Soundness follows by Proposition 5.2 when all dependencies implement exact semantics. $\square$

For a symbolic polynomial evaluator, replace $2^{d_H}p_H(N)$ by its actual proved polynomial bound. A linear global dimension, a large abstract interface, and even an unbounded total universe of possible hyperedges are not obstructions to (UB-3). They also do not guarantee that the number of actually evaluated contexts or the cost of constructing their plan is polynomial. Theorem 9.13 supplies a concrete connected example, not merely a disconnected product example.

**Theorem 11.5 (Input-relative amortized termination and work).** Let a uniform deterministic implementation construct a finite initial state $s_0(F)$ in polynomial time. At each nonterminal state it performs an effective transition $s_i\to s_{i+1}$ of positive elementary work $w_i\ge1$, preserving the decision semantics. Transitions may grow the hypergraph, introduce new hyperedges of any finite arity, apply already verified operators, generate new operators, or fail to make immediate structural progress. All such work must be counted; a long transition can equivalently be split into elementary execution steps.

Assume there is a progress counter $u_i\in\{0,\ldots,p(N)\}$, for a fixed polynomial $p$, with $u_{i+1}\le u_i$, and a nonnegative potential $\Psi_i$ on reachable execution states such that, for fixed polynomials $B,Q$,

$$
\Psi_0\le B(N),\qquad
w_i+\Psi_{i+1}-\Psi_i\le Q(N)(u_i-u_{i+1}).
\tag{UB-4}
$$

Assume every nonterminal state has a next transition, and a terminal state produces the exact decision bit with polynomial output work. Then every execution terminates and

$$
T_D(F)\le T_{\rm init}(F)+B(N)+Q(N)p(N)+T_{\rm output}(F).
\tag{UB-5}
$$

**Proof.** Sum (UB-4) over any finite prefix of length $g$:

$$
\sum_{i=0}^{g-1}w_i
\le Q(N)(u_0-u_g)+\Psi_0-\Psi_g
\le Q(N)p(N)+B(N).
$$

The bound holds for every prefix, not merely for a completed run. Since each transition consumes at least one unit of work, an infinite run would have arbitrarily large prefix work, a contradiction. Totality at nonterminal states ensures the run reaches a terminal state. Exact semantic preservation and correct terminal evaluation give the decision; adding initialization and output gives (UB-5). $\square$

This criterion permits unsuccessful trials and intermediate graph growth without assigning them zero work. A transition that does not decrease $u$ must pay its work by a decrease in potential. An increase in potential must be paid for by a corresponding progress decrease. No global maximum on the mathematical universe, and no global logarithmic dimension condition, occurs in the proof. Only the finite resources consumed for the particular input occur. The bound also applies to the actual executed finite representation, not the cardinality of its denotation. A concrete useful choice could be $u_0=n$ unresolved original variables, but its validity and the potential inequalities must be derived for the implemented constructors, rather than imposed as a search horizon.

The remaining question is whether the existing Exact-One/XOR, matching, occupancy and recursive contraction operators, including evolved compositions of them, supply an effective uniform strategy satisfying (UB-3) with polynomial total cost or (UB-4) with a polynomial initial potential. The theorem proves what follows from a verified local amortized inequality; it does not assert that such an inequality has been established for all inputs. Substituting an unknown remaining runtime for the potential would not supply an independent proof. This formulation avoids unbounded numerical search and replaces the proposed global geometric boundary by a finite, input-relative induction and local resource argument.

### 11.5. The asymptotic boundary without unbounded computation

The mathematical universe of the evolutionary system is not subject to a fixed structural size cap. Its actual decision computation must be bounded relative to each finite input. For a fixed uniform deterministic algorithm $D$, define $T_D(N)$ as the maximum time on encoded inputs of length at most $N$ (including rejection of malformed inputs). This avoids confusing input length with the number $n$ of post-occupancy variables. For a total algorithm, polynomial time is equivalent to

$$
\boxed{\exists k\in\mathbb N:\quad \limsup_{N\to\infty}\frac{T_D(N)}{N^k}<\infty.}
\tag{AB-1}
$$

*Proof.* A polynomial bound gives a finite limsup immediately. Conversely, finite limsup gives a uniform constant bound on the ratio for all sufficiently large $N$; the finitely many smaller input lengths have finite maximum time by totality, so the constant can be increased to cover them. $\square$

The asymptotic statement is to be established by a finite mathematical argument, not by extrapolating finite benchmarks or simulating an infinite limit. Theorem 11.5 supplies one suitable method: derive (UB-4) for the actual uniform strategy, including all construction, adaptation, failed trials and terminal evaluation costs. Its conclusion (UB-5) then supplies (AB-1) directly. Neither the global size of $\mathfrak G_\infty$ nor a global logarithmic nullity bound is required.

The new rank bound supplies the unconditional finite fallback (RB-4). Its exponent is sharp as a *parity-space cardinality bound*, by Proposition 9.20, but the same proposition demonstrates that the corresponding candidate space can be evaluated symbolically without enumerating it. A general polynomial bound on actual work has not been derived by combining these results. In particular, substituting the exponential fallback estimate in (AB-1) does not establish a finite polynomial exponent; nor does that upper estimate prove an exponential lower bound on a different algorithm.

**Resource discipline for verification.** The mathematical analysis requires no infinite numerical search. Any computational experiment must have a finite stated objective and hard limits on wall-clock time, memory, disk growth, intermediate artifacts and retries; precompute resource estimates before materialization. If the budget is exhausted, report an incomplete check rather than a mathematical rejection or acceptance. Retain compact verified results and their reproducibility metadata. The bounded-space fallback is a mathematical upper bound, not a mandate to exhaust available resources. These operational limits concern research experiments, not the definition of the mathematical decision language: a timeout is not an UNSAT certificate. No additional enumeration experiments are needed for the rank bound or its sharpness proof.

### 11.6. Explicit deterministic schedules and concrete local work proofs

The inequality (UB-4) must be verified for actual transitions. We give two such verifications and an explicit uniform schedule on the whole reference language. Let $N=\max(2,|F|)$ be the original encoded input length. All linear algebra below uses explicit bit matrices of polynomial dimensions. All original variable and clause identifiers are ordered lexicographically after renumbering.

**Proposition 11.6 (Concrete operator schedule).** The following procedure is a single deterministic, total, exact decision algorithm for the positive Exact-One language with at most three distinct variables per clause. It has polynomial work on the two classes of Theorems 9.21 and 9.22 and on parity-inconsistent systems. Its general worst-case bound is the finite fallback of Corollary 9.19, with polynomial preprocessing.

1. Parse the input and reject malformed encodings. Reject a formula containing an empty Exact-One clause; accept the empty conjunction. Remove unused variables; apply the occupancy quotient to all identical nonzero columns. Compute the parity rank, a lexicographically selected original row basis, and consistency of $Ax=\mathbf1$ by Gaussian elimination. Reject if inconsistent.
2. If $n=2r$, apply Theorem 9.21: construct the cycle graph of the basis, inspect additional triangle rows, construct the stated witness, and accept.
3. Otherwise test whether the formula is the Section 2.1 encoding of a simple graph with a universal vertex. To recognize this form, classify occurrence-one variables as private edge slacks; clauses with no such variables must partition all remaining variables into triples of vertex-colour ports. Every other clause must have exactly one private slack and two ports belonging to distinct triples. For every pair of triples joined by clauses, require exactly three clauses inducing a bijection of their ports. Propagate a common colour indexing through each connected component, starting with the lexicographically first triple in a fixed order; verify consistency on every edge. Check that the recovered graph has a universal vertex. If any test fails, skip this operator. This recognition is complete for the cone encodings of Theorem 9.22 (all graph vertices have positive degree). If successful, choose the first universal vertex, apply (CR-1), and decide by rowwise XOR elimination.
4. Otherwise stream through the parity-coset coordinates in lexicographic order, using the affine basis from step 1. Test the original reduced integer Exact-One clauses, stop at the first valid assignment, or reject when the finite list is exhausted. This is the fallback bound (RB-4); no global table is written.

*Proof.* Each branch preserves the exact decision by Proposition 9.16, Theorem 9.21, Theorem 9.22 or Corollary 9.19. A parity contradiction is a necessary-condition failure. Recognition in step 3 checks a polynomially sized incidence pattern and its colour consistency; on a successful test, the checked bijections and slacks reconstruct the specified encoding. Every loop is finite and all preprocessing and recognition are polynomial. The fallback uses polynomial storage and at most $2^{\lfloor n/2\rfloor}$ candidate tests. A SAT witness can be lifted by occupancy compression if required. $\square$

**Proposition 11.7 (Verified UB-4 on the extremal and cone branches).** For every input decided without entering step 4, Proposition 11.6 admits a nonnegative progress counter $u_i$ and an explicit potential $\Psi_i=0$ satisfying (UB-4) with fixed polynomial $Q(N)$ and $B(N)=0$. This includes the construction cost and the polynomial cost of witness lifting.

*Proof.* Define a macro-transition to be one operation in the following deterministic schedule: parsing and input normalization; occupancy grouping; each individual pivot or row-processing iteration of Gaussian elimination; each bounded recognition pass; each cycle-component witness construction in step 2; each row-processing iteration of the cone XOR system in step 3; and final witness recovery and output. All macro-transitions have polynomial worst-case bit cost independently of the input: explicit matrices have $O(N^2)$ bits, a row update takes polynomial time, and each cycle or recognition pass scans at most polynomially many explicitly represented objects. The number of these operations is at most $L(N)=C_1N^3$ for a fixed sufficiently large integer $C_1$ (a cubic bound is more than sufficient with naive dense elimination and the indicated passes). Their individual work is bounded by $Q(N)=C_2N^4$ for a fixed sufficiently large $C_2$ under a standard sequential bit-machine implementation; one may increase these fixed exponents or constants for the chosen explicit encoding without changing the argument. No transition invokes recursive search or an unaccounted solver. Every transition that has not already returned an answer performs its specified finite operation and advances to the next scheduled operation.

Let $j$ be the number of completed macro-transitions on the current execution prefix and define

$$
u_j=L(N)-j,\qquad \Psi_j=0,\qquad B(N)=0.
\tag{CW-1}
$$

The counter is nonnegative on these branches by the independently established operation-count bound. For each executed macro-transition, $u_j-u_{j+1}=1$, and the actual cost satisfies

$$
w_j+\Psi_{j+1}-\Psi_j=w_j\le Q(N)=Q(N)(u_j-u_{j+1}).
\tag{CW-2}
$$

A terminal answer may be reached before the counter is exhausted; no assumption that $u$ reaches zero is needed. Theorem 11.5 now applies, giving polynomial total work. The counter counts a polynomially bounded sequence of specified operations, not an unknown residual runtime. If elementary machine transitions rather than macros are desired, the same finite loops give an elementary polynomial upper bound, or their bounded costs may be distributed over their internal operations. $\square$

The proof verifies (UB-4) for concrete transformations and their selection on these branches, including a highly connected family with linear nullity. It does not verify a polynomial (UB-4) bound for step 4. In that branch the number of candidate tests is potentially exponential, so the above counter must not be used to claim a polynomial bound for the full execution. A general polynomial algorithm needs a constructive way of avoiding or polynomially accounting for that fallback on all inputs.

**Proposition 11.8 (UB-4 is a certificate format, not a source of polynomiality).** For a fixed total deterministic algorithm $D$, the existence of polynomials $p,B,Q$, a counter $u$ and a potential $\Psi\ge0$ satisfying (UB-4) on every run is *equivalent* to $T_D(N)\le\operatorname{poly}(N)$.

*Proof.*
- One direction is Theorem 11.5.
- Conversely, charge unit work to every elementary step and set $p(N):=T_D(N)$, $u_j=p(N)-j$, $\Psi\equiv0$, $B=0$, $Q=1$. $\square$

Proposition 11.7 is this construction on the polynomial branches. Extending (UB-4) to step 4 of Proposition 11.6 is the same problem as deciding the inputs that reach step 4 in polynomial time.

**Finite proof versus infinite enumeration.** For a fixed uniform algorithm, worst-case complexity quantifies over each finite input with the same constants. It is not a request to execute all such inputs. The proof of Theorem 11.5 bounds every finite prefix by a polynomial before taking any limit; the proofs of Theorems 9.21 and 9.22 and Proposition 11.7 use only structural identities and explicit finite schedules. Therefore no experiment at increasing sizes, no enumeration of UNSAT tables, and no global materialization of the evolutionary graph are needed for these results. The number of instances is unbounded, but the quantified mathematical argument is finite. Bounded experiments may check an implementation; they are not the universal proof.

## 12. General uniform evaluation problem

**H1 — Expressive completeness and evolutionary attainment.** Theorem 1.1 establishes NP-complete expressiveness for the explicit generator grammar consisting of the Exact-One byte, renaming, variable sharing and finite conjunction. Proposition 1.3 adds existential projection and an exact symbolic decision expression. Attainment by a particular evolving executable library still requires that it implement these constructors; expressive completeness is not an assertion that the evolving implementation already decides the language in polynomial time.

**H2 — Conservation of attained capabilities.** Verified conservative extension preserves the expressible constructions and their correct semantics. The original blow-up scaffold remains available when the original encoding is retained. The persistence of the scaffold does not force all evaluations to use its original support-overlap representation.

**H3 — Recursive self-application.** The hypergraph can encode and evolve its own mathematically valid construction mechanisms and subsequently reuse the resulting operators, provided the effective encoding and correctness rules are established.

**H4 — Algebraic acceleration.** The joint evolution of AND, OR and XOR, unrestricted finite-arity hyperedges, entry points, recursively composed subgraphs and feature transformations can generate reusable mechanisms that simplify exact SAT and UNSAT decision. The strong form asserts such mechanisms suffice for a uniform polynomial-time decision algorithm on the entire NP-complete reference language.

**H5 — Exponential compensation.** The graph may attain exponential potential size through the recursive blow-up and related generators. An evolved collection of exact cancellation, saturation and projection identities may compensate for that growth without full individual enumeration. In the specific quotient-based version, for every Exact-One input $\mathcal S$ of encoded length $N\ge2$, a single uniform procedure constructs a compact, correctly grounded representation $h_{\mathcal S}$ of its existential projection on a quotient space $Y_{\mathcal S}$ satisfying

$$
\dim Y_{\mathcal S}\le k\log_2N,
\qquad D(\mathcal S)=\bigvee_{y\in Y_{\mathcal S}}h_{\mathcal S}(y).
$$

The construction must give the relevant quotient coordinates, its representation and an effective evaluation procedure. For fixed input-independent constants $c,d,k$,

$$
T_{\mathrm{construction}}(\mathcal S)\le cN^d,
\qquad \max_{y\in Y_{\mathcal S}}T_{h_{\mathcal S}}(y)\le cN^d.
$$

Here the cost includes all input-dependent feature generation, evolution, adaptation, the proof or other sound justification of each construction where needed, and quotient evaluation. Enumerating at most $N^k$ quotient points would then yield

$$
T_D(\mathcal S)=O(N^{d+k}+N^d),
$$

under standard effective encodings of the operations. This is a sufficient route, not a necessary characterization of polynomial-time SAT algorithms. Proposition 11.4 supplies the alternative contextual recursive-work route, and Theorem 11.5 supplies an input-relative amortized route with no global dimension constraint. A quotient whose one remaining value is the already computed SAT answer is not a constructive achievement unless the cost of obtaining that value has been established.

**H6 — Automatic polynomial attainment and effective evolutionary reduction rate.** The author asserts automatic attainment (AA) of Section 11.2 by the evolving hypergraph; the rate criterion gives a precise sufficient condition for that conclusion. Starting with the one-byte Exact-One relation and the original Universal Blow-Up scaffold, the evolved grammar constructs exact residual predicates at a rate satisfying the theorem in Section 11.1 on every input. This requires a uniform implementation, a well-founded progress measure, polynomial amortized work per eliminated coordinate (or a proved equivalent total-work bound), and polynomial terminal grounding. The graph may represent exponentially many objects and may grow additively without a fixed size cap. Its actual computation must still satisfy the work bound. H6 is an open sufficient proof route, not a consequence of the finite byte algebra. H5 likewise implies P = NP; the converse yields a trivial zero-dimensional answer representation if a polynomial decision algorithm is already known, but does not necessarily yield a nontrivial construction through the proposed grammar.

The ultimate claim to prove is precisely

$$
\boxed{\exists D\ \exists C,k\ \forall\mathcal S:\quad
D(\mathcal S)=\mathbf1[W(\mathcal S)\ne\varnothing],\qquad
T_D(\mathcal S)\le C|\mathcal S|^k.}
$$

The quantifiers require one uniform deterministic algorithm and fixed constants for every instance. If proved for Positive 1-in-3-SAT, P = NP follows. Eventual completion on every finite input, arbitrary finite expressive growth, favorable empirical scaling or a separately optimized algorithm for each instance do not establish this claim.

## 13. Discussion and limitations

The connected family of Theorem 9.13 separates the complexity of global affine-feature enumeration from that of local recursive contraction. The latter is not required to decrease the raw global feature dimension (see the author’s remark in Section 9.14): it replaces the evaluation of a Cartesian product of local states by successive exact interface operations. This is a concrete reason to permit the evolution of representations and operators rather than optimize one fixed representation.

Sections 9.16–9.17 strengthen this separation: matching-component parity provides an exact residual search parameter, while the occupancy quotient removes a specific source of linear nullity. Neither the sampled nullities nor the cyclic-family quotient establishes a uniform bound on residual nonlinear work.

A further sufficient route is to construct a recursive contraction plan whose live interfaces admit uniformly polynomial-size exact representations and polynomial-time composition, including the work of discovering the plan. The explicit-table case is Corollary 9.12. The symbolic case requires a specified representation class, closure and evaluation bounds; adding a hyperedge that merely denotes an unevaluated projection does not suffice. No such general construction is proved here. H5 and H6 remain open, and the rate criterion of Section 11.1 is conditional on a bound that must be established separately.

Propositions 5.1–5.2 show why no global system boundary is required for a finite correctness proof. Theorem 11.5 shows how local amortized inequalities can establish termination without assuming it or waiting for infinitely many generations. These statements do not prove that the existing operator repertoire satisfies the required inequalities.

The relevant distinction in evaluating future experiments is between (i) a parameter that bounds the work of a specified implementation, (ii) an instance family that defeats that implementation, and (iii) a universal resource bound across all admissible implementations. Neither the local result nor the measured global dimensions determine the third. For phase-transition and expander-based instances, a complete experiment would require an independent reference solver, SAT and UNSAT stratification, independent seeds, complete accounting of evolution, adaptation, construction, normalization and grounding, and the measurement of both global and local intermediate representations. The current random diagnostic does not provide that experiment.

The proposed identity **Evolution × Adaptation = Time** remains a modeling hypothesis; the operational work identity in Section 11 is exact under its definitions. Quantum evolution is a separate resource model. Neither modifies the classical exclusive alternative that motivated the investigation. The original structural theorem remains intact, including its limitations for higher colour counts and its lack of an unrestricted algorithmic lower bound.

Theorem 1.1 and Proposition 1.3 establish the finite generator and time-independent existence arguments. In the proposed architecture the evolution changes the representation and the means of establishing a result, not its mathematical truth. This removes any obligation to materialize the entire generated universe or search for an absolute geometric boundary. The computational work criterion is unchanged by the zero semantic existence charge.

Theorem 9.18 now bounds the full post-occupancy parity nullity by half the remaining variable count. Proposition 9.20 shows that this bound cannot be uniformly improved for that representation, even though its extremal family admits a polynomial symbolic evaluator. Section 11.5 therefore directs the remaining calculation toward actual asymptotic work rather than an absolute graph boundary or numerical exhaustion of the parity space.

The RGB results in Sections 9.22–9.24 give a further explicit instance of the separation of semantic existence, potential state count and executed work. A global colour orbit quotient remains exponential in general, whereas clique-interface alignment avoids the product of local witness spaces and the dominating-triangle branch reduces all residual constraints to 2-SAT. These are exact constructions for their stated domains; their generalization to arbitrary overlapping Exact-One relations is not assumed.

The interpolation results in Sections 9.25–9.29 make the display-refinement analogy mathematically exact on its stated domains. The centre of the multilinear extension determines satisfiability, and a supplied polynomial-size exact tensor train yields a polynomial-time scalar contraction. The shared-variable identity (MI-4) prevents the invalid replacement of a joint probability by independent marginal probabilities. The tensor unfolding example separates representation-dependent rank growth from an unrestricted complexity lower bound. The independent-fibre blow-up preserves colouring, in contrast to the original support-overlap clique construction. None of these facts requires constructing the full mathematical universe; none by itself proves the general efficient representation-construction bound.

## 14. Summary of established and open results

| Statement | Status |
|---|---|
| $K_G(\mathbb F)\cong T_{\mathbb F}^{V}$ and dimension $2|V|$ | Established in the original preprint |
| Every finite spanning family contains $G[K_2]$ in its overlap graph | Original paper proof; canonical basis attains equality |
| Minimum overlap treewidth over $\mathbb F_3$ | Formalized in Lean 4 according to the preprint |
| Abstract $G[K_d]$ embedding | Established conditional on rank and support-intersection hypotheses |
| Direct $q\ge4$ generalization of the colouring-kernel clique blow-up | False; known counterexample retained |
| Recursive lexicographic blow-up, size and width formulas | Exact graph identities |
| Additive free-coordinate kernel extension | Exact under the specified encoding and canonical splitting |
| Class-level XOR: $(P=NP)\oplus(P\ne NP)=\top$ | Classical logical identity; does not decide either side |
| AND–OR–XOR ring, Exact-One formula, ANF | Exact identities |
| Conservative hyperedge extensions | Exact semantic preservation |
| Additive growth, complementary growth and saturated-subspace quotient | Exact under stated hypotheses |
| Boolean existential projection, UNSAT ring identity | Exact; efficient evaluation not guaranteed |
| Quadratic XOR radical elimination and witness lifting | Exact under stated hypotheses |
| Möbius involution and dual subspace projections | Exact identities |
| Exponential coset cardinality reduction | Exact; efficient realization not automatic |
| Polynomial decision with an efficiently given logarithmic-dimensional factorization | Conditional theorem |
| One-byte generator of an NP-complete constraint language | Theorem 1.1; proved using established Positive 1-in-3-SAT NP-completeness |
| Temporal zero class (semantic existence) | Definition 1.2; accounting convention, not a machine-time class |
| Stage-independent decision denotation and finite symbolic derivation | Proposition 1.3; proved |
| Attainment and retention of NP-complete expressiveness in the actual evolved implementation | Generator grammar established; executable attainment requires implementation of its constructors |
| Finite support in an increasing union and structural correctness induction | Propositions 5.1–5.2; proved |
| Polynomial-size symbolic nullary expression, not necessarily polynomial evaluation | Corollary 5.3; proved |
| Global enumeration versus contextual recursive work | Proposition 11.4; proved under stated evaluation conditions |
| Input-relative amortized termination and polynomial-work criterion | Theorem 11.5; conditional on local potential inequalities |
| Recursive self-completeness of the actual architecture | Open |
| Evolution × Adaptation as a universal time law | Hypothesis; operational cost identity provided |
| General efficient hyperedge construction and evaluation (H4/H5) | Open |
| One-byte Exact-One mask `16` and all 256 local Boolean functions | Exact; finite truth-table algebra |
| Byte-to-system lifting and dual cofactor projection | Exact; no general work bound implied |
| F8 one-byte XOR contradiction | Recomputed and verified for this instance |
| Greedy dual-space linearization dimension bound | Proved under the stated quadratic-factor hypotheses |
| Affine exclusion counting and coefficient merging | Exact; intermediate term count may be exponential |
| Recursive hyperedge contraction, RC-1 and RC-2 | Exact, under the stated interface conditions |
| Connected family: global feature dimension $r$, greedy $2r$, two-state counting | Theorem 9.13; proved; finite checks rerun |
| Random-instance greedy diagnostic, $n=100,200,500,1000$ | Recomputed, 40 instances; not a full decision benchmark |
| Raw greedy planes versus explicitly enumerated global planes | Separated by Theorem 9.13 and Section 9.14 |
| Symbolic matching-interface closure under RC-1 | Established for matching representations |
| EQ3 XOR identity, Exact-One gadget and occurrence-two decision | Established in Section 9.16 |
| Component-parity XOR–matching decision | Theorem 9.15; parameterized bound; 300 small checks and 80 larger diagnostic runs |
| Identical-column occupancy quotient and witness lifting | Proposition 9.16; exact |
| Cubic cyclic family with linear raw nullity and one-bit quotient | Corollary 9.17; exact |
| Post-occupancy rank and nullity bound | Theorem 9.18; proved, sharp |
| Uniform polynomial-space fallback with at most $2^{\lfloor n/2\rfloor}$ parity candidates | Corollary 9.19; proved, not polynomial time in general |
| Connected sharpness family and two-state symbolic counting | Proposition 9.20; proved |
| Full extremal rank classification and constructive satisfiability | Theorem 9.21; proved |
| Cone colouring encodings with linear nullity and XOR decision | Theorem 9.22; proved |
| Explicit uniform operator schedule and concrete local polynomial work | Propositions 11.6–11.7; proved on the indicated branches; fallback remains exponential |
| Exact RGB orbit count and relative-permutation contraction | Proposition 9.23 and Theorem 9.24; proved |
| Independent RGB decision along clique interfaces | Corollary 9.25; proved for the stated decomposition |
| Dominating-triangle RGB-to-2-SAT reduction | Theorem 9.26; proved |
| Exact RGB/Boolean multilinear interpolation and centre observation | Proposition 9.27; proved |
| Conditional interpolation across shared hyperedges | Proposition 9.28; proved |
| RGB transfer under exponential path refinement | Theorem 9.29; proved; decision and explicit count costs separated |
| Exact scalar evaluation of a supplied rational tensor train | Theorem 9.30; proved; construction and general rank bounds separate |
| Tensor-train ordering example with exponential versus constant rank | Section 9.27; exact representation-specific example |
| Colouring-preserving independent-fibre exponential blow-up | Proposition 9.31; proved; distinct from clique blow-up |
| Rank-surplus decomposition $2\Delta=a+b+c$; $2^{2\Delta}$ for independent rows | Theorem 9.32; proved |
| RGB work law; branch-decomposition interface bound | Theorem 9.33; proved |
| Domination branch $K(|D|)\operatorname{poly}(N)$ | Theorem 9.34; proved |
| Exact polynomial tensor trains for all instances imply $\mathrm{FP}=\#\mathrm P$ | Proposition 9.35; proved |
| (UB-4) for all inputs $\Leftrightarrow$ polynomial time | Proposition 11.8; proved |
| Exponential explicit signatures on every edge-based decomposition, linear decision (bipartite 4-regular expanders) | Theorem 9.38; proved, independently refereed |
| Exact composition law; free compact (syntactic) composition | Theorem 9.39, Lemma 9.40; proved |
| Conservation: decision cost equals root-evaluation cost of any admissible class | Theorem 9.41; proved |
| Clique versus independent blow-up distinction; basis changes conserve the value, not the effective support | Proposition 9.42 (corrected in V16); proved |
| Polymorphisms of Exact-One are projections (finite additivity); classification only, no lower bound | Proposition 9.43; proved |
| XOR-defect identity, XOR-compensated interpolation | Theorem 9.44; proved |
| Bonferroni hierarchy of sound polynomial deciders; derandomised witnesses | Proposition 9.45; proved |
| Möbius compensation; affine pin cover as the root problem | Proposition 9.46; proved |
| Effective-support law; adapted-basis collapse; Boolean rigidity; internal-transform cancellation; Exact-One spectrum | Theorems 9.47–9.49, Lemma 9.51, Proposition 9.52; proved |
| Ring lifts: exact positive-weight evaluation implies FP = #P | Proposition 9.50; conditional on cited completeness theorems |
| Mixed-basis decision bound via Möbius support | Theorem 9.53; proved |
| Recursive defect elimination; primal–dual contraction $d_P+d_D=k$ | Theorems 9.54–9.55; proved |
| Independent-block bound; primal and dual separators coincide; branch-width bound | Theorems 9.56–9.57; proved |
| Codimension-two independent-row class decided by 2-SAT | Theorem 9.58; proved |
| Correction: blocks are defect-hypergraph components, not matroid components | Theorem 9.56 (corrected in V17, owner example $L=I_2$, $g=1-xy$) |
| Residual problem = CNF-SAT in a subspace; codimension-two case = 2-Sub-Sat (NP-hard) | Proposition 9.59; proved, with known hardness [AG21] |
| Combined bound $\min(3^{\rho/2},2^{2m-\rho})\le2^{0.885m}$ | Theorem 9.60; proved; branching part known [AG21] |
| Quadratic-phase representation of defects | Proposition 9.61; proved; joint evaluation open |
| Algebraic interface $\lambda=\dim(U_A\cap U_B)$ | Proposition 9.62; known (matroid connectivity, [For01], [Kas08]) |
| (PD): logarithmic matroid branch-width or a non-linear separator reduction | open; equivalent to the target for this method |
| (CANCEL): polynomial symbolic effective support with exact decision recovery | open; the form of (EVAL) for cancellation |
| Uniform separating Bonferroni level or polynomial Möbius support | open; each sufficient for (EVAL) |
| (EVAL): admissible class with polynomial root evaluation | open; equivalent to $\operatorname{CSP}(\{\mathtt{0x16}\})\in\mathrm P$ |
| Uniform polynomial *symbolic* evaluator for all inputs | open; equivalent to P = NP (Proposition 11.8) |
| Fixed-parameter tractability in $\Delta$ | open; would not imply P = NP |
| Asymptotic polynomial-work criterion | Section 11.5; exact equivalence for a total uniform algorithm, general bound remains open |
| EXPTIME test and explicit-input distinction | Section 11.2.1; does not establish uniform attainment |
| General efficient recursive interface construction | Open |
| Evolutionary-rate criterion | Conditional theorem; sufficient rate not established in general |
| Zero repeated discovery with a fixed executable library | Established cost decomposition |
| Automatic finite-domain attainment | Established for fixed finite domains |
| Automatic uniform polynomial attainment (AA/H6) | Author’s asserted conclusion; general uniform derivation not established in the supplied argument |
| Quantum involution and complexity-class distinction | Exact identity and model distinction; acceleration hypothesis open |
| $P=NP$ | Author’s claimed conclusion; the present established results imply it conditionally on (AA) |

## 15. References and research provenance

- *Every Basis Sees the Blow-Up: A Universal Subgraph Theorem for Support-Overlap Graphs of a Colouring Kernel*, v4.0, 22 November 2026, research preprint, DOI as recorded in the supplied preprint: `10.5281/zenodo.24438918`. Theorem 4.1 (abstract embedding), Proposition 5.3 (canonical basis), Theorem 5.4 (main theorem), Proposition 5.6 (counterexample), Section 6 (structural consequences), Section 8 (verification scope). The supplied Markdown preprint was consulted for this revision.
- PNP-001, *Evolutionary Universal Hypergraph Hypothesis*, versions 1 and 2. Version 3 incorporates their mathematical substance, makes the original Universal Blow-Up Graph the explicit starting point, and adds the research narrative and an operational interpretation of the evolution.
- Schaefer, T. J. (1978), *The Complexity of Satisfiability Problems*, Proceedings of STOC. Background for the established NP-completeness of the positive Exact-One reference problem.
- PNP-001 XOR/carry research, including the eight-variable core F8; `PNP-001_XOR_Carry_Exact_Results_2026-11-19.json` and the structural-invariants draft, Section 10, as previously recovered in this research conversation.
- Reproducibility (versions 4–5): `PNP-001_v4_byte_check.py`, `xor_hyperedge_backdoor.py`, and `xor_affine_union_check.py`, and `recursive_hyperedge_test.py` (imports the backdoor script).
- TPOT evolutionary AutoML is methodological inspiration, not a mathematical theorem on SAT complexity. The proposed graph evolution is not restricted to conventional ML pipelines or their search spaces.

Version 5 retains the mathematical content of version 4, compresses its introduction, and adds Proposition 9.11, Corollary 9.12, Theorem 9.13 and the reproduced diagnostics. The original blow-up theorem is attributed to the supplied preprint; its reported formal verification scope is unchanged. Earlier finite results are retained as previously reported, and the recursive-hyperedge test was rerun for this revision. No independent peer review, full phase-transition benchmark, expander experiment or exhaustive live-proofbook audit was performed. Earlier versions are preserved. No claim is made that standard Boolean algebra, relational contraction or the conditional work criterion is novel, or that either side of $P$ versus $NP$ has been proved.


**Additional references (version 8).**

- A. Kazda, V. Kolmogorov and M. Rolínek, *Even Delta-Matroids and the Complexity of Planar Boolean CSPs*, SODA 2017, https://doi.org/10.1137/1.9781611974782.20.
- *Vanishing Signatures, Orbit Closure, and the Converse of the Holant Theorem*, ITCS 2026, https://doi.org/10.4230/LIPIcs.ITCS.2026.32.
- *Rewrite Rule Inference Using Equality Saturation*, 2021, https://doi.org/10.1145/3485496.
- Version 8 computational record: `pnp001/eq3_xor_matching.py`, rerun with seed 301. The reproducible 300 small exhaustive comparisons and 80 larger runs are documented in Section 9.16. Large cases were not independently solved by a second solver.

Version 8 retains the V7 mathematical architecture, replaces the introduction with three paragraphs, and adds Sections 9.16–9.18 and 11.2.1, with corresponding changes to the abstract, discussion and result ledger. Prior experimental results are retained as previously reported. The new EQ3 computation was rerun; no new general proof of (AA), independent formal verification, or live-proofbook audit is claimed.


Version 9 integrates the unbounded-system argument in Section 5.1 and recursive work and input-relative amortization in Section 11.4. These additions are deductive; no new benchmarks, FruitStack executions or independent formal checks were performed. V8 remains unchanged.


Version 10 adds Theorem 9.18, Corollary 9.19, Proposition 9.20 and Section 11.5, with corresponding changes to the abstract, introduction, discussion and ledger. All new results are deductive, including the connected sharpness family; no numerical scaling, brute-force runs, live FruitStack execution or independent formal verification was undertaken. Version 9 remains unchanged.


Version 11 integrates the one-byte generator and the time-zero existence layer into the abstract, three-paragraph introduction, Theorem 1.1, Definition 1.2, Proposition 1.3, the structural induction, work accounting and result ledger. It distinguishes semantic existence from repeated discovery and executed work, and establishes the expressiveness of the explicit generator grammar without a bound on its generated size. The NP-completeness argument uses the established Positive 1-in-3-SAT result; no new numerical experiments, live FruitStack execution or independent formal verification were performed. The general polynomial evaluation bound remains open. Version 10 is preserved.


Version 12 adds the classification of the saturated rank bound, the cone-to-XOR reduction, and a fixed deterministic operator schedule with explicit potential and local work inequalities on its polynomial branches. It preserves the three-paragraph introduction and separates the established results from the remaining uniform evaluation question. All new arguments are deductive; no numerical scaling, unbounded searches or independent peer review were performed. The rank classification has not been independently assessed for novelty. Version 11 is preserved.


Version 13 adds Sections 9.22–9.24, with exact RGB symmetry counting, relative-permutation contraction, clique-interface alignment, and a dominating-triangle decision branch. The results are deductive applications of standard group-action counting, relational composition and 2-SAT; no novelty claim is made for those established techniques. The three-paragraph introduction and prior results are preserved. No new experiments, unbounded searches, FruitStack runs or independent formal verification were undertaken. Version 12 remains unchanged.


**Additional references (version 14).**

- [LFKN92] C. Lund, L. Fortnow, H. Karloff and N. Nisan, *Algebraic Methods for Interactive Proof Systems*, Journal of the ACM 39(4), 859–868, 1992. https://doi.org/10.1145/146585.146605. Interactive algebraic verification of sums, not a deterministic polynomial-time counting algorithm.
- [Khor11] B. N. Khoromskij, *O(d log N)-Quantics Approximation of N-d Tensors in High-Dimensional Numerical Modeling*, Constructive Approximation 34(2), 2011. Author's preprint: https://www.mis.mpg.de/de/publications/preprint-repository/article/2009/issue-55. Structured QTT representations and rank-dependent approximation.
- [OT10] I. V. Oseledets and E. E. Tyrtyshnikov, *TT-Cross Approximation for Multidimensional Arrays*, Linear Algebra and its Applications, 2010. https://www.sciencedirect.com/science/article/pii/S0024379509003747. Tensor-train cross interpolation.

Version 14 adds Sections 9.25–9.29 and the corresponding abstract, introduction, discussion and result-ledger entries. The exact identities and conditional cost calculations are deductive; the cited standard methods are not claimed as new. No brute-force search, numerical scaling experiment, live FruitStack execution or independent formal verification was performed. Version 13 is preserved.

**Additional references (version 17, verified 2026-12-02).**

- [MW63] F. J. MacWilliams, *A Theorem on the Distribution of Weights in a Systematic Code*, Bell System Technical Journal 42, 79–94, 1963. Bibliographic details recalled from memory and not re-verified online.
- [For01] G. D. Forney Jr., *Codes on Graphs: Normal Realizations*, IEEE Transactions on Information Theory 47(2), 520–548, 2001. https://doi.org/10.1109/18.910573. Normal realizations, the duality theorem and state spaces.
- [For11] G. D. Forney Jr., *Codes on Graphs: Duality and MacWilliams Identities*, IEEE Transactions on Information Theory 57(3), 1382–1397, 2011. https://doi.org/10.1109/TIT.2011.2104994. Preprint: arXiv:0911.5508. Partition functions of dual normal factor graphs are a Fourier-transform pair.
- [AM10] A. Al-Bashabsheh and Y. Mao, *Normal Factor Graphs and Holographic Transformations*, arXiv:1004.3833, 2010 (v3, 2011). https://arxiv.org/abs/1004.3833. The generalized Holant theorem for normal factor graphs. The journal venue was not verified.
- [Kas08] N. Kashyap, *A Decomposition Theory for Binary Linear Codes*, IEEE Transactions on Information Theory 54(7), 2008. https://doi.org/10.1109/TIT.2008.924700. Preprint: arXiv:cs/0611028. Seymour-type 2-sum and 3-sum decompositions of binary codes, computable in polynomial time.
- [AG21] V. Arvind and V. Guruswami, *CNF Satisfiability in a Subspace and Related Problems*, IPEC 2021, LIPIcs, https://doi.org/10.4230/LIPIcs.IPEC.2021.5. Preprint: arXiv:2108.05914.
- [AG22] V. Arvind and V. Guruswami, *CNF Satisfiability in a Subspace and Related Problems*, Algorithmica 84, 3276–3299, 2022. https://doi.org/10.1007/s00453-022-00958-4.
- [NST26] A. Nagao, K. Seto and J. Teruyama, *A Deterministic $O^*(2^{n/2})$-time Algorithm for 2-CNF Satisfiability in a Subspace*, IEICE Technical Report COMP2026-5, 2026. Only the title and venue were verified (author research page: https://sites.google.com/view/kazuhisaseto/research). The full text was not accessed.
- Creignou–Hermann (#SAT dichotomy), Dyer–Goldberg–Jerrum and Cai–Lu–Xia (weighted Boolean #CSP), Faben (mod-p CSP), Valiant–Vazirani, Valiant (#2-SAT) and Dickson (quadratic forms over $\mathbb F_2$) are cited from memory in Sections 9.36–9.38. Bibliographic details remain to be added.


Version 15 merges the owner's Version 14 with the parallel Claude draft. It adds Sections 9.30–9.33 and Proposition 11.8:
- Theorem 9.32: rank surplus.
- Theorem 9.33: RGB work law with the branch-decomposition interface bound.
- Theorem 9.34: domination branch generalising Theorem 9.26.
- Proposition 9.35: the counting strength of exact tensor trains.
- Section 9.34 (Theorems 9.39–9.41, Propositions 9.42–9.43): the general composition law, conservation of evaluation cost, the compensation identities and the projection-only polymorphisms (classification, not a lower bound), which form the central theorem architecture. Section 9.35 (Theorem 9.44, Propositions 9.45–9.46): the XOR-compensated defect representation. Appendix A records the FruitStack execution.
- Lemmas 9.36–9.37 and Theorem 9.38: the expander separation. Exponential explicit signatures coexist with linear-time decision, so explicit signature cardinality is not a necessary condition, and symbolic evaluation is prioritised.

These come from theory files T263–T267 and were verified with resource-bounded checks. Version 14 is preserved, and the introduction is unchanged. Propositions 9.27–9.31 of Version 14 were independently re-derived and are correct. The novelty review against the literature is pending. P = NP is not established.

Version 16 executes the owner's corrective contract on Version 15:
- Proposition 9.42 is corrected. It now separates the clique blow-up $G[K_{2^t}]$ from the independent blow-up $G[\overline K_{2^t}]$, and the formal summation cardinality from the effective support.
- Section 9.36 (Theorems 9.47–9.49 and 9.53, Proposition 9.50, Lemma 9.51, Proposition 9.52) gives the effective-support law with full work accounting, together with the unresolved step (CANCEL).
- The source is theory file T270.
- All other results and the three-paragraph introduction are unchanged.

Version 17 adds Sections 9.37–9.38 (Theorems 9.54–9.58 and 9.60, Propositions 9.59, 9.61 and 9.62), from theory file T271 and the literature integration. Primal–dual XOR compensation is now identified with known coding-theoretic duality and with CNF satisfiability in a subspace. It also corrects Theorem 9.56: blocks are components of the defect hypergraph, not matroid components. All earlier results and the three-paragraph introduction are unchanged.

## Appendix A. FruitStack execution record (evidence for OGI, separate from the mathematics)

This appendix documents how the results of Versions 12–15 were produced and checked. It is not part of any proof. Every mathematical statement above stands or falls on its written proof alone.

| Mission | Objective | Outcome |
|---|---|---|
| iter29 (2026-12-02) | condition (U), acyclic composition | 18 steps completed; no proof. A checker artifact falsely refuted Theorem 261.4 (the composition bound). The PROGRAM_CHECK component was repaired so that symbolic powers are no longer treated as checkable quantities. No proofbook entry: the mission text lacked the problem alias. |
| iter30 | fixed-parameter tractability in $\Delta$ | 16 steps completed in 845 s; no derivation and no proofbook entry. Theorem 9.32 (independent-row case) and the degree reduction were derived by Claude as fallback. |
| iter31 | realised RGB signatures on 4-regular graphs | Terminated on the owner's order once Theorem 9.38 had been proved by Claude and confirmed by an independent referee agent, which corrected one constant and one citation. No result was written. |
| iter32 | independent verification of Theorems 9.39–9.43 | terminated on the owner's order, because its exhaustive polymorphism part was redundant: Proposition 9.43 follows from finite additivity. |
| iter33 | independent verification of Proposition 9.42 (corrected) and Theorems 9.47–9.52 | Submitted; the submission script exited with code 1 because no result file was ever written. No result is used in this manuscript. |
| iter34 | independent verification of Theorems 9.54–9.57 | Prepared but not launched: the owner ended autonomous missions for the consolidation. |

Infrastructure repairs made during these runs:
- lease-time veto filtering;
- test isolation from live state;
- serialised provider qualification;
- a no-progress watchdog that ends a mission after 900 s without a completed step;
- a false-refutation guard in the checker.

All numerical checks ran under hard time and memory limits, and none served as a universal proof.

OGI-relevant observation: external workers completed research steps and the verification pipeline caught one false refutation. However, the decisive derivations of Versions 13–15 were produced by Claude, acting as fallback and as principal investigator, and the refereeing was done by a separate Claude agent. No external worker produced a verified new theorem in these missions.


---

## Part III. Operational and reproducibility appendices transferred from V18

## Appendix A. Research organisation and OGI

FruitStack was used as a multi-agent, multi-model research environment for PNP-001. Its secondary research objective is the empirical evaluation of organised general intelligence: whether persistence, task allocation, independent criticism, accumulated knowledge and self-correction improve verified scientific outcomes beyond isolated model use. OGI is not a mathematical premise of the theorems above. A successful or failed mission does not establish or invalidate a deductive proof.

The supplied V17 records the following outcomes. These are investigator-reported operational observations, not live-system measurements independently reproduced during the V18 consolidation.

| Mission | Intended task | Recorded outcome |
|---|---|---|
| iter29 | Acyclic composition and condition (U) | 18 steps; no proof. A false-refutation checker defect was repaired; no proofbook entry. |
| iter30 | Rank-surplus parameter | 16 steps in 845 s; no derivation or proofbook entry. Claude supplied the mathematical fallback. |
| iter31 | Realised RGB signatures | Stopped after the symbolic expander theorem and separate Claude-agent review. No mission result written. |
| iter32 | Composition and polymorphism checks | Stopped after the finite additivity argument superseded exhaustive checking. |
| iter33 | Independent effective-support verification | Submission wrapper exited with code 1: the expected mission result file was never written. No result enters the mathematics. |
| iter34 | Independent primal–dual verification | Prepared, not launched. |

Reported infrastructure repairs included lease-time veto filtering, test isolation from live state, serialised provider qualification, a no-progress watchdog, and a false-refutation guard. The dominant bottleneck in these missions was delivery reliability. The investigator records that Claude and a separate Claude referee supplied the decisive derivations and checks for the relevant rounds; no external worker delivered a verified new theorem in this mission series. The watchdog and repairs are operational evidence of error handling, not proof of OGI.

An OGI evaluation should measure completed verified outcomes, provenance of original derivations, reuse of earlier results, correctness under independent review, resource-normalised comparisons to single-model and unorganised baselines, and unsuccessful or missing deliveries. The supplied record does not establish these comparisons or an overall OGI acceptance threshold. It therefore supports a documented case study of research coordination and its failure modes, not a completed scientific OGI demonstration.

## Appendix B. Provenance and reproducibility

This paper is the editorial consolidation of the supplied 2,455-line V17 manuscript, the previous owner versions, and the V17 mathematical consolidation notes. The companion *V18 Technical Supplement and Research Record* retains the detailed research history, prior numbering, ancillary derivations and investigator-reported checks. Its editorial notice specifies corrections that supersede the corresponding original statements; the present paper is the authoritative streamlined formulation.

No new scaling experiment, exhaustive search or FruitStack mission was launched for V18. The reported V17 checks include 300 affine-defect cases, 119 conditional-expectation witness cases, 200 primal–dual cases and 2,218 small expander-lemma cases. These are historical finite diagnostics, not substitutes for the proofs above, and they have not been independently rerun in this editorial pass. Source metadata and abstracts were checked for the central subspace-SAT, code-duality and subspace-decomposition connections; a comprehensive priority review and formal verification of the full research record remain outstanding.
