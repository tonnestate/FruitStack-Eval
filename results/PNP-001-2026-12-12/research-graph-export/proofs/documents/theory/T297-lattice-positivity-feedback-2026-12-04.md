# T297 — Lattice–positivity feedback, lattice-strengthened rounding, odd wheels (Claude, 2026-12-04)

- Owner directive: "Constructive Lattice–Positivity Feedback".
- Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged. T290–T296 preserved; T294 and T296 are
  imported unchanged.

**Lean file:** `lean/T297_LatticeRounding.lean`, sha256 `dcf4758a8ca331c1883fe0ed568d2efa26d21f20ec517fdd52ca3bbf4a8d4426`.
- rc = 0, 0 errors, no `sorry`. One linter warning (an unused simp argument).
- Axioms ⊆ {propext, Classical.choice, Quot.sound}.
- Log: `audits/lean-hashbound-2026-12-03/T297_LatticeRounding.out`.

## Correction to the directive

- The inequality k·z + Σ x_i ≤ k is valid, but summed over the three colours it gives 2k ≤ 3k, which is no
  contradiction.
- The correct per-colour odd-wheel inequality for k = 2m + 1 is m·z + Σ x_i ≤ m. Summed over the colours it gives
  m + k ≤ 3m, i.e. 1 ≤ 0.
- Derivation as Chvátal–Gomory rank 2, i.e. lattice rounding with g = 1:
  - **Triangle:** the three edge rows give 2(z + x_i + x_{i+1}) ≤ 3; rounding gives ≤ 1.
  - **Wheel:** Σ_i triangles + (z ≥ 0) give 2(m z + Σx) ≤ k; rounding gives ≤ m.

## Kernel-checked

**297.1 `form_attainable`.** If z₀ + Bt parametrises the integer solutions exactly, then {cᵀz} = r + gℤ, with
r = cᵀz₀ and g = gcd_j (cᵀB)_j.

**297.2 Rounding.**
- `round_down`: from L ≤ β (β ∈ ℚ) with g > 0, conclude L ≤ r + g⌊(β−r)/g⌋.
- `round_up`: the dual bound, L ≥ r + g⌈(α−r)/g⌉.
- `round_exact`: g = 0 gives L = r.

**297.3 Checker `run3`** (`run3_sound`, `unsat_of_run3`). It stores derived inequalities and has two step types:
- `cut c p u den q D g w`:
  1. A Farkas combination of equality rows (p) and stored inequalities (u ≥ 0), using y ≥ 0, gives den·L ≤ N.
  2. A congruence certificate q·A = D c − D g w gives L ∈ v + gℤ, with v = q·b/D.
  3. The rounded bound L ≤ v + g⌊(N − den·v)/(den·g)⌋ is stored and used by later steps. This is the feedback:
     every strengthened inequality remains available.
- `contra p u`: a nonnegative combination whose right-hand side is negative.

**297.4 Odd wheel W_k, 3-colouring, Positive Exact-One.** Encoding:
- vertex clause EO(v_{u,0}, v_{u,1}, v_{u,2});
- edge clause EO(v_{u,a}, v_{w,a}, s_{e,a}).

Results:
- `wheel_unsat`: for all m, in abstract form (structure `WheelSol`).
- `wheelCert k`: an explicit certificate with **3k + 4 steps** (`wheelCert_length`).
  - Each triangle cut has O(1) size; the wheel cut and the contradiction have O(k).
  - Total size O(k), coefficients ≤ m, so bit size O(k log k).
  - Kernel-checked for k = 3, 5, 7, 9 (`wheel_cert_ok_*`, `wheel9_unsat`).
- `wheel_lp_feasible`: for every k, the level-0 rational relaxation is feasible (all values 1/3).
- `wheel_int_coord`, `wheel_int_slack`, `colourSol_solves`: for every k and every coordinate (vertex or slack),
  both values 0 and 1 are attained by integer solutions.
  - These are the colouring vectors col ↦ indicator, with slack 1 − v − v.
  - So g_i = 1 throughout, and lattice coordinate forcing alone fixes nothing. By T293, the loop ends in round 1
    with SURVIVE.

## Item 3 — integration (state)

- Every derived equality feeds back into the lattice: this is the T294 `force` step, a unit row in the environment.
- Every rounded inequality is stored (`run3`, list I) and can be used in later `cut` and `contra` steps.
- Aggregates (T295) and lift rows (T294) are the equality rows the checker combines.
- **Not done:** the two checkers are not merged (`run2`/`run3`: forcing environment and inequality list in a single
  run). Merging them is straightforward and has no mathematical content.
- **Not done:** the Rust implementation of *constructive* form selection.
  - The wheel certificate is constructed from the family's structure, not found by search.
  - A general selection rule is not established. Candidates:
    - Gomory cuts from the LP optimum;
    - clique/odd-cycle cuts on the conflict graph of the structural zeros, which is the 2-section of the clause
      hypergraph.
  - Gomory's method terminates finitely (classical, recalled). That is **finite, not polynomial**.

## Item 4 — universal objective (answer, as far as established)

**Not established:** that the integrated mechanism (lift level d, lattice forcing, LP/Farkas, lattice rounding,
iterated) is a complete deterministic decision procedure with uniform polynomial bit complexity.

What is precisely known in this work:
- Soundness of every step (Lean).
- Termination of the forcing loop (T293). Every step is polynomial for fixed d *if* the normal form and LP are
  polynomial. Implemented here they are not: pivoting and simplex.
- The rounding iteration has no proved bound on the number of cuts. The CG rank of W_k is constant (2), but no
  constant rank bound is proved for all instances.
- Necessary for a polynomial decider along this route:
  - (a) a constant bound on lift level and rounding depth, *or* a polynomially bounded certificate size;
  - (b) a polynomial-time *construction* of the certificate. Existence alone does not suffice.
- Neither (a) nor (b) is proved. From the literature (recalled, not re-read, not relied on), each component system
  alone (NS/PC, Sherali–Adams, cutting planes) has explicit families requiring superpolynomial certificates. Whether
  that transfers to the combination and to the 0x16 encoding is unexamined.

**P = NP is not established.**
