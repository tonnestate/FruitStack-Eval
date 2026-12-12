# T308: Constructive edge insertion ("Faraday induction")

*Claude, 2026-12-04*

**Owner directive:** "Constructive Faraday Induction". **Unchanged:** V26 and T273–T307.

## Artefacts

**Lean:** `lean/T308_FaradayInduction.lean`
- sha256 `57a201d8f8aa608d8e2f0e2a58cf13c5e991eae7619908784e9d6b0c27d4fe02`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T308_FaradayInduction.out`

**Rust:** `checks/t308/induct.rs` (sha256 prefix `520ab3bdea42d24a`), log `checks/t308/induct-2026-12-04.out` (22 runs, all rc = 0).

## Convention

- New edge (u, v).
- d = t_u − t_v and D = p_u − p_v.
- δ = 3w − D − 2d. This is the T306 representation δ = 2(t_v − t_u) + p_v − p_u + 3w.

## 1. Exactness of the law (Lean)

| Lean | Statement |
|---|---|
| `law_exact` | **Under ℓ ≤ h:** ∃ d ∈ [ℓ, h] with δ odd and \|δ\| ≤ 1 ⇔ D + 2ℓ − 1 ≤ 3w ≤ D + 2h + 1 and w ≡ D + 1 (mod 2). |
| `law_needs_nonempty` | **Correction to the owner's statement:** without ℓ ≤ h the law is not exact. Counterexample: D = 0, ℓ = 2, h = 1, w = 1 satisfies the law, yet [ℓ, h] is empty. |
| `extension_interval` | Explicit form: ⌈(D + 2ℓ − 1)/3⌉ ≤ w ≤ ⌊(D + 2h + 1)/3⌋, with parity w ≡ D + 1. |
| `feas_min`, `feas_shift`, `discrete_ivt`, `differences_interval` | The achievable values of t_u − t_v in a system of difference constraints form an **integer interval with no gaps**. Proof: the feasible potentials are closed under min and translation; min(t₂, t₁ + k) steps by at most 1 per k; a discrete intermediate-value theorem closes the argument. |
| `extension_exact` | When ℓ and h are the attained extremes, the law describes **exactly** the windings of the new edge for which the enlarged system is feasible, with the earlier windings fixed. |

**Construction:**
- ℓ = −dist(u→v) and h = dist(v→u), by two Bellman–Ford runs: O(nm) operations on integers of size O(n + max|w|).
- The set is a parity class inside an explicit interval; one side is unbounded when u and v lie in different components.

**Rust:** the computed set equalled the brute-force set (Bellman–Ford on every candidate w, |w| ≤ m + 3) at every insertion step. This covers C7, C9, W6, Petersen, GP(7,2), C13(1,5), K4, Grötzsch and 3 planted instances with n = 30 — 283 steps in total.

## 2. Induction over graph construction

**`induction_step` (Lean):** G_{k+1} is feasible ⇔ **some** feasible state of G_k has a nonempty extension set. ℓ(w_old) and h(w_old) depend on the earlier windings.

**Joint representation:**
- h(w_old) = min over paths of affine functions of w_old, so it is concave; ℓ is convex. The rational relaxation of the extension condition is therefore convex.
- The integer condition with parity is the hard part (see T306 E for this point; not repeated here).
- A compact representation that preserves all dependencies already exists: the difference-constraint system with the windings as variables, of size O(m). **Size is not the obstacle; deciding whether the system is nonempty is.** That is 3-COL (T306 `colourable_iff_winding`).

**Single-state induction (greedy, choose min |w|, no recovery):**
- Completes on every colourable small test graph.
- Stops correctly on the non-3-colourable graphs (K4, Grötzsch, C13(1,5)).
- Hits a **dead end on all 3 planted colourable instances** (n = 30, at insertion 49, 58 and 62). Earlier windings must then be revised.

**Recovery (minimum-cost winding repair):** choosing which earlier windings to change already contains the decision "does any repair exist", which is 3-COL. No polynomial bound on recovery was found or proved.

**Operator side:** T307 §3 shows that YM closure and RustedDuck rank reduction certify or reduce a given state but do not construct the state set. Uniform polynomial total cost for the induction including recovery is therefore equivalent to P = NP.

## 3. Status

- **Proved:** exactness of the complete extension set, and its polynomial construction for fixed earlier windings.
- **Open:** polynomial recovery / induction with uniform total cost.
- **P = NP is not established.**
