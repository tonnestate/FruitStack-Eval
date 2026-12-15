# SEP-008 — Periodic contraction and dyadic divisor certificates

2026-12-15. Based on JSP-000394 (delayed residue exclusions, PR #5816) and JSP-000912 (Erdős–Vose divisor ratios, PR #5716), both formalized by Lluis Eriksson. The first retains the MIT and Apache-2.0 notices, the second is MIT. The following identities and certificate algorithms are elementary consequences of the imported methods, not new prize or priority claims.

## A. Strided periodic tensor contraction with nonunit steps

Let m_1,...,m_r be pairwise coprime positive integers. Let f_i be a function on residues modulo m_i with values in a commutative ring, and let F(x)=prod_i f_i(x mod m_i). For an integer start a and a positive integer step q, define g_i=gcd(m_i,q), l_i=m_i/g_i and L=prod_i l_i.

The sequence a+qt modulo m_i visits exactly the residues congruent to a modulo g_i once during t=0,...,l_i-1: after dividing by g_i, q/g_i is invertible modulo l_i. The l_i remain pairwise coprime, so CRT identifies t modulo L with the tuple of local orbit indices. Therefore

sum_{t=0}^{L-1} F(a+qt) = prod_i [sum_{s=0}^{l_i-1} f_i((a+qs) mod m_i)].

The same formula applies to any complete cycle of length L. For N=kL+b, 0<=b<L, the prefix sum is k times this product plus the exact b-term remainder. The remainder is not generally factorizable. This requires only sum_i l_i local evaluations for a full cycle rather than L product evaluations; bit complexity, modular arithmetic, and construction of local functions remain separate costs. No division in the coefficient ring is needed for sums. For mean values use exact rationals or another field admitting division by L. With overlapping moduli, the CRT independence premise fails and the product formula cannot be applied without further decomposition.

Fixture m=(6,5), a=1, q=4, f_i(r)=r+1. Local orbit lengths are (3,5) and L=15. The first orbit is (1,5,3), giving sum 12; the second visits every residue, giving sum 15. Full strided cycle sum=180, mean=12. The first two terms are F(1)=4 and F(5)=6, so N=17 has sum 190. Counterexample for noncoprime periods: m_1=m_2=2 and f_1=f_2 equal the indicator of residue 0. Over the actual period 2 the mean of the product is 1/2, not the product of means 1/4.

This generalizes the coprime full-period product and strided cyclic lemmas in JSP000394/Weights.lean by deriving the actual orbit periods via gcd.

## B. Prefix-budget transfer to arbitrary decreasing weights

Let f_1,...,f_N be real numbers with prefix sums S_k<=K+ck for each 1<=k<=N. For any nonnegative nonincreasing weights w_1>=...>=w_N>=0, summation by parts gives

sum_{i=1}^N f_i w_i = S_N w_N + sum_{k=1}^{N-1} S_k (w_k-w_{k+1})
<= K w_1 + c sum_{i=1}^N w_i.

Proof: substitute the prefix bounds, since their multipliers are nonnegative; telescope the constant and linear terms separately. This does not require the f_i themselves to be nonnegative. The theorem includes harmonic weights w_i=1/i. It also bounds any decreasing discount or survival-weighted aggregate using a prefix certificate. The prefix premise must hold at every index, or have a separate exact proof from compressed segments. An endpoint bound alone is insufficient.

Fixture f=(2,0,2,0), K=1, c=1 and w_i=1/i. Weighted sum=8/3 and bound=37/12. Endpoint-only counterexample f=(10,-10), w=(1,0): total f is zero but weighted sum is 10. Thus replacing prefix control by total-sum control is not valid.

Source: JSP000394/Counting.lean (Budget.harmonic_bound); the arbitrary monotone-weight version follows directly by Abel summation.

## C. Constructive logarithmic-depth dyadic divisor bracketing

Define F_0=6, Q_0=2, and for j>=1 set k_j=2^j,
F_j=F_{j-1} k_j(k_j+1), Q_j=Q_{j-1}k_j.
The imported dyadic_cover theorem gives for every real y in [Q_t,2Q_t) two divisors a,b of F_t with a<=y<b and b/a<=1+2^(-t).

The proof gives a constructive algorithm, not a search through all divisors:

1. At level 0 choose (2,3) if y<3 and (3,6) otherwise.
2. At level j, recursively bracket y/k_j at level j-1 by (a,b). If y<(k_j+1)a, return (k_j a,(k_j+1)a). Otherwise return ((k_j+1)a,k_j b).

The recursive interval is valid because Q_j=k_j Q_{j-1}. Each output divides F_j by construction. In the first branch the ratio is (k_j+1)/k_j. In the second, the previous bound b/a<=1+2/k_j implies k_j b/((k_j+1)a)<=(k_j+2)/(k_j+1)<=1+1/k_j. The strict upper bracket follows from the branch condition or previous strict upper bracket.

Thus t recursive refinement steps suffice after scale construction; for target relative gap epsilon>0, any t>=max(0,ceil(log2(1/epsilon))) suffices on the prescribed scale. F_t has O(t^2) bits, since F_t<=2^((t+1)^2+2). The arithmetic operation count is O(t), not a bit-time bound. Exact rational comparisons or exact cross-products are required for rational y; real inputs need certified comparisons. The construction brackets y by divisors of this particular F_t, not an arbitrary integer or arbitrary scale.

Fixture t=3: F_1=36, F_2=720, F_3=51840, Q_1=4, Q_2=16, Q_3=128. For y=153, the recursion returns (144,160), both divisors of 51840; the ratio 10/9 is below 9/8. The bracket is not asserted to consist of consecutive divisors.

Source: Jsp000912/DyadicFactors.lean (dyadic_cover, dyadicF_le_two_pow). The algorithmic reading follows its two-branch proof.

## D. Reflection compression of ordered divisor-gap aggregates

For n>0 let its sorted positive divisors be d_0<...<d_{s-1}. The map d -> n/d is an order-reversing involution, so d_{s-1-i}=n/d_i. Adjacent ratios R_i=d_{i+1}/d_i obey R_i=R_{s-2-i}.

For any scalar-valued function phi, the aggregate over all s-1 ratios is exactly twice the sum over the first floor((s-1)/2) ratios, plus the single middle ratio if s-1 is odd. This applies to sums of powers of R_i-1, and to histograms by counting reflection multiplicities. Only the lower divisor half and, when needed, the reflected central divisor are required for the aggregate. Finding or enumerating that lower half is still a separate cost; no general fast factorization claim.

Fixture n=36, divisors (1,2,3,4,6,9,12,18,36). The first four ratios are (2,3/2,4/3,3/2). With phi(R)=(R-1)^2, the aggregate is 2*(1+1/4+1/9+1/4)=29/9. For n=6 there are three ratios (2,3/2,2), so the central ratio must be counted once. For n=1 there are no ratios.

Source: Jsp000912/DivisorOrder.lean (nth_dvd_reflect, nth_dvd_ratio_reflect, h_le_two_mul_half).

## Verification and reuse boundary

- 13 JSP-000394 and 11 JSP-000912 source files retained with original license/NOTICE, project metadata and provenance. All 255 imported Git blobs across 13 projects match the recorded pinned blobs.
- The four methods include exact hand-checked fixtures; these are mathematical derivations, not independently compiled Lean theorems or executed Rust tests.
- No CI, paid runs, proprietary source uploads or RustedDuck modifications. Before implementation inspect existing periodic arithmetic, tensor contraction, ordered divisor and prefix-aggregate modules and relevant branches to avoid duplication.
