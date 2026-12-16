-- T232-backward-elimination-residual-lattice-closure-link-2026-12-01.md, Z. 11: „δ_h(c) = 1 − (c − h)² is the exact selector on F₃; Σ_c δ_{ab}(c)F(c) = F(ab)“
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option linter.all false
namespace C_T232

def δ (h c : ZMod 3) : ZMod 3 := 1 - (c - h) ^ 2
theorem selector : ∀ h c : ZMod 3, δ h c = if c = h then 1 else 0 := by decide
theorem select_sum : ∀ (F : ZMod 3 → ZMod 3) (h : ZMod 3), ∑ c, δ h c * F c = F h := by decide

end C_T232
#print axioms C_T232.selector
#print axioms C_T232.select_sum
