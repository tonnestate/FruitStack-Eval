# T151 — Cross-characteristic self-completion (2026-11-30)

Status:
- **PROVED:** the rules and transfers.
- **CONFIRMED:** measurements and certificate checks (checks/T151_cross_characteristic.py, T151b_decisive.py; results in T151_cross_characteristic_results.json and T151b_decisive_results.json).
- **No new proof class.** The decisive instance has a short Cutting-Planes refutation (§6).
- Not FruitStack-verified. T127.B(b), (40a), (8) remain OPEN.

## 1. Spaces (same instance, same variables, A x = 1 over ℤ, x ∈ {0,1}ⁿ)
**F₃ equivalence (PROVED).** A clause sum s ∈ {0,1,2,3} satisfies s ≡ 1 (mod 3) only for s = 1. So Ax ≡ 1 (mod 3) together with x² = x is equivalent to Positive 1-in-3-SAT.

Local closures:
- **F_p (p = 2, 3):** RREF with provenance, inconsistency certificate λ, affine solution space x = x₀ + Nt. From it: constant coordinates and proportional pairs (N_u = a N_w).
- **F₂ additionally:** T149 to a genuine fixpoint, then T150 coupling, on the parity parametrization of all current equations. Derived units in span Z_{0} are searched for x-support ≤ 2 by reduction, without enumeration.
- **ℚ:** RREF with provenance, constants, proportional pairs, and an exact interval rule on every RREF row (x_v = 0 or 1 infeasible within [lo, hi]).
- **ℤ:** diagonalization UAV = D with U tracked. Certificate y = U_i / D_ii with yᵀA ∈ ℤⁿ and yᵀb ∉ ℤ. The primes of D are reported; the characteristics are read off the structure, not chosen arbitrarily.

## 2. Transfers (PROVED; never by identifying F₂ with F₃)
A relation with support ≤ 2 (x_v = c, or x_u − a·x_w = k in F_p or ℚ) is lifted by the exact 2-variable Boolean case table over {0,1}².

The resulting facts are x_v = c, x_u − x_w = 0, x_u + x_w = 1, or a contradiction. Each is an **integer** equation, hence valid in every F_p (via ℤ → F_p, a ring homomorphism) and in ℚ.

Information loss: a relation with support k and coefficient sum Σ|a_i| ≥ p generally has no exact lift. In F₃, every 2-support relation lifts exactly because the range length 3 equals p.

## 3. §5: general F₃ certificate on CNT
λᵀA ≡ 0, λᵀ1 ≢ 0 (mod 3), found from the matrix by Gauss elimination with provenance. Nothing CNT-specific is used.
- **144/144** CNT instances refuted (all of T150a plus the T149 fixpoint instances).
- 0 certificates failed the independent exact re-check.
- The owner's independent re-implementation: 60/60.

## 4. §10: decisive instance (PROVED unsat, all mechanisms checked)
Family UW_t(p, k):
- the CNT_t(p) core, plus u in two P clauses and w in two N clauses;
- a parity block of k odd clauses in which u occurs once and every other block variable twice.

**Unsat proof (exact).**
- Core: Σ_P − Σ_N = 3(z₁+…+z_t) + 2x_u − 2x_w = t.
- Block: Σ_B = x_u + 2·(block variables) = k, so x_u is odd, i.e. x_u = 1.
- For t = 4: 3S = 2 + 2x_w ∈ {2, 4}, which is not a multiple of 3. Contradiction.
- The identities are checked per instance in check_unsat_identity.

Results for t = 4, k = 15:
| Instance | n | d | F₂ alone (linear + T149 fixpoint + T150 saturated) | F₃ alone | ℚ alone | ℤ alone | Coupled |
|---|---|---|---|---|---|---|---|
| UW4_p36_s1 | 122 (m = 83) | 39 | fixpoint (54,400 probes) | fixpoint | fixpoint | feasible | **REFUTED**, 164 s |
| UW4_p48_s0 | 158 (m = 107) | 51 | fixpoint | fixpoint | fixpoint | feasible | **REFUTED** |

- UW4_p36_s0 does not qualify: T149 refutes it alone.
- Refutation chain for UW4_p36_s1:
  1. F₂ linear: x_u = 1 (constant coordinate), plus equalities.
  2. Lift to integer facts.
  3. F₂ T149/T150 units on the core.
  4. Transfer to F₃.
  5. F₃ linear inconsistency (λ).
- All certificates re-checked: 0 failures.
- Controls BAL_p6/12/36 and planted 0–3 (with explicit witness): **0/7 refuted** in every mode.

So, for **these implemented mechanisms**, there is a provably unsat instance where T147–T150 and every isolated closure reach a fixpoint and only the cross-characteristic coupling refutes. The requirement of owner §10 (1–4) is met.

## 5. Which property gives the extra power
The Boolean domain {0,1} ⊂ ℤ embeds injectively into every F_p and into ℚ. A low-support consequence from one characteristic becomes an exact integer equation and thus a constraint in every other one. That is CRT-like reasoning on {0,1}.

In ℤ/6 with x² = x this is not possible: 3 and 4 are idempotents. So the correct joint algebra is ℤ with Boolean semantics, not ℤ/6.

## 6. Classification (not a new proof system)
Short Cutting-Planes refutation of UW4 (by hand, PROVED). Treat the core and block identities as equalities:
1. Block: x_u + 2s = k (s = sum of block variables) gives 2s ≥ k − 1 and 2s ≤ k. Rounding gives s = (k−1)/2, hence x_u = 1.
2. Core: 3S − 2x_w = 2 gives S ≤ ⌊4/3⌋ = 1 and S ≥ ⌈2/3⌉ = 1, so S = 1.
3. Then 2x_w = 1, giving x_w ≤ 0 and x_w ≥ 1. Contradiction.

So the instance is easy for CP (and for PC over ℚ/ℤ with Boolean axioms). T151 is a coupling of mechanisms that are incomplete on their own; it does not exceed known systems.

Literature (CP, PC over ℤ_m) not re-checked in this session. No novelty claim.

## 7. §11 answers (proved or measured only)
- **Stabilization:** the number of Boolean facts is ≤ n + n(n−1) (values, equalities, complements), so after at most that many rounds there are no new facts. Measured: 1–2 rounds.
- **New information from a transfer:** exactly when the lifted fact is not already linear in the target space. Example: F₂ x_u = 1 in F₃.
- **Information loss:** relations of support > 2 with coefficient range ≥ p.
- **Characteristics from structure:** the primes of the diagonal of A (ℤ diagonalization) are the candidates for linear certificates.
- **Degree:** each transfer step is PC degree ≤ 2 (x² = x with a 2-variable relation). No general overcoming of a degree barrier is shown or claimed.
- **Open:** the owner's 46/31 instance could not be checked; the message arrived truncated (18 of 31 clauses).
