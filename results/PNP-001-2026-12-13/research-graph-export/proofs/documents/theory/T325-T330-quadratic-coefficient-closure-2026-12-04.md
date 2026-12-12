# T325–T330 — global quadratic closure in a fixed coefficient space (Claude, 2026-12-04)

- Lean: `lean/T325_QuadraticCoefficientClosure.lean` (8 theorems, rc=0, no sorry). Log: `audits/lean-hashbound-2026-12-03/T325_QuadraticCoefficientClosure.out`, sha d5cf7318….
- Rust: `checks/t316/src/bin/t325.rs` (the t321 pipeline with the closure replaced). Log: `checks/t316/t325-2026-12-04.out` (6 instances, all rc=0).
- RustedDuck: rev 3c6ae53, unmodified. Used:
  - `DynamicBasis` for incremental Gaussian closure;
  - `AffineSpace` for kernel quotienting;
  - `contract_blockwise` and `decide_cover` for the residual and the witness.

## Model
q = q_L is quadratic on F₂^d. It has the form q(x) = Σ_{i∈x} a_i + Σ_{i<j∈x} b_ij, so it is ⟨θ, ev(x)⟩ for a coefficient
vector θ ∈ F₂^{d(d+1)/2}. Facts used:
- Every q-value is linear in θ.
- B(x, y) = ⟨θ, ev(x+y) + ev(x) + ev(y)⟩.
- Constraint forms c contribute the row ⟨θ, ev(c)⟩ = 1.
- A forced kernel vector t contributes the radical rows ⟨θ, ev(t)⟩ = 0 and B(t, e_i) = 0 for all i (T321 `kernel_radical`).

Nothing is generated recursively any more. The coefficient space is fixed, and the row set only grows.

## Closure (`close_theta`)
The candidate dictionary Δ is fixed and polynomial: the sums c + c′ of two constraint forms with neighbouring supports
(|Δ| ≤ |C|²). Each round does the following:
1. Reduce ev(f) for every f ∈ Δ modulo the row space (descending pivots).
   - Homogeneous part 0 means q(f) is determined.
   - q(f) = 0 sends f to the kernel (radical rows); q(f) = 1 adds a new constraint row.
   - An inconsistent row space ([0 | 1] in the span) is a sound refutation.
2. Build 2-SAT over the remaining indicators:
   - Equal reduced vectors give the equivalence or antivalence ⟨θ,ev f⟩ + ⟨θ,ev g⟩ = r_f + r_g.
   - Certified pair incompatibility (T321 `incompatible`): if c ∈ span(W, t, t′) for some c ∈ C̄, the clause
     q(t) ∨ q(t′) is added. The test uses a single-pivot reduction and a hash lookup instead of a pair scan.
3. Run Tarjan SCC; x ≡ ¬x refutes.
4. Compute the backbone by bitset reachability on the condensation. Forced values go back into step 1.

Soundness: every rule is a Lean-proved necessary condition (T321 §2–§3; T325 rows are evaluations of q).

## Polynomial cumulative complexity (proved)
- Rounds: every round except the last adds at least one forced value. Each new value either raises the rank of the
  row space, or yields a new nonzero form whose row is independent. So the rank chain is strictly increasing.
  `rank_chain` gives #rounds ≤ D + 1 = d(d+1)/2 + 1.
- Clauses: the clause set is monotone over ≤ (2|Δ|)² literal pairs. `clause_chain` gives a bound of (2|Δ|)² on the
  number of strict growths.
- Cost per round:
  - reduction: |Δ|·D²/64;
  - incompatibility: O(|Δ|·|C̄|);
  - SCC: O(|Δ| + clauses);
  - backbone: O(|Δ|·clauses/64).

Total: O(d² · (|Δ| d⁴/64 + |Δ|·|C̄| + |Δ|³)), which is polynomial in n. This closes **O1** from T321 for the
fixed-dictionary closure. The probing of T321 is no longer needed.

Observed rank growth:

| Instance | Rank growth |
|---|---|
| planted:30 | 65 → 166 → 173 → 180 → 181 of 191 (5 rounds) |
| planted:90 | 101 → 162 → 165 of 596 (3 rounds) |
| planted:120 | 262 → 607 → 613 of 2776 (3 rounds) |

## Completeness of the residual nonlinearity (proved)
Fix an anchor edge (u, v) with det(L u, L v) = 1. Write α_i = b_iu and β_i = b_iv. Then:
- `anchored_pfaffian`: b_ij = α_i β_j + β_i α_j (the 4×4 Pfaffian identity solved for b_ij).
- `anchored_q`: a_i = α_i + β_i + α_i β_i.
- `anchored_complete` / `anchored_sound`: data (a, b) satisfying these identities is realised by the colouring
  L_i = (β_i, α_i), and every colouring satisfies them.

So the θ-relaxation is exact up to exactly these identities: the linear rows plus the anchored identities are
equivalent to 3-colourability. Linearising them reproduces 3-COL in the 2d coordinates (α, β). The genuine
obstruction is therefore exactly the products α_i β_j that are not fixed by forced values.

Measured on the closed system:

| Instance | Free (α, β) coordinates | Quadratic identities | Linearised identities |
|---|---|---|---|
| planted:30 | 6 of 38 | 31 of 190 | 159 |
| planted:90 | 53 of 68 | 512 of 595 | — |
| planted:120 | 127 of 148 | 2607 of 2775 | — |
| circ(30;1,4) (triangle-free, 3-colourable) | 50 of 60 | 394 of 465 | — |

## Results (`checks/t316/t325-2026-12-04.out`)
| Instance | T325 | T321 for comparison |
|---|---|---|
| Grötzsch | refuted in round 1 (2-SAT, 230 clauses) | refuted in round 1 |
| circ(13;1,5) | refuted in round 1 (1196 clauses) | refuted in round 1 |
| circ(30;1,4) | forces nothing; no false refutation; `decide_cover` (width 60) | same |
| planted:30:45:1 | quotient 19 → 9 without probing; tensor count 48; witness | same |
| planted:90:36:4 | 34 → 32; `decide_cover` | same |
| planted:120:45:3 | 74 → 69, width 138 > 128: undecided. The closure finishes in seconds. | depth-1 probing runs > 40 min (`t321` log) |

## Open obligations
- **O2 (open, now sharply stated).** The fixed-θ closure is complete exactly when the anchored products α_i β_j are
  implied by linear rows plus 2-SAT. On 3-colourable triangle-free cores this does not happen (circ(30;1,4):
  394 genuinely quadratic identities). That residual is 3-COL itself in (α, β) coordinates.
- **O3 (structural, unchanged).** Residual cost is exponential in the quotient width. A polynomial elimination of the
  anchored identities in general would be equivalent to P = NP; 3-COL is NP-complete for triangle-free graphs of
  maximum degree 4 (literature, not formalised). Nothing in this cycle proves that.

No P = NP claim.
