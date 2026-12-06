# T321–T324 — integrated quadratic closure (Claude, 2026-12-04)

- Lean: `lean/T321_QuadraticClosure.lean` (17 theorems, rc=0, no sorry; log `audits/lean-hashbound-2026-12-03/T321_QuadraticClosure.out`).
- Rust: `checks/t316/src/bin/t321.rs` = the T319/T320 pipeline plus the closure described below. Log: `checks/t316/t321-2026-12-04.out`.
- RustedDuck is used unmodified (rev 3c6ae53):
  - `AffineSpace` (affine quotient);
  - `gf2::dynamic::{DynamicBasis, left_kernel, contract_blockwise}` (Gaussian elimination, dependencies, adaptive tensor contraction);
  - `decide_cover`;
  - the T318 Boolean-DAG contraction.

The owner's directive "Integrated Global Compression" (2026-12-04) was superseded mid-cycle by this one. Its points
are covered here; see the complexity section.

## Unification (Lean)
Write L = (L₁, L₂), q = L₁ + L₂ + L₁L₂ and B(x,y) = q(x+y) + q(x) + q(y).
- `q_indicator`: q = [L ≠ 0].
- `B_det`: B = det. So B is the rank-two alternating (Pfaffian) form; `B_alt`, `B_symm`, `B_add` hold.
- `plane_sum`: Σ_{affine plane} q = B(a,b). The T320 plane lemma is B(a,b) = 0.
- `plane_xor`: a plane of colours gives the linear equation q(a) + q(b) + q(a+b) = 0.
- `one_known`: with q(b) = 1, exactly one of q(a), q(a+b) vanishes. This is a binary choice variable.
- `kernel_radical`: q(t) = 0 ⇒ B(t, ·) = 0 and q(t+y) = q(y).
- `incompatible`: if c ∈ span(W, t, t') then q(t) = q(t') = 0 forces q(c) = 0. So a colour c gives the clause q(t) ∨ q(t').
- `polar`: q(Σ cᵢ) = Σ q(cᵢ) + Σ_{i<j} B(cᵢ, cⱼ), proved by induction.
- `dependency_parity` (odd-dependency absorption): if Σ cᵢ = 0 and all q(cᵢ) = 1, then Σ_{i<j} q(cᵢ + cⱼ) ≡ |D|.

## Closure algorithm (one round, repeated to saturation)
1. Quotient C by the forced kernel W and merge equal forms (RREF reduction, union compression).
2. Collect linear equations on the unknown indicators q(f):
   - planes of C̄ give plane_xor;
   - small dependencies (5–9 elements) from `left_kernel` give dependency_parity.

   Gaussian elimination over the q-indicators uses `DynamicBasis`, with the right-hand side as column 0.
3. A forced q(f) = 0 sends f into W. A forced q(f) = 1 adds f to C.
4. If step 3 forces nothing, build 2-SAT over the indicators:
   - equivalence and XOR rows of length 2 from the reduced basis;
   - unit and pair incompatibilities: span(W, t, t') ∋ c ∈ C̄. Each test is incremental, reducing by a single pivot.

   The backbone (¬x ⇒* x) is forced. If both ¬x ⇒* x and x ⇒* ¬x hold for some x, the instance is refuted.
5. Recursive recompression: depth-1 probing of the binary choices. If closure(+q(t)=0) is refuted, q(t) = 1 is
   forced, and vice versa. Forced values are applied and the closure is rerun.
6. Residual. The count Σ_Y Π_c q(L c) is computed by `contract_blockwise`. The witness is found by tensor
   self-reduction (fixing one coordinate at a time, at most 4d contractions) and lifted through W. If the tensor
   kernel declines its budget, `decide_cover` is used instead (width ≤ 128).

Every refutation is sound: each step is a Lean-proved necessary condition. Every reconstructed colouring is checked
against the original graph and against the T319 predicates.

## Results
| Instance | Outcome |
|---|---|
| circ(13;1,5) (triangle-free, 4-regular, χ = 4) | refuted by the polynomial closure in round 1 (2-SAT). T320 needed `decide_cover`. |
| Grötzsch | refuted in round 1 (2-SAT) |
| circ(30;1,4), circ(24;1,7), circ(21;1,4) (triangle-free, 3-colourable) | closure and probing force nothing, no false refutation; solved by `decide_cover` (width 42–60) |
| planted:30:45:1 | quotient 19 → 9, 43 derived colour forms; tensor count 48; witness by self-reduction |
| planted:90:36:4 | quotient 34 → 32; tensor kernel exceeds its budget (2^24); `decide_cover` |
| planted:120:45:3 | quotient 74 → 69; closure undecided; depth-1 probing hit the 3000 s timeout (rc=124, run log); T325 replaces probing |

## Cumulative complexity (rigorous parts)
Let m = |C̄|, V = number of indicator variables and E = number of equations.

| Step | Cost |
|---|---|
| planes | O(m² + P) |
| `left_kernel` | O(m·nr²/64) |
| Gaussian elimination | O(E·V²/64) |
| incompatibility pairs | O(V·m + V²) |
| backbone | O(V·(V + pairs)) |

So each closure round is polynomial. Each probing pass costs 2·|candidates| closures.

Proof obligations:
- **O1 (open).** A polynomial bound on the number of rounds. Derived colour forms lie in C̄ + C̄ per round, so the
  set of forms can grow, and no polynomial bound is proved. Every forced kernel vector raises the rank, so there
  are at most nr kernel rounds.
- **O2 (open).** Completeness: does closure plus probing refute every non-3-colourable residual? This is unproved.
  There is no counterexample so far.
- **O3 (structural).** The residual costs 2^{min(rank, nullity)} per independent block for the tensor kernel and
  φ^ρ for `decide_cover`. On 3-colourable triangle-free cores the closure forces nothing (circ(30;1,4): dimension
  stays 30). 3-COL on triangle-free graphs of maximum degree 4 is NP-complete (literature, not formalised). So
  removing the exponential dependence on rank or separator width in general is equivalent to P = NP. This cycle
  proves no such bound.

No P = NP claim.
