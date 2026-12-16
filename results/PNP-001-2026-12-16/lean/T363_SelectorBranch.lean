/-
Selector family F_H (COUNTERWITNESS-REGISTER §F), branch s = 0.
Per gadget: the branch s = 0 is a single point, fixed by unit propagation (V26 Thm 5.1):
  E(s,t,0) ⇒ t = 1;  E(z,t,v) ⇒ z = v = 0;  E(u,v,0) ⇒ u = 1;  E(x,y,u) ⇒ x = y = 0.
Hence the s = 0 branch closes to the trivial witness without touching H.
-/
import Mathlib.Data.ZMod.Basic

namespace SelB

def one3 (a b c : ZMod 2) : Prop := a + b + c = 1 ∧ a * b = 0 ∧ a * c = 0 ∧ b * c = 0
instance (a b c : ZMod 2) : Decidable (one3 a b c) := by unfold one3; infer_instance

def gadget (x y z s t u v : ZMod 2) : Prop :=
  one3 x y u ∧ one3 z t v ∧ one3 u v 0 ∧ one3 s t 0
instance (x y z s t u v : ZMod 2) : Decidable (gadget x y z s t u v) := by unfold gadget; infer_instance

/-- On the branch s = 0 every gadget has exactly one solution. -/
theorem branch0_point : ∀ x y z t u v : ZMod 2, gadget x y z 0 t u v ↔
    (x = 0 ∧ y = 0 ∧ z = 0 ∧ t = 1 ∧ u = 1 ∧ v = 0) := by decide

/-- Each propagation step is forced by a single clause (unit propagation). -/
theorem step_t : ∀ t : ZMod 2, one3 0 t 0 → t = 1 := by decide
theorem step_zv : ∀ z v : ZMod 2, one3 z 1 v → z = 0 ∧ v = 0 := by decide
theorem step_u : ∀ u : ZMod 2, one3 u 0 0 → u = 1 := by decide
theorem step_xy : ∀ x y : ZMod 2, one3 x y 1 → x = 0 ∧ y = 0 := by decide

end SelB

#print axioms SelB.branch0_point
#print axioms SelB.step_xy
