# SEP-002 — Prime-layer certificate for distinct rational subset sums

2026-12-15. Elementary derivation inspired by the pinned JSP-000266 modules LowerCompatible, LowerMultiplication, LowerArithmetic and UpperFinite/Combinatorics. Not a novelty claim or an implementation.

## Exact elimination lemma

Let A be a finite set of positive integer denominators, B a common multiple, p a prime, and e=max_{a in A} v_p(a)>0. Choose B=lcm(A) so v_p(B)=e. Write T={a in A:v_p(a)=e}. For a in T, w_a=B/a is a unit modulo p. For a outside T, w_a is divisible by p.

Suppose the map U -> sum_{a in U} w_a mod p is injective on subsets U of T. Then every equality between two reciprocal subset sums from A forces the selected subsets to agree on T: multiply the rational equality by B and reduce modulo p. Cancel the equal terms. The remaining equality is entirely on A without T. Conversely, a collision in A without T is a collision in A. Hence A has distinct reciprocal subset sums if and only if A without T does.

This is a sufficient peeling certificate, not a necessary condition for distinctness. It does not require the numerical evaluation of all 2^|A| subsets. The local injectivity condition is impossible if 2^|T|>p, by the pigeonhole principle; a failed layer check is UNKNOWN, not proof of a global collision. When T has one element its nonzero residue guarantees injectivity automatically.

## Constructive fixture

A={4,6,9,25}. B=900 and w={225,150,100,36}. At p=5 only 25 is in the maximal valuation layer; at p=3 only 9 is; at p=2 only 4 is after removing the former layers. The remaining singleton 6 is trivially independent. Thus all 16 reciprocal subset sums are different. The certificate requires just singleton tests and exact integer arithmetic.

Failure fixture A={2,3,6}. B=6 and w={3,2,1}. At p=3 the maximal layer is {3,6}; its nonempty pair has residue 0, the same as the empty subset. At p=2 the maximal layer is {2,6}; their weights have identical residues. No peeling is justified. In this example a genuine global collision exists, 1/2=1/3+1/6, but local collision alone does not establish it.

Counterexample to the converse: A={2,6}, B=6, p=2; both weights have residue 1 but the four integer sums 0,1,3,4 are distinct. Failure of a modular test is not a negative certificate.

## Generalization

Replace p by p^r with 1<=r<=e and let T={a:v_p(a)>e-r}. Outside T all weights vanish modulo p^r; if the restricted residue subset sums are injective, the same proof removes T. The necessary size check becomes 2^|T|<=p^r. Neither test establishes any general polynomial-time bound.

## Existing RustedDuck boundary audit

112 branch names enumerated (two pages, no remaining cursor), and main tree inspected. The following modules were individually read, not modified:

- src/dependency/objects/moments.rs, blob 457e178774727abba6060341d3a7f30d284b11c1: exact first/second weight moments over polynomial checkpoint lanes using Newton forward differences. This is not the fixed-cardinality subset-sum recurrence in SEP-001.
- src/quotient.rs, blob 9db4ffa59be1bdc88e4c23a1bd424fe32585a682: GCD-normalized exact proportional-profile contraction over natural weights. This is not a rational-prime-layer injectivity certificate or floor-quotient aggregation.
- src/gf2/mobius.rs, blob 9a53781662bcf6501fee3cdc9e8d3ab822760443: canonical GF(2) affine intersections and signed inclusion-exclusion. It cannot be substituted for an arbitrary integer or rational equality test.

Branch names suggest related algebraic, quotient and factorized methods, but source inspection of every branch is incomplete. No duplicate-free Rust implementation is claimed or authorized by this audit. No RustedDuck source content was copied into SEP; this note only records public mathematical derivations and the scope of the existing operators.

## Status

The proof above is a direct mathematical derivation; fixtures are hand-checkable. No executable experiment, Lean compilation or Rust integration performed. For further implementation, check existing branches and dependency closures before adding new kernels.
