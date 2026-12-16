-- T270-effective-support-and-exact-cancellation-2026-12-02.md, Z. 9–40, 72–78, 98–101: „G[K_s] … χ ≥ 4 / χ(G[K̄_s]) = χ(G) (VERIFIED s = 2 auf dem Dreieck)“; „Example 270.1: H = [[1,1],[1,−1]], f = g = (1,1): Hf = (2,0), H^{−T}g = (1,0); Hf^{⊗t} = 2^t e_0, Dual e_0; Z = 2^t“; „Thm 270.4: über 𝔹 = ({0,1},∨,∧) ist jede invertierbare Matrix Permutationsmatrix; 𝔹 und ℝ≥0 nullsummenfrei“; „Prop 270.7: Ê(z) = 3 − 2|z|, überall nichtnull; E = P_odd − δ₁₁₁; P_odd hat WHT-Träger {000,111}“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Rat.Defs
import Mathlib.Basic.NNReal.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

set_option maxRecDepth 100000
set_option linter.all false
set_option maxHeartbeats 4000000

namespace C_T270

/-! ### §1 Blow-up, Instanz s = 2 auf dem Dreieck K₃ (Ecken (v,a), v : Fin 3, a : Fin 2) -/

/-- Clique-Blow-up K₃[K₂]: verschiedene Ecken adjazent, wenn v ≠ v' oder (v = v', a ≠ a'). -/
def adjClique (p q : Fin 3 × Fin 2) : Bool := p ≠ q
/-- Unabhängiger Blow-up K₃[K̄₂]: adjazent genau wenn v ≠ v'. -/
def adjIndep (p q : Fin 3 × Fin 2) : Bool := p.1 ≠ q.1

def proper {k : ℕ} (adj : Fin 3 × Fin 2 → Fin 3 × Fin 2 → Bool) (c : Fin 3 × Fin 2 → Fin k) : Prop :=
  ∀ p q, adj p q = true → c p ≠ c q

instance {k} (adj) (c : Fin 3 × Fin 2 → Fin k) : Decidable (proper adj c) := by
  unfold proper; infer_instance

/-- K₃[K₂] ist nicht 3-färbbar (enthält K₆), also χ ≥ 4. -/
theorem clique_blowup_not_3col : ∀ c : Fin 3 × Fin 2 → Fin 3, ¬ proper adjClique c := by decide

/-- K₃[K̄₂] ist 3-färbbar … -/
theorem indep_blowup_3col : ∃ c : Fin 3 × Fin 2 → Fin 3, proper adjIndep c :=
  ⟨fun p => p.1, by decide⟩

/-- … und nicht 2-färbbar: χ(K₃[K̄₂]) = 3 = χ(K₃). -/
theorem indep_blowup_not_2col : ∀ c : Fin 3 × Fin 2 → Fin 2, ¬ proper adjIndep c := by decide

/-! ### Example 270.1 -/

def H : Matrix (Fin 2) (Fin 2) ℚ := !![1, 1; 1, -1]
def Hinv : Matrix (Fin 2) (Fin 2) ℚ := !![1/2, 1/2; 1/2, -1/2]
def f : Fin 2 → ℚ := ![1, 1]

theorem H_inv : H * Hinv = 1 ∧ Hinv * H = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [H, Hinv, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num

theorem Hf_eq : H.mulVec f = ![2, 0] := by
  ext i; fin_cases i <;> simp [H, f, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

theorem HinvT_g_eq : Hinv.transpose.mulVec f = ![1, 0] := by
  ext i; fin_cases i <;> simp [Hinv, f, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> norm_num

/-- t-fache Tensorpotenz von Hf = (2,0): Eintrag bei y ist 2^t falls y = 0, sonst 0. -/
theorem Hf_tensor (t : ℕ) (y : Fin t → Fin 2) :
    (∏ i, (![2, 0] : Fin 2 → ℚ) (y i)) = if y = 0 then 2 ^ t else 0 := by
  split_ifs with h
  · subst h; simp
  · obtain ⟨i, hi⟩ : ∃ i, y i ≠ 0 := Function.ne_iff.1 h
    have : y i = 1 := by omega
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [this])

/-- Dualvektor (1,0)^{⊗t} = e₀. -/
theorem dual_tensor (t : ℕ) (y : Fin t → Fin 2) :
    (∏ i, (![1, 0] : Fin 2 → ℚ) (y i)) = if y = 0 then 1 else 0 := by
  split_ifs with h
  · subst h; simp
  · obtain ⟨i, hi⟩ : ∃ i, y i ≠ 0 := Function.ne_iff.1 h
    have : y i = 1 := by omega
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [this])

/-- Z = Σ_y f^{⊗t}(y) g^{⊗t}(y) = 2^t (2^t nichtnull Terme). -/
theorem Z_eq (t : ℕ) : (∑ y : Fin t → Fin 2, ∏ i, f (y i) * f (y i)) = 2 ^ t := by
  have h1 : ∀ a : Fin 2, f a * f a = 1 := by intro a; fin_cases a <;> simp [f]
  simp [h1]

/-- Effektiver Träger im transformierten Basis: genau ein y (y = 0), Wert 2^t · 1 = 2^t. -/
theorem Z_hat_eq (t : ℕ) :
    (∑ y : Fin t → Fin 2, (∏ i, (![2, 0] : Fin 2 → ℚ) (y i)) * (∏ i, (![1, 0] : Fin 2 → ℚ) (y i)))
      = 2 ^ t := by
  simp only [Hf_tensor, dual_tensor]
  simp

/-! ### Thm 270.4 Boolesche Starrheit (allgemeines n) -/

/-- Boolesches Matrixprodukt (∨,∧) als Prädikat. -/
def bmul {n : ℕ} (A B : Fin n → Fin n → Prop) (i j : Fin n) : Prop := ∃ k, A i k ∧ B k j

theorem rows_unique {n : ℕ} (A B : Fin n → Fin n → Prop)
    (hAB : ∀ i j, bmul A B i j ↔ i = j) (hBA : ∀ i j, bmul B A i j ↔ i = j) :
    ∀ i, ∃! k, A i k := by
  intro i
  obtain ⟨k, hk, -⟩ := (hAB i i).2 rfl
  refine ⟨k, hk, fun k' hk' => ?_⟩
  -- Zeile k von B ⊆ {i}
  have rowB : ∀ k₀, A i k₀ → ∀ j, B k₀ j → j = i := fun k₀ h j hj => ((hAB i j).1 ⟨k₀, h, hj⟩).symm
  obtain ⟨j, hj, hjk⟩ := (hBA k k).2 rfl
  have : j = i := rowB k hk j hj
  subst this
  exact ((hBA k k').1 ⟨j, hj, hk'⟩).symm

/-- Jede über 𝔹 invertierbare Matrix ist Permutationsmatrix (jede Zeile und Spalte genau eine 1). -/
theorem boolean_rigidity {n : ℕ} (A B : Fin n → Fin n → Prop)
    (hAB : ∀ i j, bmul A B i j ↔ i = j) (hBA : ∀ i j, bmul B A i j ↔ i = j) :
    (∀ i, ∃! k, A i k) ∧ (∀ j, ∃! k, A k j) := by
  refine ⟨rows_unique A B hAB hBA, ?_⟩
  have h1 : ∀ i j, bmul (fun a b => A b a) (fun a b => B b a) i j ↔ i = j := by
    intro i j; rw [← eq_comm, ← hBA j i]; unfold bmul
    exact ⟨fun ⟨k, h1, h2⟩ => ⟨k, h2, h1⟩, fun ⟨k, h1, h2⟩ => ⟨k, h2, h1⟩⟩
  have h2 : ∀ i j, bmul (fun a b => B b a) (fun a b => A b a) i j ↔ i = j := by
    intro i j; rw [← eq_comm, ← hAB j i]; unfold bmul
    exact ⟨fun ⟨k, h1, h2⟩ => ⟨k, h2, h1⟩, fun ⟨k, h1, h2⟩ => ⟨k, h2, h1⟩⟩
  exact rows_unique _ _ h1 h2

theorem bool_zero_sum_free : ∀ a b : Bool, (a || b) = false → a = false ∧ b = false := by decide

theorem nnreal_zero_sum_free (a b : NNReal) (h : a + b = 0) : a = 0 ∧ b = 0 :=
  add_eq_zero.1 h

/-! ### Prop 270.7 (n = 3, x z : Fin 3 → Bool) -/

def wt (x : Fin 3 → Bool) : ℕ := (Finset.univ.filter fun i => x i = true).card
def dotp (x z : Fin 3 → Bool) : ℕ := (Finset.univ.filter fun i => x i && z i).card
def wht (F : (Fin 3 → Bool) → ℤ) (z : Fin 3 → Bool) : ℤ := ∑ x, F x * (-1) ^ dotp x z
def E (x : Fin 3 → Bool) : ℤ := if wt x = 1 then 1 else 0
def Podd (x : Fin 3 → Bool) : ℤ := if wt x % 2 = 1 then 1 else 0
def d111 (x : Fin 3 → Bool) : ℤ := if x = fun _ => true then 1 else 0

theorem wht_E : ∀ z, wht E z = 3 - 2 * (wt z : ℤ) := by decide
theorem wht_E_ne_zero : ∀ z, wht E z ≠ 0 := by decide
theorem E_decomp : ∀ x, E x = Podd x - d111 x := by decide
theorem wht_Podd_support : ∀ z, wht Podd z ≠ 0 ↔ (z = fun _ => false) ∨ (z = fun _ => true) := by decide

end C_T270

#print axioms C_T270.clique_blowup_not_3col
#print axioms C_T270.indep_blowup_3col
#print axioms C_T270.indep_blowup_not_2col
#print axioms C_T270.H_inv
#print axioms C_T270.Hf_eq
#print axioms C_T270.HinvT_g_eq
#print axioms C_T270.Hf_tensor
#print axioms C_T270.dual_tensor
#print axioms C_T270.Z_eq
#print axioms C_T270.Z_hat_eq
#print axioms C_T270.boolean_rigidity
#print axioms C_T270.bool_zero_sum_free
#print axioms C_T270.nnreal_zero_sum_free
#print axioms C_T270.wht_E
#print axioms C_T270.wht_E_ne_zero
#print axioms C_T270.E_decomp
#print axioms C_T270.wht_Podd_support
