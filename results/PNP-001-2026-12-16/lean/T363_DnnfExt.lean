/-
Counter-witness register §G (owner 2026-12-05), local parts only.
(1) prefix cases for E(z_u, z_v, s): s free ⇒ z_u z_v = 0; s = 0 ⇒ z_u + z_v = 1; s = 1 ⇒ z_u = z_v = 0
    (all 2-CNF; with unit fixings of z this gives 2-SAT for every partial assignment).
(2) Exact-One gadget for one parity constraint x + y + z = 1:
    E(a,b,u), E(c,d,v), E(u,v,0), E(a,d,x̄), E(b,d,ȳ), E(c,d,z̄), E(x,x̄,0), E(y,ȳ,0), E(z,z̄,0).
    sound: projects onto {100, 010, 001, 111}; complete: each of these extends;
    parsimonious: all auxiliary variables are functions of (x, y, z).
Note: the owner text omits the links E(x,x̄,0); they are needed in positive Exact-One.
-/
import Mathlib.Data.ZMod.Basic

set_option synthInstance.maxSize 4096
set_option synthInstance.maxHeartbeats 400000
set_option maxRecDepth 100000

namespace DX

def one3 (a b c : ZMod 2) : Prop := a + b + c = 1 ∧ a * b = 0 ∧ a * c = 0 ∧ b * c = 0
instance (a b c : ZMod 2) : Decidable (one3 a b c) := by unfold one3; infer_instance

theorem prefix_free : ∀ zu zv : ZMod 2, (∃ s, one3 zu zv s) ↔ zu * zv = 0 := by decide
theorem prefix_s0 : ∀ zu zv : ZMod 2, one3 zu zv 0 ↔ zu + zv = 1 := by decide
theorem prefix_s1 : ∀ zu zv : ZMod 2, one3 zu zv 1 ↔ (zu = 0 ∧ zv = 0) := by decide

def par (x y z : ZMod 2) : Prop := one3 x y z ∨ (x = 1 ∧ y = 1 ∧ z = 1)
instance (x y z : ZMod 2) : Decidable (par x y z) := by unfold par; infer_instance

def gad (x y z a b c d u v xb yb zb : ZMod 2) : Prop :=
  one3 a b u ∧ one3 c d v ∧ one3 u v 0 ∧ one3 a d xb ∧ one3 b d yb ∧ one3 c d zb ∧
  one3 x xb 0 ∧ one3 y yb 0 ∧ one3 z zb 0
instance (x y z a b c d u v xb yb zb : ZMod 2) : Decidable (gad x y z a b c d u v xb yb zb) := by
  unfold gad; infer_instance

/-- sound + parsimonious: every gadget solution is a parity state and its auxiliaries are determined -/
theorem sound_det : ∀ x y z a b c d u v xb yb zb : ZMod 2, gad x y z a b c d u v xb yb zb →
    par x y z ∧ d = x * y * z ∧ a = x * (1 + y) * (1 + z) ∧ b = (1 + x) * y * (1 + z) ∧
    c = (1 + x) * (1 + y) * z ∧ u = 1 + a + b ∧ v = 1 + c + d ∧ xb = 1 + x ∧ yb = 1 + y ∧ zb = 1 + z := by
  decide

/-- complete -/
theorem complete : ∀ x y z : ZMod 2, par x y z →
    gad x y z (x * (1 + y) * (1 + z)) ((1 + x) * y * (1 + z)) ((1 + x) * (1 + y) * z) (x * y * z)
      (1 + x * (1 + y) * (1 + z) + (1 + x) * y * (1 + z))
      (1 + (1 + x) * (1 + y) * z + x * y * z) (1 + x) (1 + y) (1 + z) := by decide

end DX

#print axioms DX.prefix_free
#print axioms DX.sound_det
#print axioms DX.complete
