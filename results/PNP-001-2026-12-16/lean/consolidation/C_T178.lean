-- theory/T178-temporal-activation-rank-normalisation-2026-11-30.md Z.11, 17-20: "V = (1 − B(j,t−1)(1−B(j,t)))·[1 − A + A·R_EO·∏_{p∈P} B(p,t−1)]", A = B(t) − B(t−1); "V is exact over F_3. On a monotonicity violation (B(t−1) = 1, B(t) = 0), A = −1 = 2, but the first factor is 0, so V = 0. Otherwise V = 1 exactly when the activation condition holds. V always takes values in {0,1}. ... all 16 cases".
-- Formalisiert: alle 16 Booleschen Fälle (B(t−1), B(t), R_EO, P = ∏ B(p,t−1)); Aktivierungsbedingung: A = 1 ⇒ R_EO·P = 1.
import Mathlib.Data.ZMod.Basic

namespace C_T178

def b3 (x : Bool) : ZMod 3 := if x then 1 else 0

def V (b0 b1 r p : Bool) : ZMod 3 :=
  (1 - b3 b0 * (1 - b3 b1)) * (1 - (b3 b1 - b3 b0) + (b3 b1 - b3 b0) * b3 r * b3 p)

theorem v_exact : ∀ b0 b1 r p : Bool,
    (V b0 b1 r p = 0 ∨ V b0 b1 r p = 1) ∧
    ((b0 = true ∧ b1 = false) → V b0 b1 r p = 0) ∧
    (¬ (b0 = true ∧ b1 = false) → (V b0 b1 r p = 1 ↔ ((b0 = false ∧ b1 = true) → (r = true ∧ p = true)))) := by
  decide

end C_T178

#print axioms C_T178.v_exact
