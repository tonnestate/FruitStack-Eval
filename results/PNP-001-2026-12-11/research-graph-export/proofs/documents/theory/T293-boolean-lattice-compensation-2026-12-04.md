# T293 — Constructive Boolean lattice compensation (Claude, 2026-12-04)

Owner directive "PNP-001 — Constructive Boolean Lattice Compensation".
- The mechanism (kernel basis, coordinate gcds g_i, row-sum rule, forcing loop) is the owner's.
- T290–T292 are preserved.
- Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) is unchanged.

## Artefacts

**Lean file:** `lean/T293_LatticeForcing.lean`
- sha256 `a78388fff6a5056c7e05062cc71b9a384c0f35d916134aa429fd028f6e81b703`.
- rc = 0; 0 errors, warnings or `sorry`.
- All 10 `#print axioms` report exactly {propext, Classical.choice, Quot.sound}.
- Log: `audits/lean-hashbound-2026-12-03/T293_LatticeForcing.out`.

**Rust check:** `checks/t293/lattice.rs` (sha256 `c91e334a…31480fc`), output `checks/t293/lattice.out` (sha256 `6f2b5d53…e792`).
- Deterministic; no randomisation.
- Arithmetic is i128 with checked operations, so an overflow aborts the run.
- Each round asserts A z₀ = b and A K = 0.
- The ground truth for G10/F16 is a separate exhaustive count over 2ⁿ, used only as a check.

## Kernel-checked theorems (Lean)

| Id | Statement |
|---|---|
| 293.1 `attainable` | Suppose z₀ + K t (t ∈ ℤᵏ) are exactly the integer solutions. Then {z_i} = z₀ᵢ + g_i ℤ, where g_i = gcd_j K_ij. Uses Mathlib Bézout `Finset.gcd_eq_sum_mul`. |
| 293.2 `rowsum_kernel`, `g_dvd_rowsum` | If A1 = 3·1 and A z₀ = 1, then A(3z₀ − 1) = 0 and g_i ∣ 3z₀ᵢ − 1. |
| 293.3 `rule_g_two`, `rule_g_ge_three`, `rule_g_one` | For Boolean solutions: g = 2 forces x_i = 1; g ≥ 3 is impossible. For g = 1 both values are attainable, but **only coordinate-wise**. |
| 293.4 `bool_in_class` | Every Boolean solution satisfies g_i ∣ x_i − z₀ᵢ. This is the general criterion after variables have been fixed; it does not use the row-sum identity. |
| 293.5 `loop`, `loop_unsat_sound`, `loop_survive_preserves`, `loop_no_fuel_out` | The full forcing loop (see below). |
| 293.6 `F16_survives` | For each of the 16 variables, two explicit integer solutions with z_i = 0 and z_i = 1, checked by `decide`. Hence g_i = 1 for every variable of F16. |

Details of 293.5:
- An UNSAT result implies there is no Boolean solution.
- A SURVIVE result leaves the Boolean solution set unchanged.
- Every recursive round fixes at least one previously unfixed variable, so fuel n + 1 suffices (at most n + 1 rounds).
- The loop is parameterised by a coordinate oracle `att` with its exact specification (`hatt`). 293.1 shows that one integer normal form per round implements this oracle.

## Results on the original instances (pure mechanism)

### G10 (proofbook seq 3726)

| Round | Kernel rank | Result |
|---|---|---|
| 1 | 3 | g = [2,1,1,1,1,1,1,1,1,1], so **x₀ = 1 is forced** |
| 2 | 2 | g₃ = g₄ = 0, so x₃ = x₄ = 0 |
| 3 | — | nothing new: **survives**, 7 of 10 variables unfixed |

Readable form of the round-1 forcing: C₂ − C₄ + C₅ = x₀ + 2x₄ = 1, so x₀ is odd, hence x₀ = 1 and x₄ = 0.

### F16 (seq 3778)

| Round | Kernel rank | Result |
|---|---|---|
| 1 | 5 | g_i = 1 for all 16 variables: **survives immediately**, nothing forced (Lean `F16_survives`) |

Both instances are unsatisfiable (exhaustive count: 0 Boolean solutions). So coordinate consistency does **not** imply simultaneous Boolean consistency. G10 and F16 are explicit counterexamples.

## Residual investigation (because both instances survive)

These are two sound extensions. Neither is part of the owner's mechanism.

**(P) Nonnegativity propagation.**
- Rule: if a row has right-hand side 0 after substitution and all its unfixed coefficients are ≥ 0, every variable with a positive coefficient is forced to 0.
- G10 + (P) is refuted in round 3:
  - x₀ = 1 forces x₁ = x₂ = x₇ = x₈ = 0 and x₃ = x₄ = 0;
  - C₄ gives x₅ = 1 and C₆ gives x₆ = 1;
  - then C₇ gives x₉ = −1, which is outside {0,1}.
- F16 + (P) still survives with 0 variables fixed.

**(L1) Level-1 product lift.**
- Variables: x_i and y_ij = x_i x_j.
- Rows: for each clause c and each variable j, Σ_{i∈c} x_i x_j = x_j.
- Every Boolean solution lifts to an integer solution of this system.
- Results with the same lattice forcing loop:
  - G10 + L1 is UNSAT in round 1 (max |entry| 12).
  - F16 + L1 forces 43 coordinates in round 1. In round 2 the system has no integer solution, so it is **UNSAT** (max |entry| 308).
  - So the integer lattice of the degree-2 lift, iterated with coordinate forcing, refutes both instances.
- Compare: over GF(2), F16 needs PC = NS degree 3 (seq 3778).

**Status of the residual results.**
- They come from Rust computation only.
- There is no independent certificate yet. The planned certificate is a dual vector (u, w) with D e_i = D g w + g Aᵀu for each forcing, plus an integer-infeasibility certificate for the last round. It is not yet checked in Lean.
- The G10 + (P) chain above can be checked by hand.

## Bit complexity — open

- Observed maximum entries during the normal form: 4 (G10), 6 (F16), 12 (G10 + L1), 308 (F16 + L1).
- The pivoting in `lattice.rs` is naive. It has **no proved** polynomial bound; overflow would abort, not truncate.
- A polynomial integer normal form (Hermite/Smith; recalled as Kannan–Bachem 1979, not re-read) is neither implemented in Rust nor formalised in Lean.
- Round count: at most n + 1 (Lean, 293.5). Normal forms per round: one (293.1).

## Status

- The pure lattice mechanism is a sound, polynomially bounded forcing procedure (bit bound still open). It is not complete: G10 and F16 survive it.
- The lift extension refutes both instances. This is a finding about two instances, not a universal procedure.
  - The lift has fixed degree.
  - Whether some fixed lift level with lattice forcing decides all Positive Exact-One instances is unproved, and is not claimed.
- There is no polynomial-time algorithm for arbitrary Positive Exact-One. P = NP is not established.

## Next obligations

1. Emit dual certificates from `lattice.rs` and check the G10 + L1 and F16 + L1 refutations in Lean, without trusting the Rust code.
2. Implement a normal form with a proved polynomial coefficient bound (Rust), and formalise the bound in Lean.
3. Determine the lift level actually needed: does L1 with forcing refute all recovered cores (≤ 10 variables, 848 classes)? This is a deterministic check over the existing core list, not random enumeration.
