# SEP-006 — Exact clique factorization and edge ownership

2026-12-15. Based on JSP-000847 / Erdos 1017, Peilin Liu's submitted proof, PR #4693, pinned Apache-2.0 source under ../upstream/jsp-000847/. The source includes the author's original build and axiom logs, which are not independent SEP verification. The results below are elementary identities or direct consequences, not novelty or award claims.

## A. Conflict-free cyclic matching classes

Let X be a finite vertex set of size m>=1, E any set of unordered distinct-endpoint pairs in X. Assign distinct labels in Z/mZ to X. Color a pair {u,v} by label(u)+label(v) modulo m. Each color class is a matching: two same-colored pairs sharing u must have the same second endpoint by cancellation and injectivity.

For q<=m, retaining the q largest color classes retains at least ceil(q*|E|/m) edges. This follows from the average of all class sizes. The q-class choice can be made from a histogram without solving an optimal edge-coloring problem. It is not necessarily the globally optimal choice among all q-edge-colorable subgraphs.

Source: Erdos1017/MatchingColors.lean and FiniteAveraging.lean.

## B. Certified triangle packing with a missing-edge budget

Let X,Y be disjoint, both nonempty. E is the internal edge set of X; assign each of q=min(|X|,|Y|) retained matching classes to a distinct apex in Y. For every retained edge {u,v} construct a triangle {u,v,apex} only if both cross edges are present.

These triangles are edge-disjoint: their internal edges are distinct, and reuse of a cross edge would require two edges of the same matching class to share an endpoint. Each rejected retained edge can be charged to one missing cross edge. The charge is injective by the same matching property. If b is the number of missing cross edges, then the number t of accepted triangles satisfies

t >= max(0, ceil(q*|E|/|X|)-b).

Completing the packing with single-edge blocks gives a clique partition of size e(G)-2t, since each triangle replaces three single-edge blocks by one. Additional partitions of disjoint edge sets can be combined, preserving unique ownership. This argument supplies a constructive bound, not an optimal clique partition algorithm.

Fixture: X={0,1,2,3} has all six internal edges. Y={a,b} has no internal edge. Assign color 1 to a and color 3 to b; each class has two edges. Include all eight cross edges except {0,a}. Exactly three of the four candidates are triangles. The graph has 13 edges, so a packing of three triangles plus four single edges yields seven blocks. The bound gives t>=ceil(2*6/4)-1=2, while choosing the largest classes actually gives four candidates, hence the sharper t>=3. Explicit triangles: {2,3,a}, {0,3,b}, {1,2,b}; their nine edges are pairwise distinct.

Source: Erdos1017/TriangleCandidates.lean, Repacking.lean and PackingEdgeCount.lean.

## C. Exact bilinear join contraction over a clique partition

Let G be a finite simple undirected graph and C an edge-disjoint clique partition: every graph edge belongs to exactly one clique, and every clique has at least two vertices. Vertices may occur in multiple blocks. If b_C is the Boolean incidence column of clique C, the adjacency matrix is exactly

A = sum_C (b_C b_C^T - diag(b_C)).

For scalar vectors f,g over a commutative ring, this gives the ordered edge-join aggregate

sum_{(u,v): {u,v} in E(G)} f(u)g(v)
= sum_C [(sum_{u in C} f(u)) (sum_{v in C} g(v)) - sum_{u in C} f(u)g(u)].

The left side counts both edge orientations and excludes loops. Each off-diagonal entry is correct by unique edge ownership. The diagonal is explicitly removed, once for each block occurrence. For a semiring without subtraction, this expression cannot be used directly; use a different exact proof or disjoint ordered partitions.

If the edge weights are a sum of r separable terms, the contraction applies to each term, using O(r sum_C |C|) arithmetic operations after an exact clique partition is available. The partition construction and certification cost must be accounted for. No universal acceleration or production implementation is claimed.

Fixture: two cliques {0,1,2} and {2,3,4}, sharing just vertex 2. Let f=g=(1,2,3,4,5). Block contributions are 6^2-(1+4+9)=22 and 12^2-(9+16+25)=94. Their sum 116 equals twice the sum of products on the six unordered edges: 2*(2+3+6+12+15+20)=116. The shared vertex does not double-count any edge. Overlapping cliques {0,1,2} and {1,2,3} would double-count edge {1,2}; they are not a valid partition.

Certificate checks: each block is a clique, no edge occurs twice, and every edge is covered. For a packing, the exact residual graph can be represented separately. The cardinality conservation check e(G)=sum_C binom(|C|,2) is necessary but does not replace checking membership and unique ownership.

This is a direct algebraic consequence of the edge ownership and conservation lemmas in Erdos1017/PackingEdgeCount.lean, not an assertion that the imported theorem itself is a query engine.

## Scope and next integration gate

- All 39 files in the pinned JSP-000847 source tree imported, including original license, attribution, source hashes and audit logs. Independent Lean compilation was not performed. Some source comments say UNCOMPILED despite the supplied successful audit log; SEP preserves both and does not resolve that discrepancy by asserting a new build.
- Other candidate source repositories checked for LICENSE at pinned commits: jackanderson123456/jsp000237-lean (717bb98f744ba6f17c662dfbfe1134aa5ad5d1de), 1athena/jsp-formalizations (43e040362cb0cc1f46f65c21ebd74e3e6cbf5b62), peilinliu66-dev/number-theory-notes (13a5f699f19ba3d0d8a31c215eca3cff9426f656), and Ghuffy1/erdos790-jsp (0a69771b18df655fe47af2d5fb78a7d125fcd5f0). All returned 404; no source copied from those candidates.
- The examples are exact hand computations, not executed tests or benchmarks. No RustedDuck modifications, CI, or paid runs. Before any new Rust code, audit existing graph, factorized join, clique and tensor operators across relevant branches, then reuse existing implementations where possible.
