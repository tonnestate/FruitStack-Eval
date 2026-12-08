# T294–T296 — Product lift, Boolean aggregates, positivity (Claude, 2026-12-04)

Owner directives:
- "Continuous Constructive Development of the Product-Lift Mechanism";
- "Continuous Development: Boolean Hypergraph Contraction".

Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) is unchanged. T290–T293 are preserved. The mechanisms
(set product lift, structural zeros, Boolean aggregates, the PHP certificate) are the owner's.

## Artefacts

**Lean** (Lean 4.35 + Mathlib). Every file: rc = 0, 0 errors, warnings or `sorry`; axioms ⊆ {propext,
Classical.choice, Quot.sound}. Logs in `audits/lean-hashbound-2026-12-03/`.

| File | sha256 |
|---|---|
| `lean/T294_ProductLiftCertificates.lean` | `3ddea86524140f1660bf10398534f50f755603f9f5f6426fd2a37811ca16ef81` |
| `lean/T295_BooleanAggregates.lean` | `e2a66f6b8554508de57a0023c3d7a4e74eb3a52975e4c2ff23984151124343b8` |
| `lean/T296_PositivityChecker.lean` (imports T294) | `9edecaa7e72ef43accffa70d2dc1bcb4bc9216ab89a70683e6eaedc90e938dbf` |

**Rust:** `checks/t294/plift.rs`, current sha256 `3f096d39…3aa3f9`.
- Outputs:
  - `eval-2026-12-04.out` (produced by revision `e7d6b74f…`; positivity was not yet present then and is off by default since);
  - `php-pos-2026-12-04.out`.
- Arithmetic is i128 with every operation checked; an overflow is reported, never truncated.
- In eval mode every certificate is self-checked with exact arithmetic.

## 1. Completed result: dual certificates, checked in Lean (T294)

**The lift.**
- Variables are y_S for independent S (no clause contains two elements of S). Rows are (S, c) with S ∩ c = ∅:
  Σ_{j∈c, S∪j indep.} y_{S∪j} = y_S.
- Rows with S ∩ c ≠ ∅ are identities, by idempotence and the structural zero. They are not generated.

**Soundness.** `row_sound` holds for **every** list S. A term with a conflict is 0 (`y_conflict`, via `pair_zero`:
Σ = 1 together with 0/1 values gives pairwise exclusion).

**Certificate checker `run`.** Its soundness (`run_sound`, `unsat_of_run`) is proved. It has three step types:
- force: p·A = D e_S − D g w, D ∣ p·b, and the other Boolean value is excluded mod g;
- dead: both Boolean values are excluded;
- infeasible: p·A = D w with D ∤ p·b.

**Certificates (`plift cert`, minimised to the steps actually needed):**
- `G10_unsat`: 1 step (dead y_{9}, 10 rows).
- `F16_unsat`: 3 steps. y_{5,8} = 1 and y_{5,11} = 1 are forced, then a 4-row combination is infeasible mod 3.
- Both are checked by `decide +kernel` (kernel evaluation, no `native_decide`).

## 2. Deterministic corpus evaluation (diagnostic evidence, not a proof of generality)

| Corpus | Entries | Level-1 lift + lattice forcing |
|---|---|---|
| `lab/review-2026-11-19/cores_fast_n9_classes.json` (all isomorphism classes ≤ 9 variables) | 848 | 848 UNSAT, 1 round, max\|entry\| 96 |
| `lab/review-2026-11-20/fails_n10_*.txt` (n = 10 without a degree-2 NS certificate) | 47,088 | 47,088 UNSAT, 1 round, max\|entry\| 4847 |

There are no survivors in the corpus. So there is no missing product relation to determine.

**PHP^{n+1}_n** (deterministic family; `plift family php`):
- Lattice only: level 1 suffices for n = 2, 3; level 2 is needed for n = 4, 5.
  - The naive normal form reaches max|entry| 1,146,508 at n = 5, level 2.
  - Without positivity, the required level grows with n.
- With positivity (exact Farkas, below): level 0 suffices for n = 1…7. The certificate is −Σ(pigeon rows) + Σ(hole rows).

## 3. Boolean aggregates and the PHP certificate (T295, owner's theorems)

- **`aggregate_idem`**: x_i² = x_i and x_i x_j = 0 (i ≠ j) imply X_S² = X_S.
- **`complement_idem`**: Z_S = 1 − X_S is idempotent.
- **`aggregate_conservative`**: on 0/1 vectors with pairwise exclusion there is exactly one z ∈ {0,1} with X_S + z = 1.
  This is the conservative extension with unique reconstruction of the auxiliary variable.
- **`php_identity`**: the owner's certificate, as a ring identity
  h − p = Σ_j(1 − H_j)² + Σ_i f_i − Σ b_ij − 2Σ_j Σ_{i<k} e_ikj.
  **`php_unsat`**: with f = b = e = 0 we get p ≤ h, over ℤ, for all p and h.
- **`php_eo_identity`, `php_eo_unsat`**: the same certificate in the actual Positive Exact-One encoding.
  - The hole variable s_j **is** the complement Z = 1 − H_j.
  - h − p = Σ s_j² − Σ(s_j² − s_j) + Σ f_i − Σ g_j.
  - No pairwise structural zero is needed.
  - Size: h squares plus O(p·h) linear terms, i.e. linear in the instance.

Cost of structural zeros, if the owner's form is used directly in the wide encoding:
- From a clause of width w, deriving x_a x_b = 0 algebraically needs products of supersets (inclusion–exclusion).
  Up to 2^{w−2} terms per pair are needed.
- In the 0x16 encoding the clause width is 3, so this is constant per clause.
- Pairs in different chunks of a T290 split chain need the aggregate auxiliary variables instead. The chain variable
  t = a + b is exactly X_S for its chunk (290.3).
- The complement form (295.3) avoids this cost altogether.

## 4. Positivity in the checker (T296)

- New step `nonneg p`: p·A has a nonnegative coefficient at every key and p·b < 0. Sound because y_S ≥ 0
  (`ev_nonneg`, `run2_sound`, `unsat_of_run2`).
- `PHP5_unsat` is checked by `decide +kernel`.
- Rust: an exact phase-1 simplex over ℚ (i128 fractions, checked) finds the Farkas multipliers and self-checks them.

## 5. Hypergraph integration — what is established

- Each lift row (S, c) is a hyperedge from y_S to {y_{S∪j}}. Structural zeros delete nodes. Each row sum is a
  certified Boolean aggregate X_{S,c} = y_S (295.1 applied to row_sound).
- Every aggregate the algorithm uses therefore has a Lean-proved semantic justification. Lattice and LP act on these
  aggregates without expanding them.
- **Effective construction mechanism:** at level d the candidate aggregates are exactly the lift rows: ≤ m·n^d rows
  over ≤ n^{d+1} nodes, generated in O(m·n^{d+1}) time.
- **Not established:** that the transformation laws of V26/V12–V14 (relations, subsystems, transformations; RGB
  contraction; interface algorithm, Props. 7.2/7.6) produce a polynomially bounded set of aggregates that suffices
  for **every** instance.
- The PHP results show that the useful aggregate (s_j = Z) is already present in the encoding. In that family, the
  missing piece was positivity, not an aggregate.

## 6. State of the universal objective (honest)

A deterministic algorithm A_d is now in place: level-d lift, then lattice forcing, then a Farkas/LP step, iterated.
- **Proved:** soundness of every refutation step, in Lean.
- **Proved:** termination at ≤ N + 1 forcing rounds (T293 `loop_no_fuel_out`, N = number of lifted variables).
- **Per level d the size is polynomial:** n^{d+1} variables, m·n^d rows.

**Open — this is the full gap to the theorem:**
1. **Completeness at constant level:** that some fixed d refutes every unsatisfiable Positive Exact-One instance.
   - Without this, A_d is a polynomial-time *semi*-decision procedure for UNSAT, not a decider.
   - PHP needs growing d with the lattice alone and d = 0 with positivity. Whether some family needs unbounded d with
     both is open here.
2. **Polynomial bit complexity:** both the integer normal form and the LP must be provably polynomial.
   - The implemented pivoting (lattice) and the simplex (LP) are not provably polynomial.
   - Polynomial procedures are known (Kannan–Bachem 1979 for Hermite/Smith normal forms; the ellipsoid method for
     LP), recalled and not re-read. They are neither implemented nor formalised.
3. **Witness extraction:** given a complete decider, self-reducibility (fix x_i, ask again, n + 1 calls) is standard.
   It is not yet formalised. Without item 1 there is no decider to reduce.

**P = NP is not established.**
