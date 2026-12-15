# SEP-001 — Exact reduction identities

2026-12-15. Mathematical derivations and hand-checkable fixtures extracted from the pinned upstream proof sources. This is a research note, not a claim of novelty or a compiled implementation.

## 1. Fixed-cardinality subset-sum moments without enumeration

Source: JSP-000399, hongjin-he/erdos-lean, pinned in ../upstream/jsp-000399/SOURCE.json; KSumPowerSum.lean and PowerSumsDetermine.lean.

For an n-element set A over a characteristic-zero field let P_j=sum(a^j, a in A), P_0=n; Q_{s,j}=sum((sum S)^j, S subset A, |S|=s). Define Q_{0,0}=1, Q_{0,j}=0 for j>0. Applying Newton's identities to exp(a t) and comparing coefficients of t^j gives

s Q_{s,j} = sum_{i=1}^s (-1)^(i+1) sum_{v=0}^j binom(j,v) Q_{s-i,j-v} i^v P_v.

The recurrence computes moments up to cardinality s and order j using O(s^2 j^2) arithmetic operations after P_0,...,P_j are available (O(n j) arithmetic using successive powers). It does not enumerate binom(n,s) subsets. The bound is an arithmetic-operation count, not bit complexity. Divisions by s must be exact for integral inputs, with overflow handled explicitly. No field-characteristic extension is implied.

For s=2:

Q_{2,j} = (n-2^(j-1)) P_j + (1/2) sum_{v=1}^{j-1} binom(j,v) P_v P_{j-v}.

This follows also by expanding the sum over ordered unequal pairs and dividing by two. If the diagonal coefficient is nonzero, recover P_j from Q_{2,j} and lower moments. If it vanishes, do not claim unique recovery. General s uses the corresponding Selfridge–Straus coefficient sum_{i=1}^s (-1)^(i-1) i^(j-1) binom(n,s-i).

Fixture A={1,4,6}: P_1=11, P_2=53, P_3=281. Pair sums are 5,7,10. Q_1=22, Q_2=174, Q_3=1468. Formulas recover the same values. Degeneracy fixture n=4,j=3: A={3,4,6,11}, B={1,6,8,9}. Their pair-sum multisets both equal {7,9,10,14,15,17}, but A differs from B and P_3 differs (1638 versus 1458). No reconstruction routine may silently divide by the zero coefficient.

## 2. Finite color-palette normalization

Source: JSP-000513, PaletteEquivalence.lean, ../upstream/jsp-000513/SOURCE.json.

An n-vertex graph with lists of size a uses at most n*a distinct colors in any given list assignment. Injectively rename all occurring colors to the integers 0,...,n*a-1. List membership, cardinality and disjointness of neighboring selected color sets are preserved in both directions. Therefore testing universal (a:b)-choosability over that finite palette suffices for arbitrary palettes.

This is a finite reduction, not a polynomial algorithm: the number of possible assignments can still be enormous. Canonicalizing equality patterns may reduce duplicates, but any further orbit-pruning must prove preservation of the quantified assignments.

## 3. Exact denominator grid and sharper cardinality bound

Source: JSP-000266, UpperFinite/Denominator.lean, ../upstream/jsp-000266/SOURCE.json.

For finite A of positive integers, let B>0 be a common multiple of its elements. Every reciprocal subset sum has the form m/B, with m=sum(B/a, a in S). Hence the number of distinct reciprocal sums is exactly the number of distinct integer subset sums of the weights B/a, and at most min(2^|A|, 1+sum(B/a,a in A)). The second term follows because every integer sum is between zero and the total weight; it sharpens the coarse B*|A|+1 bound in the imported lemma, without asserting a new theorem or asymptotic result.

Fixture A={2,3,6}, B=6: weights {3,2,1}; possible integer sums are 0,...,6. Eight subsets yield seven distinct rational sums. Collision {2} versus {3,6}. Any fixed-width integer implementation must reject overflow; the LCM may itself be large.

## 4. Quotient-fiber aggregation

Source: JSP-000266, UpperFinite/Grouping.lean.

For N>=1 and arbitrary f, group by m=floor(N/p). The exact prime sum over p<=N is

sum_{p prime <= N} f(floor(N/p))
= sum_{m in Q_N} [pi(floor(N/m))-pi(floor(N/(m+1)))] f(m),

where Q_N={floor(N/i):1<=i<=N}. The prime interval is N/(m+1)<p<=N/m. The number of distinct quotient values is at most 2 floor(sqrt(N)): indices i<=floor(sqrt(N)) account for at most that many, and larger indices have quotient <=floor(sqrt(N)). This reduces the number of evaluations of f, but only reduces total work if the prime-counting queries can be answered efficiently. Restricting the primes to another interval requires intersecting the fiber intervals with that restriction.

Fixture N=20: primes 2,3,5,7,11,13,17,19 yield quotients 10,6,4,2,1,1,1,1. Grouped weighted sum is f(10)+f(6)+f(4)+f(2)+4f(1).

## Integration gate

These are candidate reusable identities; no software implementation, Lean kernel execution, or prize claim is asserted. Before implementing in RustedDuck, audit all branches for existing equivalent moment, palette, integer-grid and quotient-fiber operators. Preserve exact domain conditions and counterexamples. Keep proprietary implementation separate from this public evidence.
