import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

theorem conditional_defect (t a b z : ZMod 2) :
    z = t*((1+a)*z) + z*(t*a) + (1+t)*((1+b)*z) + z*((1+t)*b) := by
  ring_nf
  have h : (2 : ZMod 2) = 0 := by decide
  rw [h]
  simp

theorem global_closure {α : Type*} (L S U : Set α)
    (hLS : L ⊆ S) (hSU : S ⊆ U) (hLU : L = U) : S = L := by
  apply Set.Subset.antisymm
  · intro x hx
    rw [hLU]
    exact hSU hx
  · exact hLS
