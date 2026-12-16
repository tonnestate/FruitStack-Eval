-- T8-pfaffian-tangency-2026-11-17.md, Z. 27-30: "A(x,y)=[[0,1,x,0],[−1,0,0,−y],[−x,0,0,0],[0,y,0,0]]: Pf=xy, A(0,0) corank 2, tangency-induzierter singulärer Punkt"
/-
Formalisiert (0-basierte Indizes; Bericht 1-basiert): Pf_4(A) = a01·a23 − a02·a13 + a03·a12; Pf(A(x,y)) = xy (jeder komm. Ring);
A(0,0) hat Rang 2 über ℚ (Korang 2), Kern ⊇ {e2, e3}; ∇Pf in A(0,0) ist dual zum (2,3)-Eintrag (Bericht: (3,4));
A = A0 + x·A1 + y·A2 mit (A1)_{23} = (A2)_{23} = 0, d.h. u^T A_i v = 0 für u=e2, v=e3 (im(L) ⊆ Tangentialhyperebene);
(0,0) ist singulärer Punkt von xy = 0. „Tangency-induziert“ ist eine Definition des Berichts; formalisiert sind deren Bestandteile.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Order.Ring.Rat

namespace C_T008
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

/-- Pfaffian einer alternierenden 4×4-Matrix (als Funktion der oberen Einträge) -/
def pf4 {R : Type} [CommRing R] (M : Fin 4 → Fin 4 → R) : R := M 0 1 * M 2 3 - M 0 2 * M 1 3 + M 0 3 * M 1 2
def Axy {R : Type} [CommRing R] (x y : R) : Fin 4 → Fin 4 → R :=
  ![![0, 1, x, 0], ![-1, 0, 0, -y], ![-x, 0, 0, 0], ![0, y, 0, 0]]
theorem pf_eq_xy {R : Type} [CommRing R] (x y : R) : pf4 (Axy x y) = x * y := by
  simp [pf4, Axy]

def A0 : List (List ℤ) := [[0,1,0,0],[-1,0,0,0],[0,0,0,0],[0,0,0,0]]
theorem A0_eq : ∀ i j : Fin 4, (ofL 4 4 A0) i j = Axy (0:ℤ) 0 i j := by
  intro i j; fin_cases i <;> fin_cases j <;> rfl
theorem A0_rank_two : ((ofL 4 4 A0).map (Int.cast : ℤ → ℚ)).rank = 2 :=
  rank_cert (ofL 4 4 A0) (ofL 2 4 [[0,-1,0,0],[1,0,0,0]]) (ofL 4 2 [[1,0],[0,1],[0,0],[0,0]])
    (ofL 4 2 [[1,0],[0,1],[0,0],[0,0]]) (ofL 2 4 [[0,1,0,0],[-1,0,0,0]]) 1 (by decide) (by decide) (by decide)
/-- Korang = 4 − 2 = 2; e2, e3 im Kern -/
theorem A0_kernel : ∀ i : Fin 4, Axy (0:ℤ) 0 i 2 = 0 ∧ Axy (0:ℤ) 0 i 3 = 0 := by decide

/-- Pf ist in jedem Eintrag affin; Ableitungen (Koeffizient von t) in A0: nur ∂/∂a23 = a01 = 1 ≠ 0. -/
theorem pf_partials (a01 a02 a03 a12 a13 a23 t : ℤ) :
    let P := fun (b01 b02 b03 b12 b13 b23 : ℤ) => b01 * b23 - b02 * b13 + b03 * b12
    P (a01 + t) a02 a03 a12 a13 a23 = P a01 a02 a03 a12 a13 a23 + t * a23 ∧
    P a01 (a02 + t) a03 a12 a13 a23 = P a01 a02 a03 a12 a13 a23 + t * (-a13) ∧
    P a01 a02 (a03 + t) a12 a13 a23 = P a01 a02 a03 a12 a13 a23 + t * a12 ∧
    P a01 a02 a03 (a12 + t) a13 a23 = P a01 a02 a03 a12 a13 a23 + t * a03 ∧
    P a01 a02 a03 a12 (a13 + t) a23 = P a01 a02 a03 a12 a13 a23 + t * (-a02) ∧
    P a01 a02 a03 a12 a13 (a23 + t) = P a01 a02 a03 a12 a13 a23 + t * a01 := by
  intro P; simp only [P]; refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring
/-- Gradient in A0 = (a23, −a13, a12, a03, −a02, a01) = (0,0,0,0,0,1): dual zum (2,3)-Eintrag -/
theorem grad_at_A0 : (Axy (0:ℤ) 0 2 3, -Axy (0:ℤ) 0 1 3, Axy (0:ℤ) 0 1 2, Axy (0:ℤ) 0 0 3,
    -Axy (0:ℤ) 0 0 2, Axy (0:ℤ) 0 0 1) = (0, 0, 0, 0, 0, 1) := by decide

/-- A(x,y) = A0 + x A1 + y A2 -/
def A1 : Fin 4 → Fin 4 → ℤ := ![![0, 0, 1, 0], ![0, 0, 0, 0], ![-1, 0, 0, 0], ![0, 0, 0, 0]]
def A2 : Fin 4 → Fin 4 → ℤ := ![![0, 0, 0, 0], ![0, 0, 0, -1], ![0, 0, 0, 0], ![0, 1, 0, 0]]
theorem affine_decomp (x y : ℤ) : ∀ i j : Fin 4, Axy x y i j = Axy 0 0 i j + x * A1 i j + y * A2 i j := by
  intro i j; fin_cases i <;> fin_cases j <;> simp [Axy, A1, A2]
theorem tangency : A1 2 3 = 0 ∧ A2 2 3 = 0 := by decide

end C_T008

#print axioms C_T008.pf_eq_xy
#print axioms C_T008.A0_eq
#print axioms C_T008.A0_rank_two
#print axioms C_T008.A0_kernel
#print axioms C_T008.pf_partials
#print axioms C_T008.grad_at_A0
#print axioms C_T008.affine_decomp
#print axioms C_T008.tangency
