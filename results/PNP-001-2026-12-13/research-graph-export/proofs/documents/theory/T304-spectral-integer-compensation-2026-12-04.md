# T304: Spectral and integer compensation; branch-free refutation of B21

*Claude, 2026-12-04*

**Owner directives:**
- "Spectral Hypergraph Compensation"
- "Spectral Rank-Two Contraction and Global XOR Recovery"
- "Global Integer Spectral Compensation"
- "Exact Spectral Compensation and Cycle-State Generalization", items 1 and 2 (the seven-cycle ablation)

**Provenance:**
- The owner supplied the statements: V = J − 2I, local spectral form, rank-two/XOR, kernel propagation, integer positivity, and the girth-8 boundary.
- Claude did the Lean formalisation, the Rust implementations, the lifted certificate and the ablation.

**Unchanged:** V26 (B. Tonn, https://zenodo.org/records/24747741), T273–T303, and all earlier certificates.

## Artefacts

**Lean:** `lean/T304_SpectralCompensation.lean`
- sha256 `d6bd4a7b98d22d803d75020cbab5d440175ec499515c8415b6d37cedcb0803e0`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T304_SpectralCompensation.out`

**Rust** (all in `checks/t304/`):

| Source | Output | sha256 prefix | Purpose |
|---|---|---|---|
| `lcert.rs` | `lcert-2026-12-04.out`, `lcert-no7-2026-12-04.out` | `d27931aa` | Construction of the certificate. f64 construction, exact i128 check. |
| `lcheck.rs` | `lcheck-2026-12-04.out` | `ee96d87b` | **Independent** checker; no shared code. |
| `nowit.rs` | `nowit-2026-12-04.out` | `b0b1877d` | Exact witness for the ablation. |
| `fivecol.rs` | `fivecol-2026-12-04.out` | `4ff0b6af` | Deterministic ±1 search. |

**Certificate files:**
- `b21-lifted-certificate.txt`, sha256 `a1ed926f5a6487c0a187989768817b05ed2cc00c7206b14b1662589a9916039d`
  - 5091 multipliers: 4459 L5, 490 M5, 142 C7
  - 92 diagonal values
- PSD decomposition `b21-lifted-psd-K.txt`, sha256 `4b7f142503561f5fb62ba847c53d3d066a672ed9e7c1c974784c67782d63f4f3`

## 1. Local spectral theorem (owner A/B): Lean

| Lean | Statement |
|---|---|
| `V_inv` | V⁻¹ = −½I + ⅙J is the inverse of V = J − 2I. |
| `local_repr` | (S) and (P) imply X_C = V diag(p) Vᵀ with p_k = (3 − r_k)/6. |
| `p_sum` | Σp = 1. |
| `p_nonneg` | X ⪰ 0 implies p ≥ 0 (take u = row k of V⁻¹). |

So {(S), (P), X_C ⪰ 0} is exactly V·Δ₅·Vᵀ, the hull of the valid 5-cycle states.

**Rank:** rank X_C = |supp p| because V is invertible. This was not formalised.

## 2. Rank two, kernels, XOR coupling: Lean

| Lean | Statement |
|---|---|
| `rank_two_core`, `rank_two_states` | Two remaining minority positions are equivalent to signed equalities, which are XOR equations. |
| `kernel_of_pm_one` | If A ⪰ 0, A_ee = A_ff = 1 and A_ef = s = ±1, then A(1_e − s1_f) = 0. |
| `xor_couple`, `xor_is_sum` | The majority bit is eliminated; m_e ⊕ m_f = m_e + m_f. |

**Scope:** this is SAT-side witness extraction, not a refutation tool. B21 has a strictly positive definite feasible X (T303), so no kernel is forced there.

## 3. Integer positivity and the universal boundary: Lean

| Lean | Statement |
|---|---|
| `odd_pos` | For δ ∈ {±1} and odd Σa: (aᵀδ)² ≥ 1. |
| `triangle` | The cut-metric inequalities are the 3-term cases. |
| `identity_admissible` | The arithmetic core of the owner's girth-8 argument. |

**B21, exact:**
- The T303 witness violates none of the 45,920 triangle inequalities and none of the pentagonal hypermetric inequalities.
- The isc witness is strictly interior to all 46,704 inequalities.
- So the strengthened pairwise system remains **feasible**.

**Boundary:** X = I satisfies every aᵀXa ≥ 1. Pairwise correlations plus integer positivity therefore cannot refute non-3-colourable graphs of girth ≥ 8.

## 4. B21: branch-free exact refutation (lifted degree-2 system)

**System:**
- Variables: Y over z = (1, δ₁…δ₄₂, s₁…s₄₉).
- Y ⪰ 0 and Y_uu = 1.
- L5: (Σε − 3s_C)·u = 0 for every u.
- M5: (ε_i − s_C)(ε_j − s_C) = 0.
- C7: (Σε)² = 9 on all 142 seven-cycles.

**Certificate:**
- Integers Λ_r give λ_r = Λ_r/2³⁰. The diagonal is D_u/2³¹.
- Q = Σλ_r A_r + diag ⪰ 0.
- value = Σλ_r b_r + tr Q = **−2233870647 / 2³¹ = −1.040227 < 0** (exact).

**Soundness:**
- Every proper 3-colouring gives a feasible rank-one Y. Every row is valid for colourings (T301 winding laws; T303 `five_*`).
- `certificate_sound` (T303) then gives ⟨Q, Y⟩ = value ≥ 0, a contradiction.
- So B21 is not 3-colourable, **without any case split**.

**Checks:**
- `lcert`: exact value and PSD check, rc = 0.
- `lcheck`, independent:
  - own B21 and own DFS cycles;
  - variables checked equal to {1} ∪ edges ∪ 5-cycles, and all 142 seven-cycle rows checked;
  - own row construction from the vertex sequences;
  - own Cholesky with K = round(2²⁰L), and R = 2⁹Qn − KKᵀ diagonally dominant;
  - result: identical value, rc = 0.
- **PSD decomposition:** Q = (KKᵀ + R)/2⁴⁰, with K stored in `b21-lifted-psd-K.txt`.

**Construction (numerical, not part of the proof):**
- The alternating-projection limit N has ‖N‖²_F = 2.8797.
- CGLS for λ has residual 3.4·10⁻⁴.
- A diagonal shift of ε = 0.02 is then applied.
- The value works out to −‖N‖² + 92ε.

## 5. Seven-cycle ablation (owner directive 1)

**Support:** the certificate has nonzero multipliers on all 142 C7 rows. As the owner required, necessity is **not** inferred from this.

**The reduced system without C7 is feasible. This is exact:**
- The L5 rows for all u say Y·(Σσe_δ − 3e_{s_C}) = 0.
- So every feasible Y has these 49 kernel vectors, and s_C = Σε/3 on its support.
- The system without C7 is therefore equivalent to the T303 system on X.
- Witness: Y = diag(1, W X Wᵀ/9), where X is the T303 witness and W = [3I; Σσ rows].
- `nowit.rs` checks all 4998 rows and the diagonal exactly, with denominator 9D. Y ⪰ 0 follows by congruence from the certified X.
- A τ-interior point **cannot** exist, because of the forced kernel. This explains why the alternating projections with τ = 0.05 did not converge.

**No integral witness exists:**
- `fivecol.rs` searched deterministically: 183,643 nodes.
- No δ ∈ {±1}⁴² gives every 5-cycle Σε = ±3.
- So the 5-cycle laws alone are integrally contradictory on B21, but the SDP does not see this without the 7-cycle equations.

**Consequence:**
1. The essential strengthening is the 7-cycle equation aᵀXa = 9. It is already in the owner's T303 table, but it was not in the T303 B21 system.
2. The s-lift is not essential. The L5 rows force s = Σε/3, and the global sign flip forces first moments to zero.
3. Hence the **pure X system is infeasible**: {X ⪰ 0, diag 1, (S) and (P) on the 49 five-cycles, aᵀXa = 9 on the 142 seven-cycles}. Proof: a feasible X would give a feasible Y = diag(1, WXWᵀ/9) for the lifted system.

## Status

- **Proved (Lean):** sections 1–3.
- **Proved (exact, independently checked):** the branch-free refutation of B21, and the necessity of the 7-cycle equations for this relaxation.
- **Not established:** universal completeness, and polynomial construction.
  - Exact SDP feasibility is not known to be in P.
  - Pataki–Touzov, named by the owner, shows that SDP solutions can need exponential size.
  - By the girth argument, every system made of short-cycle laws is empty on high-girth graphs.
- **P = NP is not established.**
