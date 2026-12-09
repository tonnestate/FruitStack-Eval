# Evolutionary Universal Blow-Up Hypergraphs: Exact-One, Algebraic Compression and Recursive Decision

**Björn Tonn**  
Germany  
2 December 2026 — Version 25

## Abstract

We establish a structural classification and polynomial-time decision and counting algorithms for an extremal class of Positive Exact-One instances of unbounded size. After normalisation and compression of identical nonzero incidence columns, the parity rank $r$ of a system on $n$ variables satisfies $n\le 2r$. Equality forces a disjoint union of cycle-incidence blocks, with only a specified type of additional triangle clause. This classification gives polynomial-time witnesses and exact model counts for the original instance: equality excludes every nontrivial incidence-column class in the normalised system. For the canonical Exact-One encoding of three-colouring, the two-dimensional vertex blocks underlying the Universal Blow-Up Theorem also determine the algebraic separator: a suitably grouped edge cut with middle set $S$ has intersection dimension $2|S|$. Nevertheless, bipartite expanders have exponentially many globally extendible colour partitions at a cut of every full edge decomposition, while a complete colouring witness can be constructed in linear graph time. For general instances, affine defect elimination, the known deterministic Fibonacci branching algorithm for satisfiability in a subspace, Fourier duality and quadratic-phase grouping give a polynomial-space decision bound $O^*(\min\{\varphi^\rho,2^{2m-\rho},2^h\})$, where $\varphi=(1+\sqrt5)/2$, $\rho$ is the effective defect rank, $m$ the residual defect count and $h$ the phase-space dimension. We connect these evaluators to exact recursive interface computation, represent the reduced solution density by a quantum circuit amplitude, and prove that every satisfiable residual instance has at least $2^{\max(0,\rho-h)}$ effective solutions.

## 1. Introduction

Our starting point is the universal support-overlap theorem established in [T]: every spanning family of the homogeneous kernel of the Exact-One encoding of three-colouring contains an unavoidable clique blow-up of the original graph in its support-overlap graph. A finite mathematical expression can denote an exponentially large relation without materialising it. Here the generator is the byte `0x16`, encoding Positive Exact-One, an NP-complete constraint language [Sch78]. We study the structure of its exact evaluation through evolving hypergraphs whose objects are relations, subsystems and transformations. The distinction between a finite representation and the work of its evaluation is essential: construction, elimination, composition and output all contribute to the computational cost.

The first main result is the complete classification of compressed systems attaining $n=2r$, where $r$ is parity rank (Theorem 3.3). The extremal matrices are cycle-incidence blocks, and the dependent clauses are restricted to duplicates and the clause on the three singleton variables of a triangle. This gives both a witness and an exact model count in polynomial time. Moreover, equality excludes nontrivial occupancy compression in the normalised system, so only the free-variable factor is needed to recover the original count (Corollaries 3.3a and 3.3b). The second result is a representation separation (Theorem 4.1): every full edge-based branch decomposition of the exhibited bipartite expander family has an exponentially large realised RGB interface, even though a full colouring can be produced in linear graph time. The algebraic integration in Theorems 7.3--7.5 explains how the two-dimensional vertex blocks give rise to both the universal overlap blow-up and the exact boundary dimension of a grouped colouring cut.

The third component is a parameter-sensitive evaluation method for general Positive Exact-One. After reducing the parity equations to affine forbidden pairs (Theorem 5.1), we combine Fourier duality, quadratic-phase grouping and the deterministic branching method of Arvind and Guruswami [AG21, AG22]. The resulting exact time and space bounds (Theorem 6.3) can be used within a recursive interface algorithm (Propositions 7.2 and 7.6). An exact quantum-amplitude identity provides an additional representation of the same reduced predicate, and a phase-rank lower bound on the number of effective solutions specifies the scope of the classical--quantum comparison (Lemma 6.5a). These results identify polynomial-time algorithms on structural classes of unbounded instance size and supply explicit upper bounds for the full language. The distinction between these established classes and the general uniform evaluation problem is formalised in Proposition 8.2.

## 2. Finite generators and universal support overlap

Throughout, $N=\max(2,|F|)$ is the bit length of an explicit instance, and $O^*(g)$ suppresses factors polynomial in $N$. Arithmetic complexity is not identified with bit complexity. Unless explicitly labelled randomised or quantum, the algorithms below are deterministic. Write $\#F$ for the number of assignments satisfying the formula currently under consideration; after an occupancy quotient this is the reduced count unless weights are explicitly restored.

### 2.1. The one-byte generator

In the Boolean ring $\mathbb F_2[x_1,\ldots,x_n]/(x_i^2-x_i)$, conjunction is multiplication, negation is $1+x$, and disjunction is $a+b+ab$. Define

$$E(a,b,c)=a\oplus b\oplus c\oplus abc.$$

Index the eight assignments by $j=a+2b+4c$. The variable masks are $\mathtt{AA},\mathtt{CC},\mathtt{F0}$; their triple product is $\mathtt{80}$. Consequently

$$\operatorname{mask}(E)=\mathtt{96}\oplus\mathtt{80}=\mathtt{16}.$$

The relation is exactly $R_E=\{100,010,001\}$. A network of $m$ such clauses is the predicate $F(x)=\prod_{j=1}^m E(x_{i_j},x_{k_j},x_{\ell_j})$. The clause list has polynomial encoding size even though its expanded truth table has $2^n$ entries. Schaefer's classification [Sch78] gives the following starting point:

**Proposition 2.1.** $\operatorname{CSP}(\{R_E\})$ is NP-complete. Equivalently, writing $\operatorname{CSP}(\{\mathtt{0x16}\})$ for the language generated by that byte relation, $P=NP$ holds if and only if this language is in $P$.

*Proof.* The clause-list representation is exactly Positive 1-in-3-SAT; membership in NP follows by checking a proposed assignment, and NP-hardness is the established Exact-One case. The final equivalence follows from polynomial reductions.

The complement is coNP-complete. One exact total SAT procedure suffices for both decisions: $D(F)=\bigvee_x F(x)$ and $U(F)=1\oplus D(F)$. In contrast, the class-level identity $(P=NP)\oplus(P\ne NP)=1$ merely expresses exclusivity and chooses neither alternative.

**Proposition 2.1a (Coordinatewise polymorphisms).** Every positive-arity polymorphism of $R_E$ is a projection.

*Proof.* Let $f:\{0,1\}^k\to\{0,1\}$ preserve $R_E$. For $A\subseteq[k]$, write $f(A)=f(\mathbf1_A)$. For every partition $[k]=A\sqcup B\sqcup C$, preservation of $R_E$ gives the integer equality

$$f(A)+f(B)+f(C)=1.$$

Taking $A=[k]$ and $B=C=\varnothing$ yields $f(\varnothing)=0$ and $f([k])=1$. For disjoint $A,B$, put $C=[k]\setminus(A\cup B)$. Compare the preceding partition with $(A\cup B,\varnothing,C)$ to obtain $f(A\cup B)=f(A)+f(B)$. Induction on the size of $A$ gives $f(A)=\sum_{i\in A}f(\{i\})$. Since $f([k])=1$, exactly one singleton, say $\{j\}$, has value one. Therefore $f(x)=x_j$. Conversely, each coordinate projection preserves every relation, hence $R_E$.

This classifies coordinatewise operations on the original relation; it does not restrict transformations of global representations and gives no superpolynomial time lower bound.

### 2.2. The Universal Blow-Up Theorem

Let $G=(V,E_G)$ be a nonempty finite simple graph, and $C=\{0,1,2\}$. Its Exact-One encoding has vertex variables $x_{v,c}$ and slack variables $y_{e,c}$, with equations

$$\sum_{c\in C}x_{v,c}=1,\qquad x_{u,c}+x_{v,c}+y_{uv,c}=1.$$

The equations are integer equations on Boolean variables. Their satisfying assignments correspond bijectively to proper three-colourings, with unique slack values. Over an arbitrary field $\mathbb F$, let $K_G$ be the homogeneous kernel of the same coefficient matrix. Restriction to vertex triples identifies

$$K_G\cong T_{\mathbb F}^{V},\qquad T_{\mathbb F}=\{(a,b,c):a+b+c=0\},\qquad \dim K_G=2|V|.$$

For a finite indexed spanning family $B=(b_j)$ of $K_G$, define $H_B$ by joining distinct indices whose vectors have intersecting supports.

**Theorem 2.2 (Universal support overlap [T]).** For every field and every such spanning family, $G[K_2]\hookrightarrow H_B$. The embedding is spanning when $B$ is a basis. A canonical basis attains equality.

*Proof.* Put $S_v=\{j:b_j|_v\ne0\}$. Restriction to any set $X$ of vertex blocks has rank $2|X|$, so $|\bigcup_{v\in X}S_v|\ge2|X|$. Any two nonzero triples in $T_{\mathbb F}$ have intersecting supports, as each has at least two nonzero coordinates. Moreover, vectors active at adjacent vertices have intersecting supports: if they have no common active vertex, the forced edge-slack coordinates overlap because their nonzero vertex triples overlap in colour indices. Thus $S_v$ is a clique, and $S_u\cup S_v$ is a clique for every edge $uv$. Hall's theorem applied to two copies of each vertex chooses disjoint two-element subsets of the $S_v$. Their indices give the required embedding. The canonical basis consists of the extensions of $(1,0,-1)$ and $(0,1,-1)$ at each vertex, zero at other vertices, with slack coordinates determined by the homogeneous equations. Its only overlaps are within a vertex or across an original edge.

The theorem implies the exact minimum overlap treewidth $2\operatorname{tw}(G)+1$, pathwidth $2\operatorname{pw}(G)+1$, edge count $|V|+4|E_G|$, and clique number $2\omega(G)$ under the basis choices of [T]. It does not impose a lower bound on every algorithm. The direct $(q-1)$-clique assertion for $q\ge4$ colours fails: on one vertex, successive coordinate differences have a path as their overlap graph.

Recursive clique blow-up gives $G_t=G[K_{2^t}]$ and $|V(G_t)|=2^t|V|$. With $s=2^t$, its edge count is $|V|s(s-1)/2+s^2|E_G|$. This geometric scaffold is not the independent-fibre blow-up $G[\overline K_s]$. The latter satisfies $\chi(G[\overline K_s])=\chi(G)$: lift a colouring by copying each vertex colour, and recover a colouring by taking one representative of each fibre. The clique blow-up does not in general preserve three-colourability. For any graph extension $G\subseteq G'$, the free vertex coordinates give $K_{G'}\cong K_G\oplus T_{\mathbb F}^{V(G')\setminus V(G)}$; slack coordinates must be recomputed, not merely zero-padded. These identities separate geometric growth from the complexity of decision.

## 3. Incidence compression and the extremal rank case

We first normalise the general CSP, in which clause arguments are allowed to repeat. The integer semantics of every clause is that the sum of its argument occurrences equals one.

**Proposition 3.0 (Input normalisation).** In polynomial time, an explicitly encoded Positive Exact-One instance is either rejected or transformed into a system $F_0$ of binary and ternary clauses on pairwise distinct variables, with a recorded forced assignment and a set $R$ of free variables absent from the remaining clauses. Its original satisfying assignments correspond bijectively to satisfying assignments of $F_0$ together with arbitrary assignments to $R$. In particular,

$$\#F_{\mathrm{original}}=2^{|R|}\#F_0.$$

*Proof.* Count occurrences, not merely distinct arguments. If two or more occurrences have value one, reject. If exactly one occurrence has value one, force all other arguments to zero and remove the satisfied clause. Remove occurrences forced to zero from the remaining clauses. If a free variable occurs at least twice in a clause, force it to zero, since its contribution if true would be at least two. Thus $E(x,x,y)$ forces $x=0,y=1$, and $E(x,x,x)$ is unsatisfiable. An empty residual clause is false; a unary residual clause forces its variable to one. Propagate these rules until no rule applies, rejecting inconsistent forced assignments. Remove duplicate clauses, which do not change the solution set. Each forcing fixes a previously free variable, so at most the initial number of variables many forcing rounds are needed; a round is polynomial in the explicit input length. The remaining unused free variables are exactly $R$, and the recorded assignments lift every residual witness. Every rule preserves precisely the assignments consistent with its forced values, proving the bijection.

The rest of this section uses this normalised system, with $R$ removed. If it is empty, the answer and count are already determined. Let $A$ denote its incidence matrix over $\mathbb F_2$. Occupancy compression may further reduce a clause to unary arity; such clauses remain valid for the rank arguments below.

**Lemma 3.1 (Occupancy quotient).** A class $J$ of identical nonzero incidence columns can be replaced by one variable $u_J=\sum_{j\in J}x_j\in\{0,1\}$, preserving satisfiability. Every reduced witness lifts. The number of witnesses of the normalised system before compression is $\sum_{u\in W(F')}\prod_J |J|^{u_J}$. To recover the original count, also restore the factor $2^{|R|}$ from Proposition 3.0.

*Proof.* Every clause containing one member contains all members of $J$, and at least one such clause enforces their sum to be at most one. Replacing the sum preserves all equations. If $u_J=1$, choose any one member of $J$; otherwise choose none. Distinct groups lift independently.

**Theorem 3.2 (Sharp rank bound).** After occupancy compression, if $A$ has $n$ columns and rank $r$, then

$$\boxed{r\ge\lceil n/2\rceil,\qquad d=n-r\le\lfloor n/2\rfloor.}$$

*Proof.* Select $r$ independent original rows to form $B$. Its columns remain distinct and nonzero: agreement on the basis rows implies agreement on every row of $A$. At most $r$ columns have weight one. Thus, if $s$ is their number,

$$3r\ge\|B\|_0\ge s+2(n-s)\ge2n-r.$$

The result follows.

If $Ax=\mathbf1$ is inconsistent, reject. Otherwise its solution space is affine of dimension $d$. Streaming through its candidates and testing the integer constraints is a total algorithm in $O^*(2^{\lfloor n/2\rfloor})$ time and polynomial space. This is an upper bound on one algorithm, not a lower bound on decision.

**Theorem 3.3 (Extremal classification).** If $n=2r>0$, any original row basis has, up to permutations, the form $[I_r\mid B]$, where $B$ is the vertex-edge incidence matrix of disjoint simple cycles. Every other row is either a duplicate of a basis row or the sum of the three basis rows of one triangle component. Every such instance is satisfiable, with a polynomial-time witness construction.

*Proof.* Equality in Theorem 3.2 forces $r$ distinct singleton columns, every other column to have weight two, and every row to have weight three. Each row therefore contains one singleton and two edge columns. Interpret each weight-two column as an undirected edge whose endpoints are its two distinct nonzero row indices. No loop can occur, since the column has two distinct support positions. Two parallel edges would correspond to identical incidence columns, which Lemma 3.1 has excluded. All $r$ singleton columns occur, one at each row; since every row has weight three, precisely two edge columns meet each row-vertex. Thus the resulting graph is simple and two-regular, hence a disjoint union of cycles of length at least three.

A nonzero XOR of basis rows indexed by $S$ has weight $|S|+|\delta(S)|$, where $\delta(S)$ is the cut in this cycle graph. Indeed the singleton coordinates record $S$, and an edge coordinate is nonzero exactly when one endpoint lies in $S$. A row of weight at most three therefore has $1\le |S|\le3$. If $|S|=1$, it is a basis row. If $|S|=2$, the cut cannot be empty (every component has at least three vertices); its size is even by two-regularity, so the resulting weight is at least four. If $|S|=3$, weight at most three requires an empty cut, and then $S$ must be exactly the vertex set of a triangle component. These are all possibilities. For an ordinary cycle choose all singleton variables to be one and all edge variables zero. For a triangle with the extra singleton clause, choose one edge and the singleton of its unmatched vertex. These assignments satisfy every row. Lift by Lemma 3.1.

**Corollary 3.3a (Exact counting in the extremal class).** Let $\mathcal C$ be the set of ordinary cycle components of the basis graph in Theorem 3.3, and let $\mathcal D$ be its triangle components carrying the additional singleton clause. The number of satisfying assignments of the compressed system is

$$\begin{aligned}
Z&=\prod_{C\in\mathcal C}\operatorname{tr}(K^{|V(C)|})\,3^{|\mathcal D|},\\
K&=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
\end{aligned}$$

Thus the full extremal class has exact polynomial-time counting as well as polynomial-time decision and witness construction.

*Proof.* A component of the basis graph has one singleton variable $s_i$ for each vertex and one variable $e_i$ for each edge. The vertex clause is $s_i+e_{i-1}+e_i=1$ with cyclic indices. Selected edges form a matching, and the singleton variables are determined uniquely: a singleton is true precisely when the vertex is unmatched. Conversely every matching determines a satisfying assignment of the basis clauses. A cyclic sequence of selected-edge bits therefore has no adjacent ones. The transition matrix $K$ counts exactly these sequences, so its trace power is the Lucas number of the cycle length. In a triangle carrying the additional clause $s_1+s_2+s_3=1$, exactly one vertex must be unmatched. There are exactly three such matchings, each selecting one edge. Duplicated clauses add no restriction. Components have disjoint variables and all dependent clauses lie within one component, so their counts multiply. The transfer products and component multiplication require only linearly many integer operations on numbers of polynomial bit length.

**Corollary 3.3b (Triviality of occupancy compression at rank equality).** Let $F_0$ be the normalised system from Proposition 3.0, and let $n=2r>0$ hold after occupancy compression. Every incidence class of $F_0$ has size one. Consequently, with $Z$ as in Corollary 3.3a, the original count is

$$\boxed{\#F_{\mathrm{original}}=2^{|R|}Z.}$$

*Proof.* By Theorem 3.2 at equality, every row of a basis consisting of original compressed rows has weight three. Every compressed column is nonzero on this row basis, since otherwise it is zero on all rows. For any compressed variable $x$, choose a basis row containing it. The corresponding clause of $F_0$ contains all members of the three incidence classes represented in that row. These classes are disjoint and nonempty. The clause has at most three distinct variables, so each of the three classes has size one. This applies to every compressed variable. Thus occupancy compression is trivial on $F_0$ in the equality case, and its model count is exactly $Z$. Proposition 3.0 restores the independent free variables $R$; the forced values contribute no additional factor. If normalisation instead leaves the empty system, its count is already $2^{|R|}$.

Define the surplus $\Delta=2r-n$. In a basis matrix let $a$ be the total deficit from row weight three, $b$ the total excess above weight two of nonsingleton columns, and $c=r-s$. Double counting gives $2\Delta=a+b+c$. If distinct original rows are independent, at most $2\Delta$ variables have degree at least three. Branching on those variables leaves occurrence-at-most-two systems, decidable by matching, and gives $O^*(2^{2\Delta})$ work. This conditional parameter bound is not asserted for dependent original rows.

**Proposition 3.4 (Occurrence-two matching reduction).** A positive Exact-One system with distinct variables in each clause, in which every variable occurs at most twice, has a polynomial-time decision and witness-construction algorithm.

*Proof.* Discard unused variables and reject an empty clause. Make a vertex for each clause. A variable occurring in two distinct clauses becomes an edge between their vertices; a variable occurring once becomes an edge from its clause vertex to a private dummy vertex. Keep the variable labels, including on parallel edges. Join every pair of dummy vertices by an edge. If the total vertex count is odd, add one additional dummy vertex to this clique.

A satisfying assignment selects pairwise vertex-disjoint variable edges covering every clause vertex exactly once. After selecting those edges, all remaining vertices are dummies. Their number is even because the total vertex count is even and the selected edges remove vertices in pairs. They therefore admit a perfect matching within the dummy clique, including the empty matching if none remain.

Conversely, a perfect matching of the constructed graph covers each clause vertex by exactly one labelled variable edge. Set those variables to one and the others to zero; every clause then has exactly one true variable. The extra dummy edges do not correspond to variables. The graph has polynomial size, and ordinary perfect matching supplies both decision and a witness in polynomial time. This also covers reduced unary and binary clauses.

**Proposition 3.5 (Component-parity matching quotient).** Consider a positive Exact-One network in which every variable occurs either twice or three times, with distinct clauses at each occurrence. Variables with a single occurrence are explicitly excluded from this proposition; systems of maximum occurrence two, including single occurrences, are covered by Proposition 3.4. Let $M$ be the graph of occurrence-two variables on the clause vertices, and let $S_1,\ldots,S_b$ be the three-element clause sets of the remaining variables. For each connected component $C$ of $M$, define $P_{Cj}=|C\cap S_j|\bmod 2$ and $c_C=|C|\bmod 2$. If $Pt=c$ is consistent over $\mathbb F_2$, write $d_B=b-\operatorname{rank}P$. The instance is decidable, with witness construction, in $O^*(2^{d_B})$ time and polynomial working space; an inconsistent system is rejected in polynomial time.

*Proof.* Fix the occurrence-three variables to a vector $t$. If two selected sets $S_j$ intersect, two variables would be true in the same clause, so reject this choice. Otherwise delete their union $U(t)=\bigcup_{j:t_j=1}S_j$ from $M$. The remaining clauses must be covered exactly once by occurrence-two variables, which is equivalent to a perfect matching of $M-U(t)$. A perfect matching requires each original component to have an even number of remaining vertices. Hence $|C|-\sum_j |C\cap S_j|t_j$ must be even, giving precisely $Pt=c$. Gaussian elimination yields $2^{d_B}$ candidates if consistent. For each candidate, disjointness and perfect matching are jointly necessary and sufficient. Streaming through the candidates and retaining one matching at a time gives the stated bounds. The component-parity matrix is not generally the full clause-incidence matrix.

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

*Existence of the graph families.* Marcus, Spielman and Srivastava [MSS15] construct infinite families of bipartite Ramanujan graphs of every degree $d\ge3$ by iterated two-lifts, starting with the complete bipartite graph $K_{d,d}$. Taking $d=4$ gives simple bipartite four-regular graphs of unbounded order with second-largest adjacency eigenvalue $\lambda_2\le2\sqrt3$. To see explicitly that these are vertex expanders, let $v=|V|$, let $A_G$ be the adjacency matrix and put $z=\mathbf1_U-(|U|/v)\mathbf1$. Then $z\perp\mathbf1$ and the Laplacian bound gives

$$|\delta_G(U)|=z^{\mathsf T}(4I-A_G)z\ge(4-\lambda_2)|U|(1-|U|/v).$$

Each outside neighbour accounts for at most four crossing edges. For $|U|\le v/2$, the claimed expansion thus holds with the uniform constant $\eta=(4-2\sqrt3)/8>0$. The negative eigenvalue $-4$ of a bipartite regular graph causes no problem for this Laplacian inequality, which uses the second-largest eigenvalue rather than the second-largest absolute value.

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

## 5. The affine defect problem

The preceding polynomial branches exploit specific geometry or rank structure. We now develop an exact residual formulation valid on arbitrary positive Exact-One inputs of arity at most three. It combines XOR and affine exclusion with subspace satisfiability and Fourier duality.

### 5.1. Parity and nonlinear defects

After Lemma 3.1, solve the parity equations $Ax=\mathbf1$ by Gaussian elimination. If consistent, denote the affine solution space by $\mathcal A=x_0+\operatorname{im}G$, where $G$ is an injective $n\times d$ parametrisation. On any ternary clause, odd parity permits precisely the three singleton states and the state $111$. Unary and binary clauses already agree with their parity constraints. For each ternary clause $T_j$, define

$$B_j=\mathcal A\cap\{x_i=1:i\in T_j\}.$$

**Theorem 5.1 (Exact defect representation and elimination).** The solution set is

$$\boxed{W(F)=\mathcal A\setminus\bigcup_jB_j.}\qquad\text{(5.1)}$$

Each nonempty defect has relative codimension at most two. If a defect equals the current affine space, reject. If a defect has codimension one, replace the space by its complementary affine hyperplane. Remove empty defects. Iterating these reductions takes polynomial time and preserves the exact solution set.

*Proof.* The odd-parity identity above proves (5.1). On a ternary clause, the three coordinate equations defining $111$ have at most two independent restrictions to the tangent space, since their sum is identically zero there. This remains true under further affine restrictions. A nonempty codimension-one affine subset is one half of the space, and its complement is the other half. Its removal can therefore be implemented by a single affine equation. Removing an empty defect changes nothing, and a full-space defect leaves no solution. Each nonterminal elimination deletes a defect or decreases dimension, so at most the initial number of defects plus the initial dimension such reductions are needed. Recomputing consistency and ranks after each step costs polynomial time.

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

## 6. Primal–dual and quadratic-phase compensation

### 6.1. Fourier duality

For $f:\mathbb F_2^k\to\mathbb Q$, write $\widehat f(\lambda)=\sum_u f(u)(-1)^{\lambda\cdot u}$ (unnormalised transform). The character orthogonality identity is the finite-group form of the MacWilliams–Forney duality [MW63, For11]. Here it produces a second exact computation of (5.2).

**Theorem 6.1 (Primal–dual defect sum).** Let $C=\operatorname{im}L$, $\rho=\dim C$, $k=2m$, and $C^\perp=\ker L^{\mathsf T}$. Then

$$\begin{aligned}
\#F&=2^{d-\rho}\sum_{u\in C}\prod_j g_j(u_j)\\
&=2^{d-k}\sum_{\lambda\in C^\perp}\prod_j (4[\lambda_j=0]-(-1)^{\lambda_j\cdot\beta_j}).
\end{aligned}\qquad\text{(6.1)}$$

The dimensions $d_P=\rho$ and $d_D=k-\rho$ satisfy $d_P+d_D=k$. Both sums can be evaluated exactly with polynomial working space, giving deterministic time $O^*(2^{\min(d_P,d_D)})$.

*Proof.* Each image point has $2^{d-\rho}$ preimages. For the dual form, insert the Fourier inverse of each factor into the sum over $z$; the character sum over $z$ vanishes unless $L^{\mathsf T}\lambda=0$, when it equals $2^d$. The local transform is $4[\lambda_j=0]-(-1)^{\lambda_j\cdot\beta_j}$. Basis computation for both spaces is polynomial. Enumerate their basis coefficients with a counter and accumulate signed integer products. The magnitude of a local transformed coefficient is at most four, and the total accumulator has $O(k+d)$ bits. A negative power of two in the displayed formula is handled by exact integer division at the end.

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

For completeness, each inner character sum has a polynomial exact evaluation. Let $q$ have polar form $B(s,t)=q(s+t)+q(s)+q(t)+q(0)$, an alternating bilinear form. Gaussian elimination splits the coordinates into paired directions with $B(e_i,f_i)=1$ and a radical. After this basis change the quadratic polynomial is a sum of independent pair terms $a_ib_i+\alpha_i a_i+\beta_i b_i$, linear terms on the radical, and a constant. A pair contributes $2(-1)^{\alpha_i\beta_i}$; a free radical coordinate contributes two if its linear coefficient vanishes, and zero otherwise. Multiplying the contributions computes the sum exactly, with polynomial bit length. Enumerate the $2^h$ basis combinations one at a time.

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

Hence $L(k)\le F_{k+1}\le\varphi^k$, with Fibonacci convention $F_1=F_2=1$. Every internal node has two children and polynomial local elimination cost; the depth is at most $\rho$. Depth-first traversal uses polynomial working space and constructs a witness at an accepting leaf. This gives the first term of (6.3). The second and third terms are the exact Fourier-dual and phase-grouping algorithms of Theorems 6.1 and 6.2. The parameters are computable in polynomial time; selecting a minimum exponent or interleaving the fixed evaluators gives the combined bound. The parity fallback from Theorem 3.2 is redundant here because $\rho\le d\le\lfloor n/2\rfloor$ and $\varphi<2$. Thus $\varphi^{n/2}= (1.2720196\ldots)^n$, with $n$ the compressed variable count. Finally, the exponents $a\rho$ and $2m-\rho$ meet at $\rho=2m/(1+a)$, and their smaller value is at most $2am/(1+a)$, which proves the bound in $m$.

The Fibonacci branching term is known, not a new branching constant. Arvind and Guruswami also give a faster randomised algorithm with time $O^*(1.5^r)$ in the subspace dimension $r$ [AG21, AG22]. In the effective paired-port representation that dimension is $\rho$. Our use of the deterministic method combines it with the exact residual parameters and the Fourier and phase quotients. Nagao, Seto and Teruyama [NST26] announce a deterministic $O^*(2^{n/2})$ algorithm for 2-CNF in a subspace; their variable parameter is not automatically our compressed variable count or residual rank. No full-proof comparison to that announcement is made here.

A witness can be recovered by fixing variables successively and calling an exact decision procedure, or directly from an accepting Fibonacci branch. For the count-based evaluators, the numerical bounds in (6.3) need not be monotone under every variable restriction; (6.3) states the decision bound, not a parameter-preserving self-reduction bound.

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

*Proof.* The three nonzero entries of the indicator $E$ give the normalized vector directly. The identity $E(a,b,c)=a\oplus b\oplus c\oplus abc$ gives $(-1)^{E(a,b,c)}=(-1)^{a+b+c}(-1)^{abc}$, proving the gate equality.

The W state is a known entanglement class [DVC00]; the observation identifies the local relation with that state, rather than claiming a new quantum state or an efficient preparation of the global satisfying-assignment state. For each reduced quadratic defect $q_j$, the diagonal phase $(-1)^{q_j(t)}$ is a Clifford operation: a constant term is a global sign, linear terms are $Z$ gates and quadratic terms are controlled-$Z$ gates. The polynomial-time evaluation of its individual Gauss sum is consistent with the classical theory of quadratic forms and stabilizer circuits [DD03, AG04].

**Proposition 6.5 (Exact quantum amplitude of the phase quotient).** Use the coordinates and parameters of Theorem 6.2. Choose a basis $q_1,\ldots,q_h$ of the quadratic defect space $Q$ and define a diagonal unitary on $\rho+h$ qubits by

$$D|t,s\rangle=(-1)^{\sum_{j=1}^h s_jq_j(t)}|t,s\rangle,$$

where the exponent is evaluated modulo two. For $U=H^{\otimes(\rho+h)}D H^{\otimes(\rho+h)}$ one has

$$\boxed{\langle 0^{\rho+h}|U|0^{\rho+h}\rangle=\frac{\#F}{2^d}.}\qquad\text{(6.4)}$$

The circuit can be constructed uniformly in polynomial time from the reduced system and has polynomially many gates in the set $\{H,Z,\mathrm{CZ},\mathrm{CCZ}\}$; the selector polynomial has zero constant term. In this formula $\#F$ is the reduced affine count of Theorem 6.2, not a count with unaccounted occupancy multiplicities.

*Proof.* Expanding both Hadamard layers gives the amplitude $2^{-(\rho+h)}\sum_{t,s}(-1)^{\sum_j s_jq_j(t)}$. The inner sum over $s$ is $2^h$ when every basis equation vanishes and zero otherwise, by binary character orthogonality. Since the basis spans all defects, the number of such effective assignments is $2^{\rho-d}\#F$. Substitution proves (6.4). The phase polynomial in $(t,s)$ has degree at most three. Its multilinear monomials give respectively global, single-qubit, two-qubit and three-qubit phase gates; there are at most polynomially many in $\rho+h$. The basis is computed by the coefficient elimination of Theorem 6.2, so the construction is uniform.

The amplitude is nonnegative, and it vanishes precisely when the reduced system is unsatisfiable. However, the probability of observing the all-zero output is its square, not its amplitude. Equivalently, starting from uniform superpositions and applying $D$ followed by Hadamards on the $s$ register alone maps each $|t\rangle$ to $|t\rangle|q_1(t),\ldots,q_h(t)\rangle$. Measuring zero in the latter register has probability $p=\#F/2^d$; conditioned on this outcome the first register is the uniform superposition of effective satisfying assignments. This postselection does not come for free. For an instance with a single effective solution, $p=2^{-\rho}$; amplitude amplification of this preparation takes order $2^{\rho/2}$ calls, up to polynomial gate overhead, in the generic search regime [BHMT02]. The identity alone supplies no uniform polynomial-cost nonvanishing test.

**Lemma 6.5a (Phase rank and solution density).** Let $M$ be the number of effective satisfying assignments $t\in\mathbb F_2^\rho$ of the residual defect system. If $M>0$, then

$$\boxed{M\ge 2^{\max(0,\rho-h)}.}$$

*Proof.* Select a basis of $Q$ from the original defect functions, rather than an arbitrary basis of their linear combinations. Each selected function $q_i$ is a product $\ell_i(t)k_i(t)$ of two affine Boolean forms. Choose a satisfying assignment $t^*$. For each of the $h$ selected functions at least one factor vanishes at $t^*$; choose such a factor and impose its vanishing as an affine equation. The resulting affine system is consistent, since it contains $t^*$, and its coefficient rank is at most $\min(h,\rho)$. Its solution space has dimension at least $\max(0,\rho-h)$. Every point of this space makes all selected products zero, hence makes every original defect function zero by linear span. This proves the claimed lower bound.

In particular, for a satisfiable residual system the density in (6.4) satisfies $p=M/2^\rho\ge 2^{-\min(\rho,h)}$. Here $M$ counts effective assignments; the reduced affine count is $\#F=2^{d-\rho}M$ and no occupancy weights are included.

**Comparison of classical and quantum upper bounds.** If $M=1$ and $\rho>0$, Lemma 6.5a implies $\rho\le h\le m$. Consequently $2m-\rho\ge\rho$ and $h\ge\rho$. The minimum in (6.3) is therefore exactly $\varphi^\rho$, since $\varphi<2$. The numerical conditions $\rho\ge4m/3$ or $h\le\rho/2$, under which the dual or phase exponent would be at most $\rho/2$, are both impossible in this unique-effective-solution regime. The generic amplitude-amplification scale for the same regime remains $2^{\rho/2}$, up to polynomial gate overhead. This compares the specified upper-bound expressions, not optimal classical and quantum runtimes, and proves no quantum speedup. For general satisfiable residual systems the marked fraction is $p=M/2^\rho$ and the generic amplification cost scales as $p^{-1/2}$; the density bound above gives a corresponding upper bound of $2^{\min(\rho,h)/2}$ on that scale. This is not a deterministic nonvanishing test. The selector circuit can have cubic phases, so efficient classical Gauss-sum evaluation of individual quadratic phases does not make the entire circuit a stabilizer circuit [DD03, AG04, Mon17].

## 7. Recursive algebraic interfaces

The preceding bounds evaluate a single residual system globally. A recursive hypergraph can instead organise factors into smaller exact subsystems, and select among the evaluators for each independent block. The relevant algebraic interface is not necessarily a set of original graph vertices.

**Theorem 7.1 (Factor-respecting decomposition).** For a set $J$ of complete defect blocks, let $U_J$ be the span of their linear forms in the dual of the effective primal coordinate space. If the blocks partition into $J_1,\ldots,J_s$ with $\dim(\sum_i U_{J_i})=\sum_i\dim U_{J_i}$, their feasible assignments factor over independent effective coordinates. In particular, if $\rho_i=\dim U_{J_i}$, $m_i=|J_i|$ and $h_i$ is the corresponding local quadratic-phase rank, their joint decision costs at most

$$O^*\!\left(\sum_{i=1}^s\min\{\varphi^{\rho_i},2^{2m_i-\rho_i},2^{h_i}\}\right).\qquad\text{(7.1)}$$

*Proof.* Rank additivity makes the image of the combined map the Cartesian product of the separate images. All factors belong entirely to one block, so feasibility is the conjunction of independent local feasibility predicates. Evaluate each using Theorem 6.3's local residual branches.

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

All the bases, intersections, decompositions and restriction maps are computable by Gaussian elimination in polynomial time. Each child table contains at most $2^w$ entries; a merge checks at most $2^{2w}$ pairs, each with polynomial overhead. The polynomial number of tree nodes yields $2^{O(w)}\operatorname{poly}(N)$ time. At the root $O_t=\{0\}$, so $I_t=\{0\}$: the root table contains the unique empty functional precisely when the original system is satisfiable.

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

In any linear dependence of these multilinear polynomials, examine $a_u b_v$ for each edge $uv$. It occurs only in that edge's colour-2 phase, since the graph is simple. Hence all colour-2 coefficients vanish. The monomials $a_u a_v$ and $b_u b_v$ then force the other edge coefficients to vanish. Finally $a_u b_u$ forces each vertex coefficient to vanish. Thus the phase functions are linearly independent and $h=m=v+3e$.

An isolated vertex would instead have three identical incidence columns; its independent factor of three can be counted separately. In the stated class, the global dual dimension is $2m-\rho=6e$. In particular the global phase dimension is not a separator width, and the phase quotient has no dimension reduction on this encoding. The bound (6.3) specialises to $O^*(\varphi^{2v})$, since $e\ge v/2$. This is an upper bound from the general Exact-One method, not a competitive claim about specialised three-colouring algorithms.

**Theorem 7.4 (Exact graph-to-algebra boundary identity).** Let $E_G=E_A\sqcup E_B$ be an edge partition and let $S=V(E_A)\cap V(E_B)$ be its middle set, where $V(E_X)$ denotes the endpoints of edges of $E_X$. Keep the three colour defects of each edge together. Assign every vertex factor to a side containing at least one incident edge (the *homing rule*). With $T_u=\{(a,b,c)\in\mathbb F_2^3:a+b+c=0\}$ and the direct-sum identification of the tangent space in Theorem 2.2,

$$\boxed{U_A\cap U_B=\bigoplus_{u\in S}T_u^*,\quad
\lambda(A,B)=2|S|.}\qquad\text{(7.2)}$$

*Proof.* The three defects of the edge $uv$ have linear forms given by the three coordinate restrictions at each endpoint. At $u$ these restrictions span $T_u^*$, and similarly at $v$; thus the bundle spans $T_u^*\oplus T_v^*$. A vertex factor spans its own $T_u^*$, and under the homing rule this subspace already belongs to the corresponding edge span. Therefore $U_A=\bigoplus_{u\in V(E_A)}T_u^*$ and likewise for $U_B$. Intersections of sums of these independent coordinate blocks are obtained by intersecting the index sets. Their dimensions are twice the size of the intersection, which proves (7.2).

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

Finally Robertson and Seymour [RS91, (5.1)] give $\operatorname{bw}(G)\le\operatorname{tw}(G)+1\le\tfrac32\operatorname{bw}(G)$ in the stated width regime. By [T] and Theorem 2.2, $\tau=2\operatorname{tw}(G)+1$. Combining these relations with (7.3) proves (7.4).

**Relation to the blow-up.** The same two-dimensional block $T_u$ underlies both the two selected basis indices over vertex $u$ in the universal clique blow-up and the algebraic boundary contribution $T_u^*$. In a homed edge cut, (7.2) is exactly the number of vertices of the embedded blow-up over the middle set. This is the connection between support-overlap geometry and recursive evaluation for the canonical encoding. Proposition 7.2 gives an upper bound $O^*(2^{2w})$ for a supplied decomposition of width $w$; an edge-bundle tree therefore gives an upper bound $O^*(16^{\operatorname{bw}(G)})$, including pairwise merges. This bound does not require the global phase dimension to be small, and does not improve the usual specialised colour-table algorithms. By Theorem 4.1 the exhibited expanders have linearly large middle sets in every edge tree; their algebraic width is also linear by (7.3), yet a full witness can be constructed in linear graph time. The width is an exact structural parameter and a sufficient condition for the supplied-decomposition algorithm, not a necessary condition for efficient decision.

### 7.3. Hybrid evaluation by conditional phase sums

Let $w_t=\dim I_t$, $r_t=\dim U_t$, and let $Q_t$ denote the span of *all* defect phase functions below node $t$, written on $U_t^*$. Put $H_t=\dim Q_t$. For a boundary functional $\alpha\in I_t^*$, let $C_t(\alpha)$ count the feasible functionals on $U_t$ extending $\alpha$. Then

$$C_t(\alpha)=2^{-H_t}\sum_{q\in Q_t}
\sum_{\substack{\ell\in U_t^*\\\ell|_{I_t}=\alpha}}(-1)^{q(\ell)}.$$

Each $\alpha$ extends to $U_t$ and its extensions form an affine space of dimension $r_t-w_t$. Substitution leaves the phase functions quadratic. By the Gauss-sum computation in Theorem 6.2, a fixed entry is computable in $O^*(2^{H_t})$ time and polynomial working space. It belongs to the existential interface exactly when $C_t(\alpha)>0$.

**Proposition 7.6 (Exact hybrid node evaluation).** Given the child tables of an internal node $t$ with children $a,b$, the explicit table $\mathcal R_t$ can be constructed in time

$$O^*(\min\{2^{w_a+w_b},\,2^{w_t}D_t\}).\qquad\text{(7.5)}$$

Here $D_t=\min\{\varphi^{r_t-w_t},2^{H_t}\}$. The output table requires at most $2^{w_t}\operatorname{poly}(N)$ bits. A sharper direct-evaluation estimate is obtained by summing the residual decision bounds of Theorem 6.3 separately over boundary assignments, with all parameters recomputed after the corresponding restriction.

*Proof.* The first term is the exact merge of Proposition 7.2, which enumerates at most $2^{w_a+w_b}$ pairs of child entries. For the second, enumerate the $2^{w_t}$ boundary values and either decide their restricted systems by deterministic Fibonacci branching or evaluate their conditional phase sums. The effective rank after fixing the boundary and eliminating defects is at most $r_t-w_t$, while substitution cannot increase the span of quadratic functions. This proves the two direct bounds. The estimated exponents depend only on polynomially computable ranks, and one may choose the smaller construction bound. For each boundary assignment that is not already solved by elimination, the adaptive bound can also use its actual remaining defect count, effective rank and restricted phase rank. The unrestricted dual dimension is not assumed to be preserved by restriction. Every chosen method produces the same interface table by the definition of $C_t$, so subsequent merges remain exact. Summing the node costs, with leaf construction and preprocessing, gives the total work for the supplied tree. The working memory includes the explicit tables and is not in general polynomial in the input length.

The dimension $H_t$ is cumulative. A small number of new phases introduced at a node does not imply a small representation of the function obtained from its descendants. Indeed the colouring encoding admits a tree with at most five newly introduced phases at an augmented edge leaf (three edge defects and up to two vertex factors), and no new defects at internal nodes. A uniform exact algorithm that reduced the *entire* per-node construction, storage and merge work to $2^{O(\min(w_t,h_t^{\mathrm{new}}))}\operatorname{poly}(N)$ for such a tree would therefore decide arbitrary three-colourability in polynomial time. This would establish $P=NP$. The conditional phase identity and (7.5) do not provide that local replacement: sums of quadratic-phase contributions may require a growing number of distinct boundary terms.

### 7.4. Effective support and basis selection

For a scalar contraction $Z=f^{\mathsf T}g$ over a field, every invertible $H$ satisfies

$$Z=(Hf)^{\mathsf T}(H^{-\mathsf T}g).$$

This preserves the value and formal dimension, not the nonzero intersection support. For example, with $f=g=(1,1)^{\mathsf T}$ and $H=\begin{pmatrix}1&1\\1&-1\end{pmatrix}$, the transformed vectors are $(2,0)^{\mathsf T}$ and $(1,0)^{\mathsf T}$. Taking tensor powers reduces $2^t$ nonzero products to one without changing the value $2^t$. The example is constructive because the tensor factors are supplied explicitly.

For arbitrary nonzero $f$, some invertible $H$ sends $f$ to the first coordinate vector; the corresponding first transformed dual coordinate then equals $Z$. This proves that small support exists abstractly even for difficult contractions. It does not give a polynomial procedure for obtaining or evaluating that coordinate from a compact specification. Transformations on internal ports cancel in compatible pairs; their construction, storage and application must be charged. Over the Boolean semiring, invertible square matrices with Boolean inverses are permutations, so this kind of cancellation requires a different algebraic lift. Ring lifts may use negative terms; a count modulo a fixed prime can vanish despite satisfiability. Exact decision requires a justified nonvanishing test, not simply a change of ring.

## 8. Uniform work and the remaining mathematical question

Let the evolutionary system be a sequence of retained verified rules and objects, with $\mathfrak G_t\subseteq\mathfrak G_{t+1}$. Every finite derivation is contained in some finite stage of $\bigcup_t\mathfrak G_t$. This is independent of whether the stage can be found efficiently. A uniform evaluator must select and execute effective rules; it cannot query an infinite mathematical union as a free oracle. Reusing an established input-independent rule has zero *rediscovery* charge, but construction and execution on a new input are counted.

**Proposition 8.1 (Finite-prefix resource certificate).** Suppose every nonterminal state has an effective next transition of integer work $w_i\ge1$, preserving the decision semantics. Suppose an input-relative nonincreasing counter $0\le u_i\le p(N)$ and nonnegative potential $\Psi_i$ satisfy

$$\Psi_0\le B(N),\qquad w_i+\Psi_{i+1}-\Psi_i\le Q(N)(u_i-u_{i+1}),$$

for fixed polynomials $p,B,Q$. If initialization and terminal output are polynomial, then the execution terminates in polynomial time and returns the correct answer (assuming exact terminal semantics).

*Proof.* Every finite prefix has total work at most $Q(N)(u_0-u_g)+\Psi_0-\Psi_g\le Q(N)p(N)+B(N)$. An infinite execution would have arbitrarily large prefix work, contradicting this bound. The effective-next-transition hypothesis ensures the run reaches a terminal state. Adding initialization and output proves the claim.

The extremal cycle, matching, cone and bounded-width branches above have explicit finite polynomial schedules under their stated hypotheses. A polynomial operation-count bound supplies a counter with zero potential for those branches. For arbitrary residual instances no such polynomial certificate is proved. Proposition 8.1 is a sufficient verification format, not a mechanism that generates polynomiality automatically. More generally, an exponential upper bound is not a superpolynomial lower bound.

**Proposition 8.2 (The remaining target).** Let $\mathcal C$ be the class of paired-port affine instances (5.2) with an explicitly encoded subspace and one forbidden pair per block. The following are equivalent:

1. $P=NP$.
2. $\mathcal C$ admits a uniform deterministic polynomial-time exact decision procedure.
3. Positive Exact-One admits a uniform deterministic polynomial-time exact decision procedure.

*Proof.* The class $\mathcal C$ belongs to NP. Theorem 5.1 reduces Positive Exact-One to it in polynomial time (trivial outcomes can be mapped to fixed yes/no instances). Proposition 2.1 gives the last equivalence.

This is the precise open evaluation problem, not an additional claim of progress toward its solution. The global dimension, dominance number, ordinary interface cardinality and factor-grouped algebraic width are useful parameters for particular algorithms. None is imposed as a necessary condition on all algorithms. A polynomial decision procedure may avoid computing the exact count or materialising the root relation entirely. Conversely, an exact rational counting representation for every Exact-One input would also compute a #P-complete counting problem [CH96]. Counting is not required by the official P versus NP problem [Cook].

There is no need to evaluate an infinite sequence of inputs in order to prove a uniform bound. One finite derivation of fixed constants $C,k$ with $T_D(F)\le C N^k$ for every input would suffice. The distinction between explicit input length and expanded representation length is essential: a direct encoding of an exponential-time computation may have exponentially many constraints in the original input size. A polynomial procedure on the expanded instance would not thereby collapse EXPTIME. Similarly, the existence of a finite lookup table at each input size does not establish a uniform polynomial-time algorithm. The standard resource classes and hierarchy theorems make this distinction precise [AB09].

### 8.1. Time, space and the size of the represented domain

Resource bounds are measured in the original explicit input length $N$, not the size of an expanded relation. In the standard deterministic and nondeterministic models [AB09],

$$\begin{aligned}
P&\subseteq NP\subseteq\mathrm{PSPACE}\subseteq\mathrm{EXPTIME},\\
\mathrm{EXPTIME}&\subseteq\mathrm{NEXPTIME}\subseteq\mathrm{EXPSPACE}.
\end{aligned}$$

Here PSPACE permits polynomial working space; EXPTIME, NEXPTIME and EXPSPACE permit respectively deterministic time, nondeterministic time and deterministic space of the form $2^{N^{O(1)}}$. The hierarchy theorems establish $P\subsetneq\mathrm{EXPTIME}$ and $\mathrm{PSPACE}\subsetneq\mathrm{EXPSPACE}$, not all adjacent separations in the displayed chain. The distinction between representation and execution is consistent with the classical universal-machine model [Tur36]. An exponential-time algorithm using polynomial space does not establish an exponential lower bound on its language. TQBF, for example, is PSPACE-complete, and an arbitrary TQBF query cannot be treated as a free constant-cost operation of a classical polynomial-time evaluator. If an expanded representation has size $M=2^{\Theta(N)}$, even polynomial work in $M$ can be exponential in $N$. Any general uniform evaluation certificate must instead charge all construction, transformations and execution in terms of $N$.

## 9. Conclusion

The extremal parity-rank classification gives an exact structural and computational result: all compressed systems with $n=2r$ are satisfiable, and both witnesses and original model counts can be computed in polynomial time. Rank equality precludes nontrivial occupancy classes in the normalised system; only the free-variable factor remains. The expander construction separates the cardinality of globally extendible interface relations from the work of finding a complete colouring. These statements hold for families of unbounded instance size. Together with the canonical graph-to-algebra identity $\lambda=2|S|$, they specify how the structure of the universal blow-up is reflected in the algebraic interface, while distinguishing that structure from the cost of an actual evaluator.

The general affine formulation has a deterministic polynomial-space evaluation bound (6.3), with independent-block and recursive extensions (7.1) and (7.5). Its Fibonacci branching component is due to Arvind and Guruswami; the Fourier and phase methods supply complementary parameter-dependent bounds. The specialised general-variable bounds of exact satisfiability algorithms are substantially stronger in their own variable parameter: Byskov, Madsen and Skjernaa obtained $O(2^{0.1379n_0})$ for Exact-3-SAT [BMS03], and Wahlström later gave $O^*(1.0984^{n_0})$ [Wah07, Theorem 57], where $n_0$ is their input variable count. The bound $O^*(\varphi^{n/2})$ here is not a claimed improvement over those algorithms. Its purpose is to relate parity rank, residual structure, dual dimension and phase dimension within one exact representation and evaluator selection rule. Lemma 6.5a further relates phase rank to effective solution density and identifies the Fibonacci term as the minimum in (6.3) whenever the effective solution is unique.

The principal candidates for distinct contributions are the post-occupancy extremal rank classification with exact counting and triviality of occupancy compression, the separation for globally extendible RGB interfaces, and the exact graph-to-algebra integration in the canonical encoding. The ingredients of these results are related to established incidence, matching and subspace-decomposition methods; priority of the particular structure statements has not yet been exhaustively established. Proposition 8.2 isolates the remaining uniform evaluation question for the full NP-complete language. The established algorithms and representation theorems identify precisely the structural conditions under which the stated resource bounds apply.

## Organizational research context

A secondary research objective is Organizational General Intelligence (OGI): the hypothesis that a persistent, model-independent organisation of specialised AI workers, with shared knowledge, task allocation, critical review and correction, can contribute to independently verifiable scientific discovery beyond isolated model use under comparable resource conditions. This investigation is a case study, not a controlled demonstration of that hypothesis. The mathematical arguments are independent of organisational claims. The research record includes failed or interrupted verification missions and a final submitted mission that returned no result; these are not independent mathematical confirmations. The companion technical supplement describes the execution evidence separately.

## Author contribution and acknowledgements

Björn Tonn developed the guiding mathematical logic and conceptual architecture of this investigation and directed its scientific development: the universal support-overlap construction, the distinction between the existence of a mathematical object and the cost of evaluating it, and the use of evolving symbolic representations to separate exponential state spaces from actual computational work. The research was carried out with AI assistance, using tools provided by OpenAI and Anthropic, for literature discovery, development and checking of derivations, critical review, and manuscript preparation. The AI-assisted derivations and checks are not represented as work performed independently by the author. The author retains responsibility for the mathematical claims and the final text. The companion technical supplement records the research process separately from the mathematical arguments.

## References

[T] B. Tonn, *Linear Overlap Invariants of Positive Exact-One Satisfiability and Their Relation to Hardness Magnification*, preprint, 22 November 2026, version 0.25 (final). Zenodo. [record 24388412](https://zenodo.org/records/24388412).

[Sch78] T. J. Schaefer, *The complexity of satisfiability problems*, STOC 1978, 216–226. [doi:10.1145/800133.804350](https://doi.org/10.1145/800133.804350).

[Cook] S. A. Cook, *The P versus NP Problem*, Clay Mathematics Institute, official problem description. [official problem description](https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf).

[MSS15] A. Marcus, D. A. Spielman and N. Srivastava, *Interlacing families I: Bipartite Ramanujan graphs of all degrees*, Annals of Mathematics 182 (2015), 307–325. <https://annals.math.princeton.edu/2015/182-1/p07>.

[BMS03] J. M. Byskov, B. A. Madsen and B. Skjernaa, *New Algorithms for Exact Satisfiability*, BRICS Report Series RS-03-30 (2003). <https://www.brics.dk/RS/03/30/index.html>.

[Wah07] M. Wahlström, *Algorithms, measures and upper bounds for satisfiability and related problems*, doctoral dissertation, Linköping University, Linköping Studies in Science and Technology, Dissertations 1079 (2007), Theorem 57. <https://urn.kb.se/resolve?urn=urn:nbn:se:liu:diva-8714>.

[AB09] S. Arora and B. Barak, *Computational Complexity: A Modern Approach*, Cambridge University Press (2009), Chapters 2–5.

[MW63] F. J. MacWilliams, *A theorem on the distribution of weights in a systematic code*, Bell System Technical Journal 42, 79–94 (1963). Historical source for the code-duality identity; the identity used here is proved directly in Theorem 6.1.

[For01] G. D. Forney Jr., *Codes on graphs: Normal realizations*, IEEE Transactions on Information Theory 47, 520–548 (2001). [doi:10.1109/18.910573](https://doi.org/10.1109/18.910573).

[For11] G. D. Forney Jr., *Codes on graphs: Duality and MacWilliams identities*, IEEE Transactions on Information Theory 57, 1382–1397 (2011). [arXiv:0911.5508](https://arxiv.org/abs/0911.5508).

[Kas08] N. Kashyap, *A decomposition theory for binary linear codes*, IEEE Transactions on Information Theory 54 (2008). [arXiv:cs/0611028](https://arxiv.org/abs/cs/0611028).

[RS91] N. Robertson and P. D. Seymour, *Graph minors. X. Obstructions to tree-decomposition*, Journal of Combinatorial Theory, Series B 52(2), 153–190 (1991), (5.1). [doi:10.1016/0095-8956(91)90061-N](https://doi.org/10.1016/0095-8956(91)90061-N).

[JKO21] J. Jeong, E. J. Kim and S.-i. Oum, *Finding branch-decompositions of matroids, hypergraphs, and more*, SIAM Journal on Discrete Mathematics 35(4), 2544–2617 (2021). [doi:10.1137/19M1285895](https://doi.org/10.1137/19M1285895).

[AG21] V. Arvind and V. Guruswami, *CNF satisfiability in a subspace and related problems*, IPEC 2021, Article 5. [doi:10.4230/LIPIcs.IPEC.2021.5](https://doi.org/10.4230/LIPIcs.IPEC.2021.5). Full preprint: [arXiv:2108.05914](https://arxiv.org/abs/2108.05914), Section 1.2.1.

[AG22] V. Arvind and V. Guruswami, *CNF satisfiability in a subspace and related problems*, Algorithmica 84, 3276–3299 (2022). [doi:10.1007/s00453-022-00958-4](https://doi.org/10.1007/s00453-022-00958-4).

[NST26] A. Nagao, K. Seto and J. Teruyama, *A deterministic $O^*(2^{n/2})$-time algorithm for 2-CNF satisfiability in a subspace*, IEICE technical meeting, 21 May 2026. <https://ken.ieice.org/ken/paper/20260521McuY/eng/>. Public title and abstract checked; full proof not assessed.

[CH96] N. Creignou and M. Hermann, *Complexity of generalized satisfiability counting problems*, Information and Computation 125, 1–12 (1996). Counting dichotomy for Boolean constraint languages.

[Tur36] A. M. Turing, *On computable numbers, with an application to the Entscheidungsproblem*, Proceedings of the London Mathematical Society (2) 42 (1936–1937), 230–265. [doi:10.1112/plms/s2-42.1.230](https://doi.org/10.1112/plms/s2-42.1.230).

[Deu85] D. Deutsch, *Quantum theory, the Church–Turing principle and the universal quantum computer*, Proceedings of the Royal Society of London A 400 (1985), 97–117. [doi:10.1098/rspa.1985.0070](https://doi.org/10.1098/rspa.1985.0070).

[DVC00] W. Dür, G. Vidal and J. I. Cirac, *Three qubits can be entangled in two inequivalent ways*, Physical Review A 62 (2000), 062314. [doi:10.1103/PhysRevA.62.062314](https://doi.org/10.1103/PhysRevA.62.062314).

[DD03] J. Dehaene and B. De Moor, *Clifford group, stabilizer states, and linear and quadratic operations over GF(2)*, Physical Review A 68 (2003), 042318. [doi:10.1103/PhysRevA.68.042318](https://doi.org/10.1103/PhysRevA.68.042318).

[AG04] S. Aaronson and D. Gottesman, *Improved simulation of stabilizer circuits*, Physical Review A 70 (2004), 052328. [doi:10.1103/PhysRevA.70.052328](https://doi.org/10.1103/PhysRevA.70.052328).

[BHMT02] G. Brassard, P. Høyer, M. Mosca and A. Tapp, *Quantum amplitude amplification and estimation* (2002). [arXiv:quant-ph/0005055](https://arxiv.org/abs/quant-ph/0005055).

[Mon17] A. Montanaro, *Quantum circuits and low-degree polynomials over F2*, Journal of Physics A: Mathematical and Theoretical 50 (2017), 084002. [doi:10.1088/1751-8121/aa565f](https://doi.org/10.1088/1751-8121/aa565f).
