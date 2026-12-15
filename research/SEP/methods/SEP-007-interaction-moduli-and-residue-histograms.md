# SEP-007 — Interaction moduli and exact residue histograms

2026-12-15. Based on Yoshiharu Onishi's MIT-licensed Erdős 278 formalization at commit 66ff46ad30c302a0fcc19a2fb22d58a87eebf2cb, cited as earlier work in JSP-000237 PR #5626. The imported source is not the separate histogram formalization of that PR's submitter. The latter repository's license could not be established in the previous review. The following are elementary consequences and known identities, not new award claims.

## A. Interaction-modulus compression

For r positive moduli n_i and residues a_i, let A_i be the congruence class x=a_i mod n_i. Two classes intersect iff a_i=a_j mod gcd(n_i,n_j). A finite subfamily intersects iff all its pairs intersect, by the generalized Chinese remainder theorem. Its intersection, if nonempty, is a single residue class modulo the lcm of its moduli.

Define m_i=lcm_{j!=i} gcd(n_i,n_j), with empty lcm 1. Then m_i divides n_i, and replacing each choice a_i by its reduction modulo m_i preserves every pairwise compatibility decision. Hence it preserves every subfamily's intersection density, and thus the union density. Conversely each reduced choice has a lift to an original residue. The original n_i must still be used in the intersection weights; replacing n_i by m_i in those weights is invalid.

If H=lcm_{i<j} gcd(n_i,n_j), then m_i=gcd(n_i,H). For each prime p, let e_i=v_p(n_i). The valuation of m_i is min(e_i,max_{j!=i}e_j), interpreting the empty maximum as zero. In particular a prime factor unique to one input can be dropped entirely from the residue-search coordinates, and a uniquely maximal exponent can be capped at the second-largest exponent. This is a search-space reduction, not a general integer-factorization algorithm.

Source: Erdos278/FixedGraph.lean (interaction_eq_gcd_pair_period), PrivateFactors.lean and Core.lean.

## B. Component factorization

Join vertices i,j by an interaction edge if gcd(n_i,n_j)>1. Different connected components have coprime lcm periods. By the Chinese remainder theorem, uniform sampling over the total period factors into independent uniform samples over component periods. Let U_C be the uncovered density of component C. Then U=prod_C U_C; union density is 1-U. Independent component optimizers glue to an optimizer of the full instance because all U_C lie in [0,1].

More generally let c(x) be the number of input classes containing x and F(z)=E[z^{c(x)}], averaging over one total period. Then F(z)=prod_C F_C(z). This is an exact factorization of the entire coverage distribution, not just its zero coefficient. For a singleton component the factor is (1-1/n_i)+z/n_i, independent of the chosen residue.

Source: Erdos278/Components.lean and SparseDP.lean for uncovered density and optimization; the generating-function extension is a direct consequence of CRT independence.

## C. Sparse separation-mask DP

Let E be the set of interaction pairs. For each prime-power digit coordinate, only the indices having that coordinate in their reduced modulus are active. An assignment of digit values induces a local separation mask: the active pairs whose digits differ. The compatibility relation depends only on the union of these local masks, because CRT decomposes each gcd condition into digit-equality conditions. The DP starts with the empty mask and successively takes all unions with realizable local masks. Deduplicating states is exact: the transition depends only on the existing mask, not the particular residue assignment that produced it. Witness reconstruction requires retaining a predecessor per state.

The number of possible states is at most 2^|E|, instead of 2^{r(r-1)/2}; each local mask can be represented by an equality partition of its active indices with no more blocks than the digit alphabet size. This does not imply polynomial running time. Local mask generation, transition candidates, witness storage, and rational objective evaluation still require explicit resource accounting. A superset of separated pairs is not automatically an admissible dominance-pruning rule; no such rule is asserted here.

Source: Erdos278/PartitionDP.lean, RadixDP.lean, PrimeDP.lean, SparseDP.lean and DPOptimization.lean.

## D. Exact coverage histogram by binomial moments

For a fixed residue assignment let h_k be the fraction of points covered by exactly k classes, k=0,...,r. Define M_t=E[binom(c(x),t)] for t=0,...,r. Then M_0=1 and

M_t = sum_{S subset {1,...,r}, |S|=t, S pairwise compatible} 1/lcm_{i in S}(n_i).

Double-counting subsets of the classes covering each point gives M_t=sum_{k>=t} binom(k,t) h_k. Binomial inversion yields

h_k = sum_{t=k}^r (-1)^{t-k} binom(t,k) M_t.

Equivalently F(z)=sum_t M_t (z-1)^t. The identity follows by expanding z^{c(x)}=(1+(z-1))^{c(x)} before averaging. A common positive integer period L=lcm_i n_i gives integer moments B_t=L M_t and integer histogram counts H_k=L h_k. These counts must be nonnegative and sum to L. The computation can avoid enumerating L points, but enumerating compatible subsets can still be exponential; exact rational or checked integer arithmetic is mandatory.

This derivation uses the public mathematical problem and the generalized CRT and connects the imported compatibility method to SEP-001's moment ideas. It does not copy the other submitter's unlicensed histogram proof, nor claim independent Lean certification of this extension.

## Exact worked example

Original moduli (4,6,9,5). Reduced interaction moduli (2,6,3,1). The residue-search product falls from 1080 to 36 choices; the interaction graph has only two edges, between 4 and 6, and between 6 and 9. There are at most four global separation masks.

Select residues (0,1,0,0). Classes modulo 4 and 6 are incompatible; classes modulo 6 and 9 are incompatible; classes modulo 4 and 9 are compatible for every choice. The union density of the first component is therefore 1/4+1/6+1/9-1/36=1/2. For all assignments it cannot exceed this: the union of the 4 and 9 classes has density 1/4+1/9-1/36, and adding the 6 class contributes at most 1/6. Thus this witness is optimal. Adding the independent modulus 5 gives 1-(1-1/2)(1-1/5)=3/5.

The first component period is 36 and its coverage counts are (18,17,1). Multiply its count-generating polynomial by (4+z) for the independent modulus 5. The total period 180 then has coverage counts (72,86,21,1,0). The covered count is 108, the sum of all counts is 180, and the density is exactly 3/5. This is a hand-checked fixture, not an executed benchmark.

## Reuse boundary

The 35 imported source files include all problem-specific Lean modules and build metadata, original license and citation information. The separately licensed paper, scripts and CI configuration are not copied. The 231 total imported source blobs across eleven projects were independently compared with their pinned Git blob SHAs; all matched. No Lean compilation or Rust integration was performed. Before implementing, compare against existing CRT, radix, sparse-mask, graph-component and factorized-join operators in all relevant RustedDuck branches. No paid runs or CI.
