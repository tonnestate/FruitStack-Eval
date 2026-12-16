-- T1-ie-compression-and-barrier.md, Z. 37-40: "Beispiel F=(a∨y1)(¬a∨y2): 3 Gruppen, r=2" (Partition der Originalsummanden braucht 3 Gruppen, Schnittrang r = 2)
/-
Formalisiert: (i) Inklusion-Exklusion: F = 1 − [a=0][y1=0] − [a=1][y2=0] (Summand {C1,C2} = 0);
(ii) Linksvektoren 1=(1,1), [a=0]=(1,0), [a=1]=(0,1) paarweise nicht proportional (2×2-Determinante ≠ 0),
also braucht jede Partition in Gruppen mit gemeinsamem Linksfaktor (bis auf Skalar) 3 Gruppen; 1 = [a=0]+[a=1];
(iii) die 2×4-Schnittmatrix {a}|{y1,y2} hat Rang 2 über ℚ.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Order.Ring.Rat

namespace C_T001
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
def ofL (m n : ℕ) (L : List (List ℤ)) : Matrix (Fin m) (Fin n) ℤ :=
  Matrix.of fun i j => (L.getD i.val []).getD j.val 0

def F (a y1 y2 : Bool) : Bool := (a || y1) && (!a || y2)
def ind (b : Bool) : ℤ := if b then 1 else 0

theorem ie_identity : ∀ a y1 y2 : Bool,
    ind (F a y1 y2) = 1 - ind (a = false) * ind (y1 = false) - ind (a = true) * ind (y2 = false) := by decide

/-- Linksvektoren über a ∈ {0,1} -/
def v1 : ℤ × ℤ := (1, 1)
def va0 : ℤ × ℤ := (1, 0)
def va1 : ℤ × ℤ := (0, 1)
def det2 (u v : ℤ × ℤ) : ℤ := u.1 * v.2 - u.2 * v.1
theorem pairwise_nonproportional : det2 v1 va0 ≠ 0 ∧ det2 v1 va1 ≠ 0 ∧ det2 va0 va1 ≠ 0 := by decide
theorem one_eq_sum : v1 = (va0.1 + va1.1, va0.2 + va1.2) := by decide

/-- Schnittmatrix: Zeile a, Spalte (y1,y2) ∈ 00,01,10,11 -/
def cutM : List (List ℤ) := [[0,0,1,1],[0,1,0,1]]
theorem cutM_eq : ∀ a : Fin 2, ∀ c : Fin 4,
    (ofL 2 4 cutM) a c = ind (F (a.val == 1) (c.val / 2 == 1) (c.val % 2 == 1)) := by
  intro a c; fin_cases a <;> fin_cases c <;> rfl
theorem cut_rank_two : ((ofL 2 4 cutM).map (Int.cast : ℤ → ℚ)).rank = 2 :=
  rank_cert (ofL 2 4 cutM) (ofL 2 2 [[0,1],[1,0]]) (ofL 4 2 [[0,0],[1,0],[0,1],[0,0]])
    (ofL 2 2 [[1,0],[0,1]]) (ofL 2 4 cutM) 1 (by decide) (by decide) (by decide)

end C_T001

#print axioms C_T001.ie_identity
#print axioms C_T001.pairwise_nonproportional
#print axioms C_T001.one_eq_sum
#print axioms C_T001.cutM_eq
#print axioms C_T001.cut_rank_two
