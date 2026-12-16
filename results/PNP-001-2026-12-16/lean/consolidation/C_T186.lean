-- T186-acceptance-observable-algebra-2026-11-30.md, Z. 9–29: „LUV: T=[[1,1,1],[1,−1,0],[1,1,−2]], det 6, Rang 2 über F_2, F_3; TAT⁻¹=diag(2,−1,−1) für A=J₃−I₃; Exact-One-Punkte (1,1,1),(1,−1,1),(1,0,−2)“; „Über F_3: J²=0, A^t=(−1)^t(I−tJ) (t≤12); A^{⊙t}=J (t≥2); (A³)_{01}=3, A³≡−I (mod 3)“; „AGL(1,3)≅S_3, (a,s)∘(b,t)=(ab,at+s), 36 Paare, nichtabelsch“; „F(z)=z+1 mod 3^b, h=[z=0]: d_h=3^b über Q,F_2,F_3; x^{3^b}−1=(x−1)^{3^b} über F_3“
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
set_option linter.all false

namespace C_T186

/-! ### §1 LUV -/
def T : Matrix (Fin 3) (Fin 3) ℤ := !![1, 1, 1; 1, -1, 0; 1, 1, -2]
def A : Matrix (Fin 3) (Fin 3) ℤ := !![0, 1, 1; 1, 0, 1; 1, 1, 0]
theorem det_T : T.det = 6 := by simp [T, Matrix.det_fin_three]
theorem T_F2_image : (Finset.univ.image fun v : Fin 3 → ZMod 2 => (T.map (Int.cast : ℤ → ZMod 2)).mulVec v).card = 4 := by
  decide +kernel
theorem T_F3_image : (Finset.univ.image fun v : Fin 3 → ZMod 3 => (T.map (Int.cast : ℤ → ZMod 3)).mulVec v).card = 9 := by
  decide +kernel
/-- T A = diag(2,−1,−1) T, d. h. T A T⁻¹ = diag(2,−1,−1) über Q. -/
theorem TA : T * A = Matrix.diagonal ![2, -1, -1] * T := by decide +kernel
/-- Exact-One-Punkte e_c ↦ (L,U,V) = Spalten von T. -/
theorem points : (fun j => T j 0) = ![1, 1, 1] ∧ (fun j => T j 1) = ![1, -1, 1] ∧ (fun j => T j 2) = ![1, 0, -2] := by
  decide +kernel
/-- Beispielquadrik V²/9 + V/9 − 2/9 = 0 an den drei V-Werten. -/
theorem quadric : ∀ V ∈ ({1, -2} : Finset ℚ), V ^ 2 / 9 + V / 9 - 2 / 9 = 0 := by
  intro V hV; simp at hV; rcases hV with rfl | rfl <;> norm_num

/-! ### §1 F_3 -/
def J3 : Matrix (Fin 3) (Fin 3) (ZMod 3) := fun _ _ => 1
def A3 : Matrix (Fin 3) (Fin 3) (ZMod 3) := J3 - 1
theorem J_sq : J3 * J3 = 0 := by decide +kernel
theorem A_pow : ∀ t : Fin 13, A3 ^ (t : ℕ) = (-1) ^ (t : ℕ) • (1 - ((t : ℕ) : ZMod 3) • J3) := by decide +kernel
/-- Boolesche Potenz: A^{⊙2} = J und J ⊙ A = J, also A^{⊙t} = J für alle t ≥ 2. -/
def bmul (X Y : Fin 3 → Fin 3 → Bool) : Fin 3 → Fin 3 → Bool := fun i j => decide (∃ k, X i k = true ∧ Y k j = true)
def bA : Fin 3 → Fin 3 → Bool := fun i j => decide (i ≠ j)
def bJ : Fin 3 → Fin 3 → Bool := fun _ _ => true
def bpow : ℕ → Fin 3 → Fin 3 → Bool
  | 0 => fun i j => decide (i = j)
  | t + 1 => bmul (bpow t) bA
theorem bpow_two : bpow 2 = bJ := by decide +kernel
theorem bJ_mul : bmul bJ bA = bJ := by decide +kernel
theorem bpow_ge_two (t : ℕ) (ht : 2 ≤ t) : bpow t = bJ := by
  induction t with
  | zero => omega
  | succ t ih =>
    rcases Nat.lt_or_ge t 2 with h | h
    · interval_cases t; · omega
      · exact bpow_two
    · simp only [bpow]; rw [ih h]; exact bJ_mul
/-- (A³)_{01} = 3 Walks über Z, aber A³ ≡ −I (mod 3). -/
theorem walks : (A ^ 3) 0 1 = 3 := by decide +kernel
theorem A_cube_F3 : A3 ^ 3 = -1 := by decide +kernel

/-! ### §1 S_3 vs Z_6 -/
def aff (a s f : ZMod 3) : ZMod 3 := a * f + s
theorem comp_law : ∀ a b s t f : ZMod 3, aff a s (aff b t f) = aff (a * b) (a * t + s) f := by decide
theorem nonabelian : ∃ a s b t : ZMod 3, a ≠ 0 ∧ b ≠ 0 ∧ (a * b, a * t + s) ≠ (b * a, b * s + t) := by decide
/-- Jede Bijektion von F_3 ist affin mit a = ±1: AGL(1,3) = Sym(F_3) ≅ S_3 (6 Elemente). -/
theorem all_bij_affine : ∀ g : ZMod 3 → ZMod 3, Function.Injective g →
    ∃ a s : ZMod 3, a ≠ 0 ∧ ∀ f, g f = aff a s f := by decide
theorem aff_injective_params : ∀ a s b t : ZMod 3, a ≠ 0 → b ≠ 0 →
    (∀ f, aff a s f = aff b t f) → a = b ∧ s = t := by decide

/-! ### §2 ternärer Zähler -/
theorem iterate_succ (b : ℕ) (t : ℕ) (z : ZMod (3 ^ b)) : (fun x => x + 1)^[t] z = z + t := by
  induction t generalizing z with
  | zero => simp
  | succ t ih => rw [Function.iterate_succ_apply, ih]; push_cast; ring
/-- Die Beobachtungen h ∘ F^t = [z + t = 0] (t ∈ Z/3^b) sind über jedem Körper linear unabhängig;
    es sind 3^b Stück, also d_h = 3^b (über Q, F_2, F_3). -/
theorem obs_independent (K : Type) [Field K] (b : ℕ) [NeZero (3 ^ b)] (c : ZMod (3 ^ b) → K)
    (h : ∀ z, ∑ t, c t * (if z + t = 0 then 1 else 0) = 0) : ∀ t, c t = 0 := by
  intro t
  have := h (-t)
  simpa [neg_add_eq_zero, Finset.sum_ite_eq'] using this
theorem card_obs (b : ℕ) [NeZero (3 ^ b)] : Fintype.card (ZMod (3 ^ b)) = 3 ^ b := ZMod.card _
/-- Unipotenz über F_3: (x − 1)^{3^b} = x^{3^b} − 1. -/
theorem unipotent (b : ℕ) : ((Polynomial.X : Polynomial (ZMod 3)) - 1) ^ 3 ^ b = Polynomial.X ^ 3 ^ b - 1 := by
  rw [sub_pow_char_pow, one_pow]

end C_T186
#print axioms C_T186.det_T
#print axioms C_T186.T_F2_image
#print axioms C_T186.T_F3_image
#print axioms C_T186.TA
#print axioms C_T186.points
#print axioms C_T186.quadric
#print axioms C_T186.J_sq
#print axioms C_T186.A_pow
#print axioms C_T186.bpow_ge_two
#print axioms C_T186.walks
#print axioms C_T186.A_cube_F3
#print axioms C_T186.comp_law
#print axioms C_T186.nonabelian
#print axioms C_T186.all_bij_affine
#print axioms C_T186.aff_injective_params
#print axioms C_T186.iterate_succ
#print axioms C_T186.obs_independent
#print axioms C_T186.card_obs
#print axioms C_T186.unipotent
