-- T200-kernel-direction-elimination-unification-2026-12-01.md, Z. 20–29: „(b) says that the values (w_i) do not exhaust F_3. This is a k-ary relation with 3^k − 3!·S(k,3) = 3·2^k − 3 admissible tuples; k = 1: 3/3, 2: 9/9, 3: 21/27, 4: 45/81, 5: 93/243“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Combinatorics.Enumerative.Stirling

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T200

/-- S(n+1,2) + 1 = 2^n. -/
theorem S2 : ∀ n, Nat.stirlingSecond (n + 1) 2 + 1 = 2 ^ n
  | 0 => rfl
  | n + 1 => by
    have ih := S2 n
    have e : Nat.stirlingSecond (n + 2) 2 = 2 * Nat.stirlingSecond (n + 1) 2 + Nat.stirlingSecond (n + 1) 1 := rfl
    rw [e, Nat.stirlingSecond_one_right, pow_succ]
    generalize 2 ^ n = p at *; omega
/-- 6·S(n+1,3) + 3·2^{n+1} = 3^{n+1} + 3. -/
theorem S3 : ∀ n, 6 * Nat.stirlingSecond (n + 1) 3 + 3 * 2 ^ (n + 1) = 3 ^ (n + 1) + 3
  | 0 => rfl
  | n + 1 => by
    have ih := S3 n
    have h2 := S2 n
    have e : Nat.stirlingSecond (n + 2) 3 = 3 * Nat.stirlingSecond (n + 1) 3 + Nat.stirlingSecond (n + 1) 2 := rfl
    rw [e]
    simp only [pow_succ] at *
    generalize 2 ^ n = p at *; generalize 3 ^ n = q at *
    omega
/-- 3^k − 3!·S(k,3) = 3·2^k − 3 für alle k ≥ 1 (in additiver Form). -/
theorem admissible_formula (k : ℕ) (hk : 1 ≤ k) :
    3 ^ k = Nat.factorial 3 * Nat.stirlingSecond k 3 + (3 * 2 ^ k - 3) := by
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
  have := S3 n
  have h : 3 ≤ 3 * 2 ^ (n + 1) := by have := Nat.one_le_two_pow (n := n + 1); omega
  simp [Nat.factorial]; omega

/-- zulässig: die Werte erschöpfen F_3 nicht. -/
def admissible {k : ℕ} (w : Fin k → Fin 3) : Prop := ∃ c : Fin 3, ∀ i, w i ≠ c
instance {k} (w : Fin k → Fin 3) : Decidable (admissible w) := by unfold admissible; infer_instance
theorem k1 : (Finset.univ.filter fun w : Fin 1 → Fin 3 => admissible w).card = 3 := by decide
theorem k2 : (Finset.univ.filter fun w : Fin 2 → Fin 3 => admissible w).card = 9 := by decide
theorem k3 : (Finset.univ.filter fun w : Fin 3 → Fin 3 => admissible w).card = 21 := by decide +kernel
theorem k4 : (Finset.univ.filter fun w : Fin 4 → Fin 3 => admissible w).card = 45 := by decide +kernel
theorem k5 : (Finset.univ.filter fun w : Fin 5 → Fin 3 => admissible w).card = 93 := by decide +kernel
theorem k_formula : ∀ k ∈ [1,2,3,4,5], 3 * 2 ^ k - 3 = [3,9,21,45,93].getD (k-1) 0 := by decide
/-- k = 3: „nicht alle verschieden“ = t₁=t₂ ∨ t₁=t₃ ∨ t₂=t₃. -/
theorem k3_meaning : ∀ w : Fin 3 → Fin 3, admissible w ↔ (w 0 = w 1 ∨ w 0 = w 2 ∨ w 1 = w 2) := by decide

end C_T200
#print axioms C_T200.S2
#print axioms C_T200.S3
#print axioms C_T200.admissible_formula
#print axioms C_T200.k1
#print axioms C_T200.k2
#print axioms C_T200.k3
#print axioms C_T200.k4
#print axioms C_T200.k5
#print axioms C_T200.k_formula
#print axioms C_T200.k3_meaning
