/-
T363 §23 (Claude, 2026-12-05): Zhuk / Barto–Hadek–Zhuk cross-reference.
(Z)  1-in-3 on Booleans = "sum ≡ 1" mod 3, mod 4 and over ℤ; mod 2 only gives odd parity.
(C)  Carry identity: for odd popcount p of a clause, (p-1)/2 ≡ e₂ (mod 2)  (e₂ = ab+bc+ca).
(L)  Left-kernel combination: if Σ_j y_j A_{ji} = 2 d_i, then 2·Σ_j y_j t_j = 2·Σ_i d_i x_i − Σ_j y_j,
     where p_j = Σ_i A_{ji} x_i = 2 t_j + 1.  Hence Σ_j y_j e₂(clause j) is AFFINE on S:
     the ℤ₄-linear relaxation (BHZ Prop 4.6, p = 2) only adds rank-0 equations (⊆ Cl, §16.1).
(P)  Absorption is trivial for projections: B absorbs A w.r.t. a projection ⇒ A ⊆ B.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

namespace T363A

open Finset

/-- (Z) exact-one ⇔ sum ≡ 1 mod 3 ⇔ mod 4; mod 2 admits 111. -/
theorem one3_mod : ∀ a b c : Fin 2,
    ((a.val + b.val + c.val = 1) ↔ (a.val + b.val + c.val) % 3 = 1) ∧
    ((a.val + b.val + c.val = 1) ↔ (a.val + b.val + c.val) % 4 = 1) := by decide

theorem mod2_weak : ((1 : Fin 2).val + (1 : Fin 2).val + (1 : Fin 2).val) % 2 = 1 := by decide

/-- (C) carry identity. -/
theorem carry : ∀ a b c : Fin 2, (a.val + b.val + c.val) % 2 = 1 →
    ((a.val + b.val + c.val) / 2) % 2 = (a.val * b.val + b.val * c.val + c.val * a.val) % 2 := by decide

/-- (L) the left-kernel combination of carries is affine in x. -/
theorem lk_affine {ι κ : Type*} [Fintype ι] [Fintype κ] (A : κ → ι → ℤ) (x : ι → ℤ)
    (y : κ → ℤ) (t : κ → ℤ) (d : ι → ℤ)
    (hp : ∀ j, ∑ i, A j i * x i = 2 * t j + 1)
    (hd : ∀ i, ∑ j, y j * A j i = 2 * d i) :
    2 * ∑ j, y j * t j = 2 * ∑ i, d i * x i - ∑ j, y j := by
  have h1 : ∑ j, y j * (2 * t j + 1) = ∑ j, y j * ∑ i, A j i * x i := by
    refine sum_congr rfl (fun j _ => ?_); rw [hp j]
  have h2 : ∑ j, y j * ∑ i, A j i * x i = ∑ i, (∑ j, y j * A j i) * x i := by
    simp only [mul_sum, sum_mul]; rw [Finset.sum_comm]
    refine sum_congr rfl (fun i _ => sum_congr rfl (fun j _ => by ring))
  have h3 : ∑ i, (∑ j, y j * A j i) * x i = 2 * ∑ i, d i * x i := by
    rw [mul_sum]; refine sum_congr rfl (fun i _ => ?_); rw [hd i]; ring
  have h4 : ∑ j, y j * (2 * t j + 1) = 2 * ∑ j, y j * t j + ∑ j, y j := by
    rw [mul_sum, ← sum_add_distrib]; refine sum_congr rfl (fun j _ => by ring)
  linarith [h1, h2, h3, h4]

/-- (P) absorption w.r.t. a projection onto coordinate i is trivial. -/
theorem proj_absorb {α : Type*} {m : ℕ} (A B : Set α) (i : Fin m)
    (habs : ∀ j : Fin m, ∀ v : Fin m → α, (∀ k, k ≠ j → v k ∈ B) → v j ∈ A → v i ∈ B)
    (hB : B.Nonempty) : A ⊆ B := by
  intro a ha
  obtain ⟨b, hb⟩ := hB
  classical
  have := habs i (fun k => if k = i then a else b)
    (fun k hk => by simp [hk, hb]) (by simp [ha])
  simpa using this

/-- (L′) general modulus: if Σ_j y_j A_{ji} = M·d_i then 2·Σ_j y_j t_j = M·Σ_i d_i x_i − Σ_j y_j.
    With M = 2^{k−1} this gives the Boolean shadow of the ℤ_{2^k} relaxation (§23.7). -/
theorem lk_affine_gen {ι κ : Type*} [Fintype ι] [Fintype κ] (A : κ → ι → ℤ) (x : ι → ℤ)
    (y : κ → ℤ) (t : κ → ℤ) (d : ι → ℤ) (M : ℤ)
    (hp : ∀ j, ∑ i, A j i * x i = 2 * t j + 1)
    (hd : ∀ i, ∑ j, y j * A j i = M * d i) :
    2 * ∑ j, y j * t j = M * ∑ i, d i * x i - ∑ j, y j := by
  have h1 : ∑ j, y j * (2 * t j + 1) = ∑ j, y j * ∑ i, A j i * x i := by
    refine sum_congr rfl (fun j _ => ?_); rw [hp j]
  have h2 : ∑ j, y j * ∑ i, A j i * x i = ∑ i, (∑ j, y j * A j i) * x i := by
    simp only [mul_sum, sum_mul]; rw [Finset.sum_comm]
    refine sum_congr rfl (fun i _ => sum_congr rfl (fun j _ => by ring))
  have h3 : ∑ i, (∑ j, y j * A j i) * x i = M * ∑ i, d i * x i := by
    rw [mul_sum]; refine sum_congr rfl (fun i _ => ?_); rw [hd i]; ring
  have h4 : ∑ j, y j * (2 * t j + 1) = 2 * ∑ j, y j * t j + ∑ j, y j := by
    rw [mul_sum, ← sum_add_distrib]; refine sum_congr rfl (fun j _ => by ring)
  linarith [h1, h2, h3, h4]

/-- §23.10: the linear-autarky cone of a 1-in-3 clause (x∨y∨z, ¬x∨¬y, ¬x∨¬z, ¬y∨¬z) is {0}. -/
theorem lin_autarky_trivial (u v w : ℚ) (h0 : 0 ≤ u + v + w) (h1 : 0 ≤ -u - v)
    (h2 : 0 ≤ -u - w) (h3 : 0 ≤ -v - w) : u = 0 ∧ v = 0 ∧ w = 0 := by
  refine ⟨by linarith, by linarith, by linarith⟩

end T363A

#print axioms T363A.one3_mod
#print axioms T363A.carry
#print axioms T363A.lk_affine
#print axioms T363A.proj_absorb
#print axioms T363A.lk_affine_gen
#print axioms T363A.lin_autarky_trivial
