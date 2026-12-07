# T145 — Subspace rules R2/R3 on Exact-One: verification, demand-driven generation, higher dimensions (2026-11-29)

Status:
- R2 and R3 are PROVED identities (checked 300/300 as exact multilinear identities).
- Start value: 18 two-dimensional zero subspaces, CONFIRMED.
- The owner growth sequence 57 → 375 → 36 → contradiction is **NOT REPRODUCED** under the two schedules below. The owner's exact derivation schedule is needed.
- A contradiction is reached, CONFIRMED.
- The width-bounded limit is PROVED (§4). The unbounded-dimension case is OPEN (it is Res(⊕) size).
- Check: checks/T145_subspace_self_completion.py → T145_subspace_self_completion_results.json. ID checked free.
- T127.B(b), (40a), (8) remain OPEN.

## 1. Objects
For a linear subspace U of affine forms in y, h_U = ∏_{u ∈ basis}(1+u) is the indicator of {all u ∈ U vanish}. It does not depend on the basis: R2 with U = V gives h_U² = h_U.
- If 1 ∈ U, then h_U = 0 trivially.
- The residual x_a x_b equals h_⟨1+x_a, 1+x_b⟩. Since x_a + x_b + x_c = 1, all three pairs of a clause give the same subspace. Thus 21 clauses give **18** distinct 2-dim subspaces (= dim W₂, T139).

## 2. Derived rules (from R2 and R3 only)
- **Linear rule.** Zeros of U+a and U+b imply a zero of U+⟨1+a+b⟩. Proof: R3 applied twice, using that U+⟨1⟩ is trivially zero. If a and 1+a both lie in the class set S_U, then h_U = 0 and the dimension drops.
- **Coupling.** Zeros of W₁ ∋ c and W₂ ∋ 1+c imply a zero of P+Q, for every complement P of ⟨c⟩ in W₁ and Q of ⟨1+c⟩ in W₂.
  - Proof: h_{P+Q} = h_{P+Q+⟨c⟩} + h_{P+Q+⟨1+c⟩} by R3 (a = c, b = 1+c, a+b = 1 trivial).
  - The first summand is h_{W₁}h_Q = 0 by R2, the second is h_{W₂}h_P = 0 by R2.
- **Contradiction.** h_{0} = 1 = 0. It arises from zeros of ⟨c⟩ and ⟨1+c⟩.

## 3. Verification run, instance n=28 (d=7)
| schedule | rounds: 2-dim zeros | 1-dim zeros | result | cost |
|---|---|---|---|---|
| linear rule only, synchronous | 18 → 53 → 68 → 80 (fixpoint) | 0 | no contradiction (a fixpoint is not a satisfiability proof) | 5,967 pairs, 0.03 s |
| linear + coupling, synchronous saturation | 18 → 53 → 193 → 1058 → 6472 → 10559 | 0 → 0 → 1 → 22 → 249 → 254 | **contradiction in round 6** | 24.4 M pairs examined, 10,795 derived, 24.1 M duplicates, 0.24 M subsumed, 95.6 s |
| demand-driven (T144: per-center annihilator spaces, bases only) | 54 planets inserted | 8 units | **contradiction** | 972 membership tests, 79,664 bit operations, 22 couplings, 0.006 s |

Reading of the table:
- Synchronous saturation creates 10,559 of the 10,668 possible 2-dim subspaces that avoid 1, i.e. it unfolds almost everything before the contradiction appears.
- The demand-driven form avoids this. It represents, for each 1-dim U = ⟨1+f⟩, the class set S_U as the linear space A_f by a basis. A single basis of dimension k thereby stands for 2^k − 1 zero subspaces, which are never materialized. New subspaces are generated only when a clash vector c with 1+c ∈ A_h actually occurs (coupling A_c ⊆ A_h).
- The owner sequence 57 / 375 / 36 differs from both synchronous schedules (53 / 193 / …), so I cannot confirm it. Possible causes: a different ordering, sequential instead of synchronous updates, a subsumption rule, or counting only subspaces derived new in that round.

## 4. Higher dimensions: PROVED limit, OPEN size
A zero of W (dim k) is the linear clause ⋁_{w ∈ basis}(w = 1). Coupling is resolution on the linear equation c, and R2 gives weakening (superspaces). The mechanism with dimension unbounded is resolution over parities, Res(⊕) (classification recalled).
- **Degree.** h_W has degree k, and a coupling step multiplies h_{W₁} by h_Q, giving degree ≤ dim W₁ + dim W₂ − 1. A run with all dims ≤ k is therefore a dynamic PC derivation of degree ≤ 2k. T138 §4–§5 then forces **k = Ω(N)** on the A–R family Φ_F, w.h.p. and unconditionally. So 2-dim and 3-dim subspaces alone cannot refute large members of that family.
- **Size.** With unbounded dimension the number of subspaces of dim k is 2^{Θ(kd)}. Neither monomials nor any count used in T138/T143 bounds it, so no size bound transfers. A superpolynomial size lower bound for this mechanism on Φ_F would be a dag-like Res(⊕) size lower bound, which I recall as open. Polynomial-size refutations for all instances would put the problem into a polynomially bounded proof system; finding them is a further, separate question.
- **Next step.** Demand-driven generation of 3-dim and higher zeros (products of three or more affine forms) along clash vectors, generalizing the A_f representation from 1-dim U to k-dim U: for each zero-candidate U, keep a linear space of extension classes. Its cost has not been measured yet.
