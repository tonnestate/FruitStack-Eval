# Prime number bounds — initial register

2026-12-15. Let X≥2 be a numerical limit and b=floor(log2 X)+1 its bit length. Distinguish time polynomial in X from polynomial in b.

| Target | Established baseline or reported result | Status / limits |
|---|---|---|
| Primality decision | AKS, deterministic poly(b) | Established; 2004 Annals paper plus 2019 erratum |
| Prime count pi(X) | Lagarias–Odlyzko (1987), O(X^(1/2+epsilon)) bit operations, O(X^(1/4+epsilon)) bits for the corresponding time-space choice | Classical exact analytic baseline; exponential in b |
| Explicit estimates of pi(X) | Axler (2024), improved upper/lower estimates | Peer-reviewed literature reference; exact domain and constants to transcribe after full proof audit |
| Prime number theorem | pi(X) ~ X/log X | Established asymptotic, not exact count or finite-error certificate by itself |
| Consecutive-prime interval | Bertrand: for integer X>1 a prime lies strictly between X and 2X | Established existence, not polynomial-time deterministic search |
| Primes in short arithmetic-progression intervals | Dudek–Lee, arXiv:2612.01218, 1 Dec 2026 | Explicit estimates conditional on GRH, no unconditional claim |
| Exact prime count / sum / finding | Ni, Hexagon 2612.00123v1, 1 Dec 2026, reported 2^O(b/sqrt(log b)) | Unreviewed dependency-sensitive research claim; not polynomial in b |
| Least prime in a residue class | arXiv:2612.17764, Dec 2026, reports analogous subexponential bit time using Boolean tensor contraction oracle | External preprint; oracle not certified here |

## Exact transfer identities

For integer A≤B, A≥2, the number of primes in [A,B] is pi(B)−pi(A−1). If an exact counting oracle is available, determine whether the interval contains a prime and locate its least prime by binary search using O(log(B−A+1)) oracle calls. Likewise the nth prime is the least X with pi(X)≥n, once an upper bracket is established. This is a reduction, not a new unconditional runtime improvement.

Define theta(X)=sum_{p≤X} log p and psi(X)=sum_{p^k≤X} log p. Exact identity psi(X)=sum_{1≤k≤floor(log2 X)} theta(X^(1/k)); use integer kth roots to avoid boundary errors. Möbius inversion yields theta(X)=sum_k mu(k) psi(floor(X^(1/k))). These are real weighted sums, not directly integer counts. To recover exact pi(X) from a weighted approximation requires a separate certified error/reconstruction argument.

Fixture X=30: pi=10, sum primes=129; count in [11,23] is pi(23)−pi(10)=9−4=5. Prime powers contribute at k=2,3,4; no numerical log rounding is used in the identity.

## Sources
- AKS: https://annals.math.princeton.edu/2004/160-2/p12 ; correction: https://annals.math.princeton.edu/2019/189-1/p06
- Lagarias–Odlyzko: https://websites.umich.edu/lagarias/doc/compute.pdf (reference, not new PDF analysis)
- Axler: https://math.colgate.edu/~integers/y34/y34.pdf (reference only; no constants imported)
- https://arxiv.org/abs/2612.01218
- https://hexagonmath.org/2612.00123v1
- https://arxiv.org/abs/2612.17764

No new Rust implementation, independent Lean compilation or CI.
