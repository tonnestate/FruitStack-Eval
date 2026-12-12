# T302: Global rounded winding separation

*Claude, 2026-12-04*

- **Owner directive:** "PNP-001 — Global Rounded Winding Separation".
- **Provenance:** the owner derived the representation δ = q + dp, the parity substitution, the rounding r_L and the three-layer separation. Claude did the Lean formalisation, the Rust implementation and the evaluation.
- **Unchanged:** V26 (B. Tonn, https://zenodo.org/records/24747741), T273–T301, and the B21 certificate `checks/t301/b21-refutation-level4.txt` (sha256 `ab065c28…24429`).
- **The owner's two clarifications on T301 are accepted:**
  - the small certificate does not show that it can be constructed efficiently in general;
  - the lack of bounded width for 3-COL is **not** a lower bound for our winding mechanism without a separate transfer theorem.

## Artefacts

**Lean:** `lean/T302_RoundedWinding.lean`
- sha256 `bb89af7a0ef02e2e0e1f9d3ade3d551d3a38412675cb03dc2e980d8b8efdb907`
- rc = 0, no `sorry`, standard axioms
- hash log: `audits/lean-hashbound-2026-12-03/T302_RoundedWinding.out`

**Rust:** `checks/t302/rsep.rs`, output `checks/t302/rsep-2026-12-04.out` (source sha256 in its first line).

## 1. Exact decision for a fixed winding (owner 1)

| Lean | Statement |
|---|---|
| `walk_q_eq_delta` | If δ = q + dp, every closed walk has Σq = Σδ. With q = 0 on tree edges, the fundamental cycle C_e gives q_e = Σ_{C_e} δ = 3w_e. |
| `parity_interval` | With p = h + 2t and a = q + h_v − h_u odd: q + p_v − p_u ∈ {±1} ⇔ (−1−a)/2 ≤ t_v − t_u ≤ (1−a)/2, with integral bounds. |
| `parity_fail` | If a is even, the edge is unsatisfiable. This is the parity certificate. |
| `neg_cycle` | Difference constraints around a closed walk force Σc ≥ 0, so a negative cycle refutes the fixed class. |
| `reconstruct` | An integer solution yields the proper colouring p mod 3. |

**What the code does.** `rsep.rs` decides a fixed w:
- builds the arcs t_v − t_u ≤ (1−a)/2;
- runs Bellman–Ford;
- if a negative cycle is found, re-sums the cycle and checks the sum is negative;
- otherwise sets p = h + 2t and checks that δ ∈ {±1} on every edge and that p mod 3 is proper.

**EXTERN-classical, not in Lean:** completeness of Bellman–Ford (no negative cycle ⇒ a feasible potential exists). It is used only by the decision procedure. Every certificate direction is proved.

## 2. Rounding (owner 2)

| Lean | Statement |
|---|---|
| `rounding` | \|3w\| ≤ L and w ≡ L (mod 2) ⇒ 3\|w\| ≤ L − r_L. |
| `r_subadd` | r_{a+b} ≤ r_a + r_b. |
| `r_le` | r_L ≤ L for L ≥ 2. |

**Observation.** For **integer** w with the right parity, the rounded inequality is **equivalent** to the unrounded one:
- L − 3|w| is even, non-negative and ≡ L (mod 3), so it is at least r_L.
- Rounding is therefore a cut **only** for rational w.

## 3. Polynomial separation over all cycles (owner 3)

**Implementation:**
1. Arc weights d_uv = 1 − q_uv and d_vu = 1 + q_uv, scaled exactly by the denominator D.
2. Bellman–Ford finds a negative closed walk.
3. Otherwise, a three-layer graph tracks length mod 3, with tests dist((v,0),(v,1)) < 4 and dist((v,0),(v,2)) < 2.
4. Any violating closed walk is split into simple closed sub-walks. By `r_subadd`, at least one of them is violated.
5. Back-and-forth pieces have length 2 and weight exactly 2 = r_2, so they are never violated. The extracted piece is therefore a genuine simple cycle of length ≥ 3, re-checked by direct summation.

**Cost:**
- O(|V|²|E|) additions on integers scaled by D;
- bit length O(log(D·|E|·max|W|)), i.e. polynomial.

**Cross-checks** against full enumeration of all simple cycles in both orientations (validation only):

| Instance | Separation vs. brute force | Fixed-w Bellman–Ford vs. separation | Feasible classes |
|---|---|---|---|
| Petersen | 40/40 | 64/64 | 20 |
| Prism C₅×K₂ | 40/40 | 4/4 | 2 |
| Grötzsch M₄ | 40/40 | 64/64 | **0** |

The 40 rational test vectors are deterministic. Half of them are not violated, so both outcomes are covered.

## 4. Application to B21, without branching

**Result: the rational rounded relaxation is feasible for every graph, B21 included.**

**Proof.** Take w = 0, so d ≡ 1. A closed walk of length L ≥ 2 then has weight L ≥ r_L (`r_le`). Measured on B21: `w=0 relaxation: FEASIBLE`.

**Consequences:**
- Global cycle separation **alone** cannot refute B21, or any other graph.
- Positivity (δ ∈ [−1, 1]) does not help either: δ = 0 satisfies every relaxed cycle constraint.
- Lattice forcing in the T300 sense (squares) is empty on B21, which has girth 5.
- The refutation must come **entirely** from integrality.

**Precise remaining integrality obstruction:**
- Variables: w ∈ π + 2Z^{22}, where π_e ≡ |C_e| (mod 2) and B21 has fundamental lengths 13×5, 8×6, 1×7.
- Equivalently, use variables (t, z) with the constraint t_v − t_u + 3z_e ∈ [lo_e, lo_e + 1] on non-tree edges.
- The constraint matrix is a network matrix plus a **coefficient 3** per non-tree edge.
  - With coefficient 1 it would stay totally unimodular, because appending unit columns preserves TU. The LP would then be integral.
  - The coefficient 3 is exactly the obstruction.
- Eliminating z_e gives back t_v − t_u ≢ lo_e + 2 (mod 3), which is the colouring constraint itself.

**Measured on B21:** the minimal parity representative (w = ±1 or 0) is refuted by a negative 7-cycle with sum −4.

## 5. The missing implication, made explicit

**Theorem (`colourable_iff_integer_system`, Lean).** G is 3-colourable ⇔ there exist an integer potential p and q ∈ 3Z on the edges with q_uv + p_v − p_u ∈ {±1}.

**Consequences:**
- Polynomial **integer** feasibility of this family is **equivalent** to a polynomial 3-COL decision.
- 3-COL is NP-complete (EXTERN, recalled: Garey–Johnson–Stockmeyer). So the implication "polynomial separation ⇒ polynomial integer feasibility" is equivalent to P = NP for this family.
- It cannot be proved as a lemma without solving the core problem itself.
- Polynomial separation yields, via the ellipsoid method, only a polynomial **rational** decision. That decision is trivial here, because w = 0 is always feasible.

**Next mathematical options** (direction only, nothing established):
- branch-free integrality certificates for the (t, z) system:
  - Chvátal–Gomory / {0,½}-cuts over cycle inequalities (T300 is the special case on squares);
  - lattice-width (flatness) certificates in the direction of the 22 winding coordinates;
- open questions:
  - whether B21 has a rank-1 CG or {0,½}-refutation;
  - whether such certificates stay polynomial in general.

Known cutting-plane lower bounds for colouring formulas are recalled, not re-read, and not relied on.

## Status

- **Proved (Lean):** 1, 2, the certificate directions of 3, and the equivalence in 5.
- **Measured:**
  - the separation is correct (matches brute force);
  - the relaxation is feasible on B21 and on every graph.
- **Not established:**
  - a branch-free refutation of B21;
  - polynomial integer feasibility.
- **P = NP is not established.**
