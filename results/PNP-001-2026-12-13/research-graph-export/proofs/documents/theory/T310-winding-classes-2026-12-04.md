# T310: Winding invariance of rotations, winding classes and Kempe transitions

*Claude, 2026-12-04*

**Unchanged:** V26 and T273–T309.

## Artefacts

**Lean:** `lean/T310_WindingClasses.lean`
- sha256 `2e1933151bd40879b36ad22750753412ddc6dd95f758347c204be6ad998b74a4`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T310_WindingClasses.out`

**Rust:** `checks/t310/classes.rs` (sha256 prefix `dc53e1e294b64a01`), log `classes-2026-12-04.out` (14 runs, all rc = 0).
- No backtracking and no enumeration: the graph is coloured from scratch by edge insertion.
- Every step is checked against the Lean laws.

## 1. Rotations preserve windings (Lean)

**`rotation_edge`:** δ, δ' ∈ {±1}, s ∈ {0,1} and δ' ≡ δ + ∇s (mod 3) ⇒ δ' − δ = −2∇s.
- Only the two directions that stay valid are possible.

**`rotation_winding`:** along every closed walk, Σδ' = Σδ. That is, **C(δ' − δ) = −2C∇s = 0**, by telescoping.

## 2. Separation of the move types (Lean)

| Lean | Statement |
|---|---|
| `gradient_preserves` | Every gradient ∇φ preserves the windings. |
| `gradient_step` | Steps of δ' − δ lie in {−2, 0, 2}. |

**Winding classes:**
- The class of fixed windings is the set of feasible potentials of the T306 difference system (`colourable_iff_winding`). Within a class, everything is polynomial: Bellman–Ford, together with the T308 extension law.
- Rotations, and every winding-preserving move, are moves inside a class.

**Kempe moves:**
- Δw = −(2/3)Cδ_{E(S)} ∈ 2ℤ^μ (`kempe_dw_even`).
- Δw = 0 ⇔ every cycle meets E(S) with signed sum 0 (`kempe_preserves_iff`).

**Rust:** every class step is an exact gradient and changes each edge by 0 or ±2 (checked). Most Kempe moves at dead ends are winding-preserving: 8/14, 6/9, 12/18, 19/24 and 90/101.

## 3. Consequence for repair (Lean `dead_end_class` + T308 `extension_exact`)

- The T308 extension set is computed over **all** potentials of the class.
- If it is empty, no rotation, gradient or winding-preserving Kempe move can help.
- T309's rotations therefore add nothing at T308 dead ends. Only winding-changing moves can open a new class.

## 4. Transitions between classes — completeness open

**Mechanism** (polynomial, without enumerating windings):
- Insert edges one at a time.
- Apply a class step (T308) where possible.
- At a dead end, try each single Kempe move (3 pairs × all components); after a winding-changing move, take another class step.

**Results:**
- **Coloured:** C9, W6, GP(5,2), GP(7,2), GP(11,3) and planted:30:40:2.
- **Correctly stuck on non-3-colourable graphs:** K4, Grötzsch and C13(1,5).
- **Stuck on 3-colourable planted instances:** n = 30 (2×), 60 (2×) and 120. In each case no single winding-changing Kempe move opens a feasible class.

**Why the operator tools do not close this:**
- YM closure and RustedDuck reduction only certify or reduce a given class (T307).
- Algebraic compensation in 2ℤ^μ is P_G ∩ Λ_G (T306 E).
- Completeness with polynomial cumulative cost would decide 3-COL; selecting the class transition is the open problem (T309 `two_step_universal`).

## Status

- **Proved:** the rotation invariant and the separation of move types.
- **Open:** a complete polynomial class transition.
- **P = NP is not established.**
