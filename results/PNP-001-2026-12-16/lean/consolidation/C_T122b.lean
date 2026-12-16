-- theory/T122-transcript-lemma-syndrome-compression-2026-11-29.md Z.17: "Syndrome lemma (owner; CORRECT). If wt(d) <= r, then d = 0 iff s_0 = ... = s_{r-1} = 0, by Vandermonde invertibility."
-- Formalisiert allgemein (Beweis des Berichts: Vandermonde-Invertierbarkeit): Positionen ι mit paarweise verschiedenen
-- Lokatoren α_i in einem Körper K (im Bericht GF(2^k)), Syndrome s_j = Σ_i d_i α_i^j. Offene Annahmen: keine.
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

namespace C_T122b

open Finset

variable {K ι : Type*} [Field K] [DecidableEq K] [Fintype ι] [DecidableEq ι]

def syn (α : ι → K) (d : ι → K) (j : ℕ) : K := ∑ i, d i * α i ^ j

theorem syndrome_lemma (α : ι → K) (hα : Function.Injective α) (d : ι → K) (r : ℕ)
    (hw : (univ.filter fun i => d i ≠ 0).card ≤ r) :
    d = 0 ↔ ∀ j < r, syn α d j = 0 := by
  constructor
  · rintro rfl j _; simp [syn]
  · intro hs
    set S := univ.filter fun i => d i ≠ 0 with hS
    let f : Fin S.card ≃ S := S.equivFin.symm
    let v : Fin S.card → K := fun a => α (f a)
    have hv : Function.Injective v := fun a b h => f.injective (Subtype.ext (hα h))
    let x : Fin S.card → K := fun a => d (f a)
    have hsum : ∀ j < r, ∑ a : Fin S.card, x a * v a ^ j = 0 := by
      intro j hj
      have h0 := hs j hj
      unfold syn at h0
      have hsub : ∑ i ∈ S, d i * α i ^ j = ∑ i, d i * α i ^ j :=
        Finset.sum_subset (Finset.subset_univ _) (fun i _ hi => by
          simp only [hS, mem_filter, mem_univ, true_and, not_not] at hi; simp [hi])
      rw [← hsub, ← Finset.sum_coe_sort] at h0
      rw [← h0]
      exact Fintype.sum_equiv f _ _ (fun _ => rfl)
    have hx : x = 0 := Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero hv
      (fun i => hsum i (lt_of_lt_of_le i.2 hw))
    funext i
    by_contra hi
    simp only [Pi.zero_apply] at hi
    have hiS : i ∈ S := by simp [hS, hi]
    have := congrFun hx (f.symm ⟨i, hiS⟩)
    simp [x] at this
    exact hi this

end C_T122b

#print axioms C_T122b.syndrome_lemma
