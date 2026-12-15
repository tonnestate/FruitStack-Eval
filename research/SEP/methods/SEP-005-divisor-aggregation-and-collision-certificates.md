# SEP-005 — Divisor aggregation and collision certificates

2026-12-15. Based on JSP-000429, the earlier credited KitaKen1 formalization of Erdős's prime-power reduction, and JSP-000270, Max Guillabert's four-power reduction. The following are known identities or direct derivations, not novelty or award claims. See pinned SOURCE.json manifests. No claim is made about independent validity of the external asymptotic or height theorems.

## A. Prime-power incidence lattice

For a positive integer a, let L(a)={(p,j): p prime, 1<=j<=v_p(a)}. Unique prime factorization makes L injective on positive integers. Since valuations of gcd and lcm are coordinatewise minima and maxima,

L(gcd(a,b))=L(a) intersect L(b),
L(lcm(a,b))=L(a) union L(b),
a divides b iff L(a) is a subset of L(b).

The intersection identity is in the imported Erdos535/Encoding.lean; the union and divisibility identities follow by the same valuation argument. Also |L(a) symmetric_difference L(b)|=sum_p |v_p(a)-v_p(b)|. A common fixed universe and exact prime-power dictionary are required for bitmap implementations. Factoring the inputs is a separate cost; there is no general polynomial-time factorization claim. Zero is excluded, and 1 is represented by the empty set.

Fixture: a=12, b=18. L(12)={(2,1),(2,2),(3,1)}; L(18)={(2,1),(3,1),(3,2)}. Their intersection encodes 6, union encodes 36, and symmetric difference has size 2. Unweighted intersection cardinality is 2, not gcd 6; multiplying distinct layer primes with their multiplicities reconstructs the gcd exactly.

## B. Divisor-incidence aggregation without materializing the pair join

Let A be a finite list of positive integers, with duplicates retained as distinct row positions. For d>=1 define C_d=number of rows a with d dividing a. Only divisors of observed values need to be represented. For any arithmetic function w on positive integers define g=mu*w by Dirichlet convolution, where mu is the Moebius function. The divisor identity w(n)=sum_{d|n}g(d) gives

sum_{i<j} w(gcd(a_i,a_j)) = sum_d g(d) binom(C_d,2).

Proof: substitute the divisor identity for each pair and exchange the finite sums. A pair contributes to d exactly when both row values are divisible by d, giving binom(C_d,2). For w(n)=n, g=Euler's totient phi. For a cross join of two lists A,B the corresponding factor is C_d(A)*C_d(B), including all ordered cross pairs. For a self join including diagonal rows it is C_d(A)^2. Do not mix these conventions.

Exact gcd histogram H_d = number of unordered distinct-row pairs with gcd exactly d:

binom(C_d,2)=sum_{k>=1} H_{kd},
H_d=sum_{k>=1} mu(k) binom(C_{kd},2).

Alternatively process observed divisors in descending numerical order and subtract already known H_m for strict multiples m of d. The observed divisor set is downward closed, so all relevant gcd values are included. Check H_d>=0 and sum H_d=binom(|A|,2). These invariants alone do not prove that the input divisor counts were computed correctly.

Fixture A=[6,10,15,30]. The six gcds are 2,3,6,5,10,15, sum 41. Nonzero C_d: d=1:4, 2:3, 3:3, 5:3, 6:2, 10:2, 15:2, 30:1. Weighted totient contributions are 6+3+6+12+2+4+8+0=41. Duplicate-row fixture [6,6]: C_d=2 for d=1,2,3,6, giving 1+1+2+2=6, as required.

After exact factorization and divisor enumeration, aggregation can use one counter per observed divisor. For distinct values x with multiplicity m_x, add m_x to every divisor counter of x. The number of counter updates is sum_x tau(x) over distinct values, rather than one update per pair. This is not a universal speedup: factorization, divisor generation, exact arithmetic and hash-table costs must be included. Computing the full histogram has additional inversion cost. No new Rust implementation or benchmark is claimed.

This is a direct consequence of divisor inversion, inspired by the prime-power encoding and fiber-counting source, not a theorem asserted to appear verbatim in that source.

## C. Bounded exact pair encoding via moments

For integers 0<=x<=N, choose M=2N^2+1 and f(x)=Mx+x^2. The sum f(a)+f(b) uniquely determines the unordered pair with multiplicities for 0<=a,b<=N.

Proof: since 0<=a^2+b^2<=2N^2<M, Euclidean division of f(a)+f(b) by M yields s=a+b and q=a^2+b^2. Then ab=(s^2-q)/2, and the roots of t^2-st+ab are exactly a,b. Thus no distinct unordered pairs collide on this bounded domain.

Fixture N=5, M=51: f(1)+f(4)=52+220=272. Quotient 5, remainder 17, product (25-17)/2=4, roots 1 and 4. The different pair (2,3) has sum 106+162=268. Repeated elements are supported. Exact integer arithmetic is mandatory; the pair sum can reach 2MN+2N^2. This is not a fixed polynomial that works for every nonnegative integer: M depends on N.

Generalization: for fixed cardinality k>=1, N>=1, choose base B=k*N^k+1 and encode each x by f_k(x)=sum_{j=1}^k B^(j-1)*x^j. Summing k encodings creates no digit carry because every power sum is at most k*N^k<B. The first k power sums determine the elementary symmetric coefficients via Newton identities over Q; the resulting monic polynomial determines the multiset. The encoding may grow rapidly in bit length. This is a finite exact certificate, not a universal hash or compression theorem. It connects the collision problem in JSP-000270 to the power-sum methods of SEP-001.

## D. Conditional transfer from height bounds to global collision freedom

The imported FourPowers.lean isolates the hypothesis FourPowerBound: there exist constants B,C such that every nondegenerate four-term power relation of the specified form satisfies n*h(y)<=B*h(y)+C. For a collision between distinct unordered pairs of distinct nonnegative integers under f(x)=(x+1)^n with odd n, the signed integer tuple is nonzero and has no cancelling pair. Its projective logarithmic height is at least log(2), by dividing out the common gcd and using distinct signed entries.

Choose odd n>B with (n-B)*log(2)>C. Then the hypothesized bound is incompatible with the collision. This explains the reduction in the upstream proof. It does NOT independently establish FourPowerBound, which depends on external number-theoretic results. The submitted repository cites an OAI theorem for that premise; SEP retains only the local proof files and dependency metadata, not the 850 OAI Lean files. No unconditional solution of JSP-000270 or abc/Vojta conjectures is asserted here. No explicit numerical global exponent has been derived.

## Verification and integration boundary

- JSP-000429: https://github.com/TheJustinSunPrize/awards/pull/5645 (credits earlier source); ../upstream/jsp-000429/lean/Erdos535/Encoding.lean and Counting.lean.
- JSP-000270: https://github.com/TheJustinSunPrize/awards/pull/5825 ; ../upstream/jsp-000270/FourPowers.lean and Solution.lean.
- PR #5060 / JSP-000070: candidate repository CreizyLabs/bounty_solves at e3f386b1207d14ad9069902740a971093c76647e returned 404 for LICENSE; no code imported.

All examples are exact hand calculations, not executed tests. The current runtime has no rustc, cargo or lean on PATH. No CI, paid runs, proprietary source uploads, or RustedDuck modifications. Before implementation audit existing RustedDuck branches for divisor-count/Moebius aggregation, prime-power bitmap encodings and moment packing. Existing GF(2) Moebius operations are not automatically integer Dirichlet inversion.
