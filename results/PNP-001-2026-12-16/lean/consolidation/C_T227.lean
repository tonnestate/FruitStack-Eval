-- T227-joint-self-completion-reduced-product-affine-hulls-2026-12-01.md, Z. 21: „Mechanism: on {0,1}^4 the weight is ≤ 4, so Σx ≡ 1 mod q forces Σx = 1 for every modulus q > 4. F₂ + F₃ acts as modulus 6 by CRT.“
import Mathlib.Data.Fintype.Pi

set_option linter.all false
namespace C_T227

def wt (x : Fin 4 → Bool) : ℕ := (x 0).toNat + (x 1).toNat + (x 2).toNat + (x 3).toNat
theorem wt_le : ∀ x, wt x ≤ 4 := by decide
theorem mod_q (x : Fin 4 → Bool) (q : ℕ) (hq : 4 < q) (h : wt x % q = 1 % q) : wt x = 1 := by
  have h1 := wt_le x
  rw [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h
  exact h
/-- F₂ + F₃ zusammen = Modul 6 (CRT), und auf Gewichten ≤ 4 ist das Gleichheit mit 1. -/
theorem crt : ∀ s : Fin 5, ((s : ℕ) % 2 = 1 ∧ (s : ℕ) % 3 = 1) ↔ (s : ℕ) % 6 = 1 := by decide
theorem crt_exact : ∀ s : Fin 5, (s : ℕ) % 6 = 1 ↔ (s : ℕ) = 1 := by decide
/-- Einzeln reichen F₂ oder F₃ nicht (Gewicht 3 bzw. 4 passieren). -/
theorem single_fields_leak : (3 % 2 = 1 % 2) ∧ (4 % 3 = 1 % 3) := by decide

end C_T227
#print axioms C_T227.wt_le
#print axioms C_T227.mod_q
#print axioms C_T227.crt
#print axioms C_T227.crt_exact
