# SEP-003 — Sparse normalization and sunflower certificates

2026-12-15. Mathematical method extraction from JSP-000393 (Schinzel, formalization by Ryan Bethencourt) and JSP-000572 (Frankl, formalization by Ryan Bethencourt). See the two pinned SOURCE.json manifests. These derivations are known mathematical techniques or direct consequences, not novelty or award claims.

## A. Exact sparse polynomial normalization

Let P be a nonzero polynomial over a characteristic-zero field. Write P=X^a Q with a the smallest support exponent and Q(0) nonzero. Let d be the gcd of the exponents in Q (with gcd 0 for constant Q). If Q is nonconstant, d>0, and Q=R(X^d). Both support counts of P and P^2 equal those of R and R^2 respectively. Their exponent spans shrink by d after shifting; this preserves every coefficient, not just the count.

Moreover gcd(support Q^2)=gcd(support Q). Proof: any divisor of all exponents of Q divides all exponents of Q^2. Conversely assume a positive integer D divides all exponents of Q^2 but not all exponents of Q. Choose the smallest offending exponent e in Q. In the coefficient of X^e in Q^2, terms with both exponents positive and smaller than e cannot occur: both exponents would be divisible by D, contradicting D not dividing e. The coefficient therefore equals 2 Q(0) Q_e, nonzero in characteristic zero. Contradiction. The two positive gcds coincide; constants are handled separately.

Fixture P=X^100+3X^130-2X^160: a=100, d=30, R=1+3X-2X^2. R^2=1+6X+5X^2-12X^3+4X^4. Support counts 3 and 5, while exponent span of P^2 reduces from 120 to 4. In characteristic 2 the equality fails: (1+X)^2=1+X^2. Do not apply a characteristic-zero inverse normalization over GF(2).

Potential application: canonicalize exact sparse exponent patterns for convolution or symbolic polynomial caches. A cache key must preserve coefficients and the exponent map; two normalized patterns alone are not equality of original polynomials. Arithmetic work may not improve when storage is already sparse. No implementation added.

Source: upstream/jsp-000393/Erdos485/BasicLemmas.lean.

## B. Root multiplicity bound via Euler moments

For P=sum_{i=1}^t c_i X^{e_i}, distinct nonnegative exponents, nonzero coefficients, and nonzero root r in a characteristic-zero field, the multiplicity m satisfies m <= t-1.

Proof: let E=X d/dX. If the multiplicity is at least t, E^j P(r)=0 for j=0,...,t-1, since E^j is a linear combination of derivatives of orders <=j with polynomial coefficients. But E^j P(r)=sum_i e_i^j c_i r^{e_i}. The Vandermonde matrix on the distinct exponents is invertible, so each c_i r^{e_i}=0, impossible.

This gives a certificate for excluding high-order vanishing without dense coefficient materialization. At zero the statement fails (X^100 has one term and a root of order 100). In positive characteristic exponent nodes may coincide, and the proof is not applicable.

Source: upstream/jsp-000393/Erdos485/BasicLemmas.lean (Hajos lemma). The Euler/Vandermonde derivation is supplied here for method reuse, not claimed as the upstream proof.

## C. Greedy matching / transversal certificate

Let F be a finite r-uniform family with r>=1. Construct an inclusion-maximal matching M by greedily adding sets disjoint from the union of previously selected sets. U=union M meets every member of F: otherwise the disjoint set could be added. If no matching of size s exists, |M|<=s-1 and |U|<=r(s-1).

The greedy certificate itself has two valid outcomes: a matching with at least s members is a witness; a smaller maximal matching supplies a transversal of size r|M|. The latter is not a proof that no larger matching exists. Verify maximality by checking all sets meet U. This avoids exhaustive search for a maximum matching for the purpose of obtaining a transversal. This is a different algorithmic route to the standard lemma in the upstream proof.

Fixture F={{1,2},{2,3},{3,4}}: selecting {2,3} gives a maximal matching of size one, although {{1,2},{3,4}} is a matching of size two. The smaller matching cannot certify absence of a two-matching.

Source: upstream/jsp-000572/Erdos702/Kernels.lean.

## D. Sunflower core propagation as a certified equality constraint

Let F be k-uniform, k>=2, with no distinct pair meeting in exactly one element. Suppose C is a two-element core of k+1 distinct members of F whose petals (members minus C) are pairwise disjoint. For any A in F, at most k petals can meet A because each intersected petal consumes a different element of A. One petal is disjoint from A. If |A intersect C|=1, the corresponding sunflower member meets A in exactly one element. It is distinct from A because k>=2. Contradiction.

Thus membership indicators for the two core vertices are equal in every member of F. They may be represented by one Boolean coordinate with weight two in cardinality constraints. More generally, overlapping certified equality constraints generate equivalence classes; class weight must be the original number of vertices. Quotienting is injective on the given family when each class has constant membership. This does not certify that an arbitrary proposed family avoids singleton intersections; that premise must be established separately. For testing intersections in a certified quotient, use the weighted intersection size, not the unweighted count.

Fixture k=3: F={{1,2,3},{1,2,4},{1,2,5},{1,2,6}} is a 4-petal sunflower on core {1,2}. Every member has the same membership at vertices 1,2. Compress to a weight-two coordinate plus one weight-one petal coordinate. Pairwise intersection has weight two, not one. An added {1,7,8} would violate the premise.

Source: upstream/jsp-000572/Erdos702/Kernels.lean and Decomposition.lean (kernel exclusion and pair kernels). The weighted quotient interpretation is a direct consequence with an explicit premise.

## Integration boundary

These are four exact mathematical derivations with fixtures, not a measured acceleration. No RustedDuck code was changed, and branch-by-branch source audit is still incomplete. Existing GF(2) affine reduction cannot establish characteristic-zero polynomial identities. Preserve field, cardinality, coefficient and premise conditions. No Lean compilation or Rust execution was performed; neither compiler is available on the current execution host. No CI or paid run started.
