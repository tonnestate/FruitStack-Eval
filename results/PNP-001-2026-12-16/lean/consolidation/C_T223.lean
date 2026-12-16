-- T223-clause-projectors-spectral-polynomial-overlap-order-2026-12-01.md, Z. 17, 20: „Fano on A: S = {1, 7}, rank 0; comparison instance S = {7}, rank 3“; „D_a X_{a⊕b} D_b = |a⟩⟨b|; 340 matrix units for 1–4 bits; diagonal + shifts generate the full matrix algebra“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Matrix.Basis
import Mathlib.Data.Rat.Defs

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false
namespace C_T223

/-! ### Fano auf dem Paritätsraum A: H(x) = Anzahl verletzter Klauseln -/
def fano : List (Fin 7 × Fin 7 × Fin 7) := [(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
def lsum (x : Fin 7 → Bool) (l : Fin 7 × Fin 7 × Fin 7) : ℕ := (x l.1).toNat + (x l.2.1).toNat + (x l.2.2).toNat
def inA (x : Fin 7 → Bool) : Bool := fano.all fun l => lsum x l % 2 == 1
def H (x : Fin 7 → Bool) : ℕ := (fano.filter fun l => lsum x l != 1).length
/-- Spektrum von H auf A ist {1, 7}, 0 kommt nicht vor (also S = {1,7} und rank P_Ω = #{H = 0} = 0). -/
theorem spectrum : (∀ x, inA x = true → H x = 1 ∨ H x = 7) ∧ (∃ x, inA x = true ∧ H x = 1) ∧
    (∃ x, inA x = true ∧ H x = 7) := by decide +kernel
theorem rank_zero : (Finset.univ.filter fun x => inA x = true ∧ H x = 0).card = 0 := by decide +kernel

/-! ### Matrixeinheiten auf k Bits (allgemeines k) -/
abbrev V (k : ℕ) := Fin k → Bool
def D {k : ℕ} (a : V k) : Matrix (V k) (V k) ℚ := Matrix.single a a 1
/-- Verschiebung X_c|y⟩ = |y ⊕ c⟩. -/
def X {k : ℕ} (c : V k) : Matrix (V k) (V k) ℚ := fun x y => if x = (fun i => xor (y i) (c i)) then 1 else 0
theorem matrix_unit {k : ℕ} (a b : V k) : D a * X (fun i => xor (a i) (b i)) * D b = Matrix.single a b 1 := by
  rw [D, D, Matrix.single_mul_mul_single]
  congr 1
  simp [X]
  funext i; cases a i <;> cases b i <;> rfl
/-- Anzahl der Matrixeinheiten für 1–4 Bit: (2^k)² summiert = 340. -/
theorem count_units : (List.range 4).map (fun k => (2 ^ (k + 1)) ^ 2) = [4, 16, 64, 256] ∧ 4 + 16 + 64 + 256 = 340 := by
  decide

end C_T223
#print axioms C_T223.spectrum
#print axioms C_T223.rank_zero
#print axioms C_T223.matrix_unit
#print axioms C_T223.count_units
