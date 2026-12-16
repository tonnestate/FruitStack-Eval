-- T264-recursive-rgb-space-composition-2026-12-02.md, Z. 16–33: „Theorem 264.1: For n ≥ 1, the number of S₃-orbits of 3-colourings of n labelled vertices is K(n) = (3ⁿ + 3)/6 = S(n,1) + S(n,2) + S(n,3) (Burnside: identity 3ⁿ, 3 transpositions 1 each, 3-cycles 0); S(n,2) = 2ⁿ⁻¹ − 1; S(n,3) = (3ⁿ − 3·2ⁿ + 3)/6“
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Action.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Perm
import Mathlib.Combinatorics.Enumerative.Stirling

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false
namespace C_T264

open MulAction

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

/-- S(n,2) = 2^{n−1} − 1 und S(n,3) = (3ⁿ − 3·2ⁿ + 3)/6 (n ≥ 1), in additiver Form. -/
theorem stirling_closed (n : ℕ) :
    Nat.stirlingSecond (n + 1) 1 = 1 ∧ Nat.stirlingSecond (n + 1) 2 + 1 = 2 ^ n ∧
    6 * Nat.stirlingSecond (n + 1) 3 + 3 * 2 ^ (n + 1) = 3 ^ (n + 1) + 3 :=
  ⟨Nat.stirlingSecond_one_right n, S2 n, S3 n⟩

/-- Fixpunktanzahl von g auf Fin 3. -/
def k (g : Equiv.Perm (Fin 3)) : ℕ := (Finset.univ.filter fun a => g a = a).card
theorem k_multiset : (Finset.univ : Finset (Equiv.Perm (Fin 3))).val.map k = {3, 1, 1, 1, 0, 0} := by decide

open Classical in
theorem card_fixedBy (n : ℕ) (g : Equiv.Perm (Fin 3)) :
    Fintype.card (fixedBy (Fin n → Fin 3) g) = k g ^ n := by
  have e : fixedBy (Fin n → Fin 3) g ≃ (Fin n → {a : Fin 3 // g a = a}) :=
    { toFun := fun c i => ⟨c.1 i, congrFun c.2 i⟩
      invFun := fun f => ⟨fun i => (f i).1, funext fun i => (f i).2⟩
      left_inv := fun c => rfl
      right_inv := fun f => rfl }
  rw [Fintype.card_congr e, Fintype.card_fun, Fintype.card_fin, k, Fintype.card_subtype]

open Classical in
/-- Burnside: |Orbits| · 6 = 3ⁿ + 3 (n ≥ 1). -/
theorem burnside (n : ℕ) (hn : 1 ≤ n) :
    Fintype.card (Quotient (orbitRel (Equiv.Perm (Fin 3)) (Fin n → Fin 3))) * 6 = 3 ^ n + 3 := by
  have h := sum_card_fixedBy_eq_card_orbits_mul_card_group (Equiv.Perm (Fin 3)) (Fin n → Fin 3)
  have h6 : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by rw [Fintype.card_perm]; rfl
  rw [h6] at h
  rw [← h]
  simp only [card_fixedBy]
  rw [Finset.sum_eq_multiset_sum, show (fun g => k g ^ n) = (fun x => x ^ n) ∘ k from rfl, ← Multiset.map_map, k_multiset]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp

open Classical in
/-- K(n) = (3ⁿ + 3)/6 = S(n,1) + S(n,2) + S(n,3). -/
theorem orbit_count (n : ℕ) (hn : 1 ≤ n) :
    Fintype.card (Quotient (orbitRel (Equiv.Perm (Fin 3)) (Fin n → Fin 3))) = (3 ^ n + 3) / 6 ∧
    (3 ^ n + 3) / 6 = Nat.stirlingSecond n 1 + Nat.stirlingSecond n 2 + Nat.stirlingSecond n 3 := by
  have hb := burnside n hn
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  obtain ⟨h1, h2, h3⟩ := stirling_closed m
  refine ⟨by omega, ?_⟩
  rw [h1]; rw [pow_succ 2 m] at h3
  generalize 2 ^ m = p at *; generalize 3 ^ (m + 1) = q at *
  omega

end C_T264
#print axioms C_T264.stirling_closed
#print axioms C_T264.k_multiset
#print axioms C_T264.card_fixedBy
#print axioms C_T264.burnside
#print axioms C_T264.orbit_count
