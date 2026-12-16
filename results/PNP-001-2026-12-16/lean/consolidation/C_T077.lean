-- T77-hac-heterogeneous-algebraic-composition-2026-11-28.md, Z. 35, 38: "Semiring-Homs N→B, N→F2, N→Z_m; keine Homs: B→N, F2→B; Zählen→Parität verfälscht '2 Wege' (count 2, parity 0, exists 1)" / "zyklisch: drei ≠-Constraints auf 3-Zyklus paarweise konsistent aber global unerfüllbar"
/-
B = Boolescher Semiring (Bool, ∨, ∧, false, true); Semiring-Hom = erhält 0, 1, +, ×.
(1) n ↦ [n>0] (ℕ→B), Nat.cast (ℕ→ZMod 2, ℕ→ZMod m) sind Homs; es gibt keinen Hom B→ℕ und keinen F2→B.
(2) Zwei Zeugenpfade: Anzahl 2, Parität 0, Existenz 1.
(3) Domäne {0,1}: x≠y, y≠z, z≠x; jedes Paar von Constraints erfüllbar, jeder Wert kommt vor, Verbund leer.
Der azyklische Teil (BFMY) ist Literatur [R] und NICHT formalisiert.
-/
import Mathlib.Data.ZMod.Basic

namespace C_T077

def IsHomBN (f : Bool → ℕ) : Prop :=
  f false = 0 ∧ f true = 1 ∧ (∀ a b, f (a || b) = f a + f b) ∧ ∀ a b, f (a && b) = f a * f b
def IsHomF2B (f : ZMod 2 → Bool) : Prop :=
  f 0 = false ∧ f 1 = true ∧ (∀ a b, f (a + b) = (f a || f b)) ∧ ∀ a b, f (a * b) = (f a && f b)
def IsHomNB (f : ℕ → Bool) : Prop :=
  f 0 = false ∧ f 1 = true ∧ (∀ a b, f (a + b) = (f a || f b)) ∧ ∀ a b, f (a * b) = (f a && f b)

theorem N_to_B : IsHomNB (fun n => decide (0 < n)) := by
  refine ⟨by decide, by decide, fun a b => ?_, fun a b => ?_⟩
  · by_cases ha : 0 < a <;> by_cases hb : 0 < b <;> simp [ha, hb] <;> omega
  · simp [Nat.pos_iff_ne_zero, mul_ne_zero_iff]
theorem N_to_Zm (m : ℕ) : ∃ f : ℕ →+* ZMod m, ∀ n, f n = (n : ZMod m) := ⟨Nat.castRingHom _, fun _ => rfl⟩
theorem no_hom_B_to_N : ¬ ∃ f, IsHomBN f := by
  rintro ⟨f, h0, h1, hadd, _⟩
  have := hadd true true
  simp [h1] at this
theorem no_hom_F2_to_B : ¬ ∃ f, IsHomF2B f := by
  rintro ⟨f, h0, h1, hadd, _⟩
  have := hadd 1 1
  rw [show (1 : ZMod 2) + 1 = 0 by decide, h0, h1] at this
  simp at this
theorem two_paths : let paths : ℕ := 2; (paths = 2) ∧ ((paths : ZMod 2) = 0) ∧ (decide (0 < paths) = true) := by decide

def neq (u v : Bool) : Bool := u != v
def allXYZ : List (Bool × Bool × Bool) :=
  [false, true].flatMap fun x => [false, true].flatMap fun y => [false, true].map fun z => (x, y, z)
theorem cycle_pairwise_consistent :
    (allXYZ.any fun s => neq s.1 s.2.1 && neq s.2.1 s.2.2) ∧
    (allXYZ.any fun s => neq s.2.1 s.2.2 && neq s.2.2 s.1) ∧
    (allXYZ.any fun s => neq s.1 s.2.1 && neq s.2.2 s.1) := by decide
theorem cycle_values_occur : ∀ b : Bool, (∃ c : Bool, neq b c) ∧ (∃ c : Bool, neq c b) := by decide
theorem cycle_global_unsat : (allXYZ.any fun s => neq s.1 s.2.1 && neq s.2.1 s.2.2 && neq s.2.2 s.1) = false := by decide

end C_T077

#print axioms C_T077.N_to_B
#print axioms C_T077.N_to_Zm
#print axioms C_T077.no_hom_B_to_N
#print axioms C_T077.no_hom_F2_to_B
#print axioms C_T077.two_paths
#print axioms C_T077.cycle_pairwise_consistent
#print axioms C_T077.cycle_values_occur
#print axioms C_T077.cycle_global_unsat
