# P versus NP: The Universal Evolutionary Blow-Up Hypergraph

## Exact compensation, algebraic transformation and structural complexity

**Björn Tonn** · Germany · 6 December 2026

*Consolidated final research version*

### Abstract

We develop a universal evolutionary hypergraph framework for Positive Exact-One, an NP-complete constraint language, and study its consequences for the P versus NP problem. The universal support-overlap theorem for the canonical three-colouring encoding forces a clique blow-up inside every spanning-family overlap graph; its vertex blocks also determine the exact algebraic separator. Nevertheless, bipartite expanders admit linear graph-time witnesses despite exponentially large realised interfaces. An extremal parity-rank classification gives polynomial exact counting and witness construction. We develop exact finite symbolic SAT/UNSAT composition, Boolean tensor and phase quotients, guarded projection and constructive lifts. Nonlinear polar contraction has an exact cubic criterion, a complete directional search within the degree-preserving class, and a recursive affine–phase–polar reduction with an explicit polynomial work bound. We extend the calculus by certified and split retractions, independent-transversal reduction, fixed-dual and fixed-phase witness extraction, exact syndrome absorption, plane compensation with a sharp distinct-plane bound, shared-direction and grouped compensation, and multiway kernel-fibre saturation. A mixed shared-direction solver uses at most two representatives per quotient class, or a streamed Fourier calculation with polynomial storage at the same exponential order. Affine attainable sections, binary-clause projections and matching-based local relations give constructive interface composition without materialising all boundary words on the stated classes. Explicit selector gadgets separate the first witness from the complexity of finding additional witnesses or refuting a discarded branch. Quantitative families separate simultaneous structural parameters, affine-cover and DNNF representation bounds, and actual computational work; a high-overlap contradiction also admits a constant-size refutation. The integrated exact algorithm has an $O(N^8)$ indexed polynomial reduction term and an $O(N^6 E_{\rm ext})$ residual upper bound, where $E_{\rm ext}$ is the minimum of the applicable original and quotient-sensitive exponential estimates defined in Corollary 12.1a. One complete residual witness call and a backward lift suffice, without a separate sequence of exact branch decisions. The theorem supplies a uniform exact procedure and constructive polynomial-time subclasses, but does not establish a uniform polynomial bound for the full NP-complete language. Forest-corrected fibre saturation gives stronger exact symbolic sections, and rank-sensitive Fourier composition evaluates a supplied compensated syndrome tree in $O^*(2^{3b/2})$ tabular work. A hybrid reconstruction theorem charges only actual local evaluators and materialised nonlinear joins, with an explicit additive bound and constructive reverse sections. Observation-preserving quotient dynamics and exact amortised closure make the costs of access and reconstruction explicit. Joint affine-hull, finite-profile and integral-lattice self-completion give least inductive relations with explicit rank- and index-bounded extension counts; their connection to the amortised clock charges the search and final closure test separately. For explicitly affine transition relations over a fixed finite field, the anti-join search itself is executable by linear elimination, giving an unconditional polynomial completion theorem on that class. Sparse-language census reconstruction yields the modern $E=NE$ and $EXP=NEXP$ characterisations and conditional downward transfers. An unconditional equivalence theorem unifies decision, witness search, short-description uniformisation, arbitrary covering portfolios and executable amortised closure, with separate sparse-language characterisations. The intended positive resolution of P versus NP remains the central mathematical question, and no particular representation or restricted proof strategy is imposed as a necessary condition. The full bounded-rank linearisation is recovered with an explicit extension-field pencil algorithm; for product-generated systems the packing law gives a sharper constructive endgame. A complete independent-transversal exchange procedure extracts a rank-certified deficient core and lifts it by one linear solve. Their composition preserves the additive work bound and the polynomial reduction envelope. The complete finite system space is characterised by its maximal satisfiable frontier and exact fixed-order witness-incidence moments. Relational inner and outer joins, disjoint first-failure regions, multilayer affine compatibility and matching-signature composition make the complementary SAT/UNSAT and cross-layer semantics explicit. The eight-variable XOR/carry obstruction and the affine Boolean shadows of binary-power modular relaxations supply characteristic-sensitive exact controls. The exact binary Pfaffian identity identifies maximum polar half-rank with linear matroid parity, making the maximum-packing contraction law unconditional on product-preserving pivots. Fixed-order greedy contractions, conditional oracle closure and shared wildcard-OR certificates further distinguish rank selection, feasible value selection and actual computation reuse.

**Keywords:** P versus NP; Positive Exact-One; Universal Blow-Up; evolutionary hypergraph; constructive reconstruction; nonlinear elimination; algebraic compensation; syndrome saturation; tensor rank; quantum amplitudes; bit complexity.

## 1. Introduction

A finite local relation may generate a mathematical system of exponential potential size. A change of basis may make an unavoidable geometric overlap visible without requiring that a solver explicitly materialise every overlap. A count can encode exponentially many solutions in polynomially many bits, and a single verified witness can be much cheaper than the construction of the complete solution relation. The question guiding this work is whether algebraic conservation, cancellation and evolution of exact representations can turn these distinctions into constructive algorithms.

Our starting point is the universal support-overlap theorem for the canonical Exact-One encoding of three-colouring. The theorem is basis independent: every finite spanning family contains an embedded graph blow-up, and a canonical basis attains equality. It is not a claim that graph blow-ups or hypergraphs themselves are new. The first mathematical contribution is the joint treatment of this unavoidable geometry and the operations that can avoid paying for its full representation.

The second contribution is the exact algebraic progression from the one-byte generator `0x16` to parity systems, nonlinear affine defects, recursive contraction and constructive lifting. The relation admits a fixed Boolean generator, unrestricted finite symbolic composition, dual SAT and UNSAT projections and exact tensor identities. Rank classification and Fourier and phase quotients provide evaluators on the same encoded language. The graph-to-algebra identity explains precisely where the original vertex geometry appears in a recursive interface.

The third contribution is constructive compensation. The paper includes the complete grouped syndrome criterion, a mixed shared-direction solver with two representatives per quotient class, a streaming version of that solver using polynomial space, exact paired-port certificate search, and the low-polar-rank phase class. The nonlinear pivot criterion preserves the product representation; the directional search is complete within its stated degree-preserving class, and repeated affine closure exposes consequences that were inaccessible before contraction. Fixed-space witness extraction preserves the dual and phase exponents. The one-hole, grouped shared-direction and multiway syndrome theorems permit dependent local systems to be combined and lifted without enumerating all local assignments or all interface words on the stated classes. We prove these statements rather than treating a reference to an internal construction as an argument.

The fourth contribution is a quantitative separation of structural complexity from computational necessity. On explicit families, global feature dimension, cut rank, affine-cover size, interface cardinality, polar rank and DNNF size may all be large even when an exact count or one witness is cheap. These separations do not assert that the original structural lower bounds are incorrect. They identify exactly why transferring them to the work of arbitrary algorithms would be unjustified.

The organisation of the paper follows this mathematical progression. Sections 2–4 introduce the generator, geometry, rank classification and evolutionary semantic framework. Sections 5–7 derive the affine defect and graph-algebra evaluators, including the quantum representation. Section 8 states the resource and decision-language framework. Sections 9–10 develop nonlinear contraction, direct witness extraction, forest-corrected fibre saturation, symbolic compensation and hierarchical syndrome reconstruction across representations. Section 11 proves the separation families and extends them to matching hulls under restrictions, fixed-parity edge constraints, selector task separation, modular disjunctions, simultaneous separation on one expander family and constructive binary-clause interface composition. Section 12 gives explicit operation counts and Landau bounds, the integrated hybrid evaluator, amortised work, zero repeated discovery, Cook–Levin reconstruction, rank/profile and integral-lattice self-completion, an executable affine-transition completion theorem, and sparse-language census transfer. Section 13 distinguishes the contributions from established methods and gives the precise mathematical conclusion.

The full system-level construction also addresses the original relational and multilayer requirements. Theorems 4.9–4.13 distinguish complete incidence aggregates, maximal satisfiable systems, full outer-join failure regions and exact compatibility of several descriptions of a state. These are included as mathematical results in the same paper, not as separate project notes.

## 2. Finite generators and universal support overlap

Throughout, $N=\max(2,|F|)$ is the bit length of an explicit instance, and $O^*(g)$ suppresses factors polynomial in $N$. Arithmetic complexity is not identified with bit complexity. Unless explicitly labelled randomised or quantum, the algorithms below are deterministic. Write $\#F$ for the number of assignments satisfying the formula currently under consideration; after an occupancy quotient this is the reduced count unless weights are explicitly restored.

### 2.1. The one-byte generator

In the Boolean ring $\mathbb F_2[x_1,\ldots,x_n]/(x_i^2-x_i)$, conjunction is multiplication, negation is $1+x$, and disjunction is $a+b+ab$. Define

$$E(a,b,c)=a\oplus b\oplus c\oplus abc.$$

Index the eight assignments by $j=a+2b+4c$. The variable masks are $\mathtt{AA},\mathtt{CC},\mathtt{F0}$; their triple product is $\mathtt{80}$. Consequently

$$\operatorname{mask}(E)=\mathtt{96}\oplus\mathtt{80}=\mathtt{16}.$$

The relation is exactly $R_E=\{100,010,001\}$. A network of $m$ such clauses is the predicate $F(x)=\prod_{j=1}^m E(x_{i_j},x_{k_j},x_{\ell_j})$. The clause list has polynomial encoding size even though its expanded truth table has $2^n$ entries. Schaefer's classification [Sch78] gives the following starting point:

**Proposition 2.1.** $\operatorname{CSP}(\{R_E\})$ is NP-complete. Equivalently, writing $\operatorname{CSP}(\{\mathtt{0x16}\})$ for the language generated by that byte relation, $P=NP$ holds if and only if this language is in $P$.

*Proof.* The clause-list representation is exactly Positive 1-in-3-SAT; membership in NP follows by checking a proposed assignment, and NP-hardness is the established Exact-One case. The final equivalence follows from polynomial reductions. ∎

The complement is coNP-complete. One exact total SAT procedure suffices for both decisions: $D(F)=\bigvee_x F(x)$ and $U(F)=1\oplus D(F)$. In contrast, the class-level identity $(P=NP)\oplus(P\ne NP)=1$ merely expresses exclusivity and chooses neither alternative.

**Proposition 2.1a (Coordinatewise polymorphisms).** Every positive-arity polymorphism of $R_E$ is a projection.

*Proof.* Let $f:\{0,1\}^k\to\{0,1\}$ preserve $R_E$. For $A\subseteq[k]$, write $f(A)=f(\mathbf1_A)$. For every partition $[k]=A\sqcup B\sqcup C$, preservation of $R_E$ gives the integer equality

$$f(A)+f(B)+f(C)=1.$$

Taking $A=[k]$ and $B=C=\varnothing$ yields $f(\varnothing)=0$ and $f([k])=1$. For disjoint $A,B$, put $C=[k]\setminus(A\cup B)$. Compare the preceding partition with $(A\cup B,\varnothing,C)$ to obtain $f(A\cup B)=f(A)+f(B)$. Induction on the size of $A$ gives $f(A)=\sum_{i\in A}f(\{i\})$. Since $f([k])=1$, exactly one singleton, say $\{j\}$, has value one. Therefore $f(x)=x_j$. Conversely, each coordinate projection preserves every relation, hence $R_E$. ∎

This classifies coordinatewise operations on the original relation; it does not restrict transformations of global representations and gives no superpolynomial time lower bound.

### 2.2. The Universal Blow-Up Theorem

Let $G=(V,E_G)$ be a nonempty finite simple graph, and $C=\{0,1,2\}$. Its Exact-One encoding has vertex variables $x_{v,c}$ and slack variables $y_{e,c}$, with equations

$$\sum_{c\in C}x_{v,c}=1,\qquad x_{u,c}+x_{v,c}+y_{uv,c}=1.$$

The equations are integer equations on Boolean variables. Their satisfying assignments correspond bijectively to proper three-colourings, with unique slack values. Over an arbitrary field $\mathbb F$, let $K_G$ be the homogeneous kernel of the same coefficient matrix. Restriction to vertex triples identifies

$$K_G\cong T_{\mathbb F}^{V},\qquad T_{\mathbb F}=\{(a,b,c):a+b+c=0\},\qquad \dim K_G=2|V|.$$

For a finite indexed spanning family $B=(b_j)$ of $K_G$, define $H_B$ by joining distinct indices whose vectors have intersecting supports.

**Theorem 2.2 (Universal support overlap).** For every field and every such spanning family, $G[K_2]\hookrightarrow H_B$. The embedding is spanning when $B$ is a basis. A canonical basis attains equality.

*Proof.* Put $S_v=\{j:b_j|_v\ne0\}$. Restriction to any set $X$ of vertex blocks has rank $2|X|$, so $|\bigcup_{v\in X}S_v|\ge2|X|$. Any two nonzero triples in $T_{\mathbb F}$ have intersecting supports, as each has at least two nonzero coordinates. Moreover, vectors active at adjacent vertices have intersecting supports: if they have no common active vertex, the forced edge-slack coordinates overlap because their nonzero vertex triples overlap in colour indices. Thus $S_v$ is a clique, and $S_u\cup S_v$ is a clique for every edge $uv$. Hall's theorem applied to two copies of each vertex chooses disjoint two-element subsets of the $S_v$. Their indices give the required embedding. The canonical basis consists of the extensions of $(1,0,-1)$ and $(0,1,-1)$ at each vertex, zero at other vertices, with slack coordinates determined by the homogeneous equations. Its only overlaps are within a vertex or across an original edge. ∎

The theorem implies the exact minimum overlap treewidth $2\operatorname{tw}(G)+1$, pathwidth $2\operatorname{pw}(G)+1$, edge count $|V|+4|E_G|$, and clique number $2\omega(G)$ over the spanning representations of Theorem 2.2; the exact width formula is proved in Theorem 4.2, and the edge and clique counts follow directly from the canonical blow-up. It does not impose a lower bound on every algorithm. The direct $(q-1)$-clique assertion for $q\ge4$ colours fails: on one vertex, successive coordinate differences have a path as their overlap graph.

Recursive clique blow-up gives $G_t=G[K_{2^t}]$ and $|V(G_t)|=2^t|V|$. With $s=2^t$, its edge count is $|V|s(s-1)/2+s^2|E_G|$. This geometric scaffold is not the independent-fibre blow-up $G[\overline K_s]$. The latter satisfies $\chi(G[\overline K_s])=\chi(G)$: lift a colouring by copying each vertex colour, and recover a colouring by taking one representative of each fibre. The clique blow-up does not in general preserve three-colourability. For any graph extension $G\subseteq G'$, the free vertex coordinates give $K_{G'}\cong K_G\oplus T_{\mathbb F}^{V(G')\setminus V(G)}$; slack coordinates must be recomputed, not merely zero-padded. These identities separate geometric growth from the complexity of decision.

## 3. Incidence compression and the extremal rank case

We first normalise the general CSP, in which clause arguments are allowed to repeat. The integer semantics of every clause is that the sum of its argument occurrences equals one.

**Proposition 3.0 (Input normalisation).** In polynomial time, an explicitly encoded Positive Exact-One instance is either rejected or transformed into a system $F_0$ of binary and ternary clauses on pairwise distinct variables, with a recorded forced assignment and a set $R$ of free variables absent from the remaining clauses. Its original satisfying assignments correspond bijectively to satisfying assignments of $F_0$ together with arbitrary assignments to $R$. In particular,

$$\#F_{\mathrm{original}}=2^{|R|}\#F_0.$$

*Proof.* Count occurrences, not merely distinct arguments. If two or more occurrences have value one, reject. If exactly one occurrence has value one, force all other arguments to zero and remove the satisfied clause. Remove occurrences forced to zero from the remaining clauses. If a free variable occurs at least twice in a clause, force it to zero, since its contribution if true would be at least two. Thus $E(x,x,y)$ forces $x=0,y=1$, and $E(x,x,x)$ is unsatisfiable. An empty residual clause is false; a unary residual clause forces its variable to one. Propagate these rules until no rule applies, rejecting inconsistent forced assignments. Remove duplicate clauses, which do not change the solution set. Each forcing fixes a previously free variable, so at most the initial number of variables many forcing rounds are needed; a round is polynomial in the explicit input length. The remaining unused free variables are exactly $R$, and the recorded assignments lift every residual witness. Every rule preserves precisely the assignments consistent with its forced values, proving the bijection. ∎

The rest of this section uses this normalised system, with $R$ removed. If it is empty, the answer and count are already determined. Let $A$ denote its incidence matrix over $\mathbb F_2$. Occupancy compression may further reduce a clause to unary arity; such clauses remain valid for the rank arguments below.

**Lemma 3.1 (Occupancy quotient).** A class $J$ of identical nonzero incidence columns can be replaced by one variable $u_J=\sum_{j\in J}x_j\in\{0,1\}$, preserving satisfiability. Every reduced witness lifts. The number of witnesses of the normalised system before compression is $\sum_{u\in\operatorname{Sol}(F')}\prod_J |J|^{u_J}$. To recover the original count, also restore the factor $2^{|R|}$ from Proposition 3.0.

*Proof.* Every clause containing one member contains all members of $J$, and at least one such clause enforces their sum to be at most one. Replacing the sum preserves all equations. If $u_J=1$, choose any one member of $J$; otherwise choose none. Distinct groups lift independently. ∎

**Theorem 3.2 (Sharp rank bound).** After occupancy compression, if $A$ has $n$ columns and rank $r$, then

$$\boxed{r\ge\lceil n/2\rceil,\qquad d=n-r\le\lfloor n/2\rfloor.}$$

*Proof.* Select $r$ independent original rows to form $B$. Its columns remain distinct and nonzero: agreement on the basis rows implies agreement on every row of $A$. At most $r$ columns have weight one. Thus, if $s$ is their number,

$$3r\ge\|B\|_0\ge s+2(n-s)\ge2n-r.$$

The result follows. ∎

If $Ax=\mathbf1$ is inconsistent, reject. Otherwise its solution space is affine of dimension $d$. Streaming through its candidates and testing the integer constraints is a total algorithm in $O^*(2^{\lfloor n/2\rfloor})$ time and polynomial space. This is an upper bound on one algorithm, not a lower bound on decision.

**Theorem 3.3 (Extremal classification).** If $n=2r>0$, any original row basis has, up to permutations, the form $[I_r\mid B]$, where $B$ is the vertex-edge incidence matrix of disjoint simple cycles. Every other row is either a duplicate of a basis row or the sum of the three basis rows of one triangle component. Every such instance is satisfiable, with a polynomial-time witness construction.

*Proof.* Equality in Theorem 3.2 forces $r$ distinct singleton columns, every other column to have weight two, and every row to have weight three. Each row therefore contains one singleton and two edge columns. Interpret each weight-two column as an undirected edge whose endpoints are its two distinct nonzero row indices. No loop can occur, since the column has two distinct support positions. Two parallel edges would correspond to identical incidence columns, which Lemma 3.1 has excluded. All $r$ singleton columns occur, one at each row; since every row has weight three, precisely two edge columns meet each row-vertex. Thus the resulting graph is simple and two-regular, hence a disjoint union of cycles of length at least three.

A nonzero XOR of basis rows indexed by $S$ has weight $|S|+|\delta(S)|$, where $\delta(S)$ is the cut in this cycle graph. Indeed the singleton coordinates record $S$, and an edge coordinate is nonzero exactly when one endpoint lies in $S$. A row of weight at most three therefore has $1\le |S|\le3$. If $|S|=1$, it is a basis row. If $|S|=2$, the cut cannot be empty (every component has at least three vertices); its size is even by two-regularity, so the resulting weight is at least four. If $|S|=3$, weight at most three requires an empty cut, and then $S$ must be exactly the vertex set of a triangle component. These are all possibilities. For an ordinary cycle choose all singleton variables to be one and all edge variables zero. For a triangle with the extra singleton clause, choose one edge and the singleton of its unmatched vertex. These assignments satisfy every row. Lift by Lemma 3.1. ∎

**Corollary 3.3a (Exact counting in the extremal class).** Let $\mathcal C$ be the set of ordinary cycle components of the basis graph in Theorem 3.3, and let $\mathcal D$ be its triangle components carrying the additional singleton clause. The number of satisfying assignments of the compressed system is

$$\begin{aligned}
Z&=\prod_{C\in\mathcal C}\operatorname{tr}(K^{|V(C)|})\,3^{|\mathcal D|},\\
K&=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
\end{aligned}$$

Thus the full extremal class has exact polynomial-time counting as well as polynomial-time decision and witness construction.

*Proof.* A component of the basis graph has one singleton variable $s_i$ for each vertex and one variable $e_i$ for each edge. The vertex clause is $s_i+e_{i-1}+e_i=1$ with cyclic indices. Selected edges form a matching, and the singleton variables are determined uniquely: a singleton is true precisely when the vertex is unmatched. Conversely every matching determines a satisfying assignment of the basis clauses. A cyclic sequence of selected-edge bits therefore has no adjacent ones. The transition matrix $K$ counts exactly these sequences, so its trace power is the Lucas number of the cycle length. In a triangle carrying the additional clause $s_1+s_2+s_3=1$, exactly one vertex must be unmatched. There are exactly three such matchings, each selecting one edge. Duplicated clauses add no restriction. Components have disjoint variables and all dependent clauses lie within one component, so their counts multiply. The transfer products and component multiplication require only linearly many integer operations on numbers of polynomial bit length. ∎

**Corollary 3.3b (Triviality of occupancy compression at rank equality).** Let $F_0$ be the normalised system from Proposition 3.0, and let $n=2r>0$ hold after occupancy compression. Every incidence class of $F_0$ has size one. Consequently, with $Z$ as in Corollary 3.3a, the original count is

$$\boxed{\#F_{\mathrm{original}}=2^{|R|}Z.}$$

*Proof.* By Theorem 3.2 at equality, every row of a basis consisting of original compressed rows has weight three. Every compressed column is nonzero on this row basis, since otherwise it is zero on all rows. For any compressed variable $x$, choose a basis row containing it. The corresponding clause of $F_0$ contains all members of the three incidence classes represented in that row. These classes are disjoint and nonempty. The clause has at most three distinct variables, so each of the three classes has size one. This applies to every compressed variable. Thus occupancy compression is trivial on $F_0$ in the equality case, and its model count is exactly $Z$. Proposition 3.0 restores the independent free variables $R$; the forced values contribute no additional factor. If normalisation instead leaves the empty system, its count is already $2^{|R|}$. ∎

Define the surplus $\Delta=2r-n$. In a basis matrix let $a$ be the total deficit from row weight three, $b$ the total excess above weight two of nonsingleton columns, and $c=r-s$. Double counting gives $2\Delta=a+b+c$. If distinct original rows are independent, at most $2\Delta$ variables have degree at least three. Branching on those variables leaves occurrence-at-most-two systems, decidable by matching, and gives $O^*(2^{2\Delta})$ work. This conditional parameter bound is not asserted for dependent original rows.

**Proposition 3.4 (Occurrence-two matching reduction).** A positive Exact-One system with distinct variables in each clause, in which every variable occurs at most twice, has a polynomial-time decision and witness-construction algorithm.

*Proof.* Discard unused variables and reject an empty clause. Make a vertex for each clause. A variable occurring in two distinct clauses becomes an edge between their vertices; a variable occurring once becomes an edge from its clause vertex to a private dummy vertex. Keep the variable labels, including on parallel edges. Join every pair of dummy vertices by an edge. If the total vertex count is odd, add one additional dummy vertex to this clique.

A satisfying assignment selects pairwise vertex-disjoint variable edges covering every clause vertex exactly once. After selecting those edges, all remaining vertices are dummies. Their number is even because the total vertex count is even and the selected edges remove vertices in pairs. They therefore admit a perfect matching within the dummy clique, including the empty matching if none remain.

Conversely, a perfect matching of the constructed graph covers each clause vertex by exactly one labelled variable edge. Set those variables to one and the others to zero; every clause then has exactly one true variable. The extra dummy edges do not correspond to variables. The graph has polynomial size, and ordinary perfect matching [Edm65] supplies both decision and a witness in polynomial time. This also covers reduced unary and binary clauses. ∎

**Proposition 3.5 (Component-parity matching quotient).** Consider a positive Exact-One network in which every variable occurs either twice or three times, with distinct clauses at each occurrence. Variables with a single occurrence are explicitly excluded from this proposition; systems of maximum occurrence two, including single occurrences, are covered by Proposition 3.4. Let $M$ be the graph of occurrence-two variables on the clause vertices, and let $S_1,\ldots,S_b$ be the three-element clause sets of the remaining variables. For each connected component $C$ of $M$, define $P_{Cj}=|C\cap S_j|\bmod 2$ and $c_C=|C|\bmod 2$. If $Pt=c$ is consistent over $\mathbb F_2$, write $d_B=b-\operatorname{rank}P$. The instance is decidable, with witness construction, in $O^*(2^{d_B})$ time and polynomial working space; an inconsistent system is rejected in polynomial time.

*Proof.* Fix the occurrence-three variables to a vector $t$. If two selected sets $S_j$ intersect, two variables would be true in the same clause, so reject this choice. Otherwise delete their union $U(t)=\bigcup_{j:t_j=1}S_j$ from $M$. The remaining clauses must be covered exactly once by occurrence-two variables, which is equivalent to a perfect matching of $M-U(t)$. A perfect matching requires each original component to have an even number of remaining vertices. Hence $|C|-\sum_j |C\cap S_j|t_j$ must be even, giving precisely $Pt=c$. Gaussian elimination yields $2^{d_B}$ candidates if consistent. For each candidate, disjointness and perfect matching are jointly necessary and sufficient. Streaming through the candidates and retaining one matching at a time gives the stated bounds. The component-parity matrix is not generally the full clause-incidence matrix. ∎

**Corollary 3.5a (Linear raw nullity with a one-bit occupancy quotient).** For $r\ge3$, consider the connected cyclic family

$$E(a_i,b_i,c_{i+j}),\qquad i\in\mathbb Z_r,\quad j=0,1,2.$$

Its $3r$ variables give binary parity nullity at least $r$, but the original exact witness count is $1+2^r$, and a witness and the count are constructible in polynomial bit work.

*Proof.* The incidence columns for $a_i,b_i$ are identical. Thus the matrix has rank at most $2r$. Apply Lemma 3.1 with the occupancy variable $u_i=a_i+b_i\in\{0,1\}$. The reduced equations are $u_i+c_{i+j}=1$ over the integers. Subtract the equations with $j=0,1$ to obtain $c_i=c_{i+1}$. Hence all $c_i=t$ and all $u_i=1-t$ for one binary bit $t$. If $t=1$, all pairs are zero and there is exactly one lift; if $t=0$, one of the two variables of each pair is one independently, giving exactly $2^r$ lifts. Reading the explicit system and writing one witness uses $O(r)$ indexed operations, and $1+2^r$ has $O(r)$ bits and can be written directly. The parity dimension is therefore not a lower bound for either exact counting or construction. ∎

The same historical component-parity calculation of Proposition 3.5 was applied to cubic incidence networks with no ordinary edges and equal numbers of variables and clauses. The recorded finite results are reproduced below as historical verification data, not a proof of a uniform bound. Each row represents ten random and ten planted systems; all forty random parity systems were consistent. The local parameter $d_B$ was at most two on these generated inputs.

| Variables and clauses | Random SAT / trials | Planted SAT / trials | Maximum consistent $d_B$ | Maximum tested random / planted candidates |
|---:|---:|---:|---:|---:|
| 99 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |
| 198 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |
| 501 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |
| 999 | 0 / 10 | 10 / 10 | 2 | 4 / 2 |

The reported algorithm also agreed with exhaustive decision on 300 small mixed networks. These are outputs of the exact mathematical algorithm on the stated historical generated systems, not independent large-instance benchmarks. The tested small $d_B$ explains why that particular evaluator used at most four candidates, not why a general input would have a small $d_B$. The mathematical contribution is the exact criterion and its polynomial matching subproblem.


## 4. Recursive composition, RGB symmetry and interpolation

A hyperedge is an exact relation on a finite boundary; its representation may contain other hyperedges. For subsystems with disjoint internal variables and shared variables $Y$, their exact contraction is

$$H_{A\cup B}(x,z)=\bigvee_y H_A(x,y)H_B(y,z).\qquad\text{(4.1)}$$

For counts of internal completions, the corresponding operation is $\sum_y C_A(x,y)C_B(y,z)$. Independence conditional on the interface proves both laws. A variable is eliminated only when no external constraint still uses it. Induction over a finite expression DAG proves correctness for arbitrary finite arity and depth. The increasing union of all retained finite stages need not be enumerated: any finite derivation uses objects from some finite stage. The induction proves semantic closure, not a uniform cost bound.

In particular $EQ_3(x,y,z)=(1\oplus x\oplus y)(1\oplus y\oplus z)$, mask $\mathtt{81}$, and the identity

$$EQ_3=\exists a,b\,[E(x,a,b)E(y,a,b)E(z,a,b)].$$

 This expresses shared-variable branching but does not reduce every network to matching. Pure matching boundary signatures have a fixed parity of the number of occupied ports; $EQ_3$ allows both parities.

### 4.1. RGB interfaces

Represent a vertex colour by one of the Boolean triples $100,010,001$. The full cube $\mathbb F_2^3$ is XOR-closed, whereas these three one-hot states are not. Colour equality partitions quotient global permutations by $S_3$. For $s\ge1$, Burnside's lemma yields

$$K(s)=\frac{3^s+3}{6};\qquad K(0)=1.$$

The identity permutation fixes $3^s$ assignments, the three transpositions fix one each, and the two three-cycles fix none. On a shared boundary using $k$ distinct colours, two compatible partitions admit $(3-k)!$ relative permutations once representatives are fixed. Testing these permutations and restricting the joined partition to the new live boundary yields an exact RGB contraction. A clique interface forces distinct colours and can be aligned without enumerating its absolute colouring. The symmetry saves a constant factor globally, not a change from exponential to polynomial growth.

A cone over $H$ has a universal vertex whose colour can be fixed. Its neighbours then have two available colours; each edge of $H$ is an XOR disequality. Thus cone colourability is equivalent to bipartiteness, although the encoding has rank $|V|+3|E_G|$ and nullity $2|V|$. More generally a supplied dominating set $D$ gives a branch algorithm over its valid colour orbits; every remaining vertex has at most two permissible colours, so the remaining constraints are 2-SAT. Work is $O^*(K(|D|))$. A dominating triangle has only one valid colour orbit, giving polynomial time.

### 4.2. Exponential interfaces with linear decision

**Theorem 4.1 (Expander separation).** Let $G$ belong to a family of bipartite four-regular vertex expanders with expansion at least $\eta>0$. Here vertex expansion means $|N_G(U)\setminus U|\ge\eta|U|$ for every vertex subset $U$ with $0<|U|\le |V|/2$, where $N_G(U)$ is the set of vertices adjacent to at least one vertex in $U$. Every full edge-based branch decomposition has a realised RGB interface with at least

$$\frac14 2^{\eta |V|/(15(1+\eta))}$$

colour partitions. Nevertheless, a complete proper colouring witness can be constructed in $O(|V|+|E_G|)$ graph operations. Decision on the promised family is always affirmative.

*Proof.* For any split of the edges, let $S$ be its middle set. For each independent subset $I\subseteq S$, colour $I$ with colour three and the remaining two bipartition classes with colours one and two. Every such assignment extends globally. At most four choices of $I$ give the same partition of $S$, since the third colour class is empty or one of at most three blocks. A greedy independent set in the induced graph on $S$ has at least $|S|/5$ vertices. All of its subsets are independent. Hence the number of realised partitions is at least $2^{|S|/5}/4$.

Write $v=|V|$. A subcubic decomposition tree with at least three leaves has an edge that splits its leaves into two parts each containing at least one third of the leaves. To see this, choose a vertex whose removal leaves no component with more than half of the leaves (a leaf-weighted centroid). One of its at most three incident components contains at least one third of the leaves, and the edge to that component gives the split.

Partition the original edges accordingly into $E_1,E_2$, and the vertices into $U,W,S$ according as they touch only $E_1$, only $E_2$, or both. Since the graph is four-regular, $|E_G|=2v$. For $i=1,2$,

$$|E_i|\ge\frac{|E_G|}{3}=\frac{2v}{3}.$$

Each edge of $E_1$ has both endpoints in $U\cup S$, and each vertex there is incident to at most four edges. Counting incidences yields

$$4(|U|+|S|)\ge2|E_1|\ge\frac{4v}{3},\qquad |U|+|S|\ge\frac v3.$$

The same argument for $E_2$ gives $|W|+|S|\ge v/3$. No edge joins $U$ to $W$. If either $U$ or $W$ is empty, the corresponding incidence inequality immediately gives $|S|\ge v/3$. Otherwise, let $X$ be the smaller of $U,W$. Then $0<|X|\le v/2$, and all its outside neighbours lie in $S$. By the definition of expansion,

$$|S|\ge\eta|X|\ge\eta(v/3-|S|).$$

In either case $|S|\ge\eta v/[3(1+\eta)]$. Substitution into the previously established bound $2^{|S|/5}/4$ gives the asserted number of partitions. A breadth-first bipartite colouring gives a complete witness without writing any such interface table. The lower bound counts globally extendible partitions, not merely partial assignments that a later feasibility test could discard.

*Existence of the graph families.* Marcus, Spielman and Srivastava [MSS15] prove the existence of infinite families of bipartite Ramanujan graphs of every degree $d\ge3$ by iterated two-lifts, starting with the complete bipartite graph $K_{d,d}$. Taking $d=4$ gives simple bipartite four-regular graphs of unbounded order with second-largest adjacency eigenvalue $\lambda_2\le2\sqrt3$. To see explicitly that these are vertex expanders, let $v=|V|$, let $A_G$ be the adjacency matrix and put $z=\mathbf1_U-(|U|/v)\mathbf1$. Then $z\perp\mathbf1$ and the Laplacian bound gives

$$|\delta_G(U)|=z^{\mathsf T}(4I-A_G)z\ge(4-\lambda_2)|U|(1-|U|/v).$$

Each outside neighbour accounts for at most four crossing edges. For $|U|\le v/2$, the claimed expansion thus holds with the uniform constant $\eta=(4-2\sqrt3)/8>0$. The negative eigenvalue $-4$ of a bipartite regular graph causes no problem for this Laplacian inequality, which uses the second-largest eigenvalue rather than the second-largest absolute value. ∎

The conclusion is restricted to evaluators that materialise all realised signatures of a full edge-based decomposition. It is not a decision lower bound. For explicit RGB tables a safe upper bound for a binary merge is polynomial overhead times the product of the two child table sizes (with at most six alignments per pair). Counting only output signatures without bounding merge work is not sufficient. In particular logarithmic live boundaries suffice for polynomial work, but are not necessary for polynomial decision.

### 4.3. Exact interpolation

The unique multilinear extension of the Exact-One byte over the rationals is

$$\widetilde E(a,b,c)=a+b+c-2(ab+ac+bc)+3abc.$$

For a Boolean relation $F$, the corresponding extension is

$$\widetilde F(p)=\sum_{x\in\{0,1\}^n}F(x)\prod_i p_i^{x_i}(1-p_i)^{1-x_i},\qquad \widetilde F(\tfrac12,\ldots,\tfrac12)=2^{-n}\#F.$$

The global value is not in general obtained by multiplying independently interpolated clauses: shared coordinates create correlations. Conditional interpolation over the interface restores the exact contraction. This is a scalar observation of an exponential domain, not an efficient computation of that scalar by definition. Exact rational tensor trains supplied with polynomial ranks and bit lengths admit polynomial-time summation by multiplying the summed local cores; constructing such trains uniformly for all Exact-One instances would in particular give exact model counting, a stronger requirement than decision [CH96].

For RGB chains the transfer matrix $A=J-I$ has eigenvalues $2,-1,-1$, hence

$$A^\ell=\frac{2^\ell}{3}J+(-1)^\ell(I-J/3).$$

A repeated segment of length $2^t$ admits a compact description via $t$ matrix squarings. Boolean existence transfer uses constant-sized Boolean matrices; explicitly writing the integer count may require exponentially many bits in $t$. This distinction is the exact counterpart of the RGB/4K interpolation analogy: the local generating rule can be fixed while the represented space grows exponentially. Neither numerical upscaling nor general tensor approximation implies an exact SAT decision procedure.


### 4.4. Evolutionary hypergraphs, conservative growth and finite semantic derivations

The geometric blow-up and the evolving computational representation are different mathematical objects. The former is a lexicographic graph product; the latter is a typed, finite description of relations and verified transformations. For a finite stage write

$$\mathfrak G_t=(V_t,E_t,\mathcal H_t,\mathcal L_t;\iota_t).$$

Here $V_t$ contains variables, derived features and references; $E_t$ contains binary dependencies; $\mathcal H_t$ contains exact relations with specified scopes; $\mathcal L_t$ contains executable, semantically verified constructors; and $\iota_t$ records the original geometric scaffold where applicable. A hyperedge may have other hyperedges as arguments, provided that its finite dependencies have a well-founded semantics. Each concrete object has finite arity; there is no predetermined arity cap on the grammar.

**Theorem 4.2 (Recursive geometric growth).** If $G^{(0)}=G$ and $G^{(t+1)}=G^{(t)}[K_2]$, put $d=2^t$. Then

$$G^{(t)}\cong G[K_d],\quad |V(G^{(t)})|=d|V|,\quad |E(G^{(t)})|=|V|\binom d2+d^2|E_G|.$$

Moreover $\operatorname{tw}(G[K_d])=d(\operatorname{tw}(G)+1)-1$, and the analogous identity holds for pathwidth.

*Proof.* Lexicographic products with complete graphs multiply the clone number. Edges occur either within a clone clique or as the complete bipartite graph between clone cliques of adjacent original vertices. For the upper width bound replace each vertex in every bag of a decomposition of $G$ by its $d$ clones. For the lower bound in any decomposition of $G[K_d]$, the subtrees of bags containing the clones of a fixed vertex have a nonempty connected intersection by the clique property and the Helly property of subtrees of a tree. For adjacent vertices the $2d$ clones form a clique, so the two intersections meet. Replace a bag by the original vertices for which it contains every clone. These bags form a decomposition of $G$, and each new bag has at most $\lfloor |B|/d\rfloor$ elements. The argument applies also to path decompositions. A succinct description $(G,t)$ can denote the blow-up without writing its vertices or edges. It does not by itself compute arbitrary functions of that graph. ∎

For an extension $G\subseteq G'$ the tangent coordinates give $K_{G'}\cong K_G\oplus T_{\mathbb F}^{V(G')\setminus V(G)}$. Extend the old free vertex blocks by zero and recompute all slack coordinates, including those of new edges. Thus the homogeneous kernel grows by $2|V(G')\setminus V(G)|$ dimensions. This is not a claim that arbitrary zero-padding of an old full assignment satisfies new constraints.

**Theorem 4.3 (Conservative semantic evolution).** Suppose $R\subseteq X$ is a relation and $f:X\to Y$ is a total defined feature map. Then

$$R'=\{(x,f(x)):x\in R\},\qquad \pi_X R'=R.$$

If $R=\Join_i R_i$ and $J$ is a subset of the scopes of selected factors indexed by $I$, then

$$R\Join \pi_J\Bigl(\Join_{i\in I}R_i\Bigr)=R.$$

*Proof.* The first projection simply forgets the added feature. In the second equality every global witness satisfies the selected factors and hence their projected consequence. Joining a necessary condition cannot introduce witnesses and does not remove any original witness. ∎

Maintain the verified repertoire by $\mathfrak G_{t+1}=\mathfrak G_t\cup\Delta\mathfrak G_t$, where union is componentwise retention of immutable verified objects or their equivalent versions. Speculative objects may be discarded; conservative growth concerns the verified repertoire. The union $\mathfrak G_\infty=\bigcup_{t\ge0}\mathfrak G_t$ is an abstract semantic universe. Every finite derivation uses a finite list of objects; the maximum of their first-appearance stages contains the entire derivation. Induction on the finite dependency DAG proves the semantics of every sound composition. Neither proof requires enumerating the infinite union.

**Corollary 4.4 (Universal finite symbolic construction).** A nonempty Exact-One clause list on $n$ occurring variables and $m$ clauses has a decision expression with at most $2m+n-1$ nodes: $m$ predicate leaves, $m-1$ binary conjunctions and $n$ existential quantifiers. Its negation is the corresponding symbolic UNSAT decision expression. With binary indices, writing the expressions uses $O((m+n)\log(m+n+2))$ bits besides the original clause descriptions. Constructing them is polynomial in explicit input length.

A semantic proof of this statement follows from the preceding induction: the quantified expression denotes one if and only if a witness exists. Evaluating a symbolic quantifier may still require work. A nullary object *denoting* a decision is not identical to the already computed bit.

**Proposition 4.5 (Boundary-preserving extension).** Let $R\subseteq X\times Y$ and $S\subseteq Y\times Z$. The projection onto $X\times Y$ of their join is $\{(x,y)\in R:y\in\pi_Y S\}$. Therefore the attachment preserves every possible external relation on $Y$ exactly when $\pi_Y S=Y$. Necessity follows by choosing an outside context supported at a missing $y$; sufficiency is immediate. If a section $s:Y\to Z$ of $S$ can be computed effectively, every original witness extends by evaluating $s$ at its retained boundary value. This separates mere totality of a projection from the constructive cost of lifting.

### 4.5. SAT and UNSAT tables: exact duality on assignment and system levels

For a fixed clause universe $C_1,\ldots,C_m$ on $n$ Boolean variables, let $M_{x,j}=C_j(x)$ be the assignment–clause incidence table. A selection vector $s\in\mathbb F_2^m$ specifies an entire system, with predicate

$$F_s(x)=\prod_{j=1}^m\bigl(1\oplus s_j(1\oplus C_j(x))\bigr).$$

Thus the system-level SAT and UNSAT tables are exactly

$$D_n(s)=\bigvee_{x\in\mathbb F_2^n}F_s(x),\qquad U_n(s)=1\oplus D_n(s).$$

These tables have $2^m$ entries, not $2^n$; they must not be confused with the assignment table of one system. The first expression describes every selected system simultaneously. It is not a promise that the explicit system table can be printed in polynomial time.

For a concrete assignment let $V(x)=\{j:C_j(x)=0\}$. Pair the subsets of $V(x)$ not containing its least element with the subsets obtained by inserting that element. If $V(x)\ne\varnothing$, their integer signed contributions cancel in pairs. If it is empty, the single empty subset contributes one. Consequently

$$\sum_{J\subseteq V(x)}(-1)^{|J|}=\mathbf1[F(x)=1].$$

Summing over assignments gives the exact inclusion–exclusion identity for the number of models. This argument eliminates whole cancelling pairs symbolically when their pairing is effectively available; the identity alone does not evaluate the outer assignment sum. A count modulo a fixed prime can vanish on a satisfiable system, whereas this integer identity retains nonnegative witness semantics.

For any direction $u\in\mathbb F_2^n$, write $\tau_u f(x)=f(x+u)$ and define

$$\mathcal E_u f=f\lor\tau_u f=f+\tau_u f+f\tau_u f,\qquad \mathcal A_u f=f\tau_u f.$$

Because translations commute and have order two, the operators $\mathcal E_u$ commute and are idempotent, as do the $\mathcal A_u$. If $U$ is spanned by independent $u_1,\ldots,u_r$, induction on the disjoint two-coset expansion proves

$$\mathcal E_U f(x)=\bigvee_{u\in U}f(x+u),\quad \mathcal A_U f(x)=\bigwedge_{u\in U}f(x+u),\quad 1+\mathcal E_U f=\mathcal A_U(1+f).$$

For $U=\mathbb F_2^n$, the existential projection is the constant SAT bit and the universal projection of the complement is the UNSAT bit. At class level $(P=NP)\oplus(P\ne NP)=1$ expresses the exclusive logical alternative; it does not select one side.

**Proposition 4.6 (Involutive tensor cancellation).** The Boolean truth-vector-to-ANF transform is $M_n=M^{\otimes n}$ where $M=\begin{pmatrix}1&0\\1&1\end{pmatrix}$ over $\mathbb F_2$. By the Kronecker mixed-product law,

$$M_n^2=(M^2)^{\otimes n}=I_{2^n}.$$

The coefficients are $c_I=\bigoplus_{J\subseteq I}f(1_J)$. Two adjacent inverse transforms therefore cancel at the symbolic level without constructing the $2^n\times2^n$ matrix. If an operator $K$ intervenes, $M_n K M_n$ is conjugation, not necessarily the identity. Explicitly transforming an arbitrary truth vector still has exponential input and output lengths. This is the precise algebraic meaning of cancellation of exponentially dimensioned transformations.

**Proposition 4.7 (Additive SAT/UNSAT evolution in characteristic three).** In a ternary Exact-One instance, integer sum one on three Boolean entries is equivalent to sum one modulo three. Let $a_1,\ldots,a_n$ be its incidence columns over $\mathbb F_3$, $R_0=\{0\}$ and $R_i=\sum_{j\le i}\{0,a_j\}$, in the fixed ambient space $V$. Put $U_i=V\setminus R_i$. Then

$$R_{i+1}=R_i\cup(R_i+a_{i+1}),\qquad U_{i+1}=U_i\cap(U_i+a_{i+1}).$$

The proof is translation invariance of complementation and De Morgan's law. At completion $b\in R_n$ means SAT and $b\in U_n$ means UNSAT. If a collection of columns has subset sums filling a subspace $L$, quotienting by $L$ preserves feasibility for the remaining target. A witness lifts when a representation of each required element of $L$ by that collection can be found. Two equal or opposite nonzero columns already fill their ternary line, with a constant-size local lift. This is a separate characteristic-three compensation mechanism; it does not allow derived columns to be added as independent choices without accounting for their dependencies.

### 4.6. A connected family: exponential global features and quadratic-bit exact evaluation

For $r\ge1$, let $F_r$ have clauses $E(a_i,b_i,c_i)$ for $1\le i\le r$ and $E(c_i,c_{i+1},d_i)$ for $1\le i<r$, on $4r-1$ distinct variables. Its parity space has dimension $2r$: the free coordinates are $a_i,c_i$, with $b_i=1+a_i+c_i$ and $d_i=1+c_i+c_{i+1}$. The residual products are $a_ic_i$ and $c_ic_{i+1}$.

**Theorem 4.8 (Global-feature versus recursive-work separation).** The minimum dimension of a global linear feature space whose fibres linearise all these products is $r$. A greedy algorithm selecting the entire independent factor plane of each local product before the connector products selects $r$ planes of total dimension $2r$. Nevertheless the exact count takes $O(r)$ integer operations and $O(r^2)$ elementary bit operations, and a witness takes linear output work.

*Proof.* Let $\alpha_i,\gamma_i$ be the coordinate forms of $a_i,c_i$. For a feature span $W$, on the tangent space $W^\perp$ the product $a_ic_i$ is affine if and only if its two restricted forms are dependent. Equivalently $W$ intersects $\langle\alpha_i,\gamma_i\rangle$ nontrivially. These $r$ local planes are independent, so selecting one nonzero vector per intersection proves $\dim W\ge r$. The span of all $\gamma_i$ meets the local and connector planes, attaining equality. The stated greedy process takes the whole direct sum before seeing any connector, of dimension $2r$.

For exact counting, let $A_i,B_i$ count completions of the first $i$ blocks conditional on $c_i=0,1$. The initial counts are $(2,1)$. Local blocks have two completions at zero and one at one; a connector forbids precisely $(1,1)$. Hence

$$\binom{A_{i+1}}{B_{i+1}}=\begin{pmatrix}2&2\\1&0\end{pmatrix}\binom{A_i}{B_i},\qquad Z_r=A_r+B_r.$$

In particular $Z_1=3,Z_2=8$ and $Z_r=2Z_{r-1}+2Z_{r-2}$ for $r\ge3$. At step $i$ the counts have $O(i)$ bits; addition and doubling cost $O(i)$ bit operations. Summation gives $O(r^2)$ time and $O(r)$ auxiliary bits apart from the input. The explicit witness is $c_i=0,a_i=1,b_i=0,d_i=1$. Enumerating every global feature fibre would cost at least $2^r$ visits, whereas the two-state recurrence evaluates all contributions collectively. ∎

This is a concrete quantitative compensation: the problem is connected, its globally linearising feature dimension grows linearly, and neither the answer magnitude nor that dimension determines the work of the recursive computation.

### 4.7. The complete system space, its extremal SAT frontier and the complementary UNSAT table

The system table must not be restricted to a collection of benchmark instances. The local byte, the table of assignments of a single formula and the table of *all formulas* on a fixed set of variables are three distinct levels of the same construction. We now make the last level explicit. Throughout this subsection clauses have three distinct arguments and are identified up to permutation; repeated clauses do not change the relation. This is a fixed finite universe for each $n$, not a restriction on the unbounded language.

Let $X=[n]$, $\mathcal T_n=\binom X3$, and $M=\binom n3$. For $A\subseteq X$ let $\chi_A$ denote the assignment that is one exactly on $A$ and put

$$\mathcal C(A)=\{T\in\mathcal T_n:|T\cap A|=1\}.$$

A system is a subset $J\subseteq\mathcal T_n$ (equivalently an $M$-bit selection vector). Its witness relation is exactly

$$\mathcal W(J)=\{A\subseteq X:J\subseteq\mathcal C(A)\}.$$

**Theorem 4.9 (Complete SAT/UNSAT system tables).** For every $n$ and every clause selection $J$,

$$D_n(J)=\bigvee_{A\subseteq X}[J\subseteq\mathcal C(A)],\qquad U_n(J)=\prod_{A\subseteq X}[J\not\subseteq\mathcal C(A)],\qquad Z_n(J)=\sum_{A\subseteq X}[J\subseteq\mathcal C(A)].$$

Thus the SAT table is a down-set in the Boolean lattice $2^{\mathcal T_n}$ and the UNSAT table is its complementary up-set. In particular $D_n(J)=[Z_n(J)>0]$ and $U_n(J)=1-D_n(J)$. The complete assignment–system incidence table has exactly

$$I_n=\sum_{a=0}^n\binom na 2^{a\binom{n-a}{2}}$$

entries equal to one, and $2^{n+M}-I_n$ entries equal to zero. For systems with exactly $j$ distinct clauses, the corresponding number of entries equal to one is

$$I_{n,j}=\sum_{a=0}^n\binom na\binom{a\binom{n-a}{2}}j.$$

*Proof.* Every row indexed by $A$ accepts precisely the subsets of $\mathcal C(A)$. There are $a\binom{n-a}{2}$ allowed clauses when $|A|=a$: choose the unique true variable and an unordered pair of false variables. This gives both incidence counts. Existential projection gives $D_n$, universal projection of the complement gives $U_n$, and ordinary addition gives the exact number of witnesses. Downward closure is immediate from containment. The incidence count counts witness–system pairs, **not** distinct satisfiable systems; different assignments can witness the same system. ∎

The integer $I_n$ is itself evaluable in polynomial bit work as a function of $n$, despite indexing exponentially many assignments and $2^{\binom n3}$ distinct systems. More precisely $M=O(n^3)$ and $I_n\le 2^{n+M}$, so it has at most $n+M+1$ bits. Build the binomial row by exact Pascal addition, or its successive integer recurrence, and add each shifted coefficient $\binom na$ at shift $a\binom{n-a}{2}$. Dense elementary binary arithmetic gives the conservative bound $O(n^4+n^2\log^2(n+2))$ bit operations and $O(n^3)$ working bits for the total. Computing $I_n$ does not determine $D_n(J)$ for an arbitrary queried system. This is a full-table scalar compensation rather than a complexity assertion about arbitrary table entries.

**Theorem 4.10 (Exact maximal satisfiable system frontier).** For $n\ge4$, the inclusion-maximal satisfiable systems in $\mathcal T_n$ are precisely the sets $\mathcal C(A)$ with

$$1\le |A|\le n-3.$$

Each such system has exactly one satisfying assignment, namely $\chi_A$. Consequently the exact number of maximal satisfiable systems is

$$M_{\mathrm{SAT}}(n)=\sum_{a=1}^{n-3}\binom na=2^n-2-n-\binom n2.$$

Every satisfiable system is contained in at least one such maximal system. In deselection coordinates $y_T=1-[T\in J]$, an exact monotone DNF for $D_n$ has minimum term count $M_{\mathrm{SAT}}(n)$. This exponential number of terms is not a necessary cost of recognising or constructing a witness of a *maximal* satisfiable system.

*Proof.* Suppose first that $A\ne\varnothing$ and its complement $Z$ has at least three elements. Let $b$ satisfy all clauses of $\mathcal C(A)$. Fix any $a\in A$. For every distinct $z,z'\in Z$ we have the integer equation $b_a+b_z+b_{z'}=1$. Comparing pairs with a common element gives equality of all $b_z$. The common Boolean value cannot be one, since a pair would already sum to two. Hence all $b_z=0$ and all $b_a=1$. This proves uniqueness. Adding any clause outside $\mathcal C(A)$ excludes this unique witness; therefore $\mathcal C(A)$ is maximal. Distinct such $A$ give distinct systems.

If $|Z|=2$, every allowed triple contains both elements of $Z$. Setting one of them to one and all remaining variables to zero produces another assignment $B$ whose allowed-clause set contains $\mathcal C(A)$. It is a maximal system by the first part, and the inclusion is strict for $n\ge4$ (the original $\chi_A$ is not its unique witness). If $A=\varnothing$ or $|Z|\le1$, the clause set is empty and is contained in a singleton-support maximal system. Every satisfiable $J$ is contained in $\mathcal C(A)$ for some $A$, which proves the classification and the count.

The monotone DNF is the disjunction, over the maximal systems $\mathcal C(A)$, of the conjunction $\bigwedge_{T\notin\mathcal C(A)}y_T$. Each conjunction is a principal up-set in deselection coordinates. The minimal true points of a monotone Boolean function must each be covered by a distinct monotone DNF term: if a term covers a minimal true point, its own least point is true, so the two points coincide. Here those minimal points are the complements of the maximal systems just classified. This proves both the upper and lower term bounds. ∎

**Corollary 4.10a (Constructive maximal-frontier recognition).** A nonempty explicit system $J\subseteq\mathcal T_n$ is tested for membership in this frontier, and its unique witness is recovered if it belongs, using $O(n+m)$ indexed operations after duplicate removal, or a conservative $O((n+m)\log(n+2))$ elementary bit bound including index handling and sorting costs under radix sorting on bounded indices. Here $m=|J|$.

*Proof.* Take a triple $T_0\in J$. In a frontier witness precisely one $a\in T_0$ is true. Try the three choices. For each, the union of the other endpoints of the clauses containing $a$ is a candidate $Z$; for a genuine frontier system it is exactly the entire complement of the true set, because $|Z|\ge3$ and every pair in $Z$ appears with $a$. Set $A=X\setminus Z$. Check $a\in A$, $1\le |A|\le n-3$, that every supplied clause meets $A$ exactly once, and that $m=|A|\binom{|Z|}{2}$. Containment together with equal cardinality gives equality of clause sets. The three scans are linear in the explicit occurrence list; the final cardinality comparison uses $O(\log n)$-bit integers. A successful candidate supplies the witness, and if the system is maximal the correct candidate necessarily succeeds. ∎

The minimal UNSAT systems are exactly the minimal hitting sets of the complements $\mathcal T_n\setminus\mathcal C(A)$ over these frontier assignments $A$. Indeed $J$ is UNSAT iff it contains some clause outside every maximal SAT system. The associated hitting-set representation is a duality statement; neither listing the frontier nor listing its dual is required for a query. An exact expression for the number of SAT systems is obtained by inclusion–exclusion over the frontier $\mathcal M$: $\sum_{\varnothing\ne B\subseteq\mathcal M}(-1)^{|B|+1}2^{|\cap_{C\in B}C|}$, and the number of UNSAT systems is its complement in $2^M$. This formula is not advertised as an efficient evaluation of that count.

**Complete four-variable system table.** On $X=\{a,b,c,d\}$ there are four distinct ternary clauses. By permutation symmetry the witness count depends only on the number $j$ of selected clauses. The full sixteen-system table, grouped into its five symmetry classes without loss of any entry, is:

| Selected clauses $j$ | Number of systems | Witnesses per system | SAT bit | UNSAT bit | Witness–system pairs |
|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 16 | 1 | 0 | 16 |
| 1 | 4 | 6 | 1 | 0 | 24 |
| 2 | 6 | 3 | 1 | 0 | 18 |
| 3 | 4 | 1 | 1 | 0 | 4 |
| 4 | 1 | 0 | 0 | 1 | 0 |

For one clause there are three local witnesses and one free bit. Two distinct clauses share two variables; choosing either shared variable true forces the other variables zero, and choosing both shared variables false forces the two remaining variables true. Three clauses form the maximal singleton-support system, so have one witness by Theorem 4.10. All four clauses are inconsistent since their integer sum gives $3(a+b+c+d)=4$. The incidence count is $62$; $15$ of the $16$ systems are SAT. This supplies a complete finite control for the complement and incidence identities, derived symbolically rather than sampled.

For each finite stage, the two class-independent system tables satisfy $D_n\oplus U_n=1$ pointwise. At the language level SAT is NP-complete and its complement coNP-complete. Their exact symbolic coverage at every finite $n$ is compatible with both logical alternatives of P versus NP. A fixed finite stage or a table with all $2^M$ entries is not a uniform polynomial-time decision algorithm on the original encoded input.

**Theorem 4.10b (Exact fixed-order aggregate moments of the complete system table).** Define $Z_n(J)=|\mathcal W(J)|$ as in Theorem 4.9 and, for an integer $q\ge1$, let

$$\mathcal M_q(n)=\sum_{J\subseteq\mathcal T_n} Z_n(J)^q.$$

For every fixed $q$ the integer $\mathcal M_q(n)$ can be computed exactly in a number of elementary bit operations polynomial in $n$, without listing either the $2^M$ systems or the $2^{qn}$ ordered witness tuples. For $q=2$ the explicit formula is

$$\mathcal M_2(n)=\sum_{c_{00}+c_{01}+c_{10}+c_{11}=n}\binom{n}{c_{00},c_{01},c_{10},c_{11}}\,2^{c_{11}\binom{c_{00}}2+c_{10}c_{01}c_{00}}.$$

*Proof.* Interchange the finite sums over systems and ordered assignments:

$$\mathcal M_q(n)=\sum_{A_1,\ldots,A_q\subseteq X}2^{|\cap_{i=1}^q\mathcal C(A_i)|}.$$

Every variable has a joint state $\sigma\in\{0,1\}^q$ specifying its truth value in the $q$ assignments. Write $c_\sigma$ for the number of variables with that state. A ternary clause is satisfied by every assignment exactly when the three selected state vectors add to the all-ones vector over the ordinary integers, coordinate by coordinate. For any multiset $\{\sigma,\tau,\upsilon\}$ with this property, let $d_\omega$ be the multiplicity of the pattern $\omega$ in the multiset. The number of distinct unordered triples of variables of those patterns is $\prod_\omega\binom{c_\omega}{d_\omega}$. Therefore the intersection cardinality is

$$B_q(c)=\sum_{\{\sigma,\tau,\upsilon\}:\ \sigma+\tau+\upsilon=\mathbf1}\prod_\omega\binom{c_\omega}{d_\omega}.$$

The sum is over unordered multisets of three state patterns, including repeated patterns. There are exactly $\binom{n+2^q-1}{2^q-1}$ nonnegative count vectors $c$ with sum $n$. The number of ordered witness tuples with that count vector is the multinomial $\binom n{(c_\omega)_\omega}$. Consequently

$$\mathcal M_q(n)=\sum_{c:\sum c_\omega=n}\binom n{(c_\omega)_\omega} 2^{B_q(c)}.$$

For $q=2$ the only pattern multisets are $\{11,00,00\}$ and $\{10,01,00\}$, giving the displayed formula. For fixed $q$, the number of pattern types and of their triples are constants. The output has at most $M+qn+1=O_q(n^3)$ bits. Precompute Pascal's triangle through row $n$ in $O(n^3)$ elementary bit operations and obtain each multinomial as a product of at most $2^q$ binomial coefficients of $O(n)$ bits. For each count vector the exponent is computed by a fixed number of multiplications and additions on $O(\log(n+2))$-bit integers. Shifting the multinomial and accumulating costs $O_q(n^3)$ bits of elementary work per vector, including a conservative allowance for the integer multiplications. This gives

$$T_q(n)=O_q\!\left(n^3\binom{n+2^q-1}{2^q-1}+n^3\right),\qquad S_q(n)=O_q(n^3).$$

In particular $q=1$ recovers Theorem 4.9 and $q=2$ has the explicit conservative bound $O(n^6)$ elementary bit work. ∎

This is exact compensation of the entire assignment–system incidence tensor under simultaneous permutation of the variables. It also gives rigorous aggregate bounds on the number $L_n=|\{J:Z_n(J)>0\}|$ of satisfiable systems. Since $Z_n$ is a nonnegative integer, $L_n\le\min(2^M,\mathcal M_1(n))$, while Cauchy–Schwarz on the nonzero entries gives

$$\left\lceil\frac{\mathcal M_1(n)^2}{\mathcal M_2(n)}\right\rceil\le L_n.$$

The complementary UNSAT total is $2^M-L_n$. Both bounds can be evaluated from the exact aggregate moments. These identities are not an evaluation of $Z_n(J)$ on an arbitrary fixed $J$: permutation symmetry of the aggregate need not be symmetry of an individual input. The polynomial exponent in the fixed-order moment theorem depends on $q$; allowing $q$ to grow without bound does not give a uniform polynomial computation of all moments. The theorem supplies a quantitative global-table result and identifies its precise computational meaning.

### 4.8. Relational compensation: inner joins, outer joins and complete incompatibility accounting

The database interpretation must retain the difference between a relation of admissible states, a relation of rejected states and the selected output. Let $A\subseteq X\times I$ and $B\subseteq I\times Y$ be local relations with a common interface $I$ and disjoint internal coordinates $X,Y$. For each $i\in I$ write $a_i=|A_i|$, $b_i=|B_i|$, where $A_i=\{x:(x,i)\in A\}$ and $B_i=\{y:(i,y)\in B\}$. All relations are sets, not SQL multisets; an outer-join placeholder $\bot$ is a distinguished missing value, not a Boolean value or an additional witness.

**Proposition 4.11 (Exact inner/outer join decomposition).** The complete full outer join is the disjoint union of

$$\begin{aligned}
J_{11}&=\{(x,i,y):x\in A_i,\ y\in B_i\},\\
J_{10}&=\{(x,i,\bot):x\in A_i,\ B_i=\varnothing\},\\
J_{01}&=\{(\bot,i,y):A_i=\varnothing,\ y\in B_i\}.
\end{aligned}$$

Its three cardinalities are $\sum_i a_i b_i$, $\sum_i a_i[b_i=0]$ and $\sum_i b_i[a_i=0]$, respectively. Left outer join retains $J_{11}\sqcup J_{10}$ and right outer join retains $J_{11}\sqcup J_{01}$. The inner join is the only one of these three components whose rows are common witnesses. The interface-level fourth region is $J_{00}^{I}=\{i:a_i=b_i=0\}$. It is not a row of the full outer join but is needed for a total four-valued coverage table of the interface. In particular the *absence* of a common witness is not correctly represented by treating unmatched rows as compatible.

*Proof.* For fixed $i$, if both fibres are nonempty the possible joint states are exactly their Cartesian product. If just one fibre is nonempty an outer join retains that side with a missing-value marker. If both are empty no data row exists. These cases are mutually exclusive and exhaustive on interface keys. Counting each gives the formulas. ∎

The Boolean presence indicators $p_i=[a_i>0]$, $q_i=[b_i>0]$ obey the exact partition $p_iq_i+p_i(1-q_i)+(1-p_i)q_i+(1-p_i)(1-q_i)=1$ over the integers. Their XOR yields the same value because the supports are disjoint. With $s$-bit interfaces there are $2^s$ possible keys, but a full outer join of these tables is not a compulsory step of existential computation: one compatible key and its two lifts suffice. For explicit fibre tables, sorted join or hashing with verified equality charges both input and emitted output. For symbolically represented fibres, use the actual evaluation cost of each relation, not the cardinality of its denotation.

**Proposition 4.12 (Disjoint global failure frontier).** Suppose $m$ local factors $R_j$ are lifted to a common finite ambient assignment domain $\Omega$. Set $S_0=\Omega$, $S_j=S_{j-1}\cap R_j$ and $B_j=S_{j-1}\setminus R_j$. Then

$$\Omega=S_m\;\dot\cup\; B_1\;\dot\cup\;\cdots\;\dot\cup\;B_m,$$

$$[\Omega\setminus S_m](x)=\bigoplus_{j=1}^m[B_j](x),\qquad |S_m|=|\Omega|-\sum_j|B_j|.$$

*Proof.* Each step partitions $S_{j-1}$ into surviving and first-rejected assignments. Induction proves disjointness and completeness. The XOR is ordinary addition on disjoint supports. ∎

This ordered first-failure partition is an alternative exact cancellation to inclusion–exclusion. It attributes each rejected state once rather than counting overlapping violations repeatedly. The formulas include all SAT and UNSAT assignment states. They do not require the production of a row for every rejected assignment. If the fibres of each $S_{j-1}$ and $B_j$ admit exact compressed counts, the cost is the sum of those evaluations; otherwise producing or counting the first-failure regions remains part of the actual work. The order can change costs without changing the final partition's union.

### 4.9. Multilayer evolutionary hypergraphs and compatibility across representations

The historical architecture also permits several layers that describe the same underlying position or interface using different coordinates. It is not necessary to store a full Cartesian record of every possible joint state. Let $\mathcal H_\ell$ be a local hypergraph with exact state relation $R_\ell\subseteq X_\ell$. For a connecting edge $e$ incident to layers $i,j$, let $P_e$ be the finite interface domain, $\pi_{ie}:X_i\to P_e$ and $\pi_{je}:X_j\to P_e$ the defined observation maps, and $T_e\subseteq P_e\times P_e$ its compatibility relation. The edge predicate is $[\,(\pi_{ie}(x_i),\pi_{je}(x_j))\in T_e\,]$. More general connectors may have more than two incident layers. Write

$$\mathfrak H=(\{\mathcal H_\ell\}_\ell,\{(P_e,\pi_{ie},\pi_{je},T_e)\}_e).$$

A global state is accepted precisely when all local and all connector predicates hold. Thus local satisfiability is not global satisfiability. Even a connector whose projection on each endpoint is total can restrict their joint choices: take three one-bit layers, two equality connectors and one inequality connector around a triangle. All local sets and individual edge relations are nonempty and have total one-endpoint projections; their conjunction is UNSAT. This is a cycle obstruction, not a contradiction in the local states.

**Theorem 4.13 (Exact linear multilayer compensation).** Suppose the local state sets are explicitly given nonempty affine spaces $x_\ell=a_\ell+B_\ell u_\ell$ over one finite field, where each $B_\ell$ is a basis matrix, and every connector is an explicit affine equation in its incident states. Let $D$ be the total number of local free coordinates and $q$ the number of scalar connector equations. Then the entire joint system is decided by one affine linear system $Cu=b$ with $D$ unknowns and $q$ rows. If consistent, its solutions are parametrised by $\dim\ker C=D-\operatorname{rank}C$ free coordinates; one global witness is obtained by one solve and the given local lifts. If inconsistent, a left-kernel vector $\lambda$ with $\lambda^TC=0$, $\lambda^Tb\ne0$ is an exact global incompatibility certificate.

*Proof.* Substitute the local affine maps into every connecting equation. Stack the resulting coefficients and constants. Because each $B_\ell$ parametrises its exact local space, solutions of the stacked equations correspond bijectively to compatible tuples of local states. Gaussian elimination gives the consistency test, parameterisation and certificate; lifting is the blockwise affine map. For binary fields, the dense solve costs $O(qD\min(q,D)+q+D)$ bit operations for feasibility and one point, in addition to writing the matrices, substitution and local lifts. If an explicit kernel basis is requested, charge its output of at most $D^2$ bits and the corresponding back-substitution work. Thus no $2^D$ joint record must be materialised. ∎

For equality connectors on common linear observations, the homogeneous compatibility map can be written as $\mathcal D u=(\pi_{ie}B_i u_i-\pi_{je}B_j u_j)_e$; with translations it has an affine right-hand side. Over a real or complex inner-product space, $L=\mathcal D^*\mathcal D$ satisfies $\ker L=\ker\mathcal D$, since $\langle u,Lu\rangle=\|\mathcal D u\|^2$. This Gram identity must not be transferred without qualification to $\mathbb F_2$, where a nonzero vector may have zero self-pairing. In the discrete construction the exact test is $\mathcal D u=b$ itself. This supplies a mathematically defined compatibility operator on the different layers rather than an identification of their entire information contents.

**Corollary 4.13a (Constructive replacement without a global record).** Suppose a layer has a constructive local section for every member of an explicitly represented attainable boundary relation. Replacing the layer by that boundary relation preserves existence after adding any connector system that depends only on those retained observations. A solution of the reduced connector problem lifts by the stored section. If the replacement represents only an attainable subset, a successful lifted solution remains valid, but failure of the reduced problem alone does not establish global UNSAT. A total boundary projection with a section can be removed entirely and restored after the remaining layers have been solved.

*Proof.* Existentially eliminate the private coordinates of the layer, keeping every observed coordinate. The connector predicate is independent of the eliminated coordinates. Therefore its conjunction commutes with the existential quantifier over those coordinates. Apply the section to the chosen boundary. The subset version uses only the forward inclusion. ∎

This construction recovers the intended multilayer separation without demanding a single complete stored state or a universal nonlinear compatibility algorithm. Linear connectors, matching relations and binary-clause projections can be evaluated by their respective established methods; the exact representations and lifts of §§7, 10 and 11 specify when these substitutions preserve the joint problem. The quantum representation of §6 is another layer, not a reason to identify complex amplitudes with Boolean witnesses. For finite-dimensional orthogonal projectors $P_A,P_B$ onto two local admissible subspaces, define $\eta=1-\|P_AP_B\|^2$. Then $\eta=0$ iff their subspaces intersect nontrivially: if a common unit vector exists the product fixes it, and conversely in finite dimension a unit maximiser of the product norm one must preserve norm under both orthogonal projections and hence lie in both ranges. This is an exact geometric compatibility test if the matrices are supplied; it is not an efficient nonvanishing test for an implicitly exponentially dimensioned quantum system or a claim about a physical mass gap. The classical analogue remains exact relational intersection.


## 5. The affine defect problem

The preceding polynomial branches exploit specific geometry or rank structure. We now develop an exact residual formulation valid on arbitrary positive Exact-One inputs of arity at most three. It combines XOR and affine exclusion with subspace satisfiability and Fourier duality.

### 5.1. Parity and nonlinear defects

After Lemma 3.1, solve the parity equations $Ax=\mathbf1$ by Gaussian elimination. If consistent, denote the affine solution space by $\mathcal A=x_0+\operatorname{im}G$, where $G$ is an injective $n\times d$ parametrisation. On any ternary clause, odd parity permits precisely the three singleton states and the state $111$. Unary and binary clauses already agree with their parity constraints. For each ternary clause $T_j$, define

$$B_j=\mathcal A\cap\{x_i=1:i\in T_j\}.$$

**Theorem 5.1 (Exact defect representation and elimination).** The solution set is

$$\boxed{\operatorname{Sol}(F)=\mathcal A\setminus\bigcup_jB_j.}\qquad\text{(5.1)}$$

Each nonempty defect has relative codimension at most two. If a defect equals the current affine space, reject. If a defect has codimension one, replace the space by its complementary affine hyperplane. Remove empty defects. Iterating these reductions takes polynomial time and preserves the exact solution set.

*Proof.* The odd-parity identity above proves (5.1). On a ternary clause, the three coordinate equations defining $111$ have at most two independent restrictions to the tangent space, since their sum is identically zero there. This remains true under further affine restrictions. A nonempty codimension-one affine subset is one half of the space, and its complement is the other half. Its removal can therefore be implemented by a single affine equation. Removing an empty defect changes nothing, and a full-space defect leaves no solution. Each nonterminal elimination deletes a defect or decreases dimension, so at most the initial number of defects plus the initial dimension such reductions are needed. Recomputing consistency and ranks after each step costs polynomial time. ∎

Let $x=x_0+Gz$, $z\in\mathbb F_2^d$, now denote the *final* affine parametrisation, with $d$ allowed to decrease from the initial parity nullity. Every remaining defect is a full-rank two-equation system $L_jz=\beta_j$. If none remains, the formula is satisfiable. Otherwise, stack the blocks as $L\in\mathbb F_2^{2m\times d}$, where $m$ now counts remaining defects, and put $\rho=\operatorname{rank}L$. Define $C=\operatorname{im}L$ and the local indicators $g_j(u)=1-[u=\beta_j]$ for $u\in\mathbb F_2^2$. The decision becomes

$$\exists u\in C:\quad g_j(u_j)=1\quad\text{for all }j.\qquad\text{(5.2)}$$

This is a paired-coordinate instance of 2-CNF satisfiability in a subspace, a special case of the problem studied by Arvind and Guruswami [AG21, AG22]. It has a polynomial-time reduction from Exact-One (Theorem 5.1), with solved instances handled by fixed yes/no outputs, and is in NP. Thus this paired-coordinate decision language is itself NP-complete. The classification does not depend on assuming that arbitrary 2-Sub-SAT instances preserve their original parameter under a reduction.

### 5.2. Inclusion–exclusion and the interpolation centre

Every intersection $B_S=\bigcap_{j\in S} B_j$ is affine or empty. Its cardinality is either zero or a power of two obtained from a rank calculation. Consequently

$$\#F=\sum_{S\subseteq[m]}(-1)^{|S|}|B_S|,\qquad B_\varnothing=\mathcal A.$$

In the original coordinate representation, subsets of clauses with the same union $U$ impose the same pins $x_U=1$. If $c_U=\sum_{S:\,\cup_{j\in S}T_j=U}(-1)^{|S|}$, they contribute only $c_U|\mathcal A\cap\{x_U=1\}|$. Coefficients can be merged and zero coefficients removed. Generating the distinct surviving unions may still require exponential work. More generally the same merging law applies to canonical affine intersections in the final parametrisation.

Truncation by subset size gives the usual Bonferroni upper and lower bounds on the covered volume, in $O^*(m^K)$ work for any fixed depth $K$. These bounds may be inconclusive. If $|\mathcal A|-\sum_j|B_j|>0$, a witness can be constructed by conditional expectations: split successively on an independent affine coordinate, choose a nonempty half with positive conditional value of $1-\sum_j[B_j]$, and continue. All conditional defect probabilities are rank computations. At a singleton with positive value, no defect is present. For the residual codimension-two system each individual defect covers one quarter of $\mathcal A$; thus this particular first-order certificate alone is not a general decision rule.

For the reduced formula, the exact interpolation identity becomes

$$\widetilde F(\tfrac12,\ldots,\tfrac12)=2^{d-n}\Pr_{z\in\mathbb F_2^d}[L_jz\ne\beta_j\ \forall j].$$

The factor from parity elimination is exact. Computing the remaining probability, rather than describing it, is the residual task.

### 5.3. The complete local byte and a historical exact XOR refutation

The local generator and its complement include all eight local states, not merely the three allowed entries. In the bit order $j=a+2b+4c$, the complete table is:

| $a$ | $b$ | $c$ | AND | OR | XOR | Exact-One | Forbidden |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 1 | 0 | 0 | 0 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 | 0 | 0 | 1 |
| 0 | 0 | 1 | 0 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 | 0 | 1 |
| 0 | 1 | 1 | 0 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 | 1 | 0 | 1 |

The masks are respectively $\mathtt{80},\mathtt{FE},\mathtt{96},\mathtt{16},\mathtt{E9}$. The local universe consists of all $256=2^8$ masks. For a coordinate direction $u\in\{1,2,4\}$ and permutation $P_u$ of bits indexed by $j\mapsto j\oplus u$, existential projection has mask $M\oplus P_uM\oplus(M\land P_uM)$, with identical values on the two elements of each coordinate pair. Universal projection has mask $M\land P_uM$. This is precisely the cofactor identity of §4.5 on the complete local universe.

**Proposition 5.2 (The eight-variable XOR/carry obstruction).** On variables $x_0,\ldots,x_7$ take the seven Exact-One clauses

$$F_8=\{146,012,036,256,234,045,157\},$$

where a triple denotes the corresponding variable indices. The parity relaxation has exactly eight candidates. Every one violates an odd number of the remaining Exact-One defects, so their XOR is identically one on the parity space. The formula is UNSAT.

*Proof.* Solving the parity equations gives the candidates with bit indices $7,49,82,100,156,170,201,255$. To see this without a search through all assignments, use $x_0=a,x_1=b,x_3=c$ as free bits. The equations for $012,036,146,045,157$ determine $x_2=1+a+b$, $x_6=1+a+c$, $x_4=a+b+c$, $x_5=1+b+c$, $x_7=c$. The two remaining equations $256,234$ are identities after substitution. Each choice of $(a,b,c)$ gives a different parity point, and every point has this form. In increasing order of the integer $\sum_i2^ix_i$ the eight choices give the listed indices. On this parity space a clause fails exactly at the all-one local word. The full violation masks in that eight-point order are:

| Clause | Binary violation mask | Hexadecimal |
|---|---|---|
| 146 | 10000100 | 84 |
| 012 | 10000001 | 81 |
| 036 | 11000000 | C0 |
| 256 | 10001000 | 88 |
| 234 | 10010000 | 90 |
| 045 | 10000010 | 82 |
| 157 | 10100000 | A0 |

Their XOR is $\mathtt{FF}$. Equivalently, the seven masks each contain the bit of the all-one global candidate, and their other bits exhaust the other seven candidates with no overlap. Hence the sum of the seven quadratic defect polynomials is the constant one on the affine space. If all defects were zero, their sum would be zero, a contradiction. This is a phase-cancellation certificate with no need to evaluate the full assignment truth table. ∎

The same argument is a symbolic refutation rule in an arbitrary affine parametrisation: find a combination of defect coefficient vectors equal to the constant one. The cost of the general test is the polynomial coefficient elimination in §9, not a claim that every UNSAT instance has such a degree-two certificate. The finite masks above give a complete exact control of the rule on one system. The historical computation of all $256$ local masks in each of the three coordinate directions is consistent with the elementary Boolean identity; no computational check is a premise here.

### 5.4. Characteristic-sensitive relaxations and the exact boundary of affine consequences

Let $A$ now be the ordinary integer clause incidence matrix of a positive ternary Exact-One system on distinct arguments, and consider its modular linear relaxation $Ax\equiv\mathbf1\pmod{2^r}$ on unrestricted residue variables. Its Boolean shadow consists of the low binary digits $x_0\in\{0,1\}^n$ of residue solutions, not the restriction of the residue variables themselves to Boolean values. These two notions differ. Exact-One on Boolean variables is equivalent to the integer sum being one and also to its congruence to one modulo any integer at least three.

**Theorem 5.3 (Affine Boolean shadow of every binary-power relaxation).** For $r\ge2$, put $M=2^{r-1}$. On the parity space $S=\{x_0:Ax_0\equiv\mathbf1\pmod2\}$, let $t=(Ax_0-\mathbf1)/2$ be the integer carry vector. Then the shadow of $Ax\equiv\mathbf1\pmod{2^r}$ is an affine subset of $S$, possibly empty, and is exactly specified by

$$M(d_y\cdot x_0\bmod2)\equiv\sum_i y_i\pmod{2M},\qquad y^TA=M d_y^T,$$

for all integer lifts $y$ of vectors in the left annihilator of $A$ over $\mathbb Z/M\mathbb Z$. The shadow contains every Exact-One witness. In particular no such sound shadow restriction can reduce a hull-exact nonempty state by adding an affine equation valid on all its witnesses.

*Proof.* Write $x=x_0+2x'$ modulo $2M$. The residue equation is equivalent to $Ax_0\equiv\mathbf1\pmod2$ and $Ax'\equiv-t\pmod M$. A vector lies in the column image over $\mathbb Z/M\mathbb Z$ iff it pairs to zero with every left annihilator. This follows, for example, by integer Smith normal form: on a diagonal entry $s$, the image is the multiples of $\gcd(s,M)$ and its annihilator the multiples of $M/\gcd(s,M)$, and these are each other's annihilators; invertible row and column transformations transport the pairing. For every annihilator lift $y$, $2y^Tt=y^TAx_0-y^T\mathbf1=M d_y\cdot x_0-\sum_i y_i$. Thus $y^Tt\equiv0\pmod M$ holds exactly under the stated congruence. If $\sum_i y_i$ is not divisible by $M$, it is impossible; otherwise it is an affine binary equation. Intersect these equations with $S$. An actual Exact-One witness has carry zero and lies in the shadow. Every affine equation true on a nonempty solution set is true on its affine hull. ∎

The equations can be obtained from generators of the annihilator: the pairing test is additive in $y$. Integer Smith normal form or an equivalent module solver is a standard effective route; the cost depends on the bit length of the modulus and the supplied integer matrix. We do not infer a complexity advantage by permitting an unencoded or arbitrarily large modulus. For the special case $r=2$, $t_j$ is the quadratic all-one defect on the odd-parity space. Every binary left-kernel vector therefore gives an affine combination of these defects, and the resulting shadow equations are included in phase closure. Higher powers have affine shadows by the same calculation, without requiring that every one of their equations already be present in the quadratic span.

An odd modulus has a different role: unrestricted solutions modulo an odd number do not constrain the low bit, since Chinese remaindering combines any binary assignment with any given odd-modulus solution. An inconsistent odd-modulus relaxation still refutes the original Boolean system. For example, all four triples on four variables have a consistent parity relaxation but are inconsistent modulo three. This is a concrete difference between the two characteristic channels. A binary shadow may be unchanged even where another characteristic supplies a refutation. None of these facts contradicts an external theorem about a prescribed modular consistency hierarchy; they state the exact algebraic contribution and limitation of these particular relaxations.


### 5.5. Constructive ideal membership and certificate transport

This subsection develops the ideal-theoretic form of the refutation rule of Proposition 5.2. It shows how refutation certificates are transported, exactly and constructively, through the transformations of this paper.

**Ideal and certificates.** Let $B_n=\mathbb F_2[x_1,\dots,x_n]/(x_i^2-x_i)$ be the Boolean ring. For a residual on an affine space with defects $q_j=\ell_jk_j$ (products of affine forms), consider
$$I_F=\langle \ell_jk_j,\ x_i^2-x_i\rangle\subseteq\mathbb F_2[x].$$
When the affine space is given by equations, the affine generators $L_r$ are added to $I_F$.
- A *certificate* is a family $g_j$ (and $h_r$ for the affine generators) with $\sum_jg_jq_j+\sum_rh_rL_r=1$ in $B_n$.
- Its *degree* is $\max(\deg g_j+\deg q_j,\ \deg h_r+1)$, measured before multilinear reduction.
- Its *size* is the total number of monomials of the multipliers.

**Lemma 5.5a (Nullstellensatz form).** A certificate of degree $D$ in $B_n$ yields a Nullstellensatz certificate
$$\sum g_jq_j+\sum h_rL_r+\sum_ib_i\,(x_i^2-x_i)=1\quad\text{in }\mathbb F_2[x]$$
of degree $\le D$, with explicit multipliers $b_i$. Moreover $1\in I_F$ if and only if the residual is unsatisfiable.

*Proof.*
1. Multilinearise $P=\sum g_jq_j+\sum h_rL_r-1$ monomial by monomial using $x^2\mu=x\mu+(x^2-x)\mu$. Each step records a multiplier $\mu$ of degree $\le\deg P-2$ and does not raise the degree. $P$ reduces to $0$.
2. In $B_n$ the ideal generated by finitely many elements equals the ideal of their common zero set. This is the Boolean Nullstellensatz: $\langle f_1,\dots,f_m\rangle=\langle 1+\prod(1+f_i)\rangle$, and a principal ideal $\langle f\rangle$ contains $1$ if and only if $f=1$ as a function. $\square$

**Proposition 5.5b (the eight-variable certificate).** For $F_8$ of Proposition 5.2, the free coordinates are $a=x_0$, $b=x_1$, $c=x_3$. The seven defect polynomials, written in these coordinates, satisfy $\sum_{j=1}^7\tilde q_j=1$ in $B_3$. This is a certificate of degree $2$ with all $g_j=1$.

By Theorem 5.5d below it transports to an explicit certificate in $x_0,\dots,x_7$ that uses the seven parity generators. That certificate has degree $2$ and $21$ multiplier monomials. It was computed by the explicit lift and verified as an exact identity in $B_8$ (`checks/certtransport/`). A direct Macaulay search in eight variables confirms that degree $2$ is minimal.

**Theorem 5.5c (homomorphic transport).** Let $\varphi:B\to B'$ be a ring homomorphism of Boolean rings. Any substitution of elements of $B'$ for the variables is one, since every element of a Boolean ring is idempotent. Then $\sum g_jq_j=1$ implies $\sum\varphi(g_j)\varphi(q_j)=1$ (`transport_hom`). If the substituted elements have degree $\le r$, the degree grows by at most the factor $r$. In particular, affine substitutions ($r=1$) never increase the degree.

**Theorem 5.5d (affine elimination: exact weighted degree invariance).** Let the affine generators be brought into reduced echelon form $\alpha_p=x_p+e_p$, where $p$ runs over the pivot variables and each $e_p$ is affine in the free variables. Each $\alpha_p=\sum_rT_{pr}L_r$ is recorded during the elimination.
1. *Downward.* Substituting $x_p:=e_p$ maps any upstairs certificate to a downstairs certificate of no larger degree (Theorem 5.5c).
2. *Upward.* Process the pivots in order. Put $q_j^{(0)}=q_j$, set $H_{p,j}=\partial_pq_j^{(t-1)}$, and let $q_j^{(t)}=q_j^{(t-1)}|_{x_p:=e_p}$. Here $\partial_pf=f|_{x_p=1}+f|_{x_p=0}$. Then
$$q_j=\tilde q_j+\sum_p\alpha_pH_{p,j}$$
(`pivot_lift`, `certificate_pivot_lift`). From a downstairs certificate $\sum g_j\tilde q_j=1$ one obtains the explicit upstairs certificate
$$1=\sum_jg_jq_j+\sum_rL_r\sum_pT_{pr}\Bigl(\sum_jg_jH_{p,j}\Bigr).$$
3. *Degree (corrected 2026-12-06).* $\partial_p$ lowers the degree by one, and $\alpha_p$ is affine. Hence every term of the lifted certificate has degree at most $\max_j(\deg g_j+\deg q_j)$. This is the *weighted* degree of the downstairs certificate in which $\tilde q_j$ keeps the weight $w_j=\deg q_j$ of its original generator (Definition 5.5j). It is not the ordinary degree $\max_j(\deg g_j+\deg\tilde q_j)$.
   - The minimal upstairs degree equals the minimal *weighted* downstairs degree (Theorem 5.5l).
   - The minimal *ordinary* downstairs degree can be smaller, by up to $\max_j(\deg q_j-\deg\tilde q_j)\le2$, and this gap is attained.

   The earlier statement that the ordinary minimal degrees upstairs and downstairs are equal is false. Example: $q=x_1x_2$ with $x_1=x_2=1$, where $\tilde q=1$ has ordinary degree $0$ while upstairs degree $2$ is necessary (`sharp_two`).
4. *Size and work.* With $r$ pivots, $S=\sum_j|g_j|$, and affine factors of support $\le n+1$, the multipliers of the $L_r$ have at most $r\,(n+1)^2S$ monomials. The lift costs $O\bigl(r\,m\,(n+1)^2S\log(r(n+1)^2S)\bigr)$ monomial operations, where the logarithm accounts for normalisation.

*Proof.*
1. Item 2: write $f=f_0+x_pf_1$, so that $f=(f_0+e_pf_1)+(x_p+e_p)f_1$. Iterate over the pivots and sum. Then substitute the downstairs certificate.
2. Items 1, 3 and 4 follow from Theorem 5.5c and from counting monomials. $\square$

**Theorem 5.5e (observational and tensor quotients).** Suppose all defects factor through a linear surjection $\pi$ (an observation, or a tensor quotient map): $q_j=\tilde q_j\circ\pi$. Let $s$ be a linear section, $\pi s=\mathrm{id}$.
- $\pi^\*$ maps quotient certificates to original ones.
- $s^\*$ maps original certificates to quotient ones, because $s^\*(q_j)=\tilde q_j$.

Both maps are affine substitutions. So the minimal degrees coincide (Theorem 5.5c). Moreover, after a basis change computed by one Gaussian elimination in $O(n^3)$, $\pi$ is a coordinate projection, and both transports preserve size exactly.

*Proof.* Theorem 5.5c applied to $\pi^\*$ and $s^\*$, together with $\pi s=\mathrm{id}$. $\square$

**Theorem 5.5f (syndrome compensation).**
1. *Recombination.* If the defect list is replaced by $q'=Cq$ with $C$ invertible over $\mathbb F_2$, certificates correspond via $g=C^{\mathsf T}g'$ (`recombination`). The degree is unchanged. The size is at most $m\max|g'|$, and the cost is $O(m^2\max|g'|)$.
2. *Absorption.* Suppose a syndrome combination $\alpha=\sum_jc_jq_j$ is affine with a pivot variable. Then eliminate with $\alpha$ as in Theorem 5.5d and substitute $\alpha=\sum c_jq_j$ into its multiplier. The upstairs degree is at most $D_{\rm down}+1$. This bound does not accumulate over several syndromes absorbed *in one batch*, since all their multipliers come from the one downstairs certificate. Separate batches interleaved with other steps can each cost $+1$ (corrected in Corollary 5.5i). Here $D_{\rm down}$ is the weighted degree of Definition 5.5j.

*Proof.* Item 1 is a matrix identity. For item 2, the multiplier of $\alpha$ has degree $\le D_{\rm down}-1$; multiplying it by $q_j$ of degree $2$ gives degree $\le D_{\rm down}+1$. $\square$

**Theorem 5.5g (polar contraction).** Use the setting of Theorem 9.5, where the contracted generators $q_j'$ are again products by Theorem 9.6, with coordinates in which $\lambda=x_p$ and $d=e_p$. Let $q^\*=\sum c_iq_i$ with $\Delta_dq^\*\equiv1$.
1. *Contracted to original.* Let $\psi(x)=x+\lambda(x)d$, which is linear. Then
$$\psi^\*(q_j')=q_j\bigl(x+q^\*(x)\,d\bigr)=q_j+q^\*\,\Delta_dq_j$$
(`polar_pullback`, `shift_formula`). A contracted certificate $\sum g_j'q_j'=1$ therefore gives
$$1=\sum_j\Bigl(\psi^\*g_j'+c_j\sum_i\psi^\*(g_i')\,\Delta_dq_i\Bigr)q_j.$$
Since $\deg\Delta_dq_i\le1$, the degree grows by at most $1$. The cost is $O(m^2\max|g'|\cdot n^2)$ monomial operations.
2. *Original to contracted.* The substitution $\theta^\*:x_p\mapsto q^\*|_{x_p=0}$ is a Boolean ring homomorphism with $\theta^\*(q_j)=q_j'$. Writing $f=f_0+x_pf_1$, we get $\theta^\*(f)=f_0+q^\*f_1$, so the degree grows by at most $2$.

The minimal certificate degree therefore changes by at most $2$ under one contraction, and transport in either direction is a direct substitution.

*Proof.*
1. For item 1: since $\Delta_dq^\*\equiv1$, $q^\*(\psi x)=q^\*(x)+\lambda(x)$. Hence $\psi x+q^\*(\psi x)d=x+q^\*(x)d$. On $\mathbb F_2$, $q(x+sd)=q(x)+s\,\Delta_dq(x)$. Substitute $q^\*=\sum c_iq_i$.
2. Item 2 follows from Theorem 5.5c. $\square$

**Theorem 5.5h (projection and reconstruction).** Consider the selector defects $q_i(a)=a\,v_i+(1+a)u_i$ of Theorem 9.1, that is, $b_i=u_i$ and $c_i=u_i+v_i$ in its notation.
1. *Elimination ideal.* The elimination ideal is exact:
$$I_F\cap B'=\langle u_iv_j\rangle+(\text{generators without }a).$$
Both sides have the same zero set by Theorem 9.1, and ideals of $B'$ are determined by their zero sets (Lemma 5.5a).
2. *Upward transport.* The identity
$$u_iv_j=(1+a)\,v_j\,q_i+a\,u_i\,q_j$$
(`selector_projection`) transports a projected certificate upward with degree growth $\le1$ and size factor $\le2$.
3. *Reconstruction direction.* Substitute $a:=a^\*=\sum_ku_k\prod_{l<k}(1+u_l)$, the disjoint form of $\bigvee u_k$. This maps certificates downward. The degree grows by at most $(s-1)\max\deg u$ for $s$ selectors.

*Proof.* Item 2 is a pointwise identity over $\mathbb F_2$, hence an identity in $B$. Item 3 is Theorem 5.5c. $\square$

**Generator-weighted degrees.** The degree statements of Theorems 5.5d–5.5h are exact only if every reduced generator remembers the degree of the expression through which it was obtained from the original generators. Definition 5.5j makes this precise. Corollary 5.5i below is the corrected composite statement.

**Definition 5.5j (generator weights and weighted degree).**
1. *Original generators.* A product $q_j$ receives the weight $w_j=\deg q_j$. An affine generator $L_r$ receives the weight $1$.
2. *Derived generators.* Let a derived generator be given with an explicit expression $q'=\sum_kM_kQ_k$ in the generators $Q_k$ of the previous stage, after a ring homomorphism $\varphi$ that does not raise the degree. Its weight is
$$w(q')=\max_k\bigl(\deg M_k+w(Q_k)\bigr).$$
3. *Weighted degree.* The weighted degree of a certificate $\sum_jg_jq'_j=1$ is
$$D^w=\max_{g_j\ne0}\bigl(\deg g_j+w(q'_j)\bigr).$$
The ordinary degree $D^{\rm ord}$ is the same maximum with $\deg q'_j$ in place of $w(q'_j)$.

The weight is attached to the generator, not to the polynomial. Two derived generators that are equal as polynomials can carry different weights.

**Theorem 5.5k (weighted lift).** Suppose the derived generators are given as in Definition 5.5j(2) by $\varphi(q'_j)=\sum_kM_{jk}Q_k$, and let $\sum_jg_jq'_j=1$ be a derived certificate of weighted degree $\le D$. Then
$$\sum_k\Bigl(\sum_j\varphi(g_j)M_{jk}\Bigr)Q_k=1$$
is a certificate of the previous stage of weighted degree $\le D$. By induction over a chain of stages, a final certificate of weighted degree $D^w$ yields an explicit certificate of the original system whose *ordinary* degree is at most $D^w$.

Lean: `weighted_lift` (identity and degree bound in `MvPolynomial`).

*Proof.* Apply $\varphi$ to the certificate and substitute the expressions. Each term $\varphi(g_j)M_{jk}Q_k$ has degree at most
$$\deg g_j+\deg M_{jk}+w(Q_k)\le\deg g_j+w(q'_j)\le D.$$
Zero multipliers impose nothing. On the original generators the weights equal the degrees. $\square$

**Theorem 5.5l (exact degree preservation under affine elimination).** In the setting of Theorem 5.5d, consider a consistent affine system. Give each reduced generator $\tilde q_j$ the weight $w_j=\deg q_j$ of its original generator. Then:
1. *Up.* The identity $\tilde q_j=q_j+\sum_p\alpha_pH_{p,j}$ is an expression in the sense of Definition 5.5j(2). Its weight is at most $\max(w_j,\,1+\deg H_{p,j})\le w_j$, since $\deg H_{p,j}\le\deg q_j-1$. Hence a downstairs certificate of weighted degree $D$ lifts to an upstairs certificate of ordinary degree $\le D$, by Theorem 5.5d(2) and Theorem 5.5k.
2. *Down.* The substitution $\phi:x_p\mapsto e_p$ does not raise the degree. It satisfies $\phi(q_j)=\tilde q_j$ and $\phi(L_r)=0$. So an upstairs certificate of ordinary degree $D$ maps to a downstairs certificate of weighted degree $\le D$ with the same weights (`weighted_down`).
3. *Exactness.* Consequently
$$D^{\rm ord}_{\min}(\text{upstairs})=D^{w}_{\min}(\text{downstairs}).$$
4. *Sharp relation to the ordinary degree.* Let $\delta=\max_{\tilde q_j\ne0}(w_j-\deg\tilde q_j)$. Then
$$D^{\rm ord}_{\min}(\text{downstairs})\;\le\;D^{w}_{\min}(\text{downstairs})\;\le\;D^{\rm ord}_{\min}(\text{downstairs})+\delta$$
(`wdeg_mono`, `wdeg_shift`). For quadratic products $\delta\in\{0,1,2\}$. Both ends are attained:
   - **Lower end.** Equality holds when no reduced generator loses degree, for instance when there are no affine generators.
   - **Gap $\delta=2$.** Take $q=x_1x_2$ together with $x_1+1$ and $x_2+1$. Downstairs $\tilde q=1$, so $g=1$ is a certificate of ordinary degree $0$. Every upstairs certificate must give $q$ a nonzero multiplier, because the affine generators vanish at $(1,1)$ (`sharp_two`). Hence the upstairs degree, and with it the weighted downstairs degree, is $2$.
   - **Gap $1$** occurs in the computations below.

*Proof.*
- Items 1 and 2 are Theorems 5.5d and 5.5k together with `weighted_down`.
- For $\phi(L_r)=0$: since the system is consistent, every $L_r$ is a linear combination of the $\alpha_p$, and $\phi(\alpha_p)=0$.
- Item 3 combines the two directions.
- For item 4, the left inequality holds because $\deg\tilde q_j\le w_j$. The right inequality holds because $w_j\le\deg\tilde q_j+\delta$.

$\square$

**Theorem 5.5m (weights for the remaining transports).** The rules of Definition 5.5j assign the following weights. Here $\omega$ is the largest weight before the step.

| Step | Weight of the new generators | Cost in weighted degree |
|---|---|---|
| Affine elimination (Thm 5.5d), quotients (Thm 5.5e) | weight retained, $w_j$ | $0$, exact in both directions |
| Recombination $q'=Cq$ (Thm 5.5f(1)) | $w'_k=\max_{C_{kj}\ne0}w_j$ | $0$ |
| Absorption of a syndrome batch (Thm 5.5f(2)) | $w_j+(\omega_\alpha-1)$, where $\omega_\alpha=\max_{c_j\ne0}w_j$ | $+1$ per batch for quadratics |
| Polar contraction (Thm 5.5g(1)) | $\le\omega+1$, since $\psi^\*(q'_j)=q_j+\sum_ic_iq_i\Delta_dq_j$ and $\deg\Delta_dq_j\le1$ | $\le+1$ per contraction |
| Selector projection (Thm 5.5h(2)) | $w(u_iv_j)=1+\max(\deg v_j+w_i,\ \deg u_i+w_j)$ | $0$ relative to this weight; at most $\omega+e+1$, where $e=\max(\deg u,\deg v)$ |

*Proof.* Each row reads the weight off the explicit expression given in the cited theorem, using Theorem 5.5k. The substitutions $\psi^\*$ and $s^\*$ are linear, hence do not raise the degree.
- *Absorption.* The pivot multiplier $H_{p,j}$ has degree $\le\deg q_j-1\le1$. It is multiplied by $\alpha=\sum c_iq_i$, of weight $\omega_\alpha$.
- *Polar contraction.* The degree is $\deg\Delta_dq_j\le1$, because $q_j$ is a product of two affine forms.

$\square$

**Corollary 5.5i (recursive transport along the reduction; corrected 2026-12-06).** Along a recursive run of the reduction of §9.4 and §12, propagate the weights by Theorem 5.5m. Let the final residual have a certificate of weighted degree $D^w$ with respect to the propagated weights. Then the composite of the explicit lifts of Theorems 5.5d–5.5h, taken in reverse order, is a certificate of the original $I_F$ of ordinary degree $\le D^w$. In terms of the ordinary degree $D$ of the final certificate,
$$D^w\le D+\delta_{\rm fin}+\sigma+\kappa+\sum_{t\le\pi}(e_t+1).$$
The terms are:
- $\delta_{\rm fin}\le2$ is the weight-degree gap of Theorem 5.5l(4) at the final stage;
- $\sigma$ is the number of absorption *batches*;
- $\kappa$ is the number of polar contractions;
- $e_t$ is the degree of the fibre polynomials at the $t$-th of the $\pi$ projection steps.

Affine eliminations, quotients and recombinations cost nothing in weighted degree. The transport work is the sum of the per-step costs stated in Theorems 5.5d–5.5h, and no search is performed.

This replaces the earlier bound $D+\sigma+2\kappa+\pi$, which had three defects:
1. It used the ordinary degree $D$, which misses the gap $\delta_{\rm fin}$ of Theorem 5.5l(4).
2. It counted absorption once, which is valid only for a single batch.
3. It charged each contraction $2$. Only the upward direction, of cost $\le1$, is used.

*Proof.* Theorem 5.5k composed along the chain with the weights of Theorems 5.5l and 5.5m. The maximal weight grows by the per-step costs of Theorem 5.5m. Finally Theorem 5.5l(4) relates the weighted degree to the ordinary one. $\square$

**Theorem 5.5n (incremental weighted Macaulay elimination and certificate reuse).** Consider a sequence of affine commitments, for example the branches of §10.5c or the commitments of §11.9a, applied to a fixed product system. Write $f_t$ for the number of free variables and $D^w_t$ for the minimal weighted degree at the $t$-th node.
1. *Smaller exact matrix.* At node $t$, the weighted Macaulay matrix of degree $D$ has the columns $\mu\tilde q_j$ with $\deg\mu\le D-w_j$. These are $m\,N_{D-2}(f_t)$ columns for quadratics. They are a subset of the columns of the ordinary downstairs matrix of degree $D$. By Theorem 5.5l(3), the weighted matrix decides exactly the upstairs question at degree $D$. The upstairs matrix has $m\,N_{D-2}(n)+m'N_{D-1}(n)$ columns.
2. *Monotonicity.* A further affine commitment is a further affine elimination, so $D^w_{t+1}\le D^w_t$ (Theorem 5.5l(2)).
3. *Reuse by substitution.* Let a certificate be found at node $t$ and kept as upstairs multipliers $g_j$. Then $\phi_{t'}(g_j)$ is a certificate at every descendant $t'$, with weighted degree $\le D^w_t$, at cost one substitution, $O(S\,f_{t'})$ monomial operations. No linear system is solved, and the original polynomial system is not reconstructed.
4. *Lift from any descendant in one pass.* A composite of affine eliminations is an affine elimination. Using the recorded derivatives $H_{p,j}$ and combinations $T$ of all pivots on the path, a certificate at any node lifts directly to the original generators with ordinary degree $\le D^w$ (Theorem 5.5l(1)). The intermediate systems are not rebuilt.
5. *Work on a branching tree.* Suppose the tree has $N$ nodes. A certificate is needed at every refuted node, though not necessarily of minimal degree. Linear systems are then solved only at the roots $r$ of maximal refuted subtrees; all other refuted nodes reuse by substitution. The total is
$$\sum_{\text{roots }r}\ \sum_{d\le D^w_r}\mathrm{Mac}(d,f_r)\;+\;N\cdot O(S\,n),$$
where $\mathrm{Mac}(d,f)$ is the cost of the weighted degree-$d$ system. With the node bound of §10.5c,
$$N\le\min\bigl((\chi+1)\sum_t\rho^t,\ (m+1)2^m\bigr).$$

*Proof.*
- Item 1 is a column count together with Theorem 5.5l(3).
- Item 2 is `weighted_down` applied to the substitution of the new pivot.
- Item 3: an upstairs certificate for the parent remains one for the child, because the child only has more generators. Theorem 5.5l(2) then maps it down.
- Item 4: concatenate the pivot lifts of Theorem 5.5d. The weights are retained by Theorem 5.5l(1).
- Item 5 follows from items 2 and 3.

$\square$

**Corollary 5.5o (composition with recursive exchange and syndrome compensation).** Combine the commitment tree of §10.5c and §11.9a, the recombination and absorption of Theorem 5.5f, and the transports of Theorems 5.5d–5.5h. Then a certificate found at any node lifts to $I_F$ with ordinary degree at most the weighted bound of Corollary 5.5i for that node's path. Exchange commitments are affine and cost $0$ in weighted degree. The algebraic certificate work of the whole tree is that of Theorem 5.5n(5). No statement is made about the size of $D^w$ or of the number of subtree roots on general inputs.

*Proof.* Commitments are affine eliminations (Theorem 5.5l). The remaining steps are those of Theorem 5.5m, and reuse is Theorem 5.5n(3). $\square$

**Computational check of the weighted degree (evidence, not proof).** The program `checks/weightedcert/` (Rust; output in `run-2026-12-06.out`) does the following:
1. It generates random positive Exact-One instances, with the three products $x_ax_b$, $x_ax_c$, $x_bx_c$ per clause as generators of weight $2$.
2. It adds random pins $x_v=b$ one at a time until the affine part is inconsistent.
3. At each refuted node it computes:
   - the minimal weighted downstairs degree $D^w$;
   - the minimal ordinary downstairs degree $D^{\rm ord}$;
   - for $n\le10$, the minimal upstairs degree by a direct Macaulay search.
4. It lifts the weighted certificate, verifies it symbolically, and checks that the parent certificate, pushed down by substitution only, is a valid certificate.

Instances with $n=12$ are run without the direct upstairs search.

| $n$ | $m$ | refuted nodes | upstairs $=D^w$ | upstairs $>D^{\rm ord}$ | gap $D^w-D^{\rm ord}$: 1 / 2 | lift verified, $\le D^w$ | reuse by substitution valid | $D^w$ non-increasing | weighted / ordinary columns at $D^w$ |
|---|---|---|---|---|---|---|---|---|---|
| 8 | 6 | 47 | 47/47 | 47/47 | 1 / 46 | 47/47 | 22/22 | 22/22 | 732 / 1614 |
| 10 | 7 | 46 | 46/46 | 46/46 | 6 / 40 | 46/46 | 28/28 | 28/28 | 585 / 1800 |
| 10 | 8 | 76 | 76/76 | 76/76 | 8 / 68 | 76/76 | 50/50 | 50/50 | 1518 / 3603 |
| 12 | 8 | 59 | — | — | 9 / 50 | 59/59 | 41/41 | 41/41 | 801 / 2409 |
| 12 | 10 | 73 | — | — | 11 / 62 | 73/73 | 50/50 | 50/50 | 1572 / 3627 |
| 8 | 10 | 84 | 84/84 | 84/84 | 0 / 84 | 84/84 | 47/47 | 47/47 | 2388 / 2838 |
| 10 | 12 | 56 | 56/56 | 56/56 | 0 / 56 | 56/56 | 30/30 | 30/30 | 1980 / 2916 |

*What the table shows.*
- In all 309 nodes with a direct search, the upstairs degree equals the weighted downstairs degree, as Theorem 5.5l(3) asserts.
- In every one of these nodes the ordinary downstairs degree was strictly smaller. The uncorrected statement of Theorem 5.5d(3) therefore fails on all of them.
- All 441 lifts verify, and all 268 reuses by substitution are valid.
- The weighted matrix needs 16–67% fewer columns than the ordinary downstairs matrix at the same degree.
- The earlier check `checks/certtransport/` already searched with multipliers of degree $D-2$ for every reduced generator. Its column "$D_{\rm down}$" is therefore the weighted degree, which explains the equality reported there.

**Relation to Macaulay matrices, Gröbner bases and Polynomial Calculus.**
- *Search versus transport.* A degree-$D$ certificate search is a linear system, the Macaulay matrix. Upstairs it has $m\,N_{D-2}(n)+m\,N_{D-1}(n)$ unknowns, where $N_k(n)=\sum_{i\le k}\binom ni$. By Theorem 5.5d the same degree is decided downstairs with $m\,N_{D-2}(n-r)$ unknowns, and the certificate is then lifted. In the experiments below, the unknowns at degree 2 drop from 120–196 to 9–14.
- *Gröbner bases.* Reduction modulo the linear part $\{x_p+e_p\}$ of a Gröbner basis is exactly the substitution of Theorem 5.5d. The recorded quotients of that reduction are the multipliers $H_{p,j}$.
- *Polynomial Calculus.* PC derivations transform in the same way, line by line, under the homomorphisms of Theorem 5.5c.

These are statements about this construction. No degree lower or upper bound for general instances is asserted.

**Computational check (evidence, not proof).** The program in `checks/certtransport/` (Rust, exact Boolean-ring arithmetic) does the following for each instance:
1. computes downstairs certificates by Macaulay elimination;
2. lifts them by Theorem 5.5d;
3. verifies the lifted identity symbolically;
4. for $n\le12$, compares the lifted degree with a direct upstairs Macaulay search.

| Instances | Count | Lifted identity verified | $D_{\rm lifted}=D_{\rm down}$ | Agrees with direct upstairs degree | Free dim. (median) | Unknowns at $D=2$: down / up |
|---|---|---|---|---|---|---|
| $F_8$ | 1 | yes | yes ($2$) | yes | 3 | 7 / 70 |
| $n=10,m=10$ | 15 | 15/15 | 15/15 | 15/15 | 1 | 10 / 120 |
| $n=12,m=12$ | 15 | 15/15 | 15/15 | 15/15 | 1 | 12 / 168 |
| $n=12,m=9$ | 12 | 12/12 | 12/12 | 12/12 | 3 | 9 / 126 |
| $n=14,m=10$ | 12 | 12/12 | 12/12 | — | 4 | 10 / — |
| $n=18,m=13$ | 12 | 12/12 | 12/12 | — | 5 | 13 / — |

In this random model every refuted instance already had a degree-2 certificate, so the table confirms exactness of the transport but not its behaviour at higher degree. The downstairs search used multipliers of degree $D-2$ for every reduced generator, so $D_{\rm down}$ in this table is the weighted degree of Definition 5.5j.

### 5.6. Constructive Gröbner-free elimination and ideal compensation

This subsection collects the algebraic elimination results of the research record after 19 November 2026 and finishes them in the ring $B_n=\mathbb F_2[x_1,\dots,x_n]/(x_i^2+x_i)$ of §5.5. It covers ideal intersection, elimination, witness reconstruction, certificate transport, reuse and explicit work bounds. Everything takes place in $B_n$. Nothing requires a Gröbner basis of $I_F$ or a full Macaulay matrix.

**Recovered results.** The table lists what is reused. These results are not proved again here.

| Source | Content | Status |
|---|---|---|
| T52 §1–§2, §7 | Functional quantifier elimination over $\mathbb F_3$ by summing over the affine fibre parameters. The degree bound is $e^\*=m-2d+2r$. Correction §1′ adds the input-only rows. | Proved on paper, author-checked |
| T53 §1 | Formal (coefficientwise) functional QE is VNP-complete. On Boolean points the same polynomial is a polynomial-time function. | Proved on paper |
| T54 Thm 1.1 | $\{x_i^p-x_i\}$ is a Gröbner basis (coprime leading terms). The homogenisation is the Rees algebra of the degree filtration. | Standard |
| T141 §1 | $\exists a\,\forall i\,q_i=0\iff\forall i,j\;u_iv_j=0$. In $\mathbb F_2[a,y]$, $u_iv_j=(1+a)v_jq_i+au_iq_j+(a^2+a)(u_iu_j+v_iv_j)$. Also $U\!\cdot\!V$ compression and the lift $a^\*=\bigvee_iu_i$. | Lean (`C_T141`, `PNPBridge.t141_lift`) |
| T141 §3 | Projection mechanisms on scopes of size $\le w$ are simulated by Polynomial Calculus in degree $\le w+1$. | Proved on paper |
| T142 | Adaptive self-completion check (merged into T141 §4). | Script plus output |
| T277 | Simultaneous elimination $\exists x\,\forall i\,(x+a_i)m_i=0\iff\forall i,j\;m_im_j(a_i+a_j)=0$ with witness $x^\*=\bigvee_im_ia_i$. Obstruction 277.5: eliminating a fixed variable can leave the class of rank-$\le2$ generators. | Lean (`simultaneous_elim`, `no_rank_two_closure`) |
| T278 | Aggregated elimination is the Shannon rule $\exists x\,G(x)=0\iff G(0)G(1)=0$. | Lean (`shannon`, `aggregated`) |
| T279 | Exactness of iterated elimination; witness with one evaluation per variable; cost $\le(3n+1)M$ if every stage costs $\le M$. | Lean (`elimAll_sat`, `wit_sat`, `runCost_le`) |
| T281–T283 | Factorised elimination: polynomial if and only if the nesting depth is $O(\log N)$ (for `facRep`). Shared-DAG identities. Polynomial sharing fails for the purely syntactic DAG. | Lean (`poly_of_logdepth`, `not_polyShared`) |

New in this subsection: the idempotent normal form (Lemma 5.6a), the intersection law (Lemma 5.6b), the proof that elimination equals intersection by CRT splitting (Theorem 5.6c), the certificate product (Proposition 5.6e), canonical reuse and the bucket bounds (Theorem 5.6f), and the integration theorem (Theorem 5.6h). The new results are formalised in `lean/PNP_GroebnerElimination.lean`.

**Lemma 5.6a (idempotent normal form).** Every finitely generated ideal $I=\langle g_1,\dots,g_m\rangle$ of $B_n$ is principal:
$$I=\langle e_I\rangle,\qquad e_I=g_1\vee\dots\vee g_m=1+\prod_k(1+g_k).$$
1. The idempotent generator is unique: $\langle e\rangle=\langle f\rangle$ with $e^2=e$, $f^2=f$ implies $e=f$.
2. $f\in I$ if and only if $f(1+e_I)=0$.
3. $f\equiv g\pmod I$ if and only if $f(1+e_I)=g(1+e_I)$. So $\mathrm{NF}_I(f)=f\,(1+e_I)$ is a complete normal form, obtained with one multiplication.
4. $\dim_{\mathbb F_2}B_n/I=|Z(I)|$. Consequently, for every monomial order, the reduced Gröbner basis of $I+\langle x_i^2+x_i\rangle$ in $\mathbb F_2[x]$ has exactly $|Z(I)|$ standard monomials.

Lean: `span_pair_or`, `span_or_list`, `idem_unique`, `normal_form`.

*Proof.*
- **Principality.** In a Boolean ring, $\langle a,b\rangle=\langle a+b+ab\rangle$. One inclusion holds because $a=a(a+b+ab)$, using $a^2=a$ and $2ab=0$; the case of $b$ is symmetric. The other inclusion holds because $a+b+ab\in\langle a,b\rangle$. Induction over the generators completes the proof.
- **Item 1.** $e=rf$ gives $ef=e$, and $f=se$ gives $fe=f$, so $e=f$.
- **Items 2 and 3.** $\langle e\rangle$ is the kernel of $f\mapsto f(1-e)$: if $f=re$ then $f(1-e)=r(e-e^2)=0$; conversely, if $f(1-e)=0$ then $f=fe$.
- **Item 4.** $B_n$ is the ring of all functions $\{0,1\}^n\to\mathbb F_2$ (Lemma 5.5a). Under this identification $I=\langle e_I\rangle$ is the set of functions vanishing on $Z(I)=\{e_I=0\}$. Hence $B_n/I\cong\mathbb F_2^{Z(I)}$. Since $\{x_i^2+x_i\}$ is a Gröbner basis (T54 Thm 1.1), the standard monomials of the full ideal form an $\mathbb F_2$-basis of $\mathbb F_2[x]/(I+\langle x_i^2+x_i\rangle)\cong B_n/I$.

$\square$

Item 4 locates the cost of the Gröbner route exactly. The reduced Gröbner basis of a satisfiable instance lists one standard monomial per solution; the lex-game description of these monomials is [FRR06]. Instances with exponentially many solutions, including easy ones, therefore have exponentially large Gröbner bases. The idempotent $e_I$ instead has a circuit with $m$ gates beyond the generators.

**Lemma 5.6b (intersection of ideals is the product).** For idempotents $e,f$ in any commutative ring, $\langle e\rangle\cap\langle f\rangle=\langle ef\rangle$ (`inter_idem`). In $B_n$ this gives
$$\langle u_i\rangle_i\cap\langle v_j\rangle_j=\langle U\rangle\cap\langle V\rangle=\langle UV\rangle=\langle u_iv_j\rangle_{i,j},\qquad U=\bigvee_iu_i,\ V=\bigvee_jv_j.$$

*Proof.*
- **The inclusion $\supseteq$** holds because $ef\in\langle e\rangle$ and $ef\in\langle f\rangle$.
- **The inclusion $\subseteq$.** If $x=re=sf$, then $xf=sf^2=x$. Hence $x=ref\in\langle ef\rangle$.
- **The equality $\langle UV\rangle=\langle u_iv_j\rangle$.** The last ideal is generated by $\bigvee_{i,j}u_iv_j$, by Lemma 5.6a. Pointwise, this OR equals $\bigl(\bigvee_iu_i\bigr)\bigl(\bigvee_jv_j\bigr)$. By Lemma 5.5a the pointwise identity holds in $B_n$.

$\square$

Lemma 5.6b is the exact *Boolean compensation of an intersection*. The intersection of two ideals needs no syzygy computation, which is the Gröbner method of [CLO15, §4.3]. A single product of the two idempotents suffices, of circuit size $|U|+|V|+1$.

**Theorem 5.6c (elimination is intersection).** Let $q_i\in B_{n+1}=B_n[a]$, $u_i=q_i|_{a=0}$, $v_i=q_i|_{a=1}$, $I=\langle q_i\rangle$ and $Q=\bigvee_iq_i$. Then
$$I\cap B_n=\langle u_i\rangle\cap\langle v_i\rangle=\langle u_iv_j\rangle_{i,j}=\langle Q|_{a=0}\cdot Q|_{a=1}\rangle.$$
The witness is $a^\*=U=Q|_{a=0}$. If $y\in Z(I\cap B_n)$, then $(a^\*(y),y)\in Z(I)$.

Lean: `elim_inter`, `elim_principal`; the lift is `PNPBridge.t141_lift`.

*Proof.*
- **Splitting.** The elements $a$ and $1+a$ are complementary orthogonal idempotents. Hence $f\mapsto(f|_{a=0},f|_{a=1})$ is an isomorphism $B_n[a]\cong B_n\times B_n$ (Chinese remainder theorem). The inverse is $(f_0,f_1)\mapsto(1+a)f_0+af_1$.
- **Elimination as intersection.** This isomorphism maps $\langle Q\rangle$ to $\langle U\rangle\times\langle V\rangle$, and it maps $B_n$ onto the diagonal. An element $f$ of the diagonal lies in $\langle U\rangle\times\langle V\rangle$ if and only if $f\in\langle U\rangle\cap\langle V\rangle$. Lemma 5.6b then gives the remaining equalities.
- **Witness.** Let $y\in Z(I\cap B_n)$, so $U(y)V(y)=0$. If $U(y)=0$, put $a=0$: then all $q_i=u_i$ vanish. If $U(y)=1$, then $V(y)=0$; put $a=1$: then all $q_i=v_i$ vanish.

$\square$

This proof does not use zero sets. It sharpens Theorem 5.5h(1) and T141 §1. In $B_n[a]$ the correction term $(a^2+a)(u_iu_j+v_iv_j)$ of T141 vanishes. The upward multiplier is the idempotent selector identity
$$UV=(1+a)\,V\,Q+a\,U\,Q,\qquad Q=(1+a)U+aV \qquad(\texttt{selector\_idem}),$$
which is the one-generator form of Theorem 5.5h(2). Theorem 5.6c is the algebraic form of Davis–Putnam variable elimination [DP60] and of forgetting [DM02]. In ideal form it is the Shannon rule of T278.

**Corollary 5.6d (recursive elimination and reconstruction).** Eliminate $a_1,\dots,a_k$ in this order. Set $E_0=e_I$ and $E_t=E_{t-1}|_{a_t=0}\cdot E_{t-1}|_{a_t=1}$. Then:
1. $I\cap B_{n-k}=\langle E_k\rangle$, and $E_k=\prod_{\sigma\in\{0,1\}^k}e_I|_{a=\sigma}$.
2. **Witness.** For $y\in Z(E_k)$, set, in reverse order,
$$a_t^\*=E_{t-1}|_{a_t=0}\bigl(a^\*_{<t},y\bigr)\qquad\text{for }t=k,\dots,1.$$
Then $(a^\*,y)\in Z(I)$. The reconstruction makes one evaluation of a stored idempotent per eliminated variable.
3. **Decision.** $I=B_n$, that is, the instance is UNSAT, if and only if $E_n=1$ after all $n$ variables are eliminated.

*Proof.* Apply Theorem 5.6c $k$ times. For items 1 and 2 this is induction on $t$, as in T279 `elimAll_sat` and `wit_sat`. Item 3 holds because $B_0=\mathbb F_2$ and $Z(I)=\varnothing$ if and only if $e_I=1$. $\square$

**Proposition 5.6e (certificate product and transport across elimination).**
1. *Down.* Restricting a certificate $\sum_ig_iq_i=1$ in $B_n[a]$ gives $\sum_ig_i|_0u_i=1$ and $\sum_ig_i|_1v_i=1$. Their product
$$\sum_{i,j}(g_i|_0\,g_j|_1)\,u_iv_j=1$$
is a certificate for the pairwise generators of $I\cap B_n$ (`cert_product`). Its degree is at most $D_0+D_1\le2D$, and its size is at most the product of the two sizes.
2. *Up.* A certificate for $I\cap B_n$ in the generators $u_iv_j$ lifts to $I$ by Theorem 5.5h(2), with degree $+1$. In the single generator $UV$ it lifts by `selector_idem`.

*Proof.* Restriction is a ring homomorphism (Theorem 5.5c). The product identity is `Finset.sum_mul_sum`. $\square$

Item 1 explains why a recursive downward transport of certificates is not used. Over $k$ eliminations the degree can double at every step. Only the upward direction is iterated; its cost is Corollary 5.5i plus one degree per elimination step.

**Theorem 5.6f (Gröbner-free bucket elimination: exactness, reuse and explicit bounds).** Fix an elimination order $\pi$.
- Keep a list of idempotent generators. Each generator is stored as a truth table on its *scope*, the set of variables on which it depends.
- To eliminate $a_t$:
  1. Collect the bucket $\mathcal B_t$ of generators whose scope contains $a_t$.
  2. Replace the bucket by $G_t=\bigvee\mathcal B_t$, on the scope $S_t=\bigcup\mathcal B_t$.
  3. Add the derived generator $G_t|_{a_t=0}\,G_t|_{a_t=1}$, on $S_t\setminus\{a_t\}$.
  4. Store $G_t$ for reconstruction.
- Let $W_\pi=\max_t|S_t|$ be the induced width of the primal graph plus one.

Then:
1. **Exactness.** By Lemma 5.6a, $I$ equals the ideal generated by the bucket and the remaining generators. Generators not containing $a_t$ lie in $B_{n-t}$. Theorem 5.6c applied to the bucket alone therefore gives $I\cap B_{n-t}$ exactly. The witness is Corollary 5.6d(2) with $E_{t-1}$ replaced by $G_t$.
2. **Degree.** Every derived generator has multilinear degree at most $W_\pi-1$. The whole run is simulated by Polynomial Calculus in degree $\le W_\pi+1$ (T141 §3), so $I$ has a PC refutation of that degree whenever it is UNSAT.
3. **Size and work.** Each generator, original or derived, enters exactly one bucket, so $\sum_t|\mathcal B_t|\le m+n$. The stored tables have $\sum_t2^{|S_t|}\le n\,2^{W_\pi}$ entries. Computing $G_t$ takes $|\mathcal B_t|\,2^{|S_t|}$ table look-ups. The derived product takes $2^{|S_t|}$ operations. In total this is $O\bigl((m+n)\,W_\pi\,2^{W_\pi}\bigr)$ bit operations, where the factor $W_\pi$ is for index arithmetic. Over $\mathbb F_2$ every arithmetic operation is one bit operation, so the total bit complexity coincides with this bound. Witness reconstruction takes $O(n\,W_\pi)$ further bit operations.
4. **Reuse without recomputation.** By Lemma 5.6a(1), the pair (scope, truth table) is a canonical key of the ideal it generates. A derived generator whose key has been seen before generates an ideal that is already in the list, so it can be dropped. Likewise a stored idempotent can be shared by later runs, such as the branches of §10.5c or the commitments of §11.9a. Each such run shares the same scope ideals without recomputing them. This is sound because equal keys mean equal ideals; it never merges unequal ideals.
5. **Comparison.**
   - The reduced Gröbner basis has $|Z(I)|$ standard monomials (Lemma 5.6a(4)).
   - The degree-$(W_\pi+1)$ Macaulay matrix has $m\,N_{W_\pi-1}(n)$ unknowns, where $N_k(n)=\sum_{i\le k}\binom ni$ as in §5.5. These are the multipliers of the $m$ quadratic generators.
   - The bucket run stores at most $n\,2^{W_\pi}$ bits.

   For $W_\pi=O(\log N)$ all three are polynomial, but only the bucket run is polynomial independently of $|Z(I)|$.

*Proof.* Items 1 and 3 follow from the construction and Theorem 5.6c. For item 2, a function on a scope $S$ has multilinear degree at most $|S|$; the derived scope is $S_t\setminus\{a_t\}$. The PC simulation is T141 §3. Item 4 is Lemma 5.6a(1). Item 5 is a count. $\square$

The literature's bucket elimination [Dec99] has the same time bound $n\,2^{W_\pi}$ for relational tables. Theorem 5.6f adds three things to it: the ideal-theoretic exactness statement, the canonical reuse key and the transport of certificates. The connection between Gröbner computations and PC refutations is that of [CEI96].

**Proposition 5.6g (affine compensation commutes with elimination).** Let $\phi$ be the substitution of Theorem 5.5d that eliminates the affine generators by their pivots. Let $\psi$ be the ring homomorphism of a polar contraction (Theorem 5.5g), or the quotient map of an observational quotient (Theorem 5.5c). Then:
1. Elimination on the residual, followed by the explicit lift of $\phi$ or $\psi$, computes the same decision and a valid witness of $I_F$.
2. Certificates transport by Corollary 5.5i.
3. The bucket bound of Theorem 5.6f applies with $n$ replaced by the residual dimension $f=n-\operatorname{rank}$ and $W_\pi$ by the residual width $W^{\rm res}_\pi$.

*Proof.* Ring homomorphisms commute with restriction to $a=0,1$, so they commute with the operation $Q\mapsto Q|_0Q|_1$ of Theorem 5.6c. Pivot substitution is an isomorphism onto $B_f$ modulo the affine generators (Theorem 5.5d). $\square$

Compensation lowers $n$ exactly. It does not necessarily lower $W$: substituting pivots can make the affine forms in the quadratic generators denser. The order of the two operations is therefore a choice; the computation below measures both orders.

The rank-two closure is not exact under elimination of a fixed variable (T277, obstruction 277.5). Eliminating $x$ from $xy_0=0$, $(x+y_2)y_1=0$ yields $y_0y_1y_2=0$, which no conjunction of affine equations or affine pairs defines. Hence the idempotent bucket form of Theorem 5.6f, which is closed under elimination, is the correct representation for exact elimination. A product-generated (rank-$\le2$) representation can be used only for the steps that preserve it: pivots, polar contraction, and the selector projection of Theorem 5.5h.

**Remark (summation versus existence).** For a functional encoding, with at most one extension per input, elimination can also be done by summation. Over $\mathbb F_2$, $\sum_{z}\prod_i(1+q_i(x,z))$ equals the number of extensions modulo $2$, and on functional fibres this is the existence indicator. Over $\mathbb F_3$, T52 obtains the degree bound $e^\*=m-2d+2r$ by summation. The result is exact only on Boolean points. Read formally, coefficient by coefficient, the summation polynomial is VNP-complete (T53 §1). Theorem 5.6c avoids this because it works in $B_n$, where elements are functions and equality is pointwise.

**Theorem 5.6h (integration with the recursive exchange and compensation algorithm).** In the integrated algorithm of §12.3, the residual witness call may be answered by bucket elimination on the residual of Proposition 5.6g. This gives
$$E_{\rm ext}\le\min\Bigl(E_{\rm ext}^{\S12.3},\;O\bigl((m+f)\,W^{\rm res}_\pi\,2^{W^{\rm res}_\pi}\bigr)\Bigr).$$
The output includes the exact decision, a witness when the instance is satisfiable, and a PC refutation of degree $\le W^{\rm res}_\pi+1$ when it is not. That refutation is transported to $I_F$ with the degree bound of Corollary 5.5i.
- **Polynomial regime.** If $W^{\rm res}_\pi=O(\log N)$ for an order $\pi$ computable in polynomial time, the integrated algorithm runs in polynomial time on that instance, with witness and certificate.
- **Reuse.** Across the branches of §10.5c and the commitments of §11.9a, stored scope idempotents are reused by Theorem 5.6f(4). The branches only add affine commitments, which are pivots. So a scope ideal that is untouched by a branch is not recomputed.

*Proof.* Theorem 5.6f gives the bound and Proposition 5.6g gives the transport. The minimum is taken by running both evaluators with interleaved steps, as in §12.12. $\square$

**Scope of Theorem 5.6h.**
- The width is bounded only under the stated hypothesis.
- On the expander gadget family T138, every run of a projection mechanism of this kind has $W=\Omega(N)$ (T141 §3, via the PC degree lower bound of [AR03]).
- A polynomial-size shared DAG without semantic simplification is ruled out in Lean (T283, `not_polyShared`).
- Elimination on compact DAGs with simplification and partial elimination with extension variables are not covered by these results (T141 §3, open items (a) and (b)).

**Computational check (evidence, not proof).** The program `checks/groebelim/` (Rust; output in `run-2026-12-06.out`) generates random positive Exact-One instances with 10 instances per row. It encodes each instance as $x_a+x_b+x_c=1$ together with $x_ax_b=x_ax_c=x_bx_c=0$, and then:
1. eliminates the affine rows by pivots (Proposition 5.6g);
2. runs Theorem 5.6f on the residual with a min-degree order;
3. reconstructs and verifies the witness;
4. compares the decision with bucket elimination on the original clause tables and, for $n\le22$, with brute force, which also gives $|Z|$, the number of Gröbner standard monomials.

The column "Macaulay unknowns" is $3m\,N_{W-1}(f)$, for degree $W+1$ on the residual.

| $n$ | $m$ | $f$ (med.) | $W^{\rm res}$ med./max | $W^{\rm orig}$ med./max | table entries (med.) | decisions agree | witnesses verified | $\lvert Z\rvert$ = Gröbner std. monomials (med.) | Macaulay unknowns (med.) |
|---|---|---|---|---|---|---|---|---|---|
| 18 | 10 | 8 | 4 / 6 | 4.5 / 6 | 36 | 10/10 (brute force 10/10) | 10/10 | 48 | $2.8\cdot10^3$ |
| 18 | 12 | 6 | 3.5 / 4 | 5 / 6 | 24 | 10/10 (10/10) | 9/9 | 11 | $1.2\cdot10^3$ |
| 22 | 13 | 9 | 4 / 6 | 4 / 7 | 33 | 10/10 (10/10) | 7/7 | 48 | $5.1\cdot10^3$ |
| 22 | 15 | 7 | 4 / 4 | 5 / 6 | 29 | 10/10 (10/10) | 6/6 | 12 | $2.9\cdot10^3$ |
| 30 | 18 | 12 | 4.5 / 6 | 5.5 / 6 | 74 | 10/10 | 8/8 | — | $3.0\cdot10^4$ |
| 40 | 24 | 16 | 6 / 9 | 6 / 8 | 154 | 10/10 | 8/8 | — | $5.0\cdot10^5$ |
| 60 | 36 | 24 | 9 / 11 | 8 / 10 | 1827 | 10/10 | 10/10 | — | $1.4\cdot10^8$ |
| 80 | 48 | 32 | 11 / 17 | 9 / 13 | 7704 | 10/10 | 10/10 | — | $1.5\cdot10^{10}$ |

*What the table shows.*
- All 80 decisions are correct. All witnesses of satisfiable instances verify.
- Compensation reduces the number of variables by about 60%.
- The residual width is smaller than the original width for $n\le30$ and larger for $n\ge60$. Hence the order of compensation and elimination matters, as stated after Proposition 5.6g.
- The bucket tables stay four to six orders of magnitude below the Macaulay matrix at the same degree.
- In this random model no derived generator recurred, so the reuse counter was $0$. Reuse matters across branches (Theorem 5.6h), not inside one run.
- The widths grow with $n$. The data do not support a logarithmic bound and do not refute one.

### 5.7. Compressed ideal elimination in feature space and tensor compensation

§5.6 performs exact elimination on truth tables over the *variables* of a bucket. The cost there is $2^{W}$. This subsection performs the same ideal operations on compact representations, without expanding an idempotent into its algebraic normal form and without tables over variables. The tables live on the space of *independent linear features* of the generators. The cost is then exponential only in the feature rank $r$, and with minimisation only in the Fourier dimension $r^\*\le r$. These can be far smaller than the number of variables involved.

**Recovered results used here.** The results below are not proved again.

| Source | Content used |
|---|---|
| Prop. 4.6 and the operators $\mathcal E_U,\mathcal A_U$ of §4.5 | Tensor cancellation $M_n=M^{\otimes n}$, $M_n^2=I$; existential and universal projection along a subspace $U$ |
| Thm. 5.5c–5.5e, Lemmas 5.6a–5.6b, Thm. 5.6c | Homomorphic transport, observational and tensor quotients, idempotent normal form, intersection law, elimination = intersection |
| Thm. 7.1, Prop. 7.2 | Rank-additive factor decomposition; interface tables of dimension $\lambda=\dim(U_A\cap U_B)$ |
| Thm. 7.9, 7.10; T76 §4 | Observation-preserving quotient $CD=MC$ iff $\ker C\subseteq\ker CD$; observable rank $\operatorname{rank}(V^{\mathsf T}U)$ |
| Prop. 7.7; T270 Thm 270.2 | Effective-support law: work is charged to the transformed support, not to the formal dimension |
| Consolidation COST-COMPENSATION §7 (owner, checked) | Conditional block elimination over linear clauses via the circuits of the row matroid |
| T283, `not_polyShared`; COST-COMPENSATION §5 | Purely syntactic DAG sharing is not polynomial. With semantic node equality, cofactor-based elimination costs at least the OBDD width. |

**Definition 5.7a (feature representation of an idempotent).**
- A *compressed idempotent* is a pair $(\Phi,G)$, where:
  - $\Phi=(\varphi_1,\dots,\varphi_r)$ are linearly independent linear forms in the current variables;
  - $G:\mathbb F_2^r\to\mathbb F_2$ is a table.
- It represents $e=G\circ\Phi\in B_n$. Affine constants are absorbed into $G$.
- A *compressed ideal* is a finite list of compressed idempotents, called factors. It represents the sum of their ideals, that is, $e_I=\bigvee_k G_k\circ\Phi_k$ (Lemma 5.6a).
- Its size is $\sum_k\bigl(r_k(n+1)+2^{r_k}\bigr)$ bits.

A product generator $q=\ell k$ is a factor of rank $r\le2$, however many variables $\ell$ and $k$ involve. The ANF of an idempotent can be exponentially longer than its factor list. For example, $\prod_i(1+x_i+y_i)$ has $3^n$ monomials (T141 §2), but its violation idempotent is the list of $n$ rank-one factors $1+x_i+y_i$.

**Theorem 5.7b (ideal operations without expansion).** Let $(\Phi,G)$ have rank $r$. All of the following are exact on the represented ideals.
1. *Sum of ideals.* Concatenate the factor lists (`sum_of_ideals`). Cost: none.
2. *Intersection and product.* $\langle G\circ\Phi\rangle\cap\langle H\circ\Psi\rangle=\langle (G\cdot H)\circ\Theta\rangle$, where $\Theta$ is a basis of $\operatorname{span}\Phi+\operatorname{span}\Psi$ and $G,H$ are re-expressed in it. The rank is $\dim(\operatorname{span}\Phi+\operatorname{span}\Psi)\le r_\Phi+r_\Psi$. Cost: $O((r_\Phi+r_\Psi)^2n)$ for the basis and $O(r_\Theta2^{r_\Theta})$ for the table.
3. *Affine substitution.* This covers restriction, the pivots of Theorem 5.5d and the quotients of Theorem 5.5e. Substitute into $\Phi$, re-basis, and absorb constants into the table. The rank does not increase. Cost: $O(r\,n^2)$ for the forms and $O(r2^r)$ for the table.
4. *Elimination of one variable.* Let $c=\Phi(e_a)\in\mathbb F_2^r$ be the column of $a$.
   - If $c=0$, the ideal does not involve $a$.
   - Otherwise
$$\langle G\circ\Phi\rangle\cap B_{n-1}=\langle G'\circ\Phi'\rangle,\qquad G'(z)=G(z)\,G(z+c),$$
where $G'$ is $c$-invariant and is stored on $\mathbb F_2^r/\langle c\rangle$, and $\Phi'$ is $\Phi$ with $a$ removed by a pivot. The rank becomes $r-1$ and the cost is $O(2^r)$.
   - *Witness:* $a^\*=G(\Phi(y)|_{a=0})$.
   - Lean: `elim_dir`, `elim_dir_inv`, `elim_witness`.
5. *Simultaneous elimination of a variable block $X$* with $|X|=b$. Let $C=\Phi(X)\subseteq\mathbb F_2^r$, of dimension $c\le\min(b,r)$. Then
$$\exists X\colon\ \ \langle G\circ\Phi\rangle\cap B=\langle(\mathcal A_CG)\circ\Phi'\rangle,\qquad\mathcal A_CG(z)=\prod_{u\in C}G(z+u).$$
It is computed by $c$ pairwise passes, at cost $O(c\,2^r)$, *independently of $b$* (`elim_dirs`). Witness: keep the $c$ intermediate tables. Recover $u\in C$ with $G(z+u)=0$ direction by direction, then solve $\Phi(x_X)=u$ by Gaussian elimination in $O(b\,r)$.

*Proof.*
- Item 1 is Lemma 5.6a.
- Item 2 is Lemma 5.6b; the tables are pulled back along the linear maps $\Theta\to\Phi$ and $\Theta\to\Psi$.
- Item 3 is Theorem 5.5c.
- For item 4, $\Phi$ is linear, so $\Phi(a,y)=\Phi(0,y)+a\,c$. Theorem 5.6c applied to $Q=G\circ\Phi$ gives $Q|_{a=0}Q|_{a=1}=G(z)G(z+c)$ with $z=\Phi(0,y)$. Invariance holds because $c+c=0$. On $\Phi(0,\cdot)$ choose a pivot $p$ with $c_p=1$ and replace $\varphi_j$ by $\varphi_j+c_j\varphi_p$ for $j\neq p$. These forms no longer contain $a$, and $G'$ is constant on the cosets of $\langle c\rangle$. The witness is that of Theorem 5.6c.
- Item 5 iterates item 4 over a basis of $C$, as formalised in `elim_dirs`. Directions of $X$ in $\ker\Phi$ do not change the table.

$\square$

**Theorem 5.7c (bucket elimination in feature space: $W$ replaced by $r$).** Run the bucket elimination of Theorem 5.6f with factors instead of variable tables.
- The bucket of $a$ is the set of factors whose forms contain $a$. It is merged by Theorem 5.7b(2) into one factor on the joint feature span, of rank $r_t$.
- The variable is then eliminated by Theorem 5.7b(4).
- The order chooses the variable of smallest joint rank.

Then:
1. *Exactness and witness.* The decision and witness are as in Theorem 5.6f and Corollary 5.6d.
2. *Ranks.* With $W_t$ the variable scope of the bucket,
$$r_t\le\min\Bigl(W_t,\ \sum_{k\in\mathcal B_t}r_k\Bigr),\qquad r_k\le2\text{ for product generators}.$$
3. *Work and memory.*
   - Time: $O\bigl(\sum_t(|\mathcal B_t|\,r_t\,2^{r_t}+|\mathcal B_t|\,r_t^2\,n)\bigr)$ bit operations.
   - Memory: $\max_t2^{r_t}+O(m\,r\,n)$ bits.
   - Witness reconstruction: $O(\sum_tr_tn)$.
4. *Observational meaning.* The merged table is the exact observation-preserving quotient (Theorem 7.9) of the bucket's idempotent with respect to the feature map $\Phi_t$. Directions in $\ker\Phi_t$ are invisible, and the number of variables involved does not enter the cost.

*Proof.* Items 1 and 4 are Theorem 5.7b together with Theorem 5.6f. The kernel of $\Phi_t$ lies in the kernel of the observation $G_t\circ\Phi_t$, which is Theorem 7.9 with $C=\Phi_t$. Items 2 and 3 are counts: merging $|\mathcal B_t|$ factors evaluates each on $2^{r_t}$ points after one basis change. $\square$

The table cost is exponential in $r_t$. Large structural dimensions — numbers of variables, scopes, densities of the affine forms — are irrelevant whenever the features they produce have small rank. In the computations below, instances with $W=120$ variables in one bucket are decided with $2^{\le16}$ table entries.

**Theorem 5.7d (minimal feature rank equals Fourier dimension; canonical form).** For $G:\mathbb F_2^r\to\mathbb F_2$ let
$$K=\{k: G(z+k)=G(z)\ \forall z\}$$
be its space of linear structures. It is a subspace (`structures_add`), and
$$K=\bigl(\operatorname{span}\operatorname{supp}\widehat{(-1)^G}\bigr)^{\perp}.$$
1. *Minimality.* $e=G\circ\Phi$ factors through $\Phi^\*=\Phi\bmod K$, of rank $r^\*=\dim\operatorname{span}\operatorname{supp}\widehat{(-1)^G}=r-\dim K$. No linear feature map of smaller rank represents $e$.
2. *Canonical form.* The pair consisting of the reduced row echelon basis of $\operatorname{span}\Phi^\*$ and the table in that basis is a canonical form of the ideal $\langle e\rangle$.
3. *Cost.* $O(r^22^r)$ bit operations: one Walsh–Hadamard transform $H^{\otimes r}$ with $(r+1)$-bit integers, a Gaussian elimination over the support, and $\dim K$ quotient passes.

*Proof.*
- **Subspace.** Closure under addition is `structures_add`; $0\in K$.
- **Fourier characterisation.** For $f=(-1)^G$, $f(z+k)=f(z)$ for all $z$ if and only if $\hat f(u)(-1)^{u\cdot k}=\hat f(u)$ for all $u$, that is, if and only if $k\perp\operatorname{supp}\hat f$.
- **Minimality.** If $e=H\circ\Psi$ with $\Psi$ linear, then $\ker\Psi$ is contained in the space of linear structures of $e$ on the variable space. That space is $\Phi^{-1}(K)$. Hence $\operatorname{rank}\Psi\ge n-\dim\Phi^{-1}(K)=r-\dim K$, with equality for $\Phi^\*$.
- **Canonical form.** The annihilator of the linear structures of $e$ is the unique minimal feature span. Its reduced echelon basis is unique, and $e$ determines the table in that basis. By Lemma 5.6a(1), $e$ determines the ideal and conversely.
- **Cost.** $H^{\otimes r}$ factorises into $r$ layers of $2^{r-1}$ butterflies. This is the same Kronecker factorisation as in Proposition 4.6.

$\square$

**Theorem 5.7e (semantic compression with executable certificates).** Hash-cons compressed idempotents on their canonical form (Theorem 5.7d(2)).
1. Two nodes are merged if and only if they generate the same ideal.
2. *Equality certificate:* the common canonical form. Checking it costs $O(r\,n+2^r)$.
3. *Inequality certificate:* a point $z$ where the canonical tables differ, together with a preimage $y$ with $\Phi^\*(y)=z$, obtained by Gaussian elimination. Checking it is one evaluation of each idempotent.

This sharing is semantic. It identifies, for example, every syntactically different expression of the same elimination ideal. It therefore lies outside the syntactic model refuted in T283, where substitution is performed without simplification. The number of merged nodes is at most the number of elimination and merge steps. The cost lies in the tables, bounded by Theorem 5.7c.

*Proof.* Theorem 5.7d(2) and Lemma 5.6a(1). $\square$

**Theorem 5.7f (tensor compensation of ideal generators).**
1. *Independent factors are never multiplied out.* Suppose the factors split into groups whose feature spans $U_1,\dots,U_s$ form a direct sum in the dual space. Then the satisfaction indicator $1+e_I$ is the tensor product $\bigotimes_i(1+e_i)$ on $\bigoplus_iU_i^\*$. Eliminating a direction touches exactly the groups whose spans contain forms involving it, and only these are merged. The table cost is $\sum_i2^{r_i}$, not $2^{\sum_ir_i}$ (Theorem 7.1).
2. *Interface reduction.* Suppose the elimination ideal of a group $A$ depends on the remaining variables only through forms in an interface space $I$, for example $U_A\cap O$ as in §7.1. Then minimisation (Theorem 5.7d) returns a factor of rank $\le\dim I$. This is the ideal-theoretic form of the interface tables of Proposition 7.2: the exponent is $\lambda=\dim I$, and the reverse witness map is the stored table of the merged bucket.
3. *Cancellation of transforms.* The only transform used is $H^{\otimes r}$ on a stored table of size $2^r$. Conversions between truth table and ANF, $M_n$ of Proposition 4.6, are never performed. Pairs of a transform and its inverse cancel symbolically. Only the support of the transformed table is retained, as in the effective-support law (Proposition 7.7, Theorem 270.2).

*Proof.*
1. Rank additivity makes the joint feature map a product of the group maps, and Theorem 5.7b(4) changes only the factors whose $c$-column is nonzero.
2. Theorem 5.7d(1) applied to the derived factor.
3. By construction.

$\square$

**Theorem 5.7g (certified simultaneous elimination by circuits).** This is the recovered linear-clause form, here stated as an ideal identity. Let a block $X$ occur only in guarded affine generators
$$g_i(y)\,\bigl(a_i\!\cdot\!X+v_i(y)\bigr),\qquad i=1,\dots,p,$$
with $g_i$ and $v_i$ affine, and let $\rho=\operatorname{rank}\{a_i\}$. Then
$$\langle\text{these generators}\rangle\cap B_y=\Bigl\langle\ \prod_{i\in C}g_i(y)\cdot\sum_{i\in C}v_i(y)\ :\ C\text{ a circuit of }\{a_i\}\Bigr\rangle.$$
- Each new generator is a product of at most $|C|+1\le\rho+2$ affine forms, hence a factor of rank $\le\rho+2$.
- There are at most $\sum_{k\le\rho+1}\binom pk$ new generators, independently of $|X|$.
- *Certificate:* the circuit indicator $\lambda_C$ with $\lambda_CA=0$.
- *Witness:* for $y$ in the zero set, solve the active subsystem $\{a_iX=v_i(y):g_i(y)=1\}$ by Gaussian elimination.

The class of products of affine forms is thus closed under this elimination.

*Proof.* Let $J(y)=\{i:g_i(y)=1\}$. A solution $X$ exists if and only if the active subsystem is consistent. This holds if and only if no $\lambda$ supported in $J(y)$ has $\lambda A=0$ and $\lambda\cdot v=1$. Over $\mathbb F_2$ the left kernel of $A_{J(y)}$ is spanned by the indicators of the circuits contained in $J(y)$. So an inconsistent $\lambda$ exists if and only if some circuit $C\subseteq J(y)$ has $\sum_{i\in C}v_i(y)=1$. That is exactly the non-vanishing of the stated generator at $y$. Lemma 5.5a converts this equality of zero sets into the equality of ideals. $\square$

For $|C|=2$ and a single variable, this is T277. Theorem 5.7g eliminates a block of any size at a cost governed by $\rho$, without tables, and complements Theorem 5.7c when the rows of the block have small rank.

**Theorem 5.7h (recursive closure and growth compensation).** Let $\mathcal C(r)$ be the class of compressed ideals all of whose factors have rank $\le r$.
1. *Closure.*
   - Sums, restrictions, pivots and quotients keep the class.
   - Elimination maps a merged bucket of rank $r_t$ to a factor of rank $\le r_t-1$.
   - Circuit elimination produces factors of rank $\le\rho+2$.
2. *Growth compensation rules.* Each rule is exact and constructive.
   - **(R1)** Minimise every new factor (Theorem 5.7d). This is canonical and idempotent.
   - **(R2)** Merge only buckets, never independent groups (Theorem 5.7f(1)).
   - **(R3)** Order eliminations by joint feature rank, not by scope.
   - **(R4)** Use Theorem 5.7g for blocks of small row rank.
   - **(R5)** Share canonical factors across steps and branches (Theorem 5.7e).
3. *Bounds for a run.* Let $R=\max_tr_t$ be the largest merged rank under the chosen order.
   - Time: $O\bigl(\sum_t|\mathcal B_t|\,(r_t2^{r_t}+r_t^2n)\bigr)$.
   - Memory: $O(2^{R}+m\,R\,n)$.
   - Bit complexity: the same as the time, since over $\mathbb F_2$ every table operation is a bit operation and the Walsh transform uses $(R+1)$-bit integers, adding a factor $O(R)$.
   - Witness: $O(\sum_tr_tn)$.

   With Theorem 5.6h this gives
$$E_{\rm ext}\le\min\Bigl(E_{\rm ext}^{\S12.3},\ O\bigl(\textstyle\sum_t|\mathcal B_t|\,(r_t2^{r_t}+r_t^2n)\bigr)\Bigr).$$
4. *Scope.*
   - Nothing here bounds $R$ in general.
   - The PC lower bound used in T141 §3 concerns mechanisms whose scopes are sets of variables. Feature-space elimination manipulates linear clauses, in the regime of resolution over linear equations [RT08, IS20], and that lower bound does not apply to it without a further argument. No statement in either direction is made here.

*Proof.* Items 1 and 3 collect Theorems 5.7b–5.7g. Item 2 lists their exact operations. $\square$

**Computational check (evidence, not proof).** The program `checks/compressedelim/` (Rust; output in `run-2026-12-06.out`) implements Theorems 5.7b–5.7d: feature-space buckets, pairwise elimination, Walsh minimisation, and witness reconstruction verified against all generators. It runs on two families, ten instances per row.
- *(A) Exact-One residuals* after pivot compensation, compared with the truth-table elimination of §5.6.
- *(B) Planted low feature rank:* $m$ products of random affine forms, all lying in the span of $R$ dense forms in $f$ variables. These are compared with brute force over $\mathbb F_2^R$.

| Family | $f$ | $W$ (truth table, med./max) | joint rank $r$ (med./max) | minimised $r^\*$ (med./max) | table entries (med.) | decisions agree | UNSAT | witnesses verified |
|---|---|---|---|---|---|---|---|---|
| A: $n=30,m=18$ | 12 | 5 / 7 | 4 / 5 | 3 / 4 | 57 | 10/10 | 0 | 10/10 |
| A: $n=40,m=24$ | 16 | 5.5 / 7 | 4 / 7 | 3 / 6 | 70 | 10/10 | 3 | 7/7 |
| A: $n=60,m=36$ | 24 | 7.5 / 12 | 6.5 / 7 | 5 / 6 | 279 | 10/10 | 0 | 10/10 |
| A: $n=80,m=48$ | 32 | 10 / 12 | 8 / 9 | 7 / 8 | 980 | 10/10 | 0 | 10/10 |
| A: $n=100,m=60$ | 40 | 12.5 / 15 | 9.5 / 12 | 8.5 / 11 | 2609 | 10/10 | 1 | 9/9 |
| B: $R=8,m=14$ | 60 | 60 (infeasible) | 8 / 8 | 7 / 7 | 508 | 10/10 | 0 | 10/10 |
| B: $R=10,m=18$ | 100 | 100 (infeasible) | 10 / 10 | 9 / 9 | 2039 | 10/10 | 0 | 10/10 |
| B: $R=12,m=22$ | 120 | 120 (infeasible) | 12 / 12 | 11 / 11 | 8180 | 10/10 | 0 | 10/10 |
| B: $R=16,m=30$ | 120 | 120 (infeasible) | 16 / 16 | 15 / 15 | 131064 | 10/10 | 0 | 10/10 |
| B: $R=10,m=40$ | 100 | 100 (infeasible) | 10 / 10 | 0 / 9 | 1024 | 10/10 | 9 | 1/1 |
| B: $R=14,m=60$ | 120 | 120 (infeasible) | 14 / 14 | 0 / 13 | 16384 | 10/10 | 10 | — |

*What the table shows.*
- **Correctness.** All 110 decisions agree with the reference, including 23 unsatisfiable instances. All 87 witnesses verify.
- **Family A.** On Exact-One residuals the feature rank is only 1–3 below the variable width, and minimisation removes about one more dimension. The gain there is modest.
- **Family B.** The truth-table method would need $2^{60}$–$2^{120}$ entries per bucket. The feature method needs $2^{R}$, with $R\le16$. This is the intended regime: structural dimension made computationally irrelevant by low feature rank.
- **Scope.** Whether Exact-One residuals admit orders, or combinations with Theorem 5.7g, that keep $R$ small is not answered by these data.
- **Random generator.** The first version of the generator used xorshift64. Its lowest bit is a linear function of the previous output, and this planted a common solution in every family-B instance. The run reported here uses splitmix64.

### 5.8. Independent algebraic reconstruction and constructive closure

This subsection develops six mechanisms A–F. Each is exact on its own and uses only the results it cites; none depends on a preferred elimination order, a single structural parameter or a particular branching rule. For each mechanism we state correctness, the domain on which it is complete, termination, work, representation size, bit complexity and witness or certificate recovery. At the end we determine which remaining costs of one mechanism another one removes, and which cost none of them removes. Throughout, *computational bound* means work performed on the given input; *representation bound* means the size of a symbolic object (a formal polynomial, an expanded certificate) that the algorithm never needs to materialise.

**Recovered results.** The following earlier results are used as established. They are not reproved here; the theory file is cited in brackets.

| Source | Result used |
|---|---|
| T48 §3, §8, §9 | Cancellation dichotomy: formal cancellation is coRP, Boolean cancellation coNP-complete, the normal form ⊕P-hard (Thm 3). Linear-size defect certificate $D^2-D=\sum Q_i(x_i^2-x_i)$ by reverse weight propagation (Thm 8.1). Certificate transfer between a circuit and its gate system in additive $O(s)$ (Thm 9.1, Prop 9.3), and to functional gadget encodings (Prop 9.4). Transfer is not construction (9.6). |
| T49 | Skolem normal form of correctness $R(G,x)(1-R(G,W(G)))=0$; correctness is never a formal identity (Lemma 3); black-box consequences algebrize (Lemma 4). |
| T52 §1′, §7–§10 | Functional QE over $\mathbb F_3$: $F_{\rm corr}=P\cdot\sum_{z}Q$ is $\pm1$ exactly on inputs with an extension when extensions are unique; $\deg F_{\rm corr}\le e^*=m-2d+2r$, subadditive. Selector degree theorem $\sigma G_w=\mathbf 1_D\,w(x,S(x))$. Hereditary 2-sparsity $|J|\le2r(J)$; saturated (tight) blocks are eliminated exactly in polynomial time by matroid partition (Thm 8.4, 9.1); the eliminated block is an affine function of the rest (Thm 10.1). |
| T53 | Formal functional QE is VNP-complete; its restriction to Boolean points is a polynomial-time function. Existential projection has degree $2^d$ in the extension values, counting has degree $1$ (Prop E1). |
| T54 | Rees algebra $R=\mathbb F_p[t,x]/(x_i^p-t^{p-1}x_i)$ is free over $\mathbb F_p[t]$ with the reduced monomial basis; $I^h=J$; saturation $g^h=t^{\deg g-\deg\bar f}\bar f^h$ (Lemma 1.2); graded QE $\sum_a{\rm ev}_a(Q)=(-t^2)^dC_Q$ (Thm 2.2); saturation is the obstruction and is ⊕P-hard in general (Thm 4.1, 4.2). |
| T55, T56 | Fibre-symmetry: invariants of the exact encoder–decoder pair do not distinguish selectors. Isolation weights: $P_x(a)=\sum_zR(x,z)\prod a_i^{z_i}$ over $\mathbb F_{2^r}$ is nonzero for all satisfiable $x$ for a fixed $a$ when $r=n+\lceil\log_2(m+1)\rceil+1$ (T56 §4(a)). |
| T141, T277–T283 | Exact projection, recursive elimination, extension variables, semantic compression (§5.6, §5.7). |
| T227, T229, T230, T234 | Self-completion by reduced products of affine hulls (steps $\le\sum d_i$), finite profile domains (steps $\le\sum(|D_j|-1)$), integral lattices (steps $\le d+\lfloor d\log_2(\sqrt d H)\rfloor$, membership by Hermite normal form), each with the least-fixed-point property; bidirectional closure; leak lemma (Möbius). The multi-field effect equals affine analysis over $\mathbb Z/6\mathbb Z$; the lattice also captures prime powers. |
| T258 | Exact-One as restricted subset sums: SAT $\iff b\in R_n$; stabilizer $H(R)$; saturation quotient with witness reconstruction (Thm 258.3); $2^{r-\dim H}\le|R_n/H|$ (Thm 258.5). |
| T268 §4 | Every polymorphism of the Exact-One relation $R_E$ is a projection (Prop 268.7). |
| T41 Thm T, D3 | Positive 1-in-3 is the affine ternary code $Ax=\mathbf1$ over $\mathbb F_3$ with no coordinate $2$; counting mod 3 is a 2-colouring count with parity. |

Two elementary identities in $B_n$ are used repeatedly. For a commitment $c=\ell+b$ (an affine form plus a constant) one has $(1+c)c=0$ (`compl_mul`). For a positive Exact-One clause, $(1+x_a)(1+x_b)(1+x_c)\equiv1+x_a+x_b+x_c$ modulo the three products; so the Exact-One ideal is generated by the pairwise products and the parity rows, as in §5.5.

#### 5.8A. Weighted algebraic deformation

**Definition 5.8a (weighted Rees certificate).** Let $R=\mathbb F_2[t,x_1,\dots,x_n]/(x_i^2-tx_i)$, graded by total degree with $\deg t=\deg x_i=1$. For a generator $q_j$ of weight $w_j\ge\deg q_j$ (Definition 5.5j) put $Q_j=t^{\,w_j-\deg q_j}q_j^h\in R_{w_j}$, where $q^h=t^{\deg q}q(x/t)$. Affine generators $L_r$ get weight $1$ and $L_r^h$. Write $\mathcal I^w=\langle Q_j,L_r^h\rangle\subseteq R$ and $\mathcal I^w_D$ for its degree-$D$ component.

**Theorem 5.8b (weighted degree is a graded membership index).**
1. A certificate $\sum_jg_jq_j+\sum_rh_rL_r=1$ in $B_n$ of weighted degree $\le D$ exists if and only if $t^D\in\mathcal I^w_D$.
2. $\mathcal I^w_D$ is the column space of the weighted Macaulay matrix of degree $D$ (Theorem 5.5n(1)) in the basis $t^{D-|\alpha|}x^\alpha$, $|\alpha|\le D$, of $R_D$; $\dim R_D=N_D(n)=\sum_{k\le D}\binom nk$.
3. $t\,\mathcal I^w_D\subseteq\mathcal I^w_{D+1}$. Hence $D_w=\min\{D:t^D\in\mathcal I^w\}$, the $t$-saturation index of $\mathcal I^w$ at the unit; $D_w\le n+\max_jw_j$ when the system is unsatisfiable.
4. Incremental closure: $\mathcal I^w_{D+1}=t\,\mathcal I^w_D+\sum_ix_i\,\mathcal I^w_D+\mathrm{span}\{Q_j:w_j=D+1\}$. The degree-$(D+1)$ system is obtained from the degree-$D$ one by these products; no earlier row is recomputed.

*Proof.* (1) By T54 Thm 1.1, $R$ is free over $\mathbb F_2[t]$ with basis $x^\alpha$, $\alpha\in\{0,1\}^n$, and $\rho:R\to B_n[t]$, $x_i\mapsto tx_i$, is injective. Given a certificate of weighted degree $\le D$, multiply each term $g_jq_j$ by the power of $t$ that brings $\deg g_j+w_j$ to $D$; the term becomes $t^{D-\deg g_j-w_j}g_j^hQ_j\in R_D$. The sum of the homogenised terms and $t^D$ have the same image under $\rho$ (both equal $t^D\cdot1$ after the reductions $x_i^2=x_i$, which $\rho$ realises as $x_i^2=tx_i$). By injectivity they are equal. Conversely set $t=1$: $R/(t-1)\cong B_n$, and a homogeneous combination of degree $D$ specialises to a certificate whose terms have $\deg g_j+w_j\le D$. (2) The degree-$D$ component of the ideal is spanned by the products of $Q_j$ with the monomials of $R_{D-w_j}$, i.e. the columns $\mu\tilde q_j$, $\deg\mu\le D-w_j$. (3) Multiplication by $t$ is graded of degree one. Termination: if the system is unsatisfiable, $1=1+\prod_j(1+q_j)=\sum_jq_j\prod_{k<j}(1+q_k)$ in $B_n$, and after multilinear reduction the multipliers have degree $\le n$; so $D_w\le n+\max_jw_j$. (4) $R_{D+1}=tR_D+\sum_ix_iR_D$, and the generators of degree $D+1$ are added. $\square$

**Proposition 5.8c (affine transports are graded).** In characteristic 2, if $a^2=ta$ and $b^2=tb$ in a commutative ring, then $(a+b)^2=t(a+b)$ (`t_idem`). Hence every homogenised affine form $\ell^h=\sum_{i\in S}x_i+\epsilon t$ satisfies the Rees relation, and every affine substitution $x_p\mapsto\ell_p^h$ extends to a graded $\mathbb F_2[t]$-algebra endomorphism of $R$. Consequently affine elimination, affine commitments and the observational quotients of Theorem 5.5e preserve $\mathcal I^w_D$ degree by degree, which is the graded form of Theorem 5.5l(2) and of the zero cost of affine steps in Theorem 5.5m. Absorption and polar contraction substitute quadratic expressions; they are graded only after the shift recorded in Theorem 5.5m.

*Proof.* $(a+b)^2=a^2+2ab+b^2=ta+tb$ since $2=0$. The constant $t$ itself satisfies $t\cdot t=t\cdot t$. A substitution respecting the relations $x_i^2=tx_i$ is a well-defined algebra map, and it sends degree-one elements to degree-one elements. $\square$

**What A establishes.** *Exactness:* Theorem 5.8b(1) both directions. *Completeness:* every unsatisfiable system is detected at some $D\le n+\max_jw_j$. *Work:* $\sum_{D\le D_w}{\rm Mac}_w(D,f)$ with ${\rm Mac}_w(D,f)=O\bigl((m\,N_{D-2}(f))^{\omega}\bigr)$ field operations over $\mathbb F_2$ (bit cost equal to operation count). *Size:* the certificate has at most $m\,N_{D-2}(f)$ multiplier monomials. *Witness:* none; A certifies refutation only. A adds no new bound: it identifies $D_w$ as a saturation index, explains why only the non-affine steps cost weighted degree, and makes incremental closure a graded filtration. It never divides by $t$, which is the step T54 Thm 4.2 shows to be ⊕P-hard in general.

#### 5.8B. Functional elimination by isolated linear contraction

Existential elimination multiplies idempotents (Theorem 5.6c). Linear elimination sums weighted extensions. T53 Prop E1 separates them: existence has degree $2^d$ in the extension values, the sum has degree 1. T52 makes the sum exact for *functional* encodings, and T56 makes any encoding functional with high probability by weights.

**Theorem 5.8d (isolated linear elimination; mixing with existential elimination).** Let $F$ be a positive Exact-One system on $n$ variables, $K=\mathbb F_{2^r}$, and $a\in K^n$. Put $P_F(a)=\sum_{z\in Z(F)}\prod_ia_i^{z_i}$.
1. $P_F$ is a multilinear polynomial with coefficients $0/1$ on distinct monomials; $P_F\not\equiv0\iff Z(F)\ne\emptyset$. For uniformly random $a$, $\Pr[P_F(a)=0\mid Z\ne\emptyset]\le n/2^r$.
2. $P_F(a)$ is a sum–product contraction: in any bucket or tree elimination the message of a subtree is the vector of weighted counts of its partial assignments, indexed by the separator state. Intermediate cancellations, including message entries equal to $0$, do not affect the exactness of the final value; such entries may be dropped.
3. Any subtree may instead be eliminated existentially (Theorem 5.6c), replacing its message by the $0/1$ indicator of the existence of an extension. The resulting value is a multilinear polynomial in the remaining weights, with $0/1$ coefficients on distinct monomials, and is nonzero iff $F$ is satisfiable. Existential and linear elimination can therefore be mixed bucket by bucket; the error bound becomes (number of linearly eliminated variables)$/2^r$.
4. *Witness.* Fixing $x_1,\dots,x_n$ one at a time to a value for which the restricted contraction is nonzero recovers a solution with $n$ further contractions, failure probability $\le n^2/2^r$; the found point is verified directly. With $r=2\lceil\log_2n\rceil+s$ the total failure probability is $\le2^{-s}$, and every answer "satisfiable" is accompanied by a verified witness.
5. *Deterministic functional case.* If the encoding has at most one Boolean extension per input, the unweighted signed $\mathbb F_3$ sum of T52 §1′ is exact without randomness, and T52 Thm 8.4/9.1 first removes the maximal tight block in polynomial time; the remaining core is contracted.

*Proof.* (1) Distinct points give distinct monomials; Schwartz–Zippel for degree $\le n$. (2) Distributivity: the global sum is the contraction of local factors whatever the intermediate values. (3) If the subtree's variables $X_S$ occur only in its factors $A$, replacing $\sum_{x_S}A(x_S,y)w(x_S)$ by $[\exists x_S:A(x_S,y)=1]$ removes the weights of $X_S$; the remaining sum runs over pairs (partial solution of the rest, $y$) whose $S$-extension exists, again with distinct monomials. (4) Self-reduction; each step errs with probability $\le n/2^r$. (5) T52 §1′(a′) and Thm 8.4. $\square$

*What is never built.* By T53 §1 the formal QE polynomial is VNP-complete. Theorem 5.8d evaluates the contraction at one point $a$; the formal polynomial is a representation object that is never materialised. This is the first instance in this subsection of a symbolic bound (VNP-hard formal object) coexisting with a computational one (one contraction).

**Theorem 5.8e (cut matrices of exact linear systems are rectangle partitions).** Let $F$ be a system of exact linear equations $\sum_{i\in C_j}c_{ji}x_i=b_j$ over an abelian group with $x\in\{0,1\}^n$; positive Exact-One, XOR systems, subset sum and $k$-in-$\ell$ constraints are instances. Split the variables into $U$ and $V$ and let $M(u,v)=[F(u,v)]$. Let $\Omega$ be the equations meeting both sides and, for $u$, let $\pi(u)=(\sum_{i\in C_j\cap U}c_{ji}u_i)_{j\in\Omega}$. Let $\mathcal R$ be the set of patterns $\pi$ realised by some $u$ satisfying the $U$-only equations and complemented by some $v$ satisfying the $V$-only equations with $\sum_{C_j\cap V}c_{ji}v_i=b_j-\pi_j$. Then
$$M=\sum_{\pi\in\mathcal R}\mathbf1_{U_\pi}\mathbf1_{V_\pi}^{\mathsf T}$$
with pairwise disjoint nonempty $U_\pi$ and pairwise disjoint nonempty $V_\pi$. Consequently the rank of $M$ over every field, its Boolean rank, its nondeterministic cover number and its number of distinct nonzero rows (the OBDD level width minus the zero subfunction) all equal $|\mathcal R|$.

*Proof.* The row of $u$ is zero or the set $V_{\pi(u)}$; it depends on $u$ only through $\pi(u)$. A column $v$ determines the only pattern it can complement, $\pi_j=b_j-\sum c_{ji}v_i$. So distinct nonzero rows have disjoint supports, and $M$ is a disjoint union of all-one rectangles. A disjoint union of $k$ nonempty all-one rectangles with disjoint row and column sets has rank $k$ over any field and needs exactly $k$ rectangles in any cover. $\square$

*Consequence.* For Exact-One, no rank-based or ⊕-based compression of cut-indexed messages exists beyond the realised frontier patterns: linear contraction, existential elimination and every field share the same state space $\mathcal R_t$ at every cut. Compression must come from structure *inside* $\mathcal R_t$ (Theorem 5.8m, Proposition 5.8l) or from non-cut representations (§5.7). This is the strongest conclusion of B about state size, and it is negative in a precise sense: it locates the remaining cost exactly.

**Theorem 5.8f (Möbius join of frontier messages).** In a tree elimination of a positive Exact-One system, index the message of a node by the open clauses $\Omega_t$ (clauses with variables inside and outside the subtree) and the pattern $\pi\in\{0,1\}^{\Omega_t}$ of their partial sums; partial sums $\ge2$ are dead. At a join of two children with disjoint variable sets the message is the subset convolution
$$\mu(\sigma)=\sum_{\pi\uplus\pi'=\sigma}\mu_1(\pi)\,\mu_2(\pi'),$$
followed by restriction to $\sigma_j=1$ on the clauses that close at this node. Over the ring $K$ it is computed in $O(c^2\,2^c)$ ring operations, $c=|\Omega_t|$ [BHKK07], instead of $3^c$ pairs. Each $\mathbb F_{2^r}$ operation costs $O(r^2)$ bit operations by schoolbook multiplication.

*Proof.* A combined clause sum is $\pi_j+\pi'_j$; it must be $\le1$, i.e. the supports are disjoint, and $=1$ on closing clauses. The convolution over disjoint unions is the subset convolution, computed over any ring by ranked zeta transforms and ranked Möbius inversion [BHKK07]. $\square$

The join needs a ring: over the Boolean semiring there is no Möbius inversion. This is where the linear layer gains over existential elimination (Theorem 5.8d(3) allows switching per node), and it is the concrete form of "Möbius compensation" in E.

**Computational check of Theorem 5.8e (evidence, not proof).** The program `checks/rankelim/` (Rust; output in `run-2026-12-06.out`) enumerates the solution sets of random positive Exact-One instances ($n=12,\dots,20$, $m/n\in\{0.5,0.65,0.8\}$, splitmix64), and computes at every cut of a BFS order and of the identity order the $\mathbb F_2$-rank and the number of distinct rows, for the final system and, for $n\le16$, for every clause prefix. Over all cuts, prefixes included, rank $\le$ distinct rows (0 violations); over all 7,824 cuts of final systems, rank $<$ distinct rows $-1$ never occurs, so the only difference is the zero row. This is exactly Theorem 5.8e. Mean maximal widths are small on these orders (final: $1.2$–$9.0$; prefixes: $4.6$–$12.7$).

#### 5.8C. Multilayer algebraic self-completion

**Theorem 5.8g (the complete linear layer).** Collect all linear consequences available from any layer as constraints $\sum_ic_{ki}x_i\equiv b_k\pmod{m_k}$ on the Boolean variables, with $m_k=0$ meaning equality over $\mathbb Z$: the Exact-One rows over $\mathbb Z$, affine equations over $\mathbb F_2$ learned in $B_n$, $\mathbb F_3$ consequences (T41 Thm T), the mod-$2^r$ shadows of §5.4, and lattice equations of T230. Lift each to $\sum_ic_{ki}x_i-m_ks_k=b_k$ with a free integer slack $s_k$. Let $A'y=b$ be the resulting integer system.
1. $A'y=b$ is solvable over $\mathbb Z$ iff it is solvable modulo every prime power, iff it is solvable modulo the largest invariant factor of $A'$. This is decided in polynomial time in the bit size by Smith or Hermite normal form [KB79]. Unsolvability has a certificate $y^\ast\in\mathbb Q^k$ with $y^{\ast\mathsf T}A'\in\mathbb Z^N$ and $y^{\ast\mathsf T}b\notin\mathbb Z$.
2. If solvable, the projection of the integer solutions to $x$ is an affine lattice $L_x=x_0+\Lambda$ containing every Boolean solution of $F$. For each prime $p$, $L_x\bmod p$ is an affine subspace of $\mathbb F_p^n$ containing all Boolean solutions; for $p=2$ its equations are new affine generators for $B_n$ (pivot elimination, Theorem 5.5d).
3. The reduced product of all prime-field affine hulls of T227/T229 and the lattice domain of T230 are both contained in this layer: a single integer system with slacks represents all of them at once.
4. Transports: $\mathbb F_2\to\mathbb Z$ by a slack $s$ with modulus 2 (exact); for two-term equations $x_i+x_j\equiv1$ also without slack, since on Booleans it is $x_i+x_j=1$; $\mathbb Z\to\mathbb F_p$ by reduction (sound); $\mathbb Z/2^r\to B_n$ by the affine shadow of §5.4 (degree $\le2$ certificates); $B_n\to\mathbb Z$ by learned affine equations (Theorem 5.8n(1)).

*Proof.* (1) Smith normal form $A'=SDT$ with unimodular $S,T$: $Dy'=S^{-1}b$ is solvable iff each $d_i$ divides the corresponding entry and the rows beyond the rank vanish; each condition is a congruence modulo $d_i$, so local solvability at all prime powers dividing the $d_i$ is equivalent. The certificate is the corresponding row of $S^{-1}$ divided by $d_i$. (2) Boolean solutions with any slacks are integer solutions; reduction mod $p$ is a ring homomorphism. (3) A modular affine equation is a lift with slack, and a lattice constraint is an integer equation in the coordinates of the observation. (4) Each map is either a ring homomorphism or an equivalence on Boolean points. $\square$

**Proposition 5.8h (the layers are complementary).**
1. The $B_n$ layer refutes $F_8$ of Proposition 5.2 at degree 2, while $F_8$ is solvable over $\mathbb Z$ (for example $x=(0,1,0,1,0,1,0,-1)$, checked directly); the linear layer alone does not refute it.
2. Modulo-$p$ counting contradictions with $p$ odd are refuted in the linear layer in polynomial time, while polynomial-calculus refutations over $\mathbb F_2$ of the mod-$p$ counting principles require linear degree [BGIP01]. Hence no bounded-degree $\mathbb F_2$ certificate replaces the odd-modulus layer in general.

*Proof.* (1) Proposition 5.5b; the integer point satisfies the seven rows. (2) A mod-$p$ contradiction is an integer combination $y$ of rows with $y^{\mathsf T}A\equiv0$ and $y^{\mathsf T}\mathbf1\not\equiv0\pmod p$, found by item 1 of Theorem 5.8g. The lower bound is cited. $\square$

**Theorem 5.8i (multilayer closure).** Iterate until no change: (i) compute the integer layer by Hermite normal form and add the $\mathbb F_2$ equations of $L_x\bmod2$ and the §5.4 shadow; (ii) pivot-eliminate in $B_n$; (iii) run the probing closure ${\rm Cl}^h_{D,\mathcal L}$ of Theorem 5.8k and lift its learned equations to $\mathbb Z$.
1. *Soundness:* every added equation holds on all solutions; every refutation comes with a certificate (integer: $y^\ast$; Boolean: a composed certificate, Theorem 5.8n).
2. *Termination:* a productive round raises the $\mathbb F_2$ rank of the affine part (at most $n$ times) or strictly refines the integer lattice (at most $n+n\lfloor\log_2(\sqrt n\,H)\rfloor$ times, T230). Hence at most $2n+n\log_2(\sqrt nH)$ rounds, with $H$ the largest coefficient of a difference vector.
3. *Work:* per round one Hermite normal form (polynomial in $n,k$ and bit length) and one probing closure (Theorem 5.8k).
4. *Strength:* strictly stronger than each layer alone (Proposition 5.8h); learned equations from either side shrink the other.
5. *Witness:* when the $\mathbb F_2$ rank reaches $n$ the unique remaining point is checked directly.

*Proof.* Items 1 and 5 are Theorems 5.8g and 5.8n; item 2 is the rank and index bound; item 3 is a count. $\square$

The profile domains of T229 are the over-approximate form of the frontier patterns $\mathcal R_t$ of Theorem 5.8e: the exact projection of $Z(F)$ to a block is the exact profile, and computing it is elimination. The layer hierarchy is therefore: linear (polynomial, complete for linear consequences), profile (local, polynomial in $\sum|D_j|$), and Boolean ideal (exact, cost governed by A, B, F).

#### 5.8D. Global algebraic consistency

**Proposition 5.8j (polymorphism boundary).** Every polymorphism of $R_E$ is a projection (T268, Prop 268.7). Hence ${\rm CSP}(R_E)$ is NP-complete [Sch78], and no consistency algorithm whose correctness rests on a polymorphism (bounded width, few subpowers) decides it. In $B_n$ the language splits into binary clauses $x_ax_b=0$, which have the majority polymorphism, and affine rows, which have the Maltsev polymorphism $x+y+z$; each part alone is polynomial, and the conjunction is not. Global consistency must therefore combine the two global operators: implication closure and Gaussian elimination.

**Theorem 5.8k (affine–product probing closure).** Fix a degree $D\ge2$, a candidate family $\mathcal L$ of affine forms (for example the $n$ literals) and a depth $h\ge1$. Define ${\rm Cl}^0_D$ as the weighted Macaulay test of degree $D$ (Theorem 5.8b) on the current system. ${\rm Cl}^h$ repeats: for $\ell\in\mathcal L$ and $b\in\{0,1\}$ not already decided, commit $\ell=b$ (an affine elimination of weight cost 0) and run ${\rm Cl}^{h-1}$ on the branch; if it refutes the branch, add the learned equation $\ell=b+1$ (`learn`) and pivot-eliminate. Stop when a round adds nothing or the system is refuted.
1. *Soundness and certificates.* A refuted branch certifies $1\in I+\langle\ell+b\rangle$; by `learn`, $1+\ell+b\in I$, with explicit multipliers $(1+\ell+b)g_j$ (Theorem 5.8n(1)). The learned equation enters the system as an affine generator of weight $D+1$.
2. *Termination.* Each learned equation is $\mathbb F_2$-independent of the current affine part (otherwise the branch is affine-inconsistent and decided at degree 1), so at most $n$ productive rounds per level.
3. *Work.* $T(h)\le(n+1)\,2|\mathcal L|\,T(h-1)$, $T(0)={\rm Mac}_w(D,n)$, hence $T(h)=O\bigl((2(n+1)|\mathcal L|)^h\,{\rm Mac}_w(D,n)\bigr)$: polynomial for fixed $h$ and $D$.
4. *Completeness on the established domain.* ${\rm Cl}^1_2$ with literal candidates subsumes Gaussian elimination and unit propagation for Exact-One: under a learned $x_a=1$ the product $x_ax_b$ becomes the affine generator $x_b$, and the commitment $x_b=1$ is refuted at weighted degree 2; a row with two learned zeros forces the third variable by an affine inconsistency. ${\rm Cl}^2_2$ subsumes failed-literal probing (propagation inside a committed branch is ${\rm Cl}^1$ there), and hence decides the 2-CNF part of the system completely: a 2-CNF is unsatisfiable iff some literal fails and, after learning, its complement fails under unit propagation. Every system with a weighted degree-$D$ refutation is refuted by ${\rm Cl}^0_D$.
5. *Representation.* The composed certificate is a DAG with one node per learned equation. Its circuit size is the sum of the leaf certificate sizes plus $O(m+n)$ per learned equation. Its static weighted degree is at most $D$ plus $(D+1)$ times the longest chain of nested lemma uses. In general this static degree must grow with the chain, since Nullstellensatz refutations of the induction principle need degree $\Theta(\log n)$ [BP98, cited from memory]; the DAG size does not grow.
6. *Witness.* If the learned equations reach rank $n$, the unique remaining point is checked. Otherwise ${\rm Cl}^h$ is incomplete in general (Proposition 5.8j); the residual is passed to the branching of Theorem 5.8n.

*Proof.* (1) Lean `learn`, `compose_explicit`. (2) Independence as stated. (3) Recursion over the at most $n+1$ rounds of $2|\mathcal L|$ commitments. (4) Unit propagation for Exact-One: if $x_a=1$ is known, $x_b\in I$ via $x_b=x_ax_b+x_b(1+x_a)$, so committing $x_b=1$ leaves the generator $\tilde q=1$. If $x_b=x_c=0$ are known, the row $1+x_a+x_b+x_c$ reduces to $1+x_a$ and the commitment $x_a=0$ is affine-inconsistent. The 2-CNF statement is the classical implication-graph criterion. (5) Substitution of each lemma's certificate into its uses (Theorem 5.5m, absorption row). (6) Immediate. $\square$

#### 5.8E. Additive and combinatorial compensation

**Proposition 5.8l (one stabilizer behind three mechanisms).** For $G:\mathbb F_2^r\to\{0,1\}$ and $R=G^{-1}(1)$, the following subspaces coincide:
- the additive stabilizer $H(R)=\{h:R+h=R\}$ of T258;
- the linear structures $K=\{k:G(\cdot+k)=G\}$ (Lean `structures_add`, §5.7);
- the annihilator $(\mathrm{span}\,\mathrm{supp}\,\widehat G)^\perp$ of the Walsh support (Theorem 5.7d).

Hence the saturation quotient of T258 Thm 258.3 (with its witness reconstruction) is the feature-rank minimisation of Theorem 5.7d, and T258's lower bound $|R/H|\ge2^{r-\dim H}$ is the size of the minimal feature table.

*Proof.* The first two are the same condition written for the set and for its indicator. The third is Theorem 5.7d(1). $\square$

**Theorem 5.8m (fractional-cover bounds for every intermediate table).** Let $\mathcal H$ be the clause hypergraph of a positive Exact-One system, and $\rho^\ast(\mathcal H')$ the fractional edge cover number of a sub-hypergraph.
1. $|Z(F)|\le3^{\rho^\ast(\mathcal H)}$, hence $\dim B_n/I_F=|Z(F)|$ (the number of standard monomials of any reduced Gröbner basis) obeys the same bound. If every variable occurs in at least $t$ clauses, $\rho^\ast\le m/t$; for $t$-regular instances $\rho^\ast\le n/3$ and $|Z|\le3^{n/3}<1.4423^n$.
2. Every intermediate solution table of a join–project plan over the clauses of a sub-hypergraph $\mathcal H'$ has at most $3^{\rho^\ast(\mathcal H')}$ rows, independently of the separator width; the frontier pattern sets of Theorem 5.8e satisfy $|\mathcal R_t|\le3^{\rho^\ast(\mathcal H_t)}$, $\mathcal H_t$ the clauses inside the subtree.
3. These are representation bounds. The bound is attained up to constants for disjoint clauses. As a running time it is weaker than the known exact algorithm for exact satisfiability [Wah07]; it is stated as a size bound for tables, not as an algorithm claim.

*Proof.* Each clause relation has 3 tuples; the AGM bound [AGM13], a consequence of Shearer's entropy lemma, bounds the join by $\prod_j3^{w_j}$ for every fractional edge cover $w$. A projection is not larger than the join it is taken from. Uniform weights $1/t$ form a cover when every vertex has degree $\ge t$. $\square$

**What E establishes.** Exact cancellation of entire families happens in three places, each without materialising the family's members: the stabilizer quotient (whole cosets collapse to one representative, Proposition 5.8l); the Möbius join (all $3^c$ compatible pattern pairs are summed through $O(c^22^c)$ transform values, Theorem 5.8f); and the linear contraction, where any subfamily whose weighted sum vanishes is dropped without affecting the result (Theorem 5.8d(2)). The fractional-cover bound bounds every table those mechanisms operate on.

#### 5.8F. Bidirectional certificate composition

**Theorem 5.8n (upward composition).** Work in $B_n$ with generators $q_j$ and commitments $c=\ell+b$.
1. *Learned consequence.* If $1=\sum_jg_jq_j+h\,c$, then $1+c=\sum_j(1+c)g_jq_j$. The weighted degree rises by at most 1.
2. *Complementary certificates.* If moreover $1=\sum_jg'_jq_j+h'(1+c)$, then
$$1=\sum_j\bigl((1+c)g_j+c\,g'_j\bigr)q_j .$$
In $\mathbb F_2[x]$ with explicit Boolean axioms, $c^2=c+e$ with $e=\sum_{i\in\mathrm{supp}\,\ell}(x_i^2-x_i)$, and the identity holds with the extra term $(h+h')e$ (`compose_explicit`). Its weighted degree is $\le\max(D,D')+1$ (`deg_branch`).
3. *Simultaneous commitments and trees.* Let a commitment tree have refuted leaves, every internal node committing some $c_v$ with children $c_v=0$ and $c_v=1$. Then the root is refuted (`tree_refutes`). The composed multipliers satisfy $G^v_j=(1+c_v)G^{v0}_j+c_vG^{v1}_j$, and the weighted degree at the root is $\le\max_{\text{leaves }\lambda}(D_\lambda+\mathrm{depth}(\lambda))$. For $k$ simultaneous commitments the selectors $\chi_\beta=\prod_i(1+\ell_i+\beta_i)$ form an orthogonal partition of unity and the degree rises by at most $k$.
4. *Shared subexpressions.* Key each node by the canonical form (reduced row echelon form) of its committed affine subspace. Two nodes with the same key carry the same residual system, so one certificate serves both. The composed certificate is an arithmetic circuit of size $\sum_{\text{distinct leaves}}S_\lambda+O\bigl(|{\rm DAG}|(m+n)\bigr)$. Its expansion into monomials can be larger by a factor up to $(|\mathrm{supp}\,c|+1)$ per level; that is a representation bound only.
5. *Independent components.* If $F=F_1\wedge F_2$ on disjoint variables, then $F$ is refuted iff some $F_i$ is, and the minimal weighted degree of $F$ equals $\min\{D_w(F_i):F_i\text{ unsatisfiable}\}$.

*Proof.* (1) Multiply by $1+c$ and use $(1+c)c=0$ (`compl_mul`). (2) Add (1) for $c$ and for $1+c$ and use $(1+c)+c=1$ (`combine`, `compose_explicit`). The term $(1+c)g_j$ has degree $\le\deg g_j+1$. The Boolean-axiom term has multiplier degree $\le D-1$ times a degree-2 axiom. (3) Induction on the tree (`tree_refutes`); each level adds at most 1 by (2). (4) Nodes with equal keys have equal ideals $I+\langle\text{committed forms}\rangle$, since an affine subspace determines its ideal. Each composition step costs $O(m)$ products with $c_v$, which is shared at cost $O(n)$. (5) A certificate of $F_i$ is one of $F$. Conversely, substitute a satisfying point of the other component, which exists if that component is satisfiable. This substitution is a degree-non-increasing homomorphism that kills the other component's generators (`weighted_down`). $\square$

**Theorem 5.8o (bidirectional certification algorithm).** Combine downward reuse (Theorem 5.5n(3)) with upward composition (Theorem 5.8n). The algorithm ${\rm Cert}(v)$ takes these steps in order:
- If an ancestor certificate applies after substitution, reuse it.
- Otherwise, if ${\rm Cl}^0_{D_0}$ refutes the node, record a leaf.
- Otherwise, if all variables are fixed, check the point.
- Otherwise branch on the next affine commitment, call ${\rm Cert}$ on both children, and compose upward.

Lemmas learned at $v$ are inherited by all descendants of $v$.
1. *Exactness.* The root is refuted iff the instance is unsatisfiable. A refutation comes with the composed certificate. Otherwise the first fully fixed node that passes the check is a witness.
2. *Termination.* There are at most $n$ independent commitments on any path.
3. *Work.* The algorithm solves a Macaulay system only at fresh leaves, never at internal nodes:
$$\sum_{\text{fresh leaves}}\ \sum_{d\le D_0}{\rm Mac}_w(d,f_\lambda)+O\bigl(N(m+n)+N\,S\,n\bigr),$$
with $N$ the number of explored nodes, bounded as in Theorem 5.5n(5).
4. *Degree of the output.* The root certificate has weighted degree $\le D_0+\text{depth}$. This bound is independent of how deep the Macaulay search would have had to go at internal nodes.

*Proof.* (1)–(2) follow from Theorems 5.8n and 5.5n(3). (3) is a count. (4) is Theorem 5.8n(3). $\square$

The downward and upward directions are complementary. Downward reuse avoids searches below a refuted node. Upward composition avoids searches above refuted leaves. Learned lemmas move information sideways, between siblings.

#### 5.8.7. Mutual compensation and the established conclusions

**Proposition 5.8p (monotone compensation under learned affine equations).** Let a learned or lifted affine equation be pivot-eliminated. Then the following hold:
- the minimal weighted degree $D_w$ does not increase (Theorem 5.5l(2));
- no factor's feature rank increases, since linear forms map to linear forms (§5.7);
- $|Z|$ does not increase;
- the number of free variables drops by one.

The primal width $W$ of §5.6 can increase, because the pivot's form joins its support into one factor. Learned equations therefore compensate the costs of §5.5, §5.7 and B, but not the width cost of §5.6.

| Remaining cost | Where it arises | Compensated by | Status |
|---|---|---|---|
| $2^W$ bucket tables | Theorem 5.6f | feature rank $2^r$ (Theorem 5.7c); frontier patterns $\lvert\mathcal R_t\rvert\le3^{\rho^\ast}$ (Theorem 5.8m); per bucket the cheaper exact form (Theorem 5.8d(3)) | exact; minimum over the three per bucket |
| $3^c$ pattern pairs at joins | frontier DP | Möbius join, $c^22^c$ (Theorem 5.8f) | exact, needs the linear layer |
| Macaulay searches at internal nodes | Theorem 5.5n | upward composition (Theorem 5.8o) | exact; degree $+$depth |
| odd-modulus contradictions | bounded $\mathbb F_2$ degree [BGIP01] | integer layer (Theorem 5.8g) | polynomial time |
| Boolean contradictions | linear layer ($F_8$) | $B_n$ layer (Proposition 5.8h) | degree 2 for $F_8$ |
| rank compression of cut messages | Theorem 5.8e | none at the cut; only additive structure (Proposition 5.8l) or non-cut representations | proved impossible at the cut |
| saturation (division by $t$) | T54 Thm 4.2 | avoided: weighted certificates are unsaturated (Theorem 5.8b) | exact |

**Established conclusions, by approach.**
- **A.** The weighted degree is the $t$-saturation index of a graded ideal. Affine transports are graded endomorphisms; this is verified in Lean (`t_idem`). Incremental closure is a graded filtration. A yields no new numerical bound.
- **B.**
  - Isolated linear elimination decides with one-sided error $\le2^{-s}$ and returns a verified witness.
  - It mixes freely with existential elimination.
  - For every exact linear system, rank over any field equals the number of realised frontier patterns at every cut (Theorem 5.8e, proved). The Rust check agrees on all instances.
  - The formal QE object remains VNP-complete and is never built.
- **C.** All linear consequences, over all moduli and over $\mathbb Z$, form one layer decidable by Smith or Hermite normal form. The joint closure with $B_n$ terminates in $O(n\log(nH))$ rounds and is strictly stronger than either layer alone.
- **D.**
  - Polymorphisms are exhausted by projections. The probing closure ${\rm Cl}^h_D$ is sound, polynomial for fixed $h$ and $D$, and certificate-producing.
  - It subsumes Gaussian elimination, unit propagation, failed-literal probing and 2-SAT.
  - Its certificates have additive DAG size, while their static degree grows with lemma nesting.
- **E.** One stabilizer unifies T258, the linear structures of §5.7 and the Walsh support. Möbius joins replace $3^c$ by $c^22^c$. Fractional-cover bounds hold for every table.
- **F.**
  - Complementary conditional certificates compose, with explicit multipliers and $+1$ weighted degree per level. Trees, simultaneous commitments and shared DAGs are covered (Lean `learn`, `combine`, `tree_refutes`, `compose_explicit`, `deg_branch`).
  - The bidirectional algorithm searches only at fresh leaves.

**What is not established.** No mechanism above, and no combination of them, bounds $|\mathcal R_t|$, $D_w$, the feature rank or the probing depth $h$ polynomially on general inputs. Theorem 5.8e shows that at a cut every field and every rank measure sees exactly $|\mathcal R_t|$ states. The general cost is therefore located, not removed. No statement about P versus NP follows.

### 5.9. Rank elimination, signature compression and algebraic selection

This subsection develops three independent mechanisms:
- **A.** Compact rank-based elimination of conditionally linear blocks. It replaces the circuit enumeration of Theorem 5.7g.
- **B.** Semantic signatures with collision pruning, in the framework of Mahaney's theorem.
- **C.** Algebraic selection, in Selman's framework.

Each mechanism is exact under its own hypotheses and uses only the results it cites. Section 5.9.4 records what each one establishes and how they interact. (Section 5.8 already contains the six reconstruction mechanisms A–F; the present material is therefore numbered 5.9.)

**Recovered results.**

| Source | Result used |
|---|---|
| Theorem 5.7g, T277 | Simultaneous elimination of a block in guarded affine generators. The eliminated ideal is generated by one product per dependency circuit $C$ of $\{a_i\}$; there are up to $\sum_{k\le\rho+1}\binom pk$ generators. |
| Lemma 5.6a, `idem_unique` | Every finitely generated ideal of $B_n$ has a unique idempotent generator; this is the complete canonical signature. |
| Theorem 5.7e | Hash-consing on canonical compressed forms, with certificates. |
| Theorems 5.5e, 5.5f, 5.7f | Observational quotients, syndrome recombination and absorption, tensor compensation. |
| Theorems 5.8k, 5.8n, 5.8o | Probing closure, upward composition, bidirectional certification. |
| §12.9 | Prefix-extension selection: each success preserves existence, and no successful step has to be undone. |
| Theorems 12.10, 12.11, Corollary 12.12a; [Mah82], [HIS85] | Sparse-language characterisations. $P=NP\iff H^m_{\rm sp}$. |
| T32, Theorem W2 | Prefix search inverts honest injective functions under $P=NP$. |

#### 5.9A. Compact rank-based block elimination

**Definition 5.9a (conditionally linear block).** A block $X=(X_1,\dots,X_k)$ is *conditionally linear* in a system if it occurs only in generators of the form
$$q_i(X,y)=g_i(y)\,\bigl(a_i\cdot X+v_i(y)\bigr),\qquad i=1,\dots,p,$$
with $a_i\in\mathbb F_2^k$. Here $g_i$ and $v_i$ are arbitrary Boolean functions of the remaining variables $y$, given by circuits; Theorem 5.7g is the case where they are affine. Write $A$ for the $p\times k$ matrix with rows $a_i$ and $D(y)=\mathrm{diag}(g_1(y),\dots,g_p(y))$.

**Theorem 5.9b (exact rank criterion, eliminated generator, certificate and witness).** Let $I$ be generated by the $q_i$ and by generators not involving $X$. Put
$$E(y)=\bigl[\operatorname{rank}D(y)A<\operatorname{rank}D(y)[A\mid v(y)]\bigr].$$
1. *Elimination.* The part of $I$ coming from the block eliminates to one idempotent: $\langle q_i\rangle\cap B_y=\langle E\rangle$. Equivalently, $\exists X\,\forall i:\ q_i=0$ holds iff $E(y)=0$.
2. *Agreement with Theorem 5.7g.* $E=\bigvee_C\bigl(\prod_{i\in C}g_i\cdot\sum_{i\in C}v_i\bigr)$, the OR over all circuits $C$ of $\{a_i\}$. The single generator $E$ thus replaces the circuit list.
3. *Inconsistency certificate.* For every $y$ with $E(y)=1$ there is $\lambda(y)\in\mathbb F_2^p$ with $\lambda^{\mathsf T}D(y)A=0$ and $\lambda^{\mathsf T}D(y)v(y)=1$. Then
$$E(y)=\sum_iE(y)\lambda_i(y)g_i(y)\cdot q_i(X,y)$$
holds in $B_{X,y}$. The multipliers $E\lambda_ig_i$ are given by the circuit of Theorem 5.9c.
4. *Witness.* For $E(y)=0$, the reduced row echelon form of the active subsystem $\{a_iX=v_i(y):g_i(y)=1\}$ gives $X^\ast(y)$, with the free columns set to $0$; then $q_i(X^\ast(y),y)=0$ for all $i$.

*Proof.* Fix $y$. The conditions $q_i=0$ say exactly that $D(y)AX=D(y)v(y)$, i.e. the active rows are satisfied. By `consistent_iff_no_left_kernel`, which is formalised in Lean over any field, this system is solvable iff every $\lambda$ with $\lambda^{\mathsf T}DA=0$ has $\lambda^{\mathsf T}Dv=0$. That is the Rouché–Capelli condition $\operatorname{rank}DA=\operatorname{rank}D[A\mid v]$. This proves (1) pointwise. By Lemma 5.6a an equality of zero sets is an equality of ideals in $B$.

For (2), the left kernel of the active rows is spanned by indicators of circuits contained in the active set, as in the proof of Theorem 5.7g.

For (3), evaluate pointwise. If $E(y)=1$, then $\sum_i\lambda_ig_iq_i=\lambda^{\mathsf T}DAX+\lambda^{\mathsf T}Dv=1$, using $g_i^2=g_i$. If $E(y)=0$, both sides vanish. An identity of functions is an identity in $B$.

(4) is back substitution. $\square$

**Theorem 5.9c (polynomial-size rank circuits).** There is a Boolean circuit of size
$$O\bigl(p\,(k+p)\min(p,k)\bigr)+\textstyle\sum_i\bigl(|g_i|+|v_i|\bigr)$$
and depth $O(\min(p,k)\log p)$ plus the depth of the $g_i,v_i$ circuits. It computes $E(y)$, a certificate $\lambda(y)$ and the witness $X^\ast(y)$ simultaneously. No dependency circuit of $A$ is enumerated. Over $\mathbb F_2$ the gate count is the bit complexity. For comparison, Theorem 5.7g lists up to $\sum_{j\le\rho+1}\binom pj$ generators.

*Proof.* Form the $p\times(k+1+p)$ matrix $[D A\mid Dv\mid I_p]$; masking rows by $g_i$ costs $O(p(k+1))$ AND gates. Perform Gaussian elimination column by column over the first $k$ columns. For each column $j$:
- Compute the pivot indicator $\pi_r=s_r\wedge\bigwedge_{r'<r}\neg s_{r'}$, where $s_r$ means "row $r$ is not yet a pivot and has bit $j$". This is a prefix-OR chain of $O(p)$ gates, or of depth $O(\log p)$.
- Select the pivot row by an OR of ANDs, $O(p(k+p))$ gates.
- XOR it into every row $r\ne$ pivot that has bit $j$, conditioned by $\pi$, $O(p(k+p))$ gates.

After $\min(p,k)$ effective steps every row is a pivot row or zero in the first $k$ columns. The last step only marks rows. This bounds the work by $O(p(k+p)\min(p,k))$.

The inconsistency bit $E$ is the OR over non-pivot rows of their entry in column $k+1$. The certificate $\lambda$ is the identity part of the first such row, selected by a priority chain. The witness entry $X^\ast_j$ is the column-$(k+1)$ entry of the pivot row of column $j$. $\square$

**Proposition 5.9d (simplification, reuse and integration).**
1. *Tensor cancellation.* Suppose that after permutation $A$ is block diagonal with blocks $A_1,\dots,A_s$ (disjoint rows and columns). Then $E=\bigvee_tE_t$ and the circuit sizes add, $O\bigl(\sum_tp_t(k_t+p_t)\min(p_t,k_t)\bigr)$. This is Theorem 5.7f for ranks.
2. *Observational quotients.* If all $g_i$ and $v_i$ factor through an observation $\pi(y)$, then so do $E$, $\lambda$ and $X^\ast$. The rank circuit is built over $\pi$ (Theorem 5.5e).
3. *Syndromes.* The certificates $\lambda$ are syndrome vectors in the sense of Theorem 5.5f. A recombination $q'=Cq$ that is invertible and acts only within classes of rows having the same guard leaves $E$ unchanged.
4. *Reuse.* $E$, $\lambda$ and $X^\ast$ depend on $y$ only through the active set $J(y)=\{i:g_i(y)=1\}$ and through $v(y)$. The reduced form of $A_J$, together with the transformation recording its left kernel, is computed once per active set $J$ and reused for all $y$ with that active set. Then $E(y)=[\exists\lambda\in\ker_{\rm left}A_J:\lambda\cdot v_J(y)=1]$ costs $O(p\cdot(p-\operatorname{rank}A_J))$ per $y$. Adding one active row updates the reduced form in $O(k\operatorname{rank}A_J)$.
5. *Weighted certificates.* When $g_i$ and $v_i$ are affine, the circuit-wise certificate of Theorem 5.7g has weighted degree $|C|+1$ per circuit. The rank certificate of (3) in Theorem 5.9b has polynomial circuit size but unbounded expanded degree. The two are the two ends of the representation trade-off of Theorem 5.8n(4).

*Proof.* Each item follows from the definition of $E$ and from linear algebra on the active rows. $\square$

**Theorem 5.9e (recursive closure: exactly where it holds).**
1. *Closed case.* Let the block $X$ have $M(z)X=c(z)$ with $M(z)=D(z)A$. Suppose a further block $Y$ enters only the right-hand side, affinely, $c(z)=B(z')Y+w(z')$, and $M$ does not depend on $Y$; here $z=(Y,z')$. Let $\Lambda(z')$ be the rows of a left-kernel basis of $M(z')$, produced by the rank circuit. Then
$$\exists X:\ M X=c\iff\Lambda(z')B(z')\,Y=\Lambda(z')w(z').$$
This is again a conditionally linear system in $Y$, with matrix $\Lambda B$ and right-hand side $\Lambda w$ given by circuits in $z'$. So chains of right-hand-side-linear blocks are eliminated recursively. The boundary relation is never materialised; only circuits of total size $\sum_t O(p_t(k_t+p_t)\min(p_t,k_t))$ are built.
2. *Failure outside it.* If a later block enters the guards or the matrix, $E$ is in general not conditionally linear in that block. For example, $D=\mathrm{diag}(y_1,y_2)$, $A=\binom11$, $v=\binom01$ gives $E=y_1y_2$, which is quadratic in the block $\{y_1,y_2\}$.
3. *With extension variables.* Introduce the gate values of the rank circuit as extension variables with their gate equations, as in T48 Theorem 9.1. The system then stays polynomial, with additive size, and remains exact, but leaves the conditionally linear class. Further blocks must then be eliminated by §5.6–§5.7 or by branching.

*Proof.* (1) Apply Theorem 5.9b(1) for fixed $z'$: consistency means $\lambda\cdot c=0$ for all left-kernel vectors, i.e. $\Lambda(BY+w)=0$. (2) Both rows are active iff $y_1=y_2=1$, and they are then inconsistent. (3) This is T48 Theorem 9.1 and Proposition 9.3: gate systems and circuits have certificates of equal size up to an additive $O(s)$. $\square$

**Proposition 5.9f (conditionally linear blocks of Exact-One).**
1. *Raw form.* Take the generators to be pairwise products and parity rows. A variable set $X$ is conditionally linear iff no clause contains two variables of $X$, i.e. $X$ is independent in the primal graph. Every row then contains exactly one variable of $X$, and $\rho=\operatorname{rank}A$ is the number of variables of $X$ that occur in some clause.
2. *After pivot elimination of the parity rows (Theorem 5.5d).* A free variable lies in a conditionally linear block only if it occurs in none of the clause forms.

*Proof.* (1) A product $x_ax_b$ is linear in $X$ given $y$ iff not both of $a,b$ lie in $X$; a parity row with one variable of $X$ is unguarded and affine.

(2) For a clause $\{a,b,c\}$ the reduced forms satisfy $\ell_a+\ell_b+\ell_c=1$ identically. So the coefficient of a free variable $i$ is $1$ in exactly $0$ or $2$ of the three forms. If it is $1$ in two of them, the product of those two forms is a generator in which both factors involve $i$. $\square$

Proposition 5.9f(2) is a structural limit: after pivoting, the rank mechanism applies to Exact-One only through the raw form or through other generator families, such as quotients and products of §5.5–§5.7.

**Computational check (evidence, not proof).** The program `checks/ranksig/` (Rust, splitmix64; output in `run-2026-12-06.out`), Part 1, works on random positive Exact-One instances. It selects a greedy block $X$ and decides each instance by enumerating $y$, applying the rank criterion and reconstructing the witness, which is then checked on all clauses. The decision is compared with brute force over the free variables (pivoted form) or with DPLL (raw form).
- *Pivoted form,* $n\in\{24,32,40\}$, 40 instances per ratio: in every instance the block consists exactly of the free variables absent from all clause forms (mean $|X|$ equals the mean isolated count, $1.9$–$8.6$), and $p=0$. This is Proposition 5.9f(2).
- *Raw form,* $n\in\{24,32\}$: the mean block size is $|X|=9.4$–$16.2$, of which $2.1$–$7.3$ are isolated. The other figures are:
  - $p=33$–$62$ active-row candidates;
  - $\rho=7.2$–$9.9$;
  - mean $\log_2$ of the Theorem 5.7g generator bound $24.5$–$38.5$.
- All 420 decisions (360 pivoted, 60 raw) agree with the references, and all reconstructed witnesses verify.

#### 5.9B. Semantic signatures and collision pruning

**Definition 5.9g (sound signature).** A *sound signature* is a polynomial-time map $K$ from instances to strings such that $K(F)=K(G)$ implies $\mathrm{SAT}(F)=\mathrm{SAT}(G)$. A distinguished value $\bot$ may be returned only on unsatisfiable inputs. For a disjunction $F_1\vee\dots\vee F_r$ of instances, put $K_\vee=\{K(F_i)\}\setminus\{\bot\}$, a sorted set; it is sound for the disjunction.

**Proposition 5.9h (available sound signatures).**
1. The canonical idempotent $e_F$ (Lemma 5.6a) is *complete*: $e_F=e_G$ iff $Z(F)=Z(G)$. Its size and computation are not polynomially bounded in general.
2. The canonical residual after a sound closure is sound: unit propagation, ${\rm Cl}^h_D$ (Theorem 5.8k), or the integer layer (Theorem 5.8g), followed by reduced echelon form of the affine part and the sorted list of reduced clauses. Refuted residuals map to $\bot$; residuals with no constraint left map to a distinguished positive value $\top$.
3. On a block with active set $J$, the reduced echelon form of $[A_J\mid v_J(y)]$ (Theorem 5.9b) together with the residual of the remaining system is a sound signature of the block residual.

*Proof.* Equal signatures mean equal residual systems, or equal ideals, hence equal satisfiability. Each closure step is equisatisfiable. $\square$

Fix the variable order $x_1,\dots,x_n$ and lexicographic order on assignments. The *left set* consists of the pairs $(F,u)$, with $u\in\{0,1\}^i$, such that some solution $z$ has $z_{\le i}\le u$. Then $(F,u)$ is the disjunction of the residuals $F|_u$ and $F|_{u_{<j}0}$ over the $j$ with $u_j=1$: at most $i+1$ residual instances. Membership is upward closed in $u$.

**Theorem 5.9i (collision-pruned left-set search).** Let $K$ be any sound signature and give $(F,u)$ the disjunction signature $K_\vee$. Start from $C_0=\{\varepsilon\}$. At level $i$, extend every $u\in C_{i-1}$ by $0$ and $1$, drop extensions with $K_\vee=\emptyset$, sort, and from every group of equal signatures keep only the smallest. At level $n$, return the least candidate that satisfies $F$.
1. *Correctness.* The output is the least solution $z_{\min}$ if $F$ is satisfiable, and "unsatisfiable" otherwise. No residual instance is decided individually.
2. *Work.* The search uses $\sum_i2|C_{i-1}|\,(i+1)$ evaluations of $K$ plus sorting.

*Proof.* Invariant: $C_i$ contains $(z_{\min})_{\le i}$ whenever $F$ is satisfiable. That prefix is the least member of the left set among the candidates at level $i$. Dropping $K_\vee=\emptyset$ removes only non-members. Of two colliding candidates $u<v$, the larger is never the least member (`collision_discard_larger`): if both are members, $u$ is a smaller member; if neither is, $v$ is not a member. $\square$

**Theorem 5.9j (density truncation; Mahaney's theorem in constructive form).** Suppose that at every level the left-set members among the candidates have at most $p(n)$ distinct signatures. Then keeping only the $p(n)$ largest candidates after collision pruning preserves the invariant (`density_truncation`). The search then decides satisfiability and returns $z_{\min}$ with $O\bigl(n^2p(n)\bigr)$ signature evaluations.

*Proof.* After collision pruning the members have pairwise distinct signatures, so there are at most $p(n)$ of them. They are upward closed, so every candidate at least the least member is a member. Hence at most $p(n)$ candidates lie at or above the least member, which is therefore among the $p(n)$ largest. $\square$

This is the left-set technique used for Mahaney's theorem [Mah82] by Ogihara and Watanabe [OW91]. Grochow [Gro16] gives an exposition of a short proof attributed to Agrawal. Here the sparse set is replaced by the image of a sound signature.

**Theorem 5.9k (what a positive-sparse signature is equivalent to).** The following are equivalent.
1. $P=NP$.
2. There is a sound polynomial-time signature $K$ whose disjunction signatures of left-set instances take, at each level, at most polynomially many distinct values on members.

*Proof.* (2)$\Rightarrow$(1) is Theorem 5.9j together with NP-completeness [Sch78]. (1)$\Rightarrow$(2): let $K(F)=\mathrm{SAT}(F)\in\{0,1\}$, computed in polynomial time. $\square$

Canonicality alone does not give sparsity. The complete signature $e_{(F,u)}$ of a left-set instance determines $\{z\in Z(F):z_{\le i}\le u\}$. For $n/3$ disjoint clauses, the members at level $3j$ that are prefixes of solutions have pairwise distinct such sets, and there are $3^j$ of them. So the complete canonical signature has exponential positive image. Residual signatures that forget the fixed prefix (Proposition 5.9h(2)) collide far more often. Whether a sound signature has polynomial positive image on all inputs is, by Theorem 5.9k, the full question.

**Computational check (evidence, not proof).** Part 2 of `checks/ranksig/` runs Theorem 5.9i with the propagation signature of Proposition 5.9h(2) on random positive Exact-One instances. The settings are $n\in\{16,24,32,40\}$, $m/n\in\{0.5,0.65,0.8\}$, 30 instances each.
- All 360 outputs agree with DPLL.
- Collision pruning keeps about half of each level's non-refuted extensions.
- The mean of the largest level size $\max_i|C_i|$, by ratio, from $n=16$ to $n=40$:
  - $0.5$: grows from $6.9$ to $42.5$ (worst case $253$);
  - $0.65$: $3.6$ to $7.7$;
  - $0.8$: $1.8$ to $3.3$.
- These finite data establish no growth law.

#### 5.9C. Algebraic selection

A *selector* for satisfiability is a map $S(F,G)\in\{F,G\}$ with $\mathrm{SAT}(F)\vee\mathrm{SAT}(G)\Rightarrow\mathrm{SAT}(S(F,G))$ [Sel79]. A *partial selector* may instead return $\ast$ (abstain), and must satisfy the same implication whenever it does not abstain.

**Theorem 5.9l (selection and self-reducibility).** For positive Exact-One, a total polynomial-time selector exists iff $P=NP$. Given a selector, the descent $F\mapsto S(F|_{x=0},F|_{x=1})$ preserves satisfiability at every step (`selman_descent`). It reaches a full assignment after $n$ calls, which is then verified. This is the instance for Exact-One of the characterisation of P as the self-reducible P-selective sets [Sel79], [BT96].

*Proof.* Self-reducibility: $\mathrm{SAT}(F)\iff\mathrm{SAT}(F|_{x=0})\vee\mathrm{SAT}(F|_{x=1})$. The descent ends in a satisfying assignment iff $F$ is satisfiable, and the final check decides. Conversely, under $P=NP$, select a satisfiable argument after deciding both. $\square$

**Theorem 5.9m (sound partial selection by algebraic comparison).** The following rules are sound; abstain if none applies.
- **R1 (refutation).** If $G$ is refuted by a certificate, return $F$; symmetrically for $F$. The certificate may come from the closure ${\rm Cl}^h_D$ (Theorem 5.8k), the integer layer (Theorem 5.8g), the rank criterion with $E\equiv1$ on the residual (Theorem 5.9b), or a composed certificate (Theorem 5.8o).
- **R2 (witness).** If a closure of $F$ fixes a point that verifies, return $F$.
- **R3 (transport comparison).** Let $\sigma$ be a given affine map with $\sigma^\ast(q^G_j)\in I_F$ for every generator $q^G_j$ of $G$, each certified by a weighted Macaulay certificate. Then $\sigma(Z(F))\subseteq Z(G)$, so $\mathrm{SAT}(F)\Rightarrow\mathrm{SAT}(G)$; return $G$. Neither argument is decided.
- **R4 (collision).** If $K(F)=K(G)$ for a sound signature, return either.
- **R5 (limit for siblings).** For the siblings $F_0=F|_{x=0}$ and $F_1=F|_{x=1}$ of Exact-One, with $x$ in some clause, the identity map never satisfies R3 unless $Z(F_0)=\emptyset$. Comparison of siblings therefore needs a nontrivial exchange map $\sigma$.

*Proof.*
- R1: if $G$ is unsatisfiable, the hypothesis $\mathrm{SAT}(F)\vee\mathrm{SAT}(G)$ gives $\mathrm{SAT}(F)$.
- R2: immediate.
- R3: for $z\in Z(F)$, every $q^G_j(\sigma z)=(\sigma^\ast q^G_j)(z)$ lies in $I_F$, which vanishes at $z$. Hence $\sigma z\in Z(G)$, and the hypothesis $\mathrm{SAT}(F)\vee\mathrm{SAT}(G)$ gives $\mathrm{SAT}(G)$.
- R4: soundness of $K$.
- R5: if $z$ is a solution with $x=0$, then flipping $x$ to $1$ raises the sum of every clause containing $x$ to $2$. So $Z(F_0)\cap Z(F_1)=\emptyset$ on the common variables, and the identity cannot embed a nonempty $Z(F_0)$. $\square$

**Theorem 5.9n (selection-guided reconstruction).** Run the descent of Theorem 5.9l with a partial selector. On abstention, keep both children. Merge frontier nodes with equal signatures (R4). Close refuted subtrees with composed certificates (Theorem 5.8o). Eliminate conditionally linear blocks by Theorem 5.9b and restore them with $X^\ast$.
1. *Correctness.* Every frontier contains a satisfiable node whenever $F$ is satisfiable. The first full assignment that verifies is a witness. If the frontier becomes empty, the instance is unsatisfiable, with a composed certificate.
2. *Termination.* There are at most $n-|X|$ levels.
3. *Work.* Write $a$ for the number of levels at which the selector abstains. Each frontier has at most $\min\bigl(2^a,\ \text{number of distinct signatures at that level}\bigr)$ nodes, and every node costs one selector call plus one signature evaluation. Without abstention the cost is $(n-|X|)$ selector calls plus the rank circuits.

*Proof.* Soundness of each rule (Theorem 5.9m), of merging (Proposition 5.9h) and of composition (Theorem 5.8n). The frontier bound counts branchings and merges. $\square$

#### 5.9.4. Conclusions and interaction

- **A.**
  - The exact elimination criterion is one idempotent $E(y)$, the rank defect of the active system. It has a polynomial-size Boolean circuit that also produces a left-kernel certificate and the witness (Theorems 5.9b, 5.9c). This replaces the exponential list of circuit generators of Theorem 5.7g, for blocks of any size and for arbitrary guard and right-hand-side circuits.
  - Recursive elimination stays inside the class exactly along right-hand-side-linear chains (Theorem 5.9e(1)) and leaves it otherwise (Theorem 5.9e(2)). In the second case extension variables keep the size additive but not the form.
  - For Exact-One, pivot elimination removes all nontrivial conditionally linear blocks (Proposition 5.9f(2)); the raw form keeps independent blocks of mean size $0.39$–$0.51\,n$ in the experiment.
- **B.**
  - Collision pruning with any sound signature is exact and decides no residual instance individually (Theorem 5.9i).
  - With a polynomial bound on positive signatures it is a polynomial decision and witness procedure (Theorem 5.9j).
  - The existence of such a signature is equivalent to $P=NP$ (Theorem 5.9k). Canonicality alone gives an exponential positive image.
- **C.**
  - Total selection for Exact-One is equivalent to $P=NP$ (Theorem 5.9l).
  - Rules R1–R4 give sound partial selection by comparison and compensation (Theorem 5.9m). R3 selects without deciding either argument.
  - Selection of siblings by identity transport is impossible (R5).
- **Interaction.** Rank elimination supplies all three of the other ingredients:
  - signatures (Proposition 5.9h(3));
  - refutations for R1, when $E\equiv1$ on a residual;
  - a shorter self-reduction, of $n-|X|$ levels, with witnesses restored by $X^\ast$.

  Signatures supply R4 and the merges of Theorem 5.9n. Collision pruning and partial selection both remove redundant reconstruction states without deciding them: the first merges states of equal status, the second discards states dominated by a sound comparison.
- **Not established.** No polynomial bound is proved for any of the following:
  - the number of distinct positive signatures;
  - the number of abstaining levels;
  - the number of $y$ to be enumerated after rank elimination.

  By Theorems 5.9k and 5.9l, each such bound for all inputs is equivalent to $P=NP$. No statement about P versus NP follows.

### 5.10. The universal hypergraph augmentation algorithm

This subsection assembles the existing mechanisms into one deterministic procedure for arbitrary Positive Exact-One instances. The representation is the incidence hypergraph:
- clauses are vertices;
- variable $j$ is the hyperedge $H_j$, the set of clauses that contain $j$;
- a witness is an exact cover of the vertices by pairwise disjoint hyperedges.

Matching (§11.4–§11.5d), Rado cores (Theorem 10.6b), affine and polar contraction (§5.5–§5.9, T363) and bounded-width methods are not separate algorithms here. Each enters as a sound *closure operation* inside one augmentation search. The search itself is complete for arbitrary instances.

**Recovered results.**

| Source | Status in the repository | Role here |
|---|---|---|
| Prop. 2.1, 2.1a; §5.3 (`0x16`, SAT/UNSAT tables) | proved | Exact-One semantics; the complementary table gives the refutation side of every closure |
| Thm 2.2, Thm 4.2 (universal blow-up), eq. (4.1) | proved; recursive hyperedge formation is symbolic, with no cheap-evaluation claim | an augmentation's new hyperedges form one recursively built multiway hyperedge (Thm 5.10e) |
| Thm 4.1, Thm 7.5, Thm 11.11 / Cor 11.12; T141 §3 | proved | structural width does not bound computational cost in either direction; no width hypothesis is used |
| T76 §4 (reduced interface $Q=R/(R\cap O^\perp)$) | proved on paper, numerical check | closure results are stored by the observable $U(N)$ (Lemma 5.10c) |
| T141, T277–T283 | T141 and T277/T279 elimination proved in Lean; `PolyShared` refuted (`not_polyShared`); the tree instance has size $2^n(s+1)-1$ | the exchange step is exact elimination of the block $T$; no polynomial-elimination premise is used |
| T208–T210, T227–T234 | identities proved; polynomial cost conditional | sound refutation operations |
| T258–T259, T270–T271 | proved (T271.1: at most $m+d$ rounds, each polynomial) | closure rounds stay polynomial |
| T315/T316, T349–T352 | Lean | elimination identities; the registers of T349–T352 concern 3-colouring and enter only through the closure |
| T363 §16.1, §16.3, §23 | closure sound and polynomial; commitments at hull-exact states proved; assumption (A) refuted | the polar–PHASE–XOR closure is one admissible closure |
| Thm 10.6b, 10.6i, Cor 10.6j; Thm 5.5f, Cor 5.5o | proved | Rado core and syndrome compensation as closure operations |
| Lemma 10.6q, Prop 10.6r, 10.6w, Thms 10.6s–10.6v, 10.6x–10.6zb (T365–T367; 2026-12-08) | proved on paper, not formally verified | plane collapse, zero-basis reconstruction, support normal form $z\odot Pz=0$, cycle theorem, principal and rectangular pivots, determinantal repair channel; exact for $\delta\le1$ with symmetric SCC blocks; nullity of minimal repairs $\le\delta+k$; compression theorem $\operatorname{wt}(w)\le\delta+k$, $\delta'\le2\delta+k$ (from a given repair) |
| Thms 10.6zc, 10.6zd (T369; 2026-12-08) | **machine-checked** (Lean `lean/T369_Certification.lean`, axioms: propext, Classical.choice, Quot.sound) | rainbow-circuit equivalence; bordered criterion. Prop 10.6ze and Thm 10.6zf (NP-completeness, P=NP ⇔ PMLMP ∈ P ⇔ BPRM ∈ FP): paper-only; no algorithm claimed |
| §11.4, Cor 11.5, Thm 11.5d (`PNP_RecursiveExchange.lean`) | proved | the matching case: here the exchange components are alternating cycles |
| §§5.5–5.9 | proved | weighted certificates, compressed elimination, bidirectional composition, rank elimination, signatures |
| exchange between a partial and a complete exact cover for $3$-uniform clauses | **not in the repository** | proved here (Theorem 5.10b) |

#### 5.10A. Exchange

**Definition 5.10a.**
- A *partial cover* is a set $M$ of variables whose hyperedges are pairwise disjoint.
- Write $U(M)=\bigcup_{j\in M}H_j$ and $\Phi(M)=m-|U(M)|$.
- An *augmentation* of $M$ at an uncovered vertex $u$ is a pair $(N,T)$ with $T\subseteq M$ and $N\cap M=\emptyset$, such that $M'=(M\setminus T)\cup N$ is a partial cover with $U(M')\supseteq U(M)\cup\{u\}$. Then $\Phi(M')<\Phi(M)$.

**Theorem 5.10b (exchange).** Let $M$ be a partial cover and $M^\ast$ an exact cover. Let $C\subseteq M\cup M^\ast$ be closed under overlap: if $i\in C$, $j\in M\cup M^\ast$ and $H_i\cap H_j\ne\emptyset$, then $j\in C$. Then:
- $(M\setminus C)\cup(M^\ast\cap C)$ is a partial cover;
- it covers every vertex of $U(M)$;
- it covers every vertex of every hyperedge in $M^\ast\cap C$.

In particular, if $u\notin U(M)$ and $C$ is the overlap closure of the $M^\ast$-edge containing $u$, then
$$\bigl(N^\ast,T^\ast\bigr)=\bigl((M^\ast\cap C)\setminus M,\ (M\cap C)\setminus M^\ast\bigr)$$
is an augmentation at $u$. Hence at most $\Phi(M)\le m$ augmentations lead from any partial cover to an exact cover.

*Proof.* This is formalised as `exchange_valid`, `exchange_preserves` and `exchange_gains` in `PNP_UniversalAugmentation.lean`.
- *Disjointness.* Two edges of $M\setminus C$, or two of $M^\ast\cap C$, are disjoint because $M$ and $M^\ast$ are partial covers. An edge $i\in M\setminus C$ meeting $j\in M^\ast\cap C$ would lie in $C$ by closure.
- *Preservation.* Let $v\in H_i$ with $i\in M\cap C$. The $M^\ast$-edge $s$ containing $v$ meets $H_i$, so $s\in C$.
- *Gain.* Immediate.
- *Removing $M\cap M^\ast\cap C$ from both $N^\ast$ and $T^\ast$* changes neither the new cover nor its validity. $\square$

The component $C$ is not restricted. It may be an alternating path, a cycle, a tree of overlapping hyperedges, or the whole instance; it has no bounded size, bounded width or matroid structure. Theorem 5.10b is existential, since it uses the unknown $M^\ast$. The rest of this subsection replaces it by an executable search.

#### 5.10B. Executable augmentation search

**Lemma 5.10c (the state is the covered set).** Fix $M$ and $u$. For a set $N$ of new pairwise disjoint hyperedges put $W=U(N)$ and define:
- the removed edges $T(W)=\{e\in M:H_e\cap W\ne\emptyset\}$;
- the demand $D(W)=\bigl(U(T(W))\cup\{u\}\bigr)\setminus W$;
- the admissible edges $A(W)=\{j\notin M: H_j\cap W=\emptyset\}$.

Then:
1. Everything the search uses depends on $N$ only through $W$.
2. $(N,T(W))$ is an augmentation iff $D(W)=\emptyset$.
3. The formula $F\wedge\bigwedge_{j\in N}x_j$ is equisatisfiable with the residual $F_W$: delete the clauses in $W$ and set to $0$ every variable occurring in $W$. Hence every closure result for $F\wedge N$ depends only on $W$ and is valid in every augmentation round.

*Proof.*
- (1) holds by definition.
- (2) The new cover $(M\setminus T)\cup N$ is disjoint by the definitions of $T$ and $A$. It covers $U(M)\cup\{u\}$ iff every vertex of $U(T)\cup\{u\}$ lies in $W$.
- (3) Setting $x_j=1$ for $j\in N$ satisfies the clauses of $W$ and forces every other variable occurring in them to $0$. Every variable of $N$ occurs only in clauses of $W$. $\square$

**Algorithm 5.10d (AUGMENT$(M,u)$, demand-driven).** The search is a depth-first search over states $W$, starting with $W=\emptyset$.
- **Success.** If $D(W)=\emptyset$, return $N$.
- **Choice of vertex.** Otherwise choose $v\in D(W)$ with the fewest candidates $c(v)=\{j\in A(W):v\in H_j\}$. A vertex $v\ne u$ has at most two candidates, because its own $M$-edge is removed; $u$ has at most three.
- **Children.** For each candidate $j$, put $W'=W\cup H_j$. Skip $W'$ if it is in the failure memo of this round, or if the closure $\mathrm{Cl}$ refutes $F_{W'}$. Otherwise descend into $W'$.
- **Failure memo.** Record $W'$ as failed when its subtree fails.
- **Closure cache.** Closure results are stored in a global table indexed by $W$ and reused across rounds (Lemma 5.10c(3)).
- **Admissible closures.** $\mathrm{Cl}$ is any sound refutation operator on residuals: Exact-One propagation; affine contraction over $\mathbb F_2$ (§5.5–§5.7); the integer layer (Thm 5.8g); ${\rm Cl}^h_D$ (Thm 5.8k); the rank criterion (Thm 5.9b); the Rado deficiency certificate (Thm 10.6b); the polar–PHASE–XOR closure (T363 §16.1). A composition of sound operators is sound.

**Theorem 5.10e (soundness and completeness of AUGMENT).**
1. Every returned $N$ gives an augmentation $(N,T(U(N)))$. The union $\bigcup_{j\in N}H_j$ is the multiway exchange hyperedge, formed recursively one demanded vertex at a time.
2. If $F$ is satisfiable, AUGMENT$(M,u)$ succeeds for every partial cover $M$ and every $u\notin U(M)$.
3. If AUGMENT$(M,u)$ fails, $F$ is unsatisfiable. The failure tree, with a closure refutation at each pruned leaf, is a checkable refutation whose size is the number of visited states.

*Proof.* (1) follows from Lemma 5.10c(2).

(2) Let $M^\ast$ be an exact cover and $(N^\ast,T^\ast)$ the augmentation of Theorem 5.10b, with closed component $C$. We show by induction that the search keeps a state with $N\subseteq N^\ast$ alive. At such a state let $v\in D(W)$.
- *Case $v=u$.* The $M^\ast$-edge containing $u$ is not in $M$, and it lies in $N^\ast$.
- *Case $v\in H_e$ with $e\in T(W)$.* The edge $e$ meets an edge of $N\subseteq N^\ast\subseteq C$, so $e\in C$ by closure. Moreover $e\notin M^\ast$, since $M^\ast$ is disjoint and $e$ is not one of its edges in $N^\ast$. Hence $e\in T^\ast$. The $M^\ast$-edge $s\ni v$ meets $H_e$, so $s\in C$. If $s\in M$ then $s=e$, which contradicts $e\notin M^\ast$; so $s\in N^\ast$.
- *Admissibility.* In both cases $s\notin N$ because $v\notin W$, and $s$ is disjoint from $W$ because $N^\ast$ is a partial cover (`search_step`). So $s$ is a candidate.
- *Survival.* $F\wedge(N\cup\{s\})$ is satisfied by $M^\ast$, so no sound closure refutes it. The failure memo marks $W'$ only after its whole subtree has failed, and by Lemma 5.10c every path to $W'$ has the same subtree.

So the branch inside $N^\ast$ is never cut. Each step adds a new edge, so the branch reaches $D=\emptyset$ after at most $|N^\ast|$ steps, unless the search returns another augmentation first.

(3) is the contrapositive of (2). The certificate is checked by re-running the closure at each leaf and checking the branching rule at each inner node. $\square$

#### 5.10C. The integrated procedure

**Algorithm 5.10f (UNIVERSAL-AUGMENT).**
1. *Normalisation.* Sort the clauses and remove duplicates. Drop variables that occur in no clause.
2. *Initial cover.* Greedy: scan the variables and take $j$ whenever $H_j$ is disjoint from the current cover.
3. *Global closure.* If $\mathrm{Cl}$ refutes $F=F_\emptyset$, output UNSAT.
4. *Augmentation discovery.* While $\Phi(M)>0$, let $u$ be the least uncovered vertex and run AUGMENT$(M,u)$. On failure, output UNSAT with the certificate of Theorem 5.10e(3).
5. *Certified exchange.* Set $M\leftarrow (M\setminus T(W))\cup N$. Assert disjointness and $U(M_{\rm new})\supseteq U(M_{\rm old})\cup\{u\}$.
6. *Reuse.* Keep the closure table indexed by $W$ across rounds.
7. *Output.* When $\Phi(M)=0$, set $x_j=1$ iff $j\in M$, and verify every original clause.

**Theorem 5.10g (correctness and termination).** UNIVERSAL-AUGMENT is a total deterministic decision and witness procedure for Positive Exact-One. It performs at most $\Phi(M_0)\le m$ successful augmentations and at most one failed augmentation.

*Proof.* Each round lowers $\Phi$ by at least one (Definition 5.10a, Theorem 5.10e(1)). UNSAT is output only after a closure refutation or a failed augmentation, both sound by Theorem 5.10e(3). A returned assignment is an exact cover, verified in step 7. Each AUGMENT terminates because the states $W$ form a finite set and every child strictly enlarges $W$. $\square$

**Theorem 5.10h (input-independent work bound).** Let $c_{\rm Cl}$ be the cost of one closure call. For Exact-One propagation implemented as in `checks/uaug/`, $c_{\rm Cl}=O(nm)$; with affine contraction, $c_{\rm Cl}=O(nm+mn^2/w)$, where $w$ is the word length. Then:
1. One AUGMENT visits at most $3\cdot2^{\lfloor (n-3)/2\rfloor}\,(n+1)$ states.
2. The whole procedure costs
$$O\bigl(m\,(n+1)\,2^{n/2}\,(c_{\rm Cl}+nm/w)\bigr)=O^\ast\bigl(2^{n/2}\bigr)=O^\ast(1.4143^n).$$
3. Running the procedure in lockstep with any other exact algorithm costs the minimum of the two bounds, up to a factor $2$. With Wahlström's X3SAT algorithm [Wah07] this gives $O^\ast(1.0984^n)$ in polynomial space. This last bound is EXTERN: it is the bound reported for [Wah07] in [HJS19] and has not been re-derived here.

*Proof.* Let the *pool* be $A(W)$. At the root the only demand is $u$, with at most three candidates. Choosing one of them removes all three from the pool, since they all contain $u$. At every later node the demanded vertex $v$ has at most two candidates:
- if it has two, each child removes both from the pool;
- if it has one, the child removes at least one.

So the number of leaves satisfies $L(p)\le\max\{L(p-1),2L(p-2)\}\le 2^{p/2}$, and the root contributes a factor $3$ with $p\le n-3$. The depth is at most $n$. A state costs $O(nm/w)$ to compute $T$, $D$ and the candidates, plus at most three closure calls. Multiply by the at most $m+1$ rounds. (3) is standard dovetailing. $\square$

#### 5.10D. Amortisation: the exact work law

Call a visited non-root state a *dead end* if it passed the closure but its subtree failed. Let $D(F)$ be the number of dead ends over the whole run.

**Theorem 5.10i (exact work law).** For every sound closure,
$$\#\text{states visited}\ \le\ (m+1)(n+1)+D(F),$$
so the total work is $O\bigl(((m+1)(n+1)+D(F))\,(c_{\rm Cl}+nm/w)\bigr)$. If the closure is complete on the states it is asked about, that is, it refutes $F_W$ whenever $F_W$ is unsatisfiable, then $D(F)=0$. The procedure then runs in $O\bigl(mn\,(c_{\rm Cl}+nm/w)\bigr)$.

*Proof.*
- *Counting.* Every visited state either lies on the successful path of its round (at most $n+1$ per round and $m+1$ rounds) or is a dead end. Children refuted by the closure are never entered.
- *Completeness case.* If the closure is complete and a child $W'$ passes it, then $F_{W'}$ is satisfiable. Take an exact cover $M^\ast\supseteq N'$ and let $C$ be the overlap closure of $N'\cup\{s_u\}$ in $M\cup M^\ast$, where $s_u$ is the $M^\ast$-edge containing $u$. Then $N'\subseteq N^\ast=(M^\ast\cap C)\setminus M$.
- The induction in the proof of Theorem 5.10e(2) runs unchanged from $N'$. So a successful leaf is reachable from $W'$, and some child of every non-terminal state on that branch passes the complete closure. Hence $W'$ is not a dead end. $\square$

**Corollary 5.10j (what a polynomial total bound is equivalent to).** The following are equivalent:
1. $P=NP$.
2. There is a sound closure, computable in polynomial time, for which $D(F)$ is polynomially bounded on all inputs.
3. There is a deterministic polynomial-time procedure that returns an augmentation for every satisfiable $F$, every partial cover $M$ and every $u\notin U(M)$.

*Proof.*
- (2)$\Rightarrow$(1): Theorem 5.10i together with Theorem 5.10g.
- (1)$\Rightarrow$(2): under $P=NP$ the exact satisfiability test of $F_W$ is a complete polynomial closure, so $D=0$.
- (3)$\Rightarrow$(1): run step 4 with this procedure; after at most $m$ calls the cover is complete or the output is wrong, and step 7 decides which.
- (1)$\Rightarrow$(3): AUGMENT with the complete closure makes at most $(n+1)$ states per round. $\square$

The amortisation theorems already established bound different quantities:
- the potential $\Phi$ bounds the successful rounds;
- T271.1 bounds the closure rounds;
- Corollary 5.5i bounds syndrome accumulation;
- Theorem 12.9 bounds a schedule once its potential and multiplier are given.

None of them charges dead ends. Theorem 5.10i isolates the single remaining quantity, the incompleteness $D(F)$ of the closure on the states that the demand-driven search actually visits. Every closure mechanism of §§5.5–5.9, §10 and T363 lowers $D(F)$ without affecting correctness. A polynomial bound on $D(F)$ for all inputs is, by Corollary 5.10j, the whole question.

#### 5.10E. Adversarial verification (evidence, not proof)

The program `checks/uaug/` (Rust, splitmix64) implements Algorithm 5.10f with two closure levels: 1 is Exact-One propagation; 2 adds $\mathbb F_2$ affine contraction. Every run asserts:
- the disjointness and preservation conditions of step 5;
- the verification of the original witness;
- agreement with a clause-branching DPLL reference, whenever the reference finishes within $10^5$ nodes.

| Input family | Instances | Result |
|---|---|---|
| exhaustive small dataset `lab/discovery/dataset.jsonl` ($n\le 6$) | 7,614 | all agree with the stored labels; at most 4 states per augmentation; 0 dead ends |
| random, $n\le 300$, $m/n\in\{0.5,0.62,0.65,0.8\}$ | 350 | all correct; at $n=300$, $m/n=0.62$: mean 461 (level 1) / 382 (level 2) states, max 1,144 / 943; mean dead ends 369 / 291 |
| planted, $n\le 450$, $m/n\in\{0.8,0.9,1.0\}$ | 150 | all correct; at $n=450$: mean dead ends 147 (level 1) / 35 (level 2) |
| Prism family $r\in\{8,\dots,60\}$ (COUNTERWITNESS-REGISTER §B) | 6 | solved by the initial cover; 0 augmentations |
| `counterexample_read2_unsat` ($n=24$) | 1 | UNSAT after 13 states |
| `r13-n150-m97-2` (historical unresolved instance) | 1 | SAT after 4 augmentations and 128 states; witness verified |
| SAC$_1$ counterexamples (34, $n\in\{300,600\}$) | 34 | all refuted; at most 35,014 (level 1) / 33,505 (level 2) states, almost all of them dead ends of the failing round (209,194 / 208,359 in total); DPLL hits its $10^5$ cap on 8 of them |
| r13c UNSAT ($n\in\{300,600,1200\}$) | 60 | all refuted; at most 54 / 102 / 1,886 states for $n=300/600/1200$ (level 1) |

Two observations from these runs:
- Level 2 lowers the number of dead ends by a factor of about 1.1–6 on random and planted instances, but hardly at all on the SAC$_1$ counterexamples. These instances were built to defeat local consistency, and affine contraction does not close that gap.
- The dead-end count grows with $n$ near the threshold. This is the quantity of Theorem 5.10i, and the data establish no growth law for it.

#### 5.10F. Conclusions

- **Established.**
  - Theorem 5.10b proves the exchange theorem for arbitrary hypergraph covers (Lean).
  - Algorithm 5.10d turns it into an executable, complete, demand-driven augmentation search whose state is the covered set (Lemma 5.10c, Theorem 5.10e).
  - The integrated procedure is a total, exact, certifying algorithm with at most $m$ successful rounds (Theorem 5.10g).
  - Its own input-independent bound is $O^\ast(2^{n/2})$; by dovetailing, $O^\ast(1.0984^n)$ [EXTERN].
  - Its exact work law is $O((mn+D(F))\cdot\mathrm{poly})$ (Theorem 5.10i).
- **Open.** A polynomial bound on the dead-end count $D(F)$ for some polynomial sound closure. This is equivalent to $P=NP$ (Corollary 5.10j). No statement about P versus NP follows from this subsection.

### 5.11. Counting transfer: characteristic polynomial, permanent and matching counts

This subsection records the exact transfer from Positive Exact-One to three counting quantities:
- the matroid characteristic polynomial at $3$;
- the permanent;
- the number of perfect matchings in cubic bipartite graphs.

It then states what the transfer gives as an algorithm. It distinguishes four kinds of statement: symbolic identities, construction of representations, evaluation of a scalar, and reconstruction of a witness.

**Recovered results.**

| Source | Statement as recorded | Status in the file | Use here |
|---|---|---|---|
| T209 (I1), `checks/T209/matroid_cut.py` | $\#\mathrm{SAT}=\chi_M(3)/2$, with $M$ the column matroid of a basis of $\ker[A\mid-\mathbf 1]$ | identity labelled proved; block verdict OFFEN; check by the full rank-generating sum, 150 instances, $N\le 9$ | Prop. 5.11a–b; the proofs are written out here |
| T209 §2 | count in $\mathrm{poly}\cdot\min\{2^{N-r_2},2^{r_C},3^{2b_3}\}$; all three parameters are $\Theta(N)$ on expanders | stated | Thm 5.11e(1) |
| T7, Lemma O1-B | a polynomial map $G\mapsto B(G)$ with $\mathrm{Pf}(B(G))=\#PM(G)$ for all bipartite $G$ would give $FP=\#P$; FKT covers the planar case | BEWIESEN | Thm 5.11d |
| T41, Thm D4 | read-twice instances: $C=\#PM(G_\varphi)$; $C\bmod 2=\det$ over $\mathbb F_2$; exact in the planar case | BEWIESEN, 300 checks | Prop. 5.11c |
| T96 | permanent by dynamic programming over multiplicity vectors, $O(ntK)$ | verified; restricted class | Thm 5.11e(1) |
| T99 | permanent as a component of a colouring partition function | CLAIMED; known mathematics | not used |
| T52, T53 | formal functional quantifier elimination is VNP-complete; values on Boolean inputs are cheap | CLAIMED; symbolic | §5.11D |
| V17 Prop 9.35, Thm 9.30 | counting with a supplied tensor train costs $O(nR^2)$; uniform polynomial construction would give $FP=\#P$ | proved | §5.11D |
| V17 §9.10, Prop 9.11, Prop 9.45; T269 | inclusion–exclusion counting $m\kappa\,\mathrm{poly}(N)$ (output-sensitive); recursive contraction $O(2^{b+s})$; Bonferroni $O(m^K\mathrm{poly})$ | proved | Thm 5.11e(1) |
| T271.2 (= Thm 9.55) | $T(F)\le 2^{\min(d_P,d_D)}\mathrm{poly}(N)$ | PROVED, 95/95; open for $d_P,d_D=\omega(\log N)$ | Thm 5.11e(1) |
| T270 | a uniform polynomial evaluator of $Z_w$ would give $FP=\#P$; counts modulo $p$ can vanish on satisfiable instances | stated (literature cited from memory) | §5.11D |
| T272, Cor 3.1 | extremal rank class: count in $O(n)$ | BEWIESEN, 60/60; restricted class | Thm 5.11e(1) |
| V28 Prop 4.4 | recursive tensor compensation costs $O(t)$ for explicitly supplied factors; no procedure for compact input | stated | §5.11D |
| S0037 / E2 | resource transfer for one-pass algorithms; the "iff" holds only at $\beta=1$ | WIDERLEGT as stated; exact form proved | not applicable to counting |
| V17 Thm 11.5 | input-relative amortised work, given the premise $w_i+\Delta\Psi\le Q(N)\Delta u$ | BEWIESEN; yields no polynomiality | §5.11D |
| matrix characteristic polynomial $\det(tI-B)$ over $\mathbb F_3$; "shared tensor bases"; "mixed-rank reduction"; recursive Gram evaluation; "aggregate compensation" | — | not found | — |
| uniform polynomial counting algorithm for $\#$Positive Exact-One, the $0/1$ permanent, cubic bipartite $\#PM$ or $\chi_M(3)$ | — | **not found**; the statements recorded are the conditional implications above | — |

#### 5.11A. The GF(3) transfer

Let $F$ be a normalised instance with $m$ clauses of three distinct variables. Let $A\in\mathbb F_3^{m\times n}$ be its incidence matrix, so every row has three entries $1$ and $A\mathbf 1=0$ over $\mathbb F_3$. Put $H=[A\mid-\mathbf 1]\in\mathbb F_3^{m\times(n+1)}$.

**Proposition 5.11a (two-to-one transfer).** The map
$$(x,\varepsilon)\longmapsto\bigl(\varepsilon(x+\mathbf 1),\ \varepsilon\bigr),\qquad x\in\mathrm{Sol}(F),\ \varepsilon\in\{1,2\},$$
is a bijection from $\mathrm{Sol}(F)\times\{1,2\}$ onto the nowhere-zero vectors of $\ker H$. Hence the number of nowhere-zero vectors of $\ker H$ is $2\,\#\mathrm{SAT}(F)$.

*Proof.* Let $(z,t)\in\mathbb F_3^{n+1}$ be nowhere-zero with $Az=t\mathbf 1$. Put $x=t^{-1}z-\mathbf 1$. Since $t^{-1}z_i\in\{1,2\}$, we have $x\in\{0,1\}^n$. Also $Ax=t^{-1}Az-A\mathbf 1=\mathbf 1$. Over $\mathbb F_3$ a sum of three bits equals $1$ exactly when one of them is $1$, so $x\in\mathrm{Sol}(F)$, and $(z,t)$ is the image of $(x,t)$. Conversely, the image of $(x,\varepsilon)$ is nowhere-zero, and $A\varepsilon(x+\mathbf 1)=\varepsilon\mathbf 1$. $\square$

**Proposition 5.11b (characteristic polynomial; Crapo–Rota).** Let $C\subseteq\mathbb F_q^E$ be a subspace, and let $M_C$ be the column matroid of any matrix whose rows span $C$. Then the number of nowhere-zero vectors of $C$ is $\chi_{M_C}(q)$. With $C=\ker H$ (so $M_C=M(H)^\ast$),
$$\#\mathrm{SAT}(F)=\tfrac12\,\chi_{M(H)^\ast}(3).$$

*Proof.* The vectors of $C$ vanishing on $X\subseteq E$ form a subspace of dimension $r(E)-r(X)$, where $r$ is the rank function of $M_C$. By inclusion–exclusion, the number of nowhere-zero vectors is $\sum_{X\subseteq E}(-1)^{|X|}q^{\,r(E)-r(X)}=\chi_{M_C}(q)$. This is the critical theorem of Crapo and Rota [CR70]. Then apply Proposition 5.11a. $\square$

*Representation and evaluation.*
- The representation is cheap. A basis of $\ker H$ takes $O(mn\min(m,n))$ operations in $\mathbb F_3$ by Gaussian elimination, and it determines $M_C$.
- The scalar $\chi_{M_C}(3)$ is, by Proposition 5.11b, exactly $2\,\#\mathrm{SAT}(F)$. Evaluating it only at $3$ is therefore the counting problem itself, not a simplification of it.
- The inclusion–exclusion sum costs $O(2^{n+1}\,mn^2)$.
- This polynomial must not be confused with the *matrix* characteristic polynomial $\det(tI-B)$. That one is computable in $O(n^3)$ field operations for any square $B$, but it is a different object: it is not a matroid invariant of $\ker H$ and does not count nowhere-zero vectors.

#### 5.11B. Permanent and cubic bipartite matchings

**Proposition 5.11c (matching bijection).** Let $G$ be a cubic bipartite graph with sides $U,W$, $|U|=|W|=k$, and biadjacency matrix $B_G$. Let $F_G$ have one clause per vertex, consisting of the three incident edges, and one variable per edge. Then the witnesses of $F_G$ are exactly the indicator vectors of the perfect matchings of $G$, and
$$\operatorname{perm}(B_G)=\#\mathrm{SAT}(F_G).$$

*Proof.* A witness chooses exactly one edge at every vertex, which is the definition of a perfect matching. The permanent of a $0/1$ biadjacency matrix counts the perfect matchings. $\square$

Every variable of $F_G$ occurs in exactly two clauses. So $F_G$ lies in the matching class of §11.4:
- its decision problem is in P;
- it is always satisfiable, since a regular bipartite graph has a perfect matching (König–Hall);
- a witness is constructed by bipartite matching.

The difficulty of counting $\operatorname{perm}(B_G)$ therefore says nothing about deciding $F_G$. Construction of one matching and counting of all matchings are different problems.

**Theorem 5.11d (reduction chain, recovered from the literature).** The following polynomial-time reductions are known:
1. Deciding general Positive Exact-One reduces to computing $\#\mathrm{SAT}$: decide by testing whether $\#\mathrm{SAT}(F)>0$.
2. $\#\mathrm{SAT}$ reduces by polynomial-time Turing reductions to the $0/1$ permanent, which is $\#P$-complete [Val79].
3. The $0/1$ permanent reduces to the number of perfect matchings in $3$-regular bipartite graphs, which is $\#P$-complete [DL92].
4. By Propositions 5.11a–5.11c, each of these quantities is also an evaluation $\chi_{M}(3)$ of a $\mathbb F_3$-represented matroid of polynomial size.

Consequently, a deterministic algorithm that computes any one of these quantities for all inputs in time $T(N)$ decides general Positive Exact-One in time $\mathrm{poly}(N)\cdot T(\mathrm{poly}(N))$, and returns a witness after $n$ further self-reduction calls. If $T$ is polynomial, then $FP=\#P$, so $P=PP\supseteq NP$.

*Proof.* (1) is immediate. (2) and (3) are the cited theorems. (4) applies Propositions 5.11a–5.11c to the instances produced in (2) and (3). For a witness, fix variables one at a time and keep each choice whose count is positive. $\square$

The counting route requires a strictly stronger collapse ($FP=\#P$) than the decision route ($P=NP$). It is a valid sufficient route, not an equivalent one.

#### 5.11C. What the transfer gives as an algorithm

**Theorem 5.11e (strongest established counting bound).** Let $N$ denote the input size.
1. *Repository algorithms.*
   - The exact counters recovered above run in $\mathrm{poly}(N)$ times one of the following factors:
     - $\min\{2^{N-r_2},2^{r_C},3^{2b_3}\}$ (T209);
     - $2^{\min(d_P,d_D)}$ (T271.2);
     - $2^{b+s}$ (V17, Prop. 9.11);
     - $m\kappa$ (V17 §9.10);
     - $O(nR^2)$ for a supplied tensor train.
   - They are polynomial on the restricted classes listed in the table: planar read-twice instances, the extremal rank class, and proportional columns.
   - The only input-independent bound among them is the inclusion–exclusion sum of Proposition 5.11b, which costs $O(2^{n+1}mn^2)$.
2. *Literature.*
   - Hoi, Jain and Stephan count X3SAT solutions in $O(1.1120^n)$ [HJS20]. Positive Exact-One is a special case.
   - Ryser's formula computes $\operatorname{perm}(B_G)$ in $O(2^kk)$.
3. *Decision and witness by counting.* $\mathrm{SAT}(F)\iff\#\mathrm{SAT}(F)>0$. A witness follows from at most $n$ further counts by self-reduction. Total cost: $O^\ast(1.1120^n)$ (EXTERN [HJS20]).
4. *Comparison.* This is weaker than the decision bound $O^\ast(1.0984^n)$ of Theorem 5.10h(3). The counting transfer therefore does not improve the established input-independent bound for Positive Exact-One.

*Proof.* (1) The files cited in the table, together with Proposition 5.11b. (2) The cited results. (3) Self-reducibility. (4) Comparison of the two bases. $\square$

#### 5.11D. Conclusions

- **Recovered.**
  - The identity $\#\mathrm{SAT}=\chi_M(3)/2$ (T209).
  - Read-twice instances: matching counts, and the planar and mod-2 cases (T41).
  - The parameterised exact counters (T209, T271, V17, T272).
  - The conditional implications "uniform polynomial counting $\Rightarrow FP=\#P$" (T7, V17 Prop 9.35, T270).
- **Written out here.**
  - The proofs of Propositions 5.11a and 5.11b. The second is the critical theorem of Crapo and Rota [CR70], proved by inclusion–exclusion.
  - The matching bijection of Proposition 5.11c.
  - The reduction chain of Theorem 5.11d, assembled from [Val79] and [DL92].
- **Composition without materialisation.**
  - All operations named in the request are exact and compose soundly: tensor-basis compensation, observational quotients, SAT/UNSAT cancellation, evaluation of $\chi_M$ at $3$, permanent and matching counts, weighted certificate transport, functional quantifier elimination, and witness recovery.
  - However, every scalar they produce on a general instance is $\#\mathrm{SAT}(F)$, or a quantity from which it is recovered by the reductions above.
  - The cost of each recovered evaluator is governed by a width, rank or tensor parameter. No recovered theorem bounds any of these parameters uniformly; T209 §2 records that all three of its parameters are $\Theta(N)$ on expanders.
  - Functional quantifier elimination is cheap as a value on Boolean inputs but VNP-complete as a formal polynomial (T53).
  - The amortisation theorems (V17 Thm 11.5, S0037/E2) produce no polynomiality.
- **Result.**
  - The strongest established transfer is the exact reduction chain of Theorem 5.11d, together with the counting bound $O^\ast(1.1120^n)$ of Theorem 5.11e.
  - No deterministic polynomial-time algorithm for $\#\mathrm{SAT}$, the $0/1$ permanent, cubic bipartite $\#PM$ or $\chi_M(3)$ is established, in this repository or in the cited literature. Any such algorithm would give $FP=\#P$, a stronger collapse than $P=NP$.
  - No statement about P versus NP follows.

### 5.12. Quantum Morpher Streams: exact classical contraction and reconstruction

A Morpher stream in the Universal Evolutionary Blow-Up Hypergraph carries a function on ordered binary boundary coordinates. At a hyperedge it identifies common coordinates, multiplies the incident functions and sums out the internal coordinates. Affine maps, phase changes and restrictions act on the functions before or after this contraction. The representation below gives exact classical operations on these messages, including a witness in the original coordinate order. The work bound counts the intermediate components actually generated by the stream.

#### 5.12A. Recovered constructions and their scope

The universal Exact-One generator `0x16` has support $\{001,010,100\}$. Its unnormalised state is the sum of those three basis vectors. Dividing by $\sqrt{3}$ gives the W state, and the reversible diagonal phase operation is $Z^{\otimes 3}\mathrm{CCZ}$ by §6.4. The stream can use the unnormalised indicator for exact arithmetic. An affine bijection of binary coordinates has an affine inverse, addition of a quadratic phase is its own inverse, and an unnormalised binary partial Hadamard is a contraction with kernel $(-1)^{x\cdot y}$. Its inverse is the same transform with the reciprocal power-of-two scale. The contraction lemma below applies to each of these maps. Proposition 6.5 and BTC-T021–T023 identify the exact scalar delivered by the global selector construction and the distinction between its quadratic slices and its joint cubic phase.

T264 records the one-hot RGB encoding, composition of relative colour hyperedges, and the $S_3$ symmetry quotient. T357 gives the reversible colour/defect split over $\mathbb F_3$,

$$c=a+2b,\qquad d=b-c(c-1)/2,\qquad b=d+c(c-1)/2,\qquad a=c-2b.$$

Setting $d=0$ selects the three allowed colour representatives of T357. In the binary stream, the one-hot colour support is a sum of three singleton affine indicators. The ternary coordinate change and its inverse supply a local RGB encoding and lift. A change of this kind on a general binary message requires a separate representation of its pullback. RGB symmetry merging requires the invariant observations of T264 and, for counts, orbit multiplicities.

The recursive reductions used here are the feature minimisation, independent tensor factors and block elimination of §5.7, the mixed shared-direction and residual lift of Theorem 10.4b, and the observable quotient T76 (§7.9–7.10). The resulting common basis below is a linear basis of supplied boundary functions. T346–T347 and §6.2 supply the scalar Gauss-sum operation. T363 supplies the PHASE–XOR quotient and conditional polar reductions on the feasible relation. BTC-T007 separates quotient size from its construction cost, and BTC-T019 tracks the overlap of scopes under composition. In the present stream the scopes enter the affine intersections, and the cost is charged to the candidates actually produced. These results concern different spaces and can be used at the same hyperedge with their respective certificates.

#### 5.12B. Affine-quadratic messages and polar contraction

Work over $\mathbb F_2$ for the coordinates. For the weighted message use exact coefficients, for example $c_i\in\mathbb Q(i)$. Denote a single component by $\phi_{A,q}(x)=(-1)^{q(x)}\mathbf 1_A(x)$, where $A$ is affine and $q$ is a multilinear Boolean polynomial of degree at most two. The message is

$$f(x)=\sum_{i=1}^{k}c_i\phi_{A_i,q_i}(x).$$

Multiplication of two components intersects their supports and adds their phases modulo two after putting both in the same coordinates. Identifying ports adds affine equations. Restriction by an affine equation can be implemented by intersecting the support in the original coordinates or by parametrising the intersection and substituting affine forms into the phase. Both operations preserve the component form. An inconsistent support is the zero component.

**Lemma 5.12a (symbolic fibre contraction).** Under any affine projection, the sum of a single component over the fibres is zero or one component times a power of two. It has a dense representation computable by elimination in $O(n^3)$ binary operations and $O(n^2)$ bits of workspace, with $n$ bounding the total coordinate dimension and the supports given by reduced equations. Affine constraints for identifying ports can be included in the projection.

*Proof.* Write the support in affine coordinates as $x=x_0+Tu+Vz$, where $u$ parametrises its image and the columns of $V$ form a basis of the kernel of projection on the support. Every image point then has a fibre indexed once by $z\in\mathbb F_2^s$. The polar matrix of the quadratic part in $z$ is alternating and independent of $u$. Its symplectic basis has $r$ pairs and $s-2r$ radical directions. In that basis the phase is

$$q_0(u)+\sum_{j=1}^{r}(a_jb_j+\alpha_j(u)a_j+\beta_j(u)b_j)
       +\sum_{\ell=1}^{s-2r}\gamma_\ell(u)z_\ell,$$

where $\alpha_j,\beta_j,\gamma_\ell$ are affine. The sum over each pair is $2(-1)^{\alpha_j(u)\beta_j(u)}$ by summing first over $b_j$. The sum over a radical direction is $2\mathbf 1_{\{\gamma_\ell(u)=0\}}$. Therefore the contracted component has weight $2^{s-r}$, phase $q_0+\sum_j\alpha_j\beta_j$ and support given by the image equations and the radical equations $\gamma_\ell=0$. Re-express these in the surviving coordinates by an affine left inverse on the image. Gaussian elimination, polar elimination and substitution into the dense quadratic matrix take $O(n^3)$ binary operations. $\square$

In particular, a binary hyperedge with $k_L,k_R$ input components generates at most $k_L k_R$ pair candidates and at most one output component per candidate. This holds for simultaneous removal of any number of internal coordinates. For two products on disjoint coordinates the tensor product can remain factored. If a contraction and its observation both split on that product, the scalar factors multiply and the separate contractions suffice. A general coupling is handled by intersecting supports on its actual common coordinates. A sum over internal coordinates gives a marginal. For a signed message, a marginal can cancel even on a nonempty fibre. The support observation $\sum_z |f(u,z)|^2$ is available by applying the same contraction to the pairs of components in $\bar f f$ and is positive exactly on the projected support. For a Boolean indicator $f$, its usual marginal already has this property.

#### 5.12C. Implicit Gram evaluation and shared bases

**Theorem 5.12b (classical nonzero test).** For $G_{ij}=\sum_{x\in A_i\cap A_j}(-1)^{q_i(x)+q_j(x)}$, one has

$$\|f\|^2=\sum_x |f(x)|^2=c^\dagger Gc.$$

Hence $c^\dagger Gc>0$ exactly when the state has support. Expanding the norm and interchanging finite sums proves the identity. Lemma 5.12a with no surviving coordinate computes each entry as zero or a signed power of two, including the sign of a constant phase. It suffices to stream the entries and accumulate the scalar. If $c_i=a_i/D$ with common positive denominator $D$ and Gaussian-integer numerators of at most $b$ bits per part, the integer numerator of the answer has $B=O(n+2b+\log(k+1))$ bits since $|G_{ij}|\le 2^n$. With $M(B)$ the cost of multiplying $B$-bit integers, the numerator takes $O(k^2(n^3+M(B)))$ bit operations and $O(n^2+B)$ extra space. Keeping the denominator as $D^2$ avoids computing it for the zero test. A conversion from separately encoded rational coefficients to this common-denominator form is charged if needed.

**Proposition 5.12c (exact basis compensation).** A supplied set of $p$ components on a common ordered interface can be replaced by a linearly independent subset spanning the same function space. For an independent index set $I$, the Gram minor $G_{II}$ is positive definite. The solution $a$ of $G_{II}a=G_{Ij}$ gives the projection coefficients of component $j$ onto that span. Its squared residual is $G_{jj}-G_{jI}a$. A zero residual certifies the exact function identity $\phi_j=\sum_{i\in I}a_i\phi_i$. Transfer its weights by this identity, including in every message using the shared basis. A positive residual adds a basis direction. All products, projections and later observations are linear in each input function separately, so this substitution preserves every such use.

For a batch, assemble at most $p^2$ Gram entries, find the pivot subset by exact fraction-free symmetric elimination, and solve the final principal system for the necessary weights. For entries bounded by $2^n$, Hadamard's determinant bound bounds the minors by $2^{O(p(n+\log(p+1)))}$. Fraction-free elimination and exact solution with a common principal determinant use $O(p^3)$ integer arithmetic operations for the basis and the coordinates of all supplied components. For one weight vector, use $B'=O(b+p(n+\log(p+1)))$ bits per integer, in addition to the incoming common denominator. With schoolbook arithmetic and exact division a conservative cost is $O(p^2n^3+p^3(B')^2)$ bit operations. The Gram matrix stores $O(p^2 n)$ bits and the working elimination matrix uses $O(p^2 B')$ bits. A family of $a$ messages in that basis uses at most another $O(ap^2)$ arithmetic operations for weight transfer, with the input bit bound taken over the family. The common output denominator can be stored as the incoming denominator times the principal determinant.

For complementary phases on the same support, write $\ell=q_i+q_j$. If $\ell$ is affine on the support, the pair sum and pair difference are respectively $2\phi_{A\cap\{\ell=0\},q_i}$ and $2\phi_{A\cap\{\ell=1\},q_i}$. With unequal coefficients, remove a matching pair of weights by this identity and keep the remaining weight. A constant $\ell=1$ gives exact cancellation for equal weights. A general quadratic $\ell$ requires the quadratic filter or the Gram calculation. Testing equality of two entire messages uses the norm of their difference with the cost of its actual component list.

T76 gives a second, observation-specific reduction. For reachable states spanned by the columns of $U$ and allowed linear observations by the columns of $V$, the invisible subspace is $\operatorname{col}U\cap(\operatorname{col}V)^\perp$. The observable dimension is $\operatorname{rank}(V^{\mathsf T}U)$ by rank-nullity. An update $D$ can operate on a stored quotient $C$ if $\ker C\subseteq\ker(CD)$ on the reachable domain (§7.9–7.10), since $CD$ then factors through $C$. A changed observation, including a witness pin, can use the old quotient only if its observation map vanishes on the old kernel. For affine-quadratic states and queries the matrix entries $\langle v,u\rangle$ can be computed by the same cross-Gram operation. Full-function basis compensation uses equality on the entire interface. Observable compensation uses this kernel condition for the proposed continuations.

#### 5.12D. Construction, demand and witness

Start with the three singleton components of each local `0x16` indicator, or impose the affine parity condition and use $(1+(-1)^q)/2$ for its remaining quadratic defect. Use an ordered schedule of the hypergraph's factor compositions (§7). At a demanded node, pull input supports and phases into the port coordinates, multiply, and apply Lemma 5.12a to the internal fibre. Merge equal or complementary terms when certified, then apply Proposition 5.12c as needed. Keep independent factors and executable inverse maps factored. Share exact repeated subexpressions, keyed by the operation, ordered coordinate maps, and any restrictions and observation they depend on. A cache entry can serve a different observation through an explicit kernel certificate. Certificate construction, failed comparisons and cache lookups have a cost. A direct syntactic key suffices for exact reuse of identical computations.

For a T363 node represented as a feasible affine window and a list of zero-phase equations, PHASE–XOR quotients by the affine part of the phase span and restricts the window. An affine phase in the span vanishes on every solution, and a constant $1$ in the span certifies emptiness. For the polar rule use an allowed direction $v$ and a pivot satisfying $q_\star(y+v)=q_\star(y)+1$, with $y$ in an affine transversal of $v$ in the window. Exactly one point of each fibre solves the pivot, namely $x=y+q_\star(y)v$. The other equations become $s(y)+q_\star(y)(s(y+v)+s(y))=0$. Use the degree certificate of T363 §23.20 before continuing in the quadratic representation. In particular, if $c$ is the homogeneous linear coefficient of the difference of $s$ and $B_\star$ is the quadratic part of the pivot, the cubic coefficient is $B_\star\wedge c$. The allowed elimination records the lift and preserves the number of solutions by bijection. The productive PHASE–XOR and polar dimension drops occur at most $n$ times on one such path. The path can stop with a residual that requires contraction or another exact evaluator. A Boolean substitution or a support-preserving observation carries a general signed weight only when its weights or pullback are also certified.

**Theorem 5.12d (first witness and the amplitude).** Given the compressed indicator in the coordinates in which the witness is required, apply Theorem 5.12b once to test existence. In the chosen coordinate order, test the current prefix extended by $x_j=0$. Keep it if the norm is positive and use $x_j=1$ otherwise. Restricting the list just intersects each support with one affine equation, so the component count never increases. The two slices partition the preceding support, which is nonempty by induction. At the end the unique retained point is the lexicographically first point in the support. In general the result is the first nonzero coordinate of the supplied function, and for the indicator it is the first satisfying assignment. For $n$ coordinates it takes at most $n+1$ norm calls, $O((n+1)k^2(n^3+M(B)))$ bit operations for nonempty input lists and $O(k n^2+B)$ workspace beyond the supplied list. In §6.2 coordinates, an original-variable pin can instead be added to the original affine parametrisation before projection, or evaluated by its induced equation when that original variable is a function of the retained coordinates. A lift from a witness in reduced coordinates provides a valid original witness. Taking the first original witness uses original-coordinate pins or a lift certified to preserve their order.

With the $h$ basis phases of §6.4 the state can be taken to be the Boolean indicator

$$f(t)=2^{-h}\sum_{s\in\mathbb F_2^h}(-1)^{\sum_j s_jq_j(t)}
      =\prod_{j=1}^h \frac{1+(-1)^{q_j(t)}}{2}.$$

Consequently $\|f\|^2=\sum_t f(t)=M$, the effective count, and the amplitude of Proposition 6.5 is $2^{-\rho}M=2^{-d}\#F$. This gives the exact density and all required existence tests by classical arithmetic. For a supplied compact indicator the linear sum uses just $k$ one-component Gauss sums. The same shortcut works for pinned indicators, and its bit cost follows from the same signed power-of-two bound. A generic signed state uses the norm to avoid cancellations between distinct points. For the expanded character list, streaming the $2^h$ Gauss sums of Theorem 6.2 takes $O^*(2^h)$ time and polynomial working space, also under affine pins in the original parametrisation. This supplies an exact fallback without a quadratic loop over the expanded list. To obtain the unpinned amplitude use the unpinned count and its original normalisation.

#### 5.12E. Work of the realised stream and polynomial closure

Let $N$ be the input length and $n$ bound the number of coordinates in each operation. Include every distinct demanded node and pin context in the realised schedule, counting a recomputation as a fresh operation. For each binary contraction $v$, let $P_v=k_{v,L}k_{v,R}$ be the candidate count, $p_v\le P_v$ the count entering the basis step, and $b_v$ a bit bound on numerators and denominators through that step, including the sizes before cancellation. Set $B_v=b_v+O(n+\log(P_v+1))$ for the integer arithmetic in forming candidates on a common denominator. One upper bound on the construction work is

$$T_{\rm prep}+T_{\rm reuse}+T_{\rm obs}
  +O\!\left(\sum_v\left[P_v(n^3+B_v^2)+p_v^2 n^3
      +p_v^3\bigl(b_v+p_v(n+\log(p_v+1))\bigr)^2\right]\right).$$

Here $T_{\rm prep}$ covers the schedule, leaves, affine maps and any T363 preprocessing, $T_{\rm reuse}$ covers comparisons, canonicalisation, storage and lookups, and $T_{\rm obs}$ covers additional quotient tests and transfers of shared coefficient vectors. Omit the basis terms at nodes that only stream sums or use a previously certified transfer. Charge final evaluation and the witness tests by Theorems 5.12b and 5.12d, or charge all direct lifting steps and validate the resulting witness in the original clauses. Space can be bounded by the data for the live messages, recorded lifts, cached states and peak local workspace. In particular, none of these operation bounds requires a table indexed by all assignments to an interface.

Small output rank after a merge does not bound the number of pair candidates needed to discover it. In a contraction tree containing $m_v$ original `0x16` leaves beneath $v$, the direct pair rule gives $k_v\le 3^{m_v}$ before any compensation. For an uncompensated tree with integral unit leaf weights, each original term contributes a coefficient of magnitude at most $2^{s_v}$, where $s_v$ counts the binary coordinates summed at all nodes beneath and including $v$. Even after adding identical coefficients, their bit length is $O(m_v+s_v+1)$. Basis changes introduce the determinant factors of Proposition 5.12c, so the realised bound tracks those bit lengths as well. In a shared DAG the same child may enter both ports. Sharing its construction then saves a repeated call, while the parent still incurs the pair work and can multiply its coefficient magnitudes.

For $m$ disjoint parity-eliminated Exact-One clauses, take local coordinates so that $q_j=u_jv_j$. Products of the two local functions $1$ and $(-1)^{u_jv_j}$ give $2^m$ linearly independent phases since each local pair is independent and tensor products of bases are independent. Exact Gram deletion on those supplied phases keeps every one. Keeping the factors apart and contracting separately evaluates the same example with $O(m)$ constant-size contractions. This calculation concerns the work of expansion and deletion on a particular list. It leaves open uniform compensation that changes the representation or the order of the contractions.

The resource-transfer records S0037 (`Q-156fa9c912:S0037`) and E2 (`Q-0b7da33369:S0011`) concern an explicitly supplied one-pass implementation and the accumulation of its layer circuits and decoder. Use the corrected scopes in `theory/consolidation/recovery/A-proofbook-graph.md` and the audit item E10. For the stream above, a supplied bounded-space implementation can use that transfer by encoding the live components, maps and any retained lift or decoder state. Its time between observations includes the candidate generation, all elimination arithmetic, lookups and recomputations. The transfer evaluates the supplied updates and decoder and gives no construction of either from their mere circuit-size bound.

V17 Theorem 11.5, §12.4 and the exact `telescope_exact` identity in audit item E16 give the corresponding amortised implication. Let $w_j$ charge the actual events just listed, including witness work, let $u_j$ be a remaining-work clock, and suppose a nonnegative potential $\Psi_j$ certifies

$$w_j+\Psi_{j+1}-\Psi_j\le Q(N)(u_j-u_{j+1}).$$

Summing gives $\sum_j w_j\le Q(N)(u_0-u_T)+\Psi_0-\Psi_T$. Thus a uniformly executable schedule with polynomial preparation, polynomial $Q(N)(u_0-u_T)+\Psi_0$, and charged decoding suffices for uniform polynomial construction, evaluation and reconstruction. An indirect proof exhibiting one uniform procedure and this bound suffices. The premises are about total charged work. A branch or a merge can spend work even when the remaining dimension falls, and a reused computation is charged when first constructed. A decline in rank alone cannot pay for all pair candidates, fresh demand contexts and coefficient growth.

The recovered theorems establish exact closure under the stated operations and polynomial evaluation and reconstruction relative to an available finite component list and its bit size. The realised-stream bound and the amortised implication give a constructive end-to-end criterion. The recovered results supply neither a uniformly polynomial charged schedule for every input nor a lower bound against all such schedules. In particular, an unconditional polynomial construction of the exact root indicator followed by its one-component sums would also give exact counting. The lexicographic witness result applies even when only a nonzero-support observation is maintained, provided it remains valid under the original-coordinate pins.

**Rust reference.** The signed-component example implements multiplication in shared coordinates, symbolic contraction of a trailing internal block, the streamed Gram test and reconstruction on a supplied list. It calls the pinned RustedDuck `AffineSpace` and `gauss_sum` kernels used in T346–T347. Its integer numerators are checked fixed-width values and its coordinates use `u128` masks. Section 5.12G gives the separate unrestricted Exact-One entry of the same stream, with variable-length binary syndromes and explicit witness lifts. [Source](../checks/t316/examples/quantum_morpher.rs)

#### 5.12F. From an arbitrary Positive Exact-One input to reconstruction

Let $F$ have $m$ clauses on $n$ occurring variables, and let $N$ be its explicit input length after reading the clause identifiers in their original encoding. Use the universal `0x16` relation for each clause. First intersect their affine parity equations, obtaining

$$ A=\{x\in\mathbb F_2^n:x_a+x_b+x_c=1\text{ for each clause }(a,b,c)\}. $$

If $A$ is empty, the instance is infeasible. Otherwise let $x=x_0+Ut$ be a bijective parametrisation, with $t\in\mathbb F_2^d$. For clause $j=(a,b,c)$, set $q_j(t)=(x_0+Ut)_a(x_0+Ut)_b$. On odd parity, the product of the first two bits is one exactly on the forbidden pattern $111$. Thus $x_0+Ut$ satisfies the original clauses exactly when every $q_j(t)=0$. This also holds with repeated occurrences in a clause. Choose a basis $q_1',\ldots,q_h'$ of the span of the $q_j$ in multilinear coefficient coordinates, including the constant and linear terms. All the clauses hold on $A$ exactly where all the basis phases vanish. This is the exact span reduction used in T315–T316 and preserves support under every original-coordinate pin.

The factored indicator of the original instance on $A$ is $\prod_{j=1}^h(1+(-1)^{q_j'(t)})/2$. Let $p$ be a prefix in the original coordinates and $A_p=\{t:x_0+Ut\text{ extends }p\}$. This is an affine slice. The numerator of its selector sum is

$$ S_p=\sum_{\lambda\in\mathbb F_2^h}
       \sum_{t\in A_p}(-1)^{\sum_j\lambda_j q_j'(t)}. $$

For any $t$ with a nonzero phase bit, toggling the corresponding selector pairs terms of opposite sign. At every other $t$ the inner character expansion at that point contributes $2^h$. Therefore $S_p$ is nonnegative, and $S_p\ne0$ exactly when the prefix extends to a valid assignment. In the normalisation of §6.4–6.5 the unpinned amplitude is $2^{-d-h}S_{\varnothing}$. For reconstruction, the zero test suffices. On a known live prefix, a live extension by zero can be kept, and a zero test on that extension makes the extension by one live. After at most $n+1$ tests the assignment is read in the original coordinates. Verify it against every original clause before returning it. For a method that instead supplies an explicit live child or a certified terminal lift, this prefix order is optional.

**Connection to the certified endpoint.** The signed components have common affine support $A$ and phases given by the selector combinations. With unit component weights the function is $2^h$ times the original indicator. Its pinned squared norm is $2^h S_p$, so the Gram entry probe of `QuantumMorpher.reconstruct_from_fibres` and the streamed scalar probe make the same support decision. Lemma 5.12a supplies each Gram entry by intersecting the affine pins and contracting the sum of the two phases. The Lean extension certifies the clause-to-support identity with the original indexed clauses and the uncompressed family of selector indices, as well as soundness and completeness at the fibre endpoint with exact fibre certificates. It also proves unconditional correctness of an explicit finite-sum reference probe. The symbolic Gauss-sum implementation and its resource bound below are paper derivations. [Lean extension](../lean/PNP_MorpherExactOne.lean) · [Fibre endpoint](../lean/QuantumMorpher.lean)

**Cost from the input.** Affine elimination and construction of the dense phase coefficients take $O(N^3)$ indexed bit operations after remapping the occurring variable identifiers. The coefficient rows have $1+d+\binom d2$ bits, so selecting the phase basis takes $O(N^4)$ bit operations and $O(N^3)$ space. Each tested prefix can be converted into a reduced affine slice in $O(N^3)$ bit operations. Enumerate the $h$ selector bits in Gray order, storing only the current combined quadratic phase, whose update costs $O(N^2)$ bit operations. For that phase one scalar contraction takes $O(N^3)$ bit operations by Lemma 5.12a. The signed accumulator always has $O(d+h+1)$ bits because every summand has magnitude at most $2^d$ and there are at most $2^h$ summands. The setup, all prefix tests, exact arithmetic, reconstruction and original-clause verification together use $O((1+2^h)N^4)$ indexed bit operations and $O(N^3)$ bits of working space. In a sequential bit model each indexed access can instead be implemented by a scan of the polynomial-size work tapes, giving, for example, the conservative bound $O((1+2^h)N^8)$. The computation stores a factored input, one prefix, one phase and contraction workspace at a time. In particular it uses no assignment table, boundary table, expanded phase list or materialised Gram matrix. This bound gives a polynomial-time witness construction when $h=O(\log N)$.

**Direct affine lift for one witness.** Select the phase basis from the original rows, as permitted by Lemma 6.5a. Each basis phase is then still a product $q'_j=\ell_j k_j$ of two affine forms. The common zero set is exactly the union of the affine sections obtained by choosing one equation from $\{\ell_j=0,k_j=0\}$ for each $j$. For any solution, at least one factor of each product vanishes, and every consistent section makes the entire span of phases vanish. Lean proves the corresponding union identity for the original clauses on their parity window in `satisfies_iff_affine_section`.

Explore these choices in a fixed depth-first order with the current affine equations in row echelon form. Reduce each proposed row against the existing pivots. A zero row with right-hand side one discards that branch. A redundant row makes no change, and an independent row adds one pivot. Roll back that single insertion when leaving its subtree. At the first consistent section of depth $h$, fix the free coordinates to zero, back-substitute, apply $x=x_0+Ut$, and verify the original clauses. The depth-first stack and the incremental basis suffice. Each visited edge uses $O((d+1)^2)$ indexed bit operations, and back-substitution and the affine lift take $O((n+1)^2)$ such operations. If $v$ edges are visited, preparation, search and verification together take $O(N^4+vN^2)$ time and $O(N^3)$ working bits. Since $v<2^{h+1}$, the uniform parameter-sensitive time bound is $O(N^4+2^hN^2)$. A sequential tape implementation by scans gives the conservative bound $O(N^8+2^hN^6)$. This witness-only procedure uses affine consistency and a direct lift, with no counting, Gram entries or prefix probes.

**Open implication for unrestricted inputs.** T316 absorption permits removal before tensor formation where the boundary extension property holds, and witness production charges the construction of the chosen extension. T76 quotients and T363 polar–PHASE–XOR steps can replace a residual by a smaller one where their observation and lift certificates apply. Those facts give correctness for the chosen steps. The remaining obligation is to derive a single uniform deterministic procedure with a fixed input-length bound $T(N)=O(N^c)$ on total work through the first verified witness on **every satisfiable** Positive Exact-One instance. The bound includes preparation, locating and certifying productive steps, arithmetic, reuse, contraction, any unsuccessful attempts actually made, and lifting. The finite selector construction and the local support and lift theorems leave that bound open. The factor $2^h$ in the two upper bounds is specific to these derivations.

If this obligation is proved, compile the procedure with a fixed polynomial clock that dominates its bound and the polynomial original-clause verification cost. Accept only if a verified witness is found within the clock. Every satisfiable input then accepts, and every unsatisfiable input rejects because no witness can pass verification. By the NP-completeness of Positive Exact-One this gives $P=NP$, as in Theorem 12.9. The implication needs only one verified witness. Exact model counting, a canonical witness order, and branch-by-branch refutations are unnecessary.

#### 5.12G. Compensated support stream from the original clauses

**Input and support correspondence.** The Rust entry point `--exact-one` constructs a stream with one local block per clause. For each of the $3m$ clause occurrences introduce a separate binary port. The local unnormalised amplitude on the odd-parity plane is $1+(-1)^{x_0x_1}$, with support `0x16`. Its three nonzero ports are obtained once by the implicit Gram test with each of the eight local coordinate pins. Dividing the amplitude by two gives the local indicator in §5.12F. Thus the product of local indicators, restricted to consistent occurrences, has exactly the support of the amplitude in §6.4–6.5. The stream needs only that support.

For every occurring variable choose its first port. Let $H$ have one binary row $x_i+x_{f(i)}$ for each other occurrence $i$, where $f(i)$ is that first port. The syndrome width is $D=3m-n$, with $n$ occurring variables. If $p_j$ is the selected port of clause $j$, the contribution of the clause is $He_{j,p_j}$. The root is the demand $\sum_j He_{j,p_j}=0$. A valid assignment chooses one port per clause and satisfies this demand. Conversely, the demand enforces equality of every occurrence with its first port. Reading those first ports gives an assignment satisfying all original clauses, including clauses with repeated names. The verifier evaluates the returned assignment against each original occurrence. `occurrence_glue` and `factored_support` certify the gluing and support correspondence in Lean.

**Absorption and exact observation.** A residual has a target $t$ and blocks $B_j$ with at most three projected contributions each. Each contribution retains an original port representative. Equal projected contributions can share a representative since they have the same residual observation. A singleton and a two-point set are full affine cosets. Two three-point blocks whose direction planes coincide also sum to a full affine plane. After translating to that four-element plane, each three-element set intersects every translate of the other, since $3+3>4$. Lean verifies the coverage argument in `full_pair_cover`. The shared plane condition restricts candidate discovery to matching canonical signatures of the three nonzero directions. At most nine local pairs are used to store an inverse for an absorbed pair.

If the absorbed image is $a+U$, then a remaining sum $r$ can be completed exactly when $r+t+a\in U$. Replace its target by the projection of $t+a$ modulo $U$. This is the boundary-extension condition for absorption before forming a tensor, in the form of Theorem 10.1 and the T76 observation law. The quotient is implemented in decreasing-pivot echelon form. Each new direction has already passed through the earlier quotient. The new pivots act on the current target and contributions, while a lift record stores the pre-step basis, accumulated offset and original local choices. Reversing the records reconstructs one original contribution at each step. If the remaining deficit at that point is $d$, choose a stored $v$ for which $d+v$ belongs to the preceding accumulated affine coset. Full coverage proves that such a stored choice exists. At the end the deficit is zero. `absorb_with_lift` certifies the support equivalence with a full projected image and an explicit choice.

**Shared bases and independent factors.** Write $B_j\subseteq a_j+U_j$ with $a_j\in B_j$, and put $t'=t+\sum_j a_j$. An option $v\in B_j$ can be deleted when $t'+a_j+v\notin\sum_{i\ne j}U_i$. Every true completion lies in that affine relaxation. The test reuses prefix and suffix bases over the snapshot before that round of deletions. The snapshot relaxation contains every solution throughout the round. After a successful deletion the streamlined blocks are tested again, so newly formed affine cosets can be absorbed.

For the product split, eliminate the direction columns in a fixed order. Group the blocks meeting the support of each fundamental dependency, with all directions of one block assigned to its group. A dependent column is in the span of earlier independent columns of its own group by construction. The independent columns in distinct groups are disjoint subsets of a shared independent basis. The spans of the resulting groups therefore form a direct sum. Elimination of the shifted target in that basis either proves infeasibility or supplies its unique target in each group. Each group can be solved separately, and the witness choices concatenate. This is the rank-additive compensation of §10.6 applied to a residual with mixed local ranks. `independent_product` proves the product identity in separate image coordinates. The Rust split computes those coordinates by the provenance of the RustedDuck kernel relations.

**Polar–PHASE–XOR and repair.** A coupled residual after these tests has three options per block. Parameterise them by $a_j+u_jd_j+v_je_j$, where $(u_j,v_j)$ runs over $00,10,01$ and the forbidden pair $11$ is the equation $u_jv_j=0$. Eliminate the linear syndrome equations to express $(u_j,v_j)$ as affine forms in free coordinates. Represent each $u_jv_j$ in multilinear coefficient coordinates and eliminate its quadratic monomials. Each combination whose quadratic part vanishes imposes a linear equation on every genuine completion. Add those equations and substitute again. Each consistent round that changes the affine system raises its rank. An inconsistent equation refutes the residual. Each surviving affine image of a block can be computed in its two selector coordinates and used to delete unattainable options. Deletions can expose further quotient and product reductions.

The implementation also starts at the zero-free-coordinate point and tries basis directions in a fixed order, keeping a direction only if it strictly decreases the number of forbidden pairs. It returns immediately on zero conflicts, since every direction preserves the syndrome and all derived affine equations. If repair stalls and propagation makes no deletion, it fixes one block to one of its at most three ports and processes the residual recursively. The children cover all completions. A chosen port fixes the right-hand side by an XOR and retains the original label for reconstruction. This integrates the affine-consequence part of T363 and strict conflict repair. The general degree-preserving nonlinear substitutions of Theorem 9.7 would additionally need a compatible representation and lift for the transformed factors.

**Demand and reuse.** The traversal keeps the factored blocks, pending branch or product work, and the reverse maps of the current path. It memoises exact residual demands and their results up to $m+1$ entries. Each key includes the projected contributions, target, clause identities and port representatives, so a saved witness has the required lift. Equal keys can reuse either a refutation or a witness. Independent factors contribute additively to the number of traversed states. The separate signed-component operation of §5.12B combines equal or complementary components before forming pairs and accumulates the surviving contracted pairs by their normalised labels. Its Gram probe reuses a bounded memo of Gauss sums keyed by the intersected affine support and combined phase. The unrestricted Exact-One entry uses those kernels on the constant-size local generator. Global witness reconstruction uses the syndrome blocks, so a computation of the signed tensor or its full Gram matrix is unnecessary.

**Correctness and charged bit bound.** The gluing equivalence, the quotient with its inverse, the direct-sum identity, and the affine consequence tests preserve existence of a witness. Repair returns only a valid residual choice. At a branching step, existence is the disjunction of the child demands. Each child has strictly fewer blocks. Induction therefore proves termination, exact decision and correct reverse reconstruction. The final acceptance test verifies the produced assignment on the input.

Let $S$ count all demanded states in a given execution, including the root, failed demands and memo hits, and let $L=N+1$ for explicit input bit length $N$. The following bounds charge work from the input rather than from a supplied tensor. There are $O(L)$ blocks, columns and coordinates, and all variable-length field arithmetic is binary. Reading and remapping input names, forming the occurrence columns and verifying a witness use at most $O(L^3)$ indexed bit operations. A reduction in a $D$-bit syndrome basis uses $O(L^2)$ elementary bit operations. Full-coset discovery, projection, product splitting and shared-basis pruning cost at most $O(L^4)$ per round. For pruning, there are $O(L)$ leave-one-block-out bases, with at most $O(L)$ suffix rows to insert into each stored prefix basis. A phase round has $O(L)$ rows of $O(L^2)$ bits and uses at most $O(L)$ pivot additions per row. Scanning the phase pivot slots and forming the products are covered by $O(L^4)$ as well. At most $O(L)$ changes of the affine rank are possible within a call to the phase routine. The strict repair tests $O(L)$ directions of length $O(L)$ on each of at most $O(L)$ passes. At a state, every repeat of the outer compensation loop removes a live option or a whole block, so there are at most $3m+1$ such passes. Reverse reconstruction tests at most nine choices at each of at most $m$ lift records. This leaves $O(L^6)$ elementary bit work per state before charging index costs. Cloning the residual, ordering signatures, looking up and maintaining the bounded exact memo, joining child witnesses and returning the lift all fit the conservative bound $O(L^8(1+S))$ indexed bit operations when index bits and comparisons are charged.

Each saved basis for a lift has $O(L^2)$ coordinate bits, with at most $m$ lifts per frame and $m+1$ frames. The polynomial coefficient workspace and the bounded memo use at most $O(L^3)$ coordinate bits each. Including index storage gives $O(L^5)$ working bits. Sequential scans of these work tapes can simulate indexed accesses, yielding, for example, $O(L^{14}(1+S))$ bit steps on a sequential tape model. In particular no full assignment table, boundary table, selector expansion or coefficient of exponential bit length is charged or stored.

For a residual with $b$ live blocks, branching makes at most three demands with at most $b-1$ blocks each. For a product there are at least two nonempty children with sizes $b_i$ and $\sum_i b_i\le b$. The bound $U(b)=(3^{b+1}-1)/2$ satisfies $U(0)=1$, $U(b)=1+3U(b-1)$ and $1+\sum_i U(b_i)\le U(b)$ for such a product. For the last inequality, $U(a+b)\ge 1+U(a)+U(b)$ for positive $a,b$, and further positive factors can be combined successively. Hence $S\le U(m)$, and the unrestricted bound for the implemented stream is $O(L^8 3^m)$ indexed bit operations or $O(L^{14}3^m)$ sequential bit steps. The product identity removes the multiplication of search costs across independent factors. Absorption, pruning and exact reuse can further reduce $S$.

**Remaining implication.** The live-option budget pays for compensation within a state and bounds the depth of a branch. Distinct coupled demands across branches require a separate total-work bound, as do the unsuccessful repair attempts in Theorem 12.18h. The missing implication for this stream is a uniform input-length polynomial bound on the number of demands made through the first verified witness on every satisfiable input, including failed demands made earlier in the fixed traversal. An alternative would be a certified way to bypass those demands with polynomial total work on the coupled residuals and to lift a resulting witness. The exponential factor above gives an upper bound for this traversal. If either polynomial total-work result is proved, Theorem 12.9 supplies a fixed polynomial clock with original-instance verification. The resulting total deterministic decider for Positive Exact-One would imply $P=NP$ by the established NP-completeness. The present algebraic reductions establish the support and lift identities and the charged bound above. [Rust stream](../checks/t316/examples/quantum_morpher.rs) · [Lean support and lift lemmas](../lean/QuantumMorpher.lean)

#### 5.12H. Fixed-degree budgets for compensated witness construction

Let $N$ be the original explicit input bit length, $L=N+1$, and $m$ the original number of clauses. The following schedules use the support equivalences and reverse maps of §5.12G. All exponents below are fixed independently of the input. Each demanded residual is charged, including an exhausted search, an incompatible sibling and a memo hit.

**Binary residual schedule.** At a coupled three-option block $B=\{a,b,c\}$, make two alternatives, $\{a\}$ and $\{b,c\}=b+\operatorname{span}_{\mathbb F_2}\{b+c\}$. This is an exact partition on the retained port representatives. Condition on each part and apply full-coset absorption before demanding its child. Both children lose the chosen block, and the lift from the chosen part restores a port in that part. Apply the existing direct-sum split as a product, solving every nonempty factor and concatenating their lifts. The rest of the compensation, arithmetic and witness verification costs are those of §5.12G. Each branching operation adds at most two quotient-and-lift preparations on spaces of the same size, so the per-demand bounds still apply.

Let $V(b)=2^{b+1}-1$ for $b$ live blocks. Then $V(0)=1$, $1+2V(b-1)=V(b)$ for $b\ge 1$, and $1+V(a)+V(b)\le V(a+b)$ for positive $a,b$, since $2^a+2^b\le 2^{a+b}$. Iterating the last inequality proves the product case for any number of factors. Induction therefore gives $S\le V(m)$, and the exact schedule costs $O(L^8 2^m)$ indexed bit operations or $O(L^{14}2^m)$ sequential bit steps. This schedule follows from the existing algebraic kernels. The bound in §5.12G describes the implemented ternary traversal.

A capped version permits at most $B$ alternative-generating steps on each root-to-demand path. At a coupled stall with the budget exhausted it reports failure on that demand. A product does not consume any budget. At a fixed alternative depth, the same-depth demand trees have only product edges. Give each demand weight $\max(1,b)$ for its live block count at entry. Along a product the child weights sum to at most the parent weight, and each product has at least two children. A same-depth tree rooted at weight $w$ has at most $w$ leaves and at most $2w-1$ demands. Across all its leaves, the total root weight sent to the next alternative depth is at most $2w$, since only binary alternatives send children and each child weight is at most the weight of the originating demand. If $W=\max(1,m)$, the total number of demands is at most $2W\sum_{i=0}^B 2^i$. Any reused failure must be keyed by the remaining budget or certified independently of it. The capped schedule is complete for a given input if it has a successful derivation of alternative depth at most $B$ under these rules, using one child at each alternative and all children at each product. The search tries each allowed alternative until one succeeds, which proves this claim by induction. With $B=\lfloor K\log_2 L\rfloor$ for any fixed positive integer $K$, the complete charged costs are $O(L^{9+K})$ and $O(L^{15+K})$, respectively. The same calculation with ternary alternatives and $B=\lfloor K\log_3 L\rfloor$ gives the same polynomial bounds. Integer powers suffice to calculate the cap. This tests a budget on the computation with arbitrary input clauses and arbitrary residual coordinate counts.

**Polynomial budgets allowing long branching paths.** Consider any fixed deterministic use of these reductions or certified replacements. Suppose each call, exclusive of its recursive calls, costs at most $Q(L)$ bit steps for a fixed polynomial $Q$. This includes generating and testing every local candidate tried, arithmetic, creating child demands, writing and reading memo entries, and combining and checking returned lifts. Charge fixed polynomial input preparation, final verification and any repeated top-level attempts as well. If a candidate family consists of subsets of at most $h$ elements from $O(L^a)$ features, for fixed $h,a$, scanning it costs $O(L^{ah})$ times the cost of constructing and testing one candidate. A recursive test of a candidate belongs among the charged demands unless it already fits within $Q$.

Assign each demand a positive integer mass $r$ that can be computed within the local bound. Assume the root has $r_0\le L^d$ for fixed $d$ and fix an integer $p\ge 2$. At each expanded demand require

$$1+\sum_{i\,\text{generated}} r_i^p\ \le\ r^p,$$

where the sum includes the demands for failed alternatives, independent factors and recursive candidate tests. A terminal demand consumes one unit, which its mass pays. The sum of $p$th powers over pending demands decreases by at least one per expansion or terminal call. Equivalently, induction bounds the size of the full charged call tree by $r_0^p$, including traversals that stop at the first successful lift. A bounded search can reserve this credit before each call and report failure when the next call lacks credit. No termination or cost promise on unsatisfiable top-level inputs is needed for witness completeness after clocking. The powers used in the test have $O(dp\log L)$ bits on budgeted calls. For one root the charged time, including preparation and verification, is $O(L^{dp}Q(L))+\operatorname{poly}(L)$. For $A(L)$ separately budgeted roots the search term is multiplied by $A(L)$, with the work of generating roots and verifying their outputs also charged. Polynomially many attempts therefore preserve polynomiality when these costs are polynomial. If $Q$ is measured in indexed bit operations, a sequential bound can instead use the per-call tape simulation of §5.12G for that stream, or charge the access cost explicitly for a different representation.

For mass equal to the positive live block count, a single proper subproblem pays this budget and so does a product of disjoint nonempty groups. For the product inequality, $(a+b)^p\ge a^p+b^p+1$ for positive integers and $p\ge 2$. Empty calls can be handled directly in the parent and charged to its local work. For a step with at most three remaining alternatives, if each child mass is at most $\rho r$ for any fixed $0<\rho<1$, choose $p$ large enough that $3\rho^p<1$. Integrality then supplies the unit of slack. Even a very small fixed guaranteed fractional decrease therefore suffices. Another sufficient rule permits one child of mass at most $r-1$ and up to two other children of mass at most $\tfrac12 r^{1-1/p}$. The gap $r^p-(r-1)^p$ is at least $r^{p-1}$, and the two other children together use at most $2^{1-p}r^{p-1}$. The resulting strict gap pays one unit by integrality. This rule allows a chain with linearly many actual alternative steps. The guarantee of one removed block per child still permits the charge $3(r-1)^p$, whose ratio to $r^p$ tends to three for every fixed $p$. This refutes an inference from the local decrease to the power budget. It is an abstract recurrence, with no assertion that these demand trees are unavoidable for Positive Exact-One.

**Charging exact reuse.** An alternative to bounding all occurrences is to retain a permanent exact memo and bound the number $D$ of distinct keys demanded through the first verified witness. Exact keys include the labels required by §5.12G for reuse of a lift and any remaining budget. In depth-first recursion, strict decrease of the block count prevents a demand from reaching an active ancestor key, so each key expands at most once. Each expansion generates at most $O(L)$ demands in the binary schedule, giving $O(L(1+D))$ calls including memo hits. If entries have at most $P(L)$ bits for a fixed polynomial $P$, a sequential scan to compare keys and copy the requested entry costs $O((1+D)P(L))$ per demand. With $Q(L)$ for the local sequential work exclusive of this memo, the total is $O(L(1+D)(Q(L)+(1+D)P(L)))$ plus preparation and verification. Thus a polynomial bound on distinct discovered keys would suffice with this reuse policy. The bounded memo of §5.12G can evict and later recompute a key, so its work is charged by demands.

**Polynomial search for corrections to a default schedule.** Fix a deterministic default port at each unresolved commitment of §5.12G. One trial follows a single port at each such step, tries a prescribed exception if present, and solves every factor at a product. Use a fixed factor order. Along a trial there are at most $m$ actual commitments because each removes one block and product children partition the remaining blocks. The whole trial has $O(1+m)$ demands. For positive block counts, a tree with one-child proper steps and disjoint nonempty product steps has at most $2m-1$ nonempty demands by induction. Zero-block children can only follow proper one-child steps here and add at most one call per such step. The unit work bounds of §5.12G apply, including original verification. An exception is specified by the ordinal of its commitment in that trial and one of the at most two nondefault ports. For any fixed integer $H\ge 0$, enumerate all sequences with at most $H$ such exceptions. There are at most $\sum_{j=0}^H\binom mj 2^j=O_H(L^H)$ sequences. Recomputing a trial from scratch, discarding illegal or unsuccessful sequences and verifying any returned witness therefore costs $O_H(L^{H+9})$ indexed or $O_H(L^{H+15})$ sequential bit steps. This is an explicit instance of Theorem 12.7. A universal bound of $H$ exceptions for some successful trial on every satisfiable input would suffice even if a successful trial made linearly many commitments.

**What the recovered identities supply.** T316 absorption and the T76 observation law remove equivalent demands when the full image and the reverse maps are available. The dependency split makes independent work additive. T363 supplies sound affine consequences, certified retractions and exact polar contractions when a pivot or retraction is found. The integrated alternative in Theorem C.4 of the T363–V26 consolidation uses at most $n$ exact probes, with cost bounded by a fixed polynomial times $1+\sum_b\min\{2^{\kappa(b)},3^{\nu_0(b)}\}$. The quantities are measured after contraction. The cheaper certificate may change between probes. The established bounds on the number of probes or successful repairs leave this sum or the unsuccessful-attempt sum of Theorem 12.18h to be paid. Theorem 12.4 and the fixed-size scans of Corollary 10.11 charge those costs when their progress hypotheses hold. They give no guarantee of finding a productive candidate on each remaining coupled demand. [T363–V26 consolidation](../theory/consolidation/T363-V26-INTEGRATION-2026-12-06.md)

The system-table identities illustrate a separate instance-dependence in using large fixed powers. With $Z_n(J)$ and $\mathcal C(A)$ as in Theorems 4.9 and 4.10b, fix an explicit queried system $F$ of distinct triples, and put $T_{\mathbf A}=\bigcap_{i=1}^q\mathcal C(A_i)$. For every fixed $q\ge 1$, exchanging the same finite sums as in Theorem 4.10b gives

$$\sum_{J\supseteq F} Z_n(J)^q=\sum_{\mathbf A:\,F\subseteq T_{\mathbf A}} 2^{|T_{\mathbf A}|-|F|}.$$

Its positivity is exactly satisfiability of $F$, since the term for $J=F$ is present and nonnegative, and an extension of $F$ can have a witness only when $F$ does. The joint truth-pattern populations determine $|T_{\mathbf A}|$ but leave out the required incidence filter $F\subseteq T_{\mathbf A}$. For example, with $q=1$ the assignments $\{a\}$ and $\{d\}$ have the same populations and different containment values for $F=\{\{a,b,c\}\}$. Enumerating polynomially many population vectors for any fixed $q$ therefore leaves a separate labelled-placement calculation. This identity gives the precise query needed to transfer the aggregate compensation of §4 to a particular input.

A related proposed use of high fixed degree is to compute the first $q$ Bonferroni sums of §5.2 after parity elimination. For every fixed $q$ there are satisfiable and unsatisfiable inputs with identical values of these sums. To see this, choose odd $r>q$ with $r\ge 3$ and compare one even cycle of length $2r$ with two disjoint odd cycles of length $r$. Write $E(a,b,c)$ for a Positive Exact-One clause. Use $E(t,z,u),E(t,z,v),E(t,u,v)$ to enforce $t=1$ and $z=u=v=0$. After this exact reduction, use $E(x_i,y_i,z)$ at every vertex, and for each edge $e=ij$ use $E(x_i,x_j,s_e)$ and $E(y_i,y_j,t_e)$ with fresh slack variables $s_e,t_e$. Affine parity elimination leaves the $2r$ variables $x_i$ free, with $y_i=1+x_i$ and the slacks determined by parity. The two edge defects in these free coordinates are $x_ix_j$ and $(1+x_i)(1+x_j)$, taking values in $\{0,1\}$. They are mutually exclusive and contribute one defect exactly when $x_i=x_j$. If $h(x)$ counts defects, then for every $j\le q$,

$$\sum_x \binom{h(x)}j=\binom{2r}{j}2^{2r-j},$$

because each $j$-edge subset is a forest in both graphs and its equalities are independent. Yet zero defects are possible precisely for the even cycle. This distinguishes the missing information in these aggregate moments from the power of the compensated schedule. For these examples, XORing the two edge defects immediately derives the affine opposite-bit condition and resolves the cycle by elimination.

**Remaining implication.** The binary bound replaces the ternary bound for the alternative schedule and the polynomial budgets above give fully charged sufficient criteria. The unresolved implication is the existence of a single deterministic construction and fixed constants $C,k$ for which every satisfiable explicit input reaches a verified lift within $C L^k$ bit steps. For the capped schedule it suffices to prove a uniform $K$ giving shallow successful derivations after compensation. The wider budgets allow a uniform charged power inequality, a bound on distinct discovered keys with exact reuse, a uniformly bounded number of default corrections, or another polynomial-work way to obtain a verified lift. The historical identities leave universal coverage under each of these budgets open. Theorem 12.9 then gives the exact consequence of a coverage proof. Run the construction under the fixed polynomial clock, accept only a witness verified on the original instance and reject on failure or timeout. This would give soundness, completeness, termination and polynomial worst-case bit complexity for the entire Positive Exact-One language, hence $P=NP$ by its established NP-completeness.

The Rust reference now implements this binary split and a joint two-block pruning rule using the existing PHASE–XOR affine basis. The rule tests the exact four-bit projection of the affine relaxation and deletes a port only when it has no legal partner there. The measured comparison with the ternary and terminal strategies and the proof and local cost of the new rule are recorded in [PRoof bei Evidenz](../checks/t316/PROOF-BEI-EVIDENZ.md).

#### 5.12I. Collective RGB absorption and the executed-work balance

Use the syndrome representation of §5.12G, with target $t\in V=\mathbb F_2^D$ and a retained port representative for each option. Put $L=N+1$. Every set of one or two options is a full affine coset. Every set of three distinct options is a binary affine plane with one point removed. We use T316 and T76 to absorb a collection of blocks after observing only the syndromes that its complement can meet. This combines the fibre coverage test of Theorem 10.8 with the restricted interfaces of §10.9. The quotient below can use a smaller direction than the sum of the absorbed block directions.

**Joint affine reduction.** Choose a nonempty collection $X$ of live blocks and put $Y=J\setminus X$. Write $A_i=a_i+U_i$ for the affine hull of the options of block $i$, and $p_i$ for its forbidden point if one exists. Let $A_Y=\sum_{i\in Y}A_i$, with $A_\varnothing=\{0\}$. In the coordinates of the blocks in $X$, form the affine relation
$$
R=\{(x,(z_i)_{i\in X}):\ z_i\in A_i,\quad x=\textstyle\sum_{i\in X} z_i,\quad t+x\in A_Y\}.
$$
Its initial target image is $B=(\sum_{i\in X}A_i)\cap(t+A_Y)$. Every solution uses a point of $R$ that avoids every event $E_i=\{z_i=p_i\}$. All equations describe offsets and directions of the original RGB blocks or their current projections. Construct them by shared affine elimination before forming any products of those blocks.

First eliminate forced defects in $R$. If $R$ is empty or $R\cap E_i=R$ for some $i$, the whole residual is infeasible. An empty $R\cap E_i$ can be skipped. If $R\cap E_i$ has codimension one in $R$, its complement in $R$ is the other affine hyperplane. Replace $R$ by that hyperplane and repeat. Each such restriction preserves exactly the points avoiding all defects and lowers $\dim R$ by one. The initial projection to block $i$ is $A_i\cap(t+\sum_{j\ne i}A_j)$, the affine relaxation used in §5.12G. A codimension-one defect forces the unique allowed point of its two-point projection. After the option filter reaches its fixed point, further group compensation comes from the coverage test. If the coverage test below is inconclusive, the schedule may discard the auxiliary relation and keep the original demand.

**Uniform coverage on the surviving target image.** Let $R$ now denote the nonempty refined relation, $B'=\pi_x R$, and $K=\{v\in\operatorname{dir}R:\pi_xv=0\}$. For a singleton or pair $I$ of forbidden indices, form
$$
r_I=\dim\pi_I K,\qquad
T_I=\pi_x\bigl(R\cap{\textstyle\bigcap_{i\in I}} E_i\bigr),
$$
where $\pi_I$ projects to the coordinates of the blocks indexed by $I$. For each $x\in B'$, the fibre $R_x$ is a translate of $K$. Its projection to $I$ is uniform on a coset of dimension $r_I$ under the uniform distribution on $R_x$. Thus the fraction of $R_x$ in all the indicated defect events is exactly
$$
2^{-r_I}\mathbf1_{x\in T_I}.
$$
Each $T_I$ is affine or empty. Compute the singleton terms for which $T_{\{i\}}\ne\varnothing$. On those indices choose a forest $G$ using only pair edges with $T_{\{i,j\}}=B'$. Each such edge has weight $2^{-r_{\{i,j\}}}$. A maximum-weight forest is obtained by considering the edges in decreasing weight order, with a fixed tie-breaking order, and retaining an edge whenever it joins distinct components. The same proof works with any such forest. Define
$$
\beta=\sum_{i:T_{\{i\}}\ne\varnothing}2^{-r_{\{i\}}}
       -\sum_{ij\in G}2^{-r_{\{i,j\}}}.
$$
For each $x\in B'$, the number of connected components induced by the violated indices in $G$ is a nonnegative integer, zero exactly when there are no violations. Its average on $R_x$ is at most $\beta$. If $\beta<1$, every $x\in B'$ therefore has a permitted decomposition in $X$. To recover one, solve for a base point in $R_x$ and express the fibre with a basis of $K$. Fix its binary parameters in turn to a value whose conditional average is no larger than the current average. Each average uses the same singleton and pair events, now evaluated by Gaussian elimination on the pinned affine fibre. The final integer is strictly below one and hence zero. This deterministic section stores and computes with affine data and dyadic fractions. It never lists $B'$ or enumerates the fibres.

**Absorption and lift.** The exact set of contributions achievable by $X$ within the initial target image $B$ is now $B'$. Indeed, a permitted contribution had to survive all affine restrictions, and the forest test gives a section at every point of $B'$. Write $B'=b+W$. A permitted sum $r$ from $Y$ can be extended exactly when $t+r\in B'$. Replace the demand on $Y$ by its projection modulo $W$ with target the class of $t+b$. On return, evaluate the selected $Y$ ports in the old coordinates to obtain $r$, apply the stored section at $x=t+r$, and restore the original port labels. This is an observation-preserving quotient even if the group fails to fill its original sum hull. The exact feasibility result and lift apply when $Y$ is empty as well.

For example, let the selected group have independent planes $\langle e_i,f_i\rangle$ and options $\{0,e_i,f_i\}$ in plane $i$. Suppose the outside affine hull restricts the group target to $\sum_i f_i+\operatorname{span}\{e_i:i\in X\}$. Each forbidden point $e_i+f_i$ then defines a hyperplane of $R$. Avoiding all of them forces $x=\sum_i f_i$. The group is absorbed with this singleton image and the outside residual must supply the complementary syndrome exactly. The initial window contained $2^{|X|}$ points and the group did not saturate its full hull. No enumeration of the window, the group alternatives or the outside configurations is used.

The target restriction also certifies a coupled group whose every local option survives the affine filter. As an abstract syndrome example, let $K_0=\mathbb F_2^2$, $V=K_0^4/\operatorname{diag}(K_0)$, and take four blocks given by the coordinate planes $U_i$ with $0$ removed. For a target represented by $(z_1,z_2,z_3,z_4)$, the decompositions in the four hulls are $(z_1+u,z_2+u,z_3+u,z_4+u)$ for $u\in K_0$. When the four $z_i$ are distinct every $u$ violates a block, so the group does not fill $V$. Put $B=U_3+U_4$. In this window $z_1=z_2$, so the first two defects coincide. The four singleton weights and the pair weight of $12$ are all $1/4$. The forest with edge $12$ gives $\beta=3/4$. To realise $B$ as an outside hull with target zero, take two further punctured planes in $U_3\oplus U_4$, the graphs of $I$ and $J$ from Example 10.9. They span $B$ since $I+J$ is invertible. Every one of the six planes lies in the span of the other five and any two have zero intersection. Thus the local affine filter deletes no option and the intersecting-plane rule merges no pair. The relative forest absorbs the four-block group with its section.

**Piecewise coverage before a binary fork.** The same ranks can certify different regions of the common target image. For each ambient coordinate functional $\ell$ nonconstant on $B'$, try the two charts $B'_\eta=B'\cap\{\ell(x)=\eta\}$, $\eta\in\{0,1\}$. In each chart the feasible singleton gates are those with $B'_\eta\cap T_{\{i\}}\ne\varnothing$. The available pair credits are those with $B'_\eta\subseteq T_{\{i,j\}}$. Use a forest separately in each chart. If both bounds are below one, the same absorption by $B'$ applies. On reconstruction $x=t+r$ selects its chart and stored forest. A failed trial produces no recursive demand. The projected gate spaces and kernel used to compute these bounds are shared across both charts and across trials.

The split can strictly improve the uniform forest test on the same relation. Take $U_1=\langle d,e\rangle$, $U_2=\langle d,f\rangle$ for independent $d,e,f$, with forbidden point $0$ in both planes, and $B'=\langle e+f\rangle$. Each defect has probability $1/2$ at target $0$ and zero at $e+f$. The two defects coincide on the fibre at $0$. Both singleton gates and the pair gate are $\{0\}$. Each defect has codimension two in $R$, so the affine-forcing step makes no restriction. The uniform forest bound is one because the pair gate fails to cover $B'$. Splitting along the $e$ coordinate gives bounds $1/2$ and $0$, absorbing both planes at once under the relevant observation. The pair law of §10.8 also covers this example.

A remaining fork uses the singleton and two-point alternatives of §5.12H. At a fixed point of the single-option pruning in §5.12G, both alternatives already survive the suffix affine hull test. Testing their affine hulls again gives no new compensation. A completed suffix demand with identical canonical observations and labels can be reused with its caller's own outer lift. A recorded failure is reusable only after a complete exact refutation of that demand.

**A fully charged schedule.** Fix the order of the blocks and the alternatives deterministically. At each demand consult the bounded memo of §5.12G, apply full-coset absorption, and split independent products when recognised. Before generating binary alternatives, scan all nonempty intervals of live blocks, including the whole list, using the joint test and the two-chart trials. If no group is absorbed, apply the remaining local operations of §5.12G and repeat the group scan once on the filtered blocks. A refutation ends the demand. A successful absorption removes its group and restarts the reductions in the resulting quotient. At a stall use the exact binary schedule. Empty residuals are handled locally. This defines a deterministic complete witness search. Every contraction is a support equivalence with a section, every independent product requires precisely one witness per factor, and every remaining fork takes the disjunction of its alternatives. A correct witness is reconstructed by composing the sections and checked against the original clauses.

Here is a conservative bound on one demand exclusive of time in called demands. Represent each $z_i$ by at most two binary hull parameters. The dense binary matrices have $O(L)$ rows and columns because the number of blocks, total local directions and syndrome coordinates are all $O(L)$. Gaussian reduction takes $O(L^3)$ indexed coordinate operations. An interval needs at most $O(L)$ affine restrictions, each found by scanning $O(L)$ events, and at most $O(L^2)$ further projected affine spaces and ranks. This costs $O(L^5)$ indexed coordinate operations per interval for the uniform test. The additional $O(L)$ chart trials test $O(L^2)$ affine gate inclusions and intersections each, so all tests for an interval cost $O(L^6)$ indexed coordinate operations. The deterministic edge scan for each forest fits within this total, including dyadic integer additions and comparisons on $O(L+\log L)$ bits. A reverse section uses at most $O(L)$ binary pins and $O(L)$ forest terms per pin, each evaluated by binary elimination. Its work is also $O(L^5)$ per group, including the bit cost of the averages. There are $O(L^2)$ intervals per scan and at most $2(m+1)$ scans in a demand, since each restart removes at least one block and uses at most two scans. The local operations of §5.12G, the chart tests and all reverse sections fit within $O(L^{10})$ indexed operations per demand, allowing for index arithmetic. Store the affine relation and bases for accepted groups, plus the active depth-first path, bounded exact memo and one interval workspace. Even retaining all computed pair spaces for the active interval and all local reverse maps on the path uses $O(L^7)$ bits with indices. Sequentially scanning this storage to implement indexed access, and charging input decoding and the final original-clause check separately, gives a fixed polynomial local bit budget $Q(L)=C_0 L^{20}$ for a sufficiently large absolute constant $C_0$. This budget covers failed recognition and repair attempts made within a demand. It imposes no polynomial bound on a complete alternative with its descendants.

**Executed-work inequality.** Let $v$ range over demands actually called, stopping when the first original witness is verified or when the exact search refutes the input. Count every memo lookup that is a demand, and include all failed calls and all computed product factors. Let $w_v$ be its local bit work, including witness work at return, and $r_v=\max(1,\text{number of live blocks on entry})$. For any fixed integer $p\ge2$ put
$$
e_v=\max\left(0,\frac{w_v}{Q(L)}+\sum_{c\in\operatorname{child}(v)}r_c^p-r_v^p\right).
$$
Only called children enter this sum. Summing the signed expression inside the maximum cancels each nonroot $r_c^p$ with exactly one parent term, which proves
$$
T(F)\ \le\ T_{\rm prepare}(N)+T_{\rm verify}(N)
   +Q(L)\left(r_{\rm root}^{p}+\sum_{v\ {\rm called}} e_v\right).
$$
The inequality counts the first construction of a memo entry, its lookup and its lift. T176's AND–OR aggregation law permits grouping and sharing already evaluated truth values on identical observed inputs. Reconstructing from a reused positive value also requires a stored section. The computation that first obtains the truth value and section is charged where it executes. A forest-certified group replaces its alternative demands before they are created. A terminal call, a proper unary call, an independent product or a fork satisfying the power budget of §5.12H has $e_v=0$. Linear depth is compatible with this budget. For instance, for $p\ge2$, a call of mass $r\ge4$ with children of masses $r-1$ and $1$ charges zero excess even if it executes both children. A coupled fork with two children of mass $r-1$ can exceed the available credit even at arbitrarily high fixed $p$.

T152 gives a separate exact balance for the transition maps. In its notation, with $\epsilon_t=\dim U_t-\dim V_{t-1}$, the sum of the minimum multiplicative complexities satisfies
$$
\sum_t M_t=\dim V_{\rm end}-\dim V_0-\sum_t\epsilon_t+\sum_t(L_t+J_t).
$$
It follows by summing $D_t-L_t=\dim V_t-\dim U_t$ and using $M_t=D_t+J_t$. The rank terms account for dimension novelty and loss in the chosen observations. They give no bound on the number of executed calls or their work. T153 K1 bounds the minimum algebraic cost from above by the size of an explicit transition circuit. K2–K3 couple uniform time with uniform construction and evaluation of the complete circuits, including the observation and the output if these are part of the computed map. Using that coupling for the present search would require uniform constructions for those maps with their costs charged. The structural balance alone leaves the excess in the executed-work inequality uncontrolled. See [T152](../theory/T152-temporal-algebraic-complexity-conservation-law-2026-11-30.md), [T153](../theory/T153-four-clock-temporal-conservation-uniform-diagonalization-2026-11-30.md) and [T176](../theory/T176-exact-algebraic-temporal-aggregation-2026-11-30.md).

**General case.** The remaining step for this schedule is a uniform input-length polynomial bound on the accumulated positive excess of the actual coupled forks before the first verified witness, on every satisfiable input. Joint affine reduction and piecewise coverage eliminate the charges in the proved cases. The available certificates do not cover enough arbitrary coupled residuals to derive the remaining bound. Theorem 12.9 would turn a uniform bound into total deterministic polynomial decision by a fixed clock and original-clause verification. The results here establish the collective reductions and the charged inequality. The universal polynomial bound and the ensuing class equality remain unproved.

#### 5.12J. Evolution of local graphs with exact projection and reverse sections

The local-graph stream of §12.19G runs in the Rust example quantum_morpher with the option `--graph-stream`. It takes one three-port Exact-One graph per input line, preserving input order. A preparatory scan records each variable's last occurrence. The implementation uses a reduced ordered Boolean decision DAG for each current factor. Variable names set the default decision order. An alternative order uses first occurrence. Both orders process the same sequence of input graphs. This is the output-support form of the Morpher and uses no residual demands.

**State and update.** Let $V_i$ be the variables occurring in the first $i$ blocks and $B_i$ the subset also occurring after block $i$. The indicator of the live signal is
$$R_i(\beta)=[\exists\,\gamma\in\{0,1\}^{V_i\setminus B_i}\;:\; F_{\le i}(\beta,\gamma)=1].$$
Initially $R_0=1$. For the local indicator $E_i$ and the retiring variables $D_i=(B_{i-1}\cup\operatorname{vars}E_i)\setminus B_i$, the update is
$$R_i=\exists D_i\,(R_{i-1}E_i),\qquad R_{i-1}E_i=R_{i-1}-R_{i-1}(1-E_i).$$
The equality is pointwise on Boolean assignments. Existential projection takes disjunction of cofactors. Earlier eliminated variables occur in no new factor, so they commute out of the product with $E_i$. This proves the prefix invariant by induction.

The state holds products of factors on disjoint scopes. An index identifies the factors incident to the new graph, and all other factors retain their roots. For a retiring $v$, only the current local root and its one remaining old incident factor can depend on $v$. With their product denoted by $H$ and the other factors by $K$, the identity $\exists v\,(HK)=(\exists v\,H)K$ allows the projection before merging the other factors. The fused operation computes $H_0,H_1$ by shared cofactor recursion at $v$ and stores $H_0\lor H_1$ and the selector $H_1$. Above $v$ it recurses on both cofactors and combines their projected roots and selectors. In a branch where $v$ is absent it stores a constant zero selector because both values agree. The recursion absorbs products with zero or one and repeated roots before expansion. Interning identical triples $(v,\mathrm{low},\mathrm{high})$ and collapsing equal children reuses identical observable Boolean functions on the remaining variables. These reductions implement the compatibility principle of T76 and absorption-before-formation of T316 on Boolean supports. Memoising pairs of roots shares cofactor calculations. There is no table of boundary assignments. A merged factor keeps a conservative scope, even when some of its coordinates become irrelevant.

**Reverse reconstruction.** When a projected assignment satisfies $H_0\lor H_1$, its selector chooses $v=1$ precisely when the high cofactor permits it, with zero valid in an absent-variable branch. Substituting that value restores the condition before the projection. Each selector refers only to variables still present at its elimination, so processing selectors in reverse elimination order makes its arguments available. The retained factors in $K$ remain satisfied because they are independent of $v$. Repeated application lifts the terminal scalar $1$ to an assignment of all original variables. The runner verifies every original Exact-One port occurrence, including repeated names within a clause. A zero factor means the prefix already has no extension and yields UNSAT. Otherwise the stream reaches an empty frontier and returns the verified witness. Cofactor recursion advances in the ordered variables, and the outer loop is indexed by the explicit blocks. The Lean results frontier_project_iff, frontier_select_sound, frontier_factor and frontier_reverse_sound certify the local support, independent factor and reverse composition rules. The scope invariant and correspondence to the Rust operations follow from the argument above.

**Actual work.** For input length $N$, let $A_i$ count operand/cofactor requests of the memoised evaluator in block $i$, and $D_i^{\mathrm{scope}}$ count the scope memberships touched in that block. Include the optional visits from counting reachable nodes, denoted by $J_i$. Let $L$ be the number of selector node visits plus sections in the reverse pass, and $M=2+N+\sum_i(A_i+D_i^{\mathrm{scope}}+J_i)+L$. A request creates at most a constant number of stack frames, dictionary operations and canonical nodes, including the deferred OR used for projection. There are at most three projections and three inter-factor joins per block. Each local graph enumerates only its at most eight port assignments. The owner operations and local graphs have word cost $O((1+D_i^{\mathrm{scope}})\log M)$. Composition, interning and optional diagnostics have word cost $O((1+A_i+J_i)\log M)$. Reverse composition takes $O(L)$ node accesses. Preparation and original-input verification use ordered dictionaries over variable names and comparison or copying of strings of length at most $N$, so each fits within $O(N^2\log M)$ word operations. The arena currently retains both live nodes and unused interned nodes. Support arithmetic is Boolean, and addresses and counters take $O(\log M)$ bits. Records, stack and text use $O(M\log M)$ bits. Simulating each indexed operation by a scan of these records gives the conservative multitape bit bound $O(M^4)$. On a block whose temporary frontier has $w$ variables, a root represents an ordered DAG with at most $2^{w+1}$ nodes by comparison with its full decision tree. Pair memoisation gives at most $2^{O(w)}$ evaluation work per block up to polynomial address costs. Reverse traversal costs at most $O(n^2)$ node accesses for $n$ variables. Here $w$ measures the executed schedule and is unrestricted by the algorithm.

**Order-sensitive coupled family.** Feed the two blocks $\operatorname{EO}(x_i,y_i,z_i)$ and $\operatorname{EO}(s,z_i,w_i)$ for each $1\le i\le k$. Then feed one block $\operatorname{EO}(u,a_u,b_u)$ for each $u\in\{s,x_1,y_1,\ldots,x_k,y_k\}$, with all auxiliary names fresh. These suffix blocks keep the listed variables live at the cut and accept either value of $u$. After the first $2k$ blocks the single coupled factor has relation
$$\bigl(\neg s\wedge\bigwedge_i\neg(x_i\wedge y_i)\bigr)
\lor\ \bigl(s\wedge\bigwedge_i(x_i\oplus y_i)\bigr).$$
For $s=0$ the second block determines $w_i=1-z_i$ and the first block forbids $x_i=y_i=1$. For $s=1$ the second block forces $w_i=z_i=0$. Under the order with all $x_i$ before all $y_i$, fixing $s=0$ and assigning the $x$ variables gives the $2^k$ distinct residuals $\bigwedge_{i:x_i=1}\neg y_i$. Two different subsets cannot lead to the same decision-DAG root because they disagree on a $y$ assignment. Fixing $s$ cannot increase the number of nodes. Thus the original execution uses at least $2^k-2$ nonterminal nodes at this cut, on satisfiable inputs of length $O(k\log(k+1))$. Under a pair order and fixed $s$, the same relation is compiled by chaining constant-size two-variable factors. Putting $s$ before the pairs gives $O(k)$ live nodes at the cut. In the independent control without the shared $s$ blocks the stream keeps $k$ disjoint factors and never constructs their product. The growth demonstrated here is specific to the representation and order.

**Transfer to the polynomial clock.** The algorithm gives a deterministic witness or an exact rejection on arbitrary Positive Exact-One inputs. It has a proved superpolynomial cost on one default order. Theorem 12.9 would apply to a uniform strategy that constructs and updates exact support-preserving summaries and their sections with $M\le C(N+1)^k$ on satisfiable inputs, or that bounds the analogous charged work in a different representation. The clock theorem does not supply that strategy. The finite successful runs and the order-specific obstruction leave $P$ versus $NP$ open.

#### 5.12K. Returning defects, phase-directed contraction, and the computation clock

The Rust graph stream implements a finite repair loop followed, when necessary, by exact field contraction. Logical blocks are three-port coloured Exact-One relations. Physical input arrives as a list of blocks. The residual dependency graph determines the mathematical fields. Greedy minimum-degree elimination with fill produces a bag at each eliminated variable and routes each output relation to its first remaining variable. The bags and their parent links are implicit in this routing. A geometric blow-up of depth $d$ has $2^d$ copies per base vertex. The implemented virtual lift explicitly gives every copy the bit of its representative. It stores base identifiers and $d$. It checks an explicitly requested copy address in $O(d)$ time.

**Procedure.**

~~~
deduplicate port multisets and index the incident blocks of each variable
queue each distinct block with the RGB support mask 0x16
while the queue is nonempty:
    filter a block by repeated coordinates and all proven bits
    if it has no support, reject
    send each new unanimous bit to all incident blocks
substitute proven bits and discard settled blocks
build the odd-parity space and circulate T271 defect restrictions to closure
test an affine completion on the exact relations
if that test fails:
    compile the local supports as shared DAG roots
    for each variable in field elimination order:
        take the two cofactors of its incoming roots
        suppress each cofactor product with a certified affine contradiction
        compose surviving cofactors and project by OR
        save a section and route the output support
    lift the terminal support in reverse
verify each original clause
~~~

**Local clock.** The RGB interpolation polynomial is $a+b+c-2(ab+ac+bc)+3abc$, with SAT mask `0x16` and UNSAT mask `0xE9`. Filtering repeated coordinates and known bits preserves every global solution consistent with earlier pins. A unanimous bit therefore belongs to every current solution. The block may send it to earlier or later incident blocks. Removing a settled block preserves solutions with the pins fixed. Each variable emits at most one pin event. With $m_0$ distinct initial blocks, the queue performs at most $4m_0$ scans, including the initial $m_0$ scans and at most $3m_0$ incidence notifications. Each block loses at most three allowed rows. The difference on each lost row is the integer event $-1$, counted once even when several pins exclude the same row. The empty queue is a local fixpoint. Three clauses $\operatorname{EO}(c,x_i,x_j)$ over all three pairs of three leaves have no locally unanimous bit, yet the cofactor $c=0$ has no solution. This fixpoint alone supplies neither an extraction nor a refutation.

**Affine closure and its executable budget.** T271 gives the following rule. Intersect the odd-parity equations with the pins to obtain an affine space $A$. Within $A$ the forbidden pattern of a ternary block is exactly $111$. The image of $A$ on the three ports is an affine subspace of the odd-parity plane $\{100,010,001,111\}$. An image excluding $111$ either is a singleton with a zero coordinate or is a line consisting of two one-hot words with a common zero coordinate. The whole plane contains $111$. Thus membership in the augmented row space for the six coordinate pins detects all cases. A fixed zero makes the defect empty. Three fixed ones make it cover $A$, which proves UNSAT. If a port is fixed to one and the other ports vary, their values agree by parity and setting either to zero excludes exactly the defect. If all three ports vary, the image is the full plane and the defect has codimension two. A binary block needs only odd parity.

The engine deletes empty defects from the affine scan and repeats after each productive sweep. Every added codimension-one restriction raises the augmented basis rank by one and preserves the exact global solutions. The field size is fixed, rows have $n+1$ bits for $n$ remaining variables, and the rank increases at most $n$ times over a consistent space. Each full sweep checks at most $m$ defects and every check uses at most six membership tests, each costing $O((n+1)^2\log(n+2))$ elementary bit and address operations with dense rows and ordered pivot lookup. Including the terminal negative sweep gives $O(m(n+1)^3\log(n+2))$ on a random-access bit model for the affine stage, including the initial elimination and construction of one affine point. Rank, annihilated profiles and attempted tests are recorded. The affine point is checked on all residual clauses. If it fails, the exact DAG path receives the original residual support. The local identities are formalised in `rgb_odd_defect`, `rgb_fixed_one_section`, `rgb_binary_affine` and `frontier_pin_context`. [T271 and its codimension erratum](../theory/T271-primal-dual-xor-compensation-2026-12-02.md).

The constructive clock in §12.14a gives at most $\sum_i d_i$ strict affine hull extensions, $\sum_i d_i+7m$ mixed affine and ternary-profile extensions, and $d+\lfloor d\log_2(\sqrt d H)\rfloor$ lattice extensions. Corollary 12.9e charges the discovery of each violating transition and the final negative search, and Corollary 12.9f supplies an executable anti-join for explicitly affine transitions. Here the local queue and affine membership sweeps give explicit discovery costs by revisiting the finite incidence lists and surviving defects. General nonlinear anti-joins and successful witness extraction remain separate obligations. T234 shows that bidirectional closure in a local observation language can stabilise while losing global information. The measured rank decrease of the current affine solution space comes from T271; the rank increase of the abstract inductive observation space in §12.14a is a different potential. [T227](../theory/T227-joint-self-completion-reduced-product-affine-hulls-2026-12-01.md), [T234](../theory/T234-bidirectional-integral-self-completion-2026-12-01.md).

For the local queue, let $q$ count pending clause scans and $I$ count incidence notifications of variables that have emitted no pin. Use the clock $u=q+2I$, initially at most $7m_0$. A scan producing $a$ notifications can add at most $a$ pending entries, even if it wakes an earlier clause. The clock drops by at least $1+a$, charging the scan and every notification, including attempts to enqueue an already pending clause. A local contradiction terminates at the current scan. For the affine stage, put $u=n-r+e$, where $r$ is the current coefficient rank and $e=1$ until the last sweep is processed. A productive sweep increases $r$, while the terminal sweep consumes $e$. Its entire membership cost is charged whether it discovers a consequence or finds none. These are instances of the Theorem 11.5 inequality with $\Psi=0$ and polynomial per-unit charges. Construction of both clocks' initial data, any subsequent field contractions and final witness checking have their own charges.

**Phase-directed absorption.** For a $\mathbb F_2$-valued polynomial $P$, the Fourier guard follows by adding its two character values.
$$\sum_{u\in\{0,1\}}(-1)^{uP}=2[P=0].$$
Likewise,
$$\sum_{u,v\in\{0,1\}}(-1)^{u(v\oplus Q(x))}(-1)^{R(v,x)}
=2(-1)^{R(Q(x),x)}.$$
The sum over $u$ vanishes unless $v=Q(x)$. When that equality is a certified relation guard, recording it supplies the lift of $v$. The variable $u$ is auxiliary. This is the path-sum form of the hyper-pivoting identity as used here, related to T346–T347 and T363. In its implemented affine specialization, a cofactor on at most two Boolean variables supplies an equation for each of the at most three nonzero linear forms constant on its support. The combined row space can certify an empty side before any product is built. Consistency leaves the exact projection to proceed. `field_fourier_guard` and `field_fourier_lift` check the model identities in Lean. [Lemonnier, van de Wetering and Kissinger, Proposition 4.10](https://arxiv.org/abs/2003.13564).

Hyper-local complementation here has the scalar identity
$$\sum_{u\in\{0,1\}}i^u(-1)^{uQ}=1+i(-1)^Q=(1+i)(-i)^Q.$$
Both values have squared magnitude $2$. This gives a boundary rephasing up to a nonzero scalar and in isolation deletes no Boolean support. If $Q=\bigoplus_{j=1}^r m_j$ for Boolean monomials, the integer exponent modulo four is $\sum_j m_j-2\sum_{j<k}m_jm_k$, by expansion of $(1-\prod_j(1-2m_j))/2$. Explicit expansion can add quadratically many candidate terms in one application. A factored phase stores the existing XOR expression. This rephasing lies outside the executed Boolean field path. [Lemonnier, van de Wetering and Kissinger, Proposition 4.4](https://arxiv.org/abs/2003.13564).

**Projection, repair, and signed changes.** If the two cofactor supports are $H_0,H_1$, the projected support is $H_0\lor H_1$. Under that support, $H_1$ is a section preferring one, while $\neg H_0$ is a section preferring zero. Other buckets are independent of the eliminated variable by the routing invariant. Sections point strictly forward in elimination order and lift in reverse. This is constructive projection in the sense of T141 with T76-style sharing. Prior-witness repair seeds the incidence traversal at clauses with an undefined port or a violation. It recomputes the reachable components and retains the old bits elsewhere. All clauses incident to a variable of the closure belong to the closure. The reconstructed and retained assignments therefore have disjoint scopes and the combined assignment is checked against the entire input.
For bilinear signed composition, the exact difference equals $\Delta A\star B+A\star\Delta B+\Delta A\star\Delta B$. In the existential support channel with $H_b'=H_b E_b$, the lost projected support is $(H_0\lor H_1)\land\neg(H_0'\lor H_1')$. A deletion that leaves a second extension does not alter projected support. The implemented differential channel consists of local row losses and component repair. The identities of a persistent timestamped join runtime are captured at the model level in `field_join_delta` and `frontier_projected_defect`. [Abadi, McSherry and Plotkin, *Foundations of Differential Dataflow*](https://research.google/pubs/foundations-of-differential-dataflow/).

**Total executed work.** Put $N$ equal to the full explicit input length including any prior witness and copy address. Let $A$ count all memoised evaluation requests including hits, $J$ count visits for telemetry, and $L$ count reconstruction and section visits. Let $D$ count scope and arena collection visits in the prefix-stream paths of §5.12J. Use $M=2+(N+1)^4+A+D+J+L$. The input queue and repair traverse $O(N)$ records. Greedy fill scans at most $O(n^3)$ vertex pairs. Each original local relation enters at most one bucket, and each processed bucket emits at most one relation. Its cofactor guard has at most three candidate rows per eligible operand and dense work at most $O((n+1)^2)$ bit-vector steps per operand including rank diagnostics. Preparation, unsuccessful affine trials, interning, instrumentation, reconstruction and original-clause verification fit together in $O(M\log^2 M)$ word operations with $O(\log M)$-bit addresses. A conservative bit bound on a multitape Turing machine is $O(M^4)$ by simulating accesses to $O(M\log M)$ bits of records sequentially. Support arithmetic is Boolean. A filled bag of width $w$ has at most $w+1$ Boolean variables, yielding a $2^{O(w)}$ upper bound on the local DAG and pair-cached computations up to polynomial factors. Width does not limit admissible inputs. The virtual blow-up depth does not contribute an exponential term.

**Adversarial orders.** Put $2k$ leaves beside $c$, insert the $k$ clauses $\operatorname{EO}(c,x_i,x_{i+k})$ first, then all remaining leaf pairs to complete the family $\operatorname{EO}(c,x_i,x_j)$. Before the phase guard, processing the $c=0$ cofactors in insertion order first produces $k$ independent XORs, with all $x_i$ ordered before their partners. Fixing the first half gives $2^k$ distinct singleton cofactors. The phase guard sees a parity triangle across the whole bucket and removes that entire product. The $c=1$ product involves unary constraints and uses polynomial work. The T271 stage additionally solves this family without building buckets. The odd-parity basis forces $c=1$ and equates all leaves, then one codimension-one restriction pins all leaves to zero.

For a second, satisfiable family retain the $k$ matching clauses and add $\operatorname{EO}(x_i,x_j,z_{ij})$ for each unordered pair of leaves with a fresh $z_{ij}$. For $k\ge2$ all $z_{ij}$ have degree two and eliminate first. Each yields a binary NAND message with a section for $z_{ij}$. The remaining primal graph is a clique and lexical tie breaking eliminates $c$ next. The affine closure cannot pin a port: choose $c$ and one leaf per matched pair freely, and determine the partners and the $z_{ij}$ by parity. Every port varies, and the default affine point sets the free variable $c$ to zero and fails verification. In the $c$ bucket its low cofactor consists of the consistent $k$ XORs and the guard leaves it to the fixed-order DAG. This requires at least $2^{k-1}$ distinct nonterminal or terminal complemented identifiers before the later NAND messages are considered. Those messages force at most one true leaf, whereas $c=0$ requires $k$ true leaves. The assignment $c=1$ with all leaves zero and all $z_{ij}=1$ is a verified witness. Thus the implemented field policy still has an exponential intermediate for this family, with $N=O(k^2\log(k+1))$ for explicit names. On this family the low cofactor and the delayed NAND messages form a 2-CNF after the displayed projections. Joint use of those messages would permit a polynomial implication-graph check for this cofactor.

**Executable evidence.** The four-field chain $\operatorname{EO}(a,b,c)$, $\operatorname{EO}(b,c,d)$, $\operatorname{EO}(d,e,f)$, $\operatorname{EO}(e,f,g)$ with $a=1$ yielded $1001001$ in the displayed order. The input encoded the injection by $\operatorname{EO}(s,s,a)$. Fourteen local scans completed the five distinct clauses with zero residual fields. A query at virtual depth 1000 returned the representative value of $g$. On 1,025 cascade clauses the queue finished after 2,562 scans. On the 64-leaf prefixed clique one T271 restriction completed 2,016 clauses before field construction. On the delayed parity instance with 28 leaves, the affine trial failed, the exact fallback made 205,175 evaluator requests, and its largest message held 49,148 nodes. The same executable accepted the wheel with an eight-vertex rim and refuted the wheel with a five-vertex rim, using $\operatorname{EO}(r_v,g_v,b_v)$ for each vertex and $\operatorname{EO}(c_u,c_v,z_{uv,c})$ for each edge and colour. The odd rim cannot be coloured using the two colours remaining after the hub colour is fixed. An independent Rust verifier checked the returned Exact-One witnesses against their original clause lists. The Lean results establish the local identities and pointwise witness lifts used here.

**Clock obligation.** Theorem 11.5 charges total actual work by $\sum_j w_j\le Q(N)(u_0-u_T)+\Psi_0-\Psi_T$ when the executed transitions satisfy its amortised inequality. T152, T153 and T176 supply the temporal transfer and clock framework. The bounds above account for successful and unsuccessful work for the local queue and the T271 closure, including a final check. The remaining constructive implication is the existence of one deterministic transition policy with constants $C,k$ independent of the input such that every satisfiable instance of length $N$ reaches a verified witness within $C(N+1)^k$ charged work, including refinement and coupled contractions. The delayed messages show how one explicit policy can exhaust the clock even after two polynomial saturation stages. Theorem 12.9 applies to a schedule with the independently proved bound. P versus NP remains open.

## 6. Primal–dual and quadratic-phase compensation

### 6.1. Fourier duality

For $f:\mathbb F_2^k\to\mathbb Q$, write $\widehat f(\lambda)=\sum_u f(u)(-1)^{\lambda\cdot u}$ (unnormalised transform). The character orthogonality identity is the finite-group form of the MacWilliams–Forney duality [MW63, For11]. Here it produces a second exact computation of (5.2).

**Theorem 6.1 (Primal–dual defect sum).** Let $C=\operatorname{im}L$, $\rho=\dim C$, $k=2m$, and $C^\perp=\ker L^{\mathsf T}$. Then

$$\begin{aligned}
\#F&=2^{d-\rho}\sum_{u\in C}\prod_j g_j(u_j)\\
&=2^{d-k}\sum_{\lambda\in C^\perp}\prod_j (4[\lambda_j=0]-(-1)^{\lambda_j\cdot\beta_j}).
\end{aligned}\qquad\text{(6.1)}$$

The dimensions $d_P=\rho$ and $d_D=k-\rho$ satisfy $d_P+d_D=k$. Both sums can be evaluated exactly with polynomial working space, giving deterministic time $O^*(2^{\min(d_P,d_D)})$.

*Proof.* Each image point has $2^{d-\rho}$ preimages. For the dual form, insert the Fourier inverse of each factor into the sum over $z$; the character sum over $z$ vanishes unless $L^{\mathsf T}\lambda=0$, when it equals $2^d$. The local transform is $4[\lambda_j=0]-(-1)^{\lambda_j\cdot\beta_j}$. Basis computation for both spaces is polynomial. Enumerate their basis coefficients with a counter and accumulate signed integer products. The magnitude of a local transformed coefficient is at most four, and the total accumulator has $O(k+d)$ bits. A negative power of two in the displayed formula is handled by exact integer division at the end. ∎

If $d_D=0$, all port combinations are attainable. Choose any allowed pair for every block and solve $Lz=u$; this constructs a witness without enumeration. The primal and dual sums count the same reduced witnesses; they need not have the same evaluation cost.

In this full-row-rank regime $\rho=2m$, the count is explicitly $3^m2^{d-2m}$: each pair has three allowed states, and every allowed port vector has $2^{d-2m}$ preimages. The surplus $\Delta$ of Section 3 and the dual dimension $d_D=2m-\rho$ measure different stages of the reduction. Since the affine dimension cannot increase under Theorem 5.1, the initial parity nullity gives

$$\rho\le d\le\frac{n-\Delta}{2},\qquad d_D\ge\max(0,\,2m-(n-\Delta)/2).$$

However, $\Delta=0$ does not imply $d_D=0$. In the cycle system $E(u_i,v_i,v_{i-1})$ of Theorem 3.3, the free edge bits are $v_i$, and each defect is precisely $v_i=v_{i-1}=1$. For a cycle of length $r\ge3$ with no extra clause, all $r$ defects have codimension two; no rank-one elimination applies. Thus $n=2r$, $\Delta=0$, $m=r$, $\rho=r$ and $d_D=r$. This family is satisfiable by the cycle construction even though the dual dimension grows without bound. A stronger joint structural parameter or evaluation bound would require a separate argument.

**Parameter comparison.** General 2-Sub-SAT is W[1]-hard in the codimension of its given subspace [AG21]. For a general binary-clause formula with $m$ clauses using all $n_0$ variables and an affine restriction of dimension $r_0$, duplicating each variable into clause-occurrence ports produces an injective affine embedding of dimension $r_0$. The new codimension is

$$2m-r_0=(n_0-r_0)+(2m-n_0).$$

The additional occurrence term can be arbitrarily large at fixed original codimension. Hence the general W[1]-hardness does not directly transfer to this paired-port parameter. Theorem 6.1 in fact gives fixed-parameter tractability in $d_D$ for the paired-port formulation. This is a distinction of parameters, not a lower bound for Exact-One.

### 6.2. Quadratic phase grouping

Use $\rho$ independent effective primal coordinates $t$ for $C$. Each defect is the quadratic Boolean function

$$q_j(t)=(1\oplus u_{j1}(t)\oplus\beta_{j1})(1\oplus u_{j2}(t)\oplus\beta_{j2}),$$

where the $u_{ji}(t)$ are linear coordinate forms. Its allowed-state indicator is exactly $(1+(-1)^{q_j(t)})/2$. Let $Q$ be the vector space of Boolean functions spanned by the $q_j$, with $h=\dim Q$. This space is computed by Gaussian elimination on the multilinear coefficient vectors of $1,t_i,t_it_\ell$ for $i<\ell$.

**Theorem 6.2 (Exact quadratic-phase quotient).** The reduced count is

$$\boxed{\#F=2^{d-\rho-h}\sum_{q\in Q}\sum_{t\in\mathbb F_2^\rho}(-1)^{q(t)}.}\qquad\text{(6.2)}$$

It is computable in $O^*(2^h)$ time and polynomial working space. Replacing the list of quadratic equations $q_j=0$ by any basis of $Q$ also preserves the decision problem exactly.

*Proof.* Expand the product of the $m$ local allowed-state indicators. Each subset of defects contributes the character of their XOR. The linear map from subset indicators in $\mathbb F_2^m$ to $Q$ has fibres of equal size $2^{m-h}$, yielding (6.2). Every effective assignment has $2^{d-\rho}$ original affine preimages. The equivalence of the equation lists follows from linear span.

For completeness, each inner character sum has a polynomial exact evaluation. Let $q$ have polar form $B(s,t)=q(s+t)+q(s)+q(t)+q(0)$, an alternating bilinear form. Gaussian elimination splits the coordinates into paired directions with $B(e_i,f_i)=1$ and a radical. After this basis change the quadratic polynomial is a sum of independent pair terms $a_ib_i+\alpha_i a_i+\beta_i b_i$, linear terms on the radical, and a constant. A pair contributes $2(-1)^{\alpha_i\beta_i}$; a free radical coordinate contributes two if its linear coefficient vanishes, and zero otherwise. Multiplying the contributions computes the sum exactly, with polynomial bit length. Enumerate the $2^h$ basis combinations one at a time. ∎

The multilinear monomials of degree at most two form a basis for the quadratic Boolean functions on $\mathbb F_2^\rho$. Counting these monomials and the $m$ generating phases gives

$$h\le\min\left\{m,\,1+\rho+\binom{\rho}{2}\right\}.$$

Consequently $2^h\le 2^m$ and $2^h\le 2^{1+\rho+\binom{\rho}{2}}$. This is an upper bound exponential in a quadratic polynomial in $\rho$, not a polynomial bound in the input length. It bounds the number of phase combinations independently of the size of the original defect list.

This grouping is not a claim that identical phases cancel with opposite coefficients: before inner summation they have equal positive multiplicities. Cancellation occurs through the signed Gauss sums. Nor does an arbitrary quadratic system have polynomially bounded $2^h$.

### 6.3. A combined deterministic work bound

**Theorem 6.3 (Combined deterministic evaluation bound).** Let $n$ be the number of variables after normalisation and occupancy compression. For an instance not already decided by elimination, let $m$ be the number of remaining defects, $\rho$ their effective rank and $h$ their quadratic-phase rank. With $\varphi=(1+\sqrt5)/2$, there is a uniform deterministic polynomial-space decision algorithm with time

$$\boxed{T(F)=O^*(\min\{\varphi^\rho,2^{2m-\rho},2^h\}).}\qquad\text{(6.3)}$$

In particular, writing $a=\log_2\varphi$,

$$\begin{aligned}
T(F)&=O^*(\varphi^{n/2}),\\
T(F)&=O^*(2^{\gamma m}),\qquad
\gamma=\frac{2a}{1+a}\approx0.81953.
\end{aligned}$$

*Proof.* We specialise the known deterministic branching algorithm for 2-CNF satisfiability in a subspace [AG21, Section 1.2.1; AG22]. At a nonterminal affine node, a residual defect forbids the pair $(u,v)=(a_0,b_0)$ for two independent linear forms on the current tangent space. Its complement is the disjoint union

$$\{u\ne a_0\}\;\dot\cup\;\{u=a_0,\ v\ne b_0\}.$$

Both branches are affine restrictions: over $\mathbb F_2$ a disequality fixes the other bit. The first removes one effective dimension and the second removes two, before any further elimination. Run Theorem 5.1 in each branch. The codimension-at-most-two property is hereditary under affine restriction, since the clause parity equation remains valid. Removing empty defects and imposing additional affine equations cannot increase the dimension of the residual span. When the remaining rank is at most one, no unresolved codimension-two defect exists and elimination decides the node.

Let $L(k)$ bound the maximum number of leaves for residual rank at most $k$. We may take $L(0)=L(1)=1$, and for $k\ge2$,

$$L(k)\le L(k-1)+L(k-2).$$

Hence $L(k)\le F_{k+1}\le\varphi^k$, with Fibonacci convention $F_1=F_2=1$. Every internal node has two children and polynomial local elimination cost; the depth is at most $\rho$. Depth-first traversal uses polynomial working space and constructs a witness at an accepting leaf. This gives the first term of (6.3). The second and third terms are the exact Fourier-dual and phase-grouping algorithms of Theorems 6.1 and 6.2. The parameters are computable in polynomial time; selecting a minimum exponent or interleaving the fixed evaluators gives the combined bound. The parity fallback from Theorem 3.2 is redundant here because $\rho\le d\le\lfloor n/2\rfloor$ and $\varphi<2$. Thus $\varphi^{n/2}= (1.2720196\ldots)^n$, with $n$ the compressed variable count. Finally, the exponents $a\rho$ and $2m-\rho$ meet at $\rho=2m/(1+a)$, and their smaller value is at most $2am/(1+a)$, which proves the bound in $m$. ∎

The Fibonacci branching term is known, not a new branching constant. Arvind and Guruswami also give a faster randomised algorithm with time $O^*(1.5^r)$ in the subspace dimension $r$ [AG21, AG22]. In the effective paired-port representation that dimension is $\rho$. Our use of the deterministic method combines it with the exact residual parameters and the Fourier and phase quotients.

A witness can be recovered from an accepting Fibonacci branch. For the count-based evaluators, §9.5 establishes a stronger fixed-space extraction theorem: pinning local weights or evaluating restricted phases preserves the original enumeration exponent. This avoids charging a new, potentially larger parameter at each ordinary self-reduction call.

### 6.4. Quantum representation of the Exact-One generator and the phase quotient

The quantum setting is a distinct computational model, in the sense of Deutsch's universal quantum computer [Deu85]. Let $H=2^{-1/2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}$ denote the single-qubit Hadamard matrix. For $r$ binary coordinates,

$$\begin{aligned}
H^{\otimes r}|x\rangle&=2^{-r/2}\sum_{y\in\mathbb F_2^r}(-1)^{x\cdot y}|y\rangle,\\
(H^{\otimes r})^2&=I.
\end{aligned}$$

Unlike the Boolean Möbius transform, this is a unitary character transform. Its circuit uses $r$ Hadamard gates, but the explicit vector has $2^r$ coordinates. Unitary representation and efficient extraction of a particular amplitude are different requirements.

**Proposition 6.4 (Local quantum representation).** The normalized vector of the three allowed entries of the Exact-One byte is the three-qubit W state,

$$|W\rangle=\frac{|001\rangle+|010\rangle+|100\rangle}{\sqrt{3}}.$$

The diagonal phase oracle of $E$ has the exact gate representation $D_E=Z^{\otimes 3}\mathrm{CCZ}$, where $Z|a\rangle=(-1)^a|a\rangle$ and $\mathrm{CCZ}|abc\rangle=(-1)^{abc}|abc\rangle$.

*Proof.* The three nonzero entries of the indicator $E$ give the normalized vector directly. The identity $E(a,b,c)=a\oplus b\oplus c\oplus abc$ gives $(-1)^{E(a,b,c)}=(-1)^{a+b+c}(-1)^{abc}$, proving the gate equality. ∎

The W state is a known entanglement class [DVC00]; the observation identifies the local relation with that state, rather than claiming a new quantum state or an efficient preparation of the global satisfying-assignment state. For each reduced quadratic defect $q_j$, the diagonal phase $(-1)^{q_j(t)}$ is a Clifford operation: a constant term is a global sign, linear terms are $Z$ gates and quadratic terms are controlled-$Z$ gates. The polynomial-time evaluation of its individual Gauss sum is consistent with the classical theory of quadratic forms and stabilizer circuits [DD03, AG04].

**Proposition 6.5 (Exact quantum amplitude of the phase quotient).** Use the coordinates and parameters of Theorem 6.2. Choose a basis $q_1,\ldots,q_h$ of the quadratic defect space $Q$ and define a diagonal unitary on $\rho+h$ qubits by

$$D|t,s\rangle=(-1)^{\sum_{j=1}^h s_jq_j(t)}|t,s\rangle,$$

where the exponent is evaluated modulo two. For $U=H^{\otimes(\rho+h)}D H^{\otimes(\rho+h)}$ one has

$$\boxed{\langle 0^{\rho+h}|U|0^{\rho+h}\rangle=\frac{\#F}{2^d}.}\qquad\text{(6.4)}$$

The circuit can be constructed uniformly in polynomial time from the reduced system and has polynomially many gates in the set $\{H,Z,\mathrm{CZ},\mathrm{CCZ}\}$; the selector polynomial has zero constant term. In this formula $\#F$ is the reduced affine count of Theorem 6.2, not a count with unaccounted occupancy multiplicities.

*Proof.* Expanding both Hadamard layers gives the amplitude $2^{-(\rho+h)}\sum_{t,s}(-1)^{\sum_j s_jq_j(t)}$. The inner sum over $s$ is $2^h$ when every basis equation vanishes and zero otherwise, by binary character orthogonality. Since the basis spans all defects, the number of such effective assignments is $2^{\rho-d}\#F$. Substitution proves (6.4). The phase polynomial in $(t,s)$ has degree at most three. Its multilinear monomials give respectively global, single-qubit, two-qubit and three-qubit phase gates; there are at most polynomially many in $\rho+h$. The basis is computed by the coefficient elimination of Theorem 6.2, so the construction is uniform. ∎

The amplitude is nonnegative, and it vanishes precisely when the reduced system is unsatisfiable. However, the probability of observing the all-zero output is its square, not its amplitude. Equivalently, starting from uniform superpositions and applying $D$ followed by Hadamards on the $s$ register alone maps each $|t\rangle$ to $|t\rangle|q_1(t),\ldots,q_h(t)\rangle$. Measuring zero in the latter register has probability $p=\#F/2^d$; conditioned on this outcome the first register is the uniform superposition of effective satisfying assignments. This postselection does not come for free. For an instance with a single effective solution, $p=2^{-\rho}$; amplitude amplification of this preparation takes order $2^{\rho/2}$ calls, up to polynomial gate overhead, in the generic search regime [BHMT02]. The identity alone supplies no uniform polynomial-cost nonvanishing test.

**Lemma 6.5a (Phase rank and solution density).** Let $M$ be the number of effective satisfying assignments $t\in\mathbb F_2^\rho$ of the residual defect system. If $M>0$, then

$$\boxed{M\ge 2^{\max(0,\rho-h)}.}$$

*Proof.* Select a basis of $Q$ from the original defect functions, rather than an arbitrary basis of their linear combinations. Each selected function $q_i$ is a product $\ell_i(t)k_i(t)$ of two affine Boolean forms. Choose a satisfying assignment $t^*$. For each of the $h$ selected functions at least one factor vanishes at $t^*$; choose such a factor and impose its vanishing as an affine equation. The resulting affine system is consistent, since it contains $t^*$, and its coefficient rank is at most $\min(h,\rho)$. Its solution space has dimension at least $\max(0,\rho-h)$. Every point of this space makes all selected products zero, hence makes every original defect function zero by linear span. This proves the claimed lower bound. ∎

In particular, for a satisfiable residual system the density in (6.4) satisfies $p=M/2^\rho\ge 2^{-\min(\rho,h)}$. Here $M$ counts effective assignments; the reduced affine count is $\#F=2^{d-\rho}M$ and no occupancy weights are included.

**Comparison of classical and quantum upper bounds.** If $M=1$ and $\rho>0$, Lemma 6.5a implies $\rho\le h\le m$. Consequently $2m-\rho\ge\rho$ and $h\ge\rho$. The minimum in (6.3) is therefore exactly $\varphi^\rho$, since $\varphi<2$. The numerical conditions $\rho\ge4m/3$ or $h\le\rho/2$, under which the dual or phase exponent would be at most $\rho/2$, are both impossible in this unique-effective-solution regime. The generic amplitude-amplification scale for the same regime remains $2^{\rho/2}$, up to polynomial gate overhead. This compares the specified upper-bound expressions, not optimal classical and quantum runtimes, and proves no quantum speedup. For general satisfiable residual systems the marked fraction is $p=M/2^\rho$ and the generic amplification cost scales as $p^{-1/2}$; the density bound above gives a corresponding upper bound of $2^{\min(\rho,h)/2}$ on that scale. This is not a deterministic nonvanishing test. The selector circuit can have cubic phases, so efficient classical Gauss-sum evaluation of individual quadratic phases does not make the entire circuit a stabilizer circuit [DD03, AG04, Mon17].

## 7. Recursive algebraic interfaces

The preceding bounds evaluate a single residual system globally. A recursive hypergraph can instead organise factors into smaller exact subsystems, and select among the evaluators for each independent block. The relevant algebraic interface is not necessarily a set of original graph vertices.

**Theorem 7.1 (Factor-respecting decomposition).** For a set $J$ of complete defect blocks, let $U_J$ be the span of their linear forms in the dual of the effective primal coordinate space. If the blocks partition into $J_1,\ldots,J_s$ with $\dim(\sum_i U_{J_i})=\sum_i\dim U_{J_i}$, their feasible assignments factor over independent effective coordinates. In particular, if $\rho_i=\dim U_{J_i}$, $m_i=|J_i|$ and $h_i$ is the corresponding local quadratic-phase rank, their joint decision costs at most

$$O^*\!\left(\sum_{i=1}^s\min\{\varphi^{\rho_i},2^{2m_i-\rho_i},2^{h_i}\}\right).\qquad\text{(7.1)}$$

*Proof.* Rank additivity makes the image of the combined map the Cartesian product of the separate images. All factors belong entirely to one block, so feasibility is the conjunction of independent local feasibility predicates. Evaluate each using Theorem 6.3's local residual branches. ∎

A polynomial-time construction of rank-independent blocks is obtained from the row-matroid components, joining any components touched by one defect. One can find row-matroid components using the fundamental circuits of a chosen row basis. It is essential to join the factor dependencies: $L=I_2$ with the single factor $1-xy$ has two independent rows but is not a product of unary functions. The determinant of its two-by-two truth matrix is nonzero over the rationals. Thus row-matroid independence alone is insufficient.

### 7.1. Shared algebraic coordinates

For a split $J=A\sqcup B$, let

$$\begin{aligned}
I(A,B)&=U_A\cap U_B,\\
\lambda(A,B)&=\dim U_A+\dim U_B-\dim(U_A+U_B).
\end{aligned}$$

An assignment to a subsystem is a linear functional on its feature span. Two such functionals extend jointly if and only if their restrictions to the intersection agree. Indeed the formula $\ell(a+b)=\ell_A(a)+\ell_B(b)$ is well-defined precisely under that agreement. On the dual side, the equality $L_A^{\mathsf T}\lambda_A=L_B^{\mathsf T}\lambda_B$ takes values in the same intersection. The separator dimension is therefore invariant under compatible invertible linear changes of global coordinates. These facts are instances of standard code and subspace-arrangement connectivity [For01, Kas08, JKO21].

**Proposition 7.2 (Recursive work with a supplied decomposition).** Given a polynomial-size binary decomposition tree with complete factors at its leaves and with $\lambda\le w$ on every edge, the existential decision can be computed in $2^{O(w)}\operatorname{poly}(N)$ time. The memory bound for explicit interface tables is exponential in $w$, not automatically polynomial.

*Proof.* Let $J_t$ be the set of complete factors below a tree node $t$. Write $U_t=U_{J_t}$ and $O_t=U_{J\setminus J_t}$ for the inside and outside feature spans. The boundary space is $I_t=U_t\cap O_t$. Store the set $\mathcal R_t\subseteq I_t^*$ of restrictions of linear functionals on $U_t$ that satisfy all factors below $t$. Fix a basis of each $I_t$; hence a table entry is a bit string of length $\dim I_t\le w$.

At a leaf, there is one complete defect block, or a bundle of a bounded number of such blocks. For a single block the span has dimension at most two, and for a fixed-size bundle its dimension is bounded by a constant. Enumerate its feasible functionals. Restrict each feasible functional to the leaf boundary and remove duplicates. This constructs exactly $\mathcal R_t$.

At an internal node with children $a,b$, put $A=U_a$, $B=U_b$ and $O=O_t$. The child boundaries and the parent boundary are

$$I_a=A\cap(B+O),\qquad I_b=B\cap(A+O),\qquad I_t=(A+B)\cap O.$$

Given a pair $\alpha\in\mathcal R_a$, $\beta\in\mathcal R_b$, test equality of their restrictions to $A\cap B$, which is a subspace of both child boundaries. This is necessary and sufficient for the existence of a joint functional on $A+B$ extending a feasible child functional from each side. Indeed, extensions on $A$ and $B$ exist by the definition of the tables, and agreement on the intersection makes their sum on $A+B$ well-defined. No additional coordination of internal coordinates is needed.

For every basis vector $p$ of $I_t$, find a decomposition $p=a_p+b_p$ with $a_p\in A$, $b_p\in B$. Since $p\in O$, it follows that $a_p=p-b_p\in I_a$ and $b_p=p-a_p\in I_b$. Define the parent value on $p$ as $\alpha(a_p)+\beta(b_p)$. Another decomposition differs by an element of $A\cap B$, so agreement makes this value independent of the decomposition. This yields exactly the restriction to $I_t$ of any compatible joint feasible functional. Conversely, every feasible parent functional restricts to compatible entries in the child tables and gives the same parent values. Thus, retaining all such values and removing duplicates constructs exactly $\mathcal R_t$ by induction.

All the bases, intersections, decompositions and restriction maps are computable by Gaussian elimination in polynomial time. Each child table contains at most $2^w$ entries; a merge checks at most $2^{2w}$ pairs, each with polynomial overhead. The polynomial number of tree nodes yields $2^{O(w)}\operatorname{poly}(N)$ time. At the root $O_t=\{0\}$, so $I_t=\{0\}$: the root table contains the unique empty functional precisely when the original system is satisfiable. ∎

The bound includes the merge cost; $\sum 2^\lambda$ alone is not asserted without an additional efficient join proof. A decomposition of individual rows can split the ports of a defect, so the relevant width is that of the *factor-grouped subspace arrangement*. Likewise, a decomposition of a binary matroid by 2- and 3-sums does not automatically guarantee small factor-grouped width or small terminal pieces. The existence and construction cost of a suitable decomposition must be established separately.

### 7.2. Integration theorem for the canonical colouring encoding

We now relate the support-overlap geometry of Theorem 2.2 directly to the residual ranks and algebraic interfaces. The following identities concern the canonical encoding, rather than an arbitrary presentation of a general Exact-One instance. Let $G=(V,E_G)$ be a simple graph with at least one edge and no isolated vertices; write $v=|V|$ and $e=|E_G|$. Use the vertex and edge-slack clauses of Section 2.2.

**Theorem 7.3 (Canonical rank and phase identities).** Normalisation and occupancy compression leave this encoding unchanged. All its defects have codimension two; no defect is removed by Theorem 5.1. In the notation of Sections 3, 5 and 6,

$$\begin{aligned}
n&=3v+3e, & r&=v+3e,\\
d&=\rho=2v, & h&=m=v+3e.
\end{aligned}$$

*Proof.* Each slack column has weight one and belongs to a distinct edge clause. Every vertex-colour column has weight $1+\deg(u)\ge2$. Columns for different vertices differ on the vertex rows, and distinct colours of the same vertex differ on an incident edge row. Thus all columns are nonzero and distinct. Each edge row has its private slack coordinate, so in any row dependence all edge coefficients vanish; the remaining vertex rows have disjoint supports. This proves $r=v+3e$ and $d=2v$.

Write $a_u=x_{u,0}$ and $b_u=x_{u,1}$ in the parity solution space. Then $x_{u,2}=1+a_u+b_u$ and $y_{uv,c}=1+x_{u,c}+x_{v,c}$, where these identities are over $\mathbb F_2$. The vertex defect fixes $(a_u,b_u)=(1,1)$, and the colour-$c$ edge defect fixes $(x_{u,c},x_{v,c})=(1,1)$. Their linear parts are independent: for an edge they belong to distinct vertex blocks. Every defect is therefore nonempty of codimension two. The vertex forms alone span all $2v$ tangent coordinates, proving $\rho=d$.

The vertex and edge phase functions are

$$\begin{aligned}
q_u&=a_ub_u,\\
q_{uv,0}&=a_ua_v,\qquad q_{uv,1}=b_ub_v,\\
q_{uv,2}&=(1+a_u+b_u)(1+a_v+b_v).
\end{aligned}$$

In any linear dependence of these multilinear polynomials, examine $a_u b_v$ for each edge $uv$. It occurs only in that edge's colour-2 phase, since the graph is simple. Hence all colour-2 coefficients vanish. The monomials $a_u a_v$ and $b_u b_v$ then force the other edge coefficients to vanish. Finally $a_u b_u$ forces each vertex coefficient to vanish. Thus the phase functions are linearly independent and $h=m=v+3e$. ∎

An isolated vertex would instead have three identical incidence columns; its independent factor of three can be counted separately. In the stated class, the global dual dimension is $2m-\rho=6e$. In particular the global phase dimension is not a separator width, and the phase quotient has no dimension reduction on this encoding. The bound (6.3) specialises to $O^*(\varphi^{2v})$, since $e\ge v/2$. This is an upper bound from the general Exact-One method, not a competitive claim about specialised three-colouring algorithms.

**Theorem 7.4 (Exact graph-to-algebra boundary identity).** Let $E_G=E_A\sqcup E_B$ be an edge partition and let $S=V(E_A)\cap V(E_B)$ be its middle set, where $V(E_X)$ denotes the endpoints of edges of $E_X$. Keep the three colour defects of each edge together. Assign every vertex factor to a side containing at least one incident edge (the *homing rule*). With $T_u=\{(a,b,c)\in\mathbb F_2^3:a+b+c=0\}$ and the direct-sum identification of the tangent space in Theorem 2.2,

$$\boxed{U_A\cap U_B=\bigoplus_{u\in S}T_u^*,\quad
\lambda(A,B)=2|S|.}\qquad\text{(7.2)}$$

*Proof.* The three defects of the edge $uv$ have linear forms given by the three coordinate restrictions at each endpoint. At $u$ these restrictions span $T_u^*$, and similarly at $v$; thus the bundle spans $T_u^*\oplus T_v^*$. A vertex factor spans its own $T_u^*$, and under the homing rule this subspace already belongs to the corresponding edge span. Therefore $U_A=\bigoplus_{u\in V(E_A)}T_u^*$ and likewise for $U_B$. Intersections of sums of these independent coordinate blocks are obtained by intersecting the index sets. Their dimensions are twice the size of the intersection, which proves (7.2). ∎

The homing rule matters. If a vertex all of whose incident edges lie on one side has its vertex factor placed on the other, that vertex contributes a two-dimensional intersection in addition to the genuine middle set. For multiple such vertices the excess is two per vertex. The identity is invariant under invertible changes of tangent coordinates; translations change phase constants but not the subspaces of linear parts.

**Theorem 7.5 (Width of the colouring factor arrangement).** Use full subcubic branch trees, with the usual edge-cut convention for branchwidth. Let $w_{\mathrm{alg}}$ be the minimum, over branch trees whose leaves are the individual complete vertex and colour-edge defects, of the maximum algebraic separator dimension. For $\operatorname{bw}(G)\ge2$,

$$\boxed{\operatorname{bw}(G)\le w_{\mathrm{alg}}
\le2\operatorname{bw}(G).}\qquad\text{(7.3)}$$

On edge-bundle branch trees, attach each vertex factor to one incident edge and treat each such augmented bundle as a leaf. In this restricted model the minimum maximum separator dimension is exactly $2\operatorname{bw}(G)$. Consequently, for the minimum support-overlap treewidth of Theorem 2.2,

$$\begin{aligned}
\tau&=\operatorname{tw}(G[K_2]),\\
\frac{\tau+1}{3}&\le w_{\mathrm{alg}}\le\tau+1.
\end{aligned}\qquad\text{(7.4)}$$

*Proof.* In the bundled model every cut satisfies the homing rule by construction, so Theorem 7.4 identifies its width with twice the ordinary edge-cut middle-set size. Minimising over edge trees gives the exact bundled width. To obtain an individual-factor tree from an optimal edge tree, replace each edge leaf by a small subtree containing its three colour defects and at most two assigned vertex factors. A cut outside the new small subtrees retains the original grouped width. Any cut inside one such subtree has its small side supported on at most the two endpoints, hence its separator dimension is at most four. Since $\operatorname{bw}(G)\ge2$, this proves the upper bound in (7.3).

For an arbitrary individual-factor cut $(X,Y)$, let $S'$ consist of vertices at which factors on both sides have a nonzero coordinate form. The spans decompose as direct sums over vertices because each factor's defining forms lie separately in the vertex blocks. At each $u\in S'$, one side contains the vertex factor and hence all of $T_u^*$; the other side has dimension one or two in that block. Consequently

$$|S'|\le\lambda(X,Y)\le2|S'|.$$

Retain only one colour-0 edge-defect leaf for each original edge and suppress degree-two nodes (discarding irrelevant branches). This produces an edge branch tree of $G$. Each cut of the resulting tree is induced by a cut of the original tree, and its ordinary middle set is contained in the corresponding $S'$. Its width is therefore no larger than the original algebraic width. Minimisation proves the lower bound in (7.3).

Finally Robertson and Seymour [RS91, (5.1)] give $\operatorname{bw}(G)\le\operatorname{tw}(G)+1\le\tfrac32\operatorname{bw}(G)$ in the stated width regime. By Theorems 2.2 and 4.2, $\tau=2\operatorname{tw}(G)+1$. Combining these relations with (7.3) proves (7.4). ∎

**Relation to the blow-up.** The same two-dimensional block $T_u$ underlies both the two selected basis indices over vertex $u$ in the universal clique blow-up and the algebraic boundary contribution $T_u^*$. In a homed edge cut, (7.2) is exactly the number of vertices of the embedded blow-up over the middle set. This is the connection between support-overlap geometry and recursive evaluation for the canonical encoding. Proposition 7.2 gives an upper bound $O^*(2^{2w})$ for a supplied decomposition of width $w$; an edge-bundle tree therefore gives an upper bound $O^*(16^{\operatorname{bw}(G)})$, including pairwise merges. This bound does not require the global phase dimension to be small, and does not improve the usual specialised colour-table algorithms. By Theorem 4.1 the exhibited expanders have linearly large middle sets in every edge tree; their algebraic width is also linear by (7.3), yet a full witness can be constructed in linear graph time. The width is an exact structural parameter and a sufficient condition for the supplied-decomposition algorithm, not a necessary condition for efficient decision.

### 7.3. Hybrid evaluation by conditional phase sums

Let $w_t=\dim I_t$, $r_t=\dim U_t$, and let $Q_t$ denote the span of *all* defect phase functions below node $t$, written on $U_t^*$. Put $H_t=\dim Q_t$. For a boundary functional $\alpha\in I_t^*$, let $C_t(\alpha)$ count the feasible functionals on $U_t$ extending $\alpha$. Then

$$C_t(\alpha)=2^{-H_t}\sum_{q\in Q_t}
\sum_{\substack{\ell\in U_t^*\\\ell|_{I_t}=\alpha}}(-1)^{q(\ell)}.$$

Each $\alpha$ extends to $U_t$ and its extensions form an affine space of dimension $r_t-w_t$. Substitution leaves the phase functions quadratic. By the Gauss-sum computation in Theorem 6.2, a fixed entry is computable in $O^*(2^{H_t})$ time and polynomial working space. It belongs to the existential interface exactly when $C_t(\alpha)>0$.

**Proposition 7.6 (Exact hybrid node evaluation).** Given the child tables of an internal node $t$ with children $a,b$, the explicit table $\mathcal R_t$ can be constructed in time

$$O^*(\min\{2^{w_a+w_b},\,2^{w_t}D_t\}).\qquad\text{(7.5)}$$

Here $D_t=\min\{\varphi^{r_t-w_t},2^{H_t}\}$. The output table requires at most $2^{w_t}\operatorname{poly}(N)$ bits. A sharper direct-evaluation estimate is obtained by summing the residual decision bounds of Theorem 6.3 separately over boundary assignments, with all parameters recomputed after the corresponding restriction.

*Proof.* The first term is the exact merge of Proposition 7.2, which enumerates at most $2^{w_a+w_b}$ pairs of child entries. For the second, enumerate the $2^{w_t}$ boundary values and either decide their restricted systems by deterministic Fibonacci branching or evaluate their conditional phase sums. The effective rank after fixing the boundary and eliminating defects is at most $r_t-w_t$, while substitution cannot increase the span of quadratic functions. This proves the two direct bounds. The estimated exponents depend only on polynomially computable ranks, and one may choose the smaller construction bound. For each boundary assignment that is not already solved by elimination, the adaptive bound can also use its actual remaining defect count, effective rank and restricted phase rank. The unrestricted dual dimension is not assumed to be preserved by restriction. Every chosen method produces the same interface table by the definition of $C_t$, so subsequent merges remain exact. Summing the node costs, with leaf construction and preprocessing, gives the total work for the supplied tree. The working memory includes the explicit tables and is not in general polynomial in the input length. ∎

The dimension $H_t$ is cumulative. A small number of new phases introduced at a node does not imply a small representation of the function obtained from its descendants. Indeed the colouring encoding admits a tree with at most five newly introduced phases at an augmented edge leaf (three edge defects and up to two vertex factors), and no new defects at internal nodes. A uniform exact algorithm that reduced the *entire* per-node construction, storage and merge work to $2^{O(\min(w_t,h_t^{\mathrm{new}}))}\operatorname{poly}(N)$ for such a tree would therefore decide arbitrary three-colourability in polynomial time. This would establish $P=NP$. The conditional phase identity and (7.5) do not provide that local replacement: sums of quadratic-phase contributions may require a growing number of distinct boundary terms.

### 7.4. Effective support and basis selection

For a scalar contraction $Z=f^{\mathsf T}g$ over a field, every invertible $H$ satisfies

$$Z=(Hf)^{\mathsf T}(H^{-\mathsf T}g).$$

This preserves the value and formal dimension, not the nonzero intersection support. For example, over $\mathbb Q$, with $f=g=(1,1)^{\mathsf T}$ and $H=\begin{pmatrix}1&1\\1&-1\end{pmatrix}$, the transformed vectors are $(2,0)^{\mathsf T}$ and $(1,0)^{\mathsf T}$. Taking tensor powers reduces $2^t$ nonzero products to one without changing the value $2^t$. The example is constructive because the tensor factors are supplied explicitly.

For arbitrary nonzero $f$, some invertible $H$ sends $f$ to the first coordinate vector; the corresponding first transformed dual coordinate then equals $Z$. This proves that small support exists abstractly even for difficult contractions. It does not give a polynomial procedure for obtaining or evaluating that coordinate from a compact specification. Transformations on internal ports cancel in compatible pairs; their construction, storage and application must be charged. Over the Boolean semiring, invertible square matrices with Boolean inverses are permutations, so this kind of cancellation requires a different algebraic lift. Ring lifts may use negative terms; a count modulo a fixed prime can vanish despite satisfiability. Exact decision requires a justified nonvanishing test, not simply a change of ring.

**Proposition 7.7 (Effective-support work bound).** Suppose $f'=Hf$ and $g'=H^{-\top}g$ have exact signed-integer entries of at most $b$ bits, with support lists of lengths $L_f,L_g$ in a domain with $\ell$-bit indices. Let $T_f,T_g$ be the charged costs of constructing their complete sparse lists, with unique indices, and let $\tau_g$ be the charged cost of evaluating one entry of $g'$ from a supplied representation. Charge any preprocessing needed for point queries separately. Then the contraction can be evaluated by either of two routes:

$$\begin{aligned}
T_{\rm point}&\le T_f+L_f\tau_g+O\bigl(L_f(b^2+b+\log(L_f+1))\bigr),\\
T_{\rm merge}&\le T_f+T_g+O\bigl((L_f+L_g)(\ell+b)\log(L_f+L_g+2)\\
&\hspace{42mm}+\min(L_f,L_g)(b^2+b+\log(L_f+1))\bigr).
\end{aligned}$$

*Proof.* For the point-query route, compute the product only at the nonzero indices of $f'$, using the entry oracle for $g'$. For the merge route, sort the two sparse lists by their indices and scan their intersection; sorted lists need no sorting charge. Each nonzero product of two $b$-bit integers costs $O(b^2)$ elementary bit operations by schoolbook multiplication, and the sum of at most $L_f$ such products has $O(b+\log(L_f+1))$ bits. An index comparison and movement of a record cost $O(\ell+b)$ bit operations. This proves the bounds. For a fixed finite field the coefficient arithmetic can instead be charged constant work. Rational or algebraic coefficients require their own intermediate bit-length bound. ∎

In particular the smaller of these costs pays for the actual transformed support evaluation, not its formal tensor dimension. A symbolically represented large support can also be evaluated without its list when a summation identity is available, as in Theorem 4.8. The construction or proof of applicability of that identity is part of the algorithm; a transformation that concentrates the answer in one unknown coordinate is not automatically an efficient computation. This is the quantitative form of effective-support compensation.

**Proposition 7.8 (Matching signatures as exact symbolic hyperedges).** Let $M$ be an explicit finite matching graph, with each external Boolean port attached to a specified vertex. A selected port removes its attached vertex; simultaneous selected ports must attach to distinct vertices. Define $H_M(x)$ to be one exactly when that condition holds and the graph remaining after removing the selected port vertices has a perfect matching. Given two vertex-disjoint such graphs $M_A,M_B$ with a common list of port labels, replace each common pair of ports by an ordinary connecting edge between their attached vertices, retaining all other external ports. Then the resulting graph $M_{AB}$ has the signature

$$H_{M_{AB}}(x,z)=\bigvee_y H_{M_A}(x,y)H_{M_B}(y,z).$$

Its representation size is additive up to the number of joined ports. A witness of its signature (an ordinary perfect matching after the specified external pins) supplies the chosen internal interface values and the two local witnesses.

*Proof.* In any matching of the combined graph, the selected connecting edges have distinct endpoints at both sides. Their labels supply $y$. Removing those endpoints and the fixed selected external vertices leaves a perfect matching in each local graph. Conversely, combine two local matchings for a common value $y$ with the corresponding connecting edges; the definition of each signature guarantees that all endpoints are disjoint from the internal matching and from each other. These cover every undeleted vertex exactly once. The graph construction introduces only one ordinary edge per joined pair; retaining labelled parallel edges causes no problem. The original matching and its restriction give the constructive lifts. ∎

The proof applies to arbitrary networks of these disjoint matching modules with pairwise port connections, not just binary trees: replace every connection by its edge and run one matching calculation on the combined graph. For a graph of $V$ vertices and $E$ explicit edges, a conservative polynomial bit bound follows from an ordinary blossom implementation, for instance $O((V+E)^4\log(V+E+2))$ including indices, with no factor $2^s$ for an $s$-bit common port list. This is a closure property of the supplied matching presentation, distinct from the numerical separator bound of Proposition 7.2. It also gives a section for every attainable fixed external port value. In a single graph every feasible selected-port word has parity fixed by the number of vertices, since each selected port removes exactly one vertex and the remaining number must be even. In particular ternary equality, which admits $000$ and $111$, is not the signature of one such graph. Equality does have the Exact-One gadget described in §4 and a direct affine representation. The distinction explains why a change to the matching representation can remove a large interface in its applicable class without asserting that all interfaces must be matching signatures.


### 7.5. Exact observation and compressed transition dynamics

**Theorem 7.9 (Observation-preserving quotient).** Let $D:V\to V$ and $C:V\to W$ be linear maps between finite-dimensional spaces over a field. There exists a linear map $M:W\to W$ satisfying $CD=MC$ if and only if $\ker C\subseteq\ker(CD)$.

*Proof.* Necessity follows by applying $MC$ to an element of $\ker C$. For sufficiency define $M(Cx)=CDx$ on $\operatorname{im}C$. The kernel inclusion makes the definition independent of the representative. Extend linearly from this image to a complement in $W$. ∎

By induction, $CD^t=M^tC$ for every nonnegative integer $t$. For several transition operators the same conclusion applies to their words if the common kernel is invariant under every transition.

**Theorem 7.10 (Observable rank).** Let the columns of $U$ span the reachable space $R$, and let the columns of $V$ describe the observation functionals under the standard pairing. The exact observable quotient has dimension

$$\dim\bigl(R/(R\cap O^\perp)\bigr)=\operatorname{rank}(V^\top U),$$

where $O$ is the span of the observation vectors.

*Proof.* The map $x\mapsto V^\top x$ on $R$ has kernel $R\cap O^\perp$ and image equal to the column span of $V^\top U$. Apply the first isomorphism theorem. ∎

**Theorem 7.11 (Compressed iteration).** If $A=UV$ with $U$ of size $d\times r$ and $V$ of size $r\times d$, then for $t\ge1$

$$A^t=U(VU)^{t-1}V.$$

*Proof.* The case $t=1$ is immediate. Multiplication on the right by $UV$ establishes the induction step. ∎

Once the factorisation is supplied, $VU$ costs $O(dr^2)$ field operations and its power costs $O(r^3\log(t+1))$ by repeated squaring. For an input vector, the final two matrix-vector products cost $O(dr+r^2)$. In a fixed finite field these operations have bounded arithmetic cost; for integers with growing bit lengths a separate bit bound is necessary. For $t=2^{N^k}$, the powering term is $O(r^3N^k)$. Thus an exponentially long iteration can be evaluated in polynomial work when the factorisation is uniformly accessible and its dimension, arithmetic and output costs are polynomially bounded. Neither an explicit exponential state space nor the iteration count alone is a lower bound for such a computation.

## 8. Uniform work and the decision-language equivalence

Let the evolutionary system be a sequence of retained verified rules and objects, with $\mathfrak G_t\subseteq\mathfrak G_{t+1}$. Every finite derivation is contained in some finite stage of $\bigcup_t\mathfrak G_t$. This is independent of whether the stage can be found efficiently. A uniform evaluator must select and execute effective rules; it cannot query an infinite mathematical union as a free oracle. Reusing an established input-independent rule has zero *rediscovery* charge, but construction and execution on a new input are counted.

**Proposition 8.1 (Finite-prefix resource certificate).** Suppose every nonterminal state has an effective next transition of integer work $w_i\ge1$, preserving the decision semantics. Suppose an input-relative nonincreasing counter $0\le u_i\le p(N)$ and nonnegative potential $\Psi_i$ satisfy

$$\Psi_0\le B(N),\qquad w_i+\Psi_{i+1}-\Psi_i\le Q(N)(u_i-u_{i+1}),$$

for fixed polynomials $p,B,Q$. If initialization and terminal output are polynomial, then the execution terminates in polynomial time and returns the correct answer (assuming exact terminal semantics).

*Proof.* Every finite prefix has total work at most $Q(N)(u_0-u_g)+\Psi_0-\Psi_g\le Q(N)p(N)+B(N)$. An infinite execution would have arbitrarily large prefix work, contradicting this bound. The effective-next-transition hypothesis ensures the run reaches a terminal state. Adding initialization and output proves the claim. ∎

The extremal cycle, matching, cone and bounded-width branches above have explicit finite polynomial schedules under their stated hypotheses. Proposition 8.1 is a resource theorem whose hypotheses must be derived for the application; §12 gives explicit constructive instances. An exponential upper bound is not a superpolynomial lower bound.

**Proposition 8.2 (Equivalence of the decision languages).** Let $\mathcal C$ be the class of paired-port affine instances (5.2) with an explicitly encoded subspace and one forbidden pair per block. The following are equivalent:

1. $P=NP$.
2. $\mathcal C$ admits a uniform deterministic polynomial-time exact decision procedure.
3. Positive Exact-One admits a uniform deterministic polynomial-time exact decision procedure.

*Proof.* The class $\mathcal C$ belongs to NP. Theorem 5.1 reduces Positive Exact-One to it in polynomial time (trivial outcomes can be mapped to fixed yes/no instances). Proposition 2.1 gives the last equivalence. ∎

This equivalence identifies the decision language without imposing a particular evaluation strategy. The global dimension, dominance number, ordinary interface cardinality and factor-grouped algebraic width are useful parameters for particular algorithms. None is imposed as a necessary condition on all algorithms. A polynomial decision procedure may avoid computing the exact count or materialising the root relation entirely. Conversely, an exact rational counting representation for every Exact-One input would also compute a #P-complete counting problem [CH96]. Counting is not required by the official P versus NP problem [Cook].

There is no need to evaluate an infinite sequence of inputs in order to prove a uniform bound. One finite derivation of fixed constants $C,k$ with $T_D(F)\le C N^k$ for every input would suffice. The distinction between explicit input length and expanded representation length is essential: a direct encoding of an exponential-time computation may have exponentially many constraints in the original input size. A polynomial procedure on the expanded instance would not thereby collapse EXPTIME. Similarly, the existence of a finite lookup table at each input size does not establish a uniform polynomial-time algorithm. The standard resource classes and hierarchy theorems make this distinction precise [AB09].

### 8.1. Time, space and the size of the represented domain

Resource bounds are measured in the original explicit input length $N$, not the size of an expanded relation. In the standard deterministic and nondeterministic models [AB09],

$$\begin{aligned}
P&\subseteq NP\subseteq\mathrm{PSPACE}\subseteq\mathrm{EXPTIME},\\
\mathrm{EXPTIME}&\subseteq\mathrm{NEXPTIME}\subseteq\mathrm{EXPSPACE}.
\end{aligned}$$

Here PSPACE permits polynomial working space; EXPTIME, NEXPTIME and EXPSPACE permit respectively deterministic time, nondeterministic time and deterministic space of the form $2^{N^{O(1)}}$. The hierarchy theorems establish $P\subsetneq\mathrm{EXPTIME}$ and $\mathrm{PSPACE}\subsetneq\mathrm{EXPSPACE}$, not all adjacent separations in the displayed chain. The distinction between representation and execution is consistent with the classical universal-machine model [Tur36]. An exponential-time algorithm using polynomial space does not establish an exponential lower bound on its language. TQBF, for example, is PSPACE-complete, and an arbitrary TQBF query cannot be treated as a free constant-cost operation of a classical polynomial-time evaluator. If an expanded representation has size $M=2^{\Theta(N)}$, even polynomial work in $M$ can be exponential in $N$. Any general uniform evaluation certificate must instead charge all construction, transformations and execution in terms of $N$.

## 9. Constructive elimination: from an affine defect to one witness

The preceding exact evaluators can be used without constructing a complete solution relation. The key distinction is between a restriction justified by implication, a restriction justified by a repair map, and a substitution with an exact inverse. We develop all three in the same Boolean algebra.

### 9.1. Exact projections and conditional blocks

**Theorem 9.1 (One-variable projection and explicit reconstruction).** Let $q_i(p,z)=b_i(z)+p c_i(z)$ in the Boolean ring, with $p$ a single eliminated bit. The system $q_i=0$ has an extension at $z$ if and only if

$$b_i(1+c_i)=0\quad(\forall i),\qquad b_i c_j+b_j c_i=0\quad(\forall i,j).$$

If some $c_i=1$, set $p=b_i$ for the least such index; otherwise set $p=0$.

*Proof.* An inactive row $c_i=0$ demands $b_i=0$. Each active row specifies the same bit exactly when the pairwise tests agree. The construction satisfies every row, and necessity follows by substituting an existing extension. ∎

An alternative expression uses only two cofactor predicates. Define

$$U(z)=1+\prod_i(1+q_i(0,z)),\qquad V(z)=1+\prod_i(1+q_i(1,z)).$$

Then the exact projection is $UV=0$ and its section is $p^*(z)=U(z)$. Indeed, $U,V$ indicate failure of the extensions by zero and one. If $U=0$, zero works; if $U=1$, the projected equation forces $V=0$. Composing these projections gives an exact existential expression for any sequence of eliminated variables and a reverse evaluation recipe. No bound on repeated cofactor expansion is implied by the semantic identity.

In the special guarded product system $(p+a_i(z))g_i(z)=0$, projection gives $g_i g_j(a_i+a_j)=0$ for all pairs. A lift is $p=\bigvee_i(g_i a_i)$, since on feasible $z$ every active row specifies the same value. The number of generated pair constraints can be quadratic, but need not be: for $\bigwedge_{i<j}x_ix_j=0$, eliminating $p=x_1$ has every active right-hand side zero. All prospective pair conditions vanish identically, and $p=0$ extends any residual solution. Counting formal candidate pairs is not a lower bound for work on this family.

**Theorem 9.2 (Primal–dual guarded block elimination).** Let $X\in\mathbb F_2^b$ and consider

$$g_i(y)(a_i^\top X+v_i(y))=0,\qquad i=1,\ldots,m.$$

Let $A$ have rows $a_i^\top$, rank $r$, let $H$ have columns forming a basis of $\ker A^\top$, and put $J(y)=\{i:g_i(y)=0\}$ and $h_i=H^\top e_i$. For a fixed $y$, feasibility is equivalent to

$$H^\top v(y)\in\operatorname{span}\{h_i:i\in J(y)\}.$$

*Proof.* A discrepancy $e$ can occur only in inactive rows. Existence of $X$ is precisely $v+e\in\operatorname{im}A=\ker H^\top$. Thus $H^\top e=H^\top v$, which gives the displayed membership condition. Solve the linear membership system, extend the coefficients by zero outside $J$, then solve $AX=v+e$. This recovers $X$ and proves both implications. ∎

Precompute bases of the primal row space and dual kernel. Once the guards and right-hand-side values have been evaluated, the consistency test costs $O(m(1+\min\{r,m-r\})^2)$ elementary binary field operations: either reduce the active rows to $r$ effective coordinates, or solve the dual column problem with $m-r$ coordinates. Matrix preparation, evaluating $g_i,v_i$, multiplication by the precomputed maps and final lifting are separately charged; for dense input matrices a safe preparation and lifting cost is $O((m+b+1)^3)$. For a symbolic evaluation on arbitrary $y$ the membership test is an exact predicate, not an already computed truth value.

There is an alternative scalar circuit for a guarded system with fixed coefficient dimension $b$. Maintain at most $b$ pivot rows and their occupancy bits. For each of $m$ incoming active rows, scan pivot positions from first to last. An occupied pivot with a one in the current column is eliminated; an unoccupied pivot with a one is filled; if all coefficient bits vanish and the right-hand side is one, record inconsistency. Each conditional XOR on a row of $b+1$ bits uses $O(b+1)$ Boolean gates (a conditional row write is a multiplexer), and there are at most $b$ pivot tests per input row. Hence the total circuit size is $O(m(b+1)^2)$, followed by $O(b^2)$ gates or elementary operations for back substitution. The circuit uses only finite, explicitly controlled row operations; the asymptotic estimate does not depend on enumerating guard assignments. Its gate bound is per block evaluation, not a bound for recursively eliminating all remaining symbolic variables.

### 9.2. Affine inference, exact hulls and constructive restrictions

Let $S$ be the current affine parameter space and $X\subseteq S$ the actual common zeros of the products. Let $Q$ be the linear span of their Boolean quadratic functions on $S$. Extract all affine members of $Q$ by taking the kernel of the matrix of quadratic coefficients. Any nonzero constant one proves inconsistency. Every other extracted affine equation vanishes on all solutions and can be eliminated by Gaussian substitution. Repeat after each productive restriction; this is affine and phase closure. It uses no nonlinear satisfiability oracle.

Call a state **hull-closed** if this closure and the defect simplifications of Theorem 5.1 have reached a fixed point. Call it **hull-exact** if $S=\operatorname{aff}(X)$ (and the empty solution set is represented by inconsistency). Hull-exact implies hull-closed, but the reverse is not an identity. Every affine equation true on $X$ is true on its affine hull: affine combinations preserve its value. This proves that a consequence-only affine rule cannot shrink the exact hull. It does not constrain a map that deliberately retains a nonempty subset of solutions.

**Theorem 9.3 (Free commitment).** If $X\ne\varnothing$, $S=\operatorname{aff}(X)$, and $\ell k=0$ is an active codimension-two defect, then each restriction $\ell=0$ and $k=0$ is satisfiable and removes one parameter dimension.

*Proof.* If no solution obeyed $\ell=0$, every solution would have $\ell=1$ and hence $k=0$. The latter affine condition would hold on $S$, contrary to the independence of the two active factors. Symmetry proves the other case. ∎

A succession of such commitments is correct whenever the hypothesis holds at every commitment. The algorithm need not test hull-exactness when a separate structural proof ensures it along the chain. Final verification certifies the witness, not the hull hypothesis. On general states a blind trial can lose all witnesses: the three products $xy,(1+x)(1+y),x(1+y)$ have only the assignment $(x,y)=(0,1)$ as a common zero. Setting $y=0$ at the first product is a locally affine-consistent but infeasible commitment.

For fixed affine $u$, the map $v\mapsto uv$ from affine forms into quadratic coefficient space is linear. Therefore deciding whether $1+uv\in Q$ for some affine $v$ is a linear system. When it succeeds, every solution has $u=v=1$. Conversely, if the first phase-closure round on the branch $u=0$ produces a constant-one contradiction from the products, the corresponding quadratic combination $q$ satisfies $q|_{u=0}=1$. In coordinates with $u$ as one coordinate, $q=1+uv$ for an affine $v$, proving equivalence. Trying both values of each candidate literal extends affine closure without requiring arbitrary-depth branch search. If a probe produces a complete verified point, one can return it directly, even without refuting the other branch.

**Theorem 9.4 (Certified affine repair).** Let $\ell(t)=a\cdot t+c$, and choose $d$ with $a\cdot d=1$. The map $R(t)=t+\ell(t)d$ satisfies $\ell(R(t))=0$. For a defect $q_j=\ell_j k_j$ let $\alpha_j,\beta_j$ be the values of the linear parts of its two factors on $d$. Then

$$q_j(R(t))+q_j(t)=\ell(t)(\alpha_j k_j(t)+\beta_j\ell_j(t)+\alpha_j\beta_j).$$

If the right-hand side vanishes on every original solution, the restriction $\ell=0$ is equisatisfiable.

*Proof.* Expand the two substituted factors and use $\ell^2=\ell$. The map sends original solutions to restricted ones and fixes restricted solutions. Thus it preserves existence in both directions. ∎

A sufficient certificate is to verify the identity on the relevant affine slice, or to derive the required vanishing by sound linear or quadratic consequences. If a further predicate divides the slice into two cases, each may use its own certified direction. Applying the respective map on its case gives a piecewise retraction, provided it sends that case into the committed relation. This strictly enlarges the permitted repairs without requiring one common direction. Searching arbitrary certificates can itself be nonlinear; the constructive result concerns supplied or effectively found certificates and does not assume their universal availability.

**Proposition 9.4a (Exact reduction of a sufficient repair-certificate search to paired ports).** For a nonconstant affine form $\ell$ on $S$, let $S_1$ be the affine space obtained by sound closure of $S\cap\{\ell=1\}$. If that closure certifies a contradiction, the commitment $\ell=0$ preserves satisfiability. Otherwise, write the defects as $q_j=f_jg_j$ with linear parts $F_j,G_j$. Define the following explicit sets of two-bit values:

$$A_j^{\rm rep}=\{(0,0)\}\cup\{(1,0):g_j|_{S_1}=0\}\cup\{(0,1):f_j|_{S_1}=0\}\cup\{(1,1):(f_j+g_j+1)|_{S_1}=0\}.$$

The notation in each conditional set means that the indicated affine function is identically zero throughout the affine space. These tests are made by evaluating its constant and linear coefficients in free coordinates. A direction $d$ fulfils the sufficient affine repair certificate of Theorem 9.4 if and only if

$$(F_j(d),G_j(d))\in A_j^{\rm rep}\quad(1\le j\le m),\qquad d\in\operatorname{dir}S,\qquad (\operatorname{lin}\ell)(d)=1.$$

*Proof.* For $(\alpha,\beta)=(0,0),(1,0),(0,1),(1,1)$, the expression $\alpha g_j+\beta f_j+\alpha\beta$ is respectively $0,g_j,f_j,f_j+g_j+1$. The conditions in the displayed system state exactly that this expression vanishes on the whole of $S_1$. Its actual solution slice is contained in $S_1$ by soundness of closure. The repair identity therefore gives a retraction on the solution set. If $S_1$ is nonempty, the allowed set cannot contain all four words, since the last three conditions would imply the constant $1=0$. Hence each set has at most three points. The conditions on $d$ are affine side equations, so Proposition 10.0 applies, yielding an explicit direction whenever this sufficient certificate exists. This is an exact test of the stated certificate, not a complete test of all possible semantic retractions. ∎

For a case split on another affine form $\gamma$, repeat the test on each of $S\cap\{\gamma=0\}$ and $S\cap\{\gamma=1\}$, requiring the corresponding direction to remain in that slice. If both succeed (including certified empty slices), their union gives a valid piecewise repair. Failure of either test is not a contradiction. This converts the search into the same syndrome calculus used for the original residual. In a polynomial reduction stage only the polynomial branches of that calculus are attempted; unrestricted certificate evaluation remains an optional exact solver with its own charged cost.

For an explicit product system, one can test $O(m)$ candidate option forms and $O(m^2)$ ordered pairs for the two-form split. A conservative elementary implementation uses $O(L^5)$ work for the closure of one trial slice and $O(L^4)$ for its syndrome construction, repeated affine absorption and one common-direction test, where $L$ bounds the numbers of generators and coordinates. Thus an entire sweep fits in $O(L^7)$ work. Each successful commitment removes a coordinate; at most $L$ productive rounds fit in the reduction bound of §12.2. The analogous single-literal probing sweep is obtained by simply checking each of the $O(m)$ option-literal branches for closure contradiction or a fully verified solution.

### 9.3. Degree-preserving nonlinear contraction

Work in free binary coordinates $t\in\mathbb F_2^n$ on a hull-closed state; each surviving generator $q_j=a_jb_j$ is a genuine product of affine forms with independent linear parts $A_j,B_j$. Write $Q=\operatorname{span}\{q_j\}$, $h=\dim Q$. For a quadratic $q$, let $B_q$ be its polar alternating form

$$B_q(u,v)=q(u+v)+q(u)+q(v)+q(0).$$

For a direction $d$, write $c_j=\Delta_d q_j=q_j(t+d)+q_j(t)$, an affine function with linear part $C_j=B_{q_j}(\cdot,d)$. Thus

$$c_j=A_j(d)b_j+B_j(d)a_j+A_j(d)B_j(d),\qquad C_j\in\{0,A_j,B_j,A_j+B_j\}.$$

Let $C_d=\operatorname{span}\{C_j\}$. A polar pivot is a nonzero $q_*\in Q$ with $\Delta_d q_*=1$. Choose a linear $\lambda$ with $\lambda(d)=1$ and put $H=\ker\lambda$. Every $t$ is uniquely $y+p d$ with $y\in H$. The equation $q_*(t)=0$ is precisely $p=q_*(y)$.

**Theorem 9.5 (Exact nonlinear contraction).** With $s=q_*|_H$ and

$$t=y+s(y)d,\qquad q'_j(y)=q_j(y)+s(y)c_j(y),$$

the common zeros of the original system and the contracted system are in bijection. The inverse projection is $y=t+\lambda(t)d$. The dimension decreases from $n$ to $n-1$, and the dimension of the phase span satisfies $h'\le h-1$.

*Proof.* The pivot equation is in the span of the original equations, so every original solution obeys it. The displayed substitution is exactly the unique solution of that equation for $p$ at each $y$. Substituting it into all generators proves the bijection. Composition with the substitution is linear on the vector space of Boolean functions; its kernel on $Q$ contains the nonzero function $q_*$. Rank–nullity gives the phase-dimension bound. ∎

We next classify when the substitution keeps all generators quadratic. The third difference of the product of a quadratic $s$ and an affine $c$ with linear part $C$ is

$$\Delta_a\Delta_b\Delta_e(sc)=B_s(a,b)C(e)+B_s(a,e)C(b)+B_s(b,e)C(a).$$

This follows by expanding the multilinear polynomial and retaining its cubic coefficients. Vanishing of all third differences is equivalent to degree at most two, by the square-free monomial basis. Hence degree preservation is exactly $B_s\wedge C=0$ for every $C\in C_d$ restricted to $H$. Since every $C\in C_d$ annihilates $d$, restriction to $H$ is injective on $C_d$.

**Theorem 9.6 (Polar classification and product preservation).** The possible polar forms under the cubic criterion are:

| $\dim C_d$ | Permitted $B_s$ |
|---:|---|
| 0 | arbitrary |
| 1, $C_d=\langle c\rangle$ | $c\wedge w$ for a linear form $w$ |
| 2, $C_d=\langle c_1,c_2\rangle$ | a multiple of $c_1\wedge c_2$ |
| at least 3 | zero |

*Proof.* Choose dual coordinates with the independent generators of $C_d$ as initial coordinate forms. The equality $B\wedge c=0$ forces every nonzero exterior-basis term of $B$ to contain $c$. Repeating for two forms forces both into every term; three are impossible in a two-form. This proves all four cases, including sufficiency. ∎

At a hull-closed state, a genuine pivot cannot have $\dim C_d=0$: all genuine products then have $A_j(d)=B_j(d)=0$, so no combination has derivative one. If $\dim C_d\ge3$, then $s$ is affine and $q_*=p+s$ is a nonzero affine member of $Q$, contrary to closure. Thus a nontrivial degree-preserving pivot has dimension one or two and $s=uv+\ell$ for linear forms $u,v$ and an affine $\ell$.

To see why the representation remains a list of products, first absorb the affine term into $p$. Every affected generator becomes $(A+p)L$ with $L$ independent of $p$; when both factors contain $p$, use $(A+p)(B+p)=(A+p)(A+B+1)$ in the Boolean ring. For degree preservation the nonconstant $L$ has linear part in $\operatorname{span}\{u,v\}$. On the slice $L=1$, $uv$ has an affine representative $f_L$:

| $L$ | $f_L$ |
|---|---|
| $u$ | $v$ |
| $v$ | $u$ |
| $u+1$ or $v+1$ | $0$ |
| $u+v$ | $0$ |
| $u+v+1$ | $u$ |

In every case $Luv=Lf_L$ by evaluating the two bits. Thus after substitution $(A+p)L$ is exactly $(A+f_L)L$. A zero factor is trivial; a nonzero constant factor would already yield an affine generator. The unaffected products remain unchanged. No generator multiplication or growth in the generator count is required.

**Theorem 9.7 (Complete directional search within the degree-preserving pivot class).** At a hull-closed state all degree-preserving polar pivots can be tested for existence in polynomial work, without enumerating the $2^n$ directions.

*Proof.* By Theorem 9.6, $C_d$ is a line or plane spanned by the at most $3m$ vectors $A_j,B_j,A_j+B_j$. Enumerate the candidate lines and two-dimensional spaces generated by pairs of these vectors, at most $3m+(3m)^2$. For each candidate $C$, compute by linear algebra

$$D_C=\{d\in C^\perp:B_{q_j}(\cdot,d)\in C\ \forall j\},\qquad P_C=\{q\in Q:B_q\wedge c=0\ \forall c\in C\}.$$

Membership conditions in both spaces are linear in their respective unknowns. On $D_C$ and $P_C$, let $L_d(q)=q(d)+q(0)$. For a line $C=\langle c\rangle$, write $B_q(\cdot,d)=A_d(q)c$; for a plane set $A_d=0$ since $B_q$ lies in its exterior square and $d\in C^\perp$. Both $A_d,L_d$ are linear in $d$: the polar form vanishes on $C^\perp\times C^\perp$, so the quadratic cross term in $L_{d+d'}$ vanishes. They are also linear in $q$.

The derivative condition $\Delta_d q=1$ is exactly $A_d(q)=0,L_d(q)=1$. Such a $q$ exists if and only if $L_d\ne0$ and $L_d\ne A_d$ as linear functionals on $P_C$. If a direction satisfying both conditions exists, some basis vector of $D_C$ has $L\ne0$ and some basis vector has $L\ne A$. If neither alone satisfies both, their sum does. This follows by adding the two corresponding linear functionals over $\mathbb F_2$. Hence checking individual basis vectors and their pairwise sums suffices; after finding $d$, solve for $q$ by a linear system. Every returned pivot satisfies the derivative and cubic conditions, and every genuine pivot is included by considering its actual space $C_d$. ∎

For explicit complexity, take $L=n+m+2$ and dense binary arrays. For a candidate $C$, the system for $D_C$ has $n$ unknowns and at most $O(mn)$ equations (project each polar image to the quotient by $C$). The system for $P_C$ has at most $m$ unknowns and $O(n^3)$ equations (two wedge constraints for each triple). Building their coefficient arrays costs $O(mn^3+m^2n^2)$ field operations; dense elimination of $R$ equations in $S$ unknowns takes $O(RS\min(R,S)+RS)$ operations. Thus both systems, their bases, and the tables of $A_d,L_d$ on basis pairs cost at most $O(L^5)$ field operations per candidate. Testing the $O(n^2)$ possible basis sums uses $O(n^2m)$ additional operations. There are $O(m^2)$ candidates. The total pivot search costs $O(L^7)$ elementary field operations and $O(L^4)$ coefficient bits of working storage, using one candidate at a time. These are conservative explicit exponents, not optimised implementation claims.

### 9.4. The recursive contraction cycle and its invariants

Run affine and phase closure, eliminate its affine equations, search all degree-preserving pivots by Theorem 9.7, contract one if found, then return to closure. Every productive round reduces the parameter dimension by at least one, so there are at most $n$ such rounds and one final unsuccessful search. The number of product generators is nonincreasing by Theorem 9.6. For dense representation, closing the phase coefficient matrix has $O(n^2)$ rows and at most $m$ columns, costs $O(L^4)$ per linear solve, and requires at most $n$ productive affine closures. A conservative bound $O(L^5)$ therefore pays one complete affine closure. The total recursive reduction is

$$T_{\rm red}=O(L^8),\qquad S_{\rm red}=O(L^4)$$

in elementary indexed binary field/bit operations (the addressing convention and its conversion are given in §12). The reduction ends at a solved or rejected state, or an equisatisfiable product-generated residual where this pivot class has no further application. All removed coordinates can be reconstructed by applying the recorded inverse maps in reverse order. Each inverse quadratic $s=uv+\ell$ is evaluable using $O(n)$ binary operations in its coordinates; retaining a full affine coordinate-change record, a safe lifting estimate is $O(nL^2)$ elementary operations for all at most $n$ records. The exponential enumeration of the original $n$ coordinates is not required for this lifting.

Closure must be repeated: consider $q_1=p(1+u)$, $q_2=(p+v)u$, $q_3=(p+u+1)v$. Their quadratic parts are independent, so no nonzero affine member of their span exists. But $q_1+q_2=p+uv$. Substituting $p=uv$ leaves $q'_1=q'_2=0,q'_3=v$. The new equation $v=0$ becomes accessible only after the nonlinear contraction. This gives a concrete algebraic bridge between nonlinear elimination and affine inference.

The maximum polar half-rank need not fall with each contraction. For a pivot $p=uv$ and $q=b+p(\alpha+\beta u+\gamma v)$, put $\eta=\alpha+\beta+\gamma$. The contracted form has polar matrix obtained by restricting $B_{q+\eta q_*}$ to the retained coordinates. Hence the maximum polar rank cannot increase. The difference between the embedded contracted polar matrix and the original lies in $\bigwedge^2\langle p,u,v\rangle$ and has rank at most two. If $k_{\rm pol}$ is the maximum half-rank over $Q$, then

$$k_{\rm pol}-1\le k'_{\rm pol}\le k_{\rm pol}.$$

For example $q_1=p(1+u),q_2=(p+v)u,q_3=uw,q_4=vt$ reduce to $uw,vt$. There are nine solutions on each side, the dimension falls from five to four and the phase-span dimension from four to two, but maximum polar rank stays four. This is a productive, exact contraction without a rank decrease. No equality between maximum polar rank and a matroid packing parameter is needed for the cycle bound.

### 9.5. Fixed-space witness reconstruction and packing

Let the reduced problem be $Lz\in\prod_j A_j$, with $L:\mathbb F_2^d\to\mathbb F_2^k$ of rank $\rho$, $k=2m$ for genuine two-port defects. Absorb affine offsets into the allowed sets $A_j$. Define $D=k-\rho$. For subsets $B_j\subseteq A_j$, let $g_j=1_{B_j}$ and $Z(B)$ count the $z$ whose ports belong to the chosen subsets. Walsh orthogonality gives

$$2^k Z(B)=2^d\sum_{\lambda\in\ker L^\top}\prod_j\widehat g_j(\lambda_j).$$

This is the Fourier identity of §6.1 for arbitrary local port weights.

**Theorem 9.8 (Fixed-dual-space pinning).** One witness or an exact UNSAT answer can be obtained with time $O^*(2^D)$ and polynomial working space, keeping the matrix $L$ and the kernel dimension $D$ fixed throughout extraction.

*Proof.* Evaluate the unrestricted sum. If zero, reject. Otherwise visit each port in turn. Pin that port to each of its allowed symbols in a fixed order, keeping the first positive count. The children partition the parent count, so one is positive. Pinning changes only $g_j$, not the kernel. A singleton has Walsh transform $(-1)^{\lambda_j\cdot a}$. At a port with at most three allowed symbols it suffices to test the first two, since if both counts vanish the last symbol has positive count. Thus at most $1+2m$ streamed sums fix a complete port word $u$ for genuine two-bit defects (at most $1+3m$ for arbitrary two-bit ports). Solving $Lz=u$ recovers a witness. For genuine ports with at most three allowed symbols each summand is an integer of magnitude at most $3^m$. At any prefix the signed accumulator has magnitude at most $2^D3^m$, so $D+\lceil m\log_2 3\rceil+2$ bits suffice before final scaling. For general two-bit ports with four allowed symbols use the bound $2^D4^m$ instead. Positivity can be tested before scaling. ∎

Equivalently, for a syndrome presentation in dimension $D$ with finite local sets $S_j$ and nonnegative weights $w_j(s)$ counting the allowed preimages, the exact number of allowed port tuples summing to $t$ is

$$C(t)=2^{-D}\sum_{\lambda\in\mathbb F_2^D}(-1)^{\lambda\cdot t}\prod_j\left(\sum_{s\in S_j}w_j(s)(-1)^{\lambda\cdot s}\right).$$

The character sum vanishes unless the total syndrome is $t$; this proves the formula directly. With weights obtained from two-bit ports there are at most four preimages per block in total. For mere existence one may instead assign unit weight to each distinct local syndrome, then choose any preimage in the final lift. Pinning an original allowed symbol, or restricting a local table to a singleton syndrome with its multiplicity, changes only the corresponding Fourier factor; no change of the ambient dual basis is required. The positive-count children partition the current count. This is the precise reason that repeated restrictions in this reconstruction do not increase the exponential dimension. A bitmap recurrence $R_0=\{0\}$, $R_j=R_{j-1}+S_j$ is a second exact method, with backtracking from $t\in R_m$; storing every layer costs $m2^D$ bits of reachability and $O(m(D+1)2^D)$ elementary indexed work. It is a time-oriented alternative, not a polynomial-space claim. The Fourier route proves polynomial space at the same $O^*(2^D)$ order.

**Corollary 9.8a (Explicit streaming cost in syndrome coordinates).** Suppose $m$ explicit local sets each have at most three choices in $\mathbb F_2^D$. The exact count of syndrome tuples at target $t$ is obtained in $O((m+1)(m+D+1)2^D)$ indexed elementary bit operations. A witness, or an exact infeasibility answer, costs

$$O\bigl((m+1)^2(m+D+1)2^D\bigr)$$

with polynomial storage. The matrix construction and final preimage solve of Proposition 10.0 are separate. The same bound holds for nonnegative integral local multiplicities summing to at most three per block.

*Proof.* For each Fourier index, at most $3m$ scalar products of $D$ bits and $m$ multiplications by integers of magnitude at most three compute its summand. The product has $O(m+1)$ bits, so shift-and-add multiplication costs $O(m+1)$ per factor. Adding to the signed accumulator of $O(m+D+1)$ bits gives the stated cost per index, including index generation. The original sets occupy $O((m+1)(D+1))$ bits, and the product and accumulator require only $O(m+D+1)$ additional bits. Test at most two of the three children per port; the third inherits positive count when the first two vanish. Including the initial count gives at most $2m+1$ evaluations. With unit weights the final tuple has count one; with multiplicities the final count remains positive and a local preimage can be chosen from each original table. ∎

For the phase route, fix the original basis of $h$ quadratic products. Pin one effective coordinate at a time and sum the same $2^h$ quadratic characters on each restricted affine slice. The division by $2^h$ remains correct even if restricted functions become dependent. A positive parent again has a positive child, and at most $1+2\rho$ counts yield the witness. Thus witness extraction at the original phase exponent costs $O^*(2^h)$ without recomputing larger phase spaces. The Fibonacci procedure already constructs a witness at an accepting affine leaf.

For a fourth evaluator greedily select pairs of factor forms whose union of linear parts is independent. Let $\nu_0$ be the number of selected pairs in a maximal such collection. For every other pair, a nonzero combination of its two linear forms belongs to the selected span; otherwise both forms could be added independently. Enumerate the three allowed two-bit values of each selected pair. In each resulting affine slice every remaining pair has dependent restricted linear parts and its product is affine (or constant). A single linear system decides the slice and returns its witness if feasible. There are at most $3^{\nu_0}$ slices, each processed by linear algebra; depth-first generation requires only polynomial space. This uses a greedy maximal packing, not an optimal one.

**Corollary 9.9 (Decision exponent for one constructive witness).** On a fixed reduced product representation, one exact witness or UNSAT decision is obtainable in

$$O^*\left(\min\{\varphi^\rho,2^{2m-\rho},2^h,3^{\nu_0}\}\right)$$

with polynomial working space. The four evaluators may be run in round-robin fashion, accepting only a verified witness or an exact rejection. The time to the first result increases by a constant scheduling factor. The parameters refer to the same fixed input to the four evaluators. Following the reduction cycle, a single invocation at the residual and one backward lift suffice; repeated exact branch decisions and blind-commitment restarts are optional, not part of this theorem.

**Proposition 9.10 (Low-polar-rank phase spaces).** Suppose every polar form in a binary quadratic phase space has rank at most two. The system can be decided and a witness constructed by at most eight affine solves. The relevant condition is recognisable from an explicit basis of polar forms in polynomial work.

*Proof.* Discard zero polar forms for the geometric test (their corresponding functions are affine). A rank-two alternating form is decomposable, with a two-dimensional support plane in the dual coordinate space. Two such planes must meet nontrivially: if disjoint, the sum of their forms has rank four. A family of pairwise meeting planes either shares one line or is contained in a three-dimensional space. Indeed, take distinct planes $P_1,P_2$ with common line $\langle u\rangle$ and let $W=P_1+P_2$. A plane not containing $u$ meets $P_1,P_2$ in different lines, hence lies in $W$. Every further plane containing $u$ but not lying in $W$ would intersect $W$ only in $\langle u\rangle$ and therefore miss that third plane, a contradiction. If all planes coincide the common-line case applies as well. If the basis planes share $u$, every quadratic phase is of the form $u v_q$ plus an affine function, so fixing the value of $u$ makes the whole phase space affine. In the three-dimensional case, fixing a basis of $W$ makes every phase affine. Test the two or eight assignments and solve the resulting linear systems. A phase with zero polar part is already affine and causes no additional branch. The support planes of the basis forms and their common intersection or sum are computed by elimination. If the basis passes either test, its entire span has rank at most two; if a basis member has larger rank or two support planes are disjoint, the rank-two hypothesis is false. This proves recognition as well as construction. ∎

Computing bases and images, the pairwise rank tests and all eight solves can be bounded conservatively by $O((m+n+1)^5)$ elementary binary operations on explicit quadratic coefficients, with polynomial coefficient storage. No logarithmic bound on the number of phase basis elements is needed in this class.

### 9.6. Constructive bounded-rank linearisation beyond individual product generators

The low-rank terminal case of Proposition 9.10 extends to arbitrary explicitly presented binary quadratic phase spaces. The following theorem reconstructs the bounded-rank argument using extension fields. The theorem does not require that a quadratic in the phase space itself be a product of two affine forms. This distinction matters after a general representation change.

**Theorem 9.11 (Common isotropic subspace for bounded binary rank).** Let $V$ be a subspace of symmetric $d\times d$ matrices over $\mathbb F_2$, explicitly given by $h$ spanning matrices. Suppose that $\operatorname{rank}C\le 2\kappa$ for every $C\in V$. Choose an integer $s\ge1$ with $2^s>2\kappa s+2$. Then a subspace $W\le\mathbb F_2^d$ of codimension at most $\min(d,2\kappa s^2)$ can be constructed such that

$$x^\top C y=0\quad(x,y\in W,\ C\in V).$$

For fixed $\kappa$, the construction is polynomial in the explicitly supplied matrix data. More generally one may use the explicit field size $2^s$ in the bounds below; one need not enumerate the $2^h$ binary linear combinations.

*Proof.* Write $K=\mathbb F_{2^s}$ with a fixed binary basis $\beta_1,\ldots,\beta_s$. Every $K$-linear combination of the given matrices can be written as $\sum_{a=1}^s\beta_a C_a$, where $C_a\in V$. Field extension preserves rank, as rank is determined by nonzero minors. Subadditivity therefore bounds its rank by $2\kappa s$. Start at $B=0$ in this extended matrix space. For each of the $h$ spanning matrices $C_i$, test the $2^s$ possibilities $B+tC_i$, $t\in K$. Replace $B$ by a candidate whenever its rank is strictly greater. Restart the scan after replacement. There are at most $\min(d,2\kappa s)$ replacements; a final scan verifies that

$$\operatorname{rank}(B+tC_i)\le r:=\operatorname{rank}B\quad(t\in K,\ 1\le i\le h).$$

No claim that this rank is globally maximal is needed. The following local pencil argument is sufficient. Choose invertible left and right changes of coordinates $P,Q$ with $PBQ=\operatorname{diag}(I_r,0)$ and write $PC_iQ$ in the resulting block coordinates. If an entry $c$ of its bottom-right block is nonzero, border the $I_r$ block with the corresponding row and column. The determinant of the resulting $(r+1)$-minor of $P(B+tC_i)Q$ is a polynomial $p(t)$ of degree at most $r+1$. Its coefficient of $t$ is $c$: any term that uses another off-diagonal entry as well as an entry of the new row has degree at least two. Thus $p$ is not the zero polynomial. A nonzero univariate polynomial of degree at most $r+1$ has at most $r+1$ roots, whereas $|K|>r+2$. Some scalar therefore produces a nonzero $(r+1)$-minor, contradicting the terminal scan. The bottom-right block vanishes. Equivalently, $x^\top C_i y=0$ for every $x\in\ker B^\top$ and $y\in\ker B$ over $K$. Since the original matrices and $B$ are symmetric, the two kernels coincide. By linearity this statement holds for every $C\in V$.

Take $W=\ker B\cap\mathbb F_2^d$. Regard $x\mapsto Bx$ as a binary linear map from $\mathbb F_2^d$ to the underlying binary space of $\operatorname{im}_K B$. The latter has binary dimension $sr\le2\kappa s^2$. Rank-nullity gives the claimed codimension bound. The equations defining $W$ are obtained by expanding the entries of $B$ in the fixed field basis and eliminating over $\mathbb F_2$. The preceding kernel argument proves their common isotropy. ∎

*Explicit construction and resource bounds.* The field can be represented by binary polynomials of degree less than $s$ modulo a monic irreducible polynomial of degree $s$. For an elementary construction, enumerate monic degree-$s$ polynomials and test divisibility by each monic polynomial of degree $1$ through $\lfloor s/2\rfloor$. A reducible polynomial has such a divisor. The existence of finite fields guarantees termination. This uses $O(2^{3s/2}(s+1)^2)$ bit operations by elementary polynomial division. Field additions, multiplications and inversions (the polynomial Euclidean algorithm) take at most $O((s+1)^3)$ elementary bit operations each. Dense elimination uses $O((d+1)^3)$ field operations per rank test. Thus a conservative explicit construction bound, including the final binary kernel, is

$$O\left(2^{3s/2}(s+1)^2+(h+1)2^s(d+1)^4(s+1)^3+(s+1)^2(d+1)^3\right).$$

The required storage is polynomial in $h,d,s$; the scalars are streamed, not stored as a field-size table. This method can also be executed without a known maximum rank: choose $s=\lceil\log_2(d+3)\rceil+1$, so $2^s>d+2$, and use the actual terminal rank $r$ in the codimension estimate. Alternatively the smaller parameter-dependent field can be used under the stated rank promise. With $s=\lceil2\log_2(2\kappa+2)\rceil+2$, the inequality $2^s>2\kappa s+2$ holds, and $s=O(\log(\kappa+2))$. For this choice the construction cost is polynomial also when $\kappa\le d/2$ grows, but the subsequent enumeration is not necessarily polynomial.

**Corollary 9.11a (Exact reconstruction for general bounded-rank quadratic systems).** Suppose $q_1,\ldots,q_m$ are Boolean quadratic functions on an affine space of dimension $d$, and all their polar combinations have rank at most $2\kappa$. Then the equations $q_j=0$ can be decided, counted and lifted in

$$O\left(T_W+2^a(m+d+1)^4\right),\qquad a=\operatorname{codim}W\le\min(d,2\kappa s^2),$$

indexed elementary bit operations, with polynomial storage. Here $T_W$ is the explicit construction bound of Theorem 9.11. With the parameter-dependent field this is $2^{O(\kappa\log^2(\kappa+2))}\operatorname{poly}(m+d+1)$.

*Proof.* Choose a basis of the annihilator of $W$ and enumerate its $2^a$ possible right-hand sides. For a coset $x_0+W$, the polar form of every restricted $q_j$ vanishes because the bilinear part vanishes on $W\times W$. A Boolean function of degree at most two with zero polar form is affine. Its constant and linear coefficients are obtained by evaluating it at $x_0$ and at $x_0+w_i$ for a basis $w_i$ of $W$. Each evaluation of a dense quadratic uses $O((d+1)^2)$ operations, and there are at most $(m+1)(d+1)$ such evaluations. One Gaussian solve decides the resulting affine system; a particular solution lifts by the stored coset parametrisation. A consistent affine system of nullity $b$ contributes exactly $2^b$ points to the count. The cosets are disjoint, and the total count has at most $d+1$ bits. Streaming the cosets yields the claimed time and space. ∎

This reconstructs the general bounded-rank theorem without presuming that a maximum-rank element over the binary field can be found cheaply. The hypothesis on the maximum rank is a sufficient parameter promise, not a mandatory property of an efficient witness construction.

### 9.7. The sharper product-generated rank filtration and packing contraction law

For the product-generated representation used by the main algorithm there is a stronger bound, because the two-dimensional factor planes are given explicitly. Write $q_j=f_jg_j$ with affine $f_j,g_j$, and let $P_j=\langle\operatorname{lin}f_j,\operatorname{lin}g_j\rangle$. Remove or linearise products with dependent linear factors. Define $\kappa=\frac12\max_{q\in Q}\operatorname{rank}B_q$, where $Q$ is the phase span. Let $\nu_0$ and $\nu^*$ denote the size of any inclusion-maximal packing and a maximum packing, respectively; a packing is a set of factor planes whose direct sum has dimension twice their number.

**Proposition 9.12 (Packing, polar rank and exact rank-progress limits).** For every such explicit product system,

$$\nu_0\le\nu^*\le\kappa\le2\nu_0,\qquad \nu^*\le2\nu_0.$$

A common isotropic subspace of codimension at most $2\nu_0$ is obtained from the span of the maximal packing. The product system is decided and reconstructed in $O^*(3^{\nu_0})$, in particular $O^*(3^\kappa)$, with polynomial storage, without computing $\kappa$ or $\nu^*$. Under restriction to an affine hyperplane with nonzero normal $\lambda$, the maximum packing satisfies

$$\nu^*-1\le\nu^{*\prime}\le\nu^*.$$

Moreover, $\nu^{*\prime}<\nu^*$ holds exactly when $\lambda$ lies in every maximum-packing span.

*Proof.* For any packing of size $b$, its $2b$ factor directions are independent, and the sum of its products has polar form with $b$ nonsingular alternating two-by-two blocks on independent coordinates. It has rank $2b$. Hence $b\le\kappa$. For a maximal packing let $D$ be its span, of dimension $2\nu_0$. Every unselected two-plane intersects $D$ nontrivially, as otherwise it could be added. In the quotient by $D$ all pairs are dependent, so on its annihilator $D^\perp$ all polar generators vanish. In a basis extending a basis of $D^\perp$, every polar matrix has a zero block on the last $d-2\nu_0$ coordinates. Its rank is at most $4\nu_0$, since it is the sum of a matrix supported on the first $2\nu_0$ rows and a matrix supported on the first $2\nu_0$ columns. This yields $\kappa\le2\nu_0$ and the isotropic statement. For the direct packing bound, choose one nonzero vector in the intersection of each plane of a maximum packing with $D$. These vectors are independent, giving $\nu^*\le\dim D$. The packing evaluator of §9.5 uses the three admissible settings per selected pair. Once the packed forms are fixed, every remaining quadratic is affine, so every retained setting is decided by one linear system.

For the contraction law, restriction acts on the linear forms by quotienting by the line $\langle\lambda\rangle$. A collection independent after quotienting was independent beforehand, proving monotonicity of the maximum. If a maximum packing span does not contain $\lambda$, that packing remains independent after quotienting. If it contains $\lambda$, express $\lambda$ uniquely in the direct sum of its planes. Delete one plane with nonzero component in that expression. The remaining span cannot contain $\lambda$; hence its packing of size $\nu^*-1$ survives. Finally, a packing of the old maximum size in the quotient would lift to a maximum packing whose span misses $\lambda$. This proves both the drop criterion and the claimed inequalities. ∎

The proof uses the maximum only to state its invariant; the executable endgame uses a greedy maximal packing. It makes no unproved assertion about monotonicity of the greedy packing under changes of representation. Also, it does not identify the maximum packing with the maximum polar half-rank: the displayed inequalities suffice without such an identification. The stronger equality and the fixed-order greedy contraction law are established separately in §9.8 below, by self-contained proofs.

**Example (a rank plateau that cannot be removed by a single hyperplane).** Take the three planes $\langle a,b\rangle$, $\langle b,c\rangle$, $\langle a,c\rangle$ in a three-dimensional dual space. Their maximum packing has size one, and their intersection is zero. No single hyperplane normal belongs to all three planes; thus no single hyperplane restriction lowers the maximum packing. The system $ab=bc=ac=0$ nevertheless has the explicit witness $(0,0,0)$. More generally a rank plateau is not a semantic or computational obstruction to using a different contraction. In §9.3 the substitution $p=uv$ eliminates a coordinate and a phase generator even when the maximum polar half-rank is unchanged. The polynomial reduction accounting of §12 therefore charges productive dimension reductions rather than requiring a decrease of every structural parameter at each step.

The same obstruction occurs at arbitrarily large maximum packing, not just in the low-rank terminal case. Take $b$ independent copies of the three-plane example on disjoint three-dimensional coordinate spaces. Each copy contributes at most one plane to a packing and independently permits any of its three planes. Hence $\nu^*=b$. The intersection of all maximum-packing spans is the direct sum of the intersections in the individual copies, and is zero. By Proposition 9.12 no single nonzero hyperplane normal reduces $\nu^*$ on this family. Its maximum polar half-rank is also $b$: a nonzero alternating form in three dimensions has rank at most two, and a rank-two form can be selected in every independent summand. Nevertheless all products are solved by the zero assignment; even an exact constructive solver may use independent-block decomposition and only constant-size affine systems per copy. This supplies an infinite-family counterexample to the necessity of a single maximum-packing-decreasing restriction at high rank. It does not exclude multi-coordinate or representation-changing reductions.

The original rank-filtration approach is now fully specified at the level of its terminal solver, its constructive linearisation and its actual one-step rank law. Reaching a low-rank endgame on every input is one sufficient strategy; the exact shared-direction, matching and direct-section constructions give other endgames and do not require this rank promise.

### 9.8. Exact equality of polar half-rank and linear matroid parity

The inequalities of Proposition 9.12 can be sharpened to equality of the two maximum parameters in the product-generated setting. In particular, the rank law for nonlinear contraction does not require an additional hypothesis about a generic field or an unverified transfer from an infinite field. The following self-contained proof uses only the alternating matrices of the given products.

**Theorem 9.13 (Exact binary packing–polar identity).** Let $a_j,b_j\in\mathbb F_2^d$ be the linear coefficient vectors of the two factors of product $j$, let $B_j=a_jb_j^\top+b_ja_j^\top$, and define $B(\lambda)=\sum_j\lambda_j B_j$. Then

$$\frac12\max_{\lambda\in\mathbb F_2^m}\operatorname{rank} B(\lambda)=\nu^*.$$

Here $\nu^*$ is the maximum size of a family of pairs $(a_j,b_j)$ whose combined list of vectors is linearly independent. Zero or dependent pairs cause no problem; they contribute zero to the polar space. Affine constants in the original factors do not affect either side.

*Proof.* An independent family of $b$ pairs gives rank $2b$ by summing its $B_j$: in coordinates extending those $2b$ independent vectors, the matrix is congruent to a direct sum of $b$ nonsingular alternating two-by-two blocks and a zero block. Hence the left side is at least $\nu^*$.

For the converse, put $A=[a_1,b_1,\ldots,a_m,b_m]$. For any row set $I$ of size $2r$, define the Pfaffian in characteristic two as the sum over partitions of $I$ into unordered pairs of the product of the corresponding alternating-matrix entries. The following polynomial identity holds over $\mathbb F_2$:

$$\operatorname{Pf}(B(\lambda)_{I,I})=\sum_{J\subseteq[m],\ |J|=r}\det A_{I,\{2j-1,2j:j\in J\}}\prod_{j\in J}\lambda_j.\tag{9.13}$$

To prove it, expand each paired entry as a sum of the two oriented products $a_j(u)b_j(v)$ and $b_j(u)a_j(v)$, with coefficient $\lambda_j$. Group terms by the assignment of rows to the two vector labels of each chosen index $j$. If a given index occurs in $r_j$ edges of the pairing, there are $r_j!$ bijections between the rows assigned to its first and second vector labels, all giving the same product. When $r_j\ge2$ that factorial is zero in the field. Thus only choices with all $r_j=1$ survive. For a fixed set of $r$ distinct indices, the remaining row-label assignments are precisely the permutations contributing to the indicated determinant; determinant signs equal one in characteristic two. This proves (9.13), without specialising a generic matrix rank or dividing by a factorial.

For an alternating matrix over this field, $\det B_{I,I}=\operatorname{Pf}(B_{I,I})^2$. Indeed, expand the determinant by permutations. Diagonal terms vanish. Permutations with a cycle of length greater than two cancel in pairs by reversing a canonically chosen such cycle; symmetry preserves its product. The surviving permutations consist entirely of transpositions, yielding the squares of the pairing products. An alternating matrix of rank $2r$ has a nonsingular principal submatrix of order $2r$: choose a nonzero off-diagonal entry as a nonsingular two-by-two principal pivot, take its alternating Schur complement, and induct. The principal minor on the pivot indices together with the indices found in the Schur complement has determinant equal to the product of their nonsingular determinants. This also proves evenness of the rank.

Now suppose some binary coefficient vector $\lambda$ yields rank $2r$. On a nonsingular principal submatrix of that order its Pfaffian is nonzero. Equation (9.13) then has a nonzero summand. Its determinant witnesses $2r$ independent original vectors belonging to $r$ complete pairs. Thus $r\le\nu^*$. Combining the two inequalities proves the equality. ∎

This is an exact finite-field statement of the familiar algebraic matroid-parity rank relation for the matrices used here. The proof is supplied in the text, not delegated to an external generic-rank result. It does not assert that enumerating the $2^m$ phase coefficients is an efficient way to find the maximum. Proposition 9.12 already provides an executable terminal solver without computing the maximum.

**Corollary 9.13a (Unconditional maximum-packing law for product-preserving AND contraction).** Under the degree-preserving AND substitution of §9.3, where the residual is again represented by products, the maximum packing satisfies

$$\nu^*-1\le\nu^{*\prime}\le\nu^*.$$

*Proof.* After the affine coordinate change write the pivot $q_*=p+uv$, and each phase polynomial $q=b+p(\alpha+\beta u+\gamma v)$ in free coordinates, with $b$ independent of $p$. Degree preservation gives this form for the affected generators and hence their span. Its substituted phase is $q'=b+\eta uv$ with $\eta=\alpha+\beta+\gamma$, by the Boolean identities $u^2=u$, $v^2=v$. Comparing the two polar matrices after adjoining a zero row and column for the eliminated coordinate gives

$$B_q-B_{q'}=p\wedge(\beta u+\gamma v)+\eta u\wedge v,$$

where the wedge denotes the corresponding alternating coefficient form. This difference is supported on at most three independent forms and has rank at most two. Therefore the maximum polar half-rank cannot fall by more than one. Conversely $B_{q'}$ is the restriction to $p=0$ of $B_{q+\eta q_*}$, and $q+\eta q_*$ belongs to the original phase span. Restriction cannot increase matrix rank, so the maximum polar half-rank cannot increase. Apply Theorem 9.13 to both product presentations. ∎

In particular, for a graph product system $q_{uv}=z_uz_v$, the pairs are precisely the distinct coordinate vectors at the endpoints of edges. Independent pairs are exactly vertex-disjoint edges, so $\nu^*$ is its maximum matching size. If there is a perfect matching, $\nu^*=v/2$ and the maximum polar rank is $v$. This follows directly, without a separate generic-rank assumption.

**Theorem 9.14 (Fixed-order greedy packing under quotient).** Process the same ordered list of pairs before and after quotienting their vector space by a nonzero line $\langle\lambda\rangle$. In each pass accept a pair exactly when adjoining its two vectors increases the current span dimension by two. Let the respective final greedy sizes be $g$ and $g'$. Then

$$g'\in\{g-1,g\}.$$

*Proof.* Let $W$ be the image in the quotient of the span of pairs accepted in the original pass, and $W'$ the span accepted in the quotient pass. Until the original span contains $\lambda$, the two spans agree: a rejected pair is still dependent modulo that span, and an accepted pair remains independent unless its addition first makes the original span contain $\lambda$. At this first exceptional step the original pass accepts, the quotient pass rejects, and $W'$ has codimension one in $W$. From then on the original span contains $\lambda$, so acceptance in the original pass is equivalent to a dimension increment of two in its projected span $W$. Maintain the invariant that $W,W'$ are nested with dimension difference one. If both accept or both reject, it is preserved. If the larger accepts, the smaller must accept as well. If the smaller accepts while the larger rejects, the new pair has independent image modulo the smaller and its span intersects the larger in one new dimension modulo the smaller. Consequently the enlarged smaller span contains the former larger span and has dimension one greater. This proves the invariant, possibly with its orientation reversed. At the end $\dim W=2g-1$ and $\dim W'=2g'$, giving the claimed alternatives. If the exceptional step never occurs, both passes accept exactly the same pairs. ∎

This proves monotonicity and the unit-drop bound for the fixed order, not for arbitrary reorderings or changes of the factor presentation. The historical formal-verification record reports a Lean proof of this fixed-order contraction law. The proof above does not rely on the reported compilation.

**Corollary 9.14a (Constructive two-coordinate descent).** If $P_j$ is a plane accepted in a fixed-order greedy pass, quotient by the whole plane $P_j$ reduces the greedy size by exactly one. If $P_j$ belongs to a maximum packing, this quotient reduces the maximum size by exactly one.

*Proof.* Before the selected plane's position in the greedy pass, every accepted plane is independent of it together with the other earlier accepted planes. Earlier rejections remain dependent after quotienting. The two passes therefore coincide up to that position; the selected plane becomes zero. After that position the quotient of the original running span equals the quotient pass's running span, and contains the image of the selected plane. Every later test has the same result. For a maximum packing of size $b$, its other $b-1$ planes remain independent modulo $P_j$. Conversely any independent family in that quotient can be extended in the original space by $P_j$, so its size is at most $b-1$. ∎

Finding a plane of the greedy packing is polynomial by Gaussian elimination on the explicit linear factors. Fixing both affine factor values to any of $00,01,10$ gives a branch with the stated linear quotient, regardless of which branch is satisfiable. The three branches exhaust exactly the solutions of the original defect. This provides a complete recursive OR construction whose greedy packing decreases by exactly one at each branch, before subsequent simplifications. With no pruning, the tree has at most $3^g$ leaves. Every branch with $g=0$ contains only affine defects and can be evaluated by Gaussian elimination. This is a deterministic implementation of the packing bound, not a proof that one branch can always be selected without performing the other evaluations. It removes the need for a maximum-matroid-parity computation in this particular branching construction.

**Proposition 9.15 (Exact core computation relative to an optimum oracle).** Define $K$ to be the intersection of the spans of all maximum packings. Given a procedure returning a maximum packing of the supplied pair system and its quotients, $K$ can be computed using at most $1+(2\nu^*+1)^2$ such calls plus polynomial binary linear algebra. A normal $\lambda\ne0$ reduces the maximum packing by one under hyperplane restriction exactly when $\lambda\in K$.

*Proof.* The latter statement is Proposition 9.12. Start with the span of one optimum. For every nonzero basis vector $b$ of the current candidate space, test the maximum packing in the quotient by $b$. If the optimum is unchanged, its selected pairs lift to an original optimum whose span excludes $b$. Intersect the candidate with that span and restart. This strictly lowers the candidate dimension, which is at most $2\nu^*$, and never removes a vector of $K$. When all basis vectors pass, the candidate is contained in $K$, since $K$ is a subspace. The number of scans and the number of tests in each scan are bounded by $2\nu^*+1$. ∎

The core determines every possible single-normal maximum-packing decrease. A two-coordinate choice from an optimum always exists even when the core is zero. The cost of the maximum-packing oracle is charged separately; no external parity algorithm is presumed to have been independently verified here. These facts resolve the linear-algebraic direction selection and the number of rank-reducing steps. They do not determine the feasible right-hand sides. In particular, they are not a new requirement for reconstruction by a representation that does not branch on packing coordinates.

**Proposition 9.16 (Affine-leaf cover bound and its exact scope).** For the pure packing instance with $g$ independent pairs and no other restrictions, its solution relation in the $2g$ factor coordinates is $T^g$, with $T=\{00,01,10\}$. Every affine subset of $T^g$ has at most $2^g$ points. Consequently any decomposition into affine leaves covering all solutions has at least $\lceil(3/2)^g\rceil$ nonempty leaves, while one witness is given by the all-zero factor word and one Gaussian solve.

*Proof.* Project an affine subset to the first factor pair. The image is affine inside $T$, so has at most two points. Each nonempty fibre projects to an affine subset of $T^{g-1}$, with at most $2^{g-1}$ points by induction. Multiplying gives the claim. Covering the $3^g$ distinct points needs at least the displayed number of leaves. Since the packed linear forms are independent, every affine factor word is attainable before imposing the defects, and the zero factor word satisfies them all. ∎

For a general residual with additional defects the projection of its solution relation can be a strict subset of $T^g$. A large observed packing number alone does not establish this affine-cover lower bound. If that projected relation has $M$ realised words, the same fibre argument gives the valid bound $\lceil M/2^g\rceil$ for this cover format; no lower bound $M\ge3^g$ follows from independence of the *forms*. This distinction corrects the unrestricted transfer of the pure-packing bound to arbitrary measured residuals. It also supplies another precise example in which enumerating all affine leaves is unnecessary for finding one witness.


## 10. Constructive compensation between different representations

The evaluation of a relation need not recover its entire support. It is enough to preserve a compatible witness and its explicit reconstruction. We now show how algebraic absorption eliminates nontrivial interacting blocks, including cases with a large dual space and no pairwise disjointness of the original factors.

### 10.1. Exact syndrome representation and quotienting

In the notation of Theorem 9.8, take a full-row-rank binary matrix $P$ with $\ker P=\operatorname{im}L$ and split its columns by port into $P_j$. Feasibility is equivalent to choosing $u_j\in A_j$ such that $\sum_j P_j u_j=0$. More generally a target syndrome $t$ permits affine offsets. Given a feasible port word, solve $Lz=u$ and lift to the original variables.

**Proposition 10.0 (Paired-port systems with affine side constraints).** More generally, suppose $L_j$ has two rows, $A_j\subseteq\mathbb F_2^2$ is explicitly given, and the unknown $z\in\mathbb F_2^d$ must also satisfy $Mz=c$, where $M$ has $p$ rows. Set $K=[L^{\mathsf T}\ M^{\mathsf T}]^{\mathsf T}$ and take a full-row-rank matrix $P=[P_1\ \cdots\ P_m\ P_c]$ with $\ker P=\operatorname{im}K$. Let $D=2m+p-\operatorname{rank}K$. Then

$$\exists z\ (Mz=c,\ L_jz\in A_j\ \forall j)\quad\Longleftrightarrow\quad \exists s_j\in P_j A_j:\ \sum_js_j=P_cc.$$

A feasible syndrome choice lifts by choosing one preimage $u_j\in A_j$ of each $s_j$ and solving $Kz=(u,c)$. The matrix $P$ is found by taking a kernel basis of $K^{\mathsf T}$. With $Q=\max(2,d,2m+p)$, dense elimination and the preimage computations take $O(Q^3)$ indexed elementary binary operations and $O(Q^2)$ coefficient bits. This formulation includes non-injective local maps, repeated syndrome points and side equations, without treating their affine offset as an additional independent choice. Empty local sets give an immediate contradiction.

*Proof.* The equality $P(u,c)=0$ holds exactly when $(u,c)\in\operatorname{im}K$. Over the binary field this is exactly $\sum_jP_ju_j=P_cc$. Both implications and the lift follow. Every nonempty local syndrome set of at most three points, and every four-point affine plane, is a translated linear image of a subset of $\mathbb F_2^2$. Move the offsets to the target and use the kernel of the stacked syndrome map with the target column appended, pinning the appended coordinate to one. If the supplied syndrome rows are dependent, first restrict the target to the span of the columns and choose independent coordinates there; a target outside that span is infeasible. This gives an equivalent paired-port presentation. The converse is not asserted for arbitrary four-point sets: four points need not form an affine plane. ∎

**Theorem 10.1 (Absorption of a full affine syndrome coset).** Suppose the image of the choices of a block is $a+U$ for a linear subspace $U$, and that its local choices can be reconstructed for a prescribed value in that coset. Delete the block, quotient the remaining syndrome maps by $U$, and use target $t-a$ in the quotient. Feasibility is preserved and any witness lifts.

*Proof.* If the remaining selected contributions sum to $r$, the deleted block completes them exactly when $t-r\in a+U$. This is exactly the projected equation. Store the block and its map, then evaluate its section at $t-r$ during reconstruction. ∎

For a two-bit port with one forbidden value, a syndrome map of rank at most one has a full image coset: its rank-one fibres have size two, and removing one input cannot erase a fibre. For rank two, its image is a two-dimensional affine plane with exactly one missing point. Two three-of-four subsets of the same plane sum to the whole plane, since for any target in the sum of their cosets, the relevant two translated three-element sets intersect. The theorem deletes both blocks, projects by that plane and later chooses one of at most nine pairs of allowed symbols. These exact absorptions can be repeated after each quotient.

For example, take $D=2r$ independent syndrome coordinates partitioned into $r$ planes and two rank-two blocks on each plane. A full dual enumeration has $2^{2r}$ indices. Pairwise absorption eliminates the $2r$ blocks with a constant-size local choice on each plane. This separation is a constructive theorem, not a comparison of two unimplemented representation sizes.

**Lemma 10.1a (Dense subsets of a common affine coset).** Let $X\subseteq a+P$, $Y\subseteq b+P$ in a finite binary vector space, where $P$ is a linear subspace. If $|X|+|Y|>|P|$, then

$$X+Y=a+b+P.$$

For explicit finite tables a target in the sum has a constructive decomposition. In particular, two three-point subsets of the same direction plane can be replaced by one full affine block, then absorbed with no syndrome enumeration.

*Proof.* For any $t\in a+b+P$, both $X$ and $t+Y$ are subsets of $a+P$ and their cardinalities sum to more than $|P|$. They therefore meet at a point $x=t+y$. In characteristic two this gives $x+y=t$. The reverse inclusion is automatic. For explicit tables of ambient dimension $D$, direct search costs at most $O((D+1)|X||Y|)$ bit comparisons; the three-point case uses at most nine comparisons, or $O(D+1)$ work. No assumption of free membership testing on implicitly represented sets is made. ∎

**Corollary 10.1b (Exact affine/plane absorption closure).** For $m$ nonempty explicit local syndrome sets of size at most three in $\mathbb F_2^D$, repeatedly remove singleton choices, absorb full affine images and merge two three-point blocks with identical direction planes in the current quotient. Each nontrivial affine absorption lowers the current dimension by at least one; each same-plane pair removes exactly two dimensions. After at most $D$ dimension drops and $m$ deletions, the remaining $J$ blocks in the quotient of dimension $D'$ are three-point sets with pairwise distinct direction planes. In particular

$$J\le \binom{D'}{2}_2=\frac{(2^{D'}-1)(2^{D'}-2)}{6},$$

where the right-hand side is zero for $D'<2$. A deterministic implementation uses

$$O\bigl((m+1)(D+1)^2(D+1+\log(m+1))\bigr)$$

indexed elementary bit operations, polynomial storage, and a constructive reverse lift. The bound is for this explicitly computed quotient, not a claim that the final dimension is independent of every possible absorption order.

*Proof.* Theorem 10.1 and Lemma 10.1a give exactness and a reverse local choice. After each dimension drop project all remaining local values to canonical representatives modulo the accumulated subspace $W$, using its echelon basis. With at most $3m$ points, this takes $O((m+1)(D+1)^2)$ field operations. Remove all singleton images in one scan, changing the target by their offsets. A two-point image is a full affine line. A three-point image spans a plane and has a unique missing point. Represent each such direction plane by its canonical two-row echelon basis, and sort these $O(D+1)$-bit keys in $O((m+1)(D+1)\log(m+1))$ comparison-bit work. Any coincident pair merges into a full affine plane by the lemma. Its absorption has rank two in the current quotient, so reduces dimension by two. Recompute the scan after every dimension drop, and perform one final scan. This proves termination and the work bound. There are $(2^{D'}-1)(2^{D'}-2)$ ordered independent pairs in the quotient; each plane has six ordered bases. Distinct planes give the displayed inequality.

For lifting, keep the original allowed values of each removed singleton, single block or pair, and record the accumulated direction basis and target offset before each absorption. Select original representatives of each final quotient choice, maintaining their exact sum in the original ambient space. Reverse the absorption record. At a given step test the at most nine local candidate contributions against the required target modulo the previously absorbed subspace, subtracting the recorded earlier offsets. Exactness guarantees one candidate passes. Update the exact accumulated sum and proceed. Thus at most $O((m+1)(D+1)^2)$ indexed elementary work suffices for this reverse sequence with stored bases; it never enumerates the quotient or any exponentially large affine coset. The stored bases and offsets take polynomial space (at most $O((m+1)(D+1)^2)$ bits, excluding address bookkeeping). ∎

**Theorem 10.1c (Finite syndrome evaluation).** For syndrome dimension $k$, exact decision and one witness are obtained by dynamic programming over at most $2^k$ states. Starting with $D_0=\{0\}$, use

$$D_{j+1}=D_j+\{0,p_{j+1},q_{j+1}\}.$$

Record one predecessor and a local choice for each newly reached state at each level, or retain all membership layers and recover a predecessor by testing the at most three choices at each backtracking step. The target lies in $D_m$ exactly when it is attainable. Backtracking the records and solving the final affine system gives a witness. The work is $O(m(k+1)2^k)+\operatorname{poly}(N)$ with indexed state access and polynomially accessible input, and the explicit predecessor storage is $O(m(k+1)2^k)$ bits. Keeping Boolean membership layers instead costs $O((m+1)2^k+Q^2)$ bits including the polynomial-sized coefficient data, where $Q$ bounds the explicit matrix dimensions and block count.

*Proof.* Induction on $j$ proves that $D_j$ consists of exactly the sums of choices in the first $j$ blocks. Each update tests three contributions from each possible state. Predecessors reconstruct an actual sequence of choices. The affine lift is Proposition 10.0. ∎

Quotienting by an absorbed subspace of dimension $w$ reduces the exponential part of this bound to $2^{k-w}$; the cost of constructing the quotient and the individual lifts is charged separately. This route can therefore be polynomial even when the unquotiented syndrome dimension is large.

### 10.2. Generalised one-hole compensation

The preceding argument does not require the two planes to be identical. It extends to affine spaces of arbitrary finite dimension.

**Theorem 10.2 (Exact composition of one-hole affine spaces).** Work over $\mathbb F_2$. Let

$$A=(a+U)\setminus\{p\},\qquad B=(b+V)\setminus\{q\},$$

where $p\in a+U$, $q\in b+V$, and both sets are nonempty. Put $W=U\cap V$ and $w=\dim W$. Then:

1. If $w\ge2$, $A+B=a+b+U+V$.
2. If $w=1$ and $W=\{0,e\}$, then $A+B=(a+b+U+V)\setminus\{p+q+e\}$.
3. If $w=0$, the sum map from the two affine spaces is injective, so each forbidden condition must in general be retained separately.

If one input space is full and the other has one hole, a nonzero intersection suffices for a full sum coset. Two full affine spaces always have a full sum coset.

*Proof.* Fix $t\in a+b+U+V$ and obtain one decomposition $t=x_0+y_0$ by Gaussian elimination. Every decomposition is uniquely $(x_0+w',y_0+w')$ for $w'\in W$. At most one parameter is excluded by $x=p$ and at most one by $y=q$. If $\dim W\ge2$, there are at least four decompositions and at most two excluded parameters. If $\dim W=1$, the only possible failure is when the two parameters of $W$ are excluded separately. This occurs exactly when the two decompositions are $(p,q+e)$ and $(p+e,q)$, equivalently $t=p+q+e$. At $t=p+q$ the two exclusions coincide and one decomposition remains. If the intersection is trivial, each target has only one decomposition. The remaining claims follow from the same argument with zero or one forbidden parameter. ∎

**Constructive lift.** Solve once for $x_0,y_0$. For dimension at least two, try the shifts $0,e_1,e_2$ for two independent directions of $W$: at most two can be forbidden, so one succeeds. For dimension one, try the two shifts. For dimension zero the unique pair is directly checked. The preimages of original local syndrome maps are then recovered by their stored sections. There is no enumeration of the intersection, even if it has exponentially many points.

**Corollary 10.3 (Recursive one-hole closure).** A list of full or one-hole affine cosets can be repeatedly merged at any positive-dimensional intersection. Every merged block is again full or has one hole, with an explicit reverse map. Full blocks may instead be removed by quotienting as in Theorem 10.1. After each quotient a one-hole image is full when the projection has a nonzero kernel on its direction space; otherwise the one hole remains. This follows because every projected fibre has cardinality at least two in the former case, so one deleted point cannot empty it.

A list of $m$ such blocks in an ambient syndrome space of dimension $D$ needs at most $m-1$ binary merges. Dense rank tests for one pair take $O((D+1)^3)$ elementary field operations; computing the sum basis and the updated hole is also within that bound. Scanning every pair anew after each successful merge costs at most $O(m^3(D+1)^3)$ field operations, with $O(m(D+1)^2)$ coefficient bits for stored merge records. Reverse reconstruction makes at most $m-1$ linear solves and at most three candidate checks per internal node, costing $O(m(D+1)^3)$ field operations. These bounds pay for discovery of the merge itself, not only for a supplied merging order.

A full sum coset can now represent and construct exponentially many attainable syndrome values. This is a closure theorem for the family of full and one-hole affine cosets along nonzero intersections, not a claim that every residual has such an intersection.

### 10.3. Shared-direction compensation for arbitrary numbers of planes

**Theorem 10.4 (Common-direction constructive compensation).** Let $m\ge1$, let $e\ne0$, and let $A_j=a_j+\{0,e,v_j\}$ with $e,v_j$ independent for each $j$. No independence between the different $v_j$ is required. Put

$$a=\sum_j a_j,\qquad M=[v_1\ \cdots\ v_m\ e],\qquad r=\operatorname{rank}M.$$

Then their exact Minkowski sum is

$$\sum_j A_j=\begin{cases}
a+\operatorname{im}M,&r<m+1,\\
(a+\operatorname{im}M)\setminus\{a+\sum_jv_j+e\},&r=m+1.
\end{cases}$$

In both cases feasibility at a prescribed target and one witness are found by Gaussian elimination and linear reconstruction work, with no enumeration of the syndrome space.

*Proof.* Solve $Mb=t-a$ with $b=(b_1,\ldots,b_m,c)$. Given a coefficient vector other than $(1,\ldots,1,1)$, choose $v_j$ wherever $b_j=1$ and zero otherwise. If $c=1$, at least one $b_j=0$; replace its zero by $e$. This realises the target. Conversely every choice has such a coefficient vector: mark the selected $v_j$ and let $c$ be the parity of the selected $e$ contributions. The excluded coefficient vector cannot arise from a choice, because all blocks selecting $v_j$ leave no place for $e$. If $\ker M\ne0$, each nonempty fibre contains at least two vectors and at most one is excluded; if the initially returned vector is excluded, add one nonzero kernel vector. If $\ker M=0$, the image of the excluded vector is the unique missing target. This proves both formulas and the explicit lift. ∎

For a $D\times(m+1)$ matrix, dense elimination, a particular solution and (if needed) one nonzero kernel vector cost $O((D+1)(m+1)(1+\min(D,m+1)))$ elementary field operations, plus $O(m+D)$ operations to assign the local choices once a solution is found (or $O(mD)$ to explicitly write all syndrome vectors). The result recovers the exact sum support by one affine coset and at most one forbidden point. In particular it applies when the transverse vectors have arbitrary linear dependencies. It can be used as one multi-block reduction rather than repeatedly merging pairs.

**Theorem 10.4a (Grouped shared-direction reconstruction).** Let $J$ nonempty three-point blocks, after translating their offsets, be partitioned into $g$ nonempty groups. In group $i$ let every block have the form $\{0,e_i,v_j\}$ with the same nonzero direction $e_i$. Then feasibility for a target $t$ is equivalent to the existence of binary coefficients satisfying

$$\sum_{j=1}^J b_jv_j+\sum_{i=1}^g c_i e_i=t,\qquad c_i=1\ \Longrightarrow\ \exists j\text{ in group }i:\ b_j=0.$$

The group condition is exactly the condition that a chosen $e_i$ contribution can be assigned to one unused block. No linear independence between groups or their transverse directions is assumed. The coefficient system permits exact decision and witness extraction in

$$O\left(Q^4(3^g+J2^g)\right),\qquad Q=\max(2,D,J+g),$$

indexed elementary bit operations, with polynomial working space, where $D$ is the ambient syndrome dimension. The stated polynomial prefactor is a conservative allowance for dense linear solves, integer arithmetic and coefficient construction.

*Proof.* The forward and reverse constructions in Theorem 10.4 apply group by group. Enumerate the support $T\subseteq[g]$ of $c$. Let $B_T$ be the affine solution space in $b$ with $c=1_T$, and let $Y_i$ impose $b_j=1$ for every block of group $i$. We need a point in $B_T\setminus\bigcup_{i\in T}Y_i$. Its exact cardinality is

$$\sum_{R\subseteq T}(-1)^{|R|}\left|B_T\cap\bigcap_{i\in R}Y_i\right|.$$

Each intersection is an affine system; its size is zero or a power of two obtained from its rank. The sum over all $T$ uses $\sum_T2^{|T|}=3^g$ solves. When a positive count is found, pin the coordinates of $b$ one at a time, keeping a child of positive count. At most $J$ additional tests of at most $2^g$ intersections suffice (if one child's count is zero the other is positive). Every intermediate signed sum fits in $O(J+g)$ bits, and subsets and matrix workspaces are reused, so there is no exponential storage requirement. Reconstruct the local contributions by assigning the indicated $v_j$ and one unused block to each active direction. Restore the offsets. ∎

For arbitrary rigid three-point blocks, their three pairwise differences are precisely the available directions; for any chosen difference the block can be translated to the required form. A deterministic greedy cover selects a direction occurring in the largest number of uncovered blocks, using only the at most $3J$ listed differences, then assigns blocks to the selected directions. This supplies a grouping, not a claimed optimum. The algorithm is polynomial when $g=O(\log N)$ and encompasses the common-direction case $g=1$. The coefficient system can be solved and lifted directly for $g=1$ by Theorem 10.4, without enumeration.

**Theorem 10.4b (Mixed shared-direction and residual reconstruction).** Consider a nonempty collection of shared-direction blocks and let the other $M$ blocks have explicit sets $B_j$ of at most three syndrome values. Let the attainable sum of the shared blocks, by Theorem 10.4, be either $a+U$ or $(a+U)\setminus\{p\}$; put $u=\dim U$, $D=\dim V$. The mixed problem is exactly decidable with a witness by either of two algorithms:

1. A two-representative dynamic programme over $V/U$ uses $O(Q^3+(M+1)Q^2 2^{D-u})$ elementary indexed operations and $O((M+1)Q2^{D-u}+Q^2)$ bits of storage, where $Q=\max(2,D,M+J)$ and $J$ counts the shared blocks. This is a random-access table bound with indices of at most $D$ bits, including their processing cost.
2. A streaming Fourier reconstruction uses $O(Q^5(1+2^{D-u}))$ elementary indexed bit operations and polynomial space, without storing the quotient table. Thus the same quotient exponent is available even when the polynomial-space constraint is imposed.

*Proof of the table route.* Let $R_j$ be the set of exact sums of the first $j$ other blocks. For each quotient class keep up to two distinct exact representatives in $R_j$ and pointers to their local choices. Starting from the zero sum, update by translating each stored representative by every value of the next block. Inductively each class has $\min(2,|R_j\cap\text{class}|)$ stored representatives. Indeed, if some incoming source class has two representatives, translation is injective and supplies two distinct values; otherwise all incoming source classes are stored in full. At the final class of $t-a$, the remaining blocks must contribute an exact sum $r$ for which $t-r$ is attainable by the shared blocks. At most one value $r=t-p$ is disallowed. If there are two representatives, at least one works; if there is just one, test it. Backtrack through the retained pointers and then lift through Theorem 10.4. There are at most $2^{D-u}$ quotient classes, and a transition processes at most six candidate representatives per class for each source layer, with linear algebra and $O(D)$-bit records. This proves the conservative time and space bounds. ∎

*Proof of the streaming route.* Let $\pi:V\to V/U$ be a quotient map. If the shared sum is full, require $\sum_j\pi(b_j)=\pi(t-a)$. Solve this finite-choice system by the same streamed Fourier and port-pinning argument as Theorem 9.8. The syndrome dimension is $D-u$. If one point $p$ is excluded, additionally require $\sum_j b_j\ne t-p$. For each of the $D$ ambient coordinate functions $f_\ell$, test the augmented syndrome equations

$$\sum_j\bigl(\pi(b_j), f_\ell(b_j)\bigr)=\bigl(\pi(t-a),1+f_\ell(t-p)\bigr).$$

The disjunction of these $D$ tests is exactly the inequality with the forbidden point. Each test is a finite-choice sum problem on a space of dimension at most $D-u+1$. Use a streaming character sum to test its count. The local weights are the nonnegative multiplicities of projected choices. For at most three choices per block, each local transform has magnitude at most three, and the accumulated integer has at most $D-u+2+M\log_2 3$ bits. Generate the Fourier indices sequentially. Once one test has positive count, pin the original local choice of each block, leaving the augmented maps and their dimension unchanged, until a compatible tuple is obtained. It costs at most $1+3M$ additional Fourier sums. Recover the shared contribution $t-\sum_j b_j$ and its lift through Theorem 10.4. If $D=0$, directly test the unique syndrome (the purported nonempty one-hole coset cannot be empty). The polynomial preprocessing, at most $D+1+3M$ sums and polynomial bit work per summand are bounded by the stated conservative estimate. The additional bit constraint changes only the quotient exponent by a factor at most two, and no table of size $2^{D-u}$ is stored. ∎

The two algorithms expose an exact trade-off: storing reachability representatives avoids the repeated Fourier evaluations; streaming preserves polynomial working space. The second construction is not a proof of polynomial time for arbitrary $D-u$. It is a constructive improvement of the space bound without increasing the exponential order. For an explicit rigid-block list, test each of the at most $3J+3M$ candidate directions by computing its shared span; recognition and selection take polynomial work. The original, unquotiented representation can be retained as a fallback. Both constructions give exact answers, including UNSAT, when invoked with their stated assumptions.

**Corollary 10.4c (Quantitative compensation on a shared-direction family).** In $\mathbb F_2^{q+1}$ with independent basis $e,f_1,\ldots,f_q$, use two blocks with allowed set $\{e,f_i,e+f_i\}$ for each $i$. Regard these as the images of two-bit ports with the zero word forbidden and let the primal code be the kernel of the stacked syndrome map. Its rank is $\rho=3q-1$, dual dimension $D=q+1$, and the effective number of solutions is $(5^q+1)/2$. Indeed for the two blocks at $i$, the $f_i$ bits must agree. Their pair contributes three choices of zero $e$-parity and two of odd parity; the even coefficient of $(3+2x)^q$ modulo $x^2=1$ is $(5^q+1)/2$. The density lemma gives $h\ge3q-1-q\log_2 5$. Selecting one port per pair gives $2q$ independent primal factor forms: the other ports span the full syndrome space, so no nonzero linear constraint on just the selected ports lies in the dual code. A maximum packing has at least $q$ pairs, and a maximal greedy packing has at least $q/2$, because every plane of a maximum packing meets the greedy span, whose dimension is twice the greedy count. Every two-bit port is full-rank on the primal code because its twin gives the same syndrome map. All four bounds of Corollary 9.9 are therefore exponential in $q$, while common-direction compensation gives a witness in $O(q^3)$ indexed operations. Pairwise absorption also suffices here; this is a simultaneous comparison, not a claim that one particular compensation is uniquely necessary.

### 10.4. Multiway compensation without any pairwise intersection

Pairwise merging is not the only mechanism by which local exclusions disappear. A global dependency of several spaces can create enough distinct decompositions even when the spaces meet pairwise only at zero.

**Theorem 10.5 (Kernel-fibre avoidance and constructive saturation).** Let $A_j=(a_j+U_j)\setminus\{p_j\}$ be nonempty one-hole cosets in a binary vector space, $j=1,\ldots,m$. Full cosets may also be included, with no forbidden point. Define the linear map

$$L_\Sigma:\bigoplus_j U_j\longrightarrow \sum_j U_j,\qquad (u_1,\ldots,u_m)\longmapsto\sum_j u_j,$$

its kernel $K$, and the projection ranks $r_j=\dim\pi_j(K)$. Sum only over blocks with a forbidden point. If

$$\sum_j 2^{-r_j}<1,$$

then the Minkowski sum of the allowed sets fills the entire affine coset $\sum_j a_j+\sum_j U_j$. Moreover, a decomposition into allowed local values for any prescribed target in that coset can be constructed deterministically in polynomial work by successive linear systems.

*Proof.* Solve the unrestricted affine sum equation. Its nonempty fibre is a translate of $K$. With a uniformly distributed point of this fibre, the marginal of block $j$ is uniform over a coset of $\pi_j(K)$. Therefore its forbidden point is attained with probability either zero or $2^{-r_j}$. Let $B$ be the integer number of violated local holes. By linearity of expectation, $\mathbb E B\le\sum_j2^{-r_j}<1$. This proves existence. For construction, express the fibre using a basis of $K$ with coefficient vector $z$. Fix its bits one at a time. At each prefix, compute the conditional probability of hitting each forbidden point by solving its linear equations in the remaining bits; if consistent, the probability is $2^{-\operatorname{rank}M}$, otherwise zero. These rational dyadic values can be compared exactly with a common power-of-two denominator. The two candidate conditional expectations average to the current expectation, so choose a bit whose value does not increase it. At a complete assignment $B$ is a nonnegative integer strictly below one, hence zero. This supplies the decomposition. ∎

Write $s=\sum_j\dim U_j$, and let $Q=\max(2,D,s,m)$ where $D$ is the ambient dimension. Computing the sum-map kernel and all projected ranks takes $O(mQ^3)$ field operations. At most $s$ bits are fixed. Each of the two trials per bit tests at most $m$ linear systems of at most $Q$ rows and columns; comparisons of the dyadic expectations use $O(Q+\log m)$ bits. A safe total constructive bound is $O(m(s+1)Q^3)$ elementary field/bit operations, with $O(mQ^2)$ bits of coefficient storage if all block maps are stored. No random sampling is required. The initial sufficient condition is independent of the target and certifies the full coset at once. If it fails, one may still apply the same conditional-expectation construction whenever the actual target has a sum of initial failure probabilities below one; failure of this test is not a negative decision.

**Example (three genuinely overlapping-in-sum but pairwise disjoint planes).** In $\mathbb F_2^4$ let $U_1=\langle e_1,e_2\rangle$, $U_2=\langle e_3,e_4\rangle$, $U_3=\langle e_1+e_3,e_2+e_4\rangle$. Their pairwise intersections are zero. The kernel of the sum map has dimension two and projects onto each entire plane: choosing $u_3$ determines $u_1,u_2$. Thus $r_1=r_2=r_3=2$, and the failure sum is $3/4<1$. Removing any one point from each plane leaves a sum equal to the full $\mathbb F_2^4$. This is a compensation not obtainable by the positive-intersection pair rule alone.

Theorem 10.5 is a sufficient symbolic saturation certificate with an explicit section. It may be applied to connected components or supplied groups of factors, without demanding that every residual admit it. Neither the theorem nor the one-hole closure constitutes a complete decision procedure for arbitrary nonlinearly coupled ports.

### 10.5. Independent factors, transversal lifting and additive work

For each port block let $V_j$ be the span of its defining linear forms in the primal dual space. If the sums belonging to several block groups form a direct sum, the image of their stacked maps is the Cartesian product of the images of the groups: the inclusion follows by restriction and equality follows from rank additivity. Consequently every feasible combination of block words has a common preimage obtained by one Gaussian solve. The cost of evaluating independent blocks adds rather than multiplies:

$$2^{\sum_i d_i}\ \text{explicit combinations}\quad\longrightarrow\quad \sum_i2^{d_i}\ \text{separate local enumerations}.$$

This statement requires independence of the *factor groups*, not merely of unrelated coordinates. Dependent blocks must be merged or solved with their compatibility constraints. A polynomial test for a direct-sum partition of a finite list of vectors is to compute a basis, express every vector in that basis, and connect basis elements co-occurring in its support; merge the components touched by each complete factor. Basis coordinates belonging to different final components are disjoint, giving rank additivity. Zero forms are processed as constants. The construction uses Gaussian elimination and finite union operations.

There is a weaker condition sufficient for lifting outside a core. Suppose the core is solved and the remaining products have one selected linear factor each, with these selected factors independent modulo the span of all core forms. The linear map assigning the core word and the desired values of those selected factors is surjective onto the product of the core image and their binary value space. Thus all selected factors can be made zero simultaneously by one linear solve, without enumerating the outside products. This is the independent-transversal principle behind matroid-based reductions. A certificate consists of the selected factors and their rank condition, which is checked directly by Gaussian elimination. Its existence or an efficient recognition on a particular instance is not assumed without a supplied algorithm.

A concrete greedy core search suffices to find a valid independent-transversal reduction when such a step is exposed by the following rule. Initially keep every defect in the core $K$ and no selected outside factors. For each candidate $j\in K$ test whether one of its two linear factors is independent modulo the sum of the span of all other core forms and the span of the already selected outside factors. If so, remove $j$ from the core, retain that factor, and rescan. Previously selected factors were independent modulo the old core, and hence remain independent modulo the smaller core. The additional test ensures the new family is also independent modulo that smaller core. After at most $m$ removals, the certified condition holds. At most $O(m^2)$ rank tests on matrices with $O(m+n)$ rows and columns are required, so $O((m+n+1)^5)$ elementary field work is sufficient. A witness of the retained core lifts by imposing its port values and all selected outside factors equal to zero in one Gaussian system. Equivalently, impose the selected outside equations immediately, eliminate their independent coordinates and discard their now-vanishing products; this implements a dimension-decreasing equisatisfiable reduction in the recursive schedule. The outside constraints are not evaluated by enumeration. This is a sound greedy Rado-type reduction; it is not asserted to find every possible independent transversal or the smallest core.

If no defect remains in the core, the same extension argument directly gives a witness. Independent blocks, affine sections, or the syndrome evaluators can all be used at the retained core. To use the reduction inside a recursive algorithm, store the removed affine equations and the original core maps; the common preimage reconstruction, not arbitrary concatenation of local coordinate vectors, is the lift.

**Corollary 10.6 (Mixed reconstruction).** If the reductions and certified quotient operations leave independent factor blocks, each may use a different exact constructive evaluator. The combined witness is obtained by their common preimage, reverse syndrome lifting and inverse contractions. With $w_i$ denoting the actual local work, the cost is the charged decomposition, construction and lifting work plus $\sum_i w_i$. In particular no Cartesian product of the witnesses is materialised. Recognising a specialised input class is charged separately. A fixed finite set of exact alternative solvers may be interleaved, so one need not predict which is fastest.

**Corollary 10.6a (Complete core-to-syndrome-to-preimage composition).** Apply the independent-transversal reduction first, and partition its retained core into rank-additive complete factor groups $K_i$. Write $m_i=|K_i|$, $D_i=2m_i-\operatorname{rank}L_{K_i}$ and let $(D_i',J_i)$ be the quotient dimension and block count after Corollary 10.1b in each group. Then $\sum_iD_i=2|K|-\operatorname{rank}L_K$. In group $i$, choose among the exact fixed-space, grouped, mixed or table evaluators with their stated costs and storage. Denote the cost of the selected complete method by $W_i$, including its own witness extraction. With $L_0=\max(2,m+n)$, a conservative indexed work bound for this complete composition is

$$O\left(L_0^5+\sum_i\left[(n+2m_i+1)^3+(m_i+1)(D_i+1)^2(D_i+1+\log(m_i+1))+W_i\right]\right).$$

The first term includes greedy core recognition, factor partition construction and a final common preimage solve. The per-group terms include syndrome matrix construction and absorption; their polynomial reverse lifts are covered by the same terms. On a polynomial-space schedule omit exponential table storage, using the Fourier, grouped or streamed mixed evaluators instead. The cost is additive across groups, with no product of the local exponential estimates.

*Proof.* The greedy core certificate ensures the selected outside factors can be imposed after choosing a compatible core word. Rank additivity ensures any tuple of individually attained group port words is attained jointly by one original effective point. Each group solver produces a quotient word, which lifts by Corollary 10.1b and the explicit port maps to a word $u^{(i)}$ in $\operatorname{im} L_{K_i}$. Form one linear system of all equations $L_{K_i}z=u^{(i)}$, the original affine side equations if present, and the selected outside factors set to zero. Independence modulo the core forms makes this system consistent. Every solution satisfies all original defects. Conversely infeasibility in any retained group proves core infeasibility, hence original infeasibility. The matrix construction, greedy rank tests and all polynomial lifts are charged in the displayed bound. A fixed finite portfolio can replace the selected local method with at most a constant scheduling factor. ∎

### 10.5a. Complete independent-transversal search and the exact deficient core

The greedy certificate above can be strengthened to a complete independent-transversal search. This restores the maximum-transversal version of the core reduction, including a proof of the constructive exchange rule. Unlike a test for a single removable defect, the search permits a previously selected option to be replaced. It is not a search through all $2^m$ choices.

**Theorem 10.6b (Constructive Rado core, with exact deficiency).** On a consistent affine space $S$, write the two option equations for defect $j$ as $a_{j,b}\cdot z=\eta_{j,b}$, $b\in\{0,1\}$, in free coordinates of $S$. Let the maximum size of a linearly independent set of option rows with at most one row from each defect be $t$, and put $\delta=m-t$. There is a deterministic polynomial-time procedure that constructs a set of defects $K$ with

$$\dim\langle a_{j,b}:j\in K,\ b=0,1\rangle=|K|-\delta$$

and one selected option for every $j\notin K$, whose rows are independent modulo that entire core span. The full instance is satisfiable exactly when the core is satisfiable, and any core witness can be lifted by one linear solve preserving its entire core port word. If $\delta=0$, a full witness follows directly from independent option rows, without a residual evaluation.

*Proof.* Work with labelled options, so even coincident or zero rows retain distinct identities. Maintain a set $I$ of independent option rows from distinct defects, initially empty. For the search graph use unselected and selected options as two kinds of vertices. Begin at every unselected option from a defect not represented in $I$. If an unselected row is not in $\operatorname{span}I$, it is a terminal vertex. Otherwise write it uniquely as a combination of $I$; give it a directed edge to each selected option having coefficient one in that combination. From a selected option give edges to the other option of its own defect (if unselected). A breadth-first search finds a shortest path to a terminal vertex, if one exists.

Write such a path as

$$e_0,f_1,e_1,\ldots,f_b,e_b,$$

where the $e_i$ are unselected and the $f_i$ are selected. The defect of $e_0$ is unrepresented, and for $i\ge1$ the defect of $e_i$ equals the defect of $f_i$. Replace the $b$ selected options $f_i$ by $e_0,\ldots,e_b$. This is a valid partition selection of size $|I|+1$. We verify independence, which is essential: a sequence of individually possible exchanges need not in general be simultaneously valid. For $0\le i<b$, the row of $e_i$ lies in $\operatorname{span}I$, since otherwise a shorter path would terminate there. Its coefficient on $f_{i+1}$ equals one. For $j>i+1$, its coefficient on $f_j$ is zero: a nonzero coefficient would give an edge to $f_j$ and thus a shorter path to the same terminal. Consequently the matrix of the coefficients of $e_0,\ldots,e_{b-1}$ on the removed rows $f_1,\ldots,f_b$ is triangular with diagonal one. These $b$ new rows together with the retained rows of $I$ form a basis for the old span. The row of $e_b$ lies outside that span and increases its dimension by one. This proves independence. Iterate at most $m$ times.

If no unrepresented defect remains, set $K=\varnothing$ and solve all selected equations. Otherwise consider the final search graph with no reachable terminal. Let $I_R$ be the reachable selected options and let $K$ contain the unrepresented defects and the defects of the options in $I_R$. Both options of every defect in $K$ are either selected reachable options or reachable unselected options. Every reachable unselected row lies in the span of $I_R$: its coordinate expansion in $I$ has nonzero coefficients only on neighbours that are reachable. Conversely the selected rows of $I_R$ are among the core rows. Thus the span of all options of $K$ is exactly $\operatorname{span} I_R$. The other selected rows, one from every defect outside $K$, remain independent modulo this span. If there are $m-|I|$ unrepresented defects, then $|K|=|I_R|+m-|I|$. Any independent transversal has at most $|I_R|$ representatives from $K$ and at most $m-|K|$ from its complement, hence at most $|I|$ in total. The algorithm has found a maximum and the rank identity follows with $\delta=m-|I|$.

For the witness lift, start from any point satisfying the core. Preserve the values of **both** forms of every core defect, not merely of a locally chosen option. The selected outside rows are independent modulo the span of all these core forms. The linear map on the core fibre onto their right-hand sides is therefore surjective. A single consistent Gaussian system imposes the core word and the selected outside equations simultaneously. It produces a point satisfying every original product. Conversely a full witness satisfies the core. ∎

*Explicit work and space.* Set $L_0=n+m+2$, where $n$ bounds the free coordinate dimension. In a scan, eliminate the matrix of selected columns with all $2m$ option columns as right-hand sides. A row-reduction on the augmented array of $O(L_0)$ rows and columns computes the membership and unique coordinates of all option vectors in $O(L_0^3)$ elementary field operations, using $O(L_0^2)$ coefficient bits. The graph has $2m$ vertices and $O(m^2)$ directed edges. A breadth-first search and path update take $O(L_0^2)$ indexed steps. With at most $m$ augmentations and one final scan, the construction takes $O(L_0^4)$ indexed work and $O(L_0^2)$ coefficient bits, plus polynomial index bookkeeping. The final lift takes $O(L_0^3)$ indexed work. The core is explicitly certified by a rank equality and the outside independence test, independently checkable in another $O(L_0^3)$ operations. No numerical experiment, optimal matroid-parity solver or uncharged exact satisfiability test enters this proof. This is the linear-representation form of the classical independent-transversal exchange argument [Rad42].

**Corollary 10.6c (Explicit compensated residual size after maximum-transversal extraction).** For $K$ returned by Theorem 10.6b, its effective defect rank is $\rho_K=|K|-\delta$ (before removing any newly affine or inactive products). In a two-port representation with $|K|$ remaining genuine products, the dual dimension before further quotienting is

$$D_K=2|K|-\rho_K=|K|+\delta.$$

If inactive or affine products are removed, the correct parameters are recomputed from the retained core; the equality is for the original core port list. The $m-|K|$ outside defects have been paid for by a single independence certificate and one linear lift, not by repeated local decisions. The core may now be split by rank-additive factor decomposition or processed by the exact syndrome methods. The common preimage reconstruction of Corollary 10.6a applies verbatim with the maximum-transversal certificate instead of the greedy one.

In particular, a full independent transversal, or a core of logarithmically bounded effective rank, gives a polynomial witness construction by the existing methods. A positive deficiency alone is not a lower bound, and neither its size nor a small core is imposed as a universal condition. This result removes any reliance on the completeness of the greedy search when the maximum-transversal construction is invoked.

### 10.5b. Homogenised cocircuits, exact global exchange and bounded-distance repair

This subsection develops the exchange theory of the reduced residuals of Theorem 10.6b directly. It is used in exactly the representation produced there: option equations $a_{j,b}\cdot z=\eta_{j,b}$ ($b\in\{0,1\}$) in free coordinates of a consistent affine space. Every statement below is proved for that representation, and every listed lemma is formally verified (§13.1).

**Homogenisation.**
- The *homogenised option row* of option $(j,b)$ is $r_{j,b}=(a_{j,b},\eta_{j,b})\in\mathbb F_2^{\,n}\times\mathbb F_2$.
- The *distinguished element* is $\varepsilon=(0,1)$.
- A *selection* $c$ chooses one option $c_j\in\{0,1\}$ for every defect $j$.
- $R(c)=\{r_{j,c_j}\}$ denotes the selected rows.

**Lemma 10.6d (homogenised feasibility).** The selected equations of $c$ have a common solution if and only if $\varepsilon\notin\operatorname{span}R(c)$. The residual is satisfiable if and only if some selection satisfies this condition.

The linear parts $a_{j,b}$ are the images of the $r_{j,b}$ in the quotient by $\langle\varepsilon\rangle$. Theorem 10.6b is therefore the maximum-transversal construction in the contracted matroid $M/\varepsilon$, where $M$ is the linear matroid on $E=\{\varepsilon\}\cup\{r_{j,b}\}$.

*Proof.* A solution $z$ gives the functional $(x,t)\mapsto t+x\cdot z$, which vanishes on every selected row and takes the value $1$ at $\varepsilon$. Conversely, a functional $f$ with $f(\varepsilon)=1$ and $f|_{R(c)}=0$ gives a solution by restriction to the first factor. Over a general field the same holds with $-\eta$ in place of $\eta$; this general form is the one verified. $\square$

**Theorem 10.6e (constructive cocircuit selection, corrected).** Let $c$ be a feasible selection. Initialise $H:=R(c)$. Scan the option rows once. Add a row $x$ to $H$ exactly when $\varepsilon\notin\operatorname{span}(H\cup\{x\})$. The final set $H$ has the following properties:
1. $H$ is maximal among subsets of $E\setminus\{\varepsilon\}$ containing $R(c)$ whose span avoids $\varepsilon$. This holds already after one pass: the span only grows, so a row rejected earlier stays rejected.
2. Every element of $E$ lies in $\operatorname{span}(H\cup\{\varepsilon\})$. Hence $\operatorname{cl}_M(H)$ is a hyperplane of $M$ that does not contain $\varepsilon$.
3. $C^\*=E\setminus\operatorname{cl}_M(H)$ is a cocircuit of $M$ with $\varepsilon\in C^\*$ and $|C^\*\cap\{r_{j,0},r_{j,1}\}|\le1$ for every $j$.

The scan costs $2m$ incremental rank tests, which is $O(L_0^3)$ field operations in total.

*Proof.*
1. Maximality: a rejected row $x$ satisfies $\varepsilon\in\operatorname{span}(H'\cup\{x\})$ for the set $H'\subseteq H$ current at its test. By monotonicity of the span this persists for the final $H$.
2. Hyperplane property: let $x\in E\setminus H$. Then $\varepsilon\in\operatorname{span}(H\cup\{x\})$ and $\varepsilon\notin\operatorname{span}H$. The exchange property of spans gives $x\in\operatorname{span}(H\cup\{\varepsilon\})$. So $\operatorname{span}H$ has codimension one in $\operatorname{span}E$, and $\operatorname{cl}_M(H)$ is a hyperplane avoiding $\varepsilon$. Its complement is a cocircuit containing $\varepsilon$.
3. Intersection bound: $R(c)\subseteq H$, so the cocircuit omits the selected option of every defect. $\square$

*Correction.* The set $E\cap\ker f$ for a separating functional $f$ is a flat avoiding $\varepsilon$, but in general it is not a hyperplane of $M$. For example, if $E=\{\varepsilon,r\}$ is independent and $f(r)=1$, then $E\cap\ker f=\varnothing$ has rank $0$, while $r(M)=2$. Theorem 10.6e replaces that step by extension to a maximal flat avoiding $\varepsilon$, and part 2 proves that such a maximal flat is a hyperplane.

**Lemma 10.6f (exact criterion for simultaneous exchanges).** Let $c$ be a selection, let $F$ be any set of defects, and let $c^F$ be $c$ with the options in $F$ flipped. Write
$$A=\{r_{j,c_j}:j\notin F\},\qquad G=\{r_{j,1-c_j}:j\in F\}.$$
Then $c^F$ is feasible if and only if the class of $\varepsilon$ in $V/\operatorname{span}A$ does not lie in the span of the classes of $G$. This is decided by one Gaussian elimination, in $O(L_0^3)$.

The criterion holds for arbitrary dependencies among the exchanged rows and between them and $A$. In particular it covers simultaneous exchanges across dependent factor pairs. The triangular structure in the proof of Theorem 10.6b is needed to preserve *independence*; feasibility needs only this quotient test.

*Single exchanges.* Suppose $R(c)$ is independent and $\varepsilon=\sum\lambda_xx$ over $R(c)$, so $c$ is infeasible. Flipping one defect replaces $f=r_{j,c_j}$ by $g=r_{j,1-c_j}$. This repairs feasibility if and only if:
- $\lambda_f\ne0$, and
- either $g\notin\operatorname{span}R(c)$, or $g=\sum\mu_xx$ with $\mu_f=0$.

Equivalently, $f$ lies on the fundamental circuit of $\varepsilon$ and not on that of $g$. This follows from Lemma 10.6f, because modulo $\operatorname{span}(R(c)\setminus\{f\})$ the class of $\varepsilon$ is $\lambda_f[f]$ and the class of $g$ is $\mu_f[f]$ or independent of $[f]$.

*Proof of Lemma 10.6f.* $\operatorname{span}(A\cup G)=\operatorname{span}A+\operatorname{span}G$, and $x\in p+q$ holds if and only if the class of $x$ modulo $p$ lies in the image of $q$. $\square$

**Lemma 10.6g (certified multi-hyperplane contraction).** Let $P$ be a set of selected rows from a set $J$ of defects. Let $Q$ be a subspace containing $\varepsilon$ and all option rows of the remaining defects. Suppose $\operatorname{span}P\cap Q=0$; this is checked by the rank identity $\dim(\operatorname{span}P+Q)=\dim\operatorname{span}P+\dim Q$. Then for every selection $c'$ of the remaining defects:
$$\varepsilon\in\operatorname{span}(R(c')\cup P)\iff\varepsilon\in\operatorname{span}R(c').$$
Hence imposing all equations of $P$ at once is a feasibility-preserving restriction of codimension $|P|$ (up to dependencies within $P$). The remaining residual is satisfiable if and only if the original is. A witness lifts by one consistent linear solve.

The outside part of Theorem 10.6b is the case $Q=\operatorname{span}(\{\varepsilon\}\cup\text{core rows})$. The lemma requires no transversal structure of $P$ beyond the disjointness certificate.

*Proof.* Write $\varepsilon=y+z$ with $y\in\operatorname{span}R(c')$ and $z\in\operatorname{span}P$. Then $z=\varepsilon-y\in Q$. Disjointness forces $z=0$. $\square$

**Lemma 10.6h (conflict circuits).** Let $c$ be infeasible. One elimination yields a set $\Lambda(c)$ of defects with $\varepsilon\in\operatorname{span}\{r_{j,c_j}:j\in\Lambda(c)\}$: take the support of a representation of $\varepsilon$ over a basis chosen inside $R(c)$, which is the fundamental circuit of $\varepsilon$. Then:
- $|\Lambda(c)|\le\rho$, where $\rho\le n+1$ is the rank of the homogenised rows in play;
- every feasible selection differs from $c$ on at least one defect of $\Lambda(c)$.

*Proof.* A selection agreeing with $c$ on $\Lambda(c)$ selects all rows of the representation, so $\varepsilon$ lies in its span. $\square$

**Theorem 10.6i (bounded exchange-distance repair).** Let $c_0$ be any selection. Let
$$\chi(c_0)=\min\{|\{j:c_j\ne c^\*_j\}|:c^\*\text{ feasible}\},$$
with $\chi(c_0)=\infty$ if no feasible selection exists. Define the depth-$k$ search as follows:
- if $c$ is feasible, return $c$;
- otherwise, if $k>0$, recurse with depth $k-1$ on $c$ flipped at each $j\in\Lambda(c)$ in turn.

This search has the following properties:
1. *Soundness.* Every returned selection is feasible.
2. *Completeness.* It returns a selection whenever $\chi(c_0)\le k$.
3. *Work.* It inspects at most $\sum_{i\le k}\rho^i\le(\rho+1)^k$ selections. Each inspection is one feasibility test with conflict-circuit extraction, costing $O(L_0^3)$.
4. *Exact amortisation of exchanges.* Along the successful branch towards a nearest feasible $c^\*$, every exchange lowers the Hamming distance to $c^\*$ by exactly one. Hence exactly $\chi(c_0)$ successful exchanges are performed. In the amortisation theorem of §12.4 this is the potential $\Psi=$ distance to $c^\*$ with unit charge.

Iterative deepening $k=0,1,2,\dots$ finds a feasible selection with total work $O\bigl((\rho+1)^{\chi(c_0)}L_0^3\bigr)$, without knowing $\chi(c_0)$. A finite portfolio of starting selections may be interleaved, for example the reachable selection of Theorem 10.6b and its complement. The work is then governed by the smallest $\chi$ among the starts, at a constant scheduling factor (Corollary 12.9a).

*Proof.*
1. Soundness: a selection is returned only after a positive feasibility test.
2. Completeness, by induction on $k$. If $c$ is infeasible and $c^\*$ is feasible at distance $\le k$, Lemma 10.6h provides $j\in\Lambda(c)$ with $c_j\ne c^\*_j$. Flipping $j$ lowers the distance to $c^\*$ by exactly one, and the induction hypothesis applies.
3. Work: the branching factor is $|\Lambda(c)|\le\rho$. $\square$

**Corollary 10.6j (composition with the Rado core and with reconstruction).** On a reduced residual:
1. Construct the core $K$ and the certified outside selection of Theorem 10.6b, in $O(L_0^4)$.
2. Run Theorem 10.6i on the core from any start, or from a finite portfolio of starts.
3. Lift the core witness through the outside rows by Lemma 10.6g, in $O(L_0^3)$.
4. Return through the existing reverse lifts of the contraction cycle and quotients.
5. Optionally output the cocircuit of Theorem 10.6e.

The total work is
$$O\bigl(L_0^4+(\rho_K+1)^{\chi_K}L_0^3+L_0^3\bigr)+(\text{charged reverse lifts of §12}),$$
where $\rho_K\le|K|-\delta+1$ is the homogenised core rank and $\chi_K$ the exchange distance of the best start. The procedure is exact for every input. It is polynomial whenever $\chi_K=O(1)$, and more generally whenever $\chi_K\log(\rho_K+1)=O(\log L_0)$.

The parameter $\chi_K$ is not one of $\rho,D,h,\nu_0$. For example, $\chi_K=0$ whenever a start is feasible, independently of the dual dimension $D_K=|K|+\delta$ and of the phase and packing parameters. The corollary is therefore an additional polynomial regime. It adds to the portfolio of §12 and does not presuppose those parameters to be small.

*Proof.* Steps 1–3 are Theorem 10.6b and Lemmas 10.6g and 10.6i. Lemma 10.6d identifies feasible selections with core witnesses. The reverse lifts are those of the reconstruction theorems already established. $\square$

### 10.5c. Constructive conflict compensation

This subsection extends §10.5b to a complete search that compensates conflicts constructively, with explicit work bounds. Notation is as in §10.5b:
- $c$ is a selection and $R(c)$ its homogenised rows;
- $\varepsilon=(0,1)$ is the distinguished element;
- a *conflict* of $c$ is a representation $\varepsilon=\sum_{j\in\Lambda}\lambda_jr_{j,c_j}$;
- $\rho\le n+1$ is the rank of the rows in play, and $L_0=n+m+2$.

**Theorem 10.6k (disjoint conflict packing bound).** Let $\Lambda_1,\dots,\Lambda_p$ be pairwise disjoint conflict supports of $c$. Then every feasible selection differs from $c$ in at least $p$ defects, so
$$\chi(c)\ge p.$$
A greedy packing is computed in at most $\rho$ eliminations, in $O(\rho L_0^3)$, and it is a valid lower bound. The procedure repeatedly extracts a conflict among the not yet used defects and removes its support.

*Proof.* By Lemma 10.6h every feasible $c^\*$ differs from $c$ somewhere in each $\Lambda_i$. Choosing one such defect per $\Lambda_i$ gives an injective map, by disjointness. $\square$

**Lemma 10.6l (forced exchanges and exact quotient updates).** Within a search branch, let $C$ be the set of committed rows, which every selection of the branch contains. Work in $V/\operatorname{span}C$:
1. If $[\varepsilon]=0$, the branch contains no feasible selection.
2. Otherwise, option $(j,b)$ is excluded in the branch if and only if $[\varepsilon]\in\operatorname{span}\{[r_{j,b}]\}$. Over $\mathbb F_2$ this means $[r_{j,b}]=[\varepsilon]$.
3. If exactly one option of an uncommitted defect is excluded, the other one is forced and committed. If both are excluded, the branch is closed.

Maintain $C$ as a reduced echelon basis. Then a test costs one reduction of $\varepsilon+r_{j,b}$, which is $O(L_0^2)$ bit operations. A commitment is an $O(L_0^2)$ basis update. Propagation to a fixed point costs $O(m^2L_0^2)$.

*Proof.* $\varepsilon\in\operatorname{span}(C\cup\{r\})$ is equivalent to the quotient statement. A selection of the branch that contains $r$ contains $C\cup\{r\}$, so $\varepsilon$ lies in its span. $\square$

**Theorem 10.6m (ordered commitment branching).** At an infeasible node, extract a conflict and let $\Lambda'=(j_1,\dots,j_t)$ be its uncommitted defects. If $\Lambda'=\varnothing$, the node is closed by Lemma 10.6l. Branch $i$ commits $j_1,\dots,j_{i-1}$ at their current options and commits $j_i$ at its flipped option, followed by propagation.
1. *Partition.* The branches partition the feasible selections of the node. Every feasible $c^\*$ lies in exactly one branch, namely the one for the first index at which it differs from $c$.
2. *Completeness and soundness.* The search without a budget decides feasibility exactly and returns a feasible selection when one exists.
3. *Flip depth.* Every edge performs exactly one flip, and along the branch containing a nearest $c^\*$ every flip lowers the distance to $c^\*$ by one. With a flip budget $k$ (iterative deepening), a feasible selection is found as soon as $k\ge\chi(c_0)$.
4. *Pruning.* A node with remaining budget $k$ whose packing bound (Theorem 10.6k, computed modulo $C$ on uncommitted defects) exceeds $k$ can be closed.
5. *Node bound.* The number of nodes is at most
$$N\le\min\Bigl((\chi+1)\sum_{t\le\chi}\rho^t,\ (m+1)\,2^m\Bigr).$$
The first term is for iterative deepening up to the first success. The second holds for the unbudgeted search: its leaves are pairwise disjoint subcubes of $\{0,1\}^m$, and its depth is at most $m$.

*Proof.*
1. Partition: for a feasible $c^\*$, take the first index $i$ with $c^\*_{j_i}\ne c_{j_i}$. Such an index exists by Lemma 10.6h restricted modulo $C$. Then $c^\*$ agrees with all commitments of branch $i$, and with no other branch, since branches $i'>i$ commit $j_i$ at its current option.
2. Each child commits at least one new defect, so the depth is at most $m$.
3. Pruning is sound by Theorem 10.6k applied in the quotient: committed defects agree with every selection of the branch. $\square$

**Lemma 10.6n (overlapping conflicts: essential defects).** Let $\lambda^0$ be one conflict of $c$. The set of all conflicts is the affine space $\lambda^0+\mathrm{Rel}(c)$, where $\mathrm{Rel}(c)$ is the relation space of $R(c)$. Call $j$ *essential* if removing its row destroys every conflict. Then
$$\mathrm{Ess}(c)=\{j:\ r_{j,c_j}\text{ is a coloop of }R(c),\ \lambda^0_j\ne0\}.$$
Ess is computed by one elimination, in $O(L_0^3)$. Moreover:
- for $j\in\mathrm{Ess}(c)$, the rows $r_{j,c_j}$ and $\varepsilon$ are interchangeable modulo the other selected rows;
- a single flip at $j\in\mathrm{Ess}(c)$ eliminates all current conflicts at once, and only conflicts through the new row can remain, which Lemma 10.6f tests exactly;
- $\mathrm{Ess}(c)\subseteq\Lambda$ for every conflict support $\Lambda$, so ordering $\Lambda'$ with the essential defects first keeps Theorem 10.6m complete.

*Proof.* A relation can change the coordinate $j$ if and only if $r_{j,c_j}$ is not a coloop. If it is not a coloop, $\lambda^0+\mu$ with $\mu_j=-\lambda^0_j/\mu'_j$, for a suitable relation $\mu'$, has $j$-coordinate $0$. Coloop coordinates are constant on the affine space. The interchange property is the exchange property of spans. $\square$

*Remark.* When $\mathrm{Ess}(c)=\varnothing$, the conflicts overlap without a common essential defect. In that case no single flip removes them all, and some branch of the search must flip at least two defects. The packing bound of Theorem 10.6k, together with the essential set, therefore gives the exact local alternatives: one certified operation, or at least two flips.

**Theorem 10.6o (independent components: additive search).** Split the defects into groups $K_1,\dots,K_s$ such that the classes modulo $\langle\varepsilon\rangle$ of all option rows of the different groups span independent subspaces. This is the rank-additive partition of §10.5 applied in $V/\langle\varepsilon\rangle$, computed in $O(L_0^3)$. Then:
1. A selection is feasible if and only if each restriction $c|_{K_i}$ is feasible for its group.
2. $\chi(c)=\sum_i\chi_i(c|_{K_i})$.
3. The groups are searched separately, and the work is the *sum*
$$\sum_iN_i\quad\text{instead of}\quad\prod_iN_i.$$
4. The common witness is obtained by one linear solve.

*Proof.* For two groups: write $\varepsilon=y+z$ with $y\in\operatorname{span}R_1$ and $z\in\operatorname{span}R_2$. Then the classes satisfy $[y]=-[z]$. Independence forces $[y]=0$, so $y=a\varepsilon$, and either $\varepsilon\in\operatorname{span}R_1$ (if $a\ne0$) or $\varepsilon=z\in\operatorname{span}R_2$. The case of $s$ groups follows by induction. The distances add because feasibility is conjunctive. The common solve exists by rank additivity of the linear parts, as in Corollary 10.6a. $\square$

**Corollary 10.6p (constructive conflict compensation: composed algorithm and work).** On a reduced residual:
1. Rado core and outside certificate (Theorem 10.6b): $O(L_0^4)$.
2. Component split in $V/\langle\varepsilon\rangle$ (Theorem 10.6o): $O(L_0^3)$.
3. Optional syndrome absorption per component (Corollary 10.1b), with its stated cost.
4. Per component $K_i$ (size $m_i$, rank $\rho_i$, distance $\chi_i$ of the best start): commitment search with essential-first ordering, forced exchanges and packing pruning. It uses at most $N_i\le\min\bigl((\chi_i+1)\sum_{t\le\chi_i}\rho_i^t,\ (m_i+1)2^{m_i}\bigr)$ nodes, each costing $O(m_i^2L_0^2)$.
5. One common solve, the outside lift (Lemma 10.6g) and the reverse lifts of §12.

Total work:
$$O\Bigl(L_0^4+\sum_iN_i\,m_i^2L_0^2\Bigr)+(\text{charged reverse lifts}).$$
The procedure decides every reduced residual exactly and constructs a witness when one exists. It is polynomial whenever, for every component, $\min\bigl(\chi_i\log(\rho_i+1),\,m_i\bigr)=O(\log L_0)$. This is a condition on each independent component separately, not on the global $m$, $D$ or $\chi$. It can be interleaved with the existing evaluators at a constant factor (Corollary 12.9a).

*Proof.* Theorems 10.6b, 10.6k–10.6o and Lemmas 10.6g, 10.6l. $\square$

**Computational experiment (evidence, not proof).** `checks/conflict/` (Rust) compares two complete searches on COSEL instances obtained from random Positive Exact-One instances through the witness-preserving clause reduction (four pairs per clause):
- (A) the plain exchange search of Theorem 10.6i;
- (B) commitment branching with forced exchanges (Theorems 10.6l–10.6m).

Each row uses 200 instances. Columns A and B count search nodes, with medians over the satisfiable instances; A excludes runs that hit the cap of $2\cdot10^6$ nodes.

| $n$ | clauses | sat/unsat | A median (capped) | B median sat (max) | B median unsat (max) | mean $\chi$ | mean packing |
|---|---|---|---|---|---|---|---|
| 12 | 8 | 182/18 | 1 587 (4) | 12 (153) | 49 (224) | 6.28 | 4.08 |
| 16 | 10 | 185/15 | 10 384 (5) | 16 (403) | 56 (474) | 7.64 | 5.19 |
| 20 | 13 | 168/32 | 123 651 (34) | 22 (776) | 214 (989) | 9.93 | 6.76 |
| 24 | 15 | 178/22 | 159 100 (68) | 33 (1 519) | 268 (1 654) | 10.35 | 7.57 |
| 28 | 18 | 161/39 | 565 881 (103) | 120 (5 127) | 571 (7 065) | 11.24 | 8.72 |

In all instances where $\chi$ was determined, the packing bound never exceeded $\chi$, as Theorem 10.6k requires. Forced exchanges and commitments reduce the explored nodes by orders of magnitude compared with the plain exchange search. On these random, small, unstructured instances the node counts of (B) still grow with $n$. The table does not determine a growth rate and is not a worst-case statement.

### 10.5d. Support normal form, cycle theorem and principal pivots of the core (2026-12-08)

This subsection works in the representation of Theorem 10.6b: a consistent affine space $S$ of the parity rows $Ax=\mathbf 1$ (one row per clause), and the core $K$ with $r_K=|K|-\delta$ (Cor. 10.6c). The results are taken from `theory/T365` and `theory/T366`. They were derived by the owner and Claude and checked by derivation. **Status: proved on paper; not formally verified.** Novelty against the whole repository has not been checked. Nothing here is a polynomial-time decision procedure for all inputs.

**Lemma 10.6q (plane collapse).** On the plane $a+b+c=1$ in $\mathbb F_2[a,b,c]/\langle a^2-a,\dots\rangle$:
- $ab=ac=bc=abc$, and $E(a,b,c)=a\oplus b\oplus c\oplus abc=1+ab$.
- Hence $\langle E+1\rangle=\langle a+b+c+1,\ ab\rangle$, and $F\in\mathrm{SAT}$ if and only if $Ax=\mathbf 1$ has a solution with $x_{c_1}x_{c_2}=0$ for every clause $c$ (any two of its variables).
- For $x$ and $x\oplus(u,v,w)$ both on the plane, the cubic translation $u(1+bc)+v(1+ac)+w(1+ab)+uvc+uwb+vwa+uvw$ reduces exactly to $av+bu+uv$.

*Proof.* With $c=1+a+b$: $ac=a+a+ab=ab$, $bc=ab$ and $abc=ab$. Boolean ideals correspond to zero sets, and both ideals vanish exactly on the weight-one points. For the last claim use $u+v+w=0$ and $bc=ac=ab$; the term $uvw=uv(u+v)$ is $0$. $\square$

*Remark (endpoint identity).* The accumulated correction $(D,\varphi)$ of any step sequence on the plane forms an elementary abelian group isomorphic to $\mathbb F_2^{n+m}$ via $(D,\varphi)\mapsto(D,\varphi\oplus q(D))$. The endpoint therefore depends only on $D_T$. This is an identity for a given step description, not a construction of the steps.

**Proposition 10.6r (rank invariance of witness zeros).** Parametrise $S$ by $x_v(t)=\alpha_v+a_v^{\mathsf T}t$, so that $a_a+a_b+a_c=0$ for each clause. For every witness $t^*$ and every set $J$ of clauses,
$$\operatorname{span}\{a_v:v\in J,\ x_v(t^*)=0\}=\operatorname{span}\{a_v:v\in J\}.$$
Consequences:
- All Rado rank conditions of Theorem 10.6b are the same on the zero options of a witness as on all options.
- Every core witness has an independent set $B$ of $r_K$ vanishing coordinates, taken from distinct clauses, and $B$ is a basis of the core space.
- One Gaussian solve of $x_v=0$ ($v\in B$) reconstructs the core point.

*Proof.* Within a clause, the two zero forms span $a_c=a_a+a_b$. Sum over $J$. The maximum transversal inside $K$ has size $\operatorname{rank}U(K)$ because $K$ minimises $\operatorname{rank}-|X|$. $\square$

*Remark.* An arbitrary maximum common independent set need not be a witness. For $F_{K_4}$ the independent choice $s_{ac}=s_{bc}=z_c=z_d=0$, taken from four distinct clauses, forces $z=(1,1,0,0)$ and violates edge $ab$. The point of a common basis $B$ is a witness if and only if the $\delta$ core clauses not covered by $B$ vanish there; the clauses in $B$ hold by construction.

**Theorem 10.6s (support normal form of basis-preserving compensation).** Let $B$ be a common basis with invertible matrix $A_B$ and point $x_B$, and put $x'=x_B\oplus A_B^{-1}z$. This is a bijection of $\mathbb F_2^{r_K}$ onto the core space, and basis form $i$ takes the value $z_i$.
- **Certified clauses.** Writing the other zero form of clause $i$ as $b_i=p_i^{\mathsf T}z$, the basis clauses all hold if and only if
$$z\odot Pz=0.$$
- **Uncertified clauses.** A violated uncertified clause has weight $3$ and imposes $u^{\mathsf T}z=1\lor v^{\mathsf T}z=1$. A satisfied one imposes $(u^{\mathsf T}z)(v^{\mathsf T}z)=0$.
- **Support form.** $z=\mathbf 1_T$ satisfies $z\odot Pz=0$ if and only if $P_{TT}\mathbf 1_T=0$ over $\mathbb F_2$.

The system is equisatisfiable with the core; it is a normal form, not a smaller problem. For incremental evaluation,
$$q(z\oplus h)=q(z)\oplus(z\odot Ph)\oplus(h\odot Pz)\oplus(h\odot Ph),\qquad q(z)=z\odot Pz.$$
With $s=Pz$ stored and $P$ column-sparse, a single exchange $h=e_j$ costs $O(1+\operatorname{nnz}(P_{:,j}))$. This is classical incremental syndrome maintenance.

**Theorem 10.6t (cycle theorem).** Let $\mathcal Z(P)=\{z:z\odot Pz=0\}$, let $G_P$ have arcs $i\to j\iff p_{ij}=1$ ($i\ne j$), and let $L=\{i:p_{ii}=0\}$.
1. $\mathcal Z(P)\ne\{0\}$ if and only if $L\ne\varnothing$ or $G_P$ has a directed cycle. A nonzero element is constructed in $O(r^3)$: take $e_i$ for some $i\in L$, or $\mathbf 1_C$ for a shortest cycle $C$.
2. The inclusion-minimal nonempty supports are exactly the singletons in $L$ and the chordless directed cycles all of whose vertices have $p_{ii}=1$.
3. If $i$ cannot reach $L$ or a vertex on a cycle, then $z_i=0$ on $\mathcal Z(P)$.
4. If $L=\varnothing$ and $G_P$ is acyclic, then $x_B$ is the only core point satisfying the basis clauses. The core, and hence $F$, is satisfiable if and only if $x_B$ satisfies all core clauses. This holds for every $\delta$ but depends on $B$.
5. (Continuation.) For any fixed partial support, $z=\mathbf 1_S+w$ with $\operatorname{supp}w\subseteq\bar S$, we have $z\in\mathcal Z(P)$ if and only if
   - $P_{SS}\mathbf 1_S\oplus P_{S\bar S}w=0$, and
   - $w\odot P'w=0$ with $P'=P_{\bar S\bar S}+\operatorname{diag}(P_{\bar SS}\mathbf 1_S)$.

*Proof.* If all diagonal entries on $T$ are $1$, every vertex of $T$ has odd induced out-degree, so $G_P[T]$ contains a cycle. A shortest cycle has no chord, so each vertex has induced out-degree $1$ and $P_{CC}\mathbf 1_C=0$. Statement 3 follows by following active out-neighbours. Statement 5 uses $w_i^2=w_i$. $\square$

**Theorem 10.6u (principal kernels and admissible spanning sets).**
1. $\mathcal Z(P)=\bigcup_T\iota_T\ker P_{TT}$. Hence all principal minors of $P$ are nonzero over $\mathbb F_2$ if and only if $L=\varnothing$ and $G_P$ is acyclic, i.e. $P$ is unit-triangular up to permutation.
2. Some $z\in\mathcal Z(P)$ has $a^{\mathsf T}z=1$ if and only if $a\notin W(P)^\perp$, where $W(P)=\operatorname{span}\mathcal Z(P)$.
3. If $P=P^{\mathsf T}$, then $W(P)=\bigcap_C\ker d_C^{\mathsf T}$, where $d=\operatorname{diag}P$ and $C$ runs over the components of the off-diagonal graph. A basis of *admissible* vectors is formed by $e_i$ ($d_i=0$) and by shortest paths whose interior has diagonal $0$.
4. If every strong component has a symmetric principal block, an admissible basis of $W(P)$ is constructed recursively from the sinks. Coupling changes only the diagonal: $Q_y=Q+\operatorname{diag}(By)$. The family must include the lifts $(0,g_i)$ of the downstream generators. Owner bound: $O(r^4)$ operations.
5. Under the hypothesis of 4 and $\delta\le1$, SAT is decided exactly, with a witness, in polynomial time.
   - A violated uncertified clause is repairable if and only if $u\notin W^\perp$ or $v\notin W^\perp$. If it is not repairable, the core is unsatisfiable.
   - If the single uncertified clause is satisfied at $x_B$, then $x_B$ is a witness.

**Theorem 10.6v (principal pivot transform).** Let $P_{SS}$ be invertible, put $y=Pz$, and swap $z_S\leftrightarrow y_S$. The result is
$$P'=\begin{pmatrix}P_{SS}^{-1}&P_{SS}^{-1}P_{S\bar S}\\P_{\bar SS}P_{SS}^{-1}&P_{\bar S\bar S}+P_{\bar SS}P_{SS}^{-1}P_{S\bar S}\end{pmatrix},$$
and $z\odot Pz=0\iff z'\odot P'z'=0$. All side conditions transfer. In the core this is the simultaneous exchange $a_i\leftrightarrow b_i$ for $i\in S$.
1. Let $T$ be the support of an inclusion-minimal admissible $z$ with $a^{\mathsf T}z=1$. Then $\dim\ker P_{TT}=1$. Since $\operatorname{adj}P_{TT}=\mathbf 1_Tb^{\mathsf T}$ with $b\ne0$, some $i$ has $\det P_{T\setminus i,T\setminus i}=1$. After pivoting on $T\setminus\{i\}$ the repair is $e_i$: a single exchange (exchange distance $1$ in the sense of Theorem 10.6i).
2. For an inclusion-minimal complete repair under $\delta$ quadratic and $k$ affine conditions, $\dim\ker P_{TT}\le2\delta+k$. On the kernel the acceptance polynomial is the indicator of the single point $\mathbf 1_T$, which has ANF degree exactly $\dim\ker P_{TT}$.
3. For $\dim\ker P_{TT}\ge2$ a compressing pivot inside $T$ need not exist. $P_{TT}=\left(\begin{smallmatrix}0&1&1\\0&0&0\\0&0&0\end{smallmatrix}\right)$ has rank $1$ and no nonzero principal $1\times1$ minor.

**What is not claimed.**
- No construction of the pivot, equivalently of the exchanged basis, without prior knowledge of $T$.
- No treatment of non-symmetric strong components in 10.6u.
- No treatment of $\delta\ge2$, where conjunctions of disjunctions are not linear queries.
- The bound $2\delta+k$ constrains minimal repairs; it yields no algorithm and is not introduced as a necessary condition.

The open interaction is the even-support condition $P_{TT}\mathbf 1_T=0$ intersected with affine and disjunctive conditions. Clay $\mathrm P=\mathrm{NP}$ remains open, not refuted.

### 10.5e. Complementarity normal form, determinantal repair channel and rectangular pivots (2026-12-08)

Continuation of §10.5d, taken from `theory/T366` §10–§11. The results were derived by the owner and checked by Claude by derivation. **Status: proved on paper; not formally verified.** Novelty against the whole repository has not been checked. Notation is that of §10.5d: $\mathcal Z(P)=\{z:z\odot Pz=0\}$, $\delta$ uncertified product conditions $\ell_jk_j=0$, and $k$ affine conditions.

**Proposition 10.6w (complementarity normal form).** Put
- $u=(z,\ell_1(z),\dots,\ell_\delta(z))$ and $v=(Pz,k_1(z),\dots,k_\delta(z))$, with $s=r+\delta$;
- $Q=\left(\begin{smallmatrix}0&I_s\\I_s&0\end{smallmatrix}\right)$ and $w=(u,v)$.

Then $w\odot Qw=0\iff u\odot v=0$. All links between $u$, $v$ and the affine conditions form one affine system $Lw=c$. So every compensation system of §10.5d is equivalent, in polynomial time, to $w\odot Qw=0,\ Lw=c$ with $Q$ a symmetric permutation matrix.

Since $\mathcal Z(Q)$ alone is unconstrained, the whole difficulty lies in $Lw=c$, and Theorem 10.6u(3)–(4) does not apply once affine conditions are present. The intersection encodes Positive Exact-One, so asymmetry is not the fundamental obstruction.

**Theorem 10.6x (selector matrices and the determinantal repair channel).**
1. Let $M(d)=I+\operatorname{diag}(d)(P+I)$, so row $i$ is $e_i^{\mathsf T}$ if $d_i=0$ and $P_i$ if $d_i=1$. Then $\mathcal Z(P)=\bigcup_{d}\ker M(d)$.
2. $f(d):=\det M(d)=\bigoplus_{T}\det((P+I)_{TT})\,d^T$, with $f(\mathbf 1_T)=\det P_{TT}=\bigoplus_{S\subseteq T}\det((P+I)_{SS})$. This is a Möbius relation between the principal minors of $P$ and of $P+I$.
3. Let $g_i(d)$ be $\det M(d)$ with row $i$ replaced by $a^{\mathsf T}$, and $B_i=(1+f)g_i$. Then
$$\exists z\in\mathcal Z(P):a^{\mathsf T}z=1\iff\exists i,\ d\in\{0,1\}^r:\ B_i(d)=1,$$
and the corresponding $z$ is obtained by one Gaussian solve.
4. In the Boolean quotient ring $d^Sd^T=d^{S\cup T}$. With $f=\bigoplus_S\alpha_Sd^S$ and $g_i=\bigoplus_T\beta_Td^T$, the channel $B_i$ has ANF coefficients
$$\gamma_U=\bigoplus_{S\cup T=U,\ S\ne\varnothing}\alpha_S\beta_T\qquad(\alpha_\varnothing=1).$$
   A repair exists if and only if some $\gamma_U=1$.

*Proof.*
- For 1: $z\in\ker M(d)$ forces $z_i=0$ or $(Pz)_i=0$; conversely take $d=\operatorname{supp}z$.
- For 2: expand row by row, choosing $e_i$ or $d_i(P+I)_i$.
- For 3, ($\Leftarrow$): $g_i(d)=1$ makes the rows other than $i$ independent, and $f(d)=0$ gives rank exactly $r-1$, so the row space misses $a$.
- For 3, ($\Rightarrow$): use a minimal repair, whose nullity is $1$ (Theorem 10.6v(1)), and choose $i$ redundant.
- For 4: the constant term of $f$ cancels against $g_i$. $\square$

*Interpretation (stream reading).* $f$, $g_i$ and $B_i$ are channels on the Boolean cube, each evaluable at any point in polynomial time. The decision needs only the existence of one position with $B_i=1$, not the list of all positions.

The test is cube satisfiability, not formal polynomial identity testing:
- $d(1+d)$ is formally nonzero but vanishes on the cube.
- $f$ and $g_i$ are multilinear. $f(0)=1$, and $g_i\not\equiv0$ is a matroid-intersection question.
- The difficulty is the filter $(1+f)$: a row selection of corank exactly $1$ whose row space misses $a$.

The union convolution can have exponentially many nonzero coefficients. Chatterjee, Ghosh, Gurjar and Raj, *Characterizing and Testing Principal Minor Equivalence of Matrices*, Proc. STOC 2025, pp. 1067–1078, DOI 10.1145/3717823.3718146 (arXiv:2410.01961), give deterministic polynomial-time tests for (i) equality of all corresponding principal minors of two matrices and (ii) equality of symbolic determinants with rank-one coefficient matrices. Both concern $f$ and $g_i$ separately. Their transfer to the union convolution, i.e. an evaluation of $\bigvee_U\gamma_U\ne0$ without generating all coefficients, is **not** proved and is the next open question.

**Theorem 10.6y (rectangular basis pivot and nullity bound).** Let $T$ be the support of a complete repair, $d=\dim\ker P_{TT}$ and $\rho=|T|-d$.
1. Choose $I,J\subseteq T$ with $|I|=|J|=\rho$ and $\det P_{IJ}\ne0$; such a submatrix always exists. Set $w=(y_I,z_{\bar J})$ with $y=Pz$; then $z_J=P_{IJ}^{-1}(y_I+P_{I\bar J}z_{\bar J})$ is a linear bijection.
2. The repair $\mathbf 1_T$ maps to a vector of weight exactly $d$.
3. Pair every coordinate with the other zero form of its clause, giving a partner matrix $P'$. Then $w\odot P'w=0$ encodes the represented clauses: clauses in $I\cap\bar J$ appear twice, and clauses in $J\setminus I$ become extra products. Hence $\delta'\le\delta+d$.
4. For an inclusion-minimal complete repair with $x_B$ not a witness: $d\le\delta+k$. This sharpens Theorem 10.6v(2). Choose one vanishing factor per product; the affine system on $\ker P_{TT}$ then has dimension $\ge d-\delta-k$, and a second point would be a repair with smaller support or the zero repair.

The bound in 4 is tight: $P_{TT}=\left(\begin{smallmatrix}0&1&1\\0&0&0\\0&0&0\end{smallmatrix}\right)$ with $I=\{1\}$, $J=\{2\}$ maps $111\mapsto011$, and $\delta=0$, $k=2$, $d=2$. Here every principal $1\times1$ minor is $0$, so this example is not reachable by Theorem 10.6v.

**Theorem 10.6z (compression theorem for complete repairs).** Let a complete repair $z$ of the core system with $\delta$ product conditions and $k$ affine conditions be given, and assume $x_B$ is not a witness. In polynomial time one constructs:
- a complete repair $\hat z$ with $\operatorname{supp}\hat z\subseteq\operatorname{supp}z$ and $\dim\ker P_{\hat T\hat T}\le\delta+k$ for $\hat T=\operatorname{supp}\hat z$;
- a rectangular basis pivot $w=(y_I,z_{\bar J})$ in which the repair has
$$\boxed{\operatorname{wt}(w)\le\delta+k,\qquad \delta'\le2\delta+k,}$$
and the system keeps the form $w\odot P'w=0$ with $\delta'$ product conditions;
- the original witness by the inverse linear map and $x'=x_B\oplus A_B^{-1}z$.

No symmetry and no nonsingular principal submatrix are required.

*Proof.*
- **Reduction.** Repeat the following, at most $r$ times. Compute $K=\ker P_{TT}$ and choose one vanishing factor per product. If the affine system on $K$ has positive dimension, pass to another solution. That solution has strictly smaller support, or it is $0$, which is excluded because $x_B$ is not a witness.
- **Bound.** At termination the affine system has dimension $0$, so $d\le\delta+k$.
- **Pivot.** Apply Theorem 10.6y(1)–(3): weight $d\le\delta+k$ and $\delta'\le\delta+d\le2\delta+k$.

Every step is a Gaussian elimination over $\mathbb F_2$. $\square$

**What is not claimed.**
- Theorem 10.6z needs a valid repair to start from. Its first polynomial construction is not proved.
- **Open research question (owner).** Can the row and column sets $I,J$ be determined directly from the remaining (uncertified) clauses, without a known repair, so that repair and basis change merge into one algebraic construction step?
- No polynomial cube test of $(1+f)g_i$ is claimed.
- No treatment of the general case $\delta\ge2$ is claimed.

Clay $\mathrm P=\mathrm{NP}$ remains open, not refuted.

### 10.5f. Determinantal factorisation, single pinning and the interface obstruction (2026-12-08)

Continuation of §10.5e, taken from `theory/T367`. Derived by the owner, with checks by Claude and an external chat, by derivation only. **Status: proved on paper; not formally verified.** Novelty against the repository and the literature has not been checked.

**Theorem 10.6za (filter elimination and matroid form).** In the notation of Theorem 10.6x:
1. $B_i(d)=\det M_i(d,a)\cdot\det M_i(d,m_i(d)+a)$, where $M_i(d,x)$ is $M(d)$ with row $i$ replaced by $x^{\mathsf T}$ and $m_i(d)$ is row $i$ of $M(d)$. Equivalently, $B_i(d)=1$ if and only if all of the following hold:
   - the rows $R(d)$, $j\ne i$, are independent;
   - $a\notin\operatorname{span}R(d)$;
   - $m_i(d)\in\operatorname{span}R(d)$.
2. (Cauchy–Binet) Write $\det(UXV^{\mathsf T})=\sum_{|S|=r}\det U_S\det V_S\,x^S$ with $X=\operatorname{diag}(x_{j,b})$. Every coefficient matrix has rank $\le1$, and the coefficient of the transversal $\{(j,d_j)\}$ is $B_i(d)$.
3. $B_i\not\equiv0$ on the cube if and only if the column matroids $M[U]$, $M[V]$ and the partition matroid (one option per row) have a common basis. Each pairwise intersection gives a polynomial exclusion test. None of them is sufficient.
4. Joint nonvanishing of two general row-wise affine rank-one determinants on the Boolean cube is NP-complete, by reduction from 3-SAT. Here $\det A_C=1+(1+l_1)(1+l_2)(1+l_3)$ and $\det B_v=\prod(1+d_j)+\prod d_j$. In the repair channel the two matrices differ in one row only. That case is the single linear repair query.
5. The index $i$ is existentially quantified and is a **redundant** row of $M(\operatorname{supp}z)$. It must not be identified with a pinned coordinate. For $P=\left(\begin{smallmatrix}1&1&0&0\\0&1&1&0\\0&1&1&1\\1&0&0&1\end{smallmatrix}\right)$, $a=e_1$ and $z=(1,1,1,0)$, the index $i=1$ fails (rank 2), while $i=2,3$ give $B_i=1$.

**Theorem 10.6zb (single pinning).**
1. *One linear query becomes one pin.* With $\widetilde P=\left(\begin{smallmatrix}1&a^{\mathsf T}\\0&P\end{smallmatrix}\right)$ and $\tilde z=(1,z)$:
$$\tilde z\odot\widetilde P\tilde z=0\iff z\odot Pz=0\ \wedge\ a^{\mathsf T}z=1.$$
2. *Witness from a decider.* Let $D(P,i)$ decide $\exists z:\ z\odot Pz=0,\ z_i=1$. A witness supported in $T\setminus j$ is exactly a witness of the principal submatrix on $T\setminus j$. So greedy deletion with at most $n-1$ calls to $D$ leaves a set $T$ on which every pinned witness has full support, and $z^*=\mathbf 1_T$. This can be checked by $P_{TT}\mathbf 1_T=0$ (Theorem 10.6s). The cost is $O(n\,T_D+n^3)$. This is classical search-to-decision self-reduction.
3. *Boundary obstruction.* For $u\odot(Au+Bb)=0$, $u_1=1$, with linear boundary $b\in\mathbb F_2^q$, put $\mathcal B=\{b:\exists u\}$. Then
$$\mathcal B=\bigcup_S\{b:\lambda_S^{\mathsf T}B[S,:]\,b=\lambda_S^{\mathsf T}A[S,1]\}.$$
   Here $S$ ranges over sets with $1\in S$ and $A[S,S\setminus1]$ of full column rank, and $\lambda_S$ spans its left kernel. The complement of $\mathcal B$ is therefore affine or empty.
   - Hence $\mathcal B$ has a representation of $O(q^2)$ bits, independent of the internal supports. This is existence only.
   - A single pin cannot enforce a conjunction such as $b_1=b_2=1$ through a linear interface.

*Proofs.*
- For 10.6za(1): idempotence $g_i^2=g_i$, plus linearity of the determinant in row $i$.
- For 10.6zb(3): a minimal-support witness forces full column rank, since otherwise adding a kernel vector keeps $u_1=1$ and shrinks the support. Conversely, every solution of $A[S,S\setminus1]v=A[S,1]+B[S,:]b$ gives $u=e_1+v$ with $(Au+Bb)_S=0$ and $\operatorname{supp}u\subseteq S$.
- The rest is direct substitution. $\square$

**What is not claimed.**
- No polynomial decider for single pinning with arbitrary $P$, and no NP-hardness proof for it.
- 10.6zb(3) excludes only gadgets whose interface variables enter linearly and are not themselves under complementarity. It does not decide the complexity of the single query.
- The polynomial construction of the $O(q^2)$ interface representation is not proved.
- *Open crux (hypothesis, not derived).* Complementarity on an affine subspace with $k$ equations is NP-complete (Proposition 10.6w), and $\widetilde P$ absorbs exactly one equation. Single pinning is NP-hard if $k$ affine conditions can be compressed into one pin by complementarity-bound gadgets.

Clay $\mathrm P=\mathrm{NP}$ remains open, not refuted.

### 10.5g. Pinned rainbow circuits, bordered Pfaffian rank and the complexity transfer (2026-12-08)

Taken from `theory/T369`. The construction is by the owner and an external chat; it was checked by Claude. Machine-checked parts are in `lean/T369_Certification.lean` (Lean 4.35, Mathlib at `/opt/lean-mathlib`). The file has no `sorry`, `admit` or custom axioms. Every principal theorem depends only on `propext`, `Classical.choice` and `Quot.sound` (`#print axioms`). The complexity statements are **paper-only**, because Mathlib has no P/NP framework. **No polynomial algorithm for the rank minimisation is claimed.**

**Setting.**
- Residual system: $\ell_j(z)k_j(z)=0$ ($j\le m$, $z\in\mathbb F_2^n$), with affine factors whose constants are kept.
- $A=\left(\begin{smallmatrix}L&I_m&0\\K&0&I_m\end{smallmatrix}\right)$, where the first column of $L$ and $K$ holds the constants (homogenising column $t$). $A$ has $2m$ rows and $1+n+2m$ columns.
- Colours: $\{u_j,v_j\}$ share a colour, and every other column has its own.
- A circuit is an inclusion-minimal nonempty column set with zero sum, i.e. a binary-matroid circuit.

**Theorem 10.6zc (rainbow circuit equivalence; Lean `T369.solvable_iff_rainbow_circuit`).** The residual system is solvable if and only if there is a rainbow circuit $C\ni t$. Both directions are constructive:
- $z_i:=[z_i\in C]$ is a witness (Lean `solvable_of_circuit`). This already holds for every rainbow cycle through $t$.
- For a witness $z$, a circuit $C\ni t$ lies inside the support of $(1,z,\ell(z),k(z))$. Take a cardinality-minimal cycle through $t$; if a smaller nonzero cycle $D\subset C$ does not contain $t$, then $C\setminus D$ is a smaller cycle through $t$ (Lean `circuit_of_solvable`).

**Theorem 10.6zd (bordered criterion; Lean `T369.bord_rank_eq_iff`, `T369.TJ_bord_iff`).** Let $T$ be symmetric over $\mathbb F_2$ with $y^{\mathsf T}Ty=0$ for all $y$, and $B=\left(\begin{smallmatrix}T&a\\a^{\mathsf T}&0\end{smallmatrix}\right)$.
- If $a=Ty$, then $B=P^{\mathsf T}\operatorname{diag}(T,0)P$ with $P=\left(\begin{smallmatrix}I&y\\0&1\end{smallmatrix}\right)$, so $\operatorname{rank}B=\operatorname{rank}T$.
- If $a\notin\operatorname{range}T$, then $\operatorname{rank}B\ge\operatorname{rank}[T\,|\,a]>\operatorname{rank}T$.
- Hence $a\in\operatorname{range}T\iff\operatorname{rank}B=\operatorname{rank}T$.
- $T_J=\sum_{e\in J}(p_eq_e^{\mathsf T}+q_ep_e^{\mathsf T})$ satisfies both hypotheses (Lean `TJ_symm`, `TJ_alt`).
- Paper-only: for an independent packing, $\operatorname{rank}T_J=2k$ (Theorem 9.13, first half). Evenness of alternating rank then gives $\operatorname{rank}B_J\in\{2k,2k+2\}$.

**Proposition 10.6ze (parity embedding with dummies; paper).**
- Use lines $p_e=(a_e,0,0)$, $q_e=(0,e_{c(e)},0)$ for $e\ne t$, and one dummy line $(0,0,f_c)$, $(0,e_c,0)$ per colour.
- The parity families are exactly the rainbow independent sets plus dummies. The maximum cardinality is $k=n+m$, the number of non-pinned colours, attained by the all-dummy packing.
- $\operatorname{span}J=\operatorname{span}\{a_e\}\oplus\operatorname{span}\{e_c\}\oplus\operatorname{span}\{f_c\}$, so $\hat a_t\in\operatorname{span}J\iff a_t\in\operatorname{span}\{a_e:e\in J\text{ real}\}$.
- With 10.6zc and 10.6zd:
$$F\in\mathrm{SAT}\iff\exists C\ni t\text{ rainbow circuit}\iff\exists J\text{ maximum packing}:\ \hat a_t\in\operatorname{span}J\iff\min_{J\ \text{maximum}}\operatorname{rank}B_J=\operatorname{rank}T_J=2k.$$

**Structural bounds.**
- Machine-checked:
  - sizes $2m\times(1+n+2m)$ (Lean `sizes`);
  - at most $3$ choices per colour including the dummy (Lean `choices_le_three`);
  - $|J\triangle J'|\le2k$ for packings of size $k$ (Lean `exchange_le`).
- Paper: the parity space has dimension $2m+2(n+m)$.

**Theorem 10.6zf (complexity transfer; paper-only).** *Pinned Maximum Linear Matroid Parity (PMLMP).* Input: lines $\{p_e,q_e\}\subset\mathbb F_2^d$, an integer $k$ and a vector $\hat a$. Question: is there a parity family $J$ with $|J|=k$ and $\hat a\in\operatorname{span}J$?
1. PMLMP $\in$ NP. The certificate is $J$. Check independence and span membership by one Gaussian elimination on $\le2k+1$ vectors in $O(dk^2)$ bit operations.
2. PMLMP is NP-hard.
   - Positive Exact-One reduces to the residual system (Lemma 10.6q). Solve $Ax=\mathbf 1$ by Gaussian elimination and substitute $x=\alpha+Nz$, in $O((n+m)^3)$. If the system is inconsistent, output a fixed no-instance.
   - Then apply the T369 construction, in $O((n+m)^2)$ bits.
   - Correctness follows from 10.6zc (machine-checked) and 10.6ze.
3. Witness reconstruction.
   - Given $J$, solve $a_t=\sum_{e\in J'}c_ea_e$ in $O((n+m)^3)$.
   - The support of $(1,c)$ is a rainbow cycle through $t$, and $z_i=c_{z_i}$ is a witness (Lean `solvable_of_circuit`).
   - Then $x=\alpha+Nz$.
4. Consequently:
$$\mathrm P=\mathrm{NP}\iff\text{PMLMP}\in\mathrm P.$$
   Let *Bordered Pfaffian Rank Minimisation* (BPRM) mean: output a maximum packing $J$ minimising $\operatorname{rank}B_J$ over the T369 instance class. Then
$$\mathrm P=\mathrm{NP}\iff\text{BPRM}\in\mathrm{FP}.$$
   - ($\Leftarrow$) Compare the output rank with $\operatorname{rank}T_J$ to decide SAT.
   - ($\Rightarrow$) Search-to-decision self-reduction for the NP problem PMLMP: at most $|E|$ oracle calls, each fixing one line. If the answer is no, the all-dummy packing is optimal.

**What is not claimed.**
- No polynomial algorithm for PMLMP or BPRM; the equivalences say exactly that such an algorithm is P = NP.
- The parity embedding 10.6ze, $\operatorname{rank}T_J=2k$, evenness of alternating rank, and all statements about P, NP and FP are not machine-checked.

Clay $\mathrm P=\mathrm{NP}$ remains open, not refuted.

**Addendum to §10.5g (2026-12-08): further machine checks and the status of MI-21′.**

The following are machine-checked in `lean/T369_MI21.lean` (no `sorry`; axioms ⊆ {propext, Classical.choice, Quot.sound}):
- `span_embed_iff`: $(a,0)\in\operatorname{span}(\iota_1S\cup\iota_2W)\iff a\in\operatorname{span}S$. This is the exact span preservation of Proposition 10.6ze.
- `f2_span_subset_sum`: over $\mathbb F_2$, span membership is a subset sum.
- `cycle_of_span`: $a_t\in\operatorname{span}\{a_e:e\in R\}$ gives a zero-sum set $S\cup\{t\}$ with $S\subseteq R$. For rainbow $R$, `T369.solvable_of_circuit` turns it into a witness. The cost is one Gaussian elimination, $O((n+m)^3)$ (paper).
- `rounds_le`, `total_work`: if every productive round lowers $n$, there are at most $n_0$ rounds, and the work is $\le n_0W+E$, with failed attempts counted in $W$.
- `amortised_work`: the telescoping of V17 Theorem 11.5, under its stated premise.

Still paper-only:
- the exact dichotomy $\{2k,2k+2\}$ (evenness of alternating rank and $\operatorname{rank}T_J=2k$);
- independence of parity families $\Leftrightarrow$ rainbow independence;
- the exchange sequence of length $\le2k$ (replace real elements by dummies colour by colour, then insert the target);
- all statements about P, NP and FP.

**Status of MI-21′: OFFEN.**
- Monotonicity and strict lexicographic decrease of $\Phi=(\nu^*,h,n)$, $\le n$ productive rounds and polynomial reduction work $O(N^{c+3})$ are proved (T363 §23.20(5), §23.21(3); descent arithmetic now in Lean).
- The **coverage** step is not discharged by any existing argument. It requires that every blocked residual with $\nu^*=\omega(\log N)$ admits a polynomially findable equisatisfiable step.
  - T363 §20.4: one-direction retraction does not suffice.
  - T363 §23.2: implied-consequence operators stop at $\operatorname{aff}(\mathrm{Sol})$.
  - T363 §23.10: certification is equivalent to SAT.
  - T363 §23.21(3): the blocked residual is the only open step.
- Hence MI-21′ is not formalised as a theorem, and no conditional result is reported as a proof.
- The implication "MI-21′ $\Rightarrow$ (P = NP $\iff$ PMLMP $\in$ P $\iff$ BPRM $\in$ FP)" has no content beyond Theorem 10.6zf: its consequent holds unconditionally there. The substantive implication MI-21′ (with polynomial bounds) $\Rightarrow$ P = NP is the paper argument of T363 §20.5/§21.8.

### 10.6. Constructive gluing on a shared interface

Independence is not necessary for efficient gluing. Suppose two children have disjoint private variables and shared variables $y\in\mathbb F_2^s$. For each child suppose that one has obtained an affine family $C_i=\{y:M_i y=b_i\}$ of *attainable* boundary words, and a section returning a child witness for every word in $C_i$. The family may be strictly smaller than the complete attainable boundary relation.

**Theorem 10.7 (Affine-section gluing).** If the stacked system is consistent, a global witness is constructed by a single Gaussian solve and one call to each section. If both families are nonempty and the row spans intersect trivially, the stacked system is always consistent.

*Proof.* Reduce each system to independent rows. Trivial intersection makes the stacked rows independent and hence their map onto the right-hand-side space surjective. In the general consistent case, choose any solution $y$ of the stack. Both sections produce compatible child witnesses with this same boundary value; their private variables are disjoint, so their union satisfies all factors. ∎

If the supplied attainable families are the exact boundary relations $C_i=r_i+U_i$, compatibility is equivalent to $r_1+r_2\in U_1+U_2$. With basis matrices $B_i$ for $U_i$, solve $[B_1\ B_2](x_1,x_2)^{\mathsf T}=r_1+r_2$ and set $y=r_1+B_1x_1$. With $s$ boundary bits and $b=\dim U_1+\dim U_2\le2s$, the dense consistency and particular-solution work is $O(sb\min(s,b)+s(b+1)+b^2)$ elementary binary operations, hence $O((s+1)^3)$, plus the charged preparation and execution of both lifts. Exactness of the relations makes this a complete intersection-based decision test; for inner families only a successful intersection gives a witness. Neither case enumerates the $2^s$ possible boundary words.

For linear child equations $Au+By=c$, where $u$ denotes the private coordinates, take a matrix $H$ whose columns span $\ker A^\top$. The entire attainable boundary is exactly $H^\top By=H^\top c$, and a section is given by solving $Au=c-By$ in a precomputed echelon form. Thus arbitrarily large linear interfaces, containing up to $2^s$ feasible words, can be merged without listing them. A supplied tree of such linear summaries can be evaluated upward by eliminating private variables and downward by lifting one common boundary word. Compress each retained system to independent rows after testing consistency. With $b$ nodes, at most $L$ variables and equations per compressed node, and dense elimination, a safe $O(bL^3)$ field-operation bound pays for upward and downward linear computations. When preceding nonlinear contractions are used, they must preserve the retained boundary pointwise or have a certified compatibility map.

An outer affine hull is not an attainable inner family. If the chosen affine sections do not meet, another pair of attainable words can still work. Two nonempty one-bit child relations supported on $\{0\}$ and $\{1\}$ need not have any common boundary. This fact limits the indicated gluing rule; it does not require that a general witness algorithm ever construct such a pair of summaries. The exact syndrome representation, polar reduction, direct selection of a certified witness and alternative representations remain available routes.

**Corollary 10.7a (Recursive attainable affine relations).** Let a supplied finite binary decomposition tree specify the shared variables and retained outer boundary at every node. Suppose each leaf carries an affine subset of its attainable boundary relation and a section defined on every point of that subset. At an internal node form the join of the two supplied child relations on their common coordinates, and project onto its retained boundary. The result is either empty or an attainable affine subset, with a section obtained by solving for the eliminated coordinates and applying both child sections. The intersection and projection of affine systems are computed by elimination, not enumeration. With explicit systems of total local dimension at most $L$ after compression at each node, a conservative $O((L+1)^3)$ binary-operation bound per node pays for the upward summary and downward linear solve; add the costs of constructing the leaf sections and of evaluating them once. If all leaf relations are exact and the tree retains every coordinate still used outside a subtree, the propagated summaries are exact and root emptiness is a complete decision test. Otherwise only a successfully lifted root point gives a witness; an empty inner summary does not prove infeasibility.

*Proof.* The joint child relation is defined by stacking their affine equations in common coordinates, with consistency checked on the joint system. Projection eliminates private coordinates via row reduction. Fixing an attainable projected point gives a consistent linear system for the eliminated values, hence compatible child boundary points and witnesses. Induction proves the claim; exactness in the stated case follows from the exact relational join and projection identities. ∎

For outer affine supersets the sound implication is dual: disjoint outer supersets certify an empty intersection of the actual relations. A nonempty intersection of outer supersets alone neither proves nor disproves the existence of an attainable common point. For example, a single Exact-One clause has hull-exact parity space $x+y+z=1$ because its three allowed singleton words affinely span that plane. Yet its boundary relation is not affine: the fourth point $111$ is in the hull and has no lift. The attainable set and the affine hull must not be identified. In the one-hole case of Theorem 10.4, any supplied affine hyperplane coset of the sum space avoiding the excluded point is a liftable inner family. Such a restriction is useful when it meets the other child, but it need not describe every attainable word.

### 10.7. Exact fibre avoidance and a stronger saturation certificate

The constructive compensation and lifting theorems of this section can be instantiated more strongly than by applying a single global residual evaluator. We now construct an exact hierarchical evaluator whose work is charged to the remaining nonlinear interfaces, and strengthen the local saturation certificate. The input of this construction is the paired-port syndrome system of Proposition 10.0. The new forest certificate, compensation schedule and hierarchical join bounds are deterministic paper derivations; their validity does not rely on a new experiment or a class-collapse assumption.

Let $A_i=a_i+U_i$ be affine cosets in a binary vector space $V$, with allowed set $S_i=A_i$ or $S_i=A_i\setminus\{p_i\}$, where $p_i\in A_i$. Empty sets are rejected immediately. These descriptions include every initial local syndrome set: a singleton or two-point set is affine, and every three-point set is a two-dimensional affine plane with one point removed. Write $a=\sum_i a_i$, $U=\sum_i U_i$, and

$$L:\bigoplus_i U_i\to U,\qquad L(u_1,\ldots,u_m)=\sum_i u_i,\qquad K=\ker L.$$

For $t\in a+U$, the unrestricted decompositions of $t$ form an affine fibre $\mathcal F_t$ of direction $K$. Write $I$ for the indices with a forbidden point, $E_i$ for the event that the $i$-th contribution equals $p_i$, and $r_i=\dim\pi_i(K)$. Probabilities below refer to the uniform distribution on the finite fibre. In particular $\Pr(E_i)$ is zero or $2^{-r_i}$. For a pair of holes put $r_{ij}=\dim(\pi_i,\pi_j)(K)$. The probability $\Pr(E_i\cap E_j)$ is zero or $2^{-r_{ij}}$, obtained by testing consistency of the two coordinate conditions. These claims follow because every nonempty fibre of a linear map of rank $r$ on $K$ has $2^{\dim K-r}$ points.

**Theorem 10.8 (Forest-corrected constructive fibre saturation).** Let $G=(I,T)$ be any forest on the forbidden indices. Define

$$B_G(t)=\sum_{i\in I}\Pr(E_i)-\sum_{ij\in T}\Pr(E_i\cap E_j).$$

If $B_G(t)<1$, the target $t$ has an allowed decomposition, constructible by Gaussian elimination and successive binary choices in polynomial work. In particular, if $\mathcal J\subseteq\binom I2$ consists of pairs for which $(\pi_i,\pi_j)(K)=U_i\oplus U_j$, and $T\subseteq\mathcal J$ is any forest, then

$$\boxed{\sum_{i\in I}2^{-r_i}-\sum_{ij\in T}2^{-r_{ij}}<1\quad\Longrightarrow\quad\sum_i S_i=a+U.}$$

This second condition is independent of the target and supplies a constructive section of the entire sum coset.

*Proof.* For any decomposition let $J\subseteq I$ be its violated holes. The induced subgraph of a forest on $J$ is a forest. Thus $|J|-|T[J]|$ is the number of its connected components, zero for $J=\varnothing$ and at least one otherwise. Pointwise,

$$\mathbf1_{J\ne\varnothing}\le |J|-|T[J]|.$$

Taking expectations gives $\Pr(\bigcup_i E_i)\le B_G(t)$. A strict bound below one establishes a feasible decomposition. To construct one, parameterise $\mathcal F_t$ by a basis of $K$. The conditional expectation of the same integer component count is computed at each prefix from the single and paired linear constraints. It is the average of its conditional values after either value of the next parameter bit. Choose a value with conditional expectation no larger than the current one. At the final parameter vector the component count is a nonnegative integer strictly below one, hence zero. No hole is violated.

For a pair in $\mathcal J$, both forbidden coordinates can be prescribed in every fibre: starting from any unrestricted decomposition, surjectivity of the pair projection supplies the required adjustment. Its joint event therefore has probability exactly $2^{-r_{ij}}$ for every $t$. Individual probabilities are bounded above by $2^{-r_i}$. The displayed uniform condition implies $B_G(t)<1$ for every $t\in a+U$. All allowed sums belong to $a+U$, proving equality and the section assertion. ∎

The empty forest recovers the first-order kernel-fibre certificate (Theorem 10.5). The probability bound is the classical Hunter tree bound [Hun76], and the constructive choice uses conditional expectations [Rag88]; here both are specialised to the rank-computable affine fibre. A maximum-weight spanning forest, with edge weight $\Pr(E_i\cap E_j)$ for a fixed target, minimises this particular upper bound among forests. For a uniform certificate use only guaranteed compatible edges $\mathcal J$ with weight $2^{-r_{ij}}$. All weights are dyadic rationals of polynomial bit length; standard greedy edge selection with cycle tests suffices. For $Q=\max(2,\dim V,\sum_i\dim U_i,m)$, a conservative $O(Q^6)$ elementary bit-work allowance pays for all $O(m^2)$ rank tests, forest construction and the at most $\dim K$ conditional choices, each using at most $2m$ linear systems of dimension $O(Q)$. All steps use polynomial storage. No positivity test is treated as complete: if the inequality fails, another exact evaluator is used.

**Example 10.9 (Strict improvement over the global first-order test).** In $V=\mathbb F_2^2\oplus\mathbb F_2^2$, put

$$U_1=\{(x,0)\},\quad U_2=\{(0,x)\},\quad U_3=\{(x,x)\},\quad U_4=\{(x,Jx)\},\qquad J=\begin{pmatrix}0&1\\1&1\end{pmatrix},$$

where $x\in\mathbb F_2^2$. Both $J$ and $J-I$ are invertible. The four planes have pairwise zero intersection and every two span $V$. Remove an arbitrary point from each plane. The sum-map kernel projects surjectively to each pair of planes, because the two remaining planes span $V$. Hence $r_i=2$ and $r_{ij}=4$. The original global first-order sum is $4/4=1$ and does not certify saturation. Any spanning tree gives the strict corrected bound $1-3/16=13/16$. The sum therefore fills $V$, with a polynomial section, for every choice of removed points. This example distinguishes the two *global tests*; the earlier certificate can also solve it by first extracting a suitable three-plane subgroup.

### 10.8. Exact symbolic absorption before and inside the decomposition

**Lemma 10.10 (Two-block compensation and quotient closure).** For nonempty one-hole cosets $A=(a+U)\setminus\{p\}$ and $B=(b+W)\setminus\{q\}$, put $d=\dim(U\cap W)$. If $d\ge2$, their sum is the full coset $a+b+U+W$. If $d=1$ with $U\cap W=\{0,e\}$, their sum is the same coset with the single point $p+q+e$ removed. If $d=0$, a target has a unique unrestricted pair and the two exclusions must in general be retained. Two full cosets always sum to a full coset; a full coset and a one-hole coset sum to a full coset when $d\ge1$.

*Proof.* Every unrestricted pair giving a target has the form $(x_0+u,y_0+u)$ for $u\in U\cap W$. At most two parameters are forbidden. For $d\ge2$ three distinct candidate shifts suffice to find an allowed pair. For $d=1$ both candidates are forbidden exactly when they are $(p,q+e)$ and $(p+e,q)$, giving the excluded target. The remaining cases follow by counting the zero or one exclusions. All lifts require a linear solve and at most three candidate checks. ∎

This is the one-hole law of Theorem 10.2, now used together with the forest certificate. If a full coset $a+W$ is absorbed, quotient the remaining problem by $W$ and shift the target by $a$. A projected one-hole coset becomes full if the quotient map has a nonzero kernel on its direction space; otherwise the excluded point projects to a single excluded point. A full coset remains full. These statements follow from the exact fibre cardinality. A lifted solution of the quotient determines a required value of the removed coset, which its section reconstructs. The same applies to a full coset established by Theorem 10.8, so that no enumeration of its $2^{\dim W}$ values is needed.

**Corollary 10.11 (Polynomial compensation schedule).** On an explicitly given list of $m$ blocks, scan for absorbable full cosets, mergeable pairs and forest-certified full sums. The last scan may test the whole list and every subgroup of at most a fixed integer $h_0\ge2$ (and any supplied polynomial-size list of further groups). After a successful absorption or merge, restart the scan. Use a fixed order of candidates and keep a reverse reconstruction record. Every success removes at least one block from the active list: merge at least two blocks, or absorb one or more blocks as a full coset. Thus at most $m$ successes and one final unsuccessful sweep occur. The sum of the active block direction dimensions never increases under a merge or quotient; initially it is at most $2m$. All rank calculations, scans and stored linear sections therefore have polynomial work and space for fixed $h_0$, provided any additional candidate list is supplied as part of the explicit input or generated within the charged polynomial budget. Reverse reconstruction is polynomial as each removed or merged block is visited once, with its local section evaluated once. This schedule requires no assumption that a merge will always be possible. It produces an exact compensated residual, not an outer approximation.

### 10.9. Target-restricted hierarchical interfaces

After compensation, translate each remaining nonempty set to contain zero, adjusting the target $t$ by the sum of the offsets. This is possible in polynomial work for the full and one-hole descriptions. Let $J$ be the set of blocks and let $U_X=\sum_{i\in X}\operatorname{span}(S_i)$ for $X\subseteq J$. If $t\notin U_J$, reject. For every $X$ define the affine compatibility space

$$B_X=U_X\cap(t+U_{J\setminus X}),\qquad W_X=U_X\cap U_{J\setminus X},$$

$$b_X=\dim W_X=\dim U_X+\dim U_{J\setminus X}-\dim U_J.$$

Each $B_X$ is nonempty because $t\in U_J$, is a coset of $W_X$, and has exactly $2^{b_X}$ points. All these spaces and bases can be constructed by elimination in polynomial work for a finite binary decomposition tree with $O(m)$ nodes, either supplied or constructed by a fixed deterministic rule. The complexity theorem below is for the tree actually used, not for an uncharged search for an optimal tree. For a fixed width, [JKO21] constructs a suitable subspace-arrangement decomposition if one exists; the end-to-end implication is stated in Corollary 13.1.

Define the exact restricted attainable set

$$D_X=B_X\cap\sum_{i\in X} S_i.$$

At the root, $B_J=\{t\}$ and $D_J\ne\varnothing$ is exactly the original feasibility condition.

**Theorem 10.12 (Exact target-restricted reconstruction).** For an internal node $X=X_1\sqcup X_2$,

$$\boxed{D_X=(D_{X_1}+D_{X_2})\cap B_X.}$$

*Proof.* The forward inclusion of the right-hand side in the left-hand side is immediate. Conversely, let $y\in D_X$, with $y=y_1+y_2$ for attainable child sums. Because $y\in B_X$, $t+y\in U_{J\setminus X}$. Hence $t+y_1=y_2+(t+y)\in U_{J\setminus X_1}$, and likewise $t+y_2\in U_{J\setminus X_2}$. The child sums are in their own compatibility spaces and are attainable, proving the reverse inclusion. ∎

This restriction is essential. It does not assert that all local words are attainable, or that each compatible point extends to the rest of the instance. It retains precisely the attainable partial sums that have not already been excluded by the linear span of the outside factors. The exact recurrence supplies completeness only at the root. A root witness is reconstructed by selecting an actual pair of child values at each visited internal node and lifting at the leaves, not by solving the original NP-complete instance a second time.

### 10.10. Fourier composition on the common directions only

Let an internal node have child compatibility dimensions $b_1,b_2$ and parent dimension $b_0$. Write $B_i=c_i+W_i$ for $i=0,1,2$ and put

$$K_{12}=W_1\cap W_2,\quad k=\dim K_{12},\quad j=\dim(W_0\cap K_{12}).$$

Choose a basis of $K_{12}$, and partition the child compatibility spaces into its cosets. A pair of child cosets contributes to a single coset of $K_{12}$ in $B_1+B_2$. Distinct pairs contribute to distinct such cosets: equality of their sum cosets implies that the two differences in the child direction spaces agree modulo $K_{12}$, hence both differences are in $K_{12}$. There are at most $2^{b_1+b_2-2k}$ child-coset pairs. At most $2^{b_0-j}$ of them can be relevant to the parent, since the image of $B_0$ modulo $K_{12}$ has that cardinality.

**Theorem 10.13 (Rank-sensitive exact Fourier join).** Suppose $D_{X_1},D_{X_2}$ are represented by Boolean membership tables on their respective compatibility cosets. With

$$e_X=\min\{b_0-j+k,\ b_1+b_2-k\},$$

the entire parent table can be computed exactly using

$$\boxed{O^*\bigl(2^{b_0}+2^{b_1}+2^{b_2}+2^{e_X}\bigr)}$$

bit work and $O^*(2^{b_0}+2^{b_1}+2^{b_2})$ bits of space, where $O^*$ hides a fixed polynomial in the explicit original input size. A required parent value can subsequently be lifted to a child pair in $O^*(2^k)$ work.

*Proof.* In each relevant pair of child cosets choose representatives $x_0,y_0$. Let $f(u)$ and $g(u)$ be the two membership indicators for $x_0+u$ and $y_0+u$, respectively, with $u\in K_{12}\cong\mathbb F_2^k$. For a candidate sum $x_0+y_0+v$ the exact number of child pairs is

$$h(v)=\sum_{u\in\mathbb F_2^k} f(u)g(v+u).$$

The Walsh transform is $\widehat f(\xi)=\sum_u(-1)^{\xi\cdot u}f(u)$, with the analogous definition for $g$. Substituting $v=u+w$ in the double sum gives $\widehat h(\xi)=\widehat f(\xi)\widehat g(\xi)$; character orthogonality gives the inverse with factor $2^{-k}$. The recursive butterfly transforms require $O((k+1)2^k)$ integer operations. The two forward transforms have magnitude at most $2^k$, their products at most $2^{2k}$, and inverse unnormalised intermediate sums at most $2^{3k}$. Thus all integers have $O(k+1)$ bits, and exact integer arithmetic introduces only polynomial factors. Mark a parent point if its count is positive and it lies in $B_0$.

Either enumerate the parent compatibility points, collecting their relevant child-coset pairs by linear solves, or enumerate all child-coset pairs. Execute the cheaper schedule using the explicit rank bounds. The number of transforms is at most $\min(2^{b_0-j},2^{b_1+b_2-2k})$, so their work has exponent $e_X$. The table construction and all marking, addressing, and coordinate changes cost the three additional table-size terms plus a polynomial factor per processed entry. One transform workspace, of size $O^*(2^k)$, can be reused. A required parent value has at most $2^k$ possible unrestricted pairs in its unique child-coset pair, and at least one valid pair when its stored count is positive. Enumerate these common directions until both child membership tests succeed. This does not require storing all pairs or solving the original system again. ∎

**Corollary 10.14 (Uniform improvement in the tabular interface exponent).** If $b=\max_X b_X$ over the tree, then $e_X\le\min(b+k,2b-k)\le3b/2$. Consequently the entire tabular tree, with single-witness reconstruction, costs

$$\boxed{O^*(2^{3b/2})}$$

bit work and $O^*(2^b)$ bits of storage. The hidden polynomial includes the $O(m)$ tree nodes and the polynomial preprocessing. This improves the naive all-pairs $O^*(4^b)$ schedule on the same supplied tree; compare the established transform-based join techniques of [vR20, vR21]. It is not a lower bound, nor a claim that arbitrary residuals have logarithmic width. The sharper per-node bound of Theorem 10.13 is retained whenever interface ranks are uneven.

### 10.11. Local symbolic sections and an additive hybrid reconstruction theorem

The remaining nonlinear tree need not be entirely tabular. At any node $X$, a full or one-hole description of $\sum_{i\in X} S_i$ immediately gives a full, one-hole, or empty description of $D_X$ by intersecting with $B_X$. A full sum can be certified by the forest rule, a full-coset absorption, or a recursively verified chain of one-hole merges. If the intersection contains the excluded point, delete it; otherwise there is no hole in the intersection. A section for the untrimmed sum is also a section on this intersection. Such a node can be retained as a single symbolic leaf, however large $b_X$ is. Its stored section returns the actual choices in the original blocks of $X$ for any allowed target. This does not replace an attainable set by its affine hull.

More generally, on a group $X$ one may evaluate membership in $D_X$ at a specified boundary point by solving the corresponding local paired-port system. The unrestricted sum condition is one affine linear equation in the port coordinates together with the local three-way constraints. This allows the bounded-rank method, independent-transversal reduction, product-plane method and direct reconstruction to be invoked on a local group when their hypotheses and actual costs hold. Full and one-hole blocks of larger dimension must be kept in their exact symbolic form or explicitly encoded with their exclusions; they must not be passed to a three-point solver as if they were still three-point sets.

**Theorem 10.15 (Additive compensated reconstruction on a hybrid tree).** Start with a Positive Exact-One instance, apply polynomial-work certified preprocessing, form the exact syndrome representation and apply Corollary 10.11. Take an explicit binary tree on the remaining blocks. At a node first attempt the polynomial-cost exact symbolic compensation tests above, including the uniform forest certificate for the subgroup and the shared-direction full-or-one-hole characterisation of Theorem 10.4; if one supplies an exact full or one-hole description, stop descending into that node and retain its section. Otherwise split, or at a chosen terminal group build the exact compatibility table by an available total local evaluator. At a binary join use Theorem 10.13, enumerating a symbolic child only when needed by that join. A symbolic root is tested at $t$ directly.

Let $\mathcal I$ be the internal nodes actually requiring a tabular join, $\mathcal L$ the terminal groups requiring a table, and $P(N)$ a fixed polynomial dominating the charged preprocessing, polynomial scans, all section storage and single evaluations, and the final affine lift. For $X\in\mathcal L$, let $A_X$ bound the work of exact local membership evaluation at every point of $B_X$, including representation construction. Then the complete algorithm has work bounded by

$$\boxed{P(N)+\sum_{X\in\mathcal L} O^*(2^{b_X} A_X)+\sum_{X\in\mathcal I}O^*\bigl(2^{b_X}+2^{b_{X_1}}+2^{b_{X_2}}+2^{e_X}\bigr).}$$

For a table leaf consisting of a single original three-point block, $A_X=\operatorname{poly}(N)$; for a certified symbolic leaf that is not materialised there is no table term. If local evaluators are used on larger groups, their stated work and representation costs are charged rather than presumed polynomial. If all selected terminal evaluators are total and exact, the entire tree is exact and produces one witness on every satisfiable input. For polynomial-size trees and polynomially accessible sections, the bound is polynomial whenever the materialised boundary dimensions and join exponents are $O(\log N)$ and all charged local membership costs are polynomial. No bound on a symbolic, unmaterialised boundary dimension is required.

*Proof.* Soundness and completeness of the initial reductions follow from their sections and existential equivalences. The compensated residual is exactly equivalent by Corollary 10.11. A stopped symbolic node represents the exact attainable set on its boundary by the construction above. All other leaves represent that set by exact membership evaluation, and Theorem 10.12 inductively proves correctness at every tabular join. At the root test membership of $t$. If it is attainable, follow one actual decomposition down the retained tree. At tabular joins Theorem 10.13 charges a single lift to the already included child-table terms because $k\le b_1,b_2$. For a symbolic leaf, call its stored section once. At a tabular leaf, repeat its local evaluator in witness mode once (or use its stored witness); if decision and reconstruction costs differ, define $A_X$ to include both. The reverse compensation and initial affine solve recover the original assignment. Each visited node contributes its own cost exactly once; there is no product of the state counts of different nodes. If every representation test fails, the tree of individual blocks and the exact tabular recurrence remain a total fallback. The displayed sum follows. ∎

The theorem changes the scope of the previous uniform width bound. A single high-dimensional symbolic group can coexist with arbitrarily many narrow nonlinear joins. The algorithm charges the latter rather than the largest dimension occurring anywhere in the original graph. On independent components the total work is the sum of their local costs. In particular, one may use different terminal representations on different components without enumerating their Cartesian product. This is a concrete compositional improvement, not an assertion that the polynomial-time classes exhaust all instances.

### 10.12. Constructive potential and the polynomial regime of the combined theorem

There are now two distinct kinds of progress: (i) certified polynomial-work operations that delete a block, merge a nontrivial group or eliminate an explicitly represented free coordinate, and (ii) exact compatibility evaluations whose costs are bounded by Theorem 10.15. For the compensation stage alone take $u$ equal to the current number of active blocks, $\Psi=0$, and $Q(N)$ an upper bound on one full polynomial candidate scan, its successful operation, and its later lift. Charge the final unsuccessful sweep separately. Each success decreases $u$ by at least one, so the amortised conservation inequality of §12.4 yields a bound $Q(N)m$ plus the final sweep. This potential is explicitly bounded by the input, rather than defined from the unknown remaining execution. For coordinate contraction use the analogous free-coordinate measure only on rounds that actually eliminate a coordinate; charge certificate discovery and failed searches. The terminal table terms are *not* hidden in either potential.

A deterministic total witness evaluator follows by composing this schedule with the exact hybrid tree. For a fixed finite collection of explicitly constructible trees, or of other exact reconstruction methods with known upper clocks, interleave their elementary computations, returning the first verified witness. A sound UNSAT result from a complete exact evaluator also terminates the search. With a fixed collection and fair round-robin scheduling, the work is bounded by a fixed polynomial simulation overhead times the minimum actual completion time; for polynomially many uniformly generated schedules the same assertion holds with polynomial scheduling overhead. This allows a local exact method to replace a poor global parameter bound without identifying in advance the fastest method. The construction of any supplied tree or certificate must still be paid for.

The combined theorem supplies a uniform exact procedure, explicit lifting and constructive polynomial-time subclasses including high-dimensional affine or punctured interfaces together with narrow nonlinear joins. It strengthens the direct reconstruction route independently of any sparse-language hypothesis. The remaining universal assertion, if one pursues this particular route to $P=NP$, would be a fixed polynomial bound on successful actual work for *every* satisfiable input (or another sufficient argument establishing the class equality). The structural certificates, the forest inequality, and the rank-sensitive table bound do not themselves prove that assertion. Neither their failure nor a large value of a displayed upper bound proves a computational lower bound. No class equality is claimed without the corresponding mathematical inference.

## 11. Structural complexity is not computational necessity

A structural lower bound is a theorem about a precisely defined mathematical representation or proof system. It becomes a running-time lower bound only if the algorithm must construct, enumerate or otherwise pay for an object of that representation. We give explicit infinite families separating several such quantities from one-witness construction, and in some cases even from exact counting. These results do not contradict the original structural lower bounds; they refute stronger inferences drawn from them.

### 11.1. Exponential cut rank and exponential solution sets

Let $F_m(x,y)=\bigwedge_{i=1}^m(x_i\lor y_i)$ on $2m$ distinct bits. Across the $x|y$ cut its Boolean truth matrix over the rationals is

$$M=\begin{pmatrix}0&1\\1&1\end{pmatrix}^{\otimes m}.$$

The local matrix is invertible, so $\operatorname{rank}M=2^m$. Nevertheless the count is exactly $3^m$, and a witness is $x_i=1,y_i=0$. Repeated multiplication by three computes the count in $O(m^2)$ elementary bit operations, since the current integer has $O(m)$ bits. Each individual multiplication by three uses one shift and addition. More generally, $m$ disjoint clauses of arity $k$ with one forbidden Boolean word and $n-mk$ unused variables have

$$\#F=2^{n-mk}(2^k-1)^m.$$

For fixed $k$, the count has at most $n+1$ bits and can be evaluated in $O(mn+n)$ bit operations. A witness requires one allowed word per block. The number of feasible assignments and the rank of the full truth matrix therefore do not by themselves determine the cost of the scalar count or the cost of writing one witness.

### 11.2. Exact affine covers of colourings

**Theorem 11.1 (Minimum affine cover).** For a nonempty connected three-colourable graph $G$, view its proper colourings as vectors over $\mathbb F_3$. The least number of affine spaces whose union is exactly the colouring set is

$$R_{\min}(G)=|\operatorname{Col}_3(G)|/3.$$

*Proof.* Every affine space in an exact cover is contained in the colouring set. The edge difference $c_u-c_v$ maps such a space to an affine subset of $\mathbb F_3$ avoiding zero; its image is necessarily a singleton. Fix a reference colouring. All points of the affine space have the same edge differences as that reference. Connectedness implies that every point differs from it by one global additive constant. Hence the space has at most three points. Conversely the translates by all three global constants form affine lines partitioning the colouring set. ∎

For the prism $G=C_{2r}\square K_2$, $r\ge2$, put $v=4r$. Fix one side of the bipartition to colour zero and independently choose colour one or two on every vertex of the other side. The $2^{v/2}$ resulting colourings are in different translation orbits because they agree on the fixed side. Thus $R_{\min}\ge2^{v/2}$, whereas a single colouring is computed by bipartition in $O(v+|E_G|)$ graph operations. This is an exponential lower bound on *exact affine covers* paired with an explicit cheap witness for the same family. It is not a lower bound on Boolean decision circuits or on alternative symbolic descriptions.

### 11.3. Exact-One prisms and cubic bipartite matchings

For even $r\ge4$, impose the two cyclic clause families

$$E(a_{i-1},a_i,c_i),\qquad E(b_{i-1},b_i,c_i),\qquad i\in\mathbb Z_r.$$

There are $3r$ variables and $2r$ clauses. The parity equations give $a_i+b_i=t$ independent of $i$, and $c_i=1+a_{i-1}+a_i$. The remaining exclusions are $a_{i-1}a_i=b_{i-1}b_i=0$. At $t=0$ the two sequences agree and $a$ is an independent set of the cycle. At $t=1$ the two complementary sequences alternate, giving two solutions with $c=0$. Therefore

$$\dim S=r+1,\qquad \#F=L_r+2,$$

where $L_r$ is the Lucas number counting independent sets of a cycle of length $r$. The parity rank is $2r-1$. The baseline solution $a=b=0,c=1$, the $r$ singleton independent-set solutions and one alternating solution give $r+1$ independent affine differences, so the root is hull-exact. There are $2r$ genuine codimension-two defects; the first union-bound estimate on the number of models is $2^{r+1}(1-r/2)$, which is nonpositive although the system is satisfiable. Disjoint pairs $(a_0,a_1),(a_2,a_3),\ldots$ give a maximum paired packing of size $r/2$, the dimension upper bound. An enumeration with $3^{r/2}$ choices is consequently unnecessary for this family.

On the subsequence $6\mid r$, restrict $t=0$ and every third $a_i$ to zero. There remain $r/3$ independent adjacent pairs, each allowing the three words $00,01,10$. Any affine subspace contained in their product projects onto at most two words per pair, and therefore contains at most $2^{r/3}$ points. The restricted set has $3^{r/3}$ points, proving a lower bound $(3/2)^{r/3}$ on an exact affine cover. Intersecting any full exact cover with the restriction gives a cover of this subset. Yet the baseline solution is explicit, and the occurrence-two matching method applies to the whole prism. These are binary Exact-One solution sets, not the ternary colourings of Theorem 11.1.

For another family, take a connected cubic bipartite graph on $2r$ vertices, one variable per edge and one Exact-One constraint per vertex. A satisfying assignment is a perfect matching. Hall's condition holds by regularity (count the edges from any subset of one side), and the classical bipartite matching algorithm [HK73] finds a witness in $O(r^{3/2})$ graph work. The binary incidence rank is $2r-1$ (the only dependence of rows on a connected graph is their all-ones sum), so its consistent parity space has dimension $r+1$.

The solution hull is the entire parity space. To see this, fix a perfect matching $M$. Contract its edges and orient each remaining edge from its left endpoint to its right endpoint in the contracted graph. The resulting directed multigraph is balanced (two incoming and two outgoing arcs at each vertex) and weakly connected. It is strongly connected: in its condensation a source component could not have outgoing arcs without violating balance. Its directed cycle circulations span the binary cycle space. Indeed lift a binary undirected circulation to a signed integer circulation by orienting its Eulerian components, add a sufficiently large multiple of the all-ones circulation to make it nonnegative, and decompose that circulation into directed cycles. The all-ones circulation also decomposes into directed cycles. Reducing the resulting integer linear combination modulo two gives the assertion. Each directed cycle corresponds to an alternating cycle in the original graph and hence a valid matching flip. Contraction of the matching preserves the cycle-space dimension $r+1$. The matching differences therefore span the tangent space.

If the original graph has girth $g$, every affine subset of its perfect matchings has size at most $2^{2r/g}$. A vertex projection of an affine subset lies in the three one-hot words, so it has at most two possible words. The varying edges form a subgraph of maximum degree two, and at every vertex touched by a varying edge exactly two incident edges can vary. Its components are cycles of length at least $g$, at most $2r/g$ of them. A perfect matching has at most two choices on each such cycle. By the classical cubic case of the regular-bipartite matching-count lower bound [Schrij98], the graph has at least $(4/3)^r$ perfect matchings. Thus an exact affine cover needs at least

$$\left(\frac43\,2^{-2/g}\right)^r$$

pieces; for $g\ge6$ the base is greater than one. This is an external counting theorem combined with the explicit affine-cover argument. Its conclusion does not make the construction of a matching difficult.

### 11.4. A hard compilation representation with a direct witness and an efficient prefix test

Let $G$ be a simple graph and set

$$H_G=\bigwedge_{uv\in E_G}E(z_u,z_v,s_{uv}).$$

**Theorem 11.2 (Compilation versus witness and extension).** Every such instance has the witness $z_v=0,s_{uv}=1$, constructible in $O(|V|+|E_G|)$ indexed graph operations. Every partial Boolean assignment to any of its original and slack variables can be tested for extendibility by a 2-SAT instance of size $O(|V|+|E_G|)$, with one witness recovered in the same graph-processing bound. On the bounded-degree expander family underlying the monotone graph-CNF lower bound of Bova, Capelli, Mengel and Slivovsky [BCMS14], every DNNF representing the whole Exact-One relation has size $2^{\Omega(|V|)}$.

*Proof.* Each clause is equivalent to $z_u z_v=0$ and $s_{uv}=1+z_u+z_v$. Clearing any vertex bit preserves the independent-set constraint; recompute the affected slack bits. This is a certified retraction to the displayed witness. For a fixed partial assignment, an unfixed slack bit merely imposes $\neg z_u\lor\neg z_v$. A fixed slack of zero imposes $z_u\oplus z_v=1$, expressible by two binary clauses. A fixed slack of one forces both endpoints zero. Insert all fixed vertex values as units. The resulting implication graph decides the 2-CNF and constructs a satisfying assignment via its strongly connected components; the unfixed slacks then have unique values. A prefix test does not require the complete relation to be compiled.

For the DNNF statement, existentially forget the slack variables. At OR gates forgetting distributes over the children; at a decomposable AND gate each forgotten variable occurs in at most one child, so forgetting distributes there as well. Replacing the relevant literals by true and retaining the connectives therefore yields a DNNF of no greater size for the projected relation. Complement the vertex literals to obtain $\bigwedge_{uv\in E_G}(x_u\lor x_v)$, to which the cited expander graph-CNF lower bound applies. ∎

If $G$ has a perfect matching, the sum of products on its matching edges has a polar matrix with invertible two-by-two off-diagonal blocks, achieving maximum possible polar rank. For a graph of minimum degree at least three, a direction meeting a vertex $v$ gives three independent polar derivative forms: for distinct neighbours $w_i$ the forms $e_{w_i}+d_{w_i}e_v$ are independent. Hence a degree-preserving non-affine pivot is unavailable in that direction by Theorem 9.6. A high polar rank and blocked pivot class therefore coexist with the direct retraction and prefix solver. This demonstrates genuine complementarity between transformations, not an inference that one of them must be complete.

### 11.5. Selector absorption and the avoided difficult branch

Let $H$ have positive ternary Exact-One clauses, with every original variable occurring. For each clause $E(x_j,y_j,z_j)$ introduce private $u_j,v_j$ and a shared $s,t$, using

$$E(x_j,y_j,u_j),\quad E(z_j,t,v_j),\quad E(u_j,v_j,0),\quad E(s,t,0).$$

The last clause need be present only once. A constant zero may be represented by a fixed gadget: $E(f,f,g)$ forces $f=0,g=1$ when repeated variables are allowed; its fixed auxiliary values add no multiplicity. The complement clauses give $t=1-s$ and $v_j=1-u_j$ in integer Boolean semantics. If $s=0$, the second clause forces $z_j=v_j=0$, the third then gives $u_j=1$, and the first forces $x_j=y_j=0$. If $s=1$, one has $t=0$, $u_j=z_j$, and the original clause is recovered. Each branch has a unique auxiliary extension for any admissible original assignment.

**Theorem 11.3 (Selector section).** With $Z(X)$ denoting that all original variables are zero, the projected relation is exactly

$$(\neg s\land Z(X))\lor(s\land H(X)).$$

In particular the closed gadget formula has $1+\#H$ solutions and has an explicit witness for every $H$:

$$(s,t,X,(u_j,v_j)_j)=(0,1,0,(1,0)_j).$$

The section is a constant retraction to a verified witness. Even when the selector bit is unmarked in the given normalised presentation, trying both literal values of each variable and propagating Exact-One constraints finds this point on the trial $t=1$. With occurrence lists, each propagation processes every occurrence at most constantly often, so $v$ trials of both signs cost $O(v(v+m))$ indexed operations for $v$ variables and $m$ gadget clauses. A supplied fixed constant gadget can be recognised or probed separately at polynomial cost. This does not claim recognition under arbitrary transformations that hide the gadget presentation.

Under an outside predicate $K(X)$, eliminating the selector gives the SAT bit

$$K(0)\lor\exists X\,(K(X)\land H(X)).$$

If $K(0)=1$, substitute zero and lift, bypassing the entire other branch. If $K(0)=0$, that simplification is invalid. The difficult branch has not been solved by the section: setting $s=1$ recovers $H$ itself. Even if a chosen proof system requires high-degree or large refutations of that branch, such a lower bound cannot force a witness algorithm to enter it. Similarly a procedure for finding a *second* witness of this gadget would decide whether $H$ is satisfiable, which is a different task from finding its first witness. This distinction is essential in any reconstruction framework.

### 11.6. Parity and quadratic forms: large dimension, simple evaluation

For a connected graph with $v$ vertices and $e$ edges, a binary Tseitin parity system assigns bits to edges and requires the incident XOR at each vertex to equal a prescribed charge. Its incidence rank is $v-1$, because the rows sum to zero and a spanning tree supplies $v-1$ independent incidence columns. The system is feasible exactly when the charges sum to zero. Gaussian elimination (or peeling a spanning tree) constructs a witness, and the count is $2^{e-v+1}$. On a cubic graph this exponent is $v/2+1$. A large affine solution space and large graph width are compatible with simple exact evaluation, including on expanders.

The quadratic $q(x,y)=\sum_{i=1}^s x_i y_i$ has nondegenerate polar form on $2s$ coordinates. Every affine slice on which it is affine has isotropic tangent space, of dimension at most $s$: if $U\subseteq U^\perp$, nondegeneracy gives $\dim U+\dim U^\perp=2s$. Covering the full domain by such slices therefore requires at least $2^s$ slices. Yet the zero count is

$$2^s+(2^s-1)2^{s-1}=2^{2s-1}+2^{s-1},$$

because $x=0$ allows all $y$ and every $x\ne0$ allows exactly half. One witness is immediate and the count is represented by $O(s)$ bits. Full linearisation of every domain point is unnecessary for this computation.

### 11.7. Exact syntax versus semantic simplification

For $m$ disjoint Exact-One triples, consider the particular projection implementation that forms the OR of the two literal substitutions at every elimination and shares only syntactically identical subexpressions, without constant folding. After all $3m$ variables have been substituted, every complete substitution survives as a subterm. Two distinct assignments give distinct syntax because each mentioned variable has an occurrence whose literal changes. Thus the raw DAG has at least $2^{3m}=8^m$ distinct fully substituted subterms, even with exact hash-consing.

Yet the same formula has $3^m$ witnesses and a direct linear-output witness. The semantic absorption identity $(A\lor B)(A\lor C)=A\lor BC$ is exact, but syntactic sharing alone does not ensure that its opportunities are found. In a dynamic DAG implementation the bookkeeping identity $S_{i+1}+D_i=S_i+C_i$ (old size plus creations minus deletions) counts actual structural updates; it is not an independent bound on $\sum_i C_i$. The counterexample isolates the unsimplified substitution implementation and is not a lower bound for all elimination procedures.

### 11.8. Quantitative comparison of the established separations

The following quantities refer to the **same family within each row**. A representation-specific lower bound remains valid even when a different witness algorithm avoids the representation.

| Family | Large or obstructed structural quantity | Actual constructive method and work |
|---|---|---|
| Repeated graph blow-up, Theorem 4.2 | $2^t v$ vertices, $\Theta(4^t)$ edge growth for nontrivial fixed $G$ | Succinct lexicographic specification; no general cheap evaluation claim |
| Bipartite 4-regular expanders, Theorem 4.1 | Realised interface $\ge 2^{\eta v/[15(1+\eta)]}/4$ at some cut of every full edge tree | Bipartition, $O(v+e)$ graph work |
| Connected chain $F_r$, Theorem 4.8 | $2^r$ optimal or $2^{2r}$ greedy global feature fibres | Two-state exact counting, $O(r^2)$ bits; linear-output witness |
| Disjoint binary clauses | Cut rank $2^m$, count $3^m$ | $O(m^2)$ bit counting; linear-output witness |
| Three-colouring prisms | Minimum affine cover $\ge 2^{v/2}$ | Linear graph-time witness |
| Even Exact-One prism | Packing $r/2$, affine cover $\ge(3/2)^{r/3}$ on stated subsequence, nonpositive first bound | Explicit witness or matching; Lucas count |
| Cubic bipartite matching | Cover $\ge((4/3)2^{-2/g})^r$ | $O(r^{3/2})$ graph work |
| $H_G$ expander encoding | DNNF $2^{\Omega(v)}$; maximum polar rank on perfect matching families | Direct retraction; 2-SAT prefix solver |
| Selector family | Refutation of the branch $s=1$ can inherit the embedded difficulty | Certified $s=0$ section; polynomial literal probing |
| Paired syndrome planes | Dual enumeration $2^{2r}$ | Exact absorption and local lifts |
| Shared-direction planes | Potentially exponentially many admissible sums | One Gaussian solve and one kernel adjustment |
| Nondegenerate quadratic | At least $2^s$ affine linearising slices | Exact zero count by one elementary formula |
| Raw syntactic projection | At least $8^m$ retained subterms | Direct disjoint-clause witness, without this projection |

These are separations between mathematical objects, representations, and computations. They are not counterexamples to the official statement of the P versus NP problem, to the NP-completeness of the full language, or to the external lower bounds themselves. They show why structural size alone cannot establish computational necessity.

### 11.9. Exact matching hulls after restrictions: constructive closure rather than affine inference

The regular bipartite family of §11.3 has an exact parity hull at the initial state. The following theorem extends that fact to an explicitly computable hull for arbitrary bipartite perfect-matching instances, including every feasible coordinate restriction of the original family. No assumption of regularity is needed. The affine span below is over the binary field, not the real affine hull of the matching polytope.

**Theorem 11.4 (Allowed-edge hull and constructive sections).** Let $G=(L\cup R,E)$ be a bipartite graph with a perfect matching $M$, let $x_M$ be its edge-incidence vector, and let $E^+$ be the set of edges that occur in at least one perfect matching. Write $A$ for the vertex-edge incidence matrix over $\mathbb F_2$. Then

$$\operatorname{aff}_{\mathbb F_2}\{x_{M'}:M'\text{ a perfect matching of }G\}=\{x:Ax=\mathbf1,\ x_e=0\ (e\notin E^+)\}.$$

A perfect matching and the set $E^+$ can be constructed in $O((|V|+|E|)\sqrt{|V|})$ indexed graph operations; after a matching is supplied, finding $E^+$ and giving the displayed equation description takes $O(|V|+|E|)$ graph operations. The cost of writing a dense matrix or a dense basis, if requested, is separate. The same description and constructive procedure apply after any partial assignment of edge coordinates, with fixed coordinates restored by lifting.

*Proof.* Contract each edge of $M$ and orient every nonmatching edge from the contracted pair containing its left endpoint to the pair containing its right endpoint. Retain the identity of every edge, including parallel edges when present. A directed cycle corresponds to an $M$-alternating cycle and can be flipped to give another perfect matching. Conversely the symmetric difference of any two perfect matchings is a union of alternating cycles. Thus an edge outside $M$ is allowed precisely when its directed arc has both endpoints in the same strongly connected component (and the arc therefore belongs to a directed cycle). Every matching edge is allowed. Computing the components and deleting crossing arcs is linear graph work.

We next establish the full affine-span claim, not just the set of individually possible coordinates. In each strongly connected component every directed arc lies on a directed cycle. The sum of one incidence circulation for a cycle containing each arc gives an integer circulation $w$ that is strictly positive on every arc. Any binary element of the undirected cycle space can be lifted to a signed integer circulation $z$: decompose the selected undirected even subgraph into closed walks, and assign each traversal a sign according to its direction. For a sufficiently large integer $a$, both $z+aw$ and $aw$ are nonnegative integral circulations. Each decomposes into directed cycles by repeatedly following positive-flow arcs until a cycle is encountered and subtracting a positive flow. Taking their difference and reducing modulo two proves that directed cycle vectors span the full binary cycle space within the component. This is a span argument only; the algorithm does not construct the potentially large circulation $w$.

Contracting the edges of $M$ identifies the binary cycle space of the allowed bipartite graph with that of the contracted directed graph with orientations forgotten. Indeed, the nonmatching coordinates determine the matching coordinates of a cycle vector by the even-incidence equations at the endpoints of every matching edge; the two determinations agree precisely when the contracted vertex has even incidence. Consequently every vector in $\ker A$ supported on $E^+$ is a binary sum of differences between $x_M$ and alternating-cycle flips of $x_M$. All such flips are actual perfect matchings. The reverse containment holds because all matching incidence vectors satisfy $Ax=\mathbf1$ and the forbidden coordinates vanish. Translating by $x_M$ gives the claimed equality.

For partial coordinate assignments, reject two prescribed selected edges with a common vertex. Delete prescribed zero edges, retain prescribed one edges, and delete their endpoints and all other edges incident to them. Solve the remaining bipartite matching problem. A perfect matching of the remaining graph extends by the prescribed selected edges and is equivalent to an extension of the partial assignment. Apply the hull identity in the remaining graph, then restore the fixed coordinates. The matching bound follows from Hopcroft–Karp [HK73]; the subsequent directed-component computation and restoration are linear. ∎

If the remaining allowed graph has $v_+$ vertices, $e_+$ edges and $c_+$ connected components, the exact hull dimension is $e_+-v_++c_+$; this follows from the spanning-forest rank of its binary incidence matrix. In particular, if the unrestricted remaining graph has $v,e,c$ respectively, the hull gap between its parity space and its solution hull is

$$g=(e-v+c)-(e_+-v+c_+)=e-e_++c-c_+,$$

where isolated vertices are counted consistently and a perfect matching exists. This gives a quantitative hull-gap formula without enumerating any matching. The cubic bipartite root case is recovered when every edge is allowed. This theorem replaces the need to prove that a particular phase-closure implementation remains hull-exact after coordinate commitments: a matching-based closure computes the exact hull by a different mechanism. It does not assert that the original phase-closure operator already performs this computation.

**Corollary 11.5 (A single arbitrary affine commitment on a matching family).** Given a perfect matching $M$ and a binary affine equation $a\cdot x=b$ on its edge coordinates, one can decide whether some perfect matching satisfies this equation and construct one, using $O(|V|+|E|)$ indexed graph operations in addition to the supplied matching. In particular, this works for the first general affine-factor commitment on a matching leaf even when it is not a coordinate commitment.

*Proof.* If $M$ already satisfies the equation, return it. Otherwise a matching with the desired value exists exactly when some $M$-alternating cycle has odd total coefficient: every matching difference is a disjoint union of such cycles. On the directed graph of contracted matching pairs used above, label an arc representing the nonmatching edge $(l,r)$ by $a_{(l,r)}+a_{e_l}$, where $e_l$ is the matching edge at its left endpoint. A directed cycle's label sum equals the change in $a\cdot x$ produced by flipping its alternating cycle.

Within each strongly connected component, choose one root $v$. Form the two-sheeted directed graph with states $(u,\epsilon)$ and arcs $(u,\epsilon)\to(w,\epsilon+\operatorname{label}(u,w))$. An odd directed closed walk exists if and only if $(v,1)$ is reachable from $(v,0)$. For necessity, any odd directed cycle in the component can be preceded by a path from $v$ and followed by a path back to $v$; either the resulting walk without the cycle or with it has odd parity. For sufficiency, any odd closed walk decomposes into directed simple cycles, at least one of which has odd parity. A reachability search and a stack-based cycle decomposition return such a cycle in linear work over the component. Flip its alternating cycle. Summing the two-sheeted searches over disjoint components is linear in the original graph size. If there is no odd cycle, all matching differences have even value and no matching satisfies the requested opposite bit. ∎

This statement is about one affine equation, not an arbitrary growing collection of affine equations. Multiple global parity restrictions need not leave an ordinary matching instance. For example, each three-parallel-edge perfect-matching gadget represents exactly one of three bits; identifying occurrence bits of distinct gadgets by binary affine equations reproduces arbitrary Positive Exact-One. Therefore closure of the matching algorithm under arbitrary affine restrictions is not a premise of the present result. Coordinate restrictions, in contrast, are closed under Theorem 11.4 at every step. This distinction resolves the structural issue raised by matching leaves without introducing a global hull-computation obligation.

### 11.9a. Recursive algebraic exchange under successive affine commitments

Corollary 11.5 absorbs one affine commitment on a matching family. This subsection absorbs an arbitrary sequence of affine commitments exactly, by quotient updates on the elementary components. It uses only Theorem 11.4, Corollary 11.5 and Proposition 12.3. The restricted solution family is not required to remain a matching family. It is represented as a matching family together with a linear label condition, and all genuinely nonlinear choices are isolated in components.

**Setting.**
- $G=(L\cup R,E)$ is bipartite with a perfect matching $M$, and $E^+$ is its set of allowed edges.
- The *elementary components* $C_1,\dots,C_s$ are the connected components of $(L\cup R,E^+)$.
- $Z_C$ is the binary cycle space of $C$.
- The commitments are $a\,x=b$ with $a\in\mathbb F_2^{k\times E}$. The target is $t=b+a\,x_M$.
- For a component $C$, define the *label space* $H_C=a(Z_C)$ and the *realisable set* $A_C=\{a(x_{M'}-x_M)|_C:\ M'\text{ a perfect matching}\}$.

**Lemma 11.5a (component product).** The perfect matchings of $G$ are exactly the unions of one perfect matching of each component, using allowed edges only. Hence
$$a(x_{M'}-x_M)=\sum_Ch_C,\quad h_C\in A_C,$$
and every such sum is realised. Moreover $0\in A_C\subseteq H_C$, and $\operatorname{span}A_C=H_C$.

*Proof.*
1. Every perfect matching uses only allowed edges. Its restriction to each component is a perfect matching of that component, since components are vertex-disjoint and cover all vertices.
2. Conversely, any union of component perfect matchings is a perfect matching of $G$.
3. The span statement is Theorem 11.4 applied to each component: matching differences span the cycle space of the allowed graph. $\square$

**Lemma 11.5b (line components are exact at zero evaluation cost).** If $\dim H_C\le1$, then $A_C=H_C$. If $H_C=\{0,h\}$, a matching realising $h$ is obtained by flipping one alternating cycle. That cycle is found by the two-sheeted search of Corollary 11.5 for any functional $\varphi$ with $\varphi(h)=1$, in $O(|C|)$.

*Proof.* Single alternating cycles realise their labels, and by Theorem 11.4 their labels span $H_C$. A spanning set of a line over $\mathbb F_2$ contains its generator (`line_realised`, `line_component_exact`). A cycle with odd $\varphi$-label has a label in $H_C$ with $\varphi$-value $1$, so its label is $h$. $\square$

**Definition 11.5c (certified components).** A component is *certified* if $A_C=H_C$ is known. Two sufficient certificates are available:
- $\dim H_C\le1$ (Lemma 11.5b);
- a basis of $H_C$ realised by pairwise vertex-disjoint alternating cycles. Flipping any subset of them realises every element; the formal statement is `closed_is_span`, since realisable labels of disjoint flips are closed under addition.

Let $S=\sum_{C\text{ certified}}H_C$. The remaining components are *genuine*.

**Theorem 11.5d (recursive algebraic exchange).** With the notation above:
1. *Exact criterion.* The commitments are satisfiable by a perfect matching if and only if there are $h_C\in A_C$ for the genuine components $C$ with
$$[t]=\sum_{C\text{ genuine}}[h_C]\quad\text{in }\mathbb F_2^k/S.$$
2. *No genuine components.* The instance is decided by one Gaussian elimination: it is feasible if and only if $t\in S$. A witness is obtained by at most $s$ disjoint cycle flips.
3. *Exact rejection.* If $t\notin\sum_CH_C$, the commitments are unsatisfiable. This is the affine-hull certificate of Theorem 11.4.
4. *Additive genuine residual.* Suppose the classes $[H_C]$ of the genuine components are independent in $\mathbb F_2^k/S$. Then $[t]$ decomposes uniquely as $\sum[t_C]$, and feasibility is the conjunction over genuine components of the local condition $[t_C]\in[A_C]$. Each local condition is decided by any exact evaluator on $C$ alone, and the total work is additive, as in Proposition 12.3. Otherwise the genuine components form a selection residual in the quotient, with option sets $[A_C]$. Theorems 10.6b and 10.6k–10.6o apply to it, with feasibility preserved.

*Proof.*
1. By Lemma 11.5a, feasibility means $t=\sum_Ch_C$ with $h_C\in A_C$. The certified part ranges over all of $S$, so this is equivalent to the quotient condition (`quotient_absorb`).
2. Item 2 is item 1 with no genuine terms, together with Lemma 11.5b and Definition 11.5c.
3. Item 3 follows from $A_C\subseteq H_C$.
4. For item 4, independence makes the decomposition of $[t]$ unique, so the components decouple. $\square$

**Theorem 11.5e (successive commitments: quotient updates, termination and cost).** Process the commitments one at a time. Fix a spanning forest of each component, with tree potentials. A new row $a_{k+1}$ is handled as follows:
1. *Label update.* Its values on all fundamental cycles are $a_{k+1}(f)+\mathrm{pot}(u)+\mathrm{pot}(w)$ for each non-tree edge $f=uw$. They are computed in $O(|E|)$ word operations. This appends one coordinate to every $H_C$.
2. *Classification and absorption.* For each component, a rank update decides whether $\dim H_C$ is unchanged or increases. Then:
   - a row that vanishes on all $Z_C$ is constant on the hull, and is absorbed after a consistency check against $M$;
   - a component whose dimension stays $\le1$ remains certified;
   - a component that passes from dimension $1$ to $2$ becomes genuine, unless a disjoint-cycle certificate is found;
   - $S$ and the quotient are updated by one Gaussian elimination.
3. *Coordinate commitments.* Rows $x_e=\beta$ are applied by the restriction of Theorem 11.4. This deletes or forces an edge, recomputes the allowed edges and components, and repairs $M$ by one alternating path or cycle. It is linear work after the initial matching.
4. *Termination and work.* Every commitment is processed exactly once. The total work for $k$ commitments is
$$O\bigl(\sqrt{|V|}\,|E|+k\,|E|+k^2\,|E|+k^3\bigr),$$
consisting of the initial matching, the label updates, the rank updates over all components (since $\sum_C\dim Z_C\le|E|$), and the final quotient solve. Witness lifting costs $O(|E|)$ per flipped cycle, plus the restoration of fixed coordinates.

*Proof.*
1. Item 1: the label of a fundamental cycle is the sum of $a_{k+1}$ over its edges, which the potentials compute by telescoping.
2. Item 2: Theorem 11.5d is applied to the updated label spaces.
3. Item 3: Theorem 11.4 is closed under coordinate restriction.
4. The cost bound sums these steps. $\square$

**Corollary 11.5f (composition with the integrated algorithm).** At a matching leaf of the reduction of §12, apply Theorem 11.5e to all affine commitments produced by later stages.
- Certified components contribute no local evaluation at all. Their exponential evaluation cost is eliminated, not merely bounded.
- Genuine components are passed, as option sets in the quotient $\mathbb F_2^k/S$, to the residual evaluators of §§10.5a–10.5c.
- Their work enters the additive sum of Proposition 12.3.
- Reverse lifting consists of the flips of Lemma 11.5b, the stored cycle flips of genuine components, coordinate restoration (Theorem 11.4) and the stored inverse maps of the reduction.

The total work is
$$O\Bigl(N^8+\sqrt{|V|}\,|E|+k^2|E|+k^3+\sum_{C\text{ genuine}}W_C\Bigr).$$
The procedure is exact for every input.

*Proof.* Theorems 11.5d and 11.5e, and Proposition 12.3. $\square$

*Scope.* The three-parallel-edge gadget remarked after Corollary 11.5 is exactly a genuine component: $H_C$ has dimension $2$, and $A_C$ misses one nonzero label. Theorem 11.5d isolates such components and evaluates them exactly. It does not assert that their number or the quotient dimension is small.

**Computational check (evidence, not proof).** `checks/recexchange/` (Rust) checks the statements by brute force: random bipartite graphs with $n+n$ vertices and a planted perfect matching, 35 % edge density, and $k$ random affine commitments, with 300 instances per row. Every row confirmed all three properties:
- the product structure of Lemma 11.5a held in all 300 instances;
- $A_C=H_C$ held for every component with $\dim H_C\le1$ (Lemma 11.5b);
- on fully certified instances, the criterion of Theorem 11.5d agreed with brute force for every target $t\in\mathbb F_2^k$.

| $n$ | $k$ | certified components | fully certified instances | targets checked |
|---|---|---|---|---|
| 5 | 1 | 870/870 | 300 | 600 |
| 7 | 1 | 773/773 | 300 | 600 |
| 5 | 2 | 885/974 | 211 | 844 |
| 7 | 2 | 474/725 | 49 | 196 |
| 5 | 4 | 704/870 | 134 | 2 144 |
| 7 | 4 | 432/709 | 24 | 384 |
| 5 | 6 | 755/909 | 146 | 9 344 |
| 7 | 6 | 421/698 | 27 | 1 728 |

With dense random commitment rows, large components become genuine quickly. Small components stay certified. This is an observation about this random model only.

### 11.10. A common matching representation for locally restricted parity and Exact-One relations

The graph-based parity examples admit a stronger constructive treatment than solving just the unconditioned linear system. The following explicit reduction handles every locally restricted ternary relation of fixed parity at a vertex, whether or not its allowed set remains affine. It also provides a constructive solution to the graph-encoded parity examples after arbitrary coordinate pins on the private gadget variables. It is related to the established theory of even delta-matroid edge constraint satisfaction [KKR17]; no new general tractability classification is claimed.

**Theorem 11.6 (Ternary fixed-parity edge constraints).** Let a graph have one Boolean variable per edge and one explicitly supplied Boolean relation at each vertex, on its incident edge variables. Assume each vertex has at most three incident edge variables, each variable occurs at exactly two distinct vertices, and all allowed words of any one vertex relation have the same parity. The parity may vary between vertices. Empty relations are permitted and cause immediate rejection. Then satisfiability and a witness reduce to ordinary perfect matching on a graph with $O(v+e)$ vertices and edges, where $v,e$ are the original vertex and edge counts. The reduction and lifting use $O(v+e)$ indexed operations given explicit local tables and indexed endpoints. In particular, a general-graph matching implementation with cubic indexed work gives total indexed work $O((v+e)^3)$, polynomial working space, and an exact decision and constructive witness. This theorem is closed under arbitrary coordinate restrictions of the supplied local tables.

*Proof.* First pad relations of arity below three by formal coordinates fixed at zero. These are local ports with no external edge and are never selected externally. An even-parity ternary relation is converted to an odd one by complementing a single genuine incident coordinate when there is one. An arity-zero relation is tested directly and removed. Record every complement at its own endpoint, so it need not agree with the complement chosen by the other endpoint of the same original edge. After this preparation a vertex relation is an arbitrary subset of

$$\{100,010,001,111\}.$$

Make a local graph with three terminal vertices $p_1,p_2,p_3$. A terminal is regarded as selected if matched externally; all remaining terminals and private vertices must be matched internally. We construct a constant-size gadget whose possible externally selected terminal sets are exactly the allowed words.

*Case 1: the word $111$ is allowed.* Use the three terminal vertices and no private vertex. Add the edge $p_jp_k$ if and only if the singleton word at the third coordinate $i$ is allowed. Selecting all terminals leaves an empty internal graph and is feasible; selecting one terminal is feasible precisely when the edge between the other two was inserted. An even number of externally selected terminals leaves an odd number of internal vertices and cannot be feasible. Thus exactly the desired odd words occur.

*Case 2: the word $111$ is forbidden.* Add two private vertices $u,w$ and no edge between them. There are no terminal-terminal edges. Let $\mathcal P$ be the set of unordered pairs of terminals remaining after an allowed singleton is selected. Choose the neighbourhoods of $u,w$ among the three terminals so that a pair admits a matching to the two private vertices exactly when it belongs to $\mathcal P$. Every subset of the three possible pairs is realised: for no pair use an isolated private vertex; for one pair use one neighbour at each private vertex, its two endpoints; for two pairs use their common endpoint as the sole neighbour of $u$ and their two other endpoints as neighbours of $w$; for all three pairs connect both private vertices to all terminals. Selecting one terminal leaves precisely the matching test just described. Selecting all terminals leaves two nonadjacent private vertices and fails. An even number of selected terminals again fails by parity of the number of unmatched vertices. This proves the claimed local signature in every case.

For an original edge connecting two local terminals, if the two endpoint complement conventions agree, connect the terminals directly by one edge: their external-selection indicators must agree. If the conventions differ, introduce a fresh degree-two vertex between the terminals. Exactly one of its two incident edges must be selected by a perfect matching, so the two external-selection indicators are opposite. Undoing the local complements gives one consistent original Boolean value at both endpoints. Formal zero padding ports are not connected externally; because complements were chosen on genuine ports, their zero requirement remains satisfied.

A satisfying assignment selects the corresponding external connections and allows an internal perfect matching in each gadget by the construction. Their union is a perfect matching of the expanded graph. Conversely a perfect matching selects allowed words at all gadgets and satisfies every original edge consistency relation. Read the selected terminal connections, undo complements, and return the original edge assignment. Each local graph and connection has constant size. This proves the reduction, correctness, construction and lifting estimates. Edmonds's matching theorem [Edm65] and cubic implementations [Blu15] supply the deterministic polynomial evaluation step. ∎

In the above construction all tables are explicit and contain at most eight rows. Coordinate pinning removes rows but cannot mix their parities. It need not preserve an affine subset: for example a three-element subset of a binary parity plane is not affine, but is still solved by the same graph construction. Thus the matching mechanism does more than a linear interface section or a Gaussian test on a fixed affine hull. It supplies a common finite graph representation for the entire indicated non-affine class.

**Corollary 11.7 (Exact-One encoding of parity, including pinned private variables).** Write $E(a,b,c)$ for Exact-One. Introduce the private Boolean coordinates $a,b,c,d,u,v$, and complement coordinates $\bar x,\bar y,\bar z$, imposing

$$E(a,b,u),\ E(c,d,v),\ E(u,v,0),\ E(a,d,\bar x),\ E(b,d,\bar y),\ E(c,d,\bar z),$$

$$E(x,\bar x,0),\ E(y,\bar y,0),\ E(z,\bar z,0).$$

For a fixed constant zero this relation projects onto the four words $100,010,001,111$ of odd parity in $(x,y,z)$, with a unique private lift for each word. Any partial assignment to original or private variables restricts the allowed boundary relation to a subset of those four words. For a cubic graph with one such supplied gadget per vertex and one original variable per edge, any partial assignment to **all** the original and private variables can be extended, or certified infeasible, in deterministic polynomial time by Theorem 11.6. Even charges are handled by a local complement of a boundary coordinate, with the corresponding convention recorded. The constant-zero encoding can use a separate fixed gadget as in §11.5.

*Proof.* In integer Boolean semantics the first three clauses give $u=1-a-b$, $v=1-c-d$ and $u+v=1$. Hence exactly one of $a,b,c,d$ is one. The next three clauses and complement clauses give $x=a+d$, $y=b+d$, $z=c+d$. The four one-hot choices therefore give the three unit vectors and $111$, respectively. Conversely each projected word determines the one-hot choice and then every auxiliary coordinate. Explicitly:

| $(x,y,z)$ | $(a,b,c,d)$ | $(u,v)$ |
|---|---|---|
| $100$ | $1000$ | $01$ |
| $010$ | $0100$ | $01$ |
| $001$ | $0010$ | $10$ |
| $111$ | $0001$ | $10$ |

The complement coordinates are determined by the boundary word. Delete any row inconsistent with a prescribed pin on a private coordinate or a shared coordinate. Global consistency on a shared edge is required at both endpoints. The surviving tables satisfy the hypotheses of Theorem 11.6. Solve their matching instance, then read the unique private lift per vertex. Every step has the claimed complexity. ∎

This result applies to a supplied or efficiently recognised gadget decomposition. It does not require the entire Exact-One encoding to be treated as an unconstrained instance of parity solving, nor does it assert that phase cancellation alone recovers the hidden parity representation. It gives an explicit alternate mechanism that remains valid even when pinning a private variable removes a single point of the parity plane and makes the local relation nonlinear.

**Corollary 11.8 (Compensation by the number of mixed-parity vertices).** In the setting of Theorem 11.6, allow $b$ vertices to have nonempty allowed tables containing words of both parities. The problem then has an exact deterministic witness algorithm using

$$O(2^b(v+e)^3)$$

indexed operations and polynomial space. Enumerate the parity at just those $b$ vertices, restrict the corresponding local tables, apply Theorem 11.6, and lift the first perfect matching found; if all fail the input is infeasible. Each assignment induces exactly one parity choice, proving completeness. The local restriction and construction costs are absorbed into the displayed bound. The parameter is measured in the supplied edge-constraint representation, not necessarily in a representation after arbitrary affine elimination. For $b=O(\log N)$ this is another polynomial constructive class, even when the ordinary dual rank, phase dimension, packing number or interface size is large. There is no claim that $b$ is universally logarithmic.

The occurrence restriction matters. To represent arbitrary Positive Exact-One as an edge-constraint instance, use a variable per clause occurrence and connect equal occurrences through ternary equality vertices with table $\{000,111\}$. A tree with $d$ leaves and $d-2$ internal ternary vertices handles a variable with $d\ge3$ occurrences. Two occurrences can be joined directly; one occurrence can be attached to a free unary vertex. Preprocessing repeated variables within one clause, or maintaining distinct occurrences, preserves the equivalence. The new equality vertices are mixed-parity relations, so the unrestricted reduction does not meet the fixed-parity premise. This isolates an exact boundary of the compensation rather than attributing arbitrary high-occurrence constraints to the matching solver.

The same boundary can be seen even for some higher-arity fixed-parity tables. In any perfect-matching gadget with distinct terminals, the symmetric difference of two feasible internal matchings for two terminal selections consists of alternating cycles and alternating paths, the latter pairing terminals whose external selection changed. Flipping a path gives another feasible selection differing at two such terminals. Thus the four-terminal relation $\{0000,1111\}$ cannot be realised by such a gadget: it admits no intermediate two-bit change. Fixed parity in arity three is special, and the arbitrary higher-arity generalisation is not used.

### 11.11. The selector family separates first witness, restricted extension and additional witness

**Proposition 11.9 (Exact task separation on one encoding).** For the selector family $F_H$ of §11.5, the first-witness task is solved by the displayed constant section, independently of $H$. However, the following languages, restricted to the supplied gadget presentations, have the indicated complexity under polynomial many-one reductions:

- Extendibility after setting $s=1$: NP-complete.
- Existence of a witness different from the displayed $s=0$ witness: NP-complete.
- Uniqueness of the displayed witness: coNP-complete.
- Whether $s=0$ holds in every witness, and whether the affine solution hull is zero-dimensional: coNP-complete.

*Proof.* The $s=0$ fibre is a singleton, and the $s=1$ fibre is in bijection with $\operatorname{Sol}(H)$ by the explicit gadget equations of §11.5. If $H$ has a witness, the corresponding $s=1$ assignment is different from the displayed point and the hull has positive dimension. If it has no witness, the displayed point is the whole solution set. The map $H\mapsto F_H$ has linear gadget size in the explicit occurrence count and is computable in polynomial bit work. The indicated NP languages have verifiable assignment certificates, and the coNP languages are their complements. Schaefer's NP-completeness theorem [Sch78] gives the hardness. ∎

For an arbitrary partial assignment $p$ of the selector instance, if it is compatible with the constant section, extendibility is answered positively without solving $H$. If it is incompatible, any extension must belong to the $s=1$ fibre. Substitute $t=0$, $u_j=z_j$, $v_j=1+z_j$ and translate all pins to the corresponding original coordinates (reject inconsistent pins). The remaining extension question is exactly $H$ under those coordinate restrictions. This is a complete classification of the two branches, not an assertion that the restricted branch is always infeasible. In particular, the statement that a commitment incompatible with $s=0$ destroys satisfiability holds only when the embedded $H$ is unsatisfiable, or when that particular restricted $H$ has no witness.

The proposition strengthens the distinction between first-witness search and a universal prefix oracle. On this single family a first witness is unconditional and easy, while demanding arbitrary prefix extendibility would require solving an NP-complete language. Hence the constructive Cook–Levin goal must not be burdened with the separate requirement of an efficient prefix oracle on every family already admitting a direct witness. The same distinction explains why a lower bound for refuting $H$ or computing the entire affine hull is not a lower bound for finding the displayed first witness. NP-completeness here is a reduction statement, not an unconditional superpolynomial lower bound.

### 11.12. Modular OR constructions and the precise Lichter–Pago comparison

Lichter and Pago [LP25] establish limitations of specific affine-integer relaxation algorithms, including $\mathbb Z$-affine $k$-consistency, BLP+AIP, $\mathrm{BA}^k$ and CLAP. Their tractable counterexample uses a homomorphism disjunction of Tseitin systems over different characteristics. They also show that cohomological $k$-consistency resolves their tractable construction (Theorem 22 of the ICALP version), while their Theorem 23 gives an NP-complete template on which every fixed level of that algorithm fails. These are statements about specified procedures; they are neither general lower bounds on the decision problem nor contradicted merely by exhibiting a different solver. Their paper itself supplies the tractability and the stronger conditional local-solving mechanism. Accordingly, the following elementary modular composition result is included for its interaction with constructive reconstruction, not as a claimed refutation of their published theorems.

**Proposition 11.10 (Explicit modular disjunction and reconstruction).** Suppose a supplied finite decomposition tree has leaves that are explicitly encoded affine systems over fixed prime fields $\mathbb F_{p_i}$, and internal nodes encode OR or AND of the child feasibility statements with a specified polynomial-cost lift: an OR lift accepts a single feasible child witness, whereas an AND lift combines the child witnesses. At AND nodes require independence or an independently certified compatibility section as in §10.6. Assume these semantics are exact in the input presentation; a bare syntactic resemblance to such a tree does not suffice. Then the root is evaluated by bottom-up child feasibility and top-down witness lifting. If leaf $i$ has $r_i$ rows, $d_i$ variables and explicit coefficient table, a conservative indexed field-operation bound is

$$T_{\mathrm{leaves}}=O\left(\sum_i r_i(d_i+1)(1+\min\{r_i,d_i\})\right).$$

Total indexed work adds the actual tree-recognition, construction and executed lift costs. For a supplied tree of size $S$ with total explicit leaf length $N_L$, constant-cost field operations, and a polynomial aggregate lift cost $L(S+N_L)$, the leaf work is at most $O((S+N_L)^3)$, and total work is $O((S+N_L)^3+L(S+N_L))$ after reading the supplied tree. If a leaf is a graph incidence equation with a prescribed charge, spanning-forest elimination solves it in $O(v_i+e_i)$ indexed operations in the relevant fixed field, when a consistent orientation is supplied.

*Proof.* Row elimination on an $r_i$ by $(d_i+1)$ augmented matrix takes at most $\min(r_i,d_i)$ pivot rounds, each touching at most all its entries; initialisation and back substitution are included in the stated bound. Test consistency and retain one witness for every feasible leaf. Induction on the tree proves that the computed Boolean value at each node equals its given semantics: at an OR node choose any feasible child, and at an AND node use the assumed compatibility and constructive joining rule. At the root, follow the retained choices and lifts to produce an actual witness. The total cost of leaf evaluation is additive; no Cartesian product of leaf assignments is enumerated. For an oriented incidence leaf, process a spanning forest from the leaves towards the roots. Each processed edge determines a field value satisfying the eliminated vertex equation; the last equation of each component is precisely its total-charge consistency condition. Each edge and vertex is processed a bounded number of times. ∎

For the explicit modular trees addressed here, a failing unconditioned relaxation can therefore be bypassed by evaluating the characteristic-specific systems and preserving the disjunction instead of forcing them into one common affine-integer relaxation. Where the disjunction is hidden, decomposition recognition and compatibility must still be justified; the proposition does not identify all Lichter–Pago instances from an arbitrary Exact-One encoding. It also does not prove a stronger universal relaxation hierarchy. This is the precise form in which the external counterexamples support the evolutionary representation approach: failure of a fixed relaxation does not entail failure of a representation-changing exact computation.

A particularly small characteristic control is the conjunction of all four Exact-One triples on four distinct bits. Summing the four integer equations gives $3(a+b+c+d)=4$, impossible over the integers and already inconsistent modulo three. Modulo two the equations are consistent (all four bits equal to one), so the binary affine test alone cannot reject the instance. Conversely a consistent modular test need not be a Boolean witness. The reason for combining fields is sound inference and constructive special-case solving, not an assertion that every unsatisfiable Boolean system has a small modular refutation.

### 11.12a. Conditional contradiction, oracle closure and reusable disjunction certificates

The preceding modular disjunction theorem assumes exact constructive leaf semantics. A complementary approach derives sound contradictions on conditional states without deciding every leaf. It is important to distinguish this incomplete refutation process from the complete bottom-up procedure for an explicitly recognised disjunction tree. This distinction also separates tree-like proof hardness from the actual work of generating and reusing a certificate.

Let $I$ be a finite-domain constraint instance, and write $D$ for a restriction of the domain at each variable. The notation $D'\subseteq D$ is coordinatewise. Let $A(I,D)$ return either a sound refutation or no conclusion. Assume monotonicity of refutation under restriction, locality under induced subinstances, and invariance under deletion of tuples outside the specified domains. Let $\operatorname{AC}(D)$ be the greatest substate of $D$ satisfying generalised arc consistency. We include detection of an empty domain after arc consistency in the base oracle, and assume invariance under this closure. This explicitly includes the empty-domain case in the base test; mere invariance of an oracle that never reports an empty domain would not suffice.

**Proposition 11.10a (Sound conditional-deletion hierarchy).** Put $r_0^A(I,D)=\bot$ if the base test refutes. To obtain level $r_k^A$ for $k\ge1$, delete a currently available value $a$ of variable $v$ whenever $r_{k-1}^A(I,D[v= a])=\bot$, iterating to a fixed point and applying the base test. All deletions preserve every solution in the initial domain state. Refutation is monotone under domain restrictions and induced-subinstance extension; refutation is also monotone in the level, and the saturated deletion process is independent of the order of successful deletions (with contradiction an absorbing outcome). A three-valued reconstruction procedure at any fixed level either returns a verified witness, returns a sound refutation, or reports an unresolved state.

*Proof.* A value whose conditional state is unsatisfiable is present in no original solution. For the domain monotonicity, argue by induction on the level. Every deletion that was enabled in a larger state is enabled in the smaller state if the value is still present, by monotonicity of the preceding level. If it is absent already, the deletion is redundant. Saturating the smaller state therefore refutes whenever saturation of the larger one refutes. The same induction applies to induced subinstances, because every probe in the smaller instance can be simulated by a probe of the larger instance, and locality holds for the base oracle. Refutation at level $k$ implies that every conditional probe at that level is refuted; therefore level $k+1$ can refute as well (an already refuted base state needs no probe). For order independence, a deletion remains enabled in every smaller state containing its value. Given two saturated states reached by different sequences, induction along the first sequence shows that its removed values must be absent in the second saturated state unless that state already refutes. Interchanging the sequences gives equality for non-refuted fixed points. Arc consistency can be applied before or during the process: $\operatorname{AC}(D[v=a])=\operatorname{AC}(\operatorname{AC}(D)\cap\{v=a\})$ by maximality of the arc-consistent substate. The induction on levels then identifies the refutation tests after arc closure with those on the original domains. At positive levels any value deleted by arc closure has a refuted singleton probe under the base test, so preapplying that closure does not lose deletions.

For reconstruction, first return UNSAT if the initial level refutes. Otherwise, at an undecided variable try the available values at level $k$, retaining one not refuted, and maintain the invariant that the chosen state is not refuted by level $k$. If every value is refuted, the current state is unsatisfiable but the initial instance need not be: an earlier unresolved branch may have lost its witnesses. Return failure, not UNSAT. Once every domain is a singleton, verify the assignment. A violated constraint would already be detected by arc consistency in the assumed base oracle; verification is kept explicit in any case. A returned witness is genuine. If level $k$ refutes every unsatisfiable conditional state encountered by this procedure, the choices on a satisfiable input remain satisfiable and it returns a witness. ∎

For an explicit ternary Exact-One clause its direct Boolean CNF consists of one at-least-one clause and the three pairwise at-most-one clauses. Unit propagation forces the other two arguments false when one becomes true, and forces the last argument true when the other two become false. This proves that Exact-One propagation is precisely unit propagation on the direct encoding. Inductively $d$ levels of singleton probing over that propagation implement $d+1$ levels of the standard generalised unit-propagation hierarchy, when level zero of the latter detects an empty clause. This is an instance of the oracle-hierarchy framework studied by Kullmann [Kul99]. It concerns a fixed propagation representation, not a lower bound for all decision algorithms.

Put $D_0=\sum_v|\operatorname{dom}(v)|$, and let $T_A$ include arc consistency and all base-oracle work on the supplied encoding. At most $D_0$ deletions can occur in one saturation, and at most $D_0$ probes need to be tested before a deletion or final saturation. Charging domain copying and scan work as well as the recursive calls, a conservative upper bound is

$$C_k\le c(D_0+1)^2(C_{k-1}+T_{\rm state}),\qquad C_0=T_A,$$

where $T_{\rm state}$ bounds one domain-state operation and $c$ is fixed. With $T_A+T_{\rm state}$ polynomial and fixed $k$, this is polynomial; for $k=O(\log N)$ it gives $N^{O(\log N)}$, not an automatic polynomial bound. Depth-first evaluation stores only the live domain states along a probe stack, at most $O((k+1)D_0)$ domain-membership bits besides instance data and the oracle's working storage. This excludes storage of an explicitly emitted proof tree. A witness trial loop uses at most $D_0+1$ such level calls, including the initial test. Failed trials are counted and are not treated as global refutations.

**Theorem 11.10b (Explicit wildcard OR and constructive certificate sharing).** Consider two nonempty disjoint subinstances $I_X,I_Y$. Extend each variable by a fresh wildcard for the current node. Every original relation on a child accepts any tuple containing its new wildcard; every cross-child variable pair has a binary relation forbidding precisely the pair of its two new wildcards. In a recursively constructed tree, wildcards of strict ancestors are excluded when a node is treated as an isolated child, and wildcard labels at different ancestor levels are distinct for each variable. The child relations must admit the parent wildcard extension used in the proof. Then

$$\operatorname{SAT}(I_{X\lor Y})=\operatorname{SAT}(I_X)\lor\operatorname{SAT}(I_Y).$$

If both children are refuted at levels $h_X,h_Y$ of Proposition 11.10a, the parent is refuted at level $\max(h_X,h_Y)$ when the levels differ, and at level $h_X+1$ when equal. With explicit decomposition and reusable leaf certificates, the parent and full tree can instead be refuted without recomputing the child certificates on each singleton probe. For a tree with $n$ variables at disjoint leaves, certificate generation and verification have the respective bounds

$$\sum_i G_i+O(n^2\delta),\qquad \sum_i V_i+O(n^2\delta),$$

in addition to reading the explicit presentation, where $G_i,V_i$ are the actual leaf certificate generation and verification costs and $\delta$ bounds the local glue check. This assumes leaf certificates can be reused under the explicitly supplied hypotheses and remain valid on stronger domain restrictions. A feasible leaf yields a constructive root witness, independently of the refutation procedure.

*Proof.* If no variable in $Y$ uses its new wildcard, its values satisfy the genuine child instance $I_Y$. Otherwise some variable in $Y$ uses that wildcard, and every cross constraint forbids the corresponding wildcard at every variable of $X$. Hence $X$ satisfies $I_X$. In the reverse direction, a genuine witness in $X$ can be extended by assigning the parent wildcard to all variables of $Y$. The cross relations are satisfied, every internal leaf relation of $Y$ admits that wildcard, and deeper cross relations forbid distinct deeper wildcard labels. This gives the lift; the symmetric argument works from $Y$. Induction proves the semantics for the full tree.

For the hierarchy, suppose $h_Y\le h_X$ and set $k=\max(h_X,h_Y+1)$. Fixing the wildcard at any one variable of $X$ forces the absence of the $Y$ wildcards by arc consistency. The refutation of $Y$ then refutes that probe at level $k-1$, by locality, domain restriction and level monotonicity. Thus level $k$ deletes every $X$ wildcard and can invoke the refutation of $X$ at level $h_X\le k$. This is precisely the Horton–Strahler recurrence on the tree with leaf labels zero. In particular, a tree with one leaf child at each branching needs at most one extra level irrespective of its depth, and a tree with $L$ leaves has value at most $\lfloor\log_2 L\rfloor$: a node of value $s$ needs at least $2^s$ leaves by induction.

For reusable certificates, retain the $Y$ certificate once, conditional on absence of its new wildcards. For each variable in $X$, its wildcard assumption implies exactly that absence through the cross relations. Apply the same certificate under these hypotheses to delete the corresponding $X$ wildcard. Then apply the $X$ certificate. The assumed certificate monotonicity permits every such reuse, and this reasoning is checked once at each internal node. Each unordered pair of variables in different leaves belongs to the cross-child sets at precisely its lowest common ancestor, so

$$\sum_{t\ \mathrm{internal}} |V_X(t)|\,|V_Y(t)|\le\binom n2.$$

The same accounting charges construction and checking of all glue. A leaf certificate is generated once and reused by reference rather than copied at every probe. Induction proves soundness; if a leaf is feasible, the previous exact witness construction follows one branch and fills its siblings. A three-valued leaf oracle must preserve an unresolved result unless a feasible branch is found or both branches are refuted. ∎

Thus the explicit tree can have a polynomial-size constructive proof DAG even when the hierarchy-level upper bound for memoryless probing is quasi-polynomial. These are different cost models. This is a concrete instance of the work-conservation rule: charge distinct actual subcomputations and their glue, rather than charging the same certificate anew at each syntactic occurrence. Recognition of such a tree from an arbitrary Boolean encoding is not supplied by the existence of the decomposition. A concrete validated split may be checked by scanning its cross pairs and checking consistency of the forbidden wildcard per variable; if the full decomposition and leaf presentations are supplied, every such check is accounted for by the same quadratic sum. No arbitrary-encoding recognition theorem is presumed.

**Proposition 11.10c (Exact hull restriction and one-degree conditional lifting).** For a nonempty finite binary model set $M$ and a hyperplane $H=\{x_i=b\}$,

$$\operatorname{aff}(M\cap H)\subseteq\operatorname{aff}(M)\cap H,$$

with the empty intersection interpreted as empty. This inclusion may be strict. For every polynomial function $g$ and scalar $\beta$, validity of $g=\beta$ on $M\cap H$ is equivalent to validity on $M$ of

$$\chi_H(x)(g(x)-\beta)=0,$$

where $\chi_H(x)=x_i$ for $b=1$ and $1-x_i$ for $b=0$.

*Proof.* The right-hand affine space contains every point of the left-hand generating set. For strictness take $M=\{000,011,100,110\}$ and $H=\{x_1=0\}$. The three differences from $000$ are independent, so the full hull is binary three-space. Its intersection with $H$ is a plane, but the restricted hull is the line $\{x_1=0,x_2=x_3\}$. The conditional polynomial identity follows because the indicator is one on $H$ and zero off $H$. ∎

A stored affine hull followed by a newly appended equality is therefore not in general the affine hull of the restricted solution set. The exact conditional consequence is accessible at one higher polynomial degree if the relevant consequences can be generated; the formula itself does not bound the cost of generating them. This is why the conditional oracle construction explicitly accounts for recomputing its sound restricted state, rather than treating all restriction operations as interchangeable.

**Proposition 11.10d (Unconditioned affine-integer relaxation of the ternary template).** On an unconditioned Positive Exact-One instance whose clauses have three distinct variables, the uniform fractional assignment $x_v=1/3$ and uniform weights on the three allowed clause tuples satisfy the basic local linear program with full support. An affine-integer marginal system over the same supported tuples is feasible precisely when the original integer incidence equations $Ax=\mathbf1$ have a solution in unrestricted integers.

*Proof.* The uniform tuple weights sum to one per clause and give the same one-third marginal to each occurrence of every variable. For integral tuple weights, the weight of the tuple with the unique one at variable $v$ must equal the integral marginal $x_v$. The clause weight normalisation is therefore exactly the corresponding equation $x_a+x_b+x_c=1$. Conversely, any integer solution defines consistent tuple weights in this manner; zero marginals are $1-x_v$. Full support of the initial fractional point means that the support restriction of the basic-LP-plus-affine-integer scheme removes no allowed tuple in this unconditioned case. ∎

This identifies the precise modular starting point of that relaxation. It is not a statement about repeated-argument clauses, conditioned support restrictions or arbitrary higher-level relaxations. Together with the characteristic-sensitive controls in §5.4 and the explicit OR certificate construction, it explains why combining different fields by conditional domain deletion is sound, without requiring that all fields be embedded in one ordered coefficient system. This does not establish that the combination is complete on the full NP-complete language.


### 11.13. Complementary reconstruction on the same input: integrated conclusions

A structural separation is stronger when the failed mechanism and the successful reconstruction refer to precisely the same encoded input. The following crosswalk records the mathematical scope of the complementary examples, and the stronger constructive conclusions established above. Finite tests are not promoted to infinite-family theorems.

| Failed inference or restricted mechanism | Same-instance replacement | Mathematical scope |
|---|---|---|
| Every defect must force one factor | $xy=0$ has both $01$ and $10$; the all-zero assignment solves independent copies | Exact family; no forced-factor hypothesis |
| Positive first union-bound estimate is necessary | Even Exact-One prism has a direct witness and matching algorithm despite a nonpositive estimate | Infinite family; §11.3 |
| Local factor choice is automatically sound | $xy=0,(1+x)(1+y)=0,x(1+y)=0$ leaves exactly $01$; choose a consistent factor vector or solve the small residual | Explicit three-product example; no general selection bound follows |
| One common repair direction always exists | A case-split retraction permits branch-dependent maps | Soundness follows from the certified split-lift identity; the six-point construction in §11.13b proves failure of the restricted direction class, not universal split completeness |
| Absence of a directional retraction implies costly search | The five-coordinate, four-product system in §11.13b has packing two and is solved by at most nine affine systems | Specific certified instance; use the packing theorem for the calculation |
| Maximum polar rank or packing must strictly decrease at each contraction | The nine-solution substitution example in §9 lowers dimension and phase dimension without lowering maximum polar rank | Exact algebraic example; charge dimension instead |
| Hull closure survives contraction | The three-product pivot example in §9 exposes $v=0$ only after substitution | Exact algebraic example; repeat closure |
| Matching needs an initially regular graph or a preserved hull-exact phase closure | Allowed-edge closure and reverse lifting, Theorem 11.4; one arbitrary affine commitment, Corollary 11.5 | All bipartite matching instances and all coordinate restrictions; single arbitrary affine equation only |
| Every nonlinear boundary must be affine-linearised | Theorem 11.6 and Corollary 11.7 give explicit matching graphs for all ternary fixed-parity local tables, including pinned gadget auxiliaries | All supplied fixed-parity edge-CSP instances of the stated arity |
| Every hard branch must be refuted to find a witness | The selector section, Proposition 11.9 | Entire supplied selector family; prefix extension and second witness are different NP-complete tasks |
| A single fixed affine-integer relaxation must solve every tractable CSP | The explicit modular OR composition, Proposition 11.10, and the conditional method in [LP25] | Supplied modular decomposition and specified lifts; no refutation of the published relaxation lower bounds |
| A large compilation representation implies expensive extension queries | The graph encoding in Theorem 11.2 has a linear-size 2-SAT extension test after arbitrary pins | Entire graph family, including large-DNNF subfamilies |

These constructions can be added as recognised leaves of the exact evaluator and combined with certified contractions and lifting. In particular, when a supplied edge-table presentation is retained, Theorem 11.6 or Corollary 11.8 permits a matching evaluator on that presentation even if a separate affine defect representation has large parameters. Each successful output is checked in the original instance. A solver need not reconstruct the exact affine hull, refute discarded selector branches, materialise boundary tables or minimise a global structural width merely to use these leaves. The proofs above quantify the applicable classes explicitly. They do not prove that every general residual has one of these presentations or that the remaining general NP-complete problem has already been solved.

### 11.13a. Characteristic-sensitive controls and the distinction between an affine hull and an attainable relation

Three elementary controls make the scope of the inference and reconstruction results explicit. For $E(x,a,b)\wedge E(x,a,c)\wedge E(x,b,c)$, subtracting its integer equations gives $a=b=c$, so $x+2a=1$ and the only Boolean solution is $(1,0,0,0)$. The corresponding binary parity equations already imply $a=b=c$ and $x=1$; defect elimination then forces the remaining entries to zero. A blind assignment $x=0$ would lose the witness, but the sound linear closure is sufficient.

For the four Exact-One clauses on the four triples of $\{a,b,c,d\}$, summing the integer equations gives $3(a+b+c+d)=4$, which is impossible modulo three. Binary parity alone is consistent: the all-ones vector satisfies all four parity equations. The modular refutation is valid without a binary parity contradiction. This does not imply that the full binary product-defect system is incapable of refuting the instance: its forbidden words must still be removed.

Finally $E(x,y,z)$ itself has the attainable set $\{100,010,001\}$, whose binary affine hull contains $111$. That hull is the entire odd-parity plane, but the fourth word is not attainable. In particular hull-exactness of a current affine relaxation does not make the actual solution relation affine. For gluing, an attainable affine subset with an explicit lift is sufficient to construct a witness when its intersection with the other subset is nonempty; an outer hull is not a substitute for that lift. This example separates the two statements without requiring any new hypothesis of universal affine interface construction.

### 11.13b. Exact finite obstructions to translations and their constructive removal

**Proposition 11.10e (A moment obstruction to single-direction repair and its removal by a split).** Let $X$ consist of six distinct points of a binary vector space, with $\sum_{x\in X}x=0$ and with affine dimension four. There is no nontrivial affine single-direction repair of $X$ that commits an affine form not constant on $X$. Nevertheless a two-piece affine split admits an explicit repair to a proper affine restriction of $X$.

*Proof.* Every affine form has even weight on $X$, because $|X|$ is even and the vector sum is zero. Thus a nonconstant affine form $\ell$ has at least two points with $\ell=1$. If $d$ with $\operatorname{lin}\ell(d)=1$ were a repair, every one of these points would have to be paired with a distinct point on the zero slice by adding $d$. Two such pairs would give four distinct points with sum zero. The two remaining points would then also have sum zero, which is impossible for distinct points. This proves nonexistence.

On the other hand, affine functions on the four-dimensional hull form a five-dimensional vector space; their restrictions to $X$ are injective by the definition of the hull and form exactly the five-dimensional even-weight subspace of $\mathbb F_2^6$. Write the points as $x_1,\ldots,x_6$. Choose $\ell$ with value one exactly on $x_1,x_2$, and a splitting form $\gamma$ with value one exactly on $x_1,x_3$. Both exist by the even-weight argument, and are constructed by linear equations on their coefficients. In the $\gamma=1$ slice use direction $d_1=x_1+x_3$; in the $\gamma=0$ slice use $d_0=x_2+x_4$. Each direction stays in its own slice and has $\operatorname{lin}\ell(d_i)=1$. The first repair sends $x_1$ to $x_3$, the second sends $x_2$ to $x_4$, and both fix the points with $\ell=0$. Thus the union maps $X$ into its proper committed subset. ∎

The six-point residual with integer bit encodings $146,4368,8770,12384,17568,18176$ satisfies these hypotheses. In hexadecimal the points are $0092,1110,2242,3060,44A0,4700$. Their XOR is zero. There is no two-point zero sum, and a four-point zero sum would force the complementary two-point zero sum; hence their unique nonzero affine dependence uses all six points. Their affine dimension is four. The proof just given supplies an exact explanation and a constructive split on the attained solution set, without searching through all affine retractions. When only the defining product system is supplied, finding these points or certifying the corresponding repairs from its equations is a separate task; the proof does not treat the solution list as freely available.

**A five-coordinate translation counterexample.** Use bitmask notation for binary linear forms: for a mask $a$ and coordinate vector $z$, $a\cdot z$ means the parity of the selected coordinate bits. Consider four products $(a_j\cdot z+\alpha_j)(b_j\cdot z+\beta_j)=0$ on $\mathbb F_2^5$ with data

| $a_j$ | $\alpha_j$ | $b_j$ | $\beta_j$ |
|---|---:|---|---:|
| `00110` | 1 | `10111` | 1 |
| `00011` | 1 | `11000` | 1 |
| `00100` | 0 | `10110` | 1 |
| `01100` | 0 | `01110` | 0 |

Let $X_v^{(j)}$ be the solutions in one of the three allowed two-bit port classes of product $j$. For this finite system there are twelve solutions, and all three classes of each product have four points. The unordered triples of binary XOR moments $\sigma(X_v^{(j)})=\sum_{z\in X_v^{(j)}}z$, written as decimal bitmasks, are respectively $\{23,14,25\}$, $\{3,7,4\}$, $\{19,26,9\}$ and $\{16,29,13\}$. These finite values are recorded in the historical kernel-checked calculation; they can be independently reproduced by summing the indicator $\prod_{i=1}^{4}(1+q_i(z))$ over the 32 binary words, with the additional two-bit class indicator for the respective $j$. No asymptotic result is inferred from this finite calculation.

For an even-cardinality finite set $C$, translation by $d$ gives $\sigma(C+d)=\sigma(C)+|C|d=\sigma(C)$. To map one four-element class into another four-element class by translation, inclusion must be equality and the moments must agree. Here all three moments in each port are distinct. No translation-based commitment that maps all other classes of any port to one target class is therefore possible. The absence of that restricted mechanism does not impede the packing evaluator: the maximum number of disjoint independent two-dimensional factor planes in five dimensions is at most two, and two are attained by the first two pairs (their four listed masks are independent). Thus at most nine affine systems suffice by the packing proof of §9.5. This example separates a provable limitation of translations from the work of constructing a witness. It does not exclude arbitrary affine maps with a nontrivial linear part or more general conditional repairs.

### 11.13c. Historical finite verification and its scope

For completeness, the following recorded comparisons distinguish the verified algebraic theorems from the particular tested executions. They are historical data, not newly executed benchmarks or evidence of a universal asymptotic bound.

| Population / configuration | Recorded outcome | Interpretation |
|---|---|---|
| 75 satisfiable phase-closure stalls | 74 were hull-exact | Free commitment applies to those attained states, not automatically to every subsequent state. |
| 600 self-test instances, at most 18 variables | 442 SAT, 158 UNSAT; reported zero wrong answers under the expanded certified commitment configuration | Finite correctness evidence for that configuration. |
| Successive repair and split extensions on that test set | 75 → 59 → 58 → 1 → 0 stalls | Complementarity of the tested mechanisms; no universal certificate-availability theorem. |
| 12 separately generated SAT instances with 150 variables | 11 verified witnesses; one stall | The certified-only configuration and split-enabled configuration must not be conflated. |
| 18 reported SAT trials at 150 and 300 variables | 18 verified witnesses with forcing and blind commitment | Verification certifies the individual returned witnesses. |
| 34 labelled UNSAT singleton-consistency counterexamples | 8 refuted, 7 stalled, 4 timed out, 15 unrun in the reported forcing configuration | A timeout or stall is not a refutation. |

The named individual 150-variable residual in the complementary witness study yielded a witness after forcing added 38 deductions to a stalled phase-commitment run. The data support the use of complementary constructive mechanisms, not extrapolation to all SAT/UNSAT inputs. No historical timing is used in the mathematical operation-count bounds. In particular, evidence from a finite self-test is not used as the premise of the single-call residual reconstruction theorem.

### 11.14. A simultaneous separation on one connected Exact-One family

The preceding separations need not be witnessed by unrelated inputs. We now exhibit a single family on which unavoidable support overlap, large realised interfaces, large exact representations, large evaluator parameters and failure of a specified contraction class coexist with an immediate witness and a constructive prefix algorithm. This strengthens the comparison by keeping the input and its representation fixed.

**Theorem 11.11 (Simultaneous structural separation).** Let $G=(V,E_G)$ be a connected simple $d$-regular graph, where $d\ge3$ is fixed, $v=|V|$, $e=dv/2$, and

$$H_G=\bigwedge_{uv\in E_G}E(z_u,z_v,s_{uv}).$$

Its explicitly encoded instance has $v+e$ variables and $e$ clauses. The following statements concern this same family.

1. A witness is $z=0$, $s=1$, and every coordinate-pinned restriction has a witness algorithm of $O(v+e)$ indexed graph operations, or a correct UNSAT answer. The unpinned presentation is recognisable after renumbering by occurrence counts: slack variables occur once and vertex variables occur $d$ times, and each clause contains precisely one slack. No recognition of an arbitrary equivalent encoding is claimed.
2. The parity space has dimension $v$, equals the affine hull of the solutions, and has no forced coordinate. In the product coordinates $z$, all $e$ defects are genuine. Its effective rank is $\rho=v$, phase rank is $h=e$, and dual dimension is $2e-\rho=(d-1)v$.
3. For every finite spanning family of the homogeneous parity kernel, its support-overlap graph contains a copy of $G$. A canonical basis has overlap graph exactly $G$. Thus the minimum overlap treewidth over bases equals $\operatorname{tw}(G)$.
4. A maximal greedy packing of paired factors is a maximal matching of $G$, so $e/(2d-1)\le\nu_0\le\nu^*\le v/2$. Consequently all four displayed residual evaluation estimates $\varphi^\rho,2^{2e-\rho},2^h,3^{\nu_0}$ have exponential order in $v$. These are upper-bound expressions, not lower bounds on the execution of the algorithms. If $G$ is bipartite, the maximum polar half-rank is $v/2$.
5. The product representation is hull-closed, and there is no degree-preserving nonlinear AND pivot of the class in Theorem 9.7 in any nonzero direction. Nevertheless, coordinate-clearing retraction solves the instance.
6. The exact Boolean relation matrix across the vertex/slack cut has rank at least $2^{v/(d+1)}$ over every field. The minimum size of an exact cover of its solution set by binary affine spaces is at least $(3/2)^{v/(4d)}$.
7. Suppose in addition that $G$ has vertex expansion $|N(X)\setminus X|\ge\eta|X|$ whenever $|X|\le v/2$, with fixed $\eta>0$. Every full subcubic decomposition tree of the complete edge factors has a cut with algebraic interface dimension at least $\eta v/[3(1+\eta)]$ and at least $2^{\eta v/[3(d+1)(1+\eta)]}$ realised interface signatures. The DNNF size of the full Exact-One relation on such a fixed-degree expander family is $2^{\Omega(v)}$ by the graph-CNF lower bound and projection argument of Theorem 11.2. The DNNF lower bound is an application of the external expander theorem [BCMS14], not a new proof of that theorem.

*Proof.* Each local clause gives $s_{uv}=1+z_u+z_v$ over the binary field and the additional restriction $z_uz_v=0$. Thus the vertex assignments are exactly the independent sets of $G$, and the slack assignment is uniquely determined by the vertex assignment. The zero vector and the $v$ unit vectors are independent-set indicators, proving that their affine hull is the full vertex parameter space. Every vertex can be selected individually; each edge slack can take both values. The $e$ parity rows are independent because they each contain a private slack coordinate. The distinct edge monomials are linearly independent in the multilinear polynomial space. The port linear forms consist of the standard coordinate forms, which span the full dual vertex space. This proves the rank and hull assertions. Part 1 follows from Theorem 11.2 and the occurrence pattern.

For part 3, write a homogeneous kernel vector as $(t,(t_u+t_v)_{uv\in E_G})$. The projection onto the vertex coordinates is an isomorphism with $\mathbb F_2^v$. Given a spanning family, form the bipartite incidence between vertices and family members with nonzero corresponding vertex coordinate. For any vertex subset $A$, the projected spanning matrix has rank $|A|$, so its neighbourhood has at least $|A|$ members. Hall's theorem assigns a distinct member $b_u$ to each vertex $u$, active at $u$. If $uv$ is an edge and either $b_u$ or $b_v$ is active at the other's vertex, their supports intersect there. Otherwise both are active at slack $s_{uv}$ because the two endpoint coordinates differ in each vector. Hence the assigned members contain all edges of a copy of $G$. Conversely, the canonical unit basis has two supports intersecting exactly when their vertices are adjacent, giving equality for that basis. Treewidth is monotone under subgraphs.

A paired factor for edge $uv$ consists of the two independent coordinate forms $z_u,z_v$. The independence of a collection of these pairs is precisely disjointness of their endpoints. Hence the greedy packing is a maximal matching. Each selected edge dominates at most $2d-1$ edges, counting itself; maximality gives the lower bound. If $G$ is bipartite and regular, Hall's theorem provides a perfect matching; the sum of its edge products has nonsingular polar matrix on all $v$ coordinates. For the pivot claim, every nonzero direction $t$ contains some coordinate $t_u=1$. The polar derivatives for the $d$ incident edges have linear parts $z_w+t_wz_u$, for distinct neighbours $w$. They are independent. The cubic criterion of Theorem 9.6 would force the restricted pivot phase to have zero polar form. A candidate with $\Delta_tq_*=1$ would then be affine in the full coordinates (write it in coordinates with one axis $t$). This contradicts the independence of the quadratic parts of the nonzero phase combinations. Clearing vertex bits with the slack updates remains certified.

For the rank claim, use rows indexed by vertex assignments and columns indexed by slack assignments, with entries one on satisfying assignments and zero otherwise. Each nonzero row is a standard basis vector. Greedy independent-set selection gives an independent subset $I$ of size at least $v/(d+1)$ by deleting one closed neighbourhood at each selection. Consider the $2^{|I|}$ vertex assignments supported on $I$. If two have equal slack vectors, their difference is constant across every edge, hence across the connected graph. It vanishes off $I$; that complement is nonempty since the graph has an edge. The difference is zero. The corresponding nonzero rows are distinct standard basis vectors, proving the field-independent rank bound.

For the affine-cover claim, greedily choose an edge and delete all edges incident to a vertex in the closed neighbourhood of either endpoint. At most $2d$ vertices are in that union and at most $2d^2$ edges are deleted per selection. This produces an induced matching of size $k\ge e/(2d^2)=v/(4d)$. Restrict every vertex outside its endpoints to zero. The slice of the solution set projects bijectively to $k$ independent pairs, each admitting exactly $00,01,10$. Any affine subset of the full solution set intersects this slice in an affine set or the empty set. Its projection to each chosen pair is affine and contained in a three-point set, so has at most two points. The combined projection therefore has at most $2^k$ points. Since the slice has $3^k$ points, an exact affine cover requires at least $(3/2)^k$ members.

Finally, in an edge partition $E_G=A\sqcup B$ the two factor spans are the coordinate spaces on their incident vertices. Their intersection is the coordinate space on the middle set $S=V(A)\cap V(B)$, of dimension $|S|$. Every subcubic tree with at least two factor leaves has an edge dividing the leaves into two sets of sizes between $e/3$ and $2e/3$. For example, orient each edge towards a side with more than $2e/3$ leaves if such a side exists; if no balanced edge exists a sink has at most three incident branches, each with fewer than $e/3$ leaves, which cannot account for all leaves. For this balanced cut let $X=V(A)\setminus S$ and $Y=V(B)\setminus S$. Regularity gives $|X|+|S|\ge2|A|/d\ge v/3$, and likewise for $Y$. There is no edge between $X$ and $Y$. The smaller set has size at most $v/2$, and its external neighbours lie in $S$. Thus

$$|S|\ge\eta\min(|X|,|Y|)\ge\eta(v/3-|S|).$$

Within $S$ take an independent set of size at least $|S|/(d+1)$. Every subset of this independent set gives a globally valid vertex assignment when all other vertices are zero, with the corresponding slack lift. The restrictions on $S$ are distinct, giving the asserted number of realised signatures. For the DNNF bound apply [BCMS14, Theorems 4–5] to the complemented vertex projection as in Theorem 11.2. All statements apply to one $H_G$ at once. ∎

**Corollary 11.12 (Quantitative four-regular expander separation).** Take the four-regular bipartite expander family used in Theorem 4.1. On the related independent-set Exact-One encoding $H_G$, the clause count is $2v$, the original variable count is $3v$, and the following bounds hold simultaneously before the coordinate-clearing reduction:

| Quantity | Bound on the same input |
|---|---|
| Effective rank, dual dimension, phase rank | $v,3v,2v$ |
| Maximum polar half-rank | $v/2$ |
| Greedy paired packing | $2v/7\le\nu_0\le v/2$ |
| Minimum overlap treewidth | $\operatorname{tw}(G)$ |
| Interface signatures at a balanced edge cut | $\ge2^{\eta v/[15(1+\eta)]}$ |
| Vertex/slack relation cut rank | $\ge2^{v/5}$ |
| Minimum binary affine cover | $\ge(3/2)^{v/16}$ |
| DNNF size | $2^{\Omega(v)}$ |
| Degree-preserving non-affine pivot | absent in every direction |
| First witness / any coordinate-pinned extension | $O(v)$ indexed graph work |

For an explicit incidence list with binary endpoint indices, $N=\Theta(v\log(v+1))$ on this bounded-degree family. The graph algorithms above may be implemented with polynomial elementary bit work; in a random-access indexed bit model charging index operations and transfers of $O(\log N)$ bits, a conservative upper bound for parsing, renumbering by sorting, recognition and constructing a witness is $O(N^2)$ elementary bit operations. The $2^{\Omega(v)}$ bounds become $2^{\Omega(N/\log N)}$ in that encoding, still superpolynomial in $N$. The direct witness needs only $O(v)$ Boolean output bits. Neither the exponentially large estimate of a particular general evaluator nor the actual lower bound of a representation must be incurred by this computation.

This does not assert that the independent-set encoding is a general NP-complete family; the unpinned satisfiability question on it is trivial. Its purpose is to refute the simultaneous necessity of these measured structural properties for computational difficulty, including on connected inputs with unavoidable overlap. The original three-colouring encoding in Theorem 4.1 is distinct from this encoding; their common underlying graphs do not make their relations identical.

### 11.15. Exact constructive graph evolution with non-affine binary interfaces

The general relation-preservation law of §4 permits deletion of an attachment when its boundary projection is total, and replacement when two boundary projections agree. To make this a constructive operation it is enough to have an efficient representation of the projection and a lift for a prescribed boundary word. An affine representation is not required. The following results give explicit compensation for a different class, and use only implication graphs. The projection property of 2-CNF is classical; the purpose here is its explicit integration with the evolutionary attachment law and the Exact-One witness family.

**Theorem 11.13 (Exact binary-clause boundary projection and lift).** Let $K(y,x)$ be a 2-CNF with $a$ variables, $b$ clauses of size at most two, and $s$ retained boundary variables $y$. Given an explicitly encoded presentation, construct an exact 2-CNF $P(y)$ for $\exists x\,K(y,x)$ using $O((s+1)(a+b)+s^2)$ indexed graph operations and at most $4s^2+1$ clauses. For every satisfying word $y$ of $P$, a lift $x$ satisfying $K(y,x)$ can be found with $O(a+b+s)$ indexed graph operations. The bound includes the initial satisfiability test. In particular totality of this boundary projection is decidable in polynomial work, regardless of the number $2^s$ of boundary words.

*Proof.* First decide $K$ by its implication graph [APT79]. If it is unsatisfiable, output the empty clause. Otherwise for every retained literal $p$ run reachability in the full implication graph, and for every retained literal $q$ reachable from $p$, put the clause $\neg p\lor q$ into $P$ (tautologies may be omitted). There are $2s$ sources and at most $2s$ destinations per source. Every clause follows from $K$. Conversely let $B$ be the set containing the one true literal of each retained variable in a word satisfying $P$. Let $R$ be its forward reachability closure. If both $r$ and $\neg r$ occur in $R$, some $p,q\in B$ reach $r,\neg r$ respectively. Every implication path has its contrapositive path. Hence $r$ reaches $\neg q$ and $p$ reaches $\neg q$, contradicting the corresponding clause of $P$ on the given word. This also covers $p=q$. Thus $R$ is consistent. Set every literal in $R$ true. If a clause contains a now-false literal $\ell$, the implication from $\neg\ell\in R$ to the other literal makes that other literal true. Unit clauses obey the same implication convention. So every clause involving an assigned variable is satisfied, and the clauses remaining on unassigned variables form a subformula of the original satisfiable $K$. An ordinary 2-SAT solve supplies the remaining values. Equivalently run the original 2-SAT solver once with the $s$ boundary units appended. This proves exactness and the lifting bound. If there are no retained variables, the initial decision gives the constant projection. For $s>0$ the satisfiable projection is total precisely when its constructed conjunction contains no non-tautological clause: every non-tautological clause excludes at least one boundary word. ∎

Equality of two such projected relations can also be decided without a table: test each clause of one for entailment by the other by adjoining the at most two falsifying units and running 2-SAT, then reverse the test. This gives a concrete sufficient and necessary test for exact replacement within this supplied representation. The same test applies to a full or empty relation using the constant formulas.

**Corollary 11.14 (Cyclic constructive composition of binary projections).** Consider any finite collection of modules with pairwise disjoint private variables and arbitrarily overlapping shared Boolean boundary variables. Suppose module $i$ has an explicitly constructible 2-CNF on auxiliary and retained variables with exact boundary projection, and a constructible lift from a satisfying projected assignment to the original module. This includes modules of Theorem 11.13 themselves. Let $a_i,b_i,s_i$ denote the parameters of those 2-CNFs, let $q$ be the number of distinct retained variables and let $M$ count the modules. Then, besides the charged construction and lift of each supplied representation, exact global decision and witness lifting take

$$O\left(M+q+\sum_i\big((s_i+1)(a_i+b_i)+s_i^2\big)\right)$$

indexed graph operations. The projected representation uses $O(1+\sum_i s_i^2)$ clauses if there is at least one nonempty boundary; constant modules may instead be decided and removed individually. There is no acyclicity hypothesis on the pattern of shared boundaries.

*Proof.* Compute the exact projected clause lists, respecting global names of shared coordinates. Their conjunction is a 2-CNF of the displayed size. A single implication-graph solve either rejects or gives a common boundary assignment. Apply each stored lift at that same assignment. Since the private variables are disjoint, the lifted assignments agree wherever they must, and their union satisfies every module. Conversely a global witness projects to a satisfying assignment of every projected formula. If a module has no boundary and is infeasible, reject at its initial decision. In particular, an attachment with total boundary projection can be deleted in any surrounding formula, even an arbitrary nonlinear surrounding formula. Given a witness of the retained formula, use the stored lift at its attachment boundary. Sequential total deletions are reversed in opposite order, preserving the needed boundary values. The complexity adds the charged work of each module rather than multiplying the possible assignments across interfaces. ∎

**Application to the Exact-One graph encoding.** Let each module be $H_{G_i}$, possibly with arbitrary fixed vertex and slack values, and require only vertex variables (not unfixed private slacks) to be shared between modules. Eliminate all unfixed slack variables by $s_{uv}=1+z_u+z_v$. A fixed slack of zero gives the inequality $z_u\ne z_v$; a fixed slack of one gives $z_u=z_v=0$; a free slack gives $\neg z_u\lor\neg z_v$. Together with pinned vertices, these are 2-CNF constraints. Every unfixed slack is recovered uniquely. Theorem 11.13 and Corollary 11.14 apply to arbitrary overlap patterns of the shared vertex boundaries. In fact if the whole list of local edge formulas is already available, a single 2-SAT solve on their union avoids even the individual projection-construction costs. This gives an explicit constructive extension of the graph-growth law to non-affine boundary relations, including graphs whose separate full solution representations obey exponential compilation bounds. If unfixed slack coordinates are identified with unrelated boundary coordinates, the stated reduction does not in general apply.

### 11.16. An exact interface between affine and binary-clause representations

One can recognise when a supplied affine projection fits the preceding composition without computing its full table. This is a useful special case of primal–dual compensation; it does not assert that arbitrary affine constraints combined with arbitrary 2-CNF remain tractable.

**Proposition 11.15 (Recognising an affine relation representable by binary clauses).** Let the nonempty affine relation $R\subseteq\mathbb F_2^s$ be supplied as $y=y_0+Gt$ with $G$ a full-column-rank $s\times r$ matrix. Let $d$ be the number of distinct nonzero rows of $G$. Then $R$ is representable by a 2-CNF on its $s$ coordinates if and only if $d=r$. In that case its representation consists only of coordinate pins and equalities or disequalities between coordinates, with at most $2s$ clauses. It is constructible by row grouping in $O(s^2(r+1))$ binary comparisons and output operations, with index overhead charged separately. The empty affine relation is represented by false.

*Proof.* Translate by $y_0$, which just complements specified Boolean coordinates and preserves the 2-CNF property. Zero rows fix coordinates to zero. Equal rows impose equality; distinct nonzero rows are independent in pairs over $\mathbb F_2$, so the projection onto each such pair is all four Boolean pairs. Consequently any nontrivial clause of size at most two valid on the relation can only constrain a zero row or identify equal rows. All the allowed clauses of these two types describe exactly the relation of arbitrary bits on the $d$ row classes, whose size is $2^d$. The original affine space has size $2^r$ and is contained in it. The two are equal precisely for $d=r$, proving both directions. Conversely when $d=r$, the distinct rows form a basis, every row-class word has a preimage, and the indicated pins and equalities describe the whole affine relation. Restoring the translation replaces some pins by ones and equalities by disequalities. Pairwise comparison of the rows and representative selection yield the stated bound. ∎

For an affine module $A x+B y=c$, compute the exact boundary projection by annihilating the column space of $A$, as in §10.6. Gaussian elimination also produces its affine parametrisation and a lift. Apply Proposition 11.15 to decide whether this module may enter the cyclic binary-clause composition together with the graph modules above. This provides a concrete bridge between the two representations, not a necessity condition for other solvers. For example, a ternary equation $y_1+y_2+y_3=0$ has four feasible words with all four possibilities on every coordinate pair and is not representable by a 2-CNF on those coordinates. A full affine hull or a polynomial affine membership test alone therefore cannot justify a binary-clause substitution. The test respects exact projection semantics.


### 11.17. Rank growth, operation models and observation cost

**Proposition 11.16 (Exact rank-update cost and its limits).** Let $A,B$ be matrices of the same dimensions over a field. In the model in which one update adds an arbitrary rank-one matrix, the minimum number of updates from $A$ to $B$ is

$$T_{\mathrm{rank1}}(A,B)=\operatorname{rank}(B-A).$$

In the distinct model in which an update changes exactly one entry to an arbitrary field value, the minimum number is

$$T_{\mathrm{entry}}(A,B)=|\operatorname{supp}(B-A)|.$$

*Proof.* If $B-A=\sum_{i=1}^{t} u_i v_i^{\mathsf T}$, subadditivity of rank gives $\operatorname{rank}(B-A)\le t$. Conversely a rank factorisation of $B-A$ with inner dimension equal to its rank decomposes it into precisely that many outer products. In the entry model each differing entry must be changed at least once, and changing exactly those entries suffices. ∎

If successive cut matrices have different dimensions, pad the smaller with zeros using fixed coordinate labels before applying the proposition; the statement is not about reordering a cut. Even in the rank-one model the increment of rank can be strictly smaller than the rank of the update matrix. For example $A=\operatorname{diag}(1,0)$ and $B=\operatorname{diag}(0,1)$ have the same rank but require two rank-one updates. A full nonzero all-ones $D\times D$ matrix has rank one but $D^2$ nonzero entries. Thus an exact update law in one operation model is not a bound for another.

For implicit tensor constructions, the sequence $I_{2^k}=I_2^{\otimes k}$ has rank $2^k$ and a description with only $k$ factor occurrences. One entry is the equality test on two $k$-bit indices, taking $O(k)$ elementary bit operations. Writing its entire matrix would instead require $4^k$ field entries in the explicit dense output convention. The large rank is real, as is the large dense output cost; neither bounds the actual work of the entry query from below by the rank. This is the precise distinction between the growth of a represented object, the cost of changing an explicit state and the cost of a requested observation. A computational lower bound requires a specified operation and output model, not just a structural growth parameter.

### 11.18. A connected high-overlap contradiction with a constant refutation

The SAT-side examples do not alone address the separate question of generating a refutation. The following independent construction supplies an explicit UNSAT-side companion on the same underlying graphs, without any appeal to a general polynomially bounded proof system.

**Theorem 11.17 (Unavoidable overlap and a constant-size refutation).** Let $H_G$ be as in Theorem 11.11, with $G$ connected. Pick a vertex $u\in V$ and add five fresh variables $a,b,c,d,t$ and the five Exact-One clauses

$$E(a,b,c),\ E(a,b,d),\ E(a,c,d),\ E(b,c,d),\ E(a,z_u,t).$$

Denote the resulting formula by $K_G$. Its clause-variable incidence graph is connected, its homogeneous binary parity kernel has dimension $v$, and the minimum support-overlap treewidth over its bases is $\operatorname{tw}(G)$. Nevertheless $K_G$ is unsatisfiable and has a resolution refutation with at most fifteen binary resolution inferences from the ordinary clause-wise CNF encoding of Exact-One. The bound is independent of $G$.

*Proof.* For the four first new clauses, the parity coefficient matrix on $a,b,c,d$ is $J_4+I_4$ (up to row order), where $J_4$ is the all-ones matrix. Over $\mathbb F_2$, $J_4^2=0$, so $(J_4+I_4)^2=I_4$. The parity equations uniquely fix the four values to one. In the homogeneous kernel their four differences are zero. The bridge equation gives homogeneous slack difference $t=z_u$; all original parity coordinates and their slack differences are otherwise unchanged. Projection of the homogeneous kernel onto the original vertex coordinates is still an isomorphism. The proof of the spanning-family overlap lower bound in Theorem 11.11 therefore applies unchanged on the original coordinates. The canonical basis extends by appending $t$ only to the vector of $u$, without creating any new overlap edge, proving the exact minimum over bases. The bridge clause makes the incidence graph connected.

For the refutation, the Exact-One CNF encoding includes the positive ternary clause and the three pairwise exclusion clauses of each triple. Every pair among $a,b,c,d$ is excluded, and all four triples supply a positive clause. For each variable $x$ among these four, resolve the positive clause on the other three variables successively against their three exclusions with $x$. Three resolution inferences give the unit $\neg x$. Do this for all four variables, costing twelve inferences. Resolving any positive triple with its three negative units gives the empty clause in three more. The bridge and all $H_G$ clauses are unused. This is a fixed syntactic refutation that can be emitted from the recognised gadget without examining the expander's solution relation. The proof length counts resolution inferences; indexed variable names require logarithmic bit length. In particular for bounded-degree expanders with increasing treewidth there is no implication from high unavoidable support-overlap treewidth to a growing minimal resolution proof size. ∎

The connection is deliberately made through a clause rather than disjoint padding: it shows that incidence connectivity alone does not remove this separation. It does not claim that arbitrary high-width contradictions contain a constant contradictory subformula, nor does it contradict any lower bound for a separately specified family of resolution proofs.


### 11.19. Refuted conjectures, structural necessity claims and computational separations

The preceding constructions justify a distinction between three logically different results: a counterexample to a published conjecture, a counterexample to an explicitly stated strengthening of a published result, and a constructive algorithm outside a representation or inference model for which a lower bound is known. Only the first refutes the original conjecture. The other two establish the limits of an extrapolation or of an algorithmic restriction; they do not invalidate the original theorem. The following comparison specifies the quantifiers, computational objects and provenance of each result.

#### 11.19.1. A published universal relaxation conjecture and its refutation

Dalmau and Opršal (LICS 2024) proposed a dichotomy for finite-template constraint satisfaction under Datalog-union reductions [DO24]. In the formulation reproduced as Conjecture 17 by Lichter and Pago [LP25], every finite structure $\mathbf A$ would satisfy at least one of

$$\operatorname{CSP}(K_3)\le_{\mathrm{DL}^{\cup}}\operatorname{CSP}(\mathbf A),\qquad \operatorname{CSP}(\mathbf A)\le_{\mathrm{DL}^{\cup}}\operatorname{CSP}(\mathbb Z).$$

Here the right-hand alternative refers to reduction to affine equations over the integers and implies completeness of an integer-affine consistency relaxation at some fixed level. The authors' arXiv v3 gives a related formulation in Conjecture 4.10 using a non-Abelian finite group; the displayed statement follows the formulation explicitly refuted in the ICALP paper, not an identification of all formulations of that conjecture.

Lichter and Pago refute the displayed dichotomy unconditionally: their Theorem 18 excludes the second alternative for the tractable disjunctive template combining ternary coset constraints over $\mathbb Z_2$ and $\mathbb Z_3$, while Lemma 19 excludes the first. Their Theorem 1 also excludes universality of several affine-integer relaxation algorithms on tractable CSPs, answering a question about fixed levels of the BA hierarchy. Their Theorem 3 and Theorem 22 give a positive cohomological-consistency result on this very template. This refutation is due to Lichter and Pago, not to the present work.

The constructive contribution here is complementary. Section 11.12 preserves the disjunction as an explicit computational object. If a finite OR/AND tree with $b$ nodes is supplied, its leaves are exact systems over fixed finite prime fields, each with a certified lift, and its AND nodes combine independent variable sets, bottom-up evaluation computes the root decision and one accepted witness in

$$O\!\left(b+\sum_{j=1}^{\ell} a_j^3+L\right)$$

field operations and Boolean tree operations, with $a_j$ the sum of the numbers of rows and columns at leaf $j$, and $L$ the total cost of the selected lifts and output (tree traversal and field operations are measured separately from encoding and bit costs). Indeed, Gaussian elimination solves each leaf, OR chooses a successful child, and AND combines the independent successful children. Induction over the supplied tree gives exactness; storing one successful witness per required child avoids enumerating all joint witnesses. Shared or overlapping interfaces require their separately proved compatibility conditions. This construction neither recognises an arbitrary hidden decomposition nor resolves the general CSP by a single relaxation. It shows concretely how a failure of a fixed relaxation can coexist with a representation-changing exact solver.

#### 11.19.2. Treewidth, interface size and exact compilation

Marx (2010), Theorem 1.3 of *Can You Beat Treewidth?* [Marx10], gives an ETH-conditional lower-bound statement for CSPs of unbounded domain over graph classes of unbounded primal treewidth. Its quantifier ranges over instances with the specified primal graphs, not over a single chosen constraint language or individually selected easy instances. Bova, Capelli, Mengel and Slivovsky (2014) establish exponential DNNF size lower bounds for particular expander CNFs [BCMS14]. Darwiche and Marquis (2002) distinguish representation succinctness from the complexity of supported queries [DM02]. None of these works states that every high-treewidth or large-DNNF instance requires exponential time for producing a witness.

The present simultaneous separation (Theorem 11.11 and Corollary 11.12) makes this distinction quantitative on a single connected Positive Exact-One family, including a uniform extension algorithm after arbitrary coordinate pins. Let $G$ be a four-regular bipartite graph in the expander family specified there and write

$$H_G=\bigwedge_{uv\in E(G)}E(z_u,z_v,s_{uv}).$$

Here $E(a,b,c)$ means that exactly one of the three Boolean coordinates is one. For each edge, the existentially projected vertex relation is $\neg z_u\lor\neg z_v$. A pin $s_{uv}=0$ instead imposes $z_u\oplus z_v=1$, and a pin $s_{uv}=1$ imposes $z_u=z_v=0$. Each relation has a constant-size 2-CNF expression. Combining these expressions with all vertex pins, solving the implication graph and lifting via the unique compatible slack values gives an exact decision and witness procedure for every coordinate-pinned input. Its indexed graph work is $O(v+e)$, with the encoding and elementary bit bound stated in Corollary 11.12.

At the same time the unpinned relation has all of the following properties simultaneously:

- minimum support-overlap treewidth $\operatorname{tw}(G)=\Omega(v)$;
- at least $2^{\eta v/[15(1+\eta)]}$ realised interface signatures on a balanced edge cut of every full subcubic decomposition;
- vertex/slack relation rank at least $2^{v/5}$ over every field;
- minimum binary affine cover at least $(3/2)^{v/16}$;
- DNNF size $2^{\Omega(v)}$, by the external lower bound and projection argument;
- absence of a nonlinear degree-preserving AND pivot of the specified class in every nonzero direction.

Here $v=|V(G)|$, $e=2v$ and $\eta>0$ is fixed. The first witness and arbitrary coordinate-pinned extension require only $O(v)$ indexed graph work. Consequently, any claim that these structural properties, even jointly, imply superpolynomial first-witness or coordinate-extension work on every such instance is false. This is a counterexample to that explicitly quantified necessity claim, not to the original treewidth or compilation lower bounds. No claim is made for all constraints having the same graph or for arbitrary affine restrictions. The specific combination of parameters on one input is the contribution of the present construction; the independent-set and 2-SAT algorithms themselves are classical.

#### 11.19.3. Further exact necessity counterexamples

The following statements are formulated as universal claims for the purpose of testing them. They are not attributed to external authors unless an exact source is supplied. The cited proofs establish the counterexamples, not a universal polynomial-time algorithm for Positive Exact-One.

| Universal claim under test | Exact counterexample or replacement | Scope |
|---|---|---|
| Exponential relation rank requires enumeration of the relation. | For $F_m=\bigwedge_{i=1}^{m}(x_i\lor y_i)$, the relation matrix is the $m$-fold Kronecker power of an invertible $2\times2$ matrix. Its rank is $2^m$, but its count is $3^m$, obtained in $O(m^2)$ elementary bit operations, and a witness is immediate. | Section 11.1; classical product structure. |
| Exponential global feature fibres must all be evaluated. | The connected chain $F_r$ has $2^r$ optimal feature fibres and $2^{2r}$ greedy fibres, yet admits a two-state exact recurrence with $O(r^2)$ elementary bit work. | Theorem 4.8 and §11.8; stated family. |
| Every admissible nonlinear region must first be covered by affine linearising regions. | For $q_s(x,y)=\sum_{i=1}^s x_i y_i$ over $\mathbb F_2$, a linearising affine region has dimension at most $s$, so at least $2^s$ such regions are needed to cover the ambient space. Nevertheless its exact zero count is $2^{2s-1}+2^{s-1}$. | Section 11.6; one quadratic, not arbitrary systems. |
| A polynomial witness procedure must resolve all discarded branches. | The selector construction has an explicit first witness and embeds a separate decision problem in the other branch. Deciding existence of an additional witness can be NP-complete while finding the first is immediate. | Sections 11.5 and 11.11; supplied selector encoding, classical antecedents acknowledged. |
| A sound elimination requires a unique lift. | $\exists p\,[\bigwedge_i px_i=0\land\bigwedge_j(1+p)y_j=0]$ is equivalent to $\bigwedge_{i,j}x_i y_j=0$ on Boolean points. If all $x_i,y_j$ vanish, both lifts are valid. | Exact existential projection and constructive lift in §9; multiplicity is not preserved. |
| A hull-closed residual (a fixed point of the specified affine/phase closure, not necessarily hull-exact) remains hull-closed after degree-preserving nonlinear contraction. | The system $p(1+u)=0$, $(p+v)u=0$, $(p+u+1)v=0$ has no nonzero affine generator combination, yet substitution using the pivot $p+uv=0$ exposes $v=0$. | Section 9 and §13.1; formal counterexample as documented there. |
| Every productive degree-preserving elimination step must decrease maximum polar rank. | The degree-preserving contraction in §9 decreases dimension and phase dimension without decreasing the maximum polar rank. | The specific contraction; the other measures are available for cost accounting. |
| Every non-affine boundary must be affine-linearised to obtain a constructive solver. | The ternary fixed-parity matching gadgets give an exact matching-based lift, with the specified port compatibility and restrictions. | Sections 11.9–11.10; classical matching and even delta-matroid context. |
| Large syntactic substitution DAGs force large computation on the same input. | Raw fully substituted expressions require at least $8^m$ distinct subterms in the stated construction on disjoint clauses; a direct witness and the product count $3^m$ do not use that construction. | Sections 11.7 and 13.1; implementation-specific lower bound, not a universal DAG lower bound. |
| Every high-overlap contradiction requires a large refutation. | The connected family in §11.18 has large unavoidable overlap and a constant-size refutation of its contradictory component. | The stated family; no refutation of worst-case proof-complexity bounds. |

For example, the quadratic counting identity follows without constructing the affine cover. For $x=0$ all $2^s$ vectors $y$ are zeros; for each of the $2^s-1$ nonzero vectors $x$, exactly $2^{s-1}$ vectors $y$ are zeros. The count is therefore $2^s+(2^s-1)2^{s-1}$ for $s\ge1$. On an affine subspace with direction space $W$, affinity of $q_s$ implies that the polar form vanishes on $W\times W$. Nondegeneracy implies $\dim W\le s$, so every such region has at most $2^s$ points and covering the $2^{2s}$ ambient points takes at least $2^s$ regions. This establishes the separation with explicit bit-length control, without any inference from representation size to the cost of computing the scalar count.

#### 11.19.4. Sparsity and the limits of downward transfer

An analogous distinction applies to sparse languages. Hartmanis, Immerman and Sewelson (1985), Theorem 1, use EXPTIME and NEXPTIME for the classes now normally called $E=\bigcup_c\mathrm{DTIME}(2^{cn})$ and $NE=\bigcup_c\mathrm{NTIME}(2^{cn})$ [HIS85]. Their theorem gives

$$E=NE\quad\Longleftrightarrow\quad NP\cap\mathrm{SPARSE}\subseteq P.$$

A small set of states, sparse support, sparse language and small computational description are not interchangeable notions. In particular, Mahaney's theorem [Mah82] implies that a polynomial-time many-one reduction of every SAT input to a sparse language would already yield $P=NP$. The existence of such a reduction is not established by the sparse representation of a particular instance. In the present framework exact projection, compensation and witness lifting concern relations and computational work; a language-level reduction requires an additional uniformity and density argument. Thus these structural results do not by themselves prove either downward collapse implication. This comparison is included to avoid conflating the historical theorem with modern $EXP=NEXP$ or treating a sparse representation as a sparse NP-complete language.

#### 11.19.5. Attribution and mathematical consequence

The published conjecture described in §11.19.1 has an external refutation with a named proof and countertemplate. The literature in §11.19.2 provides lower bounds that remain valid. The universal claims in §11.19.3 are explicit necessity assertions falsified by the stated constructions; no priority over classical examples is claimed without a separate literature proof. The result is a precise separation between representation complexity, failure of specific inference mechanisms, decision, first-witness construction, extension and counting. It supplies positive constructive mechanisms on the proved classes while leaving the question of their universal coverage distinct. No external conjecture is counted as newly refuted merely because an alternative algorithm exists.


## 12. Uniform computational work, reuse and explicit Landau bounds

The computational object is an executed finite derivation, not the cardinality of the geometric scaffold or the relation denoted by an expression. In particular, a witness procedure need not reproduce all solutions, a proof of all failed branches, or an exact count. We give an explicit cost for a concrete combination of the established constructions.

### 12.1. Computational model and arithmetic conventions

Let $N\ge2$ be the bit length of the original explicit clause list. Relabel occurring variables by consecutive integers, so $n,m\le N$. Put $L=n+m+2$. We distinguish indexed elementary array-bit operations (an individual stored binary entry or Boolean operation), integer bit operations, and word/index manipulation. All binary linear-algebra bounds below use dense elimination, not unit-cost operations on arbitrary-length words. Eliminating an $R\times S$ binary array by row operations costs at most

$$O(RS\min(R,S)+RS)$$

array-bit operations, including pivot scans, and uses $O(RS)$ coefficient bits besides its output bases. An indexed operation on a polynomial-sized array uses $O(\log N)$ address bits. For conservative bit accounting one may charge $O(\log^2 N)$ for address/counter arithmetic. These factors are stated explicitly below. In particular an exponentially large phase index is represented by a binary vector of length $O(N)$ rather than an unbounded-size machine word.

For a sequential-access multitape Turing machine, an indexed access to a polynomial-sized array may be simulated by a scan of its stored polynomial-size region. This adds only a fixed polynomial factor for the polynomial-space implementations. It does not preserve the exponent of an exponentially large tabular algorithm by itself: scanning a table of $2^b$ entries per access can introduce another $2^b$ factor. The bounds for the tabular hierarchy and representative-state dynamic programmes are therefore stated in the indexed model unless a separate tape implementation is supplied. When all materialised tables have polynomial size, the same simulation is polynomial and establishes membership in P in the standard machine model. Addresses of exponential tables use $O(N)$ bits, and their manipulation is charged within the stated polynomial factors. No unbounded-word operation is assumed.

### 12.2. Quantitative costs of the constructive evaluators

All bounds in this subsection are upper bounds for explicit, elementary implementations. They are deliberately conservative and are not claims of optimal exponents. The symbols $\rho,D=2m'-\rho,h,\nu_0$ in the exact evaluators denote parameters of one fixed residual with $m'$ genuine two-port defects; $L$ bounds the original variable and constraint counts and hence also the residual generator and parameter counts after the degree-preserving cycle.

| Operation | Explicit source of the cost | Upper bound in elementary indexed binary/integer bit operations |
|---|---|---:|
| Renumber and normalise | comparisons of input indices; scan clauses; dense incidence construction | $O(N^3)$ |
| Affine parameterisation | at most $m\times(n+1)$ array; basis construction | $O(L^3)$ |
| Phase coefficient space | at most $1+n+\binom n2$ coefficient rows and $m$ generators | $O(L^4)$ |
| One full affine/phase closure | at most $n$ productive affine restrictions and one final check | $O(L^5)$ |
| Complete polar pivot search | $O(m^2)$ spaces, each at most $O(L^5)$ work by Theorem 9.7 | $O(L^7)$ |
| Recursive degree-preserving reduction | at most $n$ productive rounds and one final check | $O(L^8)$ |
| Backward lifting | at most $n$ recorded quadratic and affine maps, each at most $O(L^2)$ | $O(nL^2)$ |
| Final verification | read each original clause and at most three values | $O(N)$ indexed steps after parsing |

For fixed-dual pinning, the kernel basis of $L^\top$ is computed in $O(L^3)$ field operations. Per Fourier index, computing its vector from the basis costs $O(L^2)$ operations. Each product of local Walsh coefficients is a product of at most $m'$ small integers with absolute value at most four; sequential multiplication by such constants, including sign changes, costs $O(L^2)$ bits, and the accumulator has $O(L)$ bits. A sum costs $O(L^2 2^D)$ elementary operations, and at most $1+2m'$ sums recover the genuine three-choice ports. Therefore

$$T_{\rm dual,wit}=O(L^3+L^3 2^D),\qquad S_{\rm dual,wit}=O(L^2)\ \text{bits}.$$

For fixed-phase pinning the phase basis construction costs $O(L^4)$. A phase indexed by $h$ bits is formed by XORing at most $m'$ coefficient vectors of $O(n^2)$ bits. Restrict its quadratic to the current affine slice. A quadratic Gauss sum is evaluated by isolating hyperbolic pairs and radical coordinates, as in §6.2. A conservative dense implementation permits $O(L^3)$ array-bit work per pair elimination and at most $n$ pairs; thus $O(L^4)$ operations per phase suffices, including coefficient formation, affine substitution and an $O(L)$-bit signed accumulator. At most $1+2\rho$ sums are needed for a witness. Consequently

$$T_{\rm phase,wit}=O(L^4+L^5 2^h),\qquad S_{\rm phase,wit}=O(L^3)\ \text{bits}.$$

For Fibonacci branching the exact disjoint decomposition in Theorem 6.3 gives at most $\varphi^\rho$ leaves. A binary tree with that many leaves has at most twice as many nodes. At each node use affine defect simplification, without requiring the full phase-closure cycle: solve and substitute codimension-one constraints until no such defect remains, at most $n$ productive reductions. Each dense linear solve and reparametrisation costs $O(L^3)$. This gives

$$T_{\rm Fib,wit}=O(L^4\varphi^\rho),\qquad S_{\rm Fib,wit}=O(L^3)\ \text{bits},$$

where the space bound stores a polynomial-depth stack of dense affine/factor data. For packing, constructing a maximal independent paired collection by at most $m'$ Gaussian rank tests takes $O(L^4)$. Each of its $3^{\nu_0}$ admissible settings requires affine restriction of the other products, simplification and a linear solve, bounded by $O(L^4)$ operations. Thus

$$T_{\rm pack,wit}=O(L^4(1+3^{\nu_0})),\qquad S_{\rm pack,wit}=O(L^3)\ \text{bits}.$$

These calculations make the suppressed polynomial factors in Corollary 9.9 explicit for the elementary implementations. Interleaving the four solvers gives a time no larger, up to a fixed scheduling factor, than

$$O\left(L^5\left(1+\min\{\varphi^\rho,2^D,2^h,3^{\nu_0}\}\right)\right).$$

### 12.3. An integrated algorithm with a single residual witness call

Here is one deterministic algorithm whose operations have been defined mathematically above. It is an upper-bound construction, not a requirement on every possible SAT algorithm.

1. Normalise the input and retain its inverse reconstruction. Check recognised input classes such as extremal parity rank, occurrence-two matching, and the polynomial component-parity cases of §3 before transforming away their presentations. A supplied or efficiently recognised fixed-parity edge-table or Exact-One parity-gadget presentation permits the exact matching dispatch of Theorem 11.6 or Corollary 11.7. Preserve its original presentation for any coordinate-restriction queries. A recognised complete class may return an exact answer directly; charge recognition and the class algorithm.
2. Build the affine product representation. Execute the full reduction cycle of §9.4. In the extended schedule also perform single-literal probing and test polynomially recognisable repair and split-repair certificates from Proposition 9.4a and the independent-transversal core reduction of §10.5. After each dimension-decreasing step rerun affine/phase closure; store the inverse records. Whenever a sound affine consequence, degree-preserving pivot or directly verified full witness is found, use it; never return UNSAT based on an uncertified trial. If an exact contradiction or solved affine state is reached, terminate with the corresponding answer. The core-only schedule remains a valid choice.
3. For the residual, test direct witnesses and the presentation-specific propagation of Theorem 11.3 where applicable. Form its exact syndrome representation and apply the constructive absorption, one-hole and multiway saturation tests of §10. Use the following finite schedule: remove full cosets by quotienting and merge one-hole groups when Theorem 10.2 applies, restarting the pair scan after a successful operation. Check the kernel-fibre condition on the remaining list. If all blocks are removed, the projected target must be zero; if the full-coset certificate holds, test target membership and use its section. A failed sufficient test is not a rejection. The stronger forest certificate and the polynomial compensation schedule of §§10.7–10.8 may also be used as separately charged optional methods. In particular a completed quotient calculation can return a witness without branching. Retain the original reduced product representation so a failed specialised attempt need not change its semantics or cost parameters.
4. If the specialised constructions do not finish, invoke one complete residual-witness portfolio. Include the four exact polynomial-space evaluators of §9.5, the low-polar-rank test of Proposition 9.10 (when its recognition succeeds), the grouped solver of Theorem 10.4a and the streaming mixed solver of Theorem 10.4b on the retained syndrome presentation. An optional time-oriented implementation may include the dynamic programme of Theorem 10.1c or the compensated hierarchy of Theorem 10.15, with their separately charged construction, evaluation and table space; see Corollary 12.1b. The complete exact methods can be interleaved, including their runs on the retained pre-reduction system when that representation is cheaper. A blind commitment chain is an optional witness-only trial, never an UNSAT oracle. One invocation of a complete portfolio suffices; there is no need for a phase of repeated exact branch decisions. For independent factor components, use the portfolio component by component, with additive work, followed by one common linear lift.
5. Lift any witness through every recorded inverse and check it in the original input. Reject only on a sound contradiction or a complete exact evaluator returning UNSAT.

**Theorem 12.1 (Correctness and explicit parameter-sensitive work).** The construction is a total deterministic exact decision and witness procedure. For the core reduction followed by the four original residual evaluators, with optional specialised methods omitted unless their costs are accounted for, its elementary indexed binary/integer bit-operation bound is

$$\boxed{T(N)=O\left(N^8+N^5 E(F')\right),\qquad E(F')=\min\{\varphi^\rho,2^{2m'-\rho},2^h,3^{\nu_0}\}.}$$

Here $F'$ is the residual after the polynomial degree-preserving cycle, and $E=1$ for an already solved or rejected state. The working coefficient space is $O(N^4)$ bits. The optional syndrome procedures described in §10 can be included within the same conservative polynomial term if run once, or on disjoint groups, as follows.

*Proof.* Correctness of normalisation, affine and nonlinear contractions follows from §§3, 5 and 9. A specialised exact construction is accepted only with its applicable certificate or verified witness. Failure of an optional attempt leaves the retained residual untouched. The four exact evaluators are total, so one of them supplies the answer even outside all specialised classes. Their result lifts by the stored inverses; every lifted witness satisfies the original constraints. All contradictions used for rejection are equisatisfiable or exact.

The core reduction costs $O(N^8)$, the largest indexed polynomial term from §12.2. For the optional syndrome attempts, the ambient dimension $D\le2m'\le2N$. Each initial local image has dimension at most two, and merging sums or quotienting cannot increase the sum of the group dimensions above $2m'$. The pair-merging scan of Corollary 10.3 takes $O(m'^3(D+1)^3)=O(N^6)$ elementary operations, and the multiway sufficient test and its constructive extraction on the final list take $O(m'(2m'+1)Q^3)=O(N^5)$, with $Q=O(N)$. Performing one such test before and after the merging procedure still fits the stated polynomial term. Full coset quotienting and storing their sections use at most $m'$ successful deletions, each involving polynomial linear algebra on $O(N)$ dimensions. Their cost also lies below this bound. A full syndrome success bypasses all exponential evaluators. Otherwise the optional tests are charged but the exact fallback uses the original residual. Lifting and verification have the displayed polynomial costs. The exact evaluator bound gives the other term. ∎

**Corollary 12.1a (Unified polynomial-space evaluator with grouped and mixed compensation).** For a retained residual with $m$ genuine two-bit blocks, let $D=2m-\rho$. After the exact affine/plane absorption closure of Corollary 10.1b on the original explicit local sets, let $D'$ be the new syndrome dimension, $J$ its number of rigid blocks, $g$ the size of the computed direction grouping, and $u$ the dimension of a recognised nonempty shared-direction span in that quotient. If no such group is present, omit its mixed term. Let

$$\begin{aligned}
E_{\mathrm{ext}}(F')=\min\{&\varphi^\rho,\ 2^D,\ 2^h,\ 3^{\nu_0},\ 2^{D'},\\
&3^g,\ 2^{D'-u}\}.
\end{aligned}$$

The four primal and original-dual parameters refer to the unmodified residual, the last three to the retained quotient, and terms with unmet presentation hypotheses are omitted. If a separate one-hole merger creates an implicitly represented larger local set, do not pass it to the three-point grouped or mixed solver as though it still had three elements. Retain the three-point quotient separately for these evaluators; charge one-hole merges as polynomial specialised attempts. An exactly solved or rejected state has $E_{\mathrm{ext}}=1$. The extended polynomial-space schedule admits the conservative indexed bound

$$T_{\mathrm{ext}}(N)=O(N^8+N^6 E_{\mathrm{ext}}(F'))$$

with polynomial storage, and the corresponding sum of terms for independent blocks. The same bound with a minimum over the retained pre-reduction and post-reduction presentations is valid if both exact portfolios are run with a fixed scheduling factor. More precise per-method bounds are those in §§9–10. This assertion is an upper bound and does not require the extended algorithm to recognise all tractable representations.

*Proof.* The extra single-literal probing and certificate sweeps of Proposition 9.4a take at most $O(L^7)$ work per sweep. The greedy transversal test takes $O(L^5)$, the original closure–pivot stage $O(L^7)$; all productive steps reduce the number of free coordinates, so the total extended reduction work is $O(L^8)$ for $L=O(N)$, with one final scan. Work for optional polynomial syndrome operations is charged as in Theorem 12.1. All matrix sizes and the total generator count of the retained two-port systems are polynomial, with dimensions bounded by $O(N)$. The streaming syndrome test in a quotient of dimension $D'$ uses $O(N^3 2^{D'})$ indexed elementary work with local weights and at most $2m+1$ streamed sums for genuine three-choice blocks; the grouped test uses $O(N^4(3^g+J2^g))\subseteq O(N^5 3^g)$; the mixed streaming route uses $O(N^5(1+2^{D'-u}))$. Formation and recognition of candidates, including scanning the at most $3J$ directions for a shared span or a greedy grouping, are polynomial and covered by the additive term. The original four methods obey §12.2. A fixed portfolio of these complete evaluators can be dovetailed, so a safe $O(N^6 E_{\mathrm{ext}})$ bound covers their earliest exact result, bookkeeping, and witness verification. Any optional trial that is not a complete method may only terminate the portfolio with a verified solution. The extra polynomial-space workspaces and stored lift maps are polynomial in $N$. A table-space implementation, if chosen, is not covered by the polynomial-space assertion. ∎

**Corollary 12.1b (Hybrid compensated reconstruction in the integrated portfolio).** In addition to the polynomial-space portfolio of Corollary 12.1a, a time-oriented implementation may run the compensated hierarchy of §§10.7–10.12 on the same retained residual, with its own charged construction and table storage. Let $T_{\rm hyb}(F')$ be the complete bound of Theorem 10.15, including the common initial reduction from $F$ to $F'$, the polynomial compensation schedule, the cost of obtaining the actual tree, local exact evaluation, join tables and all reverse lifts to $F$. With the original residual retained, interleave the two complete evaluators. In the indexed model, with the fixed scheduling overhead included, this gives

$$T_{\rm combined}(N)=O^*\!\left(\min\{N^8+N^6 E_{\rm ext}(F'),\,T_{\rm hyb}(F')\}\right).$$

The hybrid term charges only materialised nonlinear interfaces and actual local evaluator costs, not the largest unmaterialised symbolic boundary. For independent groups one may use the cheaper available complete method in each group and add their costs, followed by the common affine lift. Correctness follows from Theorem 10.15 and Corollary 12.1a; an exact UNSAT answer or a verified witness suffices to terminate the portfolio. The interleaved implementation is not asserted to retain the polynomial-space bound of Corollary 12.1a, since the tabular evaluator can use exponential space. The polynomial-space schedule remains available on its own. No globally optimal decomposition or free recognition of a hidden tractable representation is assumed.

For clarity, the following cost table is a constructive comparison, not a lower-bound table. Here $Q$ is the maximum explicit matrix dimension or number of blocks, with $Q=O(N)$ in these presentations.

| Method | Evaluation and witness, indexed elementary operations | Working storage |
|---|---:|---|
| Fixed-dual Fourier pinning | $O(Q^3 2^D)$ | polynomial |
| Affine/plane absorption closure | $O((m+1)(D+1)^2(D+1+\log(m+1)))$ plus reverse lift | polynomial |
| Direct syndrome bitmap and backtracking | $O((m+1)(D+1)2^D)$ | $O((m+1)2^D+Q^2)$ bits |
| Common-direction linear system | $O(Q^3)$ | polynomial |
| Grouped shared directions | $O(Q^4(3^g+J2^g))$ | polynomial |
| Mixed shared span, two representatives | $O(Q^3+(M+1)Q^2 2^{D-u})$ | $O((M+1)Q2^{D-u}+Q^2)$ bits |
| Mixed shared span, streaming | $O(Q^5(1+2^{D-u}))$ | polynomial |
| Low-polar-rank phase space | $O(Q^5)$ | polynomial |
| Affine inner-section gluing, given sections | one stacked Gaussian solve, plus section evaluation | polynomial if section storage and execution are polynomial |

For any given finite portfolio with such explicit bounds, the minimum describes an algorithmic upper bound; it is not a necessary complexity measure for the language. In particular the eventual witness procedure does not have to construct the full attainable interface or pay the cost of a difficult discarded branch.

For the core-only bound of Theorem 12.1 the indexed estimate with address/counter bit overhead is conservatively

$$T_{\rm indexed,bit}(N)=O\left((N^8+N^5E(F'))\log^2 N\right).$$

For a simple sequential-access implementation, store at most $O(N^4\log^2 N)$ bits including array management and simulate an indexed operation by scanning the relevant polynomial-sized tape region. A deliberately loose bound on a fixed multitape machine is therefore

$$T_{\rm tape}(N)=O\left(N^{13}+N^{10}E(F')\right)$$

for sufficiently large $N$ (absorbing polylogarithmic factors into one additional power). This is an upper bound by an elementary simulation, not an optimised machine implementation. No numerical exponent has been inferred from a benchmark or from an unspecified Gaussian exponent.

For independent blocks with total dimensions bounded by the residual description, one obtains the analogous conservative additive bound

$$T_{\rm mixed}(N)=O\left(N^8+N^5\sum_i(1+E(F'_i))\right)$$

in the indexed convention, using a single global lift. Polynomial dispatch on recognised matching classes or the explicit section of Theorem 11.3 is accounted for separately and can return before the general fallback. If optional recognised classes require a supplied presentation, the bound is for that presentation or an effectively recognised one; it does not treat an unknown recognition cost as free.

For a retained edge-table presentation of length $N_G$ with $b$ mixed-parity vertices, the dispatch of Corollary 11.8 gives another complete evaluator with indexed work $O(2^b(v+e)^3)$. With endpoint indexing and addressing charged conservatively, its bit estimate is $O(N_G^4 2^b)$ in the indexed convention (after input reading and renumbering). A matching-based exact affine hull for a bipartite matching presentation costs only linear indexed graph work after the matching itself has been obtained. These bounds are not charges for discovering an unknown graph presentation. When the input admits both a retained graph-table solver and the general defect solver, an interleaved evaluation can return the cheaper answer with a fixed scheduling overhead. The optional graph construction is linear in its supplied presentation, and no new exponential materialisation is needed. The fixed-parity class has $b=0$.

The parameter term is an **upper bound**, not a prediction of unavoidable work. It can be exponential on instances where a different construction already gives a linear-time witness, as shown in §11. The theorem supplies an explicit general algorithm and polynomial bounds on the stated classes. It does not show that the exponential term is avoidable for all inputs.

### 12.4. Work conservation, amortised compensation and zero repeated discovery

Let $\operatorname{Exec}(F)$ denote the finite sequence of operations actually performed by a fixed implementation on $F$, and define $W(F)=\sum_{e\in\operatorname{Exec}(F)}w(e)$ in its specified bit model. Operations that fail a test, construct a representation, choose a rule, store a certificate, or verify a candidate all contribute to this sum. The denotation of an unused symbolic object does not contribute its cardinality merely because the object exists.

For a finite expression DAG with distinct reusable residual functions $H$, let $q_H$ count the different boundary contexts actually evaluated. If an evaluation in context $c$ costs $w(H,c)$, memoisation gives the exact charging format

$$W(F)\le T_{\rm construct}+T_{\rm output}+\sum_H\sum_{c\in\mathcal C_H}w(H,c)+T_{\rm lookup},$$

where $|\mathcal C_H|=q_H$. A local enumeration bound $w(H,c)\le2^{d_H}p_H(N)$ gives a sum of context costs, not a product of all local enumerations. If a symbolic sum or section replaces the enumeration, its actual cost replaces $2^{d_H}p_H(N)$. Identifying contexts and the associated lookup cost must be charged; equal labels alone do not prove semantic equality.

For any effective execution with counter $0\le u_i\le p(N)$ and nonnegative potential $\Psi_i$, fix nonnegative, input-independent polynomial upper-bound functions $p,B,Q$ (or explicit bounds by such polynomials). Suppose

$$w_i+\Psi_{i+1}-\Psi_i\le Q(N)(u_i-u_{i+1}),\qquad\Psi_0\le B(N).$$

Summing gives every prefix the bound $Q(N)p(N)+B(N)$. If each transition costs at least one, an infinite run would violate the bound. Together with effective next transitions, semantic preservation and correct terminal output this yields

$$W(F)\le T_{\rm init}+B(N)+Q(N)p(N)+T_{\rm out}.$$

This applies to a whole run, rather than only to an individual root-to-leaf path. The core cycle of §9.4 instantiates it with remaining dimension as counter, zero potential, and one charged closure–pivot round per decrease (plus a final round). Conversely any completed finite run satisfies the step inequality with zero $Q$ and $\Psi_i$ equal to its remaining work. This is not an independent time bound. The useful content is the independent derivation of the resource bounds, as in §12.2.

The historical exponential potential of unresolved binary directions can be written $S_g=2^{d_0-R_g}$ for cumulative removed rank $R_g=\sum_{i<g}r_i$. This identity expresses a cardinality of residual coordinate words when each removal decreases the dimension by the indicated amount. It is not a running-time law. The exact compensation results of §§4, 6, 9 and 10 show how particular symbolic operations replace some such enumerations by linear algebra, recurrence, or direct witness construction. In a connected chain, for example, the dimension may remain globally large while local context reuse evaluates a scalar in quadratic-bit work.

**Proposition 12.2 (Zero repeated discovery).** Once a finite input-independent library of executable verified transformations has been fixed, its repeated discovery cost in an application that uses the library without generating new rules is zero. In that case the cost decomposition is

$$T(F)=T_{\rm encoding}+T_{\rm adaptation}+T_{\rm evaluation}+T_{\rm grounding}.$$

*Proof.* The fixed program does not execute the historical operations by which its rules were discovered. Input-dependent selection, construction, transformation, evaluation and output still occur and are charged. If a new rule is generated in response to $F$, that discovery is part of the current computation. ∎

This is the rigorous meaning of zero-time *repeated evolution*. It is not a zero-cost execution claim. Automatic attainment of a fixed efficient decision procedure was the original mathematical motivation for the evolutionary framework. A finite input-independent discovery process need not itself be polynomial; an attained program must still have a fixed uniform execution bound on unbounded inputs. The constructive results here establish specific forms of automatic compensation (complete pivot search, exact quotienting, and certified sections); they do not prove unconditional automatic polynomial attainment of the whole language. No general lower bound is inferred from that distinction.

### 12.5. Cook–Levin reconstruction and the scope of a positive resolution

Let $V(x,w)$ be a deterministic polynomial-time verifier, with witnesses of polynomially bounded length. For fixed $x$, the Cook–Levin construction encodes its accepting computations as satisfiability, and a standard reduction maps that satisfiability decision to the NP-complete Exact-One language. This makes the language a universal decision starting point, not an assertion that the underlying verifier is invertible.

The constructive issue is to obtain one accepted $w$. A decision oracle for all prefixes of the verifier relation gives a uniform search-to-decision reduction: start with an extendible empty prefix, test its zero extension, keep it if extendible, otherwise keep one. The premise that the current prefix is extendible proves that one of the children is extendible. After at most the polynomial witness length many tests, the complete witness is obtained. Prefix extendibility itself belongs to NP and has a polynomial reduction to Exact-One. Thus a deterministic polynomial decision procedure for the NP-complete language suffices for polynomial witness construction for every NP verifier. Conversely a fixed deterministic procedure that returns a valid Exact-One witness within $C(N+1)^k$ steps on every satisfiable input gives a total polynomial decider by clocking it and accepting only verified outputs. On an unsatisfiable input no valid witness exists, regardless of the unclocked procedure's behaviour. This is the constructive form of the standard search–decision equivalence.

For a finite circuit $f$ and specified value $y$, the relation $f(w)=y$ is a verifier relation. Finding a preimage means finding one witness, not reconstructing an inverse function on the entire image or determining uniqueness. The projection-and-lift and direct-section methods above apply to their stated structural classes. Nothing in the general Cook–Levin reduction supplies a cheap compatible prefix or a general inversion algorithm by itself.

No universal tensor-rank, nullity, graph-width, affine-cover, exact-counting, hull-exactness, fixed-order selection, or interface-gluing condition is logically imposed on a positive resolution of the Clay problem. It suffices that the existence of a deterministic polynomial decider for one NP-complete language follow from sound mathematical results, by any route. The results from Theorem 9.1 through Proposition 12.2 give several concrete routes, exact general correctness and constructive polynomial-time subclasses, but not that unrestricted implication. Their polynomial bounds and the representation separations stand independently of a resolution of P versus NP.

### 12.6. Rank filtration, exact core extraction and amortised reconstruction on the same input

The preceding constructions supply a fully specified combination of the historical rank-filtration and cost-compensation arguments. The mathematical purpose of the combination is to preserve the achieved bounds while avoiding an unjustified requirement that a specific rank or representation decrease at every transition.

**Proposition 12.3 (Amortised exact core and rank-sensitive evaluation).** Consider the recursive degree-preserving reduction of §9.4, and at each productive stage allow Theorem 10.6b on the current two-port presentation. If the extraction removes at least one outside option, impose the independent outside equations and eliminate their coordinates; if it removes none, retain the input for the other operators. After the last productive round, decompose the retained factor list into rank-additive groups. For each group $i$, let $F_i$ denote the actual remaining representation and let $W_i$ be the charged work of one complete witness-or-rejection procedure on it. Then the construction is exact and its indexed work is bounded by

$$O\left(N^8+\sum_i W_i\right)$$

with the polynomial storage of the reduction, plus the storage of the chosen residual evaluators. The sum includes the residual calls' local construction, evaluation, verification and reconstruction work. In particular there is no product of the residual evaluator costs, and no repeated exact branch-decision phase is required.

*Proof.* At a maximum-transversal step with outside selected options, their linear rows are independent modulo the core. By Theorem 10.6b the restriction that imposes all their right-hand sides is equisatisfiable, and a core point with any attainable core word extends to it. In free coordinates the selected equations have full row rank, so imposing them lowers dimension by exactly the number of selected rows. Restricting the remaining factors to an affine space preserves the product form. All removed factors vanish identically on the restriction. Consequently this is a productive transition of the same kind counted by the dimension counter, with polynomial-cost preprocessing and reverse lifting. Computing the maximum transversal costs $O((n+m+2)^4)$ per scan; explicitly substituting the resulting affine parametrisation costs at most $O((n+m+2)^3)$. Other reduction sweeps have the bounds in §12.3. Each productive transition decreases the free dimension by at least one, so at most $n$ successful transitions and a final unsuccessful sweep occur. The same $O(N^8)$ indexed envelope remains valid. An exact rejection at any step is sound; an unsuccessful sufficient test is not a rejection.

On the retained rank-additive groups, arbitrary independently attainable local port words have a common preimage by §10.5. If any group is infeasible, the global system is infeasible. Otherwise assemble one local witness from each group and solve the common linear preimage system, followed by the stored inverse maps. The polynomial work for decomposition, core lifting, affine parametrisation and original verification fits in the same envelope. Hence local work is additive. ∎

The amortised step inequality of §12.4 is here instantiated with the number of free coordinates as $u$, zero potential on the productive reduction stages, and a polynomial charge per decrease. The final unsuccessful sweep and the final exact evaluators are charged explicitly rather than hidden in the potential. For a maximal packing in a retained product group, Proposition 9.12 gives a direct $3^{\nu_{0,i}}$ bound and therefore also a $3^{\kappa_i}$ bound. For an explicitly presented general quadratic group of bounded rank, Corollary 9.11a gives another constructive option with no assumption that the representation still consists of products. For a retained syndrome presentation, the full-coset, one-hole, grouped and streamed mixed routes of §10 may be used. Thus the rank filtration does not prescribe a single terminal representation.

**Corollary 12.3a (Local rank compensation, not global-rank enumeration).** If the final product groups have maximum polar half-ranks $\kappa_i$ and explicit sizes $L_i$, a complete deterministic schedule can use

$$O\left(N^8+\sum_i L_i^4(1+3^{\nu_{0,i}})\right)\subseteq O\left(N^8+\sum_i L_i^4(1+3^{\kappa_i})\right).$$

Here $L_i$ includes its full local matrix dimensions. In the same schedule, replace each summand by the minimum of the applicable original and quotient-sensitive estimates of §12.3, multiplying by their explicit polynomial prefactors. A fixed finite portfolio per group attains these upper bounds by interleaving complete methods. In particular, if every group has $\kappa_i\le c\log_2 N$ for a fixed $c$, the displayed estimate is at most $O(N^8+N^{5+c\log_2 3})$, even when the global maximum polar rank grows linearly and the global product of local enumeration counts is exponential. The logarithmic condition is only a sufficient specialisation; the other constructions may avoid the enumeration altogether.

*Proof.* Apply Proposition 12.3 and the packing estimate of §12.2 to each group. There are at most $N$ nonempty groups, and each $L_i=O(N)$ after the product reduction. Substitute $3^{\kappa_i}\le N^{c\log_2 3}$. No upper bound on the number of possible concatenated group words is used. ∎

For a concrete infinite family, take $m$ disjoint Exact-One triples. Eliminating their parity equations leaves $m$ independent products on $2m$ effective coordinates, with total maximum polar half-rank $m$ and phase dimension $m$. Every local product is solved by choosing one of its three allowed pairs and lifting. The original global count is $3^m$, and a witness is written with linear graph work. The global phase and packing indices remain large, but the additive local computation is linear in the number of constant-size factors. Connecting the factors by the exact two-state chain of §4.6 shows that independence is not the only mechanism of this type: a small number of distinct contextual states can likewise replace the Cartesian product. This is the explicit content of the recovered rank and work compensation; no general complexity conclusion is drawn from rank reduction alone.

### 12.7. Logical scope of the completed construction and of the Clay implication

The formal target of a positive resolution is a fixed deterministic polynomial-time decision procedure for an NP-complete language, or an equivalent mathematical implication establishing its existence. The Cook–Levin reconstruction in §12.5 shows why a fixed polynomial-time witness construction on satisfiable inputs would already suffice: running it with the proved time bound and verifying its output yields a total decision procedure. No separate polynomial bound for a discarded UNSAT branch, a particular blind-commitment implementation, or the full universal hypergraph is demanded by that implication. The degree-preserving reduction theorem, the exact independent-transversal extraction, the bounded-rank endgames and the compensation laws are established positive results toward this target.

For clarity, the following three assertions are distinct: (i) exact symbolic semantics for every instance; (ii) exact constructive termination for every instance with the parameter-sensitive work proved above; (iii) existence of a deterministic polynomial-time decision procedure for the complete language. The first two have constructive proofs here. The third would follow if a uniform polynomial bound were established for a complete witness construction, whether by applying the amortised law to a full run or by a different argument. The present paper does not deduce (iii) merely from (i) and (ii), from the separate existence of polynomial procedures on the exhibited families, or from the fact that every particular finite instance has a finite witness computation. Conversely none of these scope distinctions invalidates the previously proved constructive lemmas. They do not add a representation-specific condition to the Clay problem.

The rank-filtration route is therefore a sufficient route among others. Its stronger demand that every nonterminal state admit an efficiently certified rank-decreasing restriction is neither necessary for the combined constructive methods nor established by the recovered packing invariants. The exact plateau example of Proposition 9.12 shows why a requirement of strict maximum-packing decrease at each single restriction would be too strong. A dimension decrease, an exact quotient, or a direct section can terminate the reconstruction without such a decrease. The paper retains all these routes rather than identifying a particular sufficient hypothesis with the definition of a positive resolution.


### 12.8. Certified rank-progress hypothesis and the formal cost bridge

The rank-filtration construction distinguishes affine phase cancellation, certified equisatisfiable restriction, and exact evaluation of a terminal low-rank system. The certified rank-progress hypothesis is an alternative sufficient route to a general polynomial witness construction, distinct from the proved bounded-rank linearisation of Theorem 9.11. It is not required by the general reconstruction composition theorem or by the other constructive methods in this paper.

Let $S$ be the current affine parameter space, let $Q_S$ be the binary span of the restricted quadratic defects, and let

$$\mathcal V_S=\{B_q:q\in Q_S\},\qquad B_q(x,y)=q(x+y)+q(x)+q(y)+q(0)$$

be its polar space in affine coordinates. A hull-closed state is a fixed point of the exact affine defect and phase-cancellation closure, with no remaining nonzero affine member of $Q_S$. Let the terminal class consist of states for which every member of $\mathcal V_S$ has rank at most two, together with states already solved or refuted by a sound certificate. Proposition 9.10 decides the low-rank class by at most eight affine systems. The more general bounded-rank terminal construction is Theorem 9.11 and Corollary 9.11a.

**Hypothesis (certified rank progress).** For every hull-closed state $(S,Q_S)$ with a polar form of rank at least four, one can find, in polynomial work, an equisatisfiable affine restriction, certified by a retraction or a case-split retraction, that strictly decreases a well-founded rank measure of the polar configuration. For a uniform polynomial-time conclusion, the measure must have polynomially bounded initial height, and the full cost of recognising the terminal class, finding the restriction and its certificate, updating the representation, and lifting a witness must be polynomial in the original explicit input length.

The original formulation is recovered with the rank measure chosen for this particular strategy. No assertion is made that maximum polar rank or maximum packing must decrease at every step of an arbitrary successful construction. Proposition 9.12 exhibits the relevant plateaux. A multi-hyperplane restriction, a different rank measure, or a terminal section can bypass such a plateau. The hypothesis concerns the existence and effective construction of progress for the stated rank-filtration route, not the soundness of the already proved individual transformations.

**Theorem 12.4 (Certified reconstruction and amortised cost bridge).** Let $\mathcal I$ be a class of finitely represented instances with witness relation $\operatorname{Sat}(F,w)$. Let $\mathcal L\subseteq\mathcal I$ be a recognisable terminal class. Suppose the following data are given:

1. A certified step $F\mapsto F'$ with a lift $\ell_F$ satisfying
   $$\operatorname{Sat}(F',w')\Longrightarrow\operatorname{Sat}(F,\ell_F(w')),$$
   $$\exists w\,\operatorname{Sat}(F,w)\Longrightarrow\exists w'\,\operatorname{Sat}(F',w').$$
2. A nonnegative integer measure $\mu$ and an effective rule that, whenever $F\notin\mathcal L$, finds such a step with $\mu(F')<\mu(F)$.
3. A total terminal procedure on $\mathcal L$ that returns a sound witness whenever it returns one, and returns a witness on every satisfiable member of $\mathcal L$. For a witness-only procedure, a justified finite clock may supply totality as in Theorem 12.9.

For a finite chain $F=F_0\to\cdots\to F_t\in\mathcal L$, one terminal witness call followed by reverse lifting is sound and complete. In the abstract cost model charging at most $Q(N)$ for each transition and its associated lift, and at most $C(N)$ for the terminal call, the total charged work is at most

$$C(N)+Q(N)\mu(F).$$

If these charges bound actual computational work, $\mu(F)\le p(N)$, and $Q,C,p$ are polynomials, the resulting uniform procedure has polynomial time. Input construction and final output, when not included in the charges, are added separately.

*Proof.* Soundness of the composite lift follows by applying the first implication in reverse order. Completeness follows by applying the second implication forward until the terminal state; a terminal witness then lifts to a witness of the initial instance. Since the integer measure strictly decreases and is nonnegative, there are at most $\mu(F)$ transitions. The work bound follows either by summing the transition charges or by the amortised inequality in §12.4 with $u_i=\mu(F_i)$ and $\Psi_i=0$. Equivalently, induction on $\mu(F)$ gives

$$C(N)+Q(N)\mu(F')+Q(N)\le C(N)+Q(N)\mu(F).$$

This also proves termination and correctness when the terminal solver returns no witness: the forward completeness implication would otherwise be contradicted. ∎

**Corollary 12.4a (Application of certified rank progress).** Assume the certified rank-progress hypothesis with a uniform polynomial bound on all the costs and on the initial measure specified above. The exact low-rank procedure of Proposition 9.10, followed by backward lifting, decides Positive Exact-One in deterministic polynomial time. In particular, if the effective rank-progress steps are proper affine restrictions within the maintained affine coordinates, their number is at most the initial affine dimension $d\le n$. If the cost of a complete successful transition, including its search, closure, certificate and lift, is $O(N^a)$, and the terminal cost is $O(N^b)$ for fixed $a,b$, then

$$T(N)=T_{\rm init}(N)+O(N^{a+1}+N^b)+T_{\rm out}(N).$$

By the NP-completeness and search-to-decision implications in §§2 and 12.5, this sufficient hypothesis implies $\mathrm P=\mathrm{NP}$. It is not necessary to use certified rank progress to establish that conclusion by another route.

**Formal verification and scope.** The supplied Lean 4 construction formalises composition (`sound_all`, `complete_all`), one terminal call with reverse lifting (`reconstruct_sound`, `reconstruct_complete`), the exact Boolean existential projection and its explicit witness-reconstruction map, the telescoping inequality and its converse (`telescope_bound`, `premise_of_any_run`), and the measure-decreasing bridge (`run_correct`). Its abstract hypothesis structure supplies the next certified step and the strict decrease. The recursive definition is noncomputable as supplied; its numerical cost component charges $Q$ and $C$ by definition. Thus the reported successful Lean compilation establishes the conditional mathematical implication and abstract cost bound, not a machine-level implementation or an independently derived polynomial step price. This section was checked against the supplied source, but that compilation was not repeated for this paper. Certified rank progress remains a hypothesis of this particular strategy. The proof of the bridge, the exact projection identity, and the cost-compensation theorem do not depend on it.


### 12.9. Exact packing selection and feasible value selection

The complete rank-filtration analysis now separates choice of the linear coordinates from choice of their values. Theorems 9.13–9.14 and Corollary 9.14a establish the exact maximum rank identity, the fixed-order greedy law and the two-coordinate decrease. Proposition 9.15 computes the complete single-normal maximum-packing core relative to an optimum oracle. Consequently the structural availability of a rank-reducing pair is not an outstanding mathematical question. A pure packing descent reaches zero after exactly $g$ pair contractions in the fixed-order greedy construction; with maximum-packing descent the analogous count is $\nu^*$. A one-dimensional contraction can reduce the maximum by at most one. These are finite linear bounds, not statements about the cost of determining feasible factor values.

For each selected pair, its three permitted settings partition the solutions of the current instance into at most three disjoint sets. One or more of these sets may be nonempty on a satisfiable input. Evaluating all three by recursive OR is exact, with the established exponential packing bound. If a separate exact construction finds one nonempty branch in polynomial work, no enumeration of the other branches is needed. This is precisely the adaptive prefix-extension argument applied to packing coordinates. It does not create an additional Clay obligation: a successful constructive section, a matching reduction, a syndrome absorption or any other witness method may bypass such choices entirely. The proven cost bridge of Theorem 12.4 applies whenever its hypotheses are justified, and other routes can instantiate the more general telescoping law with a different potential or no rank measure at all.

The same distinction applies to a finite portfolio of sound equisatisfiable operators. Suppose each successful operator supplies a lower-dimensional equivalent instance and a witness lift. If a fixed schedule tries them sequentially, the cost of finding a successful operator is at most the sum of their individual charged attempt costs. Each success preserves existence, so no successful step has to be undone merely because another available step was not chosen. This is safety with respect to feasibility, **not** confluence of their normal forms: different valid restrictions can retain different solution subsets. For instance $xy=0$ admits both restrictions $x=0$ and $y=0$; neither resulting restricted relation equals the other. The schedule remains correct if an exact terminal evaluator is called at any state where its productive operators stop. A polynomial bound for just the productive operator chain is proved by the dimension argument of §12.3, whereas the terminal evaluator is charged separately. Requiring coverage of one particular list of operators is therefore a sufficient strategy only.

The pure-packing affine-leaf bound of Proposition 9.16 and the graph/selector witnesses of §11 also forbid an inference in the other direction: failure of a fixed descent or a large maximum-packing parameter does not prove that the original instance is difficult. The number of realised boundary words must be distinguished from the number of linear coordinate settings. In particular, an observed packing number of 32 alone is not a proof of a $(3/2)^{32}$ lower bound for an arbitrary residual's affine cover, since the actual projection may be much smaller than the pure-packing product relation. Likewise a proof-size lower bound for a discarded branch cannot be applied automatically to construction of a witness on a different branch.

The finite historical checks of fixed-order packing, refutation hierarchies and repair directions are not new proof assumptions. The supplied research record reports six unresolved closure-only trials out of 120 inputs at two tested sizes, with greedy packing sizes $4,5,6,15,32,32$ on those unresolved states. It explicitly notes that hull-exactness was not checked at those sizes. These data are compatible with large packing at some stalls but establish no asymptotic law and no general obstruction to reconstruction. No new experiments have been performed here.

The logical conclusion is thus narrower and stronger than a demand to complete a specific rank-reducing algorithm: all proved parts of the rank mechanism can be used, with the exact finite-field identification eliminating the formerly conditional packing-rank transfer. The unconditioned inclusion of the complete language in deterministic polynomial time is not inferred from that transfer alone. The paper retains certified rank progress as one sufficient route, with the remaining premise about effective certified branch choice stated explicitly, and keeps independent the wider constructive and amortised routes.


### 12.10. Uniform reconstruction without repeated symbolic construction

The existential identity of Theorem 9.1 gives a section of every nonempty one-bit fibre. Its repeated use can be formulated without making any commitment to the representation of an intermediate relation. The following explicit execution theorem separates building a representation, testing it at a single context, and reusing it for the reverse lift. It supplies the machine-level interpretation of the abstract elimination and reconstruction cost laws, rather than assuming that a semantic projection is a unit-time operation.

**Theorem 12.5 (Stored elimination chain and exact reverse evaluation).** Let $R_0(x_1,\ldots,x_n)$ be an explicitly represented Boolean relation. For $i=1,\ldots,n$, let a deterministic construction on a representation $A_{i-1}$ of $R_{i-1}$ produce a representation $A_i$ of

$$R_i(x_{i+1},\ldots,x_n)=\bigvee_{b\in\{0,1\}}R_{i-1}(b,x_{i+1},\ldots,x_n).$$

Here the representation may change between stages; the equality is semantic. Suppose the construction costs $c_i$ elementary machine operations, and a single evaluation of $A_i$ at a specified context costs at most $e_i$. Charge the original encoding by $c_0$. Then a complete decision with witness uses one construction at each stage and, on a satisfiable input, at most one evaluation of each stored representation, with total work

$$W\le c_0+\sum_{i=1}^n c_i+\sum_{i=0}^n e_i+O(n^2)+T_{\rm out}.$$

If the stored objects have total encoded size $S_{\rm store}$ and the maximum temporary working space of one operation is $S_{\rm temp}$, a direct implementation uses $O(S_{\rm store}+S_{\rm temp}+n+\log(n+1))$ bits besides storage for object addresses and the output. For separately stored objects, one may charge another $O(n\log(S_{\rm store}+n+2))$ address bits.

*Proof.* Build and retain the sequence $A_0,\ldots,A_n$. Since the denoted relation $R_n$ has no remaining free coordinate, one evaluation gives a Boolean scalar. If this scalar is zero, exactness of all projections proves that the original relation is empty. Otherwise start with the empty tuple, which satisfies $R_n$. Suppose a tuple $y$ satisfies $R_i$. Evaluate $R_{i-1}(0,y)$. If it is true, choose $x_i=0$; if it is false, exactness of the existential projection implies $R_{i-1}(1,y)=1$, so choose $x_i=1$. The extended tuple now satisfies $R_{i-1}$. Induction from $i=n$ down to $1$ yields an accepted original tuple. The chosen value is exactly the cofactor-failure indicator in Theorem 9.1. No representation is reconstructed during this reverse induction, and no separate test of the second branch is necessary. A complete context can be copied into an evaluation buffer in $O(n)$ work; doing so $n+1$ times costs $O(n^2)$. The listed operations and their storage bounds give the result. ∎

If each actual construction and evaluation is bounded by $M(N)$ in the original input length, this gives $O((n+1)M(N)+c_0+n^2+T_{\rm out})$ work. This is a more direct accounting of the stored execution than recursively re-evaluating the construction expression for each suffix. A bound on the size of the *output* of a projection alone is not a bound on the cost of constructing that output, nor on the cost of its later evaluation. In particular the abstract cost functions used in the formal elimination framework require an implementation-specific interpretation. The theorem makes that interpretation explicit. It does not impose stored elimination as the required method of proving $P=NP$.

### 12.11. Algebraic witness extraction with bounded residue arithmetic

The tensor and phase representations in §§4–7 contain large formal sums, sometimes with both signs. The output value of a valid restricted count is small in bit length even when a circuit computing it has much larger intermediate integers. An exact quotient of integer arithmetic suffices to prevent those intermediate bit lengths from entering the evaluation cost. This is a different compensation from reducing the number of summands or the rank of a Boolean phase space.

For a relation $R\subseteq\{0,1\}^n$ define its two-literal generating polynomial over $\mathbb Z$ by

$$G_R(u)=\sum_{x\in R}\prod_{i=1}^n u_{i,x_i}.$$

For a domain box $D=\prod_i D_i$, where $D_i\subseteq\{0,1\}$, let $u^D_{i,b}=[b\in D_i]$. Then

$$G_R(u^D)=|R\cap D|,\qquad 0\le G_R(u^D)\le 2^n.$$

It is sufficient for a counting circuit to agree with this polynomial on the Boolean domain masks. A formal identity of polynomials outside those masks is not needed for the following result.

**Theorem 12.6 (Exact restriction counts and witness extraction modulo a power of two).** Let an explicitly constructed division-free arithmetic DAG with $s$ binary arithmetic gates, literal inputs $u_{i,b}$ and binary-encoded integer constants compute $G_R$ on all Boolean masks $u^D$. The permitted operations are addition, subtraction and multiplication. Let $L_C$ be the bit length of the circuit encoding, including constants, and $T_C$ its construction cost from the original instance. Then decision and one witness are obtained by at most $n+1$ evaluations of that same circuit, with indexed elementary integer-bit work

$$O\bigl(T_C+L_C+(n+1)^3(s+n+1)+T_{\rm out}\bigr),$$

where the bit operations to manipulate circuit addresses are charged separately as in §12.1. Space for a direct stored evaluation is $O(L_C+(s+n+1)(n+1))$ bits, besides address bookkeeping and construction workspace. These bounds do not depend on the maximum magnitude of an intermediate integer in an evaluation over $\mathbb Z$.

*Proof.* Put $B=n+1$ and $M=2^B$. Reduction modulo $M$ is a ring homomorphism, so every node computed with residues represents the corresponding integer node modulo $M$. Constants are reduced directly from their encodings by retaining the low $B$ bits and handling the sign modulo $M$. This takes $O(L_C+(s+n+1)B)$ work, charged within the displayed bound. The output residue of a domain-mask evaluation is its exact count, since the nonnegative count is strictly smaller than $M$. Addition and subtraction cost $O(B)$ bit operations, and truncated schoolbook multiplication costs $O(B^2)$; each node is evaluated once in topological order. Thus a mask evaluation uses $O((s+n+1)B^2)$ elementary bit operations. The array of node values has the stated storage size.

Evaluate first at the full domain. A zero result is equivalent to emptiness. For a positive result, keep an extendible domain box and test the restriction $x_i=0$ at the next free coordinate, setting $u_{i,1}=0$. If its count is positive, retain it. Otherwise its complementary restriction has positive count because the two disjoint restricted counts sum to the current count. Retain the latter by setting $u_{i,0}=0$ and restoring $u_{i,1}=1$. After $n$ restrictions there is only one possible tuple and the maintained count is positive. It is the required witness. Only $n+1$ evaluations have occurred, all of the original circuit. The cost follows with $B=n+1$. ∎

The proof needs neither a prime modulus nor a field inverse. In particular it avoids the false conclusion that a zero residue modulo an arbitrary small prime implies unsatisfiability. The modulus here is chosen strictly larger than the largest possible final count. Division gates, arbitrary rational functions and operations such as a comparison of signed intermediate integers are not covered by the ring-homomorphism argument. The same proof applies to a nonnegative integer-weighted count if an independently known upper bound $2^B-1$ on every queried final value is available, and every feasible word has positive weight. Its arithmetic cost becomes $O((n+1)(s+n+1)B^2)$ after reducing constants. This is a sufficient circuit-based witness mechanism, not a necessity statement about the original language.

**Corollary 12.6a (Positive monomial selection without counts).** Suppose instead that the circuit is over $\mathbb N$, uses only addition and multiplication with nonnegative integer constants, and computes the formal polynomial $G_R$. A witness can be extracted in $O(L_C+s+n)$ indexed work after the circuit has been constructed, without evaluating any large integer.

*Proof.* Evaluate each gate only for nonzero support: a positive constant or a literal variable is marked true, a zero constant false, addition takes OR and multiplication takes AND. Because coefficients are nonnegative, this precisely detects whether the gate polynomial is nonzero. If the root is false there is no witness. Otherwise recursively choose a marked child at every addition and both children at every multiplication, using one fixed choice per visited addition gate. A selected monomial exists at every visited gate: a positive constant selects its empty monomial, a literal selects itself, and the two operations select a child monomial or the product of child monomials. Consequently the selected root monomial has positive coefficient in $G_R$. By definition of $G_R$, it contains exactly one literal variable $u_{i,b}$ for each coordinate $i$ and specifies a tuple in $R$. Although the circuit is a DAG and its expansion can repeat nodes, the support of the selected root monomial is the union of the literal leaves reachable under the chosen edges. Mark these nodes once, without traversing the expanded tree. Any repeated occurrence of a literal would give an exponent at least two in the selected monomial, contradicting the formal identity with $G_R$; the union therefore suffices to read the witness. The topological scan and selected-edge traversal are linear in the explicit circuit description, with an additional scan of the $n$ output coordinates. ∎

This is the algebraic form of a one-pass witness in a nonnegative compiled relation. It does not require the expanded monomial list, its cardinality or the largest coefficient at intermediate nodes. Cancellation in a signed circuit prevents the same support-only traversal; Theorem 12.6 handles signed arithmetic by exact residues instead. Both are instances of the distinction between an explicit representation and the work of a supported operation on it. Neither gives a universal polynomial construction of such circuits.

**Corollary 12.6b (Exact modular evaluation of a compressed syndrome sum).** In the paired-port syndrome instance of §10.1 let $p_j\in A_j\subseteq\mathbb F_2^2$, $j=1,\ldots,m$, and require $\sum_j H_jp_j=t$ in $\mathbb F_2^D$. Use $2m$ binary coordinates, one for each port bit. Its unnormalised generating expression is

$$K(u)=\sum_{\lambda\in\mathbb F_2^D}(-1)^{\lambda\cdot t}\prod_{j=1}^m\left(\sum_{p\in A_j}(-1)^{\lambda\cdot H_jp}u_{j,1,p_1}u_{j,2,p_2}\right).$$

For every Boolean domain mask, $K(u)=2^D G_R(u)$, where $R$ is the relation of attainable port words satisfying the syndrome equation. It can therefore be evaluated modulo $2^{D+2m+1}$, with the representative integer output divided exactly by $2^D$, to obtain the exact restriction count. Any explicit division-free arithmetic circuit for $K$ on the domain masks, constructed in work $T_K$, of encoding length $L_K$ and $s_K$ arithmetic gates, permits one verified port witness or a proof of emptiness with indexed work

$$O\bigl(T_K+L_K+(2m+1)(s_K+2m+1)(D+2m+1)^2+T_{\rm lift}+T_{\rm out}\bigr).$$

*Proof.* Expand the product only as a mathematical identity. The coefficient of the weight of a given port word $(p_j)$ is the character sum over $\lambda$ at $t+\sum_jH_jp_j$. By pairing characters along a coordinate on which this vector is nonzero, the sum is zero unless the vector vanishes, and is $2^D$ in the latter case. Thus on masks $0\le K(u)\le 2^{D+2m}$; the chosen residue ring is large enough to recover it exactly. Apply the proof of Theorem 12.6 to these scaled nonnegative counts, with $B=D+2m+1$ and $n=2m$. In fact no division is needed for the witness tests: positivity of $K$ and of $G_R$ are equivalent. If a count is requested, division by $2^D$ is a shift of the exact final nonnegative representative, not a division inside the residue ring. A recovered port word lifts by the original linear system as in §10.1. ∎

This statement gives a direct criterion for the use of any effective algebraic compression of the character sum: repeated restrictions can be evaluated through the same circuit, and signed cancellations are retained exactly even when an unreduced intermediate has very many bits. The explicit Fourier enumeration is already an instance; the theorem does not equate that enumeration with a polynomial circuit construction. It also applies independently of whether a rank-lowering retraction exists. Counting or supplying a circuit for all restriction counts is a possible sufficient route, strictly different from demanding that every witness algorithm compute those counts.

### 12.12. Uniform selection among constructive methods without a recognition oracle

The established witnesses and counterwitnesses show that identifying the best representation can be harder than producing one solution in a representation adapted to the input. The following elementary uniformisation of the search removes the need to identify the appropriate method in advance. It extends the fixed finite portfolio used in §12.3 to input-dependent method descriptions of logarithmic length. The argument is a universal-search argument with explicit accounting, not an assumed complexity collapse.

**Theorem 12.7 (Logarithmic-description witness uniformisation).** Fix a conventional binary encoding of deterministic machines, with an effective universal simulator. Let $R(x,w)$ be a polynomial-time verifier, with accepted witnesses of length at most a fixed polynomial $b(N)$, where $N=|x|\ge2$. Suppose there are fixed constants $a,c,C,k\ge0$, with $a,c,k$ chosen integral without loss of generality and $C\ge1$, such that, for every $x$ admitting a witness, there exists a machine description $p_x$ satisfying

$$|p_x|\le a\lceil\log_2(N+1)\rceil+c,\qquad T_{p_x}(x)\le C(N+1)^k,$$

and that execution halts with an accepted witness. The description may depend on $x$; it need not be supplied as advice or efficiently recognised. Then the language of inputs admitting a witness lies in $P$, and one accepted witness is constructed in deterministic polynomial time.

*Proof.* Put $\ell=a\lceil\log_2(N+1)\rceil+c$ and $t=\lceil C(N+1)^k\rceil$. Enumerate every binary string of length at most $\ell$ and simulate its machine, if the encoding is valid, on $x$ for $t$ machine steps. This is a fixed deterministic algorithm, with the constants in its finite description. Reject malformed encodings; do not accept an invalid, incomplete or excessively long output. Whenever a simulated machine halts with an output of length at most $b(N)$, apply the original verifier. Return the first accepted witness. If no candidate supplies one, return rejection. The premise ensures acceptance of every satisfiable input. Verification ensures rejection of every unsatisfiable input, including those on which individual simulated programs give arbitrary outputs or do not halt.

The number of strings examined is $2^{\ell+1}-1\le 2^{a+c+1}(N+1)^a$. A simple sequential universal simulator can store the explicit machine table, its tape or tapes and head positions, scanning the table and stored configuration on each simulated step. A standard fixed finite-alphabet, fixed-tape machine encoding suffices; other reasonable models have polynomial simulations. Such an implementation costs at most $O((N+\ell+t+1)^3)$ elementary steps per candidate: decoding takes polynomial work, the occupied tape region has length $O(N+t)$, and even repeated full scans and address bookkeeping fit this conservative cubic bound. A halted candidate is verified at cost $V(N)$, with $V$ a fixed polynomial including the output-length test. Consequently the total work is at most

$$O\left(2^\ell\bigl((N+\ell+t+1)^3+V(N)+1\bigr)\right).$$

If $V(N)=O((N+1)^v)$, this is $O((N+1)^{a+\max\{3,3k,v\}})$, since $\ell=O(\log(N+1))$. All constants are independent of the input. No recognised structural parameter or certificate of the candidate's running time is needed during this clocked execution. ∎

For a finite family of fixed algorithms the description length is bounded by a constant, and the ordinary interleaved portfolio is usually cheaper than the conservative universal simulation used in the proof. The additional content of Theorem 12.7 is that the chosen procedure may vary with the particular instance even across an unbounded collection of methods, provided its description length and execution bound have the indicated uniform bounds. This includes a fixed interpreter with $O(\log N)$ bits selecting a member of a polynomial-size family of constructions. The interpreter, its input-dependent computations and any data it generates are part of the simulated work. A polynomial-size advice string, a precomputed witness of length $n$, or an arbitrary exponentially large library entry cannot in general be substituted for the logarithmic description bound: enumerating all such strings would no longer give the polynomial estimate.

**Corollary 12.7a (Universal verified search without an input-specific time bound).** There is a fixed deterministic partial witness procedure $U$ that does not contain the constants $a,c,C,k$ of Theorem 12.7, yet runs in polynomial time on every satisfiable input if that theorem's premise holds. In particular, for Positive Exact-One this premise is equivalent to $P=NP$.

*Proof.* In round $j=0,1,2,\ldots$, enumerate all binary descriptions of length at most $j$ and simulate each for $2^j$ steps, starting from the original input. Verify halted outputs as above and stop at the first accepted witness. This is a uniform, effective program and never returns a false witness. For a successful candidate of length $\ell_x$ and time $t_x\ge1$, the round

$$J=\max\{\ell_x,\lceil\log_2 t_x\rceil\}$$

includes it. The total work through that round is bounded by

$$O\left(\sum_{j=0}^J 2^j((N+j+2^j+1)^3+V(N)+1)\right)$$

$$\subseteq O\left(2^J((N+J+2^J+1)^3+V(N)+1)\right),$$

using monotonicity and the geometric sum. Since $2^J\le 2\max\{2^{\ell_x},t_x\}$, logarithmic descriptions and uniformly polynomial witness times imply a fixed polynomial bound on all satisfiable inputs. Clocking $U$ at that proved bound yields a total decision as in §12.5. Conversely if $P=NP$, the standard search-to-decision reduction for Positive Exact-One gives a fixed polynomial-time witness algorithm, hence a constant-length description satisfying Theorem 12.7. ∎

This result uses the same verifier on every candidate. It does not certify the correctness of unsuccessful programs or require the original methods to be complete deciders. The existence of a short, fast successful method for every satisfiable input is the sufficient premise; neither the number of historical research results nor the existence of an effective search over all finite methods establishes that premise. The formal equivalence explains why the search can be restricted to the positive side without requiring an independent UNSAT certificate procedure. It also gives an architecture-neutral interpretation of the historical finite-library and zero-rediscovery arguments.

### 12.13. Time-class transfer and the exact scope of the final implication

The formal positive-resolution target can be expressed without specifying an algorithm in the statement of a theorem. The following standard time-class distinctions are included to avoid conflating the existence of exact symbolic evaluation, a deterministic exponential-time bound, and an existential polynomial-time result.

$$P=\bigcup_{k\ge1}\mathrm{DTIME}(N^k),\qquad NP=\bigcup_{k\ge1}\mathrm{NTIME}(N^k),$$

$$E=\bigcup_{c\ge1}\mathrm{DTIME}(2^{cN}),\qquad \mathrm{EXPTIME}=\bigcup_{k\ge1}\mathrm{DTIME}(2^{N^k}).$$

The deterministic time hierarchy gives $P\subsetneq E\subsetneq\mathrm{EXPTIME}$ [AB09]. Direct enumeration of nondeterministic computations gives $NP\subseteq\mathrm{EXPTIME}$, independently of any positive resolution. A symbolic quantified expression of polynomial description length with exact evaluation in exponential time is therefore consistent with all these classical inclusions.

**Proposition 12.8 (Padding transfer of a positive resolution).** If $P=NP$, then $\mathrm{EXPTIME}=\mathrm{NEXPTIME}$, where $\mathrm{NEXPTIME}=\bigcup_{k\ge1}\mathrm{NTIME}(2^{N^k})$.

*Proof.* Let $L$ be accepted in nondeterministic time $2^{N^k}$ for some fixed $k$ (enlarging the exponent or the constant if necessary). Consider the padded language

$$L_{\rm pad}=\{x\#1^{2^{|x|^k}}:x\in L\}.$$

On an input of length $M$, verify the delimiter and padding length in polynomial time in $M$. For example, count the padding length in binary and compare with the required power of two, rejecting if the exponent exceeds the bit length of $M$; no exponentially long object needs to be constructed on a malformed short input. The original nondeterministic computation takes at most polynomial time in the padded length $M$. Thus $L_{\rm pad}\in NP$. If $P=NP$, a deterministic polynomial-time decider for this padded language exists. On input $x$ of length $N$, explicitly construct the padded word in $2^{O(N^k)}$ work and run that decider in $M^{O(1)}=2^{O(N^k)}$ time. Hence $L\in\mathrm{EXPTIME}$; the reverse inclusion is unconditional. ∎

The proposition does not imply $E=\mathrm{EXPTIME}$, nor does the inclusion of an NP-complete language in EXPTIME imply its membership in $P$. The change of input length in the padding construction is essential. Conversely, an indirect derivation of the existence of a fixed deterministic polynomial-time decider suffices for the official P versus NP problem [Cook], regardless of whether the proof supplies an explicit executable implementation or an optimal exponent.

The results of §§12.10–12.12 strengthen the constructive alternatives in the paper in three separate ways: they charge only the stored elimination stages actually built and evaluated, bound the arithmetic even in the presence of exact signed cancellations, and remove advance recognition of the successful member of a uniformly affordable portfolio. Their hypotheses are explicit. The additional theorems do not assert that every instance admits a polynomial-sized evaluable elimination chain, a polynomial-size exact counting circuit, or a fast logarithmically described witness procedure. None of these particular sufficient premises is added to the definition of a positive resolution, and none is inferred from EXPTIME membership. The established structural separations and exact compensation identities remain unconditional within their stated domains.

### 12.14. Uniform amortised closure of certified reconstruction

A structural extension that increases the dimension of at least one of a fixed family of subspaces $W_i\le V_i$ has at most $\sum_i\dim V_i$ strict steps. For a finite monotone profile with additional coordinates in finite ordered domains $D_j$, the analogous rank-sum potential gives at most

$$\sum_i\dim V_i+\sum_j(|D_j|-1)$$

strict steps. Both statements follow by charging each strict increase to a bounded integral potential. They are bounds on the number of successful extensions, not on the cost of finding an extension.

**Theorem 12.9 (Certified reconstruction with an amortised clock).** Suppose that a single deterministic procedure for Positive Exact-One performs certified reductions and terminal operations with the following properties:

1. On every satisfiable input the specified deterministic procedure has a completed execution returning a terminal witness and lifting it to the original input; selecting each step is part of the executable procedure.
2. All costs on these executions, including selection, construction, failed attempts, terminal evaluation and lifting, are charged to the inequality of §12.4, apart from polynomial initialisation and output verification.
3. The initial counter and potential obey independently established uniform polynomial bounds $u_0\le p(N)$ and $\Psi_0\le B(N)$. The multiplier $Q(N)\ge0$ is bounded by a fixed polynomial in the original input length; all intermediate and terminal counters and potentials satisfy the nonnegativity and bounds of §12.4. The polynomials and the procedure are fixed independently of the input.

Then the language belongs to P and hence $P=NP$.

*Proof.* The telescoping inequality gives a fixed polynomial $T(N)$ bounding the complete work on every satisfiable input. Run the deterministic procedure with that clock, accepting only if it returns a witness verified against the original instance. Reject if the clock expires or if it terminates without a valid witness. On a satisfiable input the verified witness is returned within the clock. On an unsatisfiable input no valid witness exists. The clocked machine is therefore a polynomial-time decider on all inputs. ∎

The criterion does not require an efficient refutation of every unsuccessful branch, a polynomial-size explicit global relation, a particular pivot class, or a particular parameter to decrease on every elementary step. It requires a bound on actual executable work for the constructive procedure. It is sufficient, not a restriction on all possible proofs of $P=NP$.

**Corollary 12.9a (Recognition-free composition).** Consider a fixed finite collection of sound witness procedures, with an explicit polynomial clock for each. If at least one returns a verified witness within its clock on each satisfiable input, sequentially execute all clocked procedures, accepting on the first verified witness. This is a polynomial-time decider.

*Proof.* A fixed sum of polynomial clocks is polynomial. Sound verification precludes acceptance on unsatisfiable inputs; the coverage premise guarantees acceptance on satisfiable inputs. ∎

The same construction can be used after certified polynomial-work preprocessing. In particular the bounded-rank method (Theorem 9.11), the packing evaluator (§9.5), the syndrome evaluator (Theorem 10.1c) and the hybrid reconstruction of Theorem 10.15 form exact complementary terminal procedures. Their polynomially clocked combination covers the union of their respective polynomial-cost classes without requiring advance identification of a successful method. This gives a constructive result on that union, not a universal coverage theorem.

### 12.14a. Constructive self-completion: rank, profile and integral-lattice stabilisation

The preceding clock theorem separates successful progress from the work of obtaining it. We now give three explicit bounds on the number of strict extensions of an inductive relation, including the least-fixed-point property and a quantitative connection to the amortised clock. These are bounds on the completion of a specified representation class. They do not presuppose that every such class separates every accepting and rejecting state.

Let $\Omega$ be a finite state set, $v_0\in\Omega$ an initial state, and $\mathcal E\subseteq\Omega\times\Omega$ a directed transition relation. For $I\subseteq\Omega$, write

$$\operatorname{Succ}(I)=\{w:\exists v\in I,\ (v,w)\in\mathcal E\},\qquad \mathcal B(I)=\{(v,w)\in\mathcal E:v\in I,\ w\notin I\}.$$

A set is inductive when $\operatorname{Succ}(I)\subseteq I$. The anti-join $\mathcal B(I)$ is empty exactly when $I$ is inductive. The completion operation selects a violating edge from this anti-join and adds its endpoint to the maintained observation domains, not necessarily to an explicit list of all states. All the constructions below start with a representation containing $v_0$. An inductive result therefore contains every state reachable from $v_0$, regardless of whether it contains additional states. In particular, if the computed inductive set excludes a specified set of forbidden states, those states are unreachable. Mere inclusion of a forbidden state does not establish its reachability.

**Theorem 12.9b (Joint affine-hull self-completion over several fields).** For fixed fields $K_i$ and observations $\phi_i:\Omega\to K_i^{d_i}$, initialise

$$W_i^{(0)}=\operatorname{span}_{K_i}\{(1,\phi_i(v_0))\},\qquad I_W=\{v:\forall i,\ (1,\phi_i(v))\in W_i\}.$$

Whenever $(v,w)\in\mathcal B(I_W)$, replace every $W_i$ by $W_i+K_i(1,\phi_i(w))$. Every such extension is strict in at least one component. The number of extensions, independently of the size of $\Omega$ and of the length of any reachable execution, is at most

$$K_{\mathrm{aff}}=\sum_i d_i.$$

When the anti-join is empty the resulting relation is the least inductive relation containing $v_0$ among the relations of the form $I_W$ with the given observations. This conclusion is independent of the order in which violating edges are chosen.

*Proof.* If $w\notin I_W$, one of its augmented observations is not in the corresponding $W_i$, so that component gains one dimension. Every $W_i$ is contained in $K_i^{d_i+1}$ and starts with dimension one, since the first coordinate of the initial observation is one. The integer $u(W)=\sum_i(d_i+1-\dim W_i)$ is nonnegative, starts at $\sum_i d_i$, and falls by at least one at every extension. All old members of $I_W$ remain members and $w$ becomes a member. Hence, after at most $K_{\mathrm{aff}}$ extensions, no further violating edge can exist.

For minimality, let $J=I_{W^*}$ be any inductive relation in the given class containing $v_0$. The initial spaces are contained in $W_i^*$. If the current spaces are contained in $W_i^*$, then $I_W\subseteq J$. For a chosen violating edge $(v,w)$, inductivity of $J$ gives $w\in J$, so every newly adjoined vector already belongs to $W_i^*$. Induction preserves these inclusions. The final relation is itself inductive and contains $v_0$, and is contained in every such $J$. This proves leastness and order independence of the represented final relation; it does not require the separate stored bases to be unique. ∎

**Theorem 12.9c (Mixed-field completion with finite profile domains).** In addition to the affine observations of Theorem 12.9b, fix finite nonempty domains $D_j$ and observations $\psi_j:\Omega\to D_j$. Initialise $R_j=\{\psi_j(v_0)\}$, and define

$$I_{W,R}=\{v:\forall i,\ (1,\phi_i(v))\in W_i,\quad \forall j,\ \psi_j(v)\in R_j\}.$$

For a violating edge ending at $w$, extend each $W_i$ as above and replace $R_j$ by $R_j\cup\{\psi_j(w)\}$. This process has at most

$$K_{\mathrm{mix}}=\sum_i d_i+\sum_j(|D_j|-1)$$

strict extensions and returns the least inductive relation in this representation class containing $v_0$. In the particular case of $m$ profile domains $D_j=\mathcal P(\mathbb F_3)$, the bound is $\sum_i d_i+7m$.

*Proof.* Use the nonnegative integer

$$u(W,R)=\sum_i(d_i+1-\dim W_i)+\sum_j(|D_j|-|R_j|).$$

Initially it equals $K_{\mathrm{mix}}$. An endpoint outside $I_{W,R}$ violates at least one affine or profile membership test. Thus at least one dimension or one profile cardinality increases, and no component decreases. The endpoint becomes a member. The bound follows. For leastness, take any inductive relation in the class containing $v_0$; all initial components are contained in its components. Inductivity puts each chosen endpoint in that relation and therefore preserves all componentwise inclusions under the update. The same induction as in Theorem 12.9b finishes the proof. The special case uses $|\mathcal P(\mathbb F_3)|=2^3=8$. ∎

The finite-profile contribution measures the number of distinct profiles admitted, not the numerical magnitude or number of bits of a profile label. In particular an exponentially large domain need not give a polynomial bound merely because its labels have short descriptions.

**Theorem 12.9d (Integral-lattice self-completion and index-bounded closure).** Let $d\ge1$, let $\phi:\Omega\to\mathbb Z^d$, and put $a(v)=\phi(v)-\phi(v_0)$. Let $H\ge1$ bound $|a(v)_i|$ for all states and coordinates. Initialise $\Lambda_0=\{0\}$ and define $I_\Lambda=\{v:a(v)\in\Lambda\}$. For a violating edge ending at $w$, set $\Lambda\leftarrow\Lambda+\mathbb Za(w)$. Every update is strict. The number of extensions is at most

$$K_{\mathbb Z}=d+\left\lfloor d\log_2(\sqrt d\,H)\right\rfloor.$$

For Boolean observations $H=1$, this is $O(d\log(d+1))$. For observations whose coordinate differences have at most $b$ magnitude bits, it is $O(d(b+\log(d+1)))$. The result is the least inductive relation of the form $I_\Lambda$ containing $v_0$. If finite profile domains are included in the same relation and are updated simultaneously, the number of strict extensions is bounded by $K_{\mathbb Z}+\sum_j(|D_j|-1)$.

*Proof.* Consider first the lattice-only process. For any finite prefix of strict extensions, list the generators that increase rational rank as $u_1,\ldots,u_r$, in their original order, where $r\le d$. They are linearly independent over $\mathbb Q$. Let $L=\sum_{k=1}^r\mathbb Zu_k$, and for every stage $t$ let $\Gamma_t=\Lambda_t+L$. These augmented lattices have common rank $r$ and the same rational span, since every generator of the prefix belongs to the rational span of the rank-increasing generators. A rank-increasing extension leaves $\Gamma_t$ unchanged: its new generator is already in $L$.

A same-rank strict extension $\Lambda_{t+1}=\Lambda_t+\mathbb Zw$ remains strict after augmentation. Indeed, $w\in\mathbb Q\Lambda_t\setminus\Lambda_t$. If $w$ belonged to $\Lambda_t+L$, subtract the part in $\Lambda_t$ and the earlier rank-increasing generators. A linear combination of the later rank-increasing generators would lie in $\mathbb Q\Lambda_t$. Those later generators are linearly independent modulo $\mathbb Q\Lambda_t$, by their definition as successive rank increases. Their coefficients must all be zero, forcing $w\in\Lambda_t$, a contradiction. This augmentation is essential: a direct multiplication of indices across changing ranks would not be justified.

For $r>0$, write $\operatorname{covol}(\Gamma)$ for the Euclidean covolume of a rank-$r$ lattice in its real span. A strict same-rank enlargement has integral index at least two, so $\operatorname{covol}(\Gamma_t)/\operatorname{covol}(\Gamma_{t+1})\ge2$. Initially $\Gamma_0=L$, and Hadamard's inequality gives $\operatorname{covol}(L)\le\prod_{k=1}^r\|u_k\|_2\le(\sqrt d\,H)^r$. Every rank-$r$ integral lattice has covolume at least one: for an integer basis matrix $B$, its squared covolume is $\det(B^\top B)$, a positive integer. If $s$ denotes the number of same-rank strict extensions in the prefix, we therefore obtain

$$2^s\le[\Gamma_{\mathrm{last}}:L]=\frac{\operatorname{covol}(L)}{\operatorname{covol}(\Gamma_{\mathrm{last}})}\le(\sqrt d\,H)^r.$$

Consequently $s\le\lfloor r\log_2(\sqrt d\,H)\rfloor$. Adding the $r$ rank increases proves the claimed bound for every finite prefix, and hence rules out an infinite strict extension sequence. If $r=0$, there were no strict lattice extensions. The Boolean and magnitude-bit estimates follow by substituting $H=1$ or $H\le2^b$. If $d=0$ the lattice contributes no strict extensions.

For leastness, let $I_{\Lambda^*}$ be any inductive relation of this form containing $v_0$. Starting from $\Lambda_0\subseteq\Lambda^*$, each selected edge starts in $I_{\Lambda^*}$; inductivity gives $a(w)\in\Lambda^*$. The lattice update preserves the inclusion. At termination the resulting relation is inductive, contains $v_0$, and lies in all such relations. With additional profiles, every productive round either strictly enlarges the lattice or adds a previously absent profile value (or both). The lattice-only bound applies to the subsequence of strict lattice updates, and the number of strict profile additions is at most $\sum_j(|D_j|-1)$. Their sum bounds the number of rounds. The leastness proof extends componentwise. ∎

**Exact characteristic controls.** These three completion domains should not be identified with one another. On four Boolean coordinates, the integer affine hyperplane $\sum x_i=1$ is reproduced by the same congruence over $\mathbb F_5$ or by the pair of congruences over $\mathbb F_2$ and $\mathbb F_3$. The latter is the congruence modulo six by the Chinese remainder theorem. The bound $0\le\sum x_i\le4$ proves exactness; the example does not require a multi-field representation.

A stronger example uses seven Boolean coordinates, partitioned into triples $a$ and quadruples $b$, and the 20-point set

$$X=\{a\in\{0,1\}^3:\sum a_i\equiv0\pmod2\}\times\{b\in\{0,1\}^4:\sum b_i\equiv0\pmod3\}.$$

It contains zero, and its integer lattice span has exactly this intersection with the Boolean cube. The three weight-two vectors in the first block generate the even-sum lattice (their determinant has absolute value two). The four weight-three vectors in the second block are the columns of $J_4-I_4$, where $J_q$ denotes the $q$-by-$q$ all-ones matrix. They generate the sum-divisible-by-three lattice: they lie in that index-three lattice and their determinant has absolute value three. The two coordinate blocks are independent. Over $\mathbb F_2$ only the first restriction survives, and over $\mathbb F_3$ only the second survives. Over any other prime field and over $\mathbb Q$ both blocks span their full coordinate spaces. The product of the two indicated field hulls, or the one integer lattice, therefore recovers $X$ on Boolean points. This is a distinction between the representation classes, not a time lower bound.

Even the product of all prime-field hulls on the same coordinates can lose information captured by an integer lattice. The six Boolean points consisting of zero and the five columns of $J_5-I_5$ generate exactly $\{z\in\mathbb Z^5:\sum z_i\equiv0\pmod4\}$: the determinant has absolute value four and every column sum equals four. Over $\mathbb F_2$ their span has dimension four (the even-sum space); over any odd prime field their span is full. The Boolean intersection of the integer lattice has six points, whereas that of the joint prime-field hulls has sixteen. This explicitly exhibits the prime-power information retained by integral observations. These are exact hull computations; no finite experimental outcome is used as a premise of the general termination theorems.

**Corollary 12.9e (Amortised completion with charged anti-join search).** Let $K$ be any of the three bounds just established, including the applicable finite-profile contribution. Suppose the observation maps, state addresses, transition predicate and representation updates are uniformly executable. Let $A_t$ denote the actual work of finding a violating edge or correctly certifying that no such edge exists, and $U_t$ the actual work of the ensuing update, if any. Then a complete execution with $T\le K$ productive rounds has work

$$T_{\mathrm{complete}}=T_{\mathrm{init}}+\sum_{t=0}^{T-1}(A_t+U_t)+A_T.$$

If all these costs are bounded by a fixed $Q(N)$ per round (including the final negative search), then $T_{\mathrm{complete}}\le T_{\mathrm{init}}+(K+1)Q(N)$. This is an instance of the amortised framework in §§12.4 and 12.14 with $u_t=K+1-t$, $\Psi_t=0$, counting the terminal check as a charged round. The affine and mixed potentials of Theorems 12.9b–12.9c also give direct remaining-progress measures, with one additional unit reserved for the final search. The integral bound is independent of the execution, even though its proof uses rank augmentation over a completed prefix; the executable counter $K+1-t$ needs only the supplied dimension and coordinate bound, not that augmentation. If the bound contains a logarithm, one may use the integer upper bound $d+d(\lceil\log_2 H\rceil+\lceil\log_2(d+1)\rceil)$ for the clock.

*Proof.* The cost identity charges every successful search, every update and the final emptiness test. The step-count theorems imply the bound on $T$. For the counter just given, $u_t-u_{t+1}=1$ for each charged round, and $u$ remains nonnegative. Substitution in the telescoping inequality gives the displayed bound. ∎

**Executable selection and the scope of the result.** For compactly encoded transitions and observations with polynomial-length state addresses, a violating edge is a polynomially verifiable certificate provided validity of state addresses, the transition predicate, all observation evaluations and membership tests are uniformly polynomial in the original input and maintained data lengths. This includes fixed finite fields with explicit polynomial-dimensional observation maps, using elimination; integral-lattice membership and updates can use the polynomial-bit Hermite normal form algorithms of Kannan and Bachem [KB79] on the list of bounded integer generators; finite-profile membership is tested on its explicitly maintained list. For varying fields or more general fields, an effective encoding and polynomial-bit arithmetic are additional hypotheses; a field-operation bound alone does not establish a bit bound. For these polynomial-data regimes, finding an edge or certifying the absence of one can be performed by an NP decision oracle and self-reduction of its existential certificate predicate. This is polynomial under the hypothesis $P=NP$. The unconditional conclusion is the extension count and leastness, not a general polynomial anti-join solver. On instances with an independently established polynomial-time anti-join implementation, Corollary 12.9e instead supplies a polynomial completion bound without any class-collapse assumption.

The inductive completion theorems apply to transition relations associated with a reconstruction procedure only after those relations and their membership predicates have been specified. An inductive overapproximation is not an exact attainable relation in general. It may be used for sound exclusion, or for exact reconstruction when an independently justified exactness and lifting property is present. In particular, for a verified reconstruction schedule governed by Theorem 12.9, the three step bounds supply concrete candidate progress budgets; the charged search, recognition, terminal evaluation and witness lift still have to be those of that schedule. Combining an unconditional bound on the number of steps with a polynomial selection cost obtained only under $P=NP$ would not prove $P=NP$. The distinction is precisely the one between structural stabilisation and actual computational necessity developed throughout this paper.

**Corollary 12.9f (Executable affine-transition self-completion).** Let $K$ be a fixed finite field and $\Omega=K^d$. Let the initial state $v_0$ be given, and suppose the transition relation is the union of an explicitly listed finite family of affine relations

$$\mathcal E_j=\{(x,y)\in K^d\times K^d:A_jx+B_jy=c_j\},\qquad j=1,\ldots,h.$$

A relation may be empty; domain guards and nondeterministic successors are allowed when encoded by these affine equations. Maintain an affine hull $I=v_0+W$ by the identity observation of Theorem 12.9b. Then a violating edge can be found, or its absence certified, in deterministic polynomial time by linear elimination. The complete procedure computes the least inductive affine superset of $v_0$ in at most $d$ productive extensions and one final check. With $s=\max_j$ (number of rows of $A_j$), a conservative bound is $O((h+1)(d+1)(s+d+1)^3)$ field operations, with polynomial storage; the input and output encodings are charged separately. Over a fixed finite field this gives polynomial bit work. The result also applies to an explicitly given affine state space after parametrising that space.

*Proof.* Write the current hull as $x=v_0+Gz$, where the independent columns of $G$ form a basis for $W$. For each $j$ solve

$$A_jGz+B_jy=c_j-A_jv_0.$$

If inconsistent, the relation has no edge from the current hull. Otherwise Gaussian elimination supplies a particular pair $(z_*,y_*)$ and a basis $(z_i,y_i)$ for the homogeneous solutions. The projected successor set is exactly $y_*+\operatorname{span}\{y_i\}$. Test whether $y_*-v_0$ and all $y_i$ belong to $W$. These tests are equivalent to inclusion of the entire successor set in $I$. If $y_*\notin I$, the particular pair supplies a violating edge. Otherwise, if some $y_i\notin W$, the pair $(v_0+G(z_*+z_i),y_*+y_i)$ is a violating edge. No enumeration of the points of the current hull or of its successor set is required.

Adjoin the endpoint difference to $W$ and restart the scan. Each productive update increases the dimension by one. Thus there are at most $d$ successful scans and one final scan, and the leastness argument of Theorem 12.9b applies. Each relation requires one affine solve on at most $2d$ unknowns and $s$ rows, and at most $2d+1$ basis membership tests. Dense elimination, the output of the kernel basis and the membership tests cost $O((s+d+1)^3)$ field operations per relation per scan. This proves the claimed total and polynomial storage bound. An empty transition family is handled directly. ∎

In particular, for a family of affine transition maps on a finite vector space and a linear observation map satisfying the kernel-invariance condition of Theorem 7.9 for every linear part, the induced transitions on the image of the observation are affine. Corollary 12.9f can be executed there, without expanding the original state space. Its fixed point contains all reachable observations. For total affine maps on a full affine state space it is exactly the affine hull of the reachable observations: that hull contains the starting observation and is preserved by each affine map, and every inductive affine hull must contain it. For arbitrary guarded affine relations the least inductive affine hull may instead be a strict overapproximation of actual reachability. This is a concrete unconditional implementation of the selection mechanism on an explicit transition class, not a polynomial solver for arbitrary nonlinear Positive Exact-One residuals. The closure cost does not imply a witness lift unless the relevant exactness and lifting hypotheses have been established. It is related to classical affine invariant analysis [Kar76, CH78] and is proved here directly in the finite-relation setting.

### 12.15. Census reconstruction and conditional downward complexity transfer

In addition to the forward padding implication of Proposition 12.8, use modern notation

$$E=\bigcup_{c\ge1}\mathrm{DTIME}(2^{cn}),\qquad NE=\bigcup_{c\ge1}\mathrm{NTIME}(2^{cn}),$$
$$EXP=\bigcup_{k\ge1}\mathrm{DTIME}(2^{n^k}),\qquad NEXP=\bigcup_{k\ge1}\mathrm{NTIME}(2^{n^k}),$$
$$QP=\bigcup_{c\ge1}\mathrm{DTIME}(2^{O((\log(n+2))^c)}).$$

A language is sparse when the number of its strings of length $n$ is bounded by a fixed polynomial in $n$. The corresponding cumulative definition is equivalent up to a polynomial factor.

**Theorem 12.10 (Sparse-language characterisations).**

$$E=NE\quad\Longleftrightarrow\quad NP\cap SPARSE\subseteq P,$$
$$EXP=NEXP\quad\Longleftrightarrow\quad NP\cap SPARSE\subseteq QP.$$

*Proof, census direction.* Let $S\in NP\cap SPARSE$ with at most $p(m)$ members of length $m$. Define the auxiliary languages of encoded queries

$$C=\{\langle m,i\rangle:|S\cap\{0,1\}^m|\ge i\},$$
$$B=\{\langle m,c,i,j,b\rangle:\exists x_1<\cdots<x_c\in S\cap\{0,1\}^m,\ (x_i)_j=b\}.$$

All numerical fields are binary. Use a standard self-delimiting tuple encoding of length $O(\log(m+2))$ for the bounded fields, and reject out-of-range indices or malformed queries. Nondeterministically guess the indicated list and NP certificates; checking distinctness, ordering, length and membership takes polynomial work in $m$. Since the binary representation of $m$ is included, this is exponential linear time in the query length. Thus $C,B\in NE$.

Given a string $x$ of length $m$, determine the exact census $c$ by at most $p(m)+1$ queries to $C$. Every sorted list of $c$ valid strings then contains precisely the entire length-$m$ slice. Recover its bits by at most $mp(m)$ queries to $B$ and test membership of $x$ in the recovered slice. Under $E=NE$, each query costs $2^{O(\log(m+2))}$, so the total is polynomial. Under $EXP=NEXP$, each costs $2^{(\log(m+2))^{O(1)}}$, and the polynomial number of calls preserves quasipolynomial work. ∎

*Proof, padding direction.* For a language in $NE$ use padding $x\mapsto x10^{2^{|x|}}$; for a language in $NEXP$ accepted in time $2^{O(n^k)}$, use $x\mapsto x10^{2^{|x|^k}}$ for a fixed sufficiently large integer $k\ge1$. On a word of padded length $M$, verify the format and simulate the nondeterministic original computation in polynomial time in $M$. The delimiter is the last one, so the original word and padding are uniquely determined. Malformed strings can be rejected by counting and comparing lengths without constructing a longer word. The padded image is sparse: its length is strictly increasing with $|x|$, and at most $2^{|x|}\le M$ words occur at a given padded length. The sparse-language premise therefore gives respectively a P or QP decider for the padded language. Constructing the padding and simulating that decider in the original length takes respectively $2^{O(n)}$ or $2^{n^{O(1)}}$ time. The reverse deterministic-to-nondeterministic inclusions are immediate. ∎

The first equivalence is the theorem of Hartmanis, Immerman and Sewelson [HIS85] (1985), whose original EXPTIME/NEXPTIME notation denotes modern $E/NE$. The second follows by the stated adaptation. No claim of bibliographic priority is made for this adaptation.

**Theorem 12.11 (Conditional sparse-oracle transfer).** Suppose there is one fixed sparse language $S\in NP$ and a deterministic polynomial-time oracle reduction $SAT\le_T^p S$. Then

$$E=NE\Longrightarrow P=NP,$$
$$EXP=NEXP\Longrightarrow NP\subseteq QP.$$

*Proof.* By Theorem 12.10, the oracle belongs respectively to P or QP. Replace every oracle call by its fixed deterministic decider. Query lengths and the number of queries are polynomial in the original input size. Their composition has polynomial or quasipolynomial work, respectively. SAT's NP-completeness yields the indicated class inclusion. On satisfiable formulas, the standard prefix-extension self-reduction obtains a witness within the corresponding time class. ∎

The second implication gives quasipolynomial time, not polynomial time. Both implications require the fixed sparse oracle hypothesis and the relevant class collapse. The census proof is not an unconditional algorithm for dense SAT languages.

### 12.16. Equivalent formulations of the positive resolution and independence of proof architecture

The results above establish several logically equivalent formulations of the P versus NP problem, as well as unconditional theorems connecting them. These formulations must be distinguished from the stronger requirements of any one proposed implementation. The official mathematical question [Cook] is an equality of complexity classes; a proof of that equality need not furnish a particular algorithm, an optimal polynomial exponent, or a particular sequence of constructive operations. A valid nonconstructive existence argument for a deterministic polynomial-time decider would also suffice.

For the following statements, let $L_E$ be the full Positive Exact-One language of Proposition 2.1, with explicit input length $N$, and let $V_E(F,w)$ be its standard polynomial-time witness verifier. Use witnesses of the polynomially bounded length appropriate to the input encoding, and reject malformed encodings. Polynomial bounds and machine descriptions in this section are uniform: their constants do not depend on the input instance.

**Theorem 12.12 (Equivalent constructive and decision formulations).** The following statements are equivalent:

1. $P=NP$.
2. $L_E\in P$.
3. There exist a fixed deterministic machine $A$ and fixed constants $C,k$ such that, for every satisfiable $F$, $A(F)$ returns a witness accepted by $V_E$ within $C(N+1)^k$ steps. No termination or rejection bound is required of the unclocked machine on unsatisfiable inputs.
4. For every polynomial-time verifier relation $R(x,w)$ with polynomially bounded witness length, there exists a fixed deterministic polynomial-time procedure that returns one accepted witness when one exists and reports failure otherwise.
5. The logarithmic-description premise of Theorem 12.7 holds for $V_E$: for some fixed constants $a,c,C,k$, every satisfiable input admits a deterministic machine description of length at most $a\lceil\log_2(N+1)\rceil+c$ that returns an accepted witness within $C(N+1)^k$ steps on that input.
6. There exists a fixed finite portfolio of deterministic witness procedures with fixed polynomial clocks, such that for every satisfiable $F$ at least one of the procedures returns a witness accepted by $V_E$ within its clock. The portfolio is not required to consist of any particular historical list of operators.
7. There exists an executable certified reconstruction schedule as in Theorem 12.9, with all the stated uniform polynomial bounds on its initial counter, potential and multiplier, and with polynomial initialisation and verification. The schedule and its terminal class may be chosen freely; a mandatory nonempty reduction chain is not imposed.

*Proof.* The equivalence (1) $\Leftrightarrow$ (2) is Proposition 2.1 and NP-completeness [Sch78]. To prove (2) $\Rightarrow$ (4), consider the language of triples consisting of an input, a proposed witness length and a prefix extendible to an accepted witness of that length. This language is in NP: guess the remaining polynomially many bits and apply the verifier. By (2) and NP-completeness, it has a fixed polynomial-time decider. Test the polynomially many permitted witness lengths to find an extendible empty prefix, if there is one. Extend that prefix by testing its zero extension, taking one instead if zero is not extendible. At every step at least one extension exists by the maintained invariant. After a polynomial number of tests, verify the completed witness. This includes the case of length zero. It gives (4), which directly implies (3) by choosing $R=V_E$.

For (3) $\Rightarrow$ (2), simulate $A$ with its fixed polynomial clock and verify any purported witness. Accept exactly when a witness passes verification within the allotted work, otherwise reject. Every satisfiable input is accepted; no unsatisfiable input has an accepted witness. The simulation, clock and verification have polynomial overhead. Thus no independent fast refutation procedure for unsuccessful branches is needed.

Statement (3) implies (5), since a fixed successful machine has constant description length. The implication (5) $\Rightarrow$ (2) follows by exhaustive enumeration of the polynomially many short descriptions, with the polynomial execution clock and verification of Theorem 12.7. In particular, the descriptions need not be recognised or constructed separately for each input.

Statement (3) implies (6) by taking a singleton portfolio. For (6) $\Rightarrow$ (2), run every member with its clock and verify its outputs. The sum of a fixed finite number of polynomial clocks and verification costs is polynomial, and the coverage assumption guarantees success on every satisfiable input. This is Corollary 12.9a.

Finally, (7) $\Rightarrow$ (2) is Theorem 12.9. For (3) $\Rightarrow$ (7), choose all instances as the terminal class and use the clocked procedure from (3) as the terminal solver, with the identity lift. There is no nonterminal reduction. Choose an integer polynomial budget $p(N)$ bounding the complete terminal work, including clock management and any verification charged to the schedule. In unit-work accounting, for a run of length $t\le p(N)$ let $u_i=p(N)-i$, $\Psi_i=0$ and $Q(N)=1$ for $0\le i\le t$. Then $u_i\ge0$, and each elementary step satisfies $1+\Psi_{i+1}-\Psi_i=Q(N)(u_i-u_{i+1})$. The initial budget is independently bounded by the polynomial clock from (3); it is not defined as the unknown remaining execution time. All hypotheses of Theorem 12.9 hold. This gives (7) and completes the equivalences. ∎

The theorem is an unconditional equivalence theorem, not an assertion that any of its seven equivalent statements has been established individually. Its reverse implications allow arbitrary valid constructions, not necessarily the particular operator family studied above. For example, existence of a polynomial witness procedure implies existence of some covering portfolio, but not coverage by the present fixed portfolio. Likewise, it implies existence of some amortised certificate, but not the existence of a particular rank-decreasing restriction at every blocked residual. These distinctions preserve the force of the proved equivalences without introducing an additional condition on every possible proof.

**Corollary 12.12a (Equivalent language-level formulations and sufficient transfers).** Write

$$H_{\mathrm{sp}}^T:\quad \exists S\in NP\cap SPARSE\quad SAT\le_T^p S,$$
$$H_{\mathrm{sp}}^m:\quad \exists S\in NP\cap SPARSE\quad SAT\le_m^p S.$$

Here $S$ denotes one fixed language, not an input-dependent representation. Then

$$P=NP\quad\Longleftrightarrow\quad H_{\mathrm{sp}}^m\quad\Longleftrightarrow\quad (E=NE\ \land\ H_{\mathrm{sp}}^T).$$

Moreover,

$$(E=NE\Rightarrow P=NP)\quad\Longleftrightarrow\quad(E=NE\Rightarrow H_{\mathrm{sp}}^T).$$

The separately proved unconditional equivalences are

$$E=NE\quad\Longleftrightarrow\quad NP\cap SPARSE\subseteq P,$$
$$EXP=NEXP\quad\Longleftrightarrow\quad NP\cap SPARSE\subseteq QP.$$

*Proof.* If $P=NP$, then $SAT$ has a polynomial-time decider. A many-one reduction to the singleton language $S=\{1\}$ can decide the input and output $1$ on acceptance and $0$ on rejection. Hence $H_{\mathrm{sp}}^m$ holds. The reverse implication is Mahaney's theorem [Mah82], since the target is sparse and NP-hard under polynomial many-one reductions. A many-one reduction is also a Turing reduction. Under $P=NP$, the standard padding argument gives $E=NE$, so the conjunction on the right holds. Conversely, $E=NE$ together with $H_{\mathrm{sp}}^T$ gives $P=NP$ by Theorem 12.11. The equivalence between the two implications follows from $P=NP\Rightarrow H_{\mathrm{sp}}^T$ and Theorem 12.11. The final two equivalences are Theorem 12.10. ∎

The conjunction in Corollary 12.12a is essential. The present derivations do not establish $H_{\mathrm{sp}}^T$ unconditionally, do not establish $E=NE$ unconditionally, and do not replace $E=NE$ with the weaker available conclusion $EXP=NEXP\Rightarrow NP\cap SPARSE\subseteq QP$. In particular, the conditional modern exponential-class transfer in Theorem 12.11 gives $NP\subseteq QP$, not $NP\subseteq P$. None of these statements imposes a sparse-oracle construction on a direct proof of the class equality.

**Proposition 12.13 (Architecture-specific conditions and the status of the established mathematics).** Any independently proved implication $\mathcal H\Rightarrow P=NP$ gives a sufficient proof route. If $\mathcal H$ is a condition on a specified reconstruction architecture, the implication alone does not establish $P=NP\Rightarrow\mathcal H$. Even if both implications are proved, the equivalence alone establishes neither side unconditionally.

*Proof.* These are elementary implications of propositional logic. An implication $\mathcal H\Rightarrow P=NP$ is compatible with $P=NP$ holding while $\mathcal H$ fails. A biconditional allows the two statements to have either common truth value. To obtain an unconditional positive resolution through that biconditional requires an independent proof of either side. ∎

The concrete consequence for this paper is that the exact projections and lifts, quotient dynamics, nonlinear contractions, syndrome compensation, packing and bounded-rank theorems, recursive interfaces, structural counterexamples, stabilisation laws and cost identities retain their mathematical conclusions independently of a resolution of the full complexity-class question. Their validity does not depend on the success of one particular rank-progress strategy. A counterexample to an individual operator, an insufficient bound for one representation, or a failure to derive a universal conclusion by the current route is not a proof that the collection of established results cannot imply the target by a different argument. Equally, a list of correct theorems and unconditional equivalences is not in itself a derivation of the class equality. What matters is a valid mathematical implication from established premises to any one of the equivalent statements of Theorem 12.12 or Corollary 12.12a. The remaining scope of the present derivation is stated without asserting that such an implication is impossible or imposing an additional architecture-specific requirement.

### 12.16a. Composition with rank elimination, signatures and selection

The mechanisms of §5.9 enter the integrated algorithm of Theorem 12.1 and the schedule of Theorem 12.9 as sound, exact components. They also add two equivalent formulations to Theorem 12.12.

**Theorem 12.13a (Composition).** Let the integrated procedure of Theorem 12.1 be extended as follows:
- every conditionally linear block is eliminated by its rank circuit (Theorem 5.9b), and its witness is restored by $X^\ast$;
- the branching of the reconstruction is guided by a sound partial selector (Theorem 5.9m);
- the frontier is merged by a sound signature (Theorem 5.9i).

Then the following hold.
1. The procedure is still a total exact decision and witness procedure, and every refutation carries a composed certificate (Theorems 5.8n, 5.8o and 5.9n).
2. The parameter-sensitive bound of Theorem 12.1 holds with three changes:
   - the depth $n$ is replaced by $n-|X|$;
   - the additive cost $O\bigl(\sum_tp_t(k_t+p_t)\min(p_t,k_t)\bigr)$ of the rank circuits is added;
   - the branching factor is replaced by the frontier bound $\min(2^a,\#\text{signatures})$ of Theorem 5.9n(3).
3. In the packing selection of §12.9, rules R1–R4 form a finite portfolio of sound operators in the sense stated there: a successful rule never has to be undone. Abstention costs one branching and never correctness.

*Proof.* (1) Every added step is equisatisfiable or discards only non-solutions; this is Theorem 5.9b(1), Theorem 5.9i and Theorem 5.9m. (2) The step count is unchanged except for the eliminated levels, the circuits of Theorem 5.9c and the frontier width. (3) is Theorem 5.9m together with the portfolio argument of §12.9. $\square$

**Corollary 12.13b (Two further equivalent formulations).** Each of the following is equivalent to the statements of Theorem 12.12:
8. there is a sound polynomial-time signature whose left-set disjunction signatures take polynomially many distinct values on members at each level (Theorem 5.9k);
9. there is a total polynomial-time selector for positive Exact-One (Theorem 5.9l).

*Proof.* Theorems 5.9k and 5.9l, together with (1) $\Leftrightarrow$ (2) of Theorem 12.12. $\square$

Statement 8 is the signature form of $H^m_{\rm sp}$ in Corollary 12.12a. The left-set proof of Theorem 5.9j applies Mahaney's argument to the image of $K$ instead of to a sparse oracle. As with the other formulations, the corollary is an equivalence; it does not establish any of the statements.

**Corollary 12.13c (The augmentation form).** The integrated procedure UNIVERSAL-AUGMENT of §5.10 is a certified reconstruction schedule in the sense of Theorem 12.9, with three ingredients:
- the potential is $\Phi(M)\le m$;
- every successful round is one augmentation;
- the multiplier of a round is the number of states it visits.

By Theorem 5.10i its total work is $O\bigl(((m+1)(n+1)+D(F))\cdot\mathrm{poly}(n,m)\bigr)$, where $D(F)$ is the dead-end count of the chosen sound closure. A further statement is therefore equivalent to those of Theorem 12.12:

10. there is a sound closure, computable in polynomial time, for which UNIVERSAL-AUGMENT has a polynomially bounded dead-end count on all inputs (Corollary 5.10j).

Every closure of §§5.5–5.9, §10 and T363 can be inserted without loss of correctness. Each one only lowers $D(F)$. The input-independent bound actually established for the procedure is $O^\ast(2^{n/2})$, and $O^\ast(1.0984^n)$ by dovetailing with [Wah07] (EXTERN, Theorem 5.10h).

### 12.17. The final existence analysis

This subsection composes the established results and determines exactly what they imply about the membership $L_E\in P$ of the Positive Exact-One language. It derives nothing new beyond the composition. It separates the following kinds of statement:
- upper bounds for a specific strategy;
- necessary work;
- unconditional theorems;
- implications whose premise is open.

**Definition 12.17a (two kinds of bound).** Let $\mathcal A$ be an algorithm for $L_E$ and let $t_{\mathcal A}(N)$ be its worst-case running time on inputs of size $N$.
- A statement $t_{\mathcal A}(N)=O(f(N))$ means: there are $c,N_0$ such that $t_{\mathcal A}(N)\le c f(N)$ for all $N\ge N_0$. It is an *upper bound for $\mathcal A$*.
- A statement about *necessary work* is a lower bound for all algorithms in a stated model $\mathcal C$. It has the form $\inf_{\mathcal A\in\mathcal C}t_{\mathcal A}(N)=\Omega(g(N))$, i.e. there are $c>0$ and $N_0$ with $\inf_{\mathcal A\in\mathcal C}t_{\mathcal A}(N)\ge c\,g(N)$ for all $N\ge N_0$.

**Proposition 12.17b (status of the bounds in this paper).**
1. *Upper bounds for named strategies.* Every exponential bound in §§5.5–5.11 and §12.1–12.3 is an upper bound for one named strategy. This includes $O^\ast(2^{n/2})$ (Thm 5.10h), $O(2^{n+1}mn^2)$ (Prop. 5.11b), the width, rank and interface bounds, and the bounds $2^{\min(d_P,d_D)}$ of T271. None of them is a lower bound for $L_E$.
2. *Lower bounds in restricted models.* Every lower bound in this paper holds for a restricted model:
   - interface signatures of branch decompositions (Thm 4.1);
   - treewidth, rank and DNNF size (Thm 11.11, Cor. 11.12);
   - the elimination class of T141 §3;
   - the syntactic substitution model of T283 (`not_polyShared`);
   - the degree of a single certificate.
   
   Theorem 11.11 and Corollary 11.12 show in this paper that such lower bounds coexist with linear-time witness construction on the same family. None of them is a lower bound on the deterministic time complexity of $L_E$.
3. *No inference from the absence of lower bounds.* The absence of a lower bound for $L_E$ is not an upper bound for $L_E$. Neither (1) nor (2) proves $L_E\notin P$, and neither proves $L_E\in P$.

*Proof.* (1) and (2) follow from the statements of the cited theorems, which quantify over a fixed algorithm or over a fixed restricted model. (3) is the definition of $O$ and $\Omega$. $\square$

**Proposition 12.17c (requirements that membership in $P$ does not impose).** By Theorem 12.12 (3), (5) and (6), Theorem 12.7 and the remarks of §12.7, $L_E\in P$ follows from the existence of *any* fixed deterministic machine with a fixed polynomial clock that returns a verified witness on every satisfiable input. More generally it follows from a description of logarithmic length per input. In particular, membership in $P$ requires none of the following:
- evaluation of a complete state space or of the universal hypergraph;
- refutation of discarded branches;
- polynomial cost for UNSAT branches separately;
- bounded structural width;
- efficiency of any particular operator of §§5–11;
- polynomial running time of Algorithm 5.10f or of Theorem 12.1.

*Proof.* The cited theorems prove these implications: run the machine under its clock, verify, and reject on timeout. $\square$

**Theorem 12.17d (composition of all recovered routes).** Each recovered route $\rho$ that has been proved to yield a polynomial decision procedure has the form
$$H_\rho\ \Longrightarrow\ L_E\in P,$$
with an explicit premise $H_\rho$. The premises, with their strength, are:

| Route $\rho$ | Premise $H_\rho$ | Strength of $H_\rho$ |
|---|---|---|
| amortised reconstruction (Thm 12.4, 12.9; V17 Thm 11.5) | uniform polynomial counter, potential and multiplier | $\Leftrightarrow P=NP$ (Thm 12.12(7)) |
| integrated algorithm (Thm 12.1, 12.13a) | polynomial residual parameters | $\Leftrightarrow P=NP$ |
| universal augmentation (§5.10) | polynomial dead-end count $D(F)$ for some polynomial sound closure | $\Leftrightarrow P=NP$ (Cor. 5.10j) |
| signatures / Mahaney (§5.9B, §12.15) | sound signature with polynomial positive image; or a sparse NP-complete set; or $E=NE\wedge H^T_{\rm sp}$ | $\Leftrightarrow P=NP$ (Thm 5.9k, Cor. 12.12a) |
| selection / Selman (§5.9C) | a total polynomial-time selector | $\Leftrightarrow P=NP$ (Thm 5.9l) |
| logarithmic descriptions (Thm 12.7) | short per-input fast witness machines | $\Leftrightarrow P=NP$ (Thm 12.12(5)) |
| self-completion (T227–T234, §12.14a) | each completion step in polynomial time | the steps are NP searches; conditional on $P=NP$ |
| constructive decomposition (T271) | $\min(d_P,d_D)=O(\log N)$ for all inputs | implies $P=NP$; not established, open for $\omega(\log N)$ |
| T363 contraction | assumption (A), or bounded $k$ in H-21 | (A) refuted (T363 §23.16); bounded $k$ covers only a restricted class |
| T349 coupled reconstruction | polynomially many needed (component, boundary-state) pairs | implies $P=NP$; not established |
| counting transfer (§5.11; T208/T209, T7, V17 Prop 9.35, T270) | uniform polynomial evaluation of $\#\mathrm{SAT}$, the permanent, cubic bipartite $\#PM$ or $\chi_M(3)$ | implies $FP=\#P$, which is stronger than $P=NP$ |
| resource transfer S0037/E2 | the stated "iff" | refuted except at $\beta=1$; no transfer to $L_E$ established |
| padding (Prop 12.8) | — | transfers only upward ($P=NP\Rightarrow$ EXP $=$ NEXP) |

No unconditional theorem of this paper or of the recovered record establishes any $H_\rho$. The unconditional theorems are of four kinds, and none of them states or implies a premise of the table:
- exact semantics, soundness, completeness and witness reconstruction;
- upper bounds for named strategies (Prop. 12.17b(1));
- polynomial algorithms on restricted classes: matching, planar read-twice, bounded width, the extremal rank class, and hull-exact single commitments;
- lower bounds in restricted models (Prop. 12.17b(2)).

Therefore the composition of all recovered results implies exactly the conjunction of the implications $H_\rho\Rightarrow L_E\in P$, together with the stated equivalences. **It does not imply $L_E\in P$.**

*Proof.* The table lists, for every route, the theorem that proves its implication or equivalence, and the record that its premise is open, refuted or stronger. Composing implications whose premises are all unproved yields no unconditional conclusion. Moreover, none of the unconditional theorems quantifies over all deterministic polynomial-time machines in a way that could give $\exists$ a fixed polynomial decider. They are either statements about a fixed procedure without a polynomial bound for all inputs, or polynomial statements restricted to a subclass. $\square$

**Remark 12.17e (on constructing the missing implication).** By Theorem 12.17d, the missing step is not a lemma connecting two established results. It is the proof of one premise $H_\rho$. By the equivalences in the table, each such proof is a proof of $P=NP$, or of $FP=\#P$ for the counting route. In the composition, no premise is closer to the established theorems than another: each is equivalent to the full statement, or stronger. Proposition 12.17b in the other direction records that no established statement excludes such a proof. The upper bounds are not necessary work, and the lower bounds hold only in restricted models.

**Final status.**
- Positive Exact-One has a total exact deterministic decision and witness procedure with input-independent bound $O^\ast(2^{n/2})$, by Theorem 5.10h.
- Dovetailing gives $O^\ast(1.0984^n)$ [Wah07, EXTERN].
- Membership $L_E\in P$ is equivalent to each premise of Theorem 12.17d marked "$\Leftrightarrow P=NP$". None of these premises is established, and the composition of the existing theorems does not imply it.

### 12.18. The established polynomial domain of the evolutionary hypergraph framework

This subsection runs in the opposite direction to §12.17. It starts from the classes already proved polynomial, places them in the common hypergraph representation, and determines which instances their composition decides. Every base result below is recovered; the closure theorem and its cost law are new. All bounds are upper bounds in the sense of Definition 12.17a. Here $N$ is the input length, and $n$, $m$ are the numbers of variables and clauses after normalisation (Proposition 3.0).

#### 12.18A. Base classes

Each class below is recognisable from the explicit instance in polynomial time, or is explicitly supplied in the stated form. Each has a deterministic decision and witness procedure.

| | Class (hypothesis) | Source | Decision + witness | Counting |
|---|---|---|---|---|
| $\mathcal B_1$ | every variable occurs at most twice | Prop 3.4 (perfect matching) | polynomial: one maximum matching in the graph of Prop 3.4 (general graph with $O(n+m)$ vertices and $O((n+m)^2)$ edges) | planar case by FKT (T41, Thm D4, from [Kas67]); general case $\#P$-complete [DL92]; mod 2 by one determinant (T41) |
| $\mathcal B_2$ | extremal rank $n=2r$ after occupancy compression | Thm 3.3, Cor 3.3a, 3.3b | $O(n)$ | $O(n)$ by the cycle–triangle product |
| $\mathcal B_3$ | maximal satisfiable systems of $\mathcal T_n$ | Thm 4.10, Cor 4.10a | $O(n+m)$ indexed | unique witness |
| $\mathcal B_4$ | explicit affine local states with affine connectors | Thm 4.13, Cor 4.13a | one linear system, $O(qD\min(q,D))$ | $|K|^{D-\operatorname{rank}C}$ |
| $\mathcal B_5$ | quadratic systems whose polar forms have rank at most $2$ | Prop 9.10 | at most 8 affine solves | — |
| $\mathcal B_6$ | quadratic systems of polar rank at most $2\kappa$ with $a=\operatorname{codim}W=O(\log N)$ | Cor 9.11a | $O(T_W+2^a(m+d+1)^4)$ | same bound |
| $\mathcal B_7$ | syndrome dimension $k=O(\log N)$ | Thm 10.1c | $O(2^k m)$ table steps | same bound (with multiplicities) |
| $\mathcal B_8$ | matching families with affine commitments whose components are all certified ($\dim H_C\le1$, or a disjoint alternating-cycle basis) | Cor 11.5, Thm 11.5d, 11.5e | $O(|V|+|E|)$ per commitment, after one matching | — |
| $\mathcal B_9$ | ternary fixed-parity edge constraints (each variable at two vertices, each vertex relation of constant parity) | Thm 11.6, Cor 11.7, 11.8 | $O(v+e)$ reduction to matching | — |
| $\mathcal B_{10}$ | modules with an exact 2-CNF boundary projection and a lift | Thm 11.13, Cor 11.14 | $O\bigl(M+q+\sum_i((s_i+1)(a_i+b_i)+s_i^2)\bigr)$ | — |
| $\mathcal B_{11}$ | Rado deficiency $\delta=0$, or exchange distance $\chi_K=O(1)$ | Thm 10.6b, Cor 10.6j | $O(L_0^4)$, respectively $O(L_0^4+(\rho_K+1)^{\chi_K}L_0^3)$ | — |
| $\mathcal B_{12}$ | an explicitly constructed division-free arithmetic DAG of size $s$ computing the restriction counts | Thm 12.6 | $O(T_C+L_C+(n+1)^3(s+n+1)+T_{\rm out})$ | modulo $2^k$ |
| $\mathcal B_{13}$ | an explicitly supplied tensor-factor representation | Prop 4.6; V28 Prop 4.4; T96 | $O(t)$ for $t$ factors; multiplicity DP $O(ntK)$ | same bound |
| $\mathcal B_{14}$ | a supplied decomposition tree of interface width $w=O(\log N)$ | Prop 7.2, Thm 7.4, 7.5 | $2^{O(w)}\mathrm{poly}(N)$ | same bound |

The following results are **exact operators**, not classes. Each is sound, has a polynomial-time lift, and does not increase the potential $\Psi=n+m+\dim$:
- normalisation and the occupancy quotient (Prop 3.0, Lemma 3.1);
- unit propagation and isolated linear elimination (§5.5);
- the observation-preserving quotient (Thm 7.9–7.11; T76);
- Rado core extraction (Thm 10.6b);
- the absorption and merge schedule (Cor 10.1b, 10.11; Thm 10.2, 10.5);
- syndrome recombination (Thm 5.5f);
- the polar–PHASE–XOR closure (T363 §16.1) and commitment at hull-exact states (T363 §16.3);
- rank elimination of conditionally linear blocks (Thm 5.9b);
- pinning of one coordinate.

Affine self-completion (Thm 12.9b–d; T227–T234) is *not* listed. Its steps are NP searches, so it has no polynomial bound for a single step.

#### 12.18B. Composition and closure

**Definition 12.18a (the domain $\mathcal D$ and its derivations).** A *derivation* of an instance $F$ is a finite rooted tree $\Delta$ whose nodes are labelled by instances, built by the following rules:
1. *(base)* a leaf $F\in\mathcal B_i$;
2. *(reduction)* a node $F$ with one child $R(F)$, where $R$ is one of the exact operators above and $\Psi(R(F))<\Psi(F)$;
3. *(components)* a node $F=F_1\sqcup F_2$, a conjunction on disjoint variable sets, with children $F_1,F_2$;
4. *(gluing)* a node $F=F_1\wedge F_2$ whose shared variable set is $S$, with children $F_1|_\sigma$ and $F_2|_\sigma$ for all $\sigma\in\{0,1\}^S$;
5. *(2-CNF gluing)* a node composed of modules of $\mathcal B_{10}$ with arbitrarily overlapping boundaries (Cor 11.14).

For a root-to-leaf path $\pi$, let $s(\pi)$ be the sum of $|S|$ over the gluing nodes on $\pi$, and put $s^\ast(\Delta)=\max_\pi s(\pi)$. Let $\mathcal D$ be the set of instances that have a derivation with $|\Delta_0|\le\mathrm{poly}(N)$ and $s^\ast(\Delta)=O(\log N)$. Here $\Delta_0$ is the tree before the gluing nodes are expanded.

**Theorem 12.18b (closure and cost law).**
1. *Correctness.* Every derivation yields an exact decision. If $F$ is satisfiable, it also yields a witness, obtained by composing the lifts along the tree.
2. *Cost.* Evaluating a derivation costs
$$O\Bigl(|\Delta_0|\cdot 2^{s^\ast(\Delta)}\cdot\bigl(c_{\mathcal B}(N)+c_R(N)\bigr)\Bigr),$$
where $c_{\mathcal B}$ and $c_R$ are the largest base and operator costs from §12.18A. For $F\in\mathcal D$ this is $\mathrm{poly}(N)$.
3. *Closure.* $\mathcal D$ is closed under:
   - the exact operators;
   - disjoint conjunction;
   - gluing along $O(\log N)$ shared variables in total along every path;
   - cyclic 2-CNF module composition with *unbounded* shared boundaries;
   - polynomially long chains of these steps.
4. *Search.* If every leaf class of a derivation is closed under pinning, then search reduces to decision by $n$ pinnings. All the classes $\mathcal B_1$, $\mathcal B_4$–$\mathcal B_{10}$ and $\mathcal B_{14}$ are closed under pinning. In any case each base procedure above already returns a witness.

*Proof.*
- (1) Each rule is an equivalence that comes with a lift:
  - base classes by their theorems;
  - reductions by the cited exactness theorems;
  - components by the product of solution sets (Lemma 11.5a in the matching case, and in general);
  - gluing by $\mathrm{Sol}(F_1\wedge F_2)=\bigcup_\sigma \mathrm{Sol}(F_1|_\sigma)\times\mathrm{Sol}(F_2|_\sigma)$;
  - 2-CNF gluing by Cor 11.14.
- (2) Expanding the gluing nodes multiplies the number of nodes below a gluing node by at most $2^{|S|}$. Along any path these factors multiply to at most $2^{s^\ast}$. Each node costs at most one base or operator call. Reduction chains are strictly $\Psi$-decreasing, so each has length at most $\Psi(F)=O(N)$.
- (3) Concatenate derivations; the two parameters add.
- (4) Pinning a coordinate keeps each listed hypothesis: occurrence counts do not grow, affine and quadratic forms restrict to affine and quadratic forms, syndrome and interface dimensions do not grow, and fixed-parity relations restrict to fixed-parity relations or become empty. $\square$

**Proposition 12.18c (what dropping the restrictions means).**
1. Every single clause lies in $\mathcal B_1$. So closure of $\mathcal D$ under conjunction with *unrestricted* shared variables would make $\mathcal D$ the whole of Positive Exact-One.
2. Two commitments on a matching family already generate the whole language: three-parallel-edge gadgets encode arbitrary Exact-One instances with several parity restrictions (remark after Cor 11.5).

Hence the logarithmic interface bound of rule 4 cannot be dropped *from the enumeration cost law* without making $\mathcal D$ the whole language: a polynomial cost law for unrestricted gluing would place $L_E$ in P. This is a statement about the closure, not a lower bound. It does not show that unrestricted interfaces require $2^{|S|}$ work, and the bound is a sufficient, not a necessary, condition for polynomial computation. §12.18D replaces enumeration by repair. The bound *is* dropped, without loss, for $\mathcal B_{10}$-modules (rule 5), for the reductions (rule 2) and for disjoint components (rule 3). No bound on treewidth, global rank or the number of components is imposed.

*Proof.* (1) holds because a conjunction of clauses is an arbitrary instance. (2) is the cited gadget. $\square$

**Proposition 12.18d (structure versus evaluation).** Membership in $\mathcal D$ is defined by the existence of a derivation of polynomial size; the structure need not be small. Base and operator steps evaluate representations that may have exponential *structural* complexity without materialising it. For example:
- the expander families of Thm 4.1, Thm 11.11 and Cor 11.12 have interface signatures, treewidth and DNNF size $2^{\Omega(v)}$, yet a witness is constructed in $O(v+e)$ (Thm 11.2). They illustrate the separation; membership in a base class is not claimed for them;
- $\mathcal B_2$ counts exactly in $O(n)$ systems whose solution sets are exponentially large;
- quotients and 2-CNF projections replace complete relations by representations of polynomial size.

The cost law of Theorem 12.18b charges only the evaluated nodes. $\square$

#### 12.18C. The resulting problem class

**Theorem 12.18e (coverage).**
1. **Decision and search.** Every instance of $\mathcal D$ is decided, and a witness is constructed, in deterministic polynomial time, with the explicit bound of Theorem 12.18b(2), given the derivation.

   The deterministic fixpoint procedure FIX finds a derivation of rule types 1–3 when one exists along its fixed order:
   - apply the exact operators while $\Psi$ decreases;
   - split into connected components;
   - test every component against the recognisers of $\mathcal B_1$–$\mathcal B_{11}$.

   FIX runs in $O(N\cdot(c_R+c_{\mathcal B}))$ and is exact on every instance it closes. It reports the residual components otherwise. Derivations that use rules 4–5 or the supplied representations $\mathcal B_{12}$–$\mathcal B_{14}$ require the decomposition to be supplied, or found by the recognition procedures of the cited theorems.
2. **Counting.** $\#\mathrm{SAT}$ is computed in polynomial time on the subdomain $\mathcal D_\#$ of derivations whose:
   - leaves are counting classes: $\mathcal B_1$ planar, $\mathcal B_2$, $\mathcal B_4$, $\mathcal B_6$, $\mathcal B_7$, $\mathcal B_{13}$, $\mathcal B_{14}$;
   - reductions are count-preserving or carry explicit multiplicities: occupancy quotients with multiplicity weights, eliminations with fibre size $2^{\dim}$;
   - other rules are of types 3 and 4 (products and sums over $\sigma$).
   
   Counting is *not* closed under the matching leaf $\mathcal B_1$ in general: cubic bipartite $\#PM$ is $\#P$-complete [DL92], although decision and search on $\mathcal B_1$ are linear-time after one matching.
3. **Reductions into $\mathcal D$.** The following problems reduce, by the cited theorems, to derivations in $\mathcal D$ of polynomial size:
   - 2-SAT ($\mathcal B_{10}$);
   - bipartite and general perfect matching and its Exact-One form ($\mathcal B_1$);
   - perfect matching with one parity constraint (Cor 11.5);
   - linear systems over $\mathbb F_2$ and over finite fields ($\mathcal B_4$);
   - XOR-constrained edge problems of constant vertex parity ($\mathcal B_9$);
   - quadratic $\mathbb F_2$ systems of polar rank $\le2$, or of bounded polar rank with logarithmic codimension ($\mathcal B_5$, $\mathcal B_6$);
   - CSPs with a supplied decomposition of logarithmic width ($\mathcal B_{14}$);
   - planar perfect-matching counting ($\mathcal B_1$ planar, counting);
   - the extremal rank systems and the maximal frontier systems ($\mathcal B_2$, $\mathcal B_3$).

   Every finite conjunction of these, built with rules 2–5 within the stated parameters, is again in $\mathcal D$.

*Proof.* (1) Theorem 12.18b, together with the recognisers of §12.18A. FIX performs at most $\Psi(F)$ successful reductions, one component split and one recognition pass per component. (2) Products and sums of counts are exact for rules 3 and 4; the listed leaves count exactly by their theorems; [DL92] gives the hardness. (3) The cited reductions are polynomial and land in the listed classes. $\square$

**Summary.** The established polynomial domain $\mathcal D$ consists of all instances that admit a polynomial-size derivation of the following kind:
- from the fourteen base classes;
- by exact potential-decreasing operators;
- by disjoint conjunction;
- by cyclic 2-CNF module composition with unbounded boundaries;
- by gluing whose total shared variables along every path are $O(\log N)$.

On $\mathcal D$, decision and search cost $O(|\Delta_0|\,2^{s^\ast}\,\mathrm{poly}(N))=\mathrm{poly}(N)$. Counting is polynomial on the subdomain $\mathcal D_\#$. The logarithmic interface restriction on general gluing is a sufficient condition of the enumeration strategy. Proposition 12.18c shows that removing it within that strategy is equivalent to $L_E\in P$, not that it is necessary. No other structural bound is imposed. §12.18D removes the bound by constructive repair, with the coverage stated there.

#### 12.18D. Constructive repair at unrestricted interfaces

Rule 4 enumerates all $2^{|S|}$ assignments of the shared set $S$. This is the cost of one strategy, not a lower bound (Definition 12.17a). This subsection replaces enumeration by *repair*: the two partial witnesses are reconciled in the common hypergraph of §5.10, and only the clauses on which they conflict are repaired.

Notation as in §5.10:
- clauses are vertices, and variable $j$ is the hyperedge $H_j$ of *all* clauses of $F$ that contain $j$;
- a partial cover is a set $M$ of variables with pairwise disjoint $H_j$, and $U(M)=\bigcup_{j\in M}H_j$;
- $\Phi(M)=m-|U(M)|$.

For witnesses $w_1$ of $F_1$ and $w_2$ of $F_2$, let $S_{\ne}=\{s\in S:w_1(s)\ne w_2(s)\}$.

**Algorithm 12.18f (REPAIR-GLUE).** Input: $F=F_1\wedge F_2$ with an arbitrary shared variable set $S$, together with procedures for $F_1$ and $F_2$ (derivations, or any exact deciders with witnesses).
1. *Composition.* Decide $F_1$ and $F_2$. If either is unsatisfiable, output UNSAT, with that side's certificate. Otherwise let $w_1,w_2$ be the witnesses, identified with their sets of true variables.
2. *Initialisation with global incidence checks.* Mark all clauses of $F$ as uncovered and set $M_0=\emptyset$. Scan the list $L=w_1$, followed by $w_2\setminus w_1$, in a fixed order. For every $j\in L$, test every clause of the *global* hyperedge $H_j$ against the marks. If none is covered, add $j$ to $M_0$ and mark $H_j$ covered; otherwise *reject* $j$.
3. *Repair.* Run steps 3–7 of UNIVERSAL-AUGMENT (Algorithm 5.10f) on $F$ from $M_0$. The closure $\mathrm{Cl}$ may be any sound operator of Algorithm 5.10d. It may also contain any exact base decider or exact operator of §12.18A, applied to residuals that its recogniser accepts.
4. *Output.* Return the verified exact cover, or UNSAT with the certificate of Theorem 5.10e(3).

**Lemma 12.18g (corrected initialisation).**
1. $M_0$ is a partial cover of the hypergraph of $F$. It is computed in $O(\sum_{j\in L}|H_j|)=O(m)$ word operations.
2. $\Phi(M_0)\le m$.
3. If $S_{\ne}=\emptyset$, nothing is rejected, and $M_0=w_1\cup w_2$ is an exact cover of $F$.
4. Every rejected variable $j$ lies in a clause that contains a variable of $S_{\ne}$, possibly $j$ itself. Every clause left uncovered by $M_0$ contains a rejected variable. Hence the uncovered clauses lie within distance $2$ of $S_{\ne}$ in the primal graph of $F$.

*Proof.*
- (1) An index is added only after a test of every clause of its global hyperedge, so the members of $M_0$ are pairwise disjoint in the hypergraph of $F$. With one mark bit per clause, every test costs $O(|H_j|)$. Moreover $\sum_j|H_j|\le3m$.
- (2) $|U(M_0)|\ge0$.
- (3) Every clause of $F$ is a clause of $F_1$ or of $F_2$. A clause of $F_1$ contains only variables of $F_1$, and so has exactly one true variable under $w_1$. If $w_1$ and $w_2$ agree on $S$, this is also its only true variable in $w_1\cup w_2$; symmetrically for $F_2$. So the members of $w_1\cup w_2$ are pairwise disjoint, nothing is rejected, and every clause is covered.
- (4) Let $j$ be rejected because $H_j$ meets $H_{j'}$ in a clause $c'$, where $j'\in M_0$ was added earlier.
  - Both $j,j'\in w_1$: then $c'\notin F_1$, because $w_1$ is exact on $F_1$. So $c'\in F_2$, both variables lie in $S$, and $w_2$ makes at most one of them true. Hence one of them lies in $S_{\ne}$.
  - $j\in w_2\setminus w_1$, $c'\in F_1$: then $j\in S$ with $w_1(j)=0\ne w_2(j)$.
  - $j\in w_2\setminus w_1$, $c'\in F_2$: if $j'\in w_2$, this contradicts exactness of $w_2$ on $F_2$. So $j'\in w_1\setminus w_2$ lies in a clause of $F_2$, hence $j'\in S_{\ne}$.

  A clause $c$ of $F_i$ contains its $w_i$-variable $j_c$. If $j_c$ had been accepted, $c$ would be covered. $\square$

This replaces the earlier claim that the uncovered clauses are clauses of $F_2$ only: conflicts at clauses of $F_2$ can also remove variables of $w_1$, and then clauses of $F_1$ become uncovered.

**Theorem 12.18h (repair: exactness, termination, full work accounting).** For every shared set $S$, REPAIR-GLUE is exact, complete and terminating. It performs at most $R\le\Phi(M_0)\le m$ successful repairs and at most one failing round. Its total work is
$$T(N)=T_{\rm comp}(N)+O(m)+\sum_{r=1}^{R+1}T_{{\rm repair},r}(N),\qquad T_{{\rm repair},r}(N)=O\bigl((n+1+D_r)\,(c_{\rm Cl}+nm/w)\bigr),$$
where $D_r$ is the number of dead ends of round $r$, in the sense of §5.10D. This total includes:
- every unsuccessful attempt: every dead end, and every child refuted by the closure, at the cost of its closure call;
- all closure arithmetic, including the base deciders used as closures;
- the exchanges;
- the final verification, $O(m)$.

No bound on $|S|$, treewidth or global rank enters.

*Proof.* By Lemma 12.18g, $M_0$ is a legal initial cover for steps 3–7 of Algorithm 5.10f. Theorems 5.10e and 5.10g give exactness, completeness, termination and the count of rounds; they hold for every initial partial cover. Base deciders and exact operators are sound closures. The work bound is Theorem 5.10i, applied round by round: a visited state lies on the successful path of its round or is a dead end, and refuted children cost one closure call each. $\square$

So the successful repairs are bounded by $m$ unconditionally. The whole remaining question is the discovery term $\sum_rD_r$.

**Theorem 12.18i (six repair classes with unrestricted interfaces).** In each of the following cases, gluing along an *arbitrary* shared set $S$ has deterministic polynomial total work. This includes discovery, unsuccessful attempts, arithmetic, compensation and witness reconstruction.
1. *Affine gluing.* Both sides are explicit affine local states with affine connectors ($\mathcal B_4$). The cost is one linear system, $O(qD\min(q,D))$ (Theorem 4.13). Inconsistency is a left-kernel certificate.
2. *2-CNF gluing.* Both sides are $\mathcal B_{10}$-modules with cyclic, arbitrarily overlapping boundaries. The cost is as in Cor 11.14.
3. *Matching with certified commitments.* One side is a matching family ($\mathcal B_1$), and the other contributes $k$ affine commitments, $k$ arbitrary. Suppose every component is certified after Theorem 11.5e. Then the cost is $O(\sqrt{|V|}|E|+k|E|+k^2|E|+k^3)$ (Theorems 11.5d(2), 11.5e).
4. *Bounded exchange cost.* The interface conflicts form a reduced residual with Rado core of rank $\rho_K$ and exchange distance $\chi_K$, and $(\rho_K+1)^{\chi_K}$ is polynomially bounded. The cost is $O(L_0^4+(\rho_K+1)^{\chi_K}L_0^3)$ (Theorem 10.6i, Cor 10.6j). The condition $\chi_K\log(\rho_K+1)=O(\log L_0)$ is *sufficient* for this; it is not claimed to be necessary for polynomial computation.
5. *Absorbable side.* Every witness of $F_1$ extends to a witness of $F_2$ with the same values on $S$ (the absorption principle of T316). Suppose such an extension is constructed in polynomial time. Then $F$ is satisfiable iff $F_1$ is, and the witness is $w_1$ together with the extension.
6. *Hereditary closure.* The closure of step 3 is complete on every residual that REPAIR-GLUE visits. Then all $D_r=0$, and the cost is $O(T_{\rm comp}+m(n+1)(c_{\rm Cl}+nm/w))$.

*Proof.*
- (1)–(4) are the cited theorems applied to the glued instance. Each is an exact algebraic procedure without branching, or, in (4), with the stated charged enumeration. So no unsuccessful attempt falls outside the bound.
- (5) If $w_1$ extends, the extension satisfies $F_2$ and agrees with $w_1$ on $S$, so their union satisfies $F$. Conversely, a witness of $F$ restricts to a witness of $F_1$.
- (6) is Theorem 12.18h with Theorem 5.10i's completeness case. $\square$

**Extended combined coverage.** The following extensions are justified.
- *Unrestricted closure inside a class.* $\mathcal B_4$ (affine) and $\mathcal B_{10}$ are closed under restriction and under conjunction with arbitrary overlap. So within each of them, composition is closed with *no* interface bound.
- *Agreement.* If the computed witnesses agree on $S$, the cost of gluing is $O(m)$ beyond $T_{\rm comp}$, by Lemma 12.18g(3), for arbitrary $F_1,F_2$ and arbitrary $|S|$.
- *Mixed closure.* Case 6 admits the union of all recovered mechanisms as closure: Exact-One propagation, affine contraction over $\mathbb F_2$ and $\mathbb F_3$, the rank criterion, the compensation schedule (Cor 10.11), the syndrome reduction (Thm 10.15), the observation-preserving quotients (Thm 7.9–7.11), the polar–PHASE–XOR hull (T363 §16.1), and FIX with the recognisers of $\mathcal B_1$–$\mathcal B_{11}$. These are sound and composable. So every instance whose visited residuals are all closed by this union lies in the polynomial repair domain, *whatever the mixture of classes along the run*. This union strictly contains cases 1–3 and the hereditary parts of 4–5.
- *Run-time certification.* The algorithm need not know in advance whether an instance is covered. It counts $D_r$. If no dead end occurs, the run itself certifies the bound of case 6. Otherwise it remains exact and charges $D_r$.

**Theorem 12.18j (collective compensation of unsuccessful attempts).** The following are equivalent:
1. For every input, all unsuccessful attempts of REPAIR-GLUE can be eliminated collectively by a closure computable in polynomial time. That is, there is such a closure with $D_r=0$ for every input and every round. Or, more weakly, there is one with $\sum_rD_r\le\mathrm{poly}(N)$.
2. REPAIR-GLUE, with *some* polynomial-time sound closure, has polynomial total work under unrestricted composition, starting from base leaves $\mathcal B_1$.
3. $L_E\in P$, equivalently $P=NP$.

*Proof.*
- (1)$\Rightarrow$(2): Theorem 12.18h.
- (2)$\Rightarrow$(3): every single clause lies in $\mathcal B_1$ (Prop 12.18c(1)). Gluing the clauses of an arbitrary instance one at a time, with at most $m$ gluing steps, is unrestricted composition. So (2) decides $L_E$ with witnesses in polynomial time, and Positive Exact-One is NP-complete [Sch78].
- (3)$\Rightarrow$(1): Corollary 5.10j, (1)$\Rightarrow$(2). The exact satisfiability test of the residual, after the normalisation of §2, is a complete polynomial closure. $\square$

*Scope of the equivalence.* Items (1) and (2) are existential over closures. For a *fixed* closure, such as the union of the recovered mechanisms, only one direction holds: a polynomial bound on $\sum_rD_r$ implies $L_E\in P$. Conversely, $L_E\in P$ does not imply that this particular closure yields polynomially many dead ends.

**Proposition 12.18k (status of the recovered compensation mechanisms).** Each recovered mechanism is an exact, collective compensation on its own domain, and none is proved complete on all residuals:

| Mechanism | Collective elimination established | Where it stops |
|---|---|---|
| Gaussian elimination over $\mathbb F_2$, $\mathbb F_3$; rank criterion (Thm 4.13, 5.9b) | all failures of an affine residual in one system; left-kernel certificate | the Boolean condition $x_i^2=x_i$ is not affine. Affine and binary parts have different polymorphisms, and their conjunction is NP-complete (Prop 5.8j) |
| compensation schedule (Cor 10.11) | at most $m$ successes and one failing sweep | decides only when the schedule closes; otherwise residual blocks remain |
| absorption (T316) | removal of an absorbable part without enumeration | needs the extension property; boundary pins are codimension-2 defects |
| syndrome reduction (Thm 10.15) | exact equivalent residual | the cost of evaluating the residual is not bounded |
| observation-preserving quotient (Thm 7.9–7.11) | exact quotient for supplied linear dynamics | residual dynamics are not linear in general; quotient dimension not bounded |
| polar–PHASE–XOR hull (T363 §16.1) | sound polynomial closure; at hull-exact states every commitment is safe | assumption (A) is refuted (T363 §23.16); hull exactness is not preserved |
| Morpher stream (§5.12) | Gram test and reconstruction polynomial in the component list | list length not bounded (§5.12F, open implication) |

By Theorem 12.18j, a proof that any composition of these mechanisms is complete with polynomial cost on all residuals would prove $P=NP$. The repository contains no such proof (§12.17). An indirect existence proof is likewise equivalent to item (3), and under item (3) the search construction of Theorem 12.12 makes it explicit. So it would not weaken the obligation.

**Conclusion of §12.18D.**
1. *Established, with no interface bound:*
   - REPAIR-GLUE is a single deterministic algorithm that is exact, complete and terminating for every composition;
   - successful repairs are $\le m$;
   - total work is polynomial on the six classes of Theorem 12.18i, on their extended combined coverage, and on every run with $\sum_rD_r$ polynomial (certified at run time).
2. *Not established:* polynomial total work under unrestricted composition. For the fixed recovered closure, such a bound would imply $P=NP$ (Theorem 12.18j, *Scope*). The existence of some closure with this property is equivalent to $P=NP$. Neither is claimed. In particular, universal deterministic polynomial-time decision and witness construction is **not** established by the recovered repair mechanisms.
3. *Correction of necessity claims:*
   - the logarithmic interface bound of rule 4 is a sufficient condition for the enumeration cost law;
   - the condition $\chi_K\log(\rho_K+1)=O(\log L_0)$ is a sufficient condition for Theorem 10.6i;
   - neither is a lower bound or a necessary condition for polynomial computation.

### 12.19. Evolutionary signal streams and temporal compensation

This section treats the clause list as a stream of corrections to an evolving predicate. It recovers the clock theory of PNP-001 and composes the two. The question is whether the evolutionary clock cancels the computational one. Throughout:
- $F$ is a Positive Exact-One instance with clauses $E_1,\ldots,E_m$ on $n$ variables and input length $N$;
- work is measured as in §12.1 and §12.4.

#### 12.19A. The recovered temporal theory

Five quantities are distinguished. Earlier sections and theory files established each of them. They are not interchangeable.

| Quantity | Definition | Recovered identities | Source |
|---|---|---|---|
| represented evolutionary time | size of the represented domain or stage: $2^n$ assignments, $d=2^t$ clones after $t$ blow-ups, $2^\ell$ steps of an RGB chain | $G^{(t)}\cong G[K_d]$; $A^\ell=\frac{2^\ell}3J+(-1)^\ell(I-J/3)$; $S_g=2^{d_0-R_g}$ | Thm 4.2, §4.3, §12.4 |
| logical evaluation depth | number of composed transformations: stream index $t\le m$, $t$ squarings for a segment of length $2^t$ | interval law $\mathcal A_{s,t}=\mathcal A_{s,m}\mathcal A_{m,t}$ | §4.3, T176 Remark 176.4 |
| physical work | $W(F)=\sum_{e\in\mathrm{Exec}(F)}w(e)$, the operations actually executed | $W\le T_{\rm init}+B+Qp+T_{\rm out}$ under $w_i+\Psi_{i+1}-\Psi_i\le Q(u_i-u_{i+1})$ | Prop 8.1, §12.4 |
| signal propagation and reconstruction | lifts, sections and reverse maps that carry an observation back to a witness | conservative evolution $\pi_XR'=R$; boundary preservation | Thm 4.3, Prop 4.5 |
| repeated versus new information | structural clock $\sum_tD_t$ (dimension novelty); repeated discovery | $\sum_tD_t=\dim V_{\rm end}-\dim V_0-\sum_t\epsilon_t+\sum_tL_t$, $\ \sum_tM_t=\dim V_{\rm end}-\dim V_0-\sum_t\epsilon_t+\sum_t(L_t+J_t)$; zero repeated discovery | T152 §3, Prop 12.2 |

Three coupling theorems relate these clocks (T153 §2, all proved):
- $M_t\le\mathrm{size}(\Delta_{n,t})\le O((T_t+S)^2)$;
- uniform construction time is at most polynomial in execution time;
- execution time is at most construction time plus $O(\sigma\log\sigma)$.

K2 and K3 give polynomial conversions between uniform execution and uniform construction and evaluation of the full circuits. K1 gives the stated upper bound on the minimum multiplicative complexity $M_t$. A bound on $M_t$ measured on the reachable care set alone supplies neither a uniform circuit constructor nor a bound for observing and lifting the terminal state.

Here $\epsilon_t=\dim U_t-\dim V_{t-1}$, the fresh input dimension at step $t$. With one fresh independent bit per step, its sum equals the number of steps. For at most $N$ steps and state width $S$, the structural clock is bounded by $\sum_tD_t\le N(S+1)$. The excess term $J_t$ in $M_t=D_t+J_t$ measures minimum multiplicative complexity above that rank cost. Executed search work is accounted for by (12.19.1) and §5.12I. Represented size $2^n$, $2^t$ or $2^\ell$ alone gives neither a lower nor an upper bound for $W$ (§11, Prop 8.2).

#### 12.19B. The clause stream and its correction signal

As functions $\{0,1\}^n\to\{0,1\}$ put $F_0=1$ and $F_t=\prod_{j\le t}E_j$. Then
$$F_{t+1}=F_tE_{t+1}=F_t-\Delta_t,\qquad \Delta_t:=F_t(1-E_{t+1}).$$

**Proposition 12.19a (exact stream semantics).**
1. $F_m=F$, and $F_m=1-\sum_{t=0}^{m-1}\Delta_t$.
2. The supports of the $\Delta_t$ are pairwise disjoint. $\Delta_t(x)=1$ exactly when $t+1$ is the first clause that $x$ violates. Hence
$$\{0,1\}^n=\mathrm{Sol}(F)\ \sqcup\ \bigsqcup_{t<m}\mathrm{supp}\,\Delta_t,\qquad \#\mathrm{SAT}(F)=2^n-\sum_t|\mathrm{supp}\,\Delta_t|.$$
3. *(SAT/UNSAT duality.)* The UNSAT table of $F$ is the accumulated correction signal, $1-F=\sum_t\Delta_t$. $F$ is satisfiable iff $\sum_t\Delta_t\not\equiv1$.
4. *(Characteristic-three form.)* With the columns $a_j$ of the incidence matrix over $\mathbb F_3$, the dual stream $R_{i+1}=R_i\cup(R_i+a_{i+1})$, $U_{i+1}=U_i\cap(U_i+a_{i+1})$ decides SAT by $\mathbf 1\in R_n$ (Prop 4.7). Subspaces filled by subset sums can be quotiented out with a witness lift.
5. *(Interpolation.)* $\widetilde F_{t+1}=\widetilde F_t-\widetilde\Delta_t$ holds for the multilinear extensions, since extension is linear. In particular $\widetilde F(\tfrac12,\ldots,\tfrac12)=2^{-n}\#\mathrm{SAT}(F)$ (§4.3).

*Proof.*
- (1) Induction, and telescoping.
- (2) $\Delta_t(x)=1$ iff $E_1(x)=\cdots=E_t(x)=1$ and $E_{t+1}(x)=0$. The first violated index is unique.
- (3) is (1) rearranged.
- (4) is Proposition 4.7.
- (5) Multilinear extension is a linear map on functions. $\square$

**Remark 12.19a′ (the decision is a threshold comparison).** By (2), $F$ is satisfiable iff
$$\sum_{t=0}^{m-1}|\mathrm{supp}\,\Delta_t|<2^n.$$
Deciding $F$ therefore needs only to know whether the accumulated correction signal annihilates the whole state space. It does not need the table, the witnesses, or the exact individual summands. The gap can be a single assignment, so a multiplicative approximation of the left-hand side does not suffice. No polynomial procedure for this comparison is derived in this manuscript. No lower bound for it is proved either.

**Lazy signal processing.** Represent $F_t$ by its symbolic expression: the clause list $E_1,\ldots,E_t$, or the derivation DAG of Cor 4.4 with at most $2m+n-1$ nodes. Process each incoming correction $E_{t+1}$ by appending one node. The truth table of $F_t$, of size $2^n$, is never materialised.

#### 12.19C. Composition of the two clocks: the total-work equation

A *stream procedure* consists of the following parts:
- a representation $r_t$ of $F_t$;
- an update $r_{t+1}=\mathrm{Upd}(r_t,E_{t+1})$;
- the transformations of the earlier sections, each mapping a representation to an equivalent one: absorption, quotients, Morpher contraction, compensation and interpolation;
- a terminal observation $\mathrm{Obs}(r_m)=[F_m\not\equiv0]$;
- a lift producing a witness.

By §12.4 its work is exactly
$$W(F)=T_{\rm enc}+\sum_{t<m}T_{\rm upd}(t)+\sum_{\text{transformations}}T_{\rm tr}+T_{\rm obs}+T_{\rm lift}.\tag{12.19.1}$$

**Theorem 12.19b (what temporal compensation cancels).**
1. *Genuine cancellation of materialisation.* With lazy processing, $\sum_tT_{\rm upd}(t)=O(N)$ and $T_{\rm enc}=O(N)$. The materialisation work $\Theta(m\,2^n)$ of the explicit stream $F_t\mapsto F_tE_{t+1}$ is not executed at all. This is a genuine cancellation: the operations do not occur in $\mathrm{Exec}(F)$.
2. *Genuine cancellation of represented time in repeated segments.* A segment repeated $2^t$ times with a constant-size Boolean transfer matrix is evaluated by $t$ squarings (§4.3). Adjacent involutive transforms cancel exactly, $M_n^2=I$ (Prop 4.6). Exact compensations replace enumerations by linear algebra wherever their hypotheses hold (§§4, 6, 9, 10, 12.18). These are genuine reductions of executed operations on those inputs.
3. *Symbolic cancellation only.* The telescoping of Proposition 12.19a(1) and the partition identity (2) cancel the time parameter $t$, not computational operations. Deciding whether $\sum_t\Delta_t\equiv1$ is the UNSAT question itself. The analogous Positive Exact-One aggregation is $\prod_{x\in\{0,1\}^n}(1-F_m(x))$. Its value is one exactly on UNSAT inputs, and a direct short-circuit scan can visit all $2^n$ factors. T176 Remark 176.4 gives the interval grouping identity for products of this form. The same holds for $S_g=2^{d_0-R_g}$, which is a cardinality and not a running-time law (§12.4).
4. *Relocation of the open term.* Fix a stream procedure whose representations and transformations have polynomial total cost.
   - $W(F)$ is polynomial for all $F$ iff $T_{\rm obs}+T_{\rm lift}$ is polynomial for all $F$, and then $L_E\in P$.
   - Conversely, $L_E\in P$ implies only that *some* observation procedure on the lazy representation is polynomial. It does not imply that the observation procedure of a given stream procedure is polynomial.

   Lazy processing removes the materialisation work. The remaining work is charged to $T_{\rm obs}+T_{\rm lift}$ under the polynomial preparation and transformation bound in item (4).

*Proof.*
- (1) Appending a clause node costs $O(1)$ word operations. The explicit stream would touch all $2^n$ entries at each of $m$ steps.
- (2) The cited theorems.
- (3) $F$ is satisfiable iff $\sum\Delta_t\not\equiv1$ (Prop 12.19a(3)). Computing this bit from the $\Delta_t$ is the decision problem. The product is one exactly when every $F_m(x)$ is zero. On UNSAT the direct scan has no zero factor at which to stop. Section 12.4 gives the cardinality identity.
- (4) The equivalence follows from (12.19.1). A polynomial procedure decides $L_E$. If $L_E\in P$, a polynomial decider is one admissible observation on the lazy representation, and $T_{\rm lift}$ is polynomial by $n$ self-reduction calls (Theorem 12.12). That is a statement about this chosen decider, not about any other fixed one. $\square$

After (1) and (2), a fixed stream with polynomial total preparation and transformation work still has to pay for observation and lifting. The repair schedule charges those operations through its actual dead ends and closure costs (Theorem 12.18h). The schedule in §5.12I charges its executed residual calls, including the excess at uncompensated forks. The algebraic identity for $\sum_tJ_t$ supplies no time estimate for either schedule. Remark 12.19a′ gives the threshold identity for the common decision predicate.

#### 12.19D. The combined procedure and the implication to $P=NP$

**Procedure 12.19c (STREAM–REPAIR).**
1. Read the clause stream lazily (§12.19B).
2. Apply the exact operators of §12.18A wherever their recognisers fire, and the compensations of §§10, 12.18D.
3. Glue the clauses one at a time by REPAIR-GLUE (Algorithm 12.18f). Each clause is a $\mathcal B_1$ leaf. The closure is the union of all recovered mechanisms (§12.18D, *Extended combined coverage*).
4. Observe $\Phi=0$ (SAT, with the verified cover as witness) or a failed augmentation (UNSAT, with certificate).

The requested statements, item by item:

| Requirement | Status | Reason |
|---|---|---|
| 1. The evolving signal preserves the satisfiability semantics of $F$ | **proved** | Prop 12.19a. Every transformation is an exact equivalence with a lift (§12.18B). |
| 2. The final observation decides satisfiability correctly | **proved** | Theorem 12.18h: exact and complete, with a checkable certificate |
| 3. $W(F)\le C(N+1)^k$ for fixed $C,k$ and all $F$ | **not proved** | $W(F)=\mathrm{poly}(N)+O\bigl((\sum_rD_r)(c_{\rm Cl}+nm/w)\bigr)$ (Theorems 12.18h, 5.10i). No recovered identity bounds $\sum_rD_r$. |
| 4. Every necessary operation is included | **proved** | (12.19.1) and Theorem 12.18h charge encoding, updates, transformations, failed attempts, arithmetic, observation and lift |
| 5. No structural restriction | **proved for 1, 2, 4** | The procedure is defined and exact on the complete language. Item 3 is the only restricted part. |

**The unproved mathematical step.**

> **Missing Lemma (uniform observation bound).** There are a fixed deterministic procedure and fixed constants $C,k$ such that on every Positive Exact-One instance $F$ the procedure computes $[F_m\not\equiv0]$ from the lazy stream in at most $C(N+1)^k$ bit steps.

The recovered identities do not imply this lemma, for the following reasons:
- the temporal balance bounds the structural clock $\sum_tD_t$, and leaves $J_t$ free;
- K1 gives a one-sided bound on minimum multiplicative complexity, and K2–K3 require uniform construction and evaluation of the full circuits;
- the telescoping, duality, interpolation and aggregation identities hold on every input, independently of the cost of evaluating them. They are restatements, not reductions (Theorem 12.19b(3));
- Prop 8.1 and §12.4 turn the inequality $w_i+\Psi_{i+1}-\Psi_i\le Q(N)(u_i-u_{i+1})$ into a bound, but nothing derives that inequality for the observation steps;
- the potential $\Phi$ bounds successful repairs only (Theorem 12.18h).

The Missing Lemma, as stated for *some* procedure, is equivalent to $L_E\in P$, and so to $P=NP$. For Procedure 12.19c with its fixed closure, a polynomial bound on $\sum_rD_r$ is sufficient for the lemma. The lemma does not imply such a bound for that closure.

**Conditional conclusion.** *If* the Missing Lemma holds, then:
- Positive Exact-One $\in P$ by the procedure in the Missing Lemma with polynomial-time lazy encoding;
- Positive Exact-One is NP-complete [Sch78];
- therefore $NP\subseteq P$, and since $P\subseteq NP$, $P=NP$.

The manuscript does not prove the Missing Lemma. It therefore does **not** claim Positive Exact-One $\in P$ or $P=NP$. An indirect existence proof would have to establish the same lemma. Under $P=NP$ the search construction of Theorem 12.12 makes any such existence statement explicit, so it does not weaken the obligation.

#### 12.19E. Integrated streaming observation

This subsection carries the decision observation inside the stream state, so no separate final evaluation remains. A *streaming observation* is a triple $(\mathrm{Init},U,\mathrm{Obs})$ with
$$S_0=\mathrm{Init}(N),\qquad S_{t+1}=U(S_t,E_{t+1}),\qquad \mathrm{Obs}(S_t)=1\iff F_t\not\equiv0.$$
It is *polynomial* if $|S_t|$, $\mathrm{Init}$, every update and $\mathrm{Obs}$ are bounded by $O(N^a)$, $O(N^b)$ and $O(N^c)$ for fixed $a,b,c$. With $m=O(N)$ updates the total is then $O(N^{\max(a,b+1,c)})$.

**Proposition 12.19d (information is not the obstruction).**
1. *UNSAT is absorbing.* $F_{t+1}=F_tE_{t+1}\le F_t$. Once $F_t\equiv0$, every later state may be the single symbol $\bot$.
2. *Sufficient information always fits.* The state consisting of the clause list $(E_1,\ldots,E_t)$ has size $O(N)$ and an $O(1)$ update. It determines every later $F_{t'}$ exactly. No exponential reconstruction is ever needed to continue the stream.
3. *The canonical state can be exponential.* The state $\pi_{\rm open}\mathrm{Sol}(F_t)$, the projection of the solution set onto the variables that are still open, makes $\mathrm{Obs}$ trivial. For canonical representation classes it has exponential size on explicit families: interface signatures, treewidth and DNNF (Thm 4.1, Thm 11.11, Cor 11.12, §11.19.2). This lower bound concerns those representation classes only. It is not a lower bound on streaming observations in general.

*Proof.* (1) holds pointwise. (2) holds because the prefix is the input itself. (3) is the cited theorems. $\square$

So the question is whether a polynomial state lying *between* these two extremes admits a polynomial update.

**Theorem 12.19e (incremental witness stream).** Define the state $S_t=(E_1,\ldots,E_t;\ M_t)$, where $M_t$ is an exact cover of the hypergraph of $F_t$ or the symbol $\bot$. Let $\mathrm{Obs}(S_t)=[M_t\neq\bot]$, and let $U$ work as follows:
1. If $M_t=\bot$, keep $\bot$.
2. Otherwise append $E_{t+1}$, which enlarges the hyperedges of its three variables by one vertex. If $M_t$ contains two or three variables of $E_{t+1}$, keep the least of them and delete the others.
3. Repair the resulting partial cover by rounds of AUGMENT (Algorithm 5.10d) until $\Phi=0$. On a failed augmentation, set $M_{t+1}=\bot$.

Then:
- the invariant $\mathrm{Obs}(S_t)=1\iff F_t\not\equiv0$ holds for every $t$, together with a verified witness $M_t$ whenever it equals $1$;
- $\mathrm{Init}$ and $\mathrm{Obs}$ cost $O(1)$, and $|S_t|=O(N)$;
- update $t$ performs at most $\Phi\le t+1$ successful augmentations;
- its work is
$$T_{{\rm upd},t}=O\bigl(N+(t+1)(n+1+D_t)\,(c_{\rm Cl}+nm/w)\bigr),$$
where $D_t$ is the number of dead ends of update $t$;
- the total is $T(N)=O\bigl(N^3(c_{\rm Cl}+nm/w)\bigr)+O\bigl(\sum_tD_t\,(c_{\rm Cl}+nm/w)\bigr)$.

*Proof.*
- *Partial cover after step 2.* Deleting variables keeps a partial cover. After the deletions $E_{t+1}$ meets at most one member, so the cover stays pairwise disjoint in the new hypergraph.
- *Exactness of step 3.* Theorems 5.10e and 5.10g. A failed augmentation certifies $F_{t+1}\equiv0$, and the state then stays $\bot$ by Proposition 12.19d(1).
- *Successful augmentations.* Each one raises $|U(M)|$ by at least one, and there are $t+1$ vertices.
- *Work.* Theorem 5.10i per round, with $m=O(N)$ updates. $\square$

The observation now costs $O(1)$ at every step. The final evaluation of §12.19C is absorbed into the stream. The complete open part of the work now lies in the dead ends $D_t$ of the updates.

**Proposition 12.19f (the one-step problem).** Let INC be the following problem. Given $F_t$, an exact cover of $F_t$ and a clause $E$, return an exact cover of $F_t\wedge E$, or certify that none exists.
1. *Existence of a polynomial streaming observation.* There is a polynomial streaming observation for Positive Exact-One iff INC $\in$ FP iff $L_E\in P$.
2. *A fixed update.* For the update of Theorem 12.19e with a *fixed* closure, such as the union of the recovered mechanisms (§12.18D), a bound $\sum_tD_t\le\mathrm{poly}(N)$ implies $L_E\in P$. The converse does not follow: $L_E\in P$ gives *some* polynomial update, not this one.

*Proof.*
- (1), INC $\in$ FP $\Rightarrow$ streaming observation: use the state of Theorem 12.19e with INC as the update; $\bot$ is absorbing.
- (1), streaming observation $\Rightarrow L_E\in P$: run the stream and read $\mathrm{Obs}(S_m)$.
- (1), $L_E\in P\Rightarrow$ INC $\in$ FP: self-reduction (Theorem 12.12).
- (2) Theorem 12.19e. $\square$

**Recovered mechanisms as streaming states.** Each recovered mechanism gives an exact streaming observation, and each has a stated limit.

| Mechanism | Streaming state with exact $\mathrm{Obs}$ | Polynomial update established | Unbounded quantity |
|---|---|---|---|
| SAT/UNSAT duality over $\mathbb F_3$ (Prop 4.7) | subset-sum set $R_i$, $\mathrm{Obs}=[\mathbf 1\in R_i]$ | when the columns fill subspaces that are quotiented out | $\lvert R_i\rvert$ in general |
| RGB interpolation (§4.3) | transfer matrix of the prefix | constant interface width (chains) | interface width |
| absorption (T316) | outside part only | where the extension property holds | non-absorbable boundaries |
| observation-preserving quotient (Thm 7.9) | quotient of linear dynamics | linear dynamics supplied | the residual dynamics are not linear |
| tensor and Morpher compensation (§5.12) | component list | polynomial in the list length | list length (§5.12F) |
| repair (Thm 12.19e) | clause list and witness | the six classes of Thm 12.18i and their combined coverage | $\sum_tD_t$ |
| clock theory (T152, T153) | any one-pass state | — | the local algebraic excess $J_t$; observation and lift require separate uniform work bounds |

On the stream inputs of the classes of Theorem 12.18i and their extended combined coverage, these states give a polynomial streaming observation. This holds provided the stream order stays inside the class, as it does for the hereditary classes $\mathcal B_1$, $\mathcal B_4$, $\mathcal B_{10}$ under appending within their defining bounds.

**The precise obstruction.** The existing mathematics does not derive a polynomial bound for INC. Equivalently, it does not derive a polynomial bound on the dead ends of an incremental repair from an exact cover of $F_t$ to one of $F_t\wedge E$, uniformly over all $F_t$ and $E$.

None of the recovered mechanisms supplies this bound. Each bounds another quantity, or is exact without a cost bound outside its class (table above). Only the following is established:
- information is not the obstruction (Prop 12.19d(2));
- canonical states are exponential for the cited representation classes (Prop 12.19d(3)).

No lower bound for INC, or for non-canonical streaming states, is proved or claimed.

**Conclusion.** The integrated streaming observation is exact and complete on every Positive Exact-One instance. Its initialisation and observation are $O(1)$, and its updates have polynomially many successful repairs. A polynomial bound on the update work is not established, so neither of the following is claimed:
- Positive Exact-One $\in P$;
- $P=NP$.

If INC $\in$ FP were proved, the chain would close with $T(N)=O(N^{\max(a,b+1,c)})$: Positive Exact-One $\in P$, $NP\subseteq P$ by NP-completeness [Sch78], and $P=NP$.

#### 12.19F. The stationary RGB frame

This subsection applies the principle of a stationary picture: a frame that has been constructed once is not reconstructed at every clock cycle. Throughout, all functions are multilinear functions on $\{0,1\}^n$, so $v^2=v$ for every variable.

**Proposition 12.19g (RGB channel algebra and frames).** For a clause $E_j=(a,b,c)$ put
$$R_j=a(1-b)(1-c),\qquad G_j=(1-a)b(1-c),\qquad B_j=(1-a)(1-b)c.$$
1. *Within one clause.* $R_jG_j=R_jB_j=G_jB_j=0$, $\ X_j^2=X_j$ for each channel $X_j$, $E_j=R_j+G_j+B_j$ and $E_j^2=E_j$.
2. *Across clauses.* Channels of different clauses are not orthogonal in general. A product $X_jY_k$ vanishes exactly when the two channels prescribe different values to a shared variable, since it then contains a factor $v(1-v)=0$.
3. *Frames.* Call a *frame* a channel selection $\sigma:\{1,\ldots,m\}\to\{R,G,B\}$. Then
$$P_F=\prod_jE_j=\sum_{\sigma}\prod_jX_{j,\sigma(j)}.$$
The term of $\sigma$ is nonzero iff $\sigma$ is *globally compatible*, that is, any two selected channels agree on every shared variable. Then it is the indicator of exactly one assignment. The map from compatible frames to $\mathrm{Sol}(F)$ is a bijection: every witness selects exactly one channel per clause. In particular $P_F\not\equiv0$ iff a compatible frame exists, and a compatible frame is the same object as a witness or exact cover (§5.10).
4. *Stationarity.* The $E_j$ commute and are idempotent, so $P_F^2=P_F$ and $P_F^t=P_F$ for all $t\ge1$.

*Proof.*
- (1) Every pair of distinct channels contains $v(1-v)$ for some clause variable $v$. Idempotence follows from $v^2=v$. A sum of orthogonal idempotents is idempotent.
- (2) If the channels agree on all shared variables, their product is a product of literals on distinct variables, which is not zero.
- (3) Expand the product by distributivity and apply (2). A witness gives each clause exactly one true variable, and this determines the channel.
- (4) Commuting idempotents. $\square$

**Theorem 12.19h (what stationarity cancels: the clock equations for a stationary frame).** Suppose a compatible frame $\sigma$ has been constructed. Display it for $t$ clock cycles.
1. *Genuine cancellation.* By $P_F^t=P_F$ and the stored frame, cycles $2,\ldots,t$ require no new construction. Each cycle costs $O(1)$ to read the stored frame, or $O(m)$ to re-verify it if verification is demanded. The total is $T_{\rm first}+O(t)$, respectively $T_{\rm first}+O(tm)$, instead of $t\cdot T_{\rm first}$.
2. *Clock balance.* In T152, $\sum_tM_t=\dim V_{\rm end}-\dim V_0-\sum_t\epsilon_t+\sum_t(L_t+J_t)$. A stationary read with no fresh input has $\epsilon_t=D_t=L_t=M_t=J_t=0$. If an independent dummy input bit is explicitly supplied and discarded, $\epsilon_t=L_t=1$ and the other terms are zero. The charge for reading or verifying the stored frame is given separately in item 1.
3. *Absorption before expansion.* The following steps act on the factored product, before the $3^m$-term expansion:
   - removal of channels refuted by Exact-One propagation;
   - affine contraction over $\mathbb F_2$, $\mathbb F_3$;
   - T316 absorption of a part whose every outside frame extends;
   - T76/Thm 7.9 quotients of frames under certified observation-preserving maps;
   - the T363 polar–PHASE–XOR hull on channel parities.

   Each is an exact equivalence with a lift (§12.18A, §12.18D). Expanding only compatible terms, with shared intermediate products, is variable elimination. Its cost is governed by the elimination width (§12.18, rule 4), not by $3^m$.

*Proof.*
- (1) Stored data are reused (Prop 12.2, §12.4). Only operations in $\mathrm{Exec}(F)$ are charged.
- (2) Apply the definitions in T152 with $V_t=V_{t-1}$. In the version with a dummy bit, $U_t$ has one extra independent coordinate and the output omits it.
- (3) The cited exactness theorems. $\square$

**Theorem 12.19i (cost of the first frame).** Construct the first compatible frame by UNIVERSAL-AUGMENT (Algorithm 5.10f). Under the correspondence of Proposition 12.19g(3), a partial cover is a partial frame, a channel selection on the covered clauses, and an augmentation is a compatible re-selection of channels.
1. The genuinely new operations are at most $m$ successful channel re-selections, plus the dead ends $D(F)$. The work is
$$T_{\rm first}(F)=O\bigl(((m+1)(n+1)+D(F))\,(c_{\rm Cl}+nm/w)\bigr).$$
   Every repeated evaluation is removed by the closure cache and the failure memo (Lemma 5.10c, Theorem 5.10i), and by idempotence after the first frame (Theorem 12.19h).
2. $T_{\rm first}$ is polynomial whenever $D(F)$ is polynomially bounded. This holds in particular on the six repair classes of Theorem 12.18i and their combined coverage, where $D=0$.
3. A frame is verified in $O(m)$. So a polynomial bound on $T_{\rm first}$, uniform over all satisfiable $F$, gives a polynomial decision procedure by the clocked construction of §5.12F.

*Proof.* (1) Theorems 5.10e, 5.10g and 5.10i, translated by Proposition 12.19g(3). (2) Theorem 12.18i. (3) Run the procedure for $C(N+1)^k$ steps. Accept iff a verified frame appears; an unsatisfiable $F$ has no frame. $\square$

**The precise remaining step.** The stationary-picture principle removes every *repeated* evaluation, and this cancellation is proved (Theorem 12.19h). It does not bound the construction of the *first* frame. The reason is a precise disanalogy with television:
- a television receives the frame in its input signal;
- here the input supplies only the projection $P_F$, that is, the constraints, and not a frame.

The first compatible frame must be constructed from $P_F$. Its cost $T_{\rm first}(F)$ contains the dead-end term $D(F)$. None of the following bounds $D(F)$ uniformly:
- channel orthogonality, which holds only within one clause (Prop 12.19g(2));
- idempotence, which acts only after the first frame;
- the clock equations, whose hidden term $J_t$ is concentrated before the first frame and is not bounded by them (Theorem 12.19h(2));
- the absorption and quotient steps, which are exact but are cost-bounded only on their classes.

The unproved statement is this.

> **Missing bound (first frame).** There are fixed $C,k$ such that a fixed deterministic procedure constructs a compatible RGB frame of every satisfiable Positive Exact-One instance in at most $C(N+1)^k$ steps.

For the fixed procedure UNIVERSAL-AUGMENT with the recovered closures, a uniform polynomial bound on $D(F)$ would suffice for this. No such bound is derived, and no lower bound is claimed.

**Conclusion.** The stationary RGB frame is exact and verified in $O(m)$. All repeated temporal evaluations are cancelled. The cost of the first frame is polynomial on the established repair classes. A uniform polynomial bound for the first frame on all instances is not established. Therefore neither of the following is claimed:
- Positive Exact-One $\in P$;
- $P=NP$.

If the Missing bound were proved, Theorem 12.19i(3) would give Positive Exact-One $\in P$. NP-completeness [Sch78] would then give $NP\subseteq P$, and with $P\subseteq NP$, $P=NP$.

#### 12.19G. Interpolation operators on a graph stream and their temporal composition

The input is processed as a stream of graphs $G_1,\ldots,G_T$. Each $G_t$ is a set of clauses whose variables split into variables already seen and new variables. The evolving signal $S_t$ is composed with one interpolation operator per graph. This subsection states the composition rules of these operators, determines which operations temporal compensation eliminates, and identifies the implication that fails.

**Definition 12.19j (the interpolation operator).** Let $B_t$ be the *boundary* after step $t$: the variables seen so far that still occur in later graphs.
- *Existence form.* The signal is $S_t\subseteq\{0,1\}^{B_t}$, the set of boundary assignments that extend to a witness of $G_1\wedge\cdots\wedge G_t$. The operator is the relational composition
$$S_{t+1}=\mathcal I(S_t,G_{t+1})=\pi_{B_{t+1}}\bigl(S_t\Join\mathrm{Sol}(G_{t+1})\bigr).$$
- *Interpolation form.* With the multilinear generator $\widetilde E(r,g,b)=r+g+b-2(rg+rb+gb)+3rgb=R+G+B$, the signal is the multilinear extension of the partial product.

$F$ is satisfiable iff $S_T\ne\emptyset$. A frame is lifted backwards: choose $\beta_T\in S_T$, then at each step a $\beta_{t}\in S_{t}$ and a local witness of $G_{t+1}$ consistent with $\beta_{t+1}$.

**Proposition 12.19k (composition rules).**
1. *Disjoint graphs.* If $G$ and $H$ share no variable, then $\widetilde E_{G\wedge H}=\widetilde E_G\,\widetilde E_H$. In existence form, $\mathcal I$ composes as a product.
2. *Shared variables.* If $G$ and $H$ share the set $S$, then for every point $p$
$$\widetilde E_{G\wedge H}(p)=\sum_{s\in\{0,1\}^S}\ \prod_{v\in S}p_v^{s_v}(1-p_v)^{1-s_v}\ \widetilde E_G(s,p)\,\widetilde E_H(s,p).$$
In general $\widetilde E_{G\wedge H}(p)\ne\widetilde E_G(p)\widetilde E_H(p)$. Moreover $\widetilde E_{G\wedge H}=\mathrm{ML}(\widetilde E_G\widetilde E_H)$, where $\mathrm{ML}$ reduces $v^k\mapsto v$.
3. *Repeated operator.* If one operator $A$, a Boolean or integer transfer matrix of dimension $d$, is applied $2^{t}$ times, then $A^{2^{t+1}}=(A^{2^t})^2$. A segment of length $L$ costs $O(d^{\omega}\log L)$ instead of $O(d^{\omega}L)$, in the Boolean semiring.
4. *Commuting idempotent operators.* The clause projections $P_j$ (multiplication by $E_j$) commute and are idempotent. Every word $P_{j_1}\cdots P_{j_T}$ equals $\prod_{j\in\{j_1,\ldots,j_T\}}P_j$. So a stream of length $T$ reduces to its set of distinct letters in $O(T)$ work.
5. *Associativity.* $\mathcal I$ is associative. A balanced composition tree has depth $\lceil\log_2T\rceil$ and $T-1$ compositions; reordering does not reduce their number.

*Proof.*
- (1) The multilinear extension of a product on disjoint variables is the product.
- (2) Condition on $s$. Given $s$, $G$ and $H$ act on disjoint remaining variables, so (1) applies. The weights are those of the product measure in §4.3. The ML identity holds because both sides are multilinear and agree on $\{0,1\}^n$. For the inequality, take $G=E(a,b,c)$, $H=E(a,d,e)$ and $p\equiv\frac12$: the left side is $\frac{5}{32}$, while $\widetilde E_G\widetilde E_H=\frac{9}{64}$.
- (3) Repeated squaring.
- (4) Commutativity and idempotence in a commutative monoid.
- (5) Relational join and projection onto a later boundary are associative, since a projected variable never occurs again. $\square$

**Theorem 12.19l (genuine elimination and charged work).** Evaluate the stream by $\mathcal I$ with explicit signals $S_t$.
1. *Genuinely eliminated operations:*
   - all but $O(\log L)$ compositions of every repeated segment (Prop 12.19k(3));
   - all repeated applications of a clause projection (Prop 12.19k(4));
   - adjacent involutions (Prop 4.6);
   - all re-evaluations after the first frame (Theorem 12.19h);
   - every reduction by absorption (T316), quotient (T76/Thm 7.9) or exact contraction applied to $G_t$ before its composition.

   None of these operations occurs in $\mathrm{Exec}(F)$.
2. *Charged remaining work.* The work is
$$W(F)=\sum_{t<T}O\bigl(|S_t|\cdot2^{|\mathrm{var}(G_{t+1})|}\cdot\mathrm{poly}(N)\bigr)+T_{\rm lift},\qquad |S_t|\le2^{|B_t|}.$$
   It is polynomial whenever all $|S_t|$, or the $|B_t|$ up to logarithms, are polynomially bounded, and the graphs $G_t$ have logarithmic size after absorption. It is bounded below by $\max_t|S_t|$, because the signal is written explicitly.
3. *Exponential represented domain, polynomial description.* The represented domain $\{0,1\}^n$ and the RGB blow-up (Thm 4.2) may be exponential while the stream description has size $O(N)$. The represented size enters $W$ only through $|S_t|$.

*Proof.*
- (1) The cited identities and exactness theorems.
- (2) A join–projection step enumerates pairs from $S_t$ and local assignments of $G_{t+1}$. Writing $S_t$ costs at least $|S_t|$.
- (3) Corollary 4.4 and Theorem 4.2. $\square$

**Proposition 12.19m (the signal size is exponential on explicit families).** On the four-regular expander family of Thm 4.1, every full edge-based branch decomposition has a cut whose realised RGB interface has $2^{\Omega(v)}$ elements (Thm 4.1, Cor 11.12). These are the boundary assignments that extend to both sides. Consider any stream order that induces such a decomposition. The signal $S_t$ at that cut contains the realised interface, since every boundary assignment extending to both sides extends to the left. Hence $W(F)=2^{\Omega(v)}$ for the explicit operator $\mathcal I$ along these orders.

On the same families a witness is constructed in $O(v+e)$ (Thm 11.2). The exponential term is therefore a property of the explicit interpolation operator. It is not a lower bound for the problem.

*Proof.* The cited theorems, together with Theorem 12.19l(2). $\square$

**The failed implication.** The task requires the implication
$$\text{polynomial description of the represented domain}\ \wedge\ \text{temporal composition identities}\ \Longrightarrow\ \text{polynomial composition work}.$$
It fails, and the exact point of failure is the following. The identities that genuinely eliminate operations act only on *repetition*:
- repeated segments ($A^{2^{t+1}}=(A^{2^t})^2$);
- repeated letters of commuting idempotents ($P^2=P$);
- adjacent involutions ($M_n^2=I$);
- repeated frames (stationarity).

After normalisation (Algorithm 5.10f, step 1), the input word $P_F=\prod_{j=1}^mP_j$ contains every clause projection *exactly once*. It is already reduced in the commutative idempotent monoid of Prop 12.19k(4), and it has no repeated segment. So none of the *repetition* identities shortens the composition that produces the first frame.

This does **not** mean that nothing can be compensated. Distinct clauses can still be compensated through shared dependencies.

**Remark 12.19G′ (compensation without repetition).** Let $F_m=\prod_{i=1}^mE(a,b,c_i)$ with pairwise distinct $c_i$. On $\{0,1\}$, every factor forces $c_i=1-a-b$. Of the $3^m$ channel products only the three compatible ones survive (Prop 12.19g(3)):
$$F_m=a(1-b)\prod_i(1-c_i)+(1-a)b\prod_i(1-c_i)+(1-a)(1-b)\prod_ic_i.$$
Exact-One propagation and affine contraction (§5.5–§5.7) derive the equalities $c_i=c_1$ in $O(m)$ before any expansion.

So the composition can proceed in three ways:
- *explicitly*, at the charged cost of Theorem 12.19l(2), which is exponential for the canonical signals of Prop 12.19m;
- *symbolically*, at no cost, but then the signal is $P_F$ itself and its non-emptiness is not evaluated;
- by *direct algebraic evaluation through shared dependencies*, as in Remark 12.19G′. This is exact and polynomial on the classes where the dependency compensations are cost-bounded (§12.18, Theorem 12.18i). A uniform bound for all inputs is not derived.

Proposition 12.19k(2) shows the same point for interpolation: shared variables break the multiplicativity of $\widetilde E$, and the exact correction is the conditional sum over $2^{|S|}$ boundary values.

Within the recovered mathematics, the compensations of the earlier sections (absorption, quotients, Rado and compensation schedules, Morpher contraction) are the only means of shrinking a *non-repeated* signal. They do so exactly, but they are cost-bounded only on their own classes (§12.18, Theorem 12.18i).

**Conclusion.**
- *Established:*
  - the interpolation operator $\mathcal I$ is exact, and it decides and lifts a frame on every input;
  - temporal compensation genuinely eliminates every repeated operation;
  - the work is polynomial whenever the signals stay polynomial.
- *Not established:* a uniform polynomial bound. The repetition identities do not apply to the reduced input word. Dependency compensations do apply (Remark 12.19G′), but they are cost-bounded only on their classes. The explicit signals are provably exponential on explicit families for this operator, though not for the problem.

The bound $T(N)\le C(N+1)^k$ is therefore not derived. Positive Exact-One $\in P$ and $P=NP$ are **not** claimed.

#### 12.19H. Exact discrete RGB interpolation and the reduction to a box problem

**Lemma 12.19n (the multilinear generator excludes fractional states on the box).** For $p\in[0,1]^3$,
$$0\le\widetilde E(p)\le1,\qquad \widetilde E(p)=1\iff p\in\{100,010,001\}.$$

*Proof.* Let $a,b,c$ be independent Bernoulli variables with means $p_a,p_b,p_c$. Then $\widetilde E(p)=\Pr[a+b+c=1]$, because the multilinear extension is the expectation of the indicator. So $0\le\widetilde E\le1$.

Suppose $\widetilde E(p)=1$ and $p_a\in(0,1)$. Fix an outcome $(b,c)$ of positive probability. Then both $(0,b,c)$ and $(1,b,c)$ have positive probability, and their coordinate sums differ by one. They cannot both equal one. Hence each coordinate is $0$ or $1$, and $\widetilde E=1$ means exactly one coordinate is $1$. The converse is immediate. $\square$

**Definition 12.19o (the interpolation instance).** For $F$ with clauses $E_1,\ldots,E_m$ let
$$I_F=\Bigl(n,\ (\widetilde E_j)_{j\le m}\Bigr),\qquad \Pi_F(p)=\prod_{j=1}^m\widetilde E_j(p)\quad\text{on }[0,1]^n,$$
given in factored form, with each $\widetilde E_j$ the generator on the three coordinates of clause $j$. Let $L_{\rm interp}=\{I:\ \max_{p\in[0,1]^n}\Pi(p)=1\}$.

**Theorem 12.19p (exact polynomial reduction).**
1. $F\in\mathrm{SAT}\iff I_F\in L_{\rm interp}$.
2. The map $F\mapsto I_F$ is deterministic. It is computed in $O(N)$ and has size $O(N)$. The full assignment table is never encoded.
3. A variable occurring in several clauses is one coordinate of $p$. Shared variables and the global RGB dependencies are therefore preserved exactly: the channels of Proposition 12.19g are the three Boolean points of each factor.
4. *Decoding.* If $\Pi_F(p)=1$, then $p$ is Boolean on every occurring variable, and $x=p$ restricted to these variables is a witness. Checking $\Pi_F(p)=1$ and decoding cost $O(N)$ rational operations on the given point.

*Proof.* By Lemma 12.19n every factor lies in $[0,1]$. So $\Pi_F(p)=1$ iff every factor equals $1$, iff $p$ is Boolean with exactly one $1$ on every clause, iff $p$ restricted to the occurring variables is a witness. Conversely, a witness is a point with $\Pi_F=1$. Items (2)–(4) follow from the factored form. $\square$

The box itself rules out invalid fractional states, so no separate integrality constraint is needed. In contrast, the numerical value $\widetilde E_F(\tfrac12,\ldots,\tfrac12)$ of §4.3 counts and is not used.

**Theorem 12.19q (what the recovered interpolation operators decide on $L_{\rm interp}$).** Consider the fixed local operators applied to $I_F$ as a graph stream: Exact-One propagation, affine contraction over $\mathbb Q$, $\mathbb F_2$, $\mathbb F_3$, absorption (T316), quotients (T76) and the polar–PHASE–XOR hull (T363). They are sound and run in polynomial time, including all arithmetic. They decide $I_F$, with a witness, on the classes of §12.18 and Theorem 12.18i, including dependency compensations of the kind in Remark 12.19G′. On the full class $L_{\rm interp}$:
1. *The linear interpolation layer is polynomial but not exact.* The degree-one part of $\widetilde E_j=1$ is the constraint $p_a+p_b+p_c=1$. The point $p\equiv\frac13$ satisfies it for every instance, so the linear layer accepts every $I_F$, including unsatisfiable ones.
2. *Fixed-width local consistency is not exact.* All polymorphisms of $R_E$ are projections (Prop 5.8j). So no consistency procedure whose correctness rests on a polymorphism decides ${\rm CSP}(R_E)=\{I_F\}$. This applies to bounded width and few subpowers, and hence to every fixed-width local interpolation fixpoint of that kind.
3. *The exact layer is the cubic box condition.* Exactness (Theorem 12.19p) comes from the full generator, including the cubic term $3abc$, restricted to the box. Maximising $\Pi_F$ over $[0,1]^n$ is a nonconvex polynomial optimisation. No polynomial algorithm for it is derived here, and no lower bound is claimed.

*Proof.* The soundness and class statements are §§5, 10 and 12.18. (1) $\frac13+\frac13+\frac13=1$. (2) Prop 5.8j. (3) $\Pi_F$ is a product of non-concave cubic factors. Theorem 12.19p shows that its maximum equals one exactly on satisfiable inputs. $\square$

**Theorem 12.19r (constant interpolation gap and direct rounding).** Let $\mathrm{round}(p)_v=\mathbf 1[p_v>\frac12]$; any fixed rule for $p_v=\frac12$ will do. Then for every $p\in[0,1]^n$:
1. *Local gap.* If $\mathrm{round}(p)$ violates clause $j$, then $\widetilde E_j(p)\le\frac12$.
2. *Reconstruction.* $\Pi_F(p)>\frac12\Rightarrow\mathrm{round}(p)\models F$.
3. *Separation.* $F\in\mathrm{SAT}\Rightarrow\max_p\Pi_F=1$, and $F\in\mathrm{UNSAT}\Rightarrow\max_p\Pi_F\le\frac12$.

*Proof.*
- (1) Let $r=\mathrm{round}(p)$ on the clause $(a,b,c)$, with $r\notin\{100,010,001\}$. Then $p$ lies in the closed subcube $Q_r=\prod_v J_v$, where $J_v=[0,\frac12]$ if $r_v=0$ and $J_v=[\frac12,1]$ if $r_v=1$. The function $\widetilde E$ is multilinear, so its maximum on $Q_r$ is attained at a vertex, that is, at a point with coordinates in $\{0,\frac12,1\}$. Over all $r$ of weight $0$, $2$ or $3$ these vertices give the values $\frac12$ at $(\frac12,0,0)$, $(\frac12,\frac12,0)$ and $(1,\frac12,0)$; $\frac38$ at $(\frac12,\frac12,\frac12)$; $\frac14$ at $(1,\frac12,\frac12)$; $0$ at $(0,0,0)$, $(1,1,0)$, $(1,1,1)$; together with their permutations. The maximum is $\frac12$.
- (2) Every factor lies in $[0,1]$ (Lemma 12.19n). So $\Pi_F>\frac12$ forces every factor above $\frac12$. By (1), $\mathrm{round}(p)$ then satisfies every clause.
- (3) A witness gives $\Pi_F=1$. If $F$ is unsatisfiable, $\mathrm{round}(p)$ violates some clause $j$ for every $p$, and $\Pi_F(p)\le\widetilde E_j(p)\le\frac12$. $\square$

So exact global optimisation is not needed. Any value $\hat\mu$ with $|\hat\mu-\max\Pi_F|<\frac14$ decides $F$ by the threshold $\frac34$. Any point $p$ with $\Pi_F(p)>\frac12$ yields the witness $\mathrm{round}(p)$ after an $O(N)$ verification. To test $\Pi_F(p)>\frac12$, $O(\log m)$ bits of precision per factor suffice, after the factors equal to $1$ have been checked exactly.

**Theorem 12.19s (what the constant tolerance changes, and what the recovered mechanisms certify).**
1. *The tolerance does not lower the complexity of the gap problem.* By Theorem 12.19r, any procedure that approximates $\max\Pi_F$ within an additive error below $\frac14$ decides $L_E$. Any procedure that returns a point of value above $\frac12$ on every satisfiable input constructs witnesses. The constant gap is obtained here *without* any PCP-type amplification. So the gap version of the box problem contains $L_E$ exactly, and a constant-tolerance algorithm carries the full difficulty of the decision.
2. *Certificates of the lower side.* A point $p$ with $\Pi_F(p)>\frac12$ certifies $\max\ge\Pi_F(p)$, and it is verified in polynomial bit work. Such points are produced by every exact witness construction on the classes of §12.18 and Theorem 12.18i: a witness $x$ gives $p=x$.
3. *Certificates of the upper side.* By Theorem 12.19r(3), any sound refutation of $F$ certifies $\max\Pi_F\le\frac12$. Examples are a closure refutation, a failed augmentation, the left-kernel certificate, the Rado deficiency certificate, and a refuted T363 hull. Conversely, a certified bound $\max\Pi_F\le\frac34$ certifies that $F$ is unsatisfiable. A certified global approximation within tolerance $\frac14$ is therefore the same object as a decision with a certificate.
4. *Combined mechanisms.* The following are exact transformations of $I_F$ that preserve the value $\max\Pi_F$ up to the lift:
   - channel orthogonality (Prop 12.19g);
   - dependency compensation (Remark 12.19G′);
   - absorption (T316);
   - observation-preserving quotients (T76);
   - the system-table identities (§4.5);
   - the branching budgets of §5.12H, which give the bound $2^h\cdot\mathrm{poly}(N)$ along a binary schedule of depth $h$.

   They deliver a certified approximation in total bit work polynomial in $N$ exactly where they deliver a polynomial decision. That holds on the classes of §12.18, and on inputs whose binary schedule has depth $h=O(\log N)$ (§5.12H).
5. *Local methods give no certificate.* Coordinate ascent, gradient or interpolation iterations converge to stationary points of $\Pi_F$. A stationary value is a lower bound only. A value below $\frac34$ at a local maximum does not bound the global maximum, so it certifies nothing about unsatisfiability.

*Proof.*
- (1)–(3) follow from Theorem 12.19r.
- (4) restates the exactness and cost statements of the cited sections.
- (5) A lower bound is not an upper bound. $\square$

**The failed implication (constant tolerance).**
$$\text{constant gap }\tfrac12\text{ versus }1\ \Longrightarrow\ \text{polynomial certified approximation within }\tfrac14$$
does not follow. The tolerance removes the need for exact optimisation, but not the decision content. By Theorem 12.19s(1),(3), any certified constant-tolerance approximation is itself a certified decision procedure for $L_E$. The recovered mechanisms supply certified approximations only where they supply certified decisions.


**The failed implication (exact layer).**
$$\text{exact polynomial reduction } F\mapsto I_F\ \Longrightarrow\ L_{\rm interp}\text{ is polynomially solvable}$$
does not follow from the recovered mathematics. Every polynomially solvable interpolation layer that has been established is inexact on $L_{\rm interp}$:
- the linear layer, refuted by the point $\frac13$;
- fixed-width local consistency, by Prop 5.8j;
- affine elimination over $\mathbb F_2$, $\mathbb F_3$, which is exact only on affine classes (§§5.4, 5.8).

The exact layer is the cubic condition on the box, and for it no polynomial bound is derived. The required step is therefore not an abstract prerequisite. It is a polynomial-time procedure for the specific condition $\max_{[0,1]^n}\prod_j\widetilde E_j=1$ that goes beyond these three layers. This manuscript does not provide one.

**Conclusion.**
- *Established:*
  - the reduction $F\mapsto I_F$ is exact, deterministic, linear-size, and decodable in linear time;
  - the constant gap holds unconditionally: $\max\Pi_F=1$ on SAT, $\max\Pi_F\le\frac12$ on UNSAT (Theorem 12.19r);
  - any point with $\Pi_F(p)>\frac12$ rounds directly to a witness;
  - a certified approximation within $\frac14$ is obtained in polynomial bit work on the classes of §12.18 and on schedules of logarithmic depth (§5.12H).
- *Not established:* a certified polynomial-time approximation within $\frac14$ for all inputs. By Theorem 12.19s it would be a polynomial decision procedure for $L_E$. None is derived.

So $T(N)=O(N^k)$ is not derived, and Positive Exact-One $\in P$ and $P=NP$ are **not** claimed. If such an approximation procedure with bit work $C(N+1)^k$ were established, rounding and verification would add $O(N)$. That would give Positive Exact-One $\in P$, hence $NP\subseteq P$ by NP-completeness [Sch78], hence $P=NP$.

#### 12.19I. The constant gap inside the amortised budget of §5.12H

This subsection combines Theorem 12.19r with the charged schedules of §5.12H. The aim is to construct one point $p$ with $\Pi_F(p)>\frac12$. Throughout, $L=N+1$.

**Recovered budget.** §5.12H charges every demand, including exhausted searches, incompatible siblings and memo hits, as follows:
- *binary residual schedule:* the number of demands is $S\le V(m)=2^{m+1}-1$, so the cost is $O(L^82^m)$ indexed and $O(L^{14}2^m)$ sequential bit steps;
- *capped schedule:* with alternative depth $B=\lfloor K\log_2L\rfloor$, the cost is $O(L^{9+K})$, respectively $O(L^{15+K})$, and the schedule is complete when a successful derivation of depth $\le B$ exists;
- *power budget:* if $1+\sum_ir_i^p\le r^p$ at every expansion, the call tree has at most $r_0^p\le L^{dp}$ nodes;
- *exact reuse:* $O(L(1+D)(Q+(1+D)P))$ for $D$ distinct keys;
- *default corrections:* $O_H(L^{H+9})$ for at most $H$ exceptions.

Exactly the following events are absorbed, combined or reused:
- a product split makes the work of the factors additive, by $1+V(a)+V(b)\le V(a+b)$;
- a full-coset absorption (T316) removes a block without branching;
- an observation-preserving quotient (T76) or polar contraction (T363) replaces a demand by an equivalent smaller one, when the image and the reverse map are available;
- each distinct memo key is expanded at most once.

Every other event is a charged demand. The clock theory adds no further reduction:
- the couplings K1–K3 (T153) equate the clocks only up to polynomials;
- the balance identity of T152 places all non-structural work in the hidden term $J_t$;
- the aggregation $\prod(1-E_g^2)$ of T176 is the Boolean counterpart of $\Pi_F$, and it is a definition, not an evaluation procedure (Remark 176.1).

**Theorem 12.19t (what the threshold contributes to the schedule).**
1. *Cell structure.* Let $C(x)=\{p:\mathrm{round}(p)=x\}$. Then
$$\{p:\Pi_F(p)>\tfrac12\}\subseteq\bigcup_{x\in\mathrm{Sol}(F)}C(x).$$
   For every witness $x$, the set $\{p\in C(x):\Pi_F(p)>\frac12\}$ is nonempty and contains $x$. Moreover every point above the threshold satisfies
$$\sum_j\bigl(1-\widetilde E_j(p)\bigr)\le\sum_j-\ln\widetilde E_j(p)<\ln2.$$
   So the region above the threshold consists of neighbourhoods of the witness vertices, one cell per witness.
2. *Threshold pruning collapses to clause-local consistency.* Let $Q$ be a branch subcube. Some coordinates are fixed to $0$ or $1$, some are restricted to a rounding half-interval $[0,\frac12]$ or $[\frac12,1]$, and the rest are free in $[0,1]$. The factorwise upper bound
$$U(Q)=\prod_j\max_Q\widetilde E_j\ \ge\ \max_Q\Pi_F$$
   is computed in $O(m)$, since each factor is maximised at one of at most $27$ vertices. It satisfies $U(Q)\le\frac12$ iff some single clause has $\max_Q\widetilde E_j\le\frac12$. That happens iff the fixed coordinates and the rounding pattern of $Q$ already violate clause $j$, or leave no exactly-one completion of it. So pruning by $U(Q)\le\frac12$ refutes exactly the subcubes refuted by clause-local consistency. That is weaker than or equal to the Exact-One propagation already used as closure in Algorithm 5.10d and in §5.12G.
3. *Genuine savings.*
   - Acceptance needs only the test $\Pi_F(p)>\frac12$. After the factors equal to $1$ are checked exactly, this test needs $O(\log m)$ bits of precision per factor, followed by rounding and an $O(N)$ verification. Arithmetic on exact rational values of growing bit length is never required.
   - The local cost $Q(L)$ of a demand in §5.12H therefore includes the threshold test at $O(N\log m)$ bit steps.
   - Any point that a demand produces above the threshold ends the search at once with a witness.
4. *No reduction of the demand count.* By (2), every demand pruned by the threshold is already pruned by the closure. By (1), every point accepted by the threshold lies in the cell of a witness, so it is obtained only by a demand that has reached a witness. The number of charged demands of each schedule in §5.12H is therefore unchanged. Combining the threshold with the schedules gives the same bounds, with the local cost $Q$ containing the threshold test.

*Proof.*
- (1) Theorem 12.19r(2) gives the inclusion. A witness satisfies $\Pi_F(x)=1$. For the sum, $\Pi_F>\frac12$ gives $\sum-\ln\widetilde E_j<\ln2$, and $1-t\le-\ln t$ on $(0,1]$.
- (2) $\widetilde E_j$ is multilinear, so its maximum over the product of intervals on its three coordinates is attained at a vertex with coordinates in $\{0,\frac12,1\}$. Its value is $1$ iff a Boolean exactly-one completion exists that is compatible with the fixed values and the half-intervals. Otherwise the vertex table in the proof of Theorem 12.19r(1) gives a value $\le\frac12$. The product of the factor bounds is $\le\frac12$ iff one factor is $\le\frac12$, because all the others are $\le1$ and the remaining factors equal $1$ when no clause is locally refuted.
- (3) Theorem 12.19r. Each factor is a fixed polynomial evaluated at the given point.
- (4) follows from (1) and (2). $\square$

**Total budget of the combined procedure.** Run the binary schedule of §5.12H with the closure, absorption, quotients and threshold acceptance, under the power, capped, reuse or correction budget. Then
$$\sum_jw_j\le\begin{cases}O(L^{9+K})&\text{if a successful derivation of alternative depth }\le K\log_2L\text{ exists},\\ O(L^{dp}Q(L))&\text{if the power inequality holds with }r_0\le L^d,\\ O(L(1+D)(Q+(1+D)P))&\text{for }D\text{ distinct keys},\\ O_H(L^{H+9})&\text{if }H\text{ default corrections suffice},\end{cases}$$
plus $O(N)$ for rounding and verification. In every case the bound holds unconditionally on all inputs where the stated parameter holds. In the worst case the bound is $O(L^82^m)$.

**The failed implication.** The combination does not give a uniform bound $\sum_jw_j\le C(N+1)^k$. The threshold reduces precision and accepts at once, but it removes no demand, by Theorem 12.19t(2) and (4). Thus the gap theorem changes the local cost and not the size of the demand tree. The size of the demand tree is the quantity that §5.12H, *Remaining implication*, leaves without a uniform bound: the depth $K$, the power inequality, $D$ or $H$. No such bound follows from Theorem 12.19r, T152, T153, T176, T76, T316 or T363, and none is claimed.

**Conclusion.** The constant gap is preserved, and it is now fully charged inside the budgets of §5.12H. Its concrete savings are the following:
- acceptance by an $O(\log m)$-bit threshold test;
- direct rounding to a witness;
- the identification of threshold pruning with clause-local consistency.

The total work is polynomial under each budget parameter of §5.12H, with the exponents displayed above. A uniform polynomial bound for every satisfiable input is not derived. So Positive Exact-One $\in P$ and $P=NP$ are **not** claimed.

## 13. Relation to established mathematics and conclusions

Hypergraphs, relational joins and variable elimination are established mathematical tools. The adaptive-width approach to CSPs [Marx11], functional aggregate queries and InsideOut [AKNR16], and algebraic model counting [KVR17] already provide broad frameworks for decomposition, elimination and semiring evaluation. Knowledge compilation explicitly separates representation succinctness from supported queries and transformations [DM02]. The novelty to be evaluated here is not the existence of hypergraphs or these classical operations, but the particular integration of the universal support-overlap theorem, the exact graph-to-algebra separator, the constructive separation families, and the nonlinear and syndrome compensation identities. These are stated with explicit proofs and defined restrictions.

The Fourier formulas connect to classical code duality and normal factor graphs [MW63, For01, For11]; the algebraic separator is a rank-connectivity function, not an unrelated width notion. The Fibonacci term is the elementary deterministic subspace-SAT branching recurrence [AG21, AG22], not a new best branching constant. In the conventional original-variable parameter, Byskov, Madsen and Skjernaa [BMS03] and Wahlström [Wah07] give stronger exact-satisfiability time bounds than the illustrative $O^*(\varphi^{n/2})$ estimate of §6.3. We do not claim a new best general exact-SAT running time. Linear and nonlinear re-embedding have established algebraic antecedents, including separating-indeterminate algorithms [AKL25]. The additional condition studied in §9 is the precise polar criterion for degree preservation, its product-factor closure and its all-direction search. Matching, parity solving and 2-SAT remain classical algorithms; they are used here to construct witnesses on families whose alternate representations are large. We make no general priority claim for the individual algebraic identities or for the conditional-expectation technique. The one-hole and multiway syndrome theorems are fully stated and proved here; establishing their bibliographic originality requires a more specific comparison with additive combinatorics and decoding literature.

The matching extension has a direct connection to even delta-matroid edge CSP [KKR17]. Its explicit ternary matching gadgets and the pinned Exact-One parity encoding are given here to make the constructive reduction and reverse lift transparent, not as a claim to have established a new tractability dichotomy. The allowed-edge hull argument refines the binary affine-hull analysis of the original regular bipartite family. The modular OR comparison uses the precise scope of Lichter and Pago [LP25]: their limitations are preserved, and their own cohomological solver is acknowledged.

The simultaneous separation in Theorem 11.11 strengthens the earlier comparisons by establishing the stated properties on a single input family. The binary-clause projection and implication-graph algorithm are classical [APT79]; the proofs in §§11.15–11.16 state their constructive application to graph substitution, exact boundary retention and the mixed affine/binary-clause presentation explicitly. No priority claim is made for elementary projection closure.

The distinction from lower-bound research is substantive. An exponential compilation lower bound for a specified language and representation remains an important theorem. It does not entail an exponential cost to write one satisfying assignment of every instance in its witness family. Conversely, an example with a cheap witness does not give a procedure for all instances. The constructive framework separates these implications and provides exact ways to move between representations, including operations that neither preserve a complete solution list nor attempt to derive every universally valid consequence.

The mathematical results have a common organising principle: **structural complexity is not computational necessity**. The Universal Blow-Up Theorem shows that overlap can be unavoidable in every linear spanning representation. The separator theorem relates that geometry to the exact algebraic interaction between subsystems. The expander and affine-cover families prove that some complete interfaces are exponentially large even where a witness is immediate. The exact phase, Fourier and tensor identities replace selected expensive representations by equivalent computations. The contraction and syndrome theorems add constructive mechanisms that preserve satisfiability and supply explicit inverse maps. The fixed-space witness theorem shows that reconstruction need not increase the exponent of an exact evaluator or repeatedly enter discarded refutation branches.

Theorem 12.12 and Corollary 12.12a collect equivalent formulations of the positive resolution and distinguish them from sufficient conditions on a fixed architecture. These equivalences are established independently of the truth of their equivalent premises. The absence of a completed derivation of the class equality in this paper does not refute the established component theorems or show that no different composition of them could establish the equality.

Sections 5.12F–I connect arbitrary Positive Exact-One inputs to deterministic Morpher reconstruction. The implemented support stream uses full-coset absorption, observation-preserving quotients, rank-additive factorisation, shared bases, affine consequences of the quadratic phases and reverse lifts. The binary full-coset schedule of §5.12H gives an exact alternative using at most $2^{m+1}-1$ demands, all charged from the original input. Independent products add their demands. A budget of $B$ alternative steps per path gives $O((N+1)2^B)$ demands, and the power-budget and default-correction arguments show how even linearly many commitments can be compatible with polynomial total work. Section 5.12I absorbs whole RGB groups on their target-relevant affine windows, reconstructs the omitted ports, and tests joint coverage on two affine charts before generating alternatives. Its executed-work inequality charges candidate discovery, dyadic arithmetic, unsuccessful searches and reconstruction. A uniform input-length polynomial bound on the accumulated positive excess of the actual coupled forks before the first verified witness remains open for this schedule.

Section 5.12K gives a second exact executable policy. Incidence-driven RGB interpolation and codimension-one affine repair complete within polynomial work. Shared field contraction follows when that prefix cannot construct a witness. The virtual blow-up size contributes no exponential cost under the representative lift, and an affine phase guard suppresses entire incompatible products. The delayed parity family proves a superpolynomial intermediate for this field policy on explicit satisfiable inputs. The unresolved implication is the existence of one deterministic witness policy with a fixed input-length polynomial bound on its entire successful computation for every satisfiable instance. Theorem 12.9 turns such a bound into a total deterministic polynomial-time decider for Positive Exact-One. Its established NP-completeness would then imply $P=NP$.

The forest-corrected fibre certificate of Theorem 10.8 strengthens the first-order bound by the classical forest inequality; its construction uses exact conditional expectations. The target-restricted recurrence and rank-sensitive Fourier join of Theorems 10.12–10.13 provide an explicit constructive hierarchy on the syndrome representation. The hybrid result (Theorem 10.15) integrates these mechanisms into the same witness pipeline as the earlier local evaluators, with Corollary 12.1b charging the cheaper complete execution. The algebraic bounds are not independent claims of bibliographic priority for the forest inequality, Walsh convolution or linear quotient identities. The census characterisations in §12.15 distinguish the historical exponential-linear classes from the modern polynomial-exponent classes. These results strengthen the paper without inferring an unconditional class collapse from their conditional applications. Theorems 12.9b–12.9d prove the least-inductive-relation property and unconditional step bounds for three observation domains. Corollary 12.9e connects their progress budgets to the actual anti-join search and update costs; polynomiality of those costs is a separate premise, not a consequence of stabilisation. Corollary 12.9f establishes that premise directly for explicitly affine transition relations over a fixed finite field, by extracting violating edges with Gaussian elimination. The exact characteristic and prime-power controls show why the integral domain may retain information lost by field hulls.

### 13.1. Formal verification, computational validation and mathematical discovery

The formal and executable components of this research serve different mathematical purposes. The Lean 4 developments, using Mathlib, check formal propositions and their proofs; the Rust implementations and the small historical Python checkers evaluate concrete finite instances. Neither replaces the mathematical exposition above. Their particular value is that they can expose an incorrect identity, an unnecessarily strong hypothesis, or a mismatch between a mathematical cost estimate and the operations actually performed.

#### Formal proof methodology

The relevant distinction is between a human-readable mathematical argument and a proof object accepted by a trusted formal kernel. The underlying capabilities are not specific to Lean; other proof assistants, including Rocq (formerly Coq), Isabelle and Agda, provide related facilities.

| Facility | Mathematical role | Scope and limitation |
|---|---|---|
| Kernel checking | Checks the inference steps of an elaborated formal proof. | Establishes the formal proposition relative to the trusted foundations, not automatically its correspondence with an informal theorem. |
| Dependency inspection (`#print axioms`) | Exposes the axioms on which a named declaration depends. | The reported use of `propext`, `Classical.choice` and `Quot.sound` is consistent with the usual Lean foundations; hypotheses in the statement remain hypotheses and are not listed as axioms. |
| Elimination of proof placeholders (`sorry`) | Prevents admitted proof obligations from being mistaken for derivations. | Absence of the token in one file is not by itself a dependency audit; imported declarations and their axioms must also be considered. |
| Certified finite evaluation (`decide`) | Can establish a decidable finite proposition by kernel-checkable computation. | A proof of one finite proposition is not a theorem about an unbounded family unless a separate mathematical argument supplies that generalisation. |
| Termination checking | Validates well-founded recursive definitions, for example by a decreasing natural-number measure. | Termination does not imply a polynomial bound, and a noncomputable definition is not thereby an executable algorithm. |
| Explicit hypotheses and algebraic libraries | Makes assumptions, types, domains and dependency relations precise; supports verified reasoning about modules, fields and finite sums. | Does not establish that the hypotheses hold for a particular input or that constructing their witnesses is efficient. |

For this research, formalisation has been particularly useful in separating a statement about all modules or finite index families from a statement about a specific representation of Positive Exact-One. The shared-direction criterion is valid over arbitrary modules over $\mathbb Z/2$; in particular, independence of the direction vectors is not required. Its grouped counterpart retains the exact obstruction in each group. The resulting constructive algorithms are proved above, with their own finite-dimensional matrix and bit-cost analyses. The formal algebraic equivalence should not be confused with formal verification of the full implementation or its running time.

The historical verification record also identifies formal developments for the polar substitution identity, the product-preserving contraction and rank laws, maximal packing and bounded-rank linearisation, greedy independent-transversal reduction, certified and conditional repair directions, and the explicit selector branch. The reported verification of these components is evidence concerning the corresponding formal statements; the mathematical content is developed directly in this paper. It does not certify every subsequent extension, in particular the stronger complete transversal procedure, the new compensation identities, or every explicit Landau estimate. No new Lean build is claimed here.

The exchange theory of §10.5b is formally verified in `PNP_Exchange.lean`, with no `sorry` and only the axioms `propext`, `Classical.choice` and `Quot.sound`:
- `consistent_iff_homogeneous` (Lemma 10.6d, over an arbitrary field);
- `maximal_avoiding_is_hyperplane` and `exists_maximal_avoiding` (Theorem 10.6e);
- `exchange_criterion` (Lemma 10.6f);
- `contraction_preserves` (Lemma 10.6g);
- `circuit_hit` (Lemma 10.6h);
- `search_sound`, `search_complete` and `hdist_flip` (Theorem 10.6i, including the exact unit decrease of the distance).

The cost bounds and the composition in Corollary 10.6j are proved in the text.

The conflict compensation of §10.5c is formally verified in `PNP_ConflictCompensation.lean`, with no `sorry` and only the standard axioms:
- `packing_bound` (Theorem 10.6k);
- `forced_exclusion` and `forced_iff_quotient` (Lemma 10.6l);
- `first_difference` and `branches_disjoint` (Theorem 10.6m: partition into branches);
- `essential_exchange` (Lemma 10.6n, the interchange property);
- `components_conjunctive` (Theorem 10.6o, two-group case; the case of $s$ groups follows by induction in the text).

The coloop characterisation in Lemma 10.6n, the node and work bounds and Corollary 10.6p are proved in the text. The experiment of §10.5c is in `checks/conflict/` (`run-2026-12-06.out`).

The recursive algebraic exchange of §11.9a is formally verified in `PNP_RecursiveExchange.lean`, with no `sorry` and only the standard axioms:
- `line_realised` and `line_component_exact` (Lemma 11.5b);
- `closed_is_span` (Definition 11.5c, the disjoint-cycle certificate);
- `quotient_absorb` (Theorem 11.5d, item 1).

The graph-theoretic steps rest on Theorem 11.4 and Corollary 11.5 and are proved in the text. The brute-force check is in `checks/recexchange/` (`run-2026-12-06.out`).

The certificate transport of §5.5 is formally verified in `PNP_CertificateTransport.lean`, with no `sorry` and only the standard axioms:
- `transport_hom` (Theorem 5.5c);
- `pivot_lift` and `certificate_pivot_lift` (Theorem 5.5d);
- `recombination` (Theorem 5.5f);
- `shift_formula` and `polar_pullback` (Theorem 5.5g);
- `selector_projection` (Theorem 5.5h).

The degree, size and cost bounds and Corollary 5.5i are proved in the text. The exact symbolic check is in `checks/certtransport/` (`run-2026-12-06.out`).

The generator-weighted degrees of §5.5 are formally verified in `PNP_WeightedCertificates.lean`, with no `sorry` and only the standard axioms:
- `weighted_lift`: the weighted lift with its identity and degree bound (Theorem 5.5k);
- `weighted_down`: the downward transport with retained weights (Theorem 5.5l(2));
- `wdeg_mono` and `wdeg_shift`: the sharp relation $D^{\rm ord}\le D^w\le D^{\rm ord}+\delta$;
- `sharp_two`: the gap $\delta=2$ is attained.

The computation is in `checks/weightedcert/` (`run-2026-12-06.out`).

The compressed elimination of §5.7 is formally verified in `PNP_CompressedElimination.lean`, with no `sorry` and only the standard axioms:
- `elim_dir`, `elim_dir_inv` and `elim_witness`: elimination of one feature direction, its invariance and the witness;
- `elim_dirs`: simultaneous elimination of a span of directions, the operator $\mathcal A_C$;
- `structures_add`: the linear structures form a subspace;
- `sum_of_ideals`: sums of ideals are concatenations of factor lists.

The Fourier characterisation and the minimality of Theorem 5.7d, and the circuit identity of Theorem 5.7g, are proved in the text. The computation is in `checks/compressedelim/` (`run-2026-12-06.out`).

The bidirectional composition and graded transport of §5.8 are formally verified in `PNP_BidirectionalCertificates.lean`, with no `sorry` and only the standard axioms:
- `learn`, `combine` and `tree_refutes` cover the learned consequence, the complementary composition and commitment trees (Theorem 5.8n(1)–(3));
- `compose_explicit` and `deg_branch` give the explicit multipliers with Boolean axioms and the degree bound $+1$ per level;
- `t_idem` shows that homogenised affine forms satisfy the Rees relation (Proposition 5.8c).

Theorems 5.8b, 5.8d–5.8g, 5.8i, 5.8k, 5.8m and 5.8o are proved in the text. The rectangle theorem 5.8e is checked by `checks/rankelim/` (Rust), with no deviation on any final cut.

The exchange theorem and the search step of §5.10 are formally verified in `PNP_UniversalAugmentation.lean`, with no `sorry` and only the standard axioms:
- `exchange_valid`, `exchange_preserves` and `exchange_gains` prove Theorem 5.10b;
- `search_step` gives the inductive step of Theorem 5.10e(2).

Lemma 5.10c, Theorems 5.10e–5.10i and Corollary 5.10j are proved in the text. `checks/uaug/` (Rust, splitmix64) implements Algorithm 5.10f. It covers:
- the exhaustive dataset of 7,614 instances;
- 500 random and planted instances;
- 102 historical adversarial instances: 34 SAC$_1$ counterexamples, 60 r13c instances, the Prism family, `read2` and `r13-n150-m97-2`.

There is no deviation. The outputs are `run-random-L1.out`, `run-random-L2.out`, `run-dataset.out`, `run-adv-L1.out`, `run-adv-L1-large.out` and `run-adv-L2.out`.

The rank elimination, signature pruning and selection of §5.9 are formally verified in `PNP_RankSignatureSelection.lean`, with no `sorry` and only the standard axioms:
- `consistent_iff_no_left_kernel` is the exact rank/left-kernel criterion over any field (Theorem 5.9b(1),(3));
- `collision_discard_larger` and `density_truncation` give the soundness of collision pruning and of truncation to $p$ candidates (Theorems 5.9i, 5.9j);
- `selman_descent` shows that a selector preserves satisfiability along the self-reduction (Theorem 5.9l).

Theorems 5.9c, 5.9e, 5.9m, 5.9n and Proposition 5.9f are proved in the text. `checks/ranksig/` (Rust, splitmix64) runs the rank criterion with witness reconstruction (420 decisions) and the collision-pruned left-set search (360 runs) against brute force and DPLL, with no deviation.

The Gröbner-free elimination of §5.6 is formally verified in `PNP_GroebnerElimination.lean`, with no `sorry` and only the standard axioms:
- `inter_idem`: intersection of idempotent principal ideals;
- `idem_unique`: canonical idempotent generator, the reuse key;
- `span_pair_or` and `span_or_list`: every finitely generated ideal of a Boolean ring is generated by the OR of its generators;
- `elim_inter` and `elim_principal`: elimination equals intersection by CRT splitting;
- `selector_idem`: the idempotent selector identity;
- `cert_product`: the certificate product;
- `normal_form`: the normal form without a Gröbner basis.

The recovered elimination results are in the Lean files `C_T141`, `T277_GeneralElimination`, `T278_AggregatedElimination`, `T279_EliminationFramework`, `T281_FactorizedElimination`, `T282_DepthIsExact` and `T283_SharedDAG`. The bucket bounds of Theorem 5.6f are proved in the text. The computation is in `checks/groebelim/` (`run-2026-12-06.out`).

#### Formal counterexamples as constructive research results

Formal methods have an equally important negative role. They distinguish the failure of a particular operator from the failure of the general mathematical architecture. Three examples illustrate this distinction.

First, hull closure need not survive a degree-preserving polar contraction. The concrete product system $p(1+u)=0$, $(p+v)u=0$, $(p+u+1)v=0$ has no nonzero affine combination of its generators. The pivot $p+uv=0$ nevertheless gives the new affine consequence $v=0$ after substitution. This is the reason for the renewed affine closure in the recursive cycle, rather than an assumption that the first closure persists.

Second, sound rules that derive only implied affine equations cannot add new affine information once the current space equals the affine hull of the nonempty solution set. This is a limitation of that consequence language, not a limitation of equisatisfiable nonlinear reduction, constructive sections, matching or other representations. The counterexamples and complementary mechanisms in Section 11 exhibit the distinction explicitly.

Third, the raw syntactic substitution construction discussed in the cost analysis has exponential distinct-subterm growth even on disjoint Exact-One clauses. Its lower bound of at least $8^m$ distinct fully substituted expressions concerns that construction. The very same instances admit immediate witnesses and a product count of $3^m$. A formal refutation of an implementation-specific size conjecture therefore strengthens the structural-versus-computational separation, without refuting the broader possibility of an efficient evolutionary algorithm.

#### The formal reconstruction–cost bridge

The two principal ingredients of the bridge are the exact projection and lift identity, and the amortised telescoping inequality developed in Section 12. The supplied formal bridge contains declarations for composition of sound and complete certified steps, the Boolean projection identity and the cost inequality together with its converse. The formal hypothesis states that a certified reduction is available outside the terminal class and strictly decreases a natural-number measure; the corresponding induction theorem establishes correctness of the recursive composition.

For clarity, suppose a terminal solver is sound and complete on a recognised terminal class, and a certified reduction and lift are available outside that class. If each such reduction decreases a natural-number measure $\mu$, the recursively defined composition terminates. Charging a constant $Q$ per reduction-and-lift and $C$ for the terminal call, induction gives

$$T_{\mathrm{abstract}}(F)\le C+Q\mu(F).$$

This conclusion is a theorem under the stated assumptions. The supplied Lean definition `run` is explicitly noncomputable and the two charges are parameters of the cost accounting, not measured machine instructions. For an actual polynomial-time result, one must justify executable selection and recognition, the real cost of each reduction and lift, the terminal solve, and an independent uniform bound on the measure. More generally, the amortised inequality permits nonuniform local charges compensated by a potential whose initial value is independently bounded. Its converse with the potential equal to the remaining work establishes why a mere existence assertion about a potential cannot provide an independent complexity proof.

The measure-decreasing route is treated in Section 12.8. The correctness and abstract cost conclusion are established conditionally. Certified rank progress is a sufficient route through a particular rank-restriction architecture, not a logically necessary condition for $\mathrm P=\mathrm{NP}$; neither its equivalence to general polynomial residual evaluation nor its unconditional validity follows from the formal bridge. Other constructive mechanisms remain admissible. A proof assistant makes this distinction explicit without predetermining the mathematical route to a resolution.

#### Finite executable validation

The historical record supplied with the research reports the following comparisons. These runs are distinguished from the proofs in the main text and from any newly performed experiment; none was repeated during this integration.

| Tested construction | Reported finite population | Reported outcome |
|---|---|---|
| Mixed shared-direction reconstruction | 200,000 random syndrome instances, with small syndrome spaces | 128,454 feasible; agreement with exhaustive search and validity of every returned witness. |
| Twin-family counting identity $(5^q+1)/2$ | Exhaustive checks for $1\le q\le5$ | Agreement with the formula. |
| Polynomial-space port fixing | 3,000 random instances, $k\le5$, at most six blocks | 1,974 feasible, no reported disagreement, all returned witnesses checked. |
| Shared-direction full-or-one-hole characterisation | 4,000 random cases | No reported disagreement. |
| Plane compensation | 2,000 random cases | No reported disagreement. |

The comparison procedure itself initially contained two reported implementation errors: a duplicated base offset and an incorrect difference vector. Their detection illustrates the role of an independent exhaustive reference on small instances. A disagreement can disprove a proposed general formula if the finite counterexample and its verification are correct; agreement on finitely many cases does not establish a general theorem.

These observations support the development process rather than serve as additional mathematical premises. In particular, the explicit operation-count analyses, the polynomial-space Fourier reconstruction, the full affine-or-one-hole characterisation, plane absorption closure, mixed core-to-preimage composition and constructive affine gluing must be assessed through their stated proofs. The previous formal verification of a related algebraic identity does not automatically transfer to these stronger algorithmic claims. The combined methodology is therefore a means of making mathematical claims more precise, detecting errors before they propagate and keeping constructive correctness, actual resource bounds and empirical validation distinct.

#### Additional finite checks of the consolidated manuscript (6 December 2026)

A separately supplied deterministic spot-check script (`pnp001_spotchecks.py`, fixed random seed 20261206) reports 47 successful checks and no failures. The accompanying result log covers finite instances and examples, including 900 sampled spanning families on five small graphs over three finite fields (Theorem 2.2), 6,000 sampled incidence-compressed systems (Theorems 3.2 and 3.3), complete ternary-clause-system tables for four, five and six variables (Theorems 4.9–4.10b), 1,500 sampled paired-port systems (Theorems 6.1 and 6.2 and Lemma 6.5a), 1,200 sampled packing systems (Proposition 9.12 and Theorems 9.13–9.14), the one-hole and shared-direction examples, and the matching and parity gadgets. These are grouped checks; 47 is the number of reported test outcomes, not the number of individual instances or formally proved theorems. The script and result log were supplied with the review; these runs were not independently repeated during this editorial revision. A prior test-script error concerning Theorem 2.2 was corrected by the reviewer. Agreement on these finite instances does not establish a general theorem, a universal polynomial-time bound, or a resolution of P versus NP.

### 13.2. Related work on constructive compensation, algebraic interfaces and reconstruction

The following comparisons concern the precise constructions proved in this article, rather than a proposed priority claim for all of their ingredients. The bibliographic comparison uses the cited publisher records and accessible author abstracts; it is not an exhaustive theorem-by-theorem priority survey of the full related literature.

**Probability of a union and constructive saturation.** The forest correction in Theorem 10.8 is the spanning-tree upper bound of Hunter [Hun76], including its maximum-weight selection principle. It is not a newly discovered probability inequality. The conditional-expectation reconstruction is also an established derandomisation method, with Raghavan [Rag88] providing an important algorithmic precedent. The specific application developed here is to affine fibres of a finite binary syndrome map: single and paired hole probabilities are computed by rank and consistency, a target-independent surjectivity test certifies an entire attainable affine coset, and the same certificate supplies a constructive section. Example 10.9 demonstrates a strict improvement over the global first-order certificate for this representation. It does not show strict dominance over all methods based on subgroup absorption. The two-coset compensation law in Lemma 10.10 follows from exact fibre cardinality; it belongs to the general setting of finite-group sumsets, for which classical sumset inequalities and periodicity theory are relevant. The present proof provides local witnesses, not merely a cardinality estimate.

**Algebraic decompositions and minimal interfaces.** The subspace arrangement in §10.9 is exactly of the type considered by Jeong, Kim and Oum [JKO21]: the width of a cut is the dimension of the intersection of the sums of subspaces on opposite sides. Thus the rank formula for $b_X$ is a standard connectivity quantity. Hliněný [Hli05] and Oum and Seymour [OS06] give earlier algorithms for constructing or approximating branch decompositions of representable matroids; Kashyap [Kas09] develops minimal tree realisations of linear codes. These works distinguish intrinsic boundary-state requirements for the linear realisation from the complexity of performing a particular decision or reconstruction task. Our additional nonlinear attainable-set restriction, symbolic affine and punctured-affine sections, and explicit witness lift must be accounted for separately. A minimal linear state space is not necessarily a minimal representation for the nonlinear feasibility query.

**Corollary 13.1 (End-to-end fixed-width syndrome reconstruction).** Fix a nonnegative integer $b$ and work over $\mathbb F_2$. For the explicitly given, translated three-point, full-coset or nonempty one-hole syndrome blocks of §10.9, there is a deterministic polynomial-time procedure that either reports that the subspace arrangement has no branch decomposition of width at most $b$, or, if such a decomposition exists, decides feasibility and constructs one witness when feasible. Empty blocks imply infeasibility and can be handled directly.

*Proof.* Form each direction subspace as the span of the translated allowed set, not necessarily the direction of the originally supplied ambient coset: in particular, a nonempty one-hole line is a singleton, whose translated span is zero. For a one-hole coset of dimension at least two the affine hull remains the full coset. A full coset and an explicit three-point set are handled by their basis or direct elimination. Use the fixed-parameter subspace-arrangement algorithm of [JKO21] with parameter $b$ to obtain a subcubic decomposition of width at most $b$ or to report its nonexistence. Root the tree by subdividing one edge; the root compatibility space is the target singleton. This preserves the cut widths. A one-block membership test and its lift are polynomial for the three allowed block descriptions. Theorem 10.12 and Corollary 10.14 then give exact evaluation and reconstruction with tabular work $O^*(2^{3b/2})$. If the decomposition construction has cost $f(b)N^{O(1)}$, the full work is bounded by $f(b)N^{O(1)}+O^*(2^{3b/2})$, which is polynomial for fixed $b$. The zero- and one-block cases are decided directly. The negative report concerns only the decomposition, not satisfiability. ∎

The distinction between fixed $b$ and $b=O(\log N)$ is material: the latter ensures polynomial tabular work, but the parameter dependence of the decomposition algorithm must also be charged. An arbitrary fixed-parameter running time does not establish a uniform polynomial construction at logarithmic width. This corollary does not require the user to supply a tree for the fixed-width class; it makes no assertion of universal small width.

**Transform-based joins and representative states.** Fourier acceleration of dynamic-programming joins is established literature; van Rooij [vR20, vR21] describes transform-based and mixed convolution techniques. Forney and Vontobel [FV11] treat transformations of normal factor graphs and partition functions. Theorem 10.13 specialises the convolution principle to two affine compatibility spaces: only their shared direction space is transformed, and only coset pairs relevant to the parent need be visited. The expression $e_X=\min(b_0-j+k,b_1+b_2-k)$ and the bound $3b/2$ are comparisons with the naive pair-enumeration algorithm on this same syndrome representation. They are not asserted to improve every previously published decomposition or convolution algorithm. The exact integer arithmetic and witness lift are included in the theorem.

Bodlaender, Cygan, Kratsch and Nederlof [BCKN15] develop rank-based representative partial solutions for connectivity problems. That work motivates the distinction between preserving all boundary values and preserving the existence of a completion. In the present exact additive interface, a useful elementary limit is immediate: if a subset $R\subseteq D_X$ is required to preserve completion against every singleton outside contribution $\{t-y\}$, for every $y\in D_X$, then $R=D_X$. Indeed, the equality $r+(t-y)=t$ forces $r=y$. A list of representatives with that unrestricted requirement cannot discard any distinct attainable value. This does not preclude a succinct symbolic representation of $D_X$, nor compression for a restricted family of outside completions. The affine sections of §10.11 exploit precisely this distinction; their size and constructive work are not inferred from the rank of an unrestricted equality-compatibility table.

**Polar rank and matroid parity.** The relation between skew-symmetric rank and linear matroid parity goes back to Lovász [Lov80]; deterministic polynomial algorithms for weighted linear matroid parity are available from Iwata and Kobayashi [IK22]. The binary Pfaffian identity in §9.8 explicitly treats the Boolean choice of coefficients and its connection to the product-factor packing. The bounded-rank linearisation also belongs in the literature of spaces of bounded-rank symmetric and alternating matrices; the dimension and classification theorems of de Seguins Pazzis [dSP16] provide close context, but do not by themselves prove the constructive simultaneous-isotropy assertion used here. The exact hypotheses and finite-field treatment in our proof remain essential.

Hamada and Iwata's preprint of 2 October 2026 [HI26] announces a deterministic shortest-augmenting-path algorithm for linear matroid parity, with time bounds $O(n_g r_g^2\log r_g)$ and $O(n_g r_g^2)$ using fast matrix multiplication, where $n_g$ is ground-set size and $r_g$ matroid rank. These are the bounds reported in the authors' abstract; we do not independently verify their arithmetic model or transfer them to the complete bit complexity of our algorithm. This development is relevant to implementation of the maximum-packing primitive, not to the subsequent nonlinear choice of feasible factor values. No running-time improvement from this preprint is assumed in our theorems. In particular, polynomial computation of a maximum packing is not a general polynomial algorithm for selecting one consistent option per defect.

**Density, uniformity and complexity transfer.** Hartmanis, Immerman and Sewelson [HIS85] establish the historical census characterisation in the exponential-linear classes $E$ and $NE$. Section 12.15 derives the polynomial-exponent counterpart $EXP=NEXP\iff NP\cap SPARSE\subseteq QP$ by the explicit short-query census and padding argument. Its bibliographic priority remains unestablished. Mahaney [Mah82] resolves the sparse many-one completeness question; Kadin [Kad89] proves that a sparse Turing-complete NP language would force $PH\subseteq P^{NP[O(\log n)]}$. These results distinguish the fixed sparse-oracle hypothesis from ordinary polynomial-size descriptions or symbolic compression of an individual instance. Neither a small per-instance quotient nor the existence of a compact certificate establishes such an oracle. The constructive reconstruction and the conditional density-transfer route are logically distinct.

**Inductive completion and abstract domains.** Karr [Kar76] and Cousot and Halbwachs [CH78] are classical antecedents of affine invariant inference. The product construction belongs to the abstract-interpretation framework of Cousot and Cousot [CC79]; Cousot, Cousot and Mauborgne [CCM11] explicitly study reductions and exchange of observations between algebraic and logical domains. The finite-profile and mixed-field constructions of Theorems 12.9b–12.9c are concrete finite-height domains with an exact count of strict enlargements. Their leastness is relative to the chosen observation language and must not be interpreted as exact reachability in general. Corollary 12.9f gives an executable affine-relation anti-join and connects this classical invariant method to the compressed transition dynamics of §7.5. Granger [Gra91] and Müller-Olm and Seidl [MS07] give the context of congruence and modular affine analysis, particularly the difference between fields and rings of prime-power characteristic. Kannan and Bachem [KB79] establish polynomial binary complexity of Hermite and Smith normal forms, justifying the stated explicit integer-lattice membership operations. The index-bound proof in Theorem 12.9d is supplied in full, including the augmentation by later rank-increasing generators. These references motivate and justify the corresponding ingredients, but do not by themselves establish completeness of these domains for arbitrary nonlinear satisfiability or a general efficient anti-join implementation.

**Position of the contributions.** The principal combination investigated in this article consists of exact attainable relations, certified sections for symbolic compensation, rank-sensitive evaluation of the surviving nonlinear interfaces, and charged reconstruction in the original instance. Classical results are used within their respective scopes. This yields concrete algorithms and separations on the stated classes; a general result about the worst-case running time of all Positive Exact-One instances does not follow from these literature connections. The additional comparison and the fixed-width corollary do not require a new experiment or a class-collapse assumption.

### Author contribution and verification scope

The conceptual research direction, Universal Blow-Up construction, evolutionary hypergraph architecture and research objectives originate in the project led by Björn Tonn. The expanded mathematical presentation and additional derivations were prepared with AI assistance for author review. This document contains mathematical proofs rather than treating internal research reports as proof citations. The formal verification added in §5.12F covers the clause-to-support identity and witness correctness. The paper has no claim of peer review or independent publication acceptance. The mathematical statements and proofs are included in this single paper; no separate comparison file is a premise of any theorem. Historical formal and finite checks are not substituted for general proofs. The Lean check for §5.12F compiled the new proof and its fibre-endpoint dependency. Earlier consolidation results retain their recorded verification scope. The three self-completion theorems in §12.14a and their charged-cost corollaries are stated and proved in the text, including the rank-augmentation argument for integral lattices and the explicit affine-transition anti-join algorithm. The final literature integration checks the relevant bibliographic records and available abstracts or author summaries; not every cited full text has been independently re-read. The historical completion bounds are not claimed to have been newly formalised in Lean. The mixed streaming derivation, forest-corrected fibre saturation, target-restricted hierarchy, rank-sensitive Fourier joins and the new hybrid composition are paper proofs; no new Lean kernel verification or computational experiment was performed for these additions. The supplied technical verification record reports that the single and grouped shared-direction equivalences were compiled in Lean 4 with Mathlib, without `sorry`; the full/one-hole attainable-set characterisation, plane closure, streaming port fixing, core-to-preimage composition and affine gluing extensions are paper proofs. The source also reports finite checks, not used as premises of these theorems. Those compilation and experiment records were not independently reproduced for this paper. Bibliographic and historical formal-verification claims are limited to the scope explicitly stated; the consolidation does not constitute a fresh line-by-line re-verification of every historical result.

## References


[Sch78] T. J. Schaefer, *The complexity of satisfiability problems*, STOC 1978, 216–226. [doi:10.1145/800133.804350](https://doi.org/10.1145/800133.804350).

[Cook] S. A. Cook, *The P versus NP Problem*, Clay Mathematics Institute, official problem description. [official problem description](https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf).

[MSS15] A. Marcus, D. A. Spielman and N. Srivastava, *Interlacing families I: Bipartite Ramanujan graphs of all degrees*, Annals of Mathematics 182 (2015), 307–325. <https://annals.math.princeton.edu/2015/182-1/p07>.

[BMS03] J. M. Byskov, B. A. Madsen and B. Skjernaa, *New Algorithms for Exact Satisfiability*, BRICS Report Series RS-03-30 (2003). <https://www.brics.dk/RS/03/30/index.html>.

[Wah07] M. Wahlström, *Algorithms, measures and upper bounds for satisfiability and related problems*, doctoral dissertation, Linköping University, Linköping Studies in Science and Technology, Dissertations 1079 (2007). <https://urn.kb.se/resolve?urn=urn:nbn:se:liu:diva-8714>.

[AB09] S. Arora and B. Barak, *Computational Complexity: A Modern Approach*, Cambridge University Press (2009), Chapters 2–5.

[MW63] F. J. MacWilliams, *A theorem on the distribution of weights in a systematic code*, Bell System Technical Journal 42, 79–94 (1963). Historical source for the code-duality identity; the identity used here is proved directly in Theorem 6.1.

[For01] G. D. Forney Jr., *Codes on graphs: Normal realizations*, IEEE Transactions on Information Theory 47, 520–548 (2001). [doi:10.1109/18.910573](https://doi.org/10.1109/18.910573).

[For11] G. D. Forney Jr., *Codes on graphs: Duality and MacWilliams identities*, IEEE Transactions on Information Theory 57, 1382–1397 (2011). [arXiv:0911.5508](https://arxiv.org/abs/0911.5508).

[Kas08] N. Kashyap, *A decomposition theory for binary linear codes*, IEEE Transactions on Information Theory 54 (2008). [arXiv:cs/0611028](https://arxiv.org/abs/cs/0611028).

[RS91] N. Robertson and P. D. Seymour, *Graph minors. X. Obstructions to tree-decomposition*, Journal of Combinatorial Theory, Series B 52(2), 153–190 (1991), (5.1). [doi:10.1016/0095-8956(91)90061-N](https://doi.org/10.1016/0095-8956(91)90061-N).

[JKO21] J. Jeong, E. J. Kim and S.-i. Oum, *Finding branch-decompositions of matroids, hypergraphs, and more*, SIAM Journal on Discrete Mathematics 35(4), 2544–2617 (2021). [doi:10.1137/19M1285895](https://doi.org/10.1137/19M1285895).

[AG21] V. Arvind and V. Guruswami, *CNF satisfiability in a subspace and related problems*, IPEC 2021, Article 5. [doi:10.4230/LIPIcs.IPEC.2021.5](https://doi.org/10.4230/LIPIcs.IPEC.2021.5). Full preprint: [arXiv:2108.05914](https://arxiv.org/abs/2108.05914), Section 1.2.1.

[AG22] V. Arvind and V. Guruswami, *CNF satisfiability in a subspace and related problems*, Algorithmica 84, 3276–3299 (2022). [doi:10.1007/s00453-022-00958-4](https://doi.org/10.1007/s00453-022-00958-4).


[CH96] N. Creignou and M. Hermann, *Complexity of generalized satisfiability counting problems*, Information and Computation 125, 1–12 (1996). Counting dichotomy for Boolean constraint languages.

[Tur36] A. M. Turing, *On computable numbers, with an application to the Entscheidungsproblem*, Proceedings of the London Mathematical Society (2) 42 (1936–1937), 230–265. [doi:10.1112/plms/s2-42.1.230](https://doi.org/10.1112/plms/s2-42.1.230).

[Deu85] D. Deutsch, *Quantum theory, the Church–Turing principle and the universal quantum computer*, Proceedings of the Royal Society of London A 400 (1985), 97–117. [doi:10.1098/rspa.1985.0070](https://doi.org/10.1098/rspa.1985.0070).

[DVC00] W. Dür, G. Vidal and J. I. Cirac, *Three qubits can be entangled in two inequivalent ways*, Physical Review A 62 (2000), 062314. [doi:10.1103/PhysRevA.62.062314](https://doi.org/10.1103/PhysRevA.62.062314).

[DD03] J. Dehaene and B. De Moor, *Clifford group, stabilizer states, and linear and quadratic operations over GF(2)*, Physical Review A 68 (2003), 042318. [doi:10.1103/PhysRevA.68.042318](https://doi.org/10.1103/PhysRevA.68.042318).

[AG04] S. Aaronson and D. Gottesman, *Improved simulation of stabilizer circuits*, Physical Review A 70 (2004), 052328. [doi:10.1103/PhysRevA.70.052328](https://doi.org/10.1103/PhysRevA.70.052328).

[BHMT02] G. Brassard, P. Høyer, M. Mosca and A. Tapp, *Quantum amplitude amplification and estimation* (2002). [arXiv:quant-ph/0005055](https://arxiv.org/abs/quant-ph/0005055).

[Mon17] A. Montanaro, *Quantum circuits and low-degree polynomials over F2*, Journal of Physics A: Mathematical and Theoretical 50 (2017), 084002. [doi:10.1088/1751-8121/aa565f](https://doi.org/10.1088/1751-8121/aa565f).

[BCMS14] S. Bova, F. Capelli, S. Mengel and F. Slivovsky, *A Strongly Exponential Separation of DNNFs from CNF Formulas*, arXiv:1411.1995 (2014). <https://arxiv.org/abs/1411.1995>.

[HK73] J. E. Hopcroft and R. M. Karp, *An $n^{5/2}$ Algorithm for Maximum Matchings in Bipartite Graphs*, SIAM Journal on Computing 2(4), 225–231 (1973). <https://doi.org/10.1137/0202019>.

[Schrij98] A. Schrijver, *Counting 1-Factors in Regular Bipartite Graphs*, Journal of Combinatorial Theory, Series B 72, 122–135 (1998). <https://ir.cwi.nl/pub/2154>.

[Marx11] D. Marx, *Tractable Structures for Constraint Satisfaction with Truth Tables*, Theory of Computing Systems 48, 444–464 (2011). <https://doi.org/10.1007/s00224-009-9248-9>.

[DM02] A. Darwiche and P. Marquis, *A Knowledge Compilation Map*, Journal of Artificial Intelligence Research 17, 229–264 (2002). <https://doi.org/10.1613/jair.989>.

[AKNR16] M. Abo Khamis, H. Q. Ngo and A. Rudra, *FAQ: Questions Asked Frequently*, PODS (2016). <https://www.cs.ox.ac.uk/publications/publication17204-abstract.html>.

[KVR17] A. Kimmig, G. Van den Broeck and L. De Raedt, *Algebraic Model Counting*, Journal of Applied Logic 22, 46–62 (2017). <https://escholarship.org/uc/item/2w76d6hr>.

[AKL25] B. Andraschko, M. Kreuzer and L. N. Long, *Efficient Checking of Separating Indeterminates*, Mathematics in Computer Science (2025). <https://doi.org/10.1007/s11786-025-00616-2>.

[Edm65] J. Edmonds, *Paths, Trees, and Flowers*, Canadian Journal of Mathematics 17, 449–467 (1965). <https://doi.org/10.4153/CJM-1965-045-4>.

[LP25] M. Lichter and B. Pago, *Limitations of Affine Integer Relaxations for Solving Constraint Satisfaction Problems*, ICALP 2025, LIPIcs 334, Article 166, 1–17. Theorems 18 and 22–23, Conjecture 17 and Lemma 19. [doi:10.4230/LIPIcs.ICALP.2025.166](https://doi.org/10.4230/LIPIcs.ICALP.2025.166). [Open proceedings text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol334-icalp2025/html/LIPIcs.ICALP.2025.166/LIPIcs.ICALP.2025.166.html).

[KKR17] A. Kazda, V. Kolmogorov and M. Rolínek, *Even Delta-Matroids and the Complexity of Planar Boolean CSPs*, SODA 2017. [doi:10.1137/1.9781611974782.20](https://doi.org/10.1137/1.9781611974782.20); [arXiv:1602.03124](https://arxiv.org/abs/1602.03124).

[Blu15] N. Blum, *Maximum Matching in General Graphs Without Explicit Consideration of Blossoms Revisited*, 2015. [Author paper hosted at the University of Michigan](https://web.eecs.umich.edu/~pettie/matching/Blum-noblossoms-2015.pdf). The cited cubic work is a general-graph matching upper bound.

[APT79] B. Aspvall, M. F. Plass and R. E. Tarjan, *A linear-time algorithm for testing the truth of certain quantified Boolean formulas*, Information Processing Letters 8(3), 121–123 (1979). [doi:10.1016/0020-0190(79)90002-4](https://doi.org/10.1016/0020-0190(79)90002-4).

[Rad42] R. Rado, *A theorem on independence relations*, Quarterly Journal of Mathematics os-13(1), 83–89 (1942). [doi:10.1093/qmath/os-13.1.83](https://doi.org/10.1093/qmath/os-13.1.83). Historical context for independent-transversal reductions.

[Kul99] O. Kullmann, *Investigating a general hierarchy of polynomially decidable classes of CNF's based on short tree-like resolution proofs*, ECCC Report TR99-041 (1999), <https://eccc.weizmann.ac.il/report/1999/041/>. Bibliographic record checked; the conditional-deletion and wildcard-composition statements used in this paper are proved directly above.

[DO24] V. Dalmau and J. Opršal, *Local consistency as a reduction between constraint satisfaction problems*, LICS 2024, Article 29. <https://doi.org/10.1145/3661814.3662068>. Authors' full version: <https://arxiv.org/abs/2301.05084> (v3, 17 May 2024; compare Conjectures 1 and 4.10 with LP25, Conjecture 17).

[Marx10] D. Marx, *Can You Beat Treewidth?*, Theory of Computing 6, 85–112 (2010), Theorem 1.3. <https://toc.cs.uchicago.edu/articles/v006a005/>.

[HIS85] J. Hartmanis, N. Immerman and V. Sewelson, *Sparse Sets in NP-P: EXPTIME versus NEXPTIME*, Information and Control 65, 158–181 (1985), Theorem 1, pp. 162–164 for notation and proof. <https://people.cs.umass.edu/~immerman/HIS85.pdf>.

[Mah82] S. R. Mahaney, *Sparse complete sets for NP: Solution of a conjecture of Berman and Hartmanis*, Journal of Computer and System Sciences 25(2), 130–143 (1982). <https://www.sciencedirect.com/science/article/pii/0022000082900022>.

[Hun76] D. Hunter, *An upper bound for the probability of a union*, Journal of Applied Probability 13(3), 597–603 (1976). <https://doi.org/10.2307/3212481>.

[Rag88] P. Raghavan, *Probabilistic construction of deterministic algorithms: Approximating packing integer programs*, Journal of Computer and System Sciences 37(2), 130–143 (1988). <https://doi.org/10.1016/0022-0000(88)90003-7>.

[Hli05] P. Hliněný, *A parametrized algorithm for matroid branch-width*, SIAM Journal on Computing 35(2), 259–277 (2005). <https://doi.org/10.1137/S0097539702418589>.

[OS06] S.-i. Oum and P. Seymour, *Approximating clique-width and branch-width*, Journal of Combinatorial Theory, Series B 96(4), 514–528 (2006). <https://doi.org/10.1016/j.jctb.2005.10.006>.

[Kas09] N. Kashyap, *On minimal tree realizations of linear codes*, IEEE Transactions on Information Theory 55 (2009). <https://doi.org/10.1109/TIT.2009.2023718>. Author preprint: <https://arxiv.org/abs/0711.1383>.

[vR20] J. M. M. van Rooij, *Fast algorithms for join operations on tree decompositions*, in Treewidth, Kernels, and Algorithms, LNCS 12160, 262–297 (2020). <https://doi.org/10.1007/978-3-030-42071-0_18>.

[vR21] J. van Rooij, *A generic convolution algorithm for join operations on tree decompositions*, CSR 2021, LNCS 12730, 435–459 (2021). <https://doi.org/10.1007/978-3-030-79416-3_27>.

[FV11] G. D. Forney Jr. and P. O. Vontobel, *Partition functions of normal factor graphs* (2011). <https://arxiv.org/abs/1102.0316>.

[BCKN15] H. L. Bodlaender, M. Cygan, S. Kratsch and J. Nederlof, *Deterministic single exponential time algorithms for connectivity problems parameterized by treewidth*, Information and Computation 243, 86–111 (2015). <https://www.sciencedirect.com/science/article/pii/S0890540114001606>.

[Lov80] L. Lovász, *Matroid matching and some applications*, Journal of Combinatorial Theory, Series B 28(2), 208–236 (1980). <https://www.sciencedirect.com/science/article/pii/0095895680900660>.

[IK22] S. Iwata and Y. Kobayashi, *A weighted linear matroid parity algorithm*, SIAM Journal on Computing 51(2) (2022). <https://doi.org/10.1137/17M1141709>.

[dSP16] C. de Seguins Pazzis, *Affine spaces of symmetric or alternating matrices with bounded rank*, Linear Algebra and its Applications (2016). <https://arxiv.org/abs/1507.06213>.

[HI26] K. Hamada and S. Iwata, *A shortest augmenting path algorithm for linear matroid parity*, preprint, 2 October 2026, arXiv:2610.03030. <https://arxiv.org/abs/2610.03030>.

[Kad89] J. Kadin, *P^{NP[O(log n)]} and sparse Turing-complete sets for NP*, Journal of Computer and System Sciences 39(3), 282–298 (1989). <https://doi.org/10.1016/0022-0000(89)90024-X>.

[Kar76] M. Karr, *Affine relationships among variables of a program*, Acta Informatica 6, 133–151 (1976). <https://doi.org/10.1007/BF00268497>.

[CH78] P. Cousot and N. Halbwachs, *Automatic discovery of linear restraints among variables of a program*, POPL 1978, 84–96. <https://doi.org/10.1145/512760.512770>. Authors' abstract and paper: <https://www.di.ens.fr/~cousot/COUSOTpapers/POPL78.shtml>.

[CC79] P. Cousot and R. Cousot, *Systematic design of program analysis frameworks*, POPL 1979, 269–282. Authors' abstract and paper: <https://cs.nyu.edu/~pcousot/COUSOTpapers/POPL79.shtml>.

[CCM11] P. Cousot, R. Cousot and L. Mauborgne, *The reduced product of abstract domains and the combination of decision procedures*, FoSSaCS 2011, LNCS 6604, 456–472. Authors' abstract and paper: <https://www.di.ens.fr/~cousot/COUSOTpapers/FoSSaCS-11.shtml>.

[Gra91] P. Granger, *Static analysis of linear congruence equalities among variables of a program*, TAPSOFT 1991. <https://doi.org/10.1007/3-540-53982-4_10>.

[MS07] M. Müller-Olm and H. Seidl, *Analysis of modular arithmetic*, ACM Transactions on Programming Languages and Systems 29(5) (2007). <https://doi.org/10.1145/1275497.1275504>.

[KB79] R. Kannan and A. Bachem, *Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix*, SIAM Journal on Computing 8(4), 499–507 (1979). <https://doi.org/10.1137/0208040>.

[DP60] M. Davis and H. Putnam, *A Computing Procedure for Quantification Theory*, Journal of the ACM 7(3) (1960), 201–215. [doi:10.1145/321033.321034](https://doi.org/10.1145/321033.321034).

[Dec99] R. Dechter, *Bucket elimination: A unifying framework for reasoning*, Artificial Intelligence 113 (1999), 41–85. [doi:10.1016/S0004-3702(99)00059-4](https://doi.org/10.1016/S0004-3702(99)00059-4).

[CLO15] D. A. Cox, J. Little and D. O'Shea, *Ideals, Varieties, and Algorithms*, 4th ed., Springer, 2015, Ch. 3 (elimination theory) and §4.3 (ideal intersections). [doi:10.1007/978-3-319-16721-3](https://doi.org/10.1007/978-3-319-16721-3).

[CEI96] M. Clegg, J. Edmonds and R. Impagliazzo, *Using the Groebner basis algorithm to find proofs of unsatisfiability*, STOC 1996, 174–183. [doi:10.1145/237814.237860](https://doi.org/10.1145/237814.237860).

[AR03] M. Alekhnovich and A. Razborov, *Lower bounds for polynomial calculus: non-binomial case*, Proceedings of the Steklov Institute of Mathematics 242 (2003), 18–35 (cited through T138/T141, Cor. 4.7).

[FRR06] B. Felszeghy, B. Ráth and L. Rónyai, *The lex game and some applications*, Journal of Symbolic Computation 41 (2006), 663–681 (cited from memory; not re-read for this subsection).

[RT08] R. Raz and I. Tzameret, *Resolution over linear equations and multilinear proofs*, Annals of Pure and Applied Logic 155 (2008), 194–224 (cited from memory; not re-read for this subsection).

[IS20] D. Itsykson and D. Sokolov, *Resolution over linear equations modulo two*, Annals of Pure and Applied Logic 171 (2020), 102722 (cited from memory; not re-read for this subsection).

[BHKK07] A. Björklund, T. Husfeldt, P. Kaski and M. Koivisto, *Fourier meets Möbius: fast subset convolution*, Proc. 39th ACM STOC (2007), 67–74; arXiv:cs/0611101 (bibliographic data and main theorem checked 2026-12-06).

[AGM13] A. Atserias, M. Grohe and D. Marx, *Size bounds and query plans for relational joins*, SIAM J. Comput. 42(4) (2013), 1737–1767; preliminary version FOCS 2008 (bibliographic data and main theorem checked 2026-12-06).

[BGIP01] S. Buss, D. Grigoriev, R. Impagliazzo and T. Pitassi, *Linear gaps between degrees for the polynomial calculus modulo distinct primes*, J. Comput. System Sci. 62 (2001), 267–289 (bibliographic data and abstract checked 2026-12-06).

[BP98] S. Buss and T. Pitassi, *Good degree bounds on Nullstellensatz refutations of the induction principle*, J. Comput. System Sci. 57 (1998), 162–171 (cited from memory; not re-read).

[OW91] M. Ogihara and O. Watanabe, *On polynomial-time bounded truth-table reducibility of NP sets to sparse sets*, SIAM J. Comput. 20(3) (1991), 471–483 (bibliographic data checked 2026-12-06; attribution of the left-set technique taken from [Gro16]).

[Gro16] J. A. Grochow, *NP-hard sets are not sparse unless P=NP: An exposition of a simple proof of Mahaney's Theorem, with applications*, arXiv:1610.05825 (2016). <https://arxiv.org/abs/1610.05825>.

[Sel79] A. L. Selman, *P-selective sets, tally languages, and the behavior of polynomial time reducibilities on NP*, Math. Systems Theory 13 (1979), 55–65 (bibliographic data checked 2026-12-06).

[BT96] H. Buhrman and L. Torenvliet, *P-selective self-reducible sets: a new characterization of P*, J. Comput. System Sci. 53(2) (1996) (bibliographic data from a search result only; not re-read).

[HJS19] Z. Hoi, S. Jain and F. Stephan, *A fast exponential time algorithm for Max Hamming Distance X3SAT*, arXiv:1910.01293 (2019). <https://arxiv.org/abs/1910.01293>. This is the secondary source used for the $O^\ast(1.0984^n)$ bound attributed to [Wah07]; the bound itself has not been re-read in [Wah07].

[Val79] L. G. Valiant, *The complexity of computing the permanent*, Theoretical Computer Science 8(2) (1979), 189–201 (bibliographic data and main statements checked 2026-12-06 against the record and a partial scan).

[DL92] P. Dagum and M. Luby, *Approximating the permanent of graphs with large factors*, Theoretical Computer Science 102(2) (1992), 283–305, doi:10.1016/0304-3975(92)90234-7 (bibliographic data and abstract checked 2026-12-06; full text not read).

[CR70] H. Crapo and G.-C. Rota, *On the Foundations of Combinatorial Theory: Combinatorial Geometries*, MIT Press (1970) (bibliographic data checked; the critical theorem is proved independently in Proposition 5.11b).

[HJS20] G. Hoi, S. Jain and F. Stephan, *A faster exact algorithm to count X3SAT solutions*, CP 2020, LNCS 12333, 375–391; arXiv:2007.07553 (bibliographic data and abstract checked 2026-12-06).

[Kas67] P. W. Kasteleyn, *Graph theory and crystal physics*, in: Graph Theory and Theoretical Physics, Academic Press (1967), 43–110 (cited from memory via T41; not re-read).
