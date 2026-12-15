# SEP-004 — Diagonal tensor rank certificates

2026-12-15. Based on JSP-000710 (Bucić–He–Lee, formalization by Lluis Eriksson), PR #5723 and the pinned MIT source under ../upstream/jsp-000710/. The statements below are known results or direct mathematical consequences; not claims of discovery, prize eligibility, measured speedup, or independent Lean verification.

## A. Common-feature dimension obstruction

Let K be a field, V a finite nonempty set, and k>=2. Suppose T:V^k -> K vanishes off the full diagonal and T(a,...,a) != 0 for every a in V. Suppose

T(x_0,...,x_{k-1}) = sum_{i=1}^{k-1} sum_{j=1}^r p_j(x_i) G_{i,j}(x_0,...,x_{k-1}),

where G_{i,j} is independent of x_i and all p_j belong to one common feature family. Write P for the r-by-|V| matrix P[j,a]=p_j(a). Then rank(P)=|V|, so r>=|V|. In particular any claimed common feature representation of smaller rank is impossible.

Proof. If rank(P)<|V|, select h!=0 in ker(P) and a with h(a)!=0. Fix x_0=a. Contract every other coordinate against h, giving S=sum_{x_1,...,x_{k-1}} T(a,x_1,...,x_{k-1}) prod_i h(x_i). Diagonality implies S=T(a,...,a) h(a)^(k-1) !=0. Each term in the assumed representation instead contracts to zero: the factor G is independent of x_i, and sum_x p_j(x)h(x)=0. Thus S=0, a contradiction.

The imported DimArg.lean proves the cardinality bound over Q. The rank formulation and field generalization above follow by the same argument. No linear independence of the input feature family is assumed. The common-family premise matters: distinct families can be combined into their union, but the rank of one arbitrary family alone is not a bound.

### Exact regression fixture

V={0,1,2}, k=3, T(x,y,z)=1 when x=y=z, 0 otherwise. Candidate features p_1(x)=1, p_2(x)=x have annihilator h=(1,-2,1) over Q. Anchor x_0=1. The true contraction is (-2)^2=4, whereas every proposed decomposition using those two common features in y or z contracts to zero. This disproves the entire class of decompositions, not just one fitting attempt.

For K=GF(2), use h=(1,0,1) and anchor 0 instead. The contraction is 1, so the same obstruction holds even though the feature evaluations at 0 and 2 coincide. This example does not require distinct numeric labels in K, only distinct domain elements.

### Use in evaluation

A rank-deficient feature matrix gives a short exact falsification certificate for a proposed tensor reduction if the diagonal premise has been established. Verifying P h=0 costs O(r|V|) arithmetic operations for dense P (or O(nnz P) for sparse P); obtaining h has its own cost. Checking a general tensor is diagonal or the claimed decomposition valid may be expensive. This theorem does not prove a general tensor rank or matrix multiplication exponent bound and does not apply to arbitrary semirings without additive inverses.

## B. Modular intersection rank bound

Reference-only source: JSP-000573, PR #4562, Frankl–Wilson theorem. No source code was copied because the pinned repository license was not established. The following is an elementary derivation of the public mathematical statement.

Let F be a family of subsets of an n-element ground set. Let p be prime and L,K be disjoint subsets of GF(p). Suppose |A| mod p is in K for each A in F, and |A intersect B| mod p is in L for all distinct A,B in F. Put d=|L|. For each A form

f_A(x)=prod_{l in L}(sum_{i in A} x_i - l).

Evaluate on Boolean incidence vectors of B. The value is zero for A!=B and nonzero for A=B. Therefore the family of evaluation functions f_A is linearly independent. On Boolean inputs replace all positive powers of each variable by that variable. Every resulting multilinear polynomial has degree <=d, so the dimension of their common monomial span is at most sum_{i=0}^{min(d,n)} binom(n,i). Hence

|F| <= sum_{i=0}^{min(d,n)} binom(n,i).

This gives a rank certificate with explicit field and diagonal conditions. It remains valid for d=0 (empty product 1); distinct-family off-diagonal conditions then force |F|<=1. Do not lift a modular rank conclusion to an arbitrary characteristic without proof. As a basic fixture, all n singleton subsets have K={1}, L={0}, p=2. The functions f_A are coordinate selectors, and their evaluation matrix is the identity.

## C. Quantitative vector sunflower feature bound

The imported VectorBound.lean gives, for integer k'>=1, D>=k', and n>=0, the bound for a (k'+1)-sunflower-free V subset [D]^n:

|V| <= sum_{s=0}^{floor((k'-1)n/k')} binom(n,s) (D-k')^s (k')^(n-s).

This counts exponent tuples in {0,...,D-1}^n with at most floor((k'-1)n/k') coordinates of exponent >=k'. The tensor/interpolation construction in the upstream proof is needed to justify that this feature space suffices; counting alone does not establish a sunflower theorem.

For k'=2, D=5, n=6: 64+576+2160+4320=7120, compared with 5^6=15625 unrestricted vectors. This is a feature-space/cardinality bound, not an observed runtime improvement or a construction of a family attaining the bound.

## Source and verification boundaries

- https://github.com/TheJustinSunPrize/awards/pull/5723
- ../upstream/jsp-000710/Sunflower/DimArg.lean
- ../upstream/jsp-000710/Sunflower/Interpolation.lean
- ../upstream/jsp-000710/Sunflower/VectorBound.lean
- https://github.com/TheJustinSunPrize/awards/pull/4562

PR #5830 (Sidon via transversal) and #5775 (quasi-Sidon via convolution) were reviewed at submission-description level. The checked candidate source repositories dawncx0825/JSP-000621-Lean at 055473060a851ca4e2678ac83b52ac126492bbfb and Ghuffy1/Erdos840 at 8814a1ad1731b0eff3a4da746f4aab1c533fe97b returned 404 for LICENSE; no code was imported from them. Other candidate sources remain unaudited.

No Lean or Rust compiler found in the current runtime. All mathematical fixtures above are exact hand calculations, not executed tests. No CI, paid runs, proprietary source uploads or RustedDuck modifications. Audit all relevant RustedDuck branches before any implementation.
