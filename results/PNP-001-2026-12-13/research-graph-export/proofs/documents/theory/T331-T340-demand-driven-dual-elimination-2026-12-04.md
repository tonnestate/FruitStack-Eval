# T331–T340 — demand-driven dual elimination (Claude, 2026-12-04)

- **Lean**
  - `lean/T331_DualElimination.lean`: 6 theorems, rc=0, no sorry, sha 850501b2…
  - `lean/T332_S3GaugePottsThreshold.lean`: 10 theorems, rc=0, sha 5db91533…
  - Logs for both are in `audits/lean-hashbound-2026-12-03/`.
- **Rust**
  - `checks/t316/src/bin/t331.rs`.
  - Log `checks/t316/t331-2026-12-04.out`: 6 instances × {family, nofamily}.
  - RustedDuck rev 3c6ae53 is used unmodified: `AffineSpace::from_equations` (β consistency and back-substitution) and `dynamic::left_kernel` (odd-dependency certificates).
- **Context.** The owner's "Certified Adaptive Algebraic Renormalization" directive was superseded mid-turn by this one. Its parts that carry over are in T332:
  - the S₃ gauge (orbit reduction);
  - the Potts threshold (the continuation Z(1) → Z(1/(8N)) decides exactly c₀ > 0, so it adds no information beyond the count c₀);
  - the isotypic (trivial/standard) decomposition W_t = (t+2)P₀ + (t−1)P₁.

## Proved (Lean)
- `beta_elimination`: L s ≠ 0 ⟺ (α s = 0 → β s = 1). For fixed α the condition on β is linear: β = 1 on S ∩ ker α.
- `odd_conflict`: if D ⊆ S ∩ ker α, Σ D = 0 and |D| is odd, then there is no β.
- `global_conflict` / `conflict_family`: every colouring satisfies ⋁_{s∈D} α(s) = 1. So α ∉ ann(span D), which is a
  forbidden subspace of codimension rank(D) and is independent of the α that produced D.
- T332 `q_invariant`, `det_equivariant`, `gauge_exists`, `gauge_unique`: S₃ = GL(2,F₂) acts simply transitively on
  ordered pairs of colours with det = 1. Fixing L u = (1,0) and L v = (0,1) on an anchor edge is therefore an exact
  orbit quotient, and a witness is recovered by g⁻¹.
- T332 `potts_sandwich` / `potts_decision`: c₀ ≤ Z(t) ≤ c₀ + N t. At t = 1/(8N), Z ≥ 1/2 ⟺ c₀ ≥ 1.
- The converse of `odd_conflict` (no odd dependency ⇒ β exists) is the F₂ Fredholm alternative. It is not
  formalised. t331 certifies it in every run: either an explicit β is checked against every constraint, or the
  certificate D is checked (Σ f = 0, Σ rhs = 1).

## Architecture (`t331.rs`)
1. Exact 2-core reduction: a vertex of degree ≤ 2 always extends, and the peel order is kept for witness recovery.
2. Apply the S₃ gauge on an anchor edge.
3. CEGAR loop:
   - α comes from a propagating search over the learned clauses (each clause: some linear form evaluates to 1).
   - β is decided by Gaussian consistency.
   - On failure: a certificate from `left_kernel`, then IC3-style generalisation (drop rows while the system stays
     inconsistent, giving a minimal circuit with |D| ≤ d+1), then a global conflict clause.
   - Union compression: if span(N) ⊆ span(c), the subspace of c is contained in that of N, so c is deleted.
   - Demand-driven family compression: the first 3-term certificate adds the whole family of 3-term odd
     dependencies of S at once.

   Every learned clause is violated by the current α and satisfied by every colouring. So the clauses are pairwise
   new (monotone growth, as in T325 `clause_chain`).
4. Witness = (α, β), lifted through the gauge and the peeled vertices, then checked on the original graph.

## Results (`checks/t316/t331-2026-12-04.out`)
| Instance | Outcome | CEGAR iterations / conflicts / search nodes (family; nofamily) | Certificate sizes |
|---|---|---|---|
| Grötzsch | refuted | 12/31/295 ; 18/17/577 | 3, 5 |
| circ(13;1,5) | refuted | 16/41/568 ; 24/23/1170 | 3, 5, 7 |
| circ(30;1,4) | witness | 11/70/394 ; 19/18/665 | up to 15 |
| planted:30:45:1 | witness | 11/81/937 ; 27/25/4433 | up to 9 |
| planted:90:36:4 | witness | 26/125/12695 ; 26/23/1459 | up to 15 |
| planted:120:45:3 (2-core d = 94) | undecided: 1200 s timeout in both modes (rc=124) | family compression adds 236 triples at iteration 7 | — |

All refutations carry checked certificates, and all witnesses are verified on the full graph.

## Structural identification (exact)
For S = {e_v} ∪ {e_u + e_v}, the minimal odd dependencies inside S ∩ ker α are exactly of two kinds:
- the triple {e_u, e_v, e_u+e_v} for an edge with α_u = α_v = 0. Its clause is α_u ∨ α_v.
- the edge set of an odd cycle C with α ≡ 1 on C. Its clause is "α is not constant on C".

So the dual elimination is the characterisation 3-COL ⟺ ∃ independent set I = α⁻¹(0) with G − I bipartite. The
certificate sizes 3, 5, 7, …, 15 in the log are exactly triangle-type conflicts and odd cycles.

## Bounds
Writing m = |S| = d + |E_core|:

| Step | Cost |
|---|---|
| Gauss for β | O(m d²/128) |
| certificate (`left_kernel`) | O(m d) |
| IC3 minimisation | ≤ \|D₀\| Gauss calls, i.e. O(m² d²) |
| certificate size | ≤ d + 1 (circuit in F₂^{d+1}) |
| union compression | O(\|K\| d²) per new clause |

- **Number of iterations.** It is at most the number of distinct minimal conflicts. That is bounded by the number of
  odd cycles plus the edge triples, which is exponential in general. No polynomial bound on the necessary conflict
  families is proved.
- **Two independent exponential sources remain.**
  - (i) The number of necessary conflicts. Odd cycles cannot be reduced to a polynomial basis because the conflicts
    are disjunctions, not linear equations.
  - (ii) The α-search over the clause set. Deciding whether forbidden subspaces cover F₂^d is NP-hard in general; it
    contains 3-COL by the identification above.
- **Measurements.** Conflict counts stay small (17–125). With family compression, search nodes grow on planted:90
  (12695 vs 1459), so family compression helps on small instances and hurts on planted:90. The compressed
  representation (one family) is not cheaper to evaluate: the clause database grows by the whole family.

## Open
- **O2 (sharpened).** "A polynomial number of conflict families suffices" plus "the α-search on them is polynomial"
  together would decide 3-COL in polynomial time. Both are open. The second is, by the identification above, the
  independent odd-cycle-transversal problem, which is equivalent to 3-COL.
- **SDP/SOS.** Not integrated this cycle. The earlier T303b moment program (`scratchpad/liftlib.rs`) is f64-only with
  no exact certificate. An exact rational SOS certificate needs an exact rational PSD check (rounding plus LDLᵀ over ℚ
  with big integers), and RustedDuck has no SDP kernel. This remains an open building block.

No P = NP claim.
