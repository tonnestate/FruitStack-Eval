# Research target — subexponential exact prime counting

Source: Jiayan Ni, Exact prime counting and deterministic prime finding in time N^{o(1)}, Hexagon 2612.00123v1, 1 Dec 2026, https://hexagonmath.org/2612.00123v1 . CC BY 4.0 manuscript; source not copied. The author states that professional peer review has not occurred. The abstract reports a Lean formalization; SEP has not inspected the complete source closure or replayed it.

Claimed deterministic Turing-machine time 2^{O(b/sqrt(log b))}, b binary input length, for exact pi(N), sum of primes up to N, and finding a prime in (N,2N]. This is subexponential in b and N^{o(1)}, NOT polynomial in b. The stated route uses Ramanujan sums, Möbius inversion, rational quadrature and the reported Anthropic subexponential counting theorem. Treat as dependency-sensitive external claim until all steps and oracle costs are independently checked.

## Algebraic entry point
The Ramanujan sum c_q(n)=sum_{1≤a≤q,gcd(a,q)=1} exp(2pi i a n/q) satisfies c_q(n)=sum_{d|gcd(q,n)} d mu(q/d). In particular c_q(1)=mu(q). This follows by inserting the Möbius divisor expansion of the coprimality indicator and evaluating the geometric sum. The identity itself is exact; directly evaluating it by enumeration can still be exponential in bit length. No efficient evaluation claim follows merely from the identity.

Fixture c_6(1)=1, c_6(2)=−1, c_6(3)=−2, c_6(6)=2.

## Audit gates
1. Inspect exact counting reduction and the claimed linear-size network encoding; account for auxiliary variables and precision.
2. Certify the quadrature error after all coefficients and summations, with enough precision to recover the exact integer.
3. Check all dependence on the external counting theorem, including actual input-size parameters, constants, space and field/bit model.
4. Inspect pinned Lean sources, theorem types and axiom dependencies; distinguish formalization of a conditional reduction from full algorithmic proof.
5. Compare against exact counting operators already present before implementing Rust. No duplication, no CI, no paid runs.
6. Keep the 11 Dec 2026 arXiv:2612.17764 claim about Dirichlet prime finding separate: its abstract explicitly invokes a tensor-contraction oracle. Do not infer unconditional polynomial-time prime generation.

Related conditional bounds: https://arxiv.org/abs/2612.01218 (GRH short-interval estimates). Reported subexponential counting context: https://arxiv.org/abs/2612.03668 . No conclusion about P versus NP follows from subexponential time.
