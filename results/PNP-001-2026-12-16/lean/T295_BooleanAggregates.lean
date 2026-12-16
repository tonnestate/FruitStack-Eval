import Mathlib

/-!
# PNP-001 · T295 — Boolean aggregate contraction and the PHP compensation certificate
(Claude, 2026-12-04, owner directive "Continuous Development: Boolean Hypergraph Contraction")

Provenance:
* The aggregate theorem and the PHP certificate are as stated by the owner.
* The Positive Exact-One encoding of PHP is the one in `checks/t294/plift.rs`, `php`:
  - pigeon i: EO(x_{i,·});
  - hole j: EO(x_{·,j}, s_j).
* Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged. T290–T294 preserved.

Kernel-checked:
* 295.1 `aggregate_idem`: if x_i² = x_i and x_i x_j = 0 (i ≠ j) on S, then X_S² = X_S (any commutative ring).
  - `complement_idem`: Z_S = 1 − X_S is idempotent.
  - `aggregate_conservative`: on 0/1 integer vectors with pairwise exclusion, there is exactly one
    z ∈ {0,1} with Σ_{i∈S} x_i + z = 1, namely z = 1 − X_S.
* 295.2 `php_identity`: the owner's certificate as a ring identity:
  h − p = Σ_j (1 − H_j)² + Σ_i f_i − Σ_{i,j} b_ij − 2 Σ_j Σ_{i<k} e_ikj.
  `php_unsat`: over ℤ, if f = b = e = 0 then p ≤ h.
* 295.3 `php_eo_identity`, `php_eo_unsat`: the certificate in the actual Positive Exact-One encoding.
  - The hole variable s_j is the complement of H_j.
  - h − p = Σ_j s_j² − Σ_j (s_j² − s_j) + Σ_i f_i − Σ_j g_j, with g_j = Σ_i x_ij + s_j − 1.
  - No pairwise structural zero e_ikj is needed.
  - Size: h squares plus O(p·h) linear terms.
No claim about P vs NP.
-/

namespace PNP001.T295

open Finset

/-! ## 295.1 Boolean aggregates -/
section Aggregate
variable {R : Type*} [CommRing R] {ι : Type*}

/-- `(Σ a)² = Σ a² + 2 Σ_{i<k} a_i a_k` over a linearly ordered index type -/
lemma sq_sum_split {κ : Type*} [Fintype κ] [LinearOrder κ] (a : κ → R) :
    (∑ i, a i) ^ 2 = ∑ i, a i ^ 2 + 2 * ∑ i, ∑ k, (if i < k then a i * a k else 0) := by
  have hpt : ∀ i k, a i * a k = (if i < k then a i * a k else 0) + (if i = k then a i * a k else 0) +
      (if k < i then a i * a k else 0) := by
    intro i k
    rcases lt_trichotomy i k with h | rfl | h
    · simp [h, h.ne, not_lt.mpr h.le]
    · simp
    · simp [h, h.ne', not_lt.mpr h.le]
  rw [sq, Finset.sum_mul_sum]
  rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun k _ => hpt i k))]
  simp only [Finset.sum_add_distrib]
  have hdiag : ∑ i, ∑ k, (if i = k then a i * a k else 0) = ∑ i, a i ^ 2 := by
    refine Finset.sum_congr rfl (fun i _ => ?_); rw [Finset.sum_ite_eq]; simp [sq]
  have hswap : ∑ i, ∑ k, (if k < i then a i * a k else 0) = ∑ i, ∑ k, (if i < k then a i * a k else 0) := by
    rw [Finset.sum_comm]; refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun k _ => ?_))
    split_ifs <;> ring
  rw [hdiag, hswap]; ring

theorem aggregate_idem (S : Finset ι) (x : ι → R) (hb : ∀ i ∈ S, x i * x i = x i)
    (he : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → x i * x j = 0) : (∑ i ∈ S, x i) * (∑ i ∈ S, x i) = ∑ i ∈ S, x i := by
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  rw [Finset.sum_eq_single i (fun j hj hji => he i hi j hj (Ne.symm hji)) (fun h => absurd hi h), hb i hi]

theorem complement_idem (X : R) (hX : X * X = X) : (1 - X) * (1 - X) = 1 - X := by
  linear_combination hX

/-- conservative extension with unique reconstruction of the auxiliary variable -/
theorem aggregate_conservative (S : Finset ι) (x : ι → ℤ) (hb : ∀ i ∈ S, x i = 0 ∨ x i = 1)
    (he : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → x i * x j = 0) :
    ∃! z : ℤ, (z = 0 ∨ z = 1) ∧ ∑ i ∈ S, x i + z = 1 := by
  have hb' : ∀ i ∈ S, x i * x i = x i := fun i hi => by rcases hb i hi with h | h <;> simp [h]
  have hX := aggregate_idem S x hb' he
  have h01 : ∑ i ∈ S, x i = 0 ∨ ∑ i ∈ S, x i = 1 := by
    have : (∑ i ∈ S, x i) * (∑ i ∈ S, x i - 1) = 0 := by linear_combination hX
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  refine ⟨1 - ∑ i ∈ S, x i, ⟨?_, by ring⟩, fun z hz => by linarith [hz.2]⟩
  rcases h01 with h | h <;> simp [h]
end Aggregate

/-! ## 295.2 The PHP compensation certificate (owner's form) -/
section PHP
variable {R : Type*} [CommRing R] {p h : ℕ} (x : Fin p → Fin h → R)

def H (j : Fin h) : R := ∑ i, x i j
def f (i : Fin p) : R := ∑ j, x i j - 1
def b (i : Fin p) (j : Fin h) : R := x i j ^ 2 - x i j
def e (i k : Fin p) (j : Fin h) : R := x i j * x k j

theorem php_identity :
    (h : R) - p = ∑ j, (1 - H x j) ^ 2 + ∑ i, f x i - ∑ i, ∑ j, b x i j -
      2 * ∑ j, ∑ i, ∑ k, (if i < k then e x i k j else 0) := by
  have hsq : ∀ j, (1 - H x j) ^ 2 = 1 - H x j + ∑ i, b x i j + 2 * ∑ i, ∑ k, (if i < k then e x i k j else 0) := by
    intro j
    have := sq_sum_split (fun i => x i j)
    simp only [H, b, e, Finset.sum_sub_distrib] at this ⊢
    linear_combination this
  simp_rw [hsq, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  simp only [H, f, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    mul_one]
  rw [Finset.sum_comm (f := fun j i => b x i j), Finset.sum_comm (f := fun j i => x i j)]
  ring

/-- p pigeons cannot exactly fill h < p holes with pairwise exclusion (over ℤ) -/
theorem php_unsat (x : Fin p → Fin h → ℤ) (hf : ∀ i, f x i = 0) (hb : ∀ i j, b x i j = 0)
    (he : ∀ i k j, i < k → e x i k j = 0) : p ≤ h := by
  have hid := php_identity x
  have h1 : ∑ i, f x i = 0 := Finset.sum_eq_zero (fun i _ => hf i)
  have h2 : ∑ i, ∑ j, b x i j = 0 := Finset.sum_eq_zero (fun i _ => Finset.sum_eq_zero (fun j _ => hb i j))
  have h3 : ∑ j, ∑ i, ∑ k, (if i < k then e x i k j else 0) = 0 :=
    Finset.sum_eq_zero (fun j _ => Finset.sum_eq_zero (fun i _ => Finset.sum_eq_zero (fun k _ => by
      split_ifs with hik
      · exact he i k j hik
      · rfl)))
  have h4 : 0 ≤ ∑ j, (1 - H x j) ^ 2 := Finset.sum_nonneg (fun j _ => sq_nonneg _)
  rw [h1, h2, h3] at hid
  have : ((h : ℤ) - p) ≥ 0 := by linarith
  omega
end PHP

/-! ## 295.3 The certificate in the Positive Exact-One encoding (hole variable = complement) -/
section PHPEO
variable {R : Type*} [CommRing R] {p h : ℕ} (x : Fin p → Fin h → R) (s : Fin h → R)

def g (j : Fin h) : R := ∑ i, x i j + s j - 1

theorem php_eo_identity :
    (h : R) - p = ∑ j, s j ^ 2 - ∑ j, (s j ^ 2 - s j) + ∑ i, f x i - ∑ j, g x s j := by
  simp only [f, g, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, mul_one]
  rw [Finset.sum_comm (f := fun i j => x i j)]
  ring

/-- the Positive Exact-One encoding of PHP with p > h holes has no 0/1 solution -/
theorem php_eo_unsat (x : Fin p → Fin h → ℤ) (s : Fin h → ℤ) (hs : ∀ j, s j = 0 ∨ s j = 1)
    (hf : ∀ i, f x i = 0) (hg : ∀ j, g x s j = 0) : p ≤ h := by
  have hid := php_eo_identity x s
  have h1 : ∑ i, f x i = 0 := Finset.sum_eq_zero (fun i _ => hf i)
  have h2 : ∑ j, g x s j = 0 := Finset.sum_eq_zero (fun j _ => hg j)
  have h3 : ∑ j, (s j ^ 2 - s j) = 0 := Finset.sum_eq_zero (fun j _ => by rcases hs j with h | h <;> simp [h])
  have h4 : 0 ≤ ∑ j, s j ^ 2 := Finset.sum_nonneg (fun j _ => sq_nonneg _)
  rw [h1, h2, h3] at hid
  have : ((h : ℤ) - p) ≥ 0 := by linarith
  omega
end PHPEO

end PNP001.T295

#print axioms PNP001.T295.aggregate_idem
#print axioms PNP001.T295.complement_idem
#print axioms PNP001.T295.aggregate_conservative
#print axioms PNP001.T295.php_identity
#print axioms PNP001.T295.php_unsat
#print axioms PNP001.T295.php_eo_identity
#print axioms PNP001.T295.php_eo_unsat
