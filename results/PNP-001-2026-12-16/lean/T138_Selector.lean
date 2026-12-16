/-
Counter-witness register, selector family (owner 2026-12-05).
Clause E(x,y,z) of H is replaced by E(x,y,u), E(z,t,v), E(u,v,0); selector complement E(s,t,0).
Local gadget, proved pointwise over F₂ (exact Boolean exactly-one encoding):
  (a) soundness:  s = 0 ⇒ x = y = z = 0;   s = 1 ⇒ E(x,y,z)
  (b) completeness: s = 0, x=y=z=0 has the extension u = 1, v = 0, t = 1;
                    s = 1, E(x,y,z) has the extension t = 0, u = z, v = 1 + z  (the PC substitution).
The PC-degree transfer to the s = 1 branch, the count #Sol(F_H) = 1 + #Sol(H) and the hull gap are prose
(COUNTERWITNESS-REGISTER §F); the Ω(N) bound for H_N is T138 + EXTERN (Alekhnovich–Razborov 2003).
-/
import Mathlib.Data.ZMod.Basic

namespace Sel

def one3 (a b c : ZMod 2) : Prop := a + b + c = 1 ∧ a * b = 0 ∧ a * c = 0 ∧ b * c = 0
instance (a b c : ZMod 2) : Decidable (one3 a b c) := by unfold one3; infer_instance

def gadget (x y z s t u v : ZMod 2) : Prop :=
  one3 x y u ∧ one3 z t v ∧ one3 u v 0 ∧ one3 s t 0
instance (x y z s t u v : ZMod 2) : Decidable (gadget x y z s t u v) := by unfold gadget; infer_instance

theorem sound : ∀ x y z s t u v : ZMod 2, gadget x y z s t u v →
    (s = 0 → x = 0 ∧ y = 0 ∧ z = 0) ∧ (s = 1 → one3 x y z) := by decide

theorem complete0 : gadget 0 0 0 0 1 1 0 := by decide

theorem complete1 : ∀ x y z : ZMod 2, one3 x y z → gadget x y z 1 0 z (1 + z) := by decide

end Sel

#print axioms Sel.sound
#print axioms Sel.complete0
#print axioms Sel.complete1
