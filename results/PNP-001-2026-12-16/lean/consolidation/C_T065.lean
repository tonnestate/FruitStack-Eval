-- T65-negative-results-and-review-audit-2026-11-28.md, Z. 28, 29, 31: "B 27: (a∨b∨c) gegen (c∨d) ergibt 1+[a∨b]d, nur a↔b-symmetrisch" / "B 35: F=Π(x_i∨y_i) hat Cut-Rang 2^m (m=2: Rang 4), keine Klauselmenge impliziert Belegung" / "B 37: 'every cut' falsch (Schnitt isoliert eine Variable: 2 Zeilen, Rang ≤ 2), 'some cut' trivial ((x1∨y1)(x2∨y2), Rang 4)"
/-
B27: g(a,b,d) = Σ_c [a∨b∨c]·[c∨d] = 1 + [a∨b]·d; symmetrisch unter a↔b, nicht unter a↔d und nicht unter b↔d.
B35/B37: Schnittmatrix {x1,x2}|{y1,y2} von (x1∨y1)(x2∨y2), Zeile 2·x1+x2, Spalte 2·y1+y2: Rang 4 über ℚ;
keine Teilmenge der Klauseln erzwingt den Wert irgendeiner Variablen; jede Matrix mit 2 Zeilen hat Rang ≤ 2.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Order.Ring.Rat

namespace C_T065
open Matrix
theorem rank_cert {m n r : ℕ} (H : Matrix (Fin m) (Fin n) ℤ) (A : Matrix (Fin r) (Fin m) ℤ)
    (B : Matrix (Fin n) (Fin r) ℤ) (U : Matrix (Fin m) (Fin r) ℤ) (V : Matrix (Fin r) (Fin n) ℤ)
    (d : ℤ) (hd : d ≠ 0) (h1 : A * H * B = d • (1 : Matrix (Fin r) (Fin r) ℤ)) (h2 : d • H = U * V) :
    (H.map (Int.cast : ℤ → ℚ)).rank = r := by
  set f := Int.castRingHom ℚ
  have hdq : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  have e1 : A.map f * H.map f * B.map f = (d : ℚ) • (1 : Matrix (Fin r) (Fin r) ℚ) := by
    have := congrArg (fun M => M.map f) h1
    simp only [Matrix.map_mul] at this
    rw [this]; ext i j
    simp only [Matrix.map_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    split_ifs <;> simp [f]
  have e2 : (d : ℚ) • H.map f = U.map f * V.map f := by
    have := congrArg (fun M => M.map f) h2
    simp only [Matrix.map_mul] at this
    rw [← this]; ext i j; simp [f]
  have hf : (H.map (Int.cast : ℤ → ℚ)) = H.map f := rfl
  rw [hf]
  apply le_antisymm
  · have : H.map f = ((d : ℚ)⁻¹ • U.map f) * V.map f := by
      rw [Matrix.smul_mul, ← e2, smul_smul, inv_mul_cancel₀ hdq, one_smul]
    rw [this]
    exact (rank_mul_le_left _ _).trans (rank_le_width _)
  · have h1' : ((d : ℚ)⁻¹ • A.map f) * H.map f * B.map f = 1 := by
      rw [Matrix.smul_mul, Matrix.smul_mul, e1, smul_smul, inv_mul_cancel₀ hdq, one_smul]
    have := rank_one (R := ℚ) (n := Fin r)
    simp only [Fintype.card_fin] at this
    rw [← this, ← h1']
    exact (rank_mul_le_left _ _).trans (rank_mul_le_right _ _)

def b2n (b : Bool) : ℕ := if b then 1 else 0
def g (a b d : Bool) : ℕ := b2n (a || b || false) * b2n (false || d) + b2n (a || b || true) * b2n (true || d)
theorem B27_elim : ∀ a b d : Bool, g a b d = 1 + b2n (a || b) * b2n d := by decide
theorem B27_sym_ab : ∀ a b d : Bool, g a b d = g b a d := by decide
theorem B27_not_sym_ad : ¬ ∀ a b d : Bool, g a b d = g d b a := by decide
theorem B27_not_sym_bd : ¬ ∀ a b d : Bool, g a b d = g a d b := by decide

def K : Fin 2 → Fin 2 → ℤ := ![![0, 1], ![1, 1]]
def Kinv : Fin 2 → Fin 2 → ℤ := ![![-1, 1], ![1, 0]]
def hi (i : Fin 4) : Fin 2 := ⟨i.val / 2, by have := i.isLt; omega⟩
def lo (i : Fin 4) : Fin 2 := ⟨i.val % 2, by have := i.isLt; omega⟩
def M : Matrix (Fin 4) (Fin 4) ℤ := Matrix.of fun x y => K (hi x) (hi y) * K (lo x) (lo y)
def Minv : Matrix (Fin 4) (Fin 4) ℤ := Matrix.of fun y x => Kinv (hi y) (hi x) * Kinv (lo y) (lo x)
theorem M_is_cut_matrix : ∀ x y : Fin 4,
    M x y = b2n ((hi x == 1) || (hi y == 1)) * b2n ((lo x == 1) || (lo y == 1)) := by
  intro x y; fin_cases x <;> fin_cases y <;> decide
theorem B35_cut_rank_four : (M.map (Int.cast : ℤ → ℚ)).rank = 4 :=
  rank_cert M Minv 1 1 M 1 (by decide) (by decide) (by decide)
/-- Klauseln C1 = (x1∨y1), C2 = (x2∨y2); Variablen 0=x1,1=y1,2=x2,3=y2 -/
def clauses : List (List (Fin 4)) := [[0, 1], [2, 3]]
def allX : List (Fin 4 → Bool) := (List.range 16).map fun m i => Nat.testBit m i.val
theorem B35_no_clause_set_forces : ∀ m < 4, ∀ v : Fin 4, ∀ val : Bool,
    allX.any (fun x => ((List.range 2).filter (Nat.testBit m)).all
      (fun j => (clauses.getD j []).any x) && x v != val) = true := by decide
theorem B37_two_rows (n : ℕ) (A : Matrix (Fin 2) (Fin n) ℚ) : A.rank ≤ 2 := by
  simpa using A.rank_le_height

end C_T065

#print axioms C_T065.B27_elim
#print axioms C_T065.B27_sym_ab
#print axioms C_T065.B27_not_sym_ad
#print axioms C_T065.B27_not_sym_bd
#print axioms C_T065.M_is_cut_matrix
#print axioms C_T065.B35_cut_rank_four
#print axioms C_T065.B35_no_clause_set_forces
#print axioms C_T065.B37_two_rows
