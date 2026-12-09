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

## 13. Relation to established mathematics and conclusions

Hypergraphs, relational joins and variable elimination are established mathematical tools. The adaptive-width approach to CSPs [Marx11], functional aggregate queries and InsideOut [AKNR16], and algebraic model counting [KVR17] already provide broad frameworks for decomposition, elimination and semiring evaluation. Knowledge compilation explicitly separates representation succinctness from supported queries and transformations [DM02]. The novelty to be evaluated here is not the existence of hypergraphs or these classical operations, but the particular integration of the universal support-overlap theorem, the exact graph-to-algebra separator, the constructive separation families, and the nonlinear and syndrome compensation identities. These are stated with explicit proofs and defined restrictions.

The Fourier formulas connect to classical code duality and normal factor graphs [MW63, For01, For11]; the algebraic separator is a rank-connectivity function, not an unrelated width notion. The Fibonacci term is the elementary deterministic subspace-SAT branching recurrence [AG21, AG22], not a new best branching constant. In the conventional original-variable parameter, Byskov, Madsen and Skjernaa [BMS03] and Wahlström [Wah07] give stronger exact-satisfiability time bounds than the illustrative $O^*(\varphi^{n/2})$ estimate of §6.3. We do not claim a new best general exact-SAT running time. Linear and nonlinear re-embedding have established algebraic antecedents, including separating-indeterminate algorithms [AKL25]. The additional condition studied in §9 is the precise polar criterion for degree preservation, its product-factor closure and its all-direction search. Matching, parity solving and 2-SAT remain classical algorithms; they are used here to construct witnesses on families whose alternate representations are large. We make no general priority claim for the individual algebraic identities or for the conditional-expectation technique. The one-hole and multiway syndrome theorems are fully stated and proved here; establishing their bibliographic originality requires a more specific comparison with additive combinatorics and decoding literature.

The matching extension has a direct connection to even delta-matroid edge CSP [KKR17]. Its explicit ternary matching gadgets and the pinned Exact-One parity encoding are given here to make the constructive reduction and reverse lift transparent, not as a claim to have established a new tractability dichotomy. The allowed-edge hull argument refines the binary affine-hull analysis of the original regular bipartite family. The modular OR comparison uses the precise scope of Lichter and Pago [LP25]: their limitations are preserved, and their own cohomological solver is acknowledged.

The simultaneous separation in Theorem 11.11 strengthens the earlier comparisons by establishing the stated properties on a single input family. The binary-clause projection and implication-graph algorithm are classical [APT79]; the proofs in §§11.15–11.16 state their constructive application to graph substitution, exact boundary retention and the mixed affine/binary-clause presentation explicitly. No priority claim is made for elementary projection closure.

The distinction from lower-bound research is substantive. An exponential compilation lower bound for a specified language and representation remains an important theorem. It does not entail an exponential cost to write one satisfying assignment of every instance in its witness family. Conversely, an example with a cheap witness does not give a procedure for all instances. The constructive framework separates these implications and provides exact ways to move between representations, including operations that neither preserve a complete solution list nor attempt to derive every universally valid consequence.

The mathematical results have a common organising principle: **structural complexity is not computational necessity**. The Universal Blow-Up Theorem shows that overlap can be unavoidable in every linear spanning representation. The separator theorem relates that geometry to the exact algebraic interaction between subsystems. The expander and affine-cover families prove that some complete interfaces are exponentially large even where a witness is immediate. The exact phase, Fourier and tensor identities replace selected expensive representations by equivalent computations. The contraction and syndrome theorems add constructive mechanisms that preserve satisfiability and supply explicit inverse maps. The fixed-space witness theorem shows that reconstruction need not increase the exponent of an exact evaluator or repeatedly enter discarded refutation branches.

Theorem 12.12 and Corollary 12.12a collect equivalent formulations of the positive resolution and distinguish them from sufficient conditions on a fixed architecture. These equivalences are established independently of the truth of their equivalent premises. The absence of a completed derivation of the class equality in this paper does not refute the established component theorems or show that no different composition of them could establish the equality.

Together these results give a self-contained theory of evolving exact representations and an explicit parameter-sensitive constructive algorithm. They are a foundation for studying compensation across graph, tensor, affine, Boolean and quantum representations. The exact general conclusion is that these mechanisms enlarge the classes on which efficient decision and constructive reconstruction are established; the full P versus NP problem is not resolved by the present derivations. In particular, no unsupported equivalence between a large structural parameter and a universal time lower bound is assumed, and no new architecture-specific condition is presented as a prerequisite for resolving the Clay problem.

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

The conceptual research direction, Universal Blow-Up construction, evolutionary hypergraph architecture and research objectives originate in the project led by Björn Tonn. The expanded mathematical presentation and additional derivations were prepared with AI assistance for author review. This document contains mathematical proofs rather than treating internal research reports as proof citations. It makes no claim of peer review, independent publication acceptance, or newly completed formal verification. The mathematical statements and proofs are included in this single paper; no separate comparison file is a premise of any theorem. Historical formal and finite checks are not substituted for general proofs. No new experiments or Lean compilation runs were performed during this consolidation. The three self-completion theorems in §12.14a and their charged-cost corollaries are stated and proved in the text, including the rank-augmentation argument for integral lattices and the explicit affine-transition anti-join algorithm. The final literature integration checks the relevant bibliographic records and available abstracts or author summaries; not every cited full text has been independently re-read. The historical completion bounds are not claimed to have been newly formalised in Lean. The mixed streaming derivation, forest-corrected fibre saturation, target-restricted hierarchy, rank-sensitive Fourier joins and the new hybrid composition are paper proofs; no new Lean kernel verification or computational experiment was performed for these additions. The supplied technical verification record reports that the single and grouped shared-direction equivalences were compiled in Lean 4 with Mathlib, without `sorry`; the full/one-hole attainable-set characterisation, plane closure, streaming port fixing, core-to-preimage composition and affine gluing extensions are paper proofs. The source also reports finite checks, not used as premises of these theorems. Those compilation and experiment records were not independently reproduced for this paper. Bibliographic and historical formal-verification claims are limited to the scope explicitly stated; the consolidation does not constitute a fresh line-by-line re-verification of every historical result.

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
