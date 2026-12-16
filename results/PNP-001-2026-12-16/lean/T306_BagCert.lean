/-
PNP-001 T306 Part F — soundness of Z_q bag-contraction certificates (Claude, 2026-12-05).
If every form f_j (coefficients c j, right side r j) holds at a point x over ZMod q, and the multipliers lam
annihilate every coefficient column, then sum_j lam_j r_j = 0. Hence a certificate with sum_j lam_j r_j ≠ 0
(checked by bagcheck.rs / lhcheck.rs) excludes every point at which all forms hold — in particular every
3-colouring (Lean encode_sound: each colouring's delta restricts to a state of every cycle/pair bag).
-/
import Mathlib

open Finset BigOperators

theorem bag_comb_zero {q : ℕ} {ι J : Type*} [Fintype ι] [Fintype J]
    (c : J → ι → ZMod q) (r : J → ZMod q) (x : ι → ZMod q) (lam : J → ZMod q)
    (hvalid : ∀ j, ∑ i, c j i * x i = r j) (hcomb : ∀ i, ∑ j, lam j * c j i = 0) :
    ∑ j, lam j * r j = 0 := by
  calc ∑ j, lam j * r j = ∑ j, lam j * ∑ i, c j i * x i := by simp [hvalid]
    _ = ∑ i, (∑ j, lam j * c j i) * x i := by
        simp_rw [Finset.mul_sum, Finset.sum_mul]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => by ring))
    _ = 0 := by simp [hcomb]

theorem bag_cert_sound {q : ℕ} {ι J : Type*} [Fintype ι] [Fintype J]
    (c : J → ι → ZMod q) (r : J → ZMod q) (lam : J → ZMod q)
    (hcomb : ∀ i, ∑ j, lam j * c j i = 0) (hrhs : ∑ j, lam j * r j ≠ 0) :
    ¬ ∃ x : ι → ZMod q, ∀ j, ∑ i, c j i * x i = r j := by
  rintro ⟨x, hx⟩
  exact hrhs (bag_comb_zero c r x lam hx hcomb)

/-- Lifting: a property valid on Boolean points transfers to ZMod q values (casts of 0/1 and products). -/
theorem bag_cert_sound_bool {q : ℕ} {ι J : Type*} [Fintype ι] [Fintype J]
    (c : J → ι → ZMod q) (r : J → ZMod q) (lam : J → ZMod q)
    (hcomb : ∀ i, ∑ j, lam j * c j i = 0) (hrhs : ∑ j, lam j * r j ≠ 0)
    (b : ι → Bool) : ¬ ∀ j, ∑ i, c j i * (if b i then (1 : ZMod q) else 0) = r j := by
  intro h
  exact bag_cert_sound c r lam hcomb hrhs ⟨_, h⟩

-- sanity: the hypotheses are satisfiable in a nontrivial way (q = 8, one form 2·x = 2 and one form 2·x = 0... as 4·x = 4? )
example : (4 : ZMod 8) ≠ 0 := by decide
