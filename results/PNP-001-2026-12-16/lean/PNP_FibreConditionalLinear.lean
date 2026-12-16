/-
Fibre form of an unpacked product (2026-12-16). After fixing the packed forms u (Prop 5.5), an unpacked
product with dependent linear parts in the complementary coordinates w is a conditionally linear generator
g(u)·(a·w + v(u)) (V28/FINAL Def 5.9a). Pointwise identities over 𝔽₂ (L = a·w, α, β = affine values in u).
-/
import Mathlib.Data.ZMod.Basic

namespace FibreCL
/-- equal linear parts: (α+L)(β+L) = (1+α+β)·(L + αβ). -/
theorem equal_parts : ∀ α β L : ZMod 2, (α + L) * (β + L) = (1 + α + β) * (L + α * β) := by decide
/-- one constant factor: α·(β+L) has guard α and right-hand side β. -/
theorem const_factor : ∀ α β L : ZMod 2, α * (β + L) = α * (L + β) := by decide
/-- owner form (2026-12-16): guard AND right-hand side affine: (w+α)(w+β) = (1+α+β)(w+α). -/
theorem equal_parts_affine : ∀ α β w : ZMod 2, (w + α) * (w + β) = (1 + α + β) * (w + α) := by decide
end FibreCL
