/-
PNP-001 T306 — parity rounding of the winding inequalities (owner analysis 2026-12-04, "Exact Global
Winding-Lattice Decision"). Formalised by Claude, 2026-12-04. Implementation: checks/t306/sep.rs.
Results: (i) δ = 2x − 1 form; (ii) U(L) = L − ((−2L) mod 6) is the parity rounding; for integer windings of the
correct parity it is equivalent to |3w| ≤ L (no integral strengthening); (iii) subadditivity of the rounding
defect (needed for extracting a violated simple cycle from a closed walk); (iv) table L = 3…12.
The decision problem P_G ∩ Λ_G ≠ ∅ is equivalent to 3-COL (T306_Windings `colourable_iff_winding`); no
polynomial procedure for it is claimed.
-/
import Mathlib

namespace T306L

/-- Owner substitution δ = 2x − 1: x ∈ {0,1} ⇔ δ ∈ {−1, +1}. -/
theorem boolean_form (x : ℤ) : (x = 0 ∨ x = 1) ↔ (2 * x - 1 = -1 ∨ 2 * x - 1 = 1) := by omega

/-- Rounding defect r(L) = (−2L) mod 6 ∈ {0, 2, 4}; U(L) = L − r(L). -/
def r (L : ℤ) : ℤ := (-2 * L) % 6
def U (L : ℤ) : ℤ := L - r L

theorem U_congr (L : ℤ) : (U L - 3 * L) % 6 = 0 := by unfold U r; omega

/-- For integer w with w ≡ L (mod 2): |3w| ≤ L ⇔ |3w| ≤ U(L). The rounding is integrally redundant;
it cuts only fractional points. -/
theorem rounding_redundant (w L : ℤ) (hp : (w - L) % 2 = 0) : |3 * w| ≤ L ↔ |3 * w| ≤ U L := by
  unfold U r; rw [abs_le, abs_le]; omega

/-- Subadditivity of the defect: r(L₁ + L₂) ≤ r(L₁) + r(L₂), equivalently U(L₁) + U(L₂) ≤ U(L₁ + L₂).
A closed walk violating the rounded bound decomposes into simple cycles at least one of which violates. -/
theorem r_subadditive (a b : ℤ) : r (a + b) ≤ r a + r b := by unfold r; omega

theorem U_superadditive (a b : ℤ) : U a + U b ≤ U (a + b) := by
  have := r_subadditive a b; unfold U at *; linarith

/-- Walk-level violation test: with slacks s = 1 − δ (Σ s = L − 3W), 3W > U(L) ⇔ Σ s < r(L). -/
theorem violation_iff (W L : ℤ) : 3 * W > U L ↔ L - 3 * W < r L := by unfold U; omega

/-- Decomposition step: if every part satisfies Σ s_i ≥ r(L_i), so does the whole walk. -/
theorem no_violation_additive (s1 s2 L1 L2 : ℤ) (h1 : r L1 ≤ s1) (h2 : r L2 ≤ s2) :
    r (L1 + L2) ≤ s1 + s2 := by have := r_subadditive L1 L2; linarith

/-- δ = 0 (w = 0) satisfies every rounded inequality Σ s = L ≥ r(L) for L ≥ 2: the rounded rational system is
feasible at the origin, so rational separation alone cannot decide P_G ∩ Λ_G ≠ ∅ (Λ_G ∌ 0 when G has odd cycles). -/
theorem origin_feasible (L : ℤ) (h : 2 ≤ L) : r L ≤ L := by unfold r; omega

/-- Owner table: maximal |w| = U(L)/3 for L = 3 … 12. -/
theorem U_table : (List.range 10).map (fun i => U (i + 3) / 3) = [1, 0, 1, 2, 1, 2, 3, 2, 3, 4] := by
  decide

end T306L
