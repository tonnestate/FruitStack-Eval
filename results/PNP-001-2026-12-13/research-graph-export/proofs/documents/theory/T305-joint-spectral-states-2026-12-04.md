# T305: Exact joint spectral states and cycle-state generalisation

*Claude, 2026-12-04*

**Owner directives:**
- "Exact Joint Spectral State Compensation"
- "Exact Spectral Compensation and Cycle-State Generalization", item 2 (Exact-Two)

**Provenance:**
- The owner supplied the statements and the counter-witness.
- Claude did the Lean formalisation and the Rust check on B21.

**Unchanged:** V26 and T273–T304.

## Artefacts

**Lean:** `lean/T305_JointStates.lean`
- sha256 `cc79682b26488b603c44860d9266fc2d8ef04f2cbad291ba5157c13973f9dcf2`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T305_JointStates.out`

**Rust:** `checks/t305/pairk.rs` (sha256 prefix `0c8fe18c`), output `pairk-2026-12-04.out`.

## 1. Signed minority transformation, Exact-One and Exact-Two (Lean)

**General odd cycle**, with Σε = 3s and s² = 1:

| Lean | Statement |
|---|---|
| `T_minority` | (Tε)_i = (Σε)/6 − ε_i/2 = s·m_i, where m_i = (1 − sε_i)/2. For n = 5 this is u_C = V⁻¹ε = s m. |
| `minority_count` | Σm = (n − 3)/2: Exact-One for n = 5, Exact-Two for n = 7. |

**Seven-cycle hull**, with H = T X Tᵀ:

| Lean | Statement |
|---|---|
| `exact_two_moments` | Necessity, pointwise: H_ii = Σ_{j≠i} H_ij and Σ_{i≠j} H_ij = 2. With H_ij = E[m_i m_j] ≥ 0 this gives the three owner conditions. |
| `pair_state_decomposition` | Sufficiency: H = Σ_{i≠j} (H_ij/2)(e_i+e_j)(e_i+e_j)ᵀ. This reconstructs the 21 two-minority classes, with weights H_ij ≥ 0 summing to 1. |
| `state_image` | The class {i,j} is ε = 1 − 2(e_i+e_j). |
| `T7_inv` | T⁻¹ = J/2 − 2I, so X ↔ H is bijective. |

Together: **H_ij ≥ 0, H_ii = Σ_{j≠i} H_ij and Σ_{i<j} H_ij = 1 describe exactly the hull of the 7-cycle states (up to ±).**

## 2. Pair bound (owner §2) (Lean)

`pair_bound`: for any finite distribution, Σ_j |K_ij| ≤ p_{C,i} with K = E[s_C s_D m_C m_Dᵀ]. Columns follow by symmetry.

**Separation cost:**
- Row i holds iff all 32 sign inequalities Σ_j η_j K_ij ≤ p_i hold.
- The most violated one is η = sign(K_i·).
- Cost: O(25) per pair, or O(|pairs|·25) overall.

## 3. Residual transport (owner §3) (Lean)

`transport` and `split_signs`:
- If the row and column bounds hold and Σp = Σq, then P = |K| + r sᵀ/R (or P = |K| when R = 0) satisfies P ≥ |K| and has the right row and column sums.
- Then P± = (P ± K)/2 ≥ 0, P⁺ − P⁻ = K, and P⁺ + P⁻ = P.

**Edge-disjoint pairs:** P± is a distribution on (i, j, s_C s_D). So pair_bound together with transport is **necessary and sufficient** for (p_C, p_D, K).

**Overlapping pairs:** these were not formalised. Incompatible cells become structural zeros, and feasibility is then a transport with forbidden cells (Hall condition), not closed-form. The union exactness the owner asked for additionally needs cycle rank 2 of C ∪ D; otherwise C and D do not span its cycle space.

## 4. Strict separation theorem (owner §3) (Lean)

**The counter-witness:** X on two disjoint 5-cycles has diagonal blocks (J + 4I)/5 and off-diagonal block (1 − 2e₁)1ᵀ/5.

| Lean | Statement |
|---|---|
| `X_local` | Satisfies the local 5-cycle identities (S) and (P) on both blocks. |
| `X_triangle` | Satisfies all triangle inequalities, since every off-diagonal entry has \|·\| ≤ 1/5. |
| `X_psd` | X ⪰ I/5, via an explicit SOS. The owner's bound 4(1/5 − √5/15) is not needed. |
| `odd_pos_of_bounds`, `X_integer_positivity` | aᵀXa ≥ 1 for every integer a with odd Σa. If \|a\|² ≥ 5 this follows from the spectral bound; if \|a\|² ∈ {1, 3} it follows from \|X_ij\| ≤ 1/5. |
| `K_first_row`, `strict_separation` | But K = V⁻¹X_CD V⁻ᵀ has first row 1/15·1, so Σ_j \|K_1j\| = 1/3 > p_{C,1} = 1/5. |

## 5. B21 (exact, `pairk`)

- There are 1176 pairs: 455 share an edge and 721 are edge-disjoint. This matches the owner.
- The T303 witness violates the pair bounds on **560** pairs (413 sharing, 147 disjoint); the largest excess is 0.0768.
- The isc witness violates them on **518** pairs.
- So the joint-state constraints cut off both existing feasible correlation matrices.

**Open:** whether {T303 system + pair constraints} is already infeasible **without** 7-cycles.

## Status

- **Proved (Lean):** sections 1–4.
- **Exact on B21:** section 5.
- **Not established:**
  - feasibility of the full pair system;
  - the overlap hull;
  - universal completeness.
- **P = NP is not established.**
