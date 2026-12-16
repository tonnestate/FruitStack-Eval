-- T9-singular-locus-extremal-2026-11-17.md, Z. 9-12 (§0): "Fourier matrices are a cautionary case: F_4, F_5 have perm = 0 but ∇perm ≠ 0"
/-
BEFUND (ohne offene Annahme): Für jede primitive 5. Einheitswurzel ζ in einem Integritätsbereich R (z. B. ζ = exp(2πi/5) ∈ ℂ)
gilt für die Fourier-Matrix F_5 = (ζ^{jk})_{j,k<5}: Matrix.permanent F_5 = −5 ≠ 0. Die Berichtsaussage „F_5 has perm = 0“ ist falsch.
Beweis: perm = Σ_σ ζ^{Σ_i σ(i)·i}; Exponent mod 5 verteilt sich über die 120 Permutationen als (20,25,25,25,25) (decide);
mit 1+ζ+ζ²+ζ³+ζ⁴ = 0 folgt 20 + 25(ζ+ζ²+ζ³+ζ⁴) = −5.
-/
import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.RootsOfUnity.Complex

namespace C_T009p
open Matrix Equiv Finset

/-- Exponent Σ_i σ(i)·i -/
def ex (σ : Perm (Fin 5)) : ℕ := ∑ i : Fin 5, (σ i).val * i.val

theorem fibre_counts :
    (univ.filter fun σ : Perm (Fin 5) => ex σ % 5 = 0).card = 20 ∧
    (univ.filter fun σ : Perm (Fin 5) => ex σ % 5 = 1).card = 25 ∧
    (univ.filter fun σ : Perm (Fin 5) => ex σ % 5 = 2).card = 25 ∧
    (univ.filter fun σ : Perm (Fin 5) => ex σ % 5 = 3).card = 25 ∧
    (univ.filter fun σ : Perm (Fin 5) => ex σ % 5 = 4).card = 25 := by
  decide +kernel

theorem permanent_F5 {R : Type*} [CommRing R] [IsDomain R] {ζ : R} (hζ : IsPrimitiveRoot ζ 5) :
    (Matrix.of fun j k : Fin 5 => ζ ^ (j.val * k.val)).permanent = -5 := by
  have hpow : ∀ n : ℕ, ζ ^ n = ζ ^ (n % 5) := fun n => by
    conv_lhs => rw [← Nat.div_add_mod n 5, pow_add, pow_mul, hζ.pow_eq_one, one_pow, one_mul]
  have h1 : ∀ σ : Perm (Fin 5), ∏ i, (Matrix.of fun j k : Fin 5 => ζ ^ (j.val * k.val)) (σ i) i = ζ ^ (ex σ % 5) := by
    intro σ; simp only [of_apply]; rw [prod_pow_eq_pow_sum]; exact hpow _
  have hmap : ∀ σ ∈ (univ : Finset (Perm (Fin 5))), ex σ % 5 ∈ range 5 :=
    fun σ _ => mem_range.2 (Nat.mod_lt _ (by norm_num))
  rw [permanent]; simp_rw [h1]
  rw [← sum_fiberwise_of_maps_to' hmap (fun r => ζ ^ r)]
  simp only [sum_const, nsmul_eq_mul, sum_range_succ, sum_range_zero, zero_add]
  obtain ⟨c0, c1, c2, c3, c4⟩ := fibre_counts
  rw [c0, c1, c2, c3, c4]
  have hg : ∑ i ∈ range 5, ζ ^ i = 0 := hζ.geom_sum_eq_zero (by norm_num)
  simp only [sum_range_succ, sum_range_zero, zero_add] at hg
  push_cast
  linear_combination 25 * hg

/-- konkret ζ = exp(2πi/5) ∈ ℂ -/
theorem permanent_F5_complex :
    (Matrix.of fun j k : Fin 5 => Complex.exp (2 * Real.pi * Complex.I / 5) ^ (j.val * k.val)).permanent = -5 := by
  have h := Complex.isPrimitiveRoot_exp 5 (by norm_num)
  push_cast at h
  exact permanent_F5 h

end C_T009p

#print axioms C_T009p.fibre_counts
#print axioms C_T009p.permanent_F5
#print axioms C_T009p.permanent_F5_complex
