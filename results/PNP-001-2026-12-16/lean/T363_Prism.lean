/-
Counter-witness register (owner 2026-12-05): the connected prism family.
Variables a_i, b_i, c_i (i ∈ ZMod r), clauses E(a_{i-1}, a_i, c_i) and E(b_{i-1}, b_i, c_i).
Proved here, for every r (pointwise over F₂, no enumeration):
  (1) all-zero a, b with c ≡ 1 is a witness;
  (2) characterisation: a solution ⇔ c_i = 1 + a_{i-1} + a_i, c_i = 1 + b_{i-1} + b_i,
      a_{i-1} a_i = 0, b_{i-1} b_i = 0  (parity residue + the codim-2 defects);
  (3) every independent set a of the cycle gives a solution with b = a (the h = 0 sheet);
  (4) every alternating a gives a solution with b = 1 + a, c ≡ 0 (the h = 1 sheet);
  (5) the parity step a_i + b_i = a_{i-1} + b_{i-1} (so h = a + b is constant around the cycle).
Not formalised (prose in COUNTERWITNESS-REGISTER): affine hull = whole residue (dim r+1), ν* = r/2,
the (3/2)^{r/3} affine-cover format bound (T363 §23.12(b)).
-/
import Mathlib.Data.ZMod.Basic

namespace Prism

def one3 (a b c : ZMod 2) : Prop := a + b + c = 1 ∧ a * b = 0 ∧ a * c = 0 ∧ b * c = 0

instance (a b c : ZMod 2) : Decidable (one3 a b c) := by unfold one3; infer_instance

lemma encode : ∀ x y z : ZMod 2, one3 x y z ↔ (x * y = 0 ∧ z = 1 + x + y) := by decide

variable {r : ℕ}

def Sol (a b c : ZMod r → ZMod 2) : Prop :=
  ∀ i, one3 (a (i - 1)) (a i) (c i) ∧ one3 (b (i - 1)) (b i) (c i)

/-- (1) -/
theorem witness : Sol (r := r) (fun _ => 0) (fun _ => 0) (fun _ => 1) :=
  fun _ => ⟨(by decide : one3 0 0 1), (by decide : one3 0 0 1)⟩

/-- (2) -/
theorem sol_iff (a b c : ZMod r → ZMod 2) :
    Sol a b c ↔ ∀ i, (a (i - 1) * a i = 0 ∧ c i = 1 + a (i - 1) + a i) ∧
      (b (i - 1) * b i = 0 ∧ c i = 1 + b (i - 1) + b i) := by
  unfold Sol; simp only [encode]

/-- (3) h = 0 sheet: independent sets of the cycle -/
theorem indep_sol (a : ZMod r → ZMod 2) (h : ∀ i, a (i - 1) * a i = 0) :
    Sol a a (fun i => 1 + a (i - 1) + a i) := by
  rw [sol_iff]; intro i; exact ⟨⟨h i, rfl⟩, ⟨h i, rfl⟩⟩

lemma alt_step : ∀ x y : ZMod 2, x + y = 1 → one3 x y 0 ∧ one3 (1 + x) (1 + y) 0 := by decide

/-- (4) h = 1 sheet: alternating a, b = 1 + a, c ≡ 0 -/
theorem alt_sol (a : ZMod r → ZMod 2) (h : ∀ i, a (i - 1) + a i = 1) :
    Sol a (fun i => 1 + a i) (fun _ => 0) := fun i => alt_step _ _ (h i)

lemma parity_step : ∀ x y u v z : ZMod 2, one3 x y z → one3 u v z → y + v = x + u := by decide

/-- (5) -/
theorem h_const (a b c : ZMod r → ZMod 2) (hs : Sol a b c) (i : ZMod r) :
    a i + b i = a (i - 1) + b (i - 1) :=
  parity_step _ _ _ _ _ (hs i).1 (hs i).2

/-- local step of the affine-cover bound (owner expander family §4): three distinct one-hot
triples are never affinely closed, since their sum 111 is not one-hot. Hence an affine set of
one-hot triples has at most two points. -/
def oh (x : ZMod 2 × ZMod 2 × ZMod 2) : Prop := one3 x.1 x.2.1 x.2.2

instance (x : ZMod 2 × ZMod 2 × ZMod 2) : Decidable (oh x) := by unfold oh; infer_instance

theorem onehot_affine_le2 : ∀ x y z : ZMod 2 × ZMod 2 × ZMod 2,
    oh x → oh y → oh z → oh (x + y + z) → x = y ∨ y = z ∨ x = z := by decide

end Prism

#print axioms Prism.witness
#print axioms Prism.sol_iff
#print axioms Prism.indep_sol
#print axioms Prism.alt_sol
#print axioms Prism.h_const
#print axioms Prism.onehot_affine_le2
