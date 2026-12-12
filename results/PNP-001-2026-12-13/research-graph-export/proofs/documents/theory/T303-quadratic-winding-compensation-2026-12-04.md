# T303: Quadratic winding compensation

*Claude, 2026-12-04*

- **Owner directive:** "PNP-001 — Quadratic Winding Compensation".
- **Provenance:** the rank-one CG argument, X = δδᵀ, the cycle equations and the five-cycle minority identity come from the owner. Claude did the Lean formalisation, the Rust implementation, the B21 evaluation and the exact witness.
- **Unchanged:** V26 (B. Tonn, https://zenodo.org/records/24747741), T273–T302, and the B21 certificate `checks/t301/b21-refutation-level4.txt`.

## Artefacts

**Lean:** `lean/T303_QuadraticWinding.lean`
- sha256 `66231f354a08d9ed63219b3a326e009c28e86de1a403839eadd4a8559fe7c345`
- rc = 0, no `sorry`, standard axioms
- hash log: `audits/lean-hashbound-2026-12-03/T303_QuadraticWinding.out`

**Rust:**

| Source | Output |
|---|---|
| `checks/t303/qwc.rs` | `qwc-2026-12-04.out` |
| `checks/t303/sdpcheck.rs` (**independent** checker) | `sdpcheck-2026-12-04.out` |
| `checks/t303/lift.rs` (lifted test, **numerical only**) | `lift-2026-12-04.out` |

**Witness:** `checks/t303/b21-sdp-witness.txt`, sha256 `0dfcb32b…007ae`.

## 1. Rank-one CG (owner 1): proved

| Lean | Statement |
|---|---|
| `floor_half` | Rounding step: b ≥ k/2 + 1/2 with k integral ⇒ ⌊b⌋ ≥ k/2. |
| `cg_rank_one` | **Setting:** constraints \|a_C·(p+2z)\| ≤ M_C with a_C ∈ [−1,1]^n and M_C ≥ 1. **Claim:** every valid integer inequality c·z ≤ b gives c·z* ≤ ⌊b⌋ at z* = −p/2. |

**Proof idea.** It is enough to test z = z* + (sgn c_k / 2)e_k, i.e. w = ±e_k. The full L1 ball is not needed.

**Applying it to the rounded cycle relaxation needs two facts:**
- simple cycles have coefficients in {−1, 0, 1};
- with no 4-cycles, M_C = (L − r_L)/3 ≥ 1.

Both are elementary facts about fundamental coordinates and graphs; the theorem takes them as hypotheses.

**Scope.** Only the unanchored rounded relaxation. No statement is made about lifted formulations.

## 2. Quadratic system (owner 2): proved and corrected

| Lean | Statement |
|---|---|
| `quad_form` | aᵀ(δδᵀ)a = (a·δ)², which equals 9w_C². |
| `diag_one` | X_ee = 1. |
| `five_S` | For a 5-cycle with Σε = ±3: Σ_{i<j} ε_iε_j = 2. |
| `five_owner` | For a 5-cycle with Σε = ±3: 3ε_iε_j = Σ_k(ε_iε_k + ε_jε_k) − 3. |
| `five_P` | The equivalent off-diagonal form y_ij − Σ_{k∉{i,j}}(y_ik + y_jk) = −1. |

**Correction to the owner's table:**
- Length 3: aᵀXa = 9.
- Length 4: aᵀXa = 0.
- Lengths 5 and 7: aᵀXa = 9.
- **Length 6: aᵀXa ∈ {0, 36}.** This is not a linear equation; it gives only the bound 0 ≤ aᵀXa ≤ 36.

**System on B21:**
- 49 equations (S) and 490 equations (P), over 861 off-diagonal entries plus 42 fixed diagonal entries (903 in total);
- exact rank **294**;
- consistent over Q (fraction-free elimination, overflow-checked; largest entry 200).

## 3. Certificates (owner 3): proved

| Lean | Statement |
|---|---|
| `certificate_sound` | If Q = Σλ_jA_j ⪰ 0 and ⟨A_j, δδᵀ⟩ = b_j, then Σλ_jb_j ≥ 0. So Σλb < 0 refutes every ±1 solution. |
| `no_certificate` | If some X = Σ_m μ_m u_m u_mᵀ (μ ≥ 0) satisfies all ⟨A_j, X⟩ = b_j, then **no** certificate exists. |

## 4. B21: no positivity certificate exists (exact)

**Result:** the SDP {X ⪰ 0, X_ee = 1, (S), (P)} is **strictly feasible**.

**How the witness was found:**
- Alternating projections between the affine set and {X ⪰ τI} converge for τ = 0.2.
- The free entries were rounded to 2⁻²⁰. The pivot entries were then solved **exactly** (lcm of pivots = 16).

**The witness:** X = N/2²⁴.

**Checks in `qwc.rs`:**
- all 539 equations hold exactly in integers;
- diagonal = 1;
- PSD certificate: 2⁴⁰N = D·KKᵀ + R, with R diagonally dominant and positive diagonal. R decomposes into rank-one terms with 2-sparse vectors, so X is of the form required by `no_certificate`. That decomposition is elementary and is not formalised in Lean.

**Independent check (`sdpcheck.rs`, no shared code):**
- own construction of B21;
- cycles enumerated by DFS;
- the owner's identity in its original form, for all 980 ordered pairs;
- own Cholesky / Gershgorin PSD check.
- All exact; rc = 0.

**Consequence (by `no_certificate`):** the owner's system (S) + (P), even with every PSD combination, **cannot** refute B21. This is a proof for the exact system, not a numerical result.

**Instructive negative result.** The analytic centre "oriented correlation 1/5 inside every 5-cycle, 0 elsewhere":
- satisfies all 539 equations exactly, with no sign conflicts;
- but is **not** PSD (λ_min = −0.214).

The positivity therefore really is active, but it is too weak.

**The witness also satisfies:**
- every 6-cycle bound: aᵀXa ∈ [6.65, 9.75] ⊂ [0, 36].

**But it violates:**
- the 7-cycle equation aᵀXa = 9 (values 8.18–12.92). Combining with 7-cycles is therefore a genuine strengthening → section 5.

## 5. Combination with the existing laws (lifted, numerical)

**Moment matrix** of degree 2 over z = (1, δ₁…δ₄₂, s₁…s₄₉), where s_C is the winding sign of each 5-cycle (92 × 92, 4186 unknowns).

**Constraints:**
- Y ⪰ 0 and Y_uu = 1;
- the linear T301 law Σε − 3s_C = 0, multiplied by **every** variable;
- the minority products (ε_i − s)(ε_j − s) = 0;
- all 142 7-cycle equations (Σε)² = 9.

This system contains (S) and (P). It also contains the T301 overlap laws as second moments of the pairs (s_C, s_D).

**Result (numerical, `lift-2026-12-04.out`):**
- Row rank 3719; the linear system is consistent.
- Alternating projections stall at a stable gap of **1.697** (min eigenvalue −1.068), for both τ = 0 and τ = 0.05. This was the numerical sign of infeasibility.

**Made exact in T304:**
- `checks/t304/b21-lifted-certificate.txt` is a rational dual certificate with Q ⪰ 0 and value −1.040227 < 0.
- It is checked independently by `checks/t304/lcheck.rs`.
- So the lifted system is **infeasible**, which is a branch-free refutation of B21. See `theory/T304-spectral-integer-compensation-2026-12-04.md`.

## 6. Universal question: separating the three levels

- **Verification** of a given certificate Q:
  - polynomial, by exact rational LDLᵀ or Gershgorin decomposition;
  - certificate size = bit length of λ.
- **Construction:**
  - an SDP of polynomial dimension;
  - exact SDP feasibility is **not** known to be in P in bit complexity. Ellipsoid and interior-point methods are polynomial only with tolerance and under bounded-radius / interior conditions (recalled; Ramana / Porkolab–Khachiyan).
  - This was not assumed here.
- **Completeness:**
  - Dropping rank(X) = 1 loses exact decision semantics, as B21 shows (section 4: feasible, yet not 3-colourable).
  - A universal theorem would need a family of **polynomial-size** lifted systems that refutes every non-3-colourable graph.
  - Fixed degree is not enough, by known SOS lower bounds for colouring and CSP instances (recalled, not re-read, not relied on).
  - Whether lifting **in winding coordinates** escapes these bounds is open. It would need a separate transfer theorem.

## Status

- **Proved (Lean):** rank-one CG, the quadratic identities, and certificate soundness and obstruction.
- **Proved (exact witness, independently checked):** the owner's quadratic system has **no** refutation certificate for B21.
- **Measured (numerical):** section 5.
- **Not established:**
  - a branch-free refutation of B21;
  - universal completeness;
  - polynomial construction.
- **P = NP is not established.**
