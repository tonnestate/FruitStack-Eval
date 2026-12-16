-- T9-singular-locus-extremal-2026-11-17.md, Z. 9-12, 29-30, 75-79, 83-87/130-131, 140-145: "F_4, F_5 haben perm=0, aber ∇perm≠0 (∂perm_4/∂x_00(F_4)=−2); nur F_6 singulär" / "diag(B,B): Kern 6, Rang 10; Zeile 3 genullt: Rang 6 ≤ 11" / "X=[[1,1,1,0],[0,0,0,1],[0,0,0,1],[0,0,0,1]] singulär, Rang 9" / "n=5: X=diag(1,B,B), c=3, Rang 10" / "X_A=diag(B_0,C_0), G(C_0) det 64, rank 14"
/-
Konventionen (Formalisierungsentscheidungen, nicht im Bericht):
* Permanente: Laplace-Entwicklung nach der ersten Zeile (`permL`), auf Listen.
* Hesse-Matrix von perm_n in X: Eintrag ((a,b),(c,d)) = Permanente von X ohne Zeilen a,c und Spalten b,d,
  falls a≠c und b≠d, sonst 0 (Standardidentität ∂²perm/∂x_ab∂x_cd; in Lean NICHT aus Ableitungen hergeleitet).
* Gradient: G(a,b) = perm(X ohne Zeile a, Spalte b) = ∂perm/∂x_ab.
* Rang: Mathlib `Matrix.rank` über ℚ, bewiesen per Zertifikat (A·H·B = d·1, d·H = U·V), Gleichungen per `decide +kernel`.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Order.Ring.Rat

namespace C_T009d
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

/-- Permanente per Laplace-Entwicklung (Brennstoff = Zeilenzahl). -/
def permAux {α : Type} [Add α] [Mul α] [Zero α] [One α] : ℕ → List (List α) → α
  | 0, _ => 1
  | _, [] => 1
  | k+1, (r :: rs) =>
    ((List.range r.length).map (fun j => r.getD j 0 * permAux k (rs.map (fun row => row.eraseIdx j)))).foldr (· + ·) 0
def permL {α : Type} [Add α] [Mul α] [Zero α] [One α] (X : List (List α)) : α := permAux X.length X

def delRC {α : Type} (X : List (List α)) (rows cols : List ℕ) : List (List α) :=
  ((X.zipIdx.filter (fun p => !(rows.contains p.2))).map (fun p =>
    (p.1.zipIdx.filter (fun q => !(cols.contains q.2))).map (·.1)))

def gradL {α : Type} [Add α] [Mul α] [Zero α] [One α] (X : List (List α)) : List (List α) :=
  (List.range X.length).map fun a => (List.range X.length).map fun b => permL (delRC X [a] [b])

def hessL (X : List (List ℤ)) : List (List ℤ) :=
  let n := X.length
  (List.range (n*n)).map fun p => (List.range (n*n)).map fun q =>
    if p / n != q / n && p % n != q % n then permL (delRC X [p / n, q / n] [p % n, q % n]) else 0

def ofL (m n : ℕ) (L : List (List ℤ)) : Matrix (Fin m) (Fin n) ℤ :=
  Matrix.of fun i j => (L.getD i.val []).getD j.val 0

/-- singulär: perm = 0 und alle ersten Ableitungen 0 -/
def singular (X : List (List ℤ)) : Prop :=
  permL X = 0 ∧ ∀ row ∈ gradL X, ∀ x ∈ row, x = 0
instance (X : List (List ℤ)) : Decidable (singular X) := by unfold singular; infer_instance

/-- Anzahl der Zusammenhangskomponenten des bipartiten Trägergraphen (nur nicht-isolierte Knoten);
Knoten 0..n-1 Zeilen, n..2n-1 Spalten; Min-Label-Propagation mit 2n Runden. -/
def nbrs (X : List (List ℤ)) (v : ℕ) : List ℕ :=
  let n := X.length
  if v < n then (List.range n).filter (fun j => (X.getD v []).getD j 0 != 0) |>.map (· + n)
  else (List.range n).filter (fun i => (X.getD i []).getD (v - n) 0 != 0)
def propagate (X : List (List ℤ)) (lab : List ℕ) : List ℕ :=
  (List.range lab.length).map fun v => (nbrs X v).foldr (fun u acc => min acc (lab.getD u v)) (lab.getD v v)
def labels (X : List (List ℤ)) : ℕ → List ℕ
  | 0 => List.range (2 * X.length)
  | k+1 => propagate X (labels X k)
def compCount (X : List (List ℤ)) : ℕ :=
  let lab := labels X (2 * X.length)
  ((List.range (2 * X.length)).filter (fun v => (nbrs X v) != [] && lab.getD v v == v)).length

/-! ## Gegenbeispiel Hilfsbehauptung (Z. 75-79) -/
def Xr : List (List ℤ) := [[1,1,1,0],[0,0,0,1],[0,0,0,1],[0,0,0,1]]
-- Xr: m=16 n=16 rank=9
def Xr_H : List (List ℤ) := [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0], [0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0], [0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]
def Xr_A : List (List ℤ) := [[0, 0, 0, 0, 1, -1, -1, 0, -1, 1, 1, 0, -1, 1, 1, 0], [0, 0, 0, 0, -1, 1, -1, 0, 1, -1, 1, 0, 1, -1, 1, 0], [0, 0, 0, 0, -1, -1, 1, 0, 1, 1, -1, 0, 1, 1, -1, 0], [0, 0, 0, 0, -1, 1, 1, 0, 1, -1, -1, 0, -1, 1, 1, 0], [0, 0, 0, 0, 1, -1, 1, 0, -1, 1, -1, 0, 1, -1, 1, 0], [0, 0, 0, 0, 1, 1, -1, 0, -1, -1, 1, 0, 1, 1, -1, 0], [0, 0, 0, 0, -1, 1, 1, 0, -1, 1, 1, 0, 1, -1, -1, 0], [0, 0, 0, 0, 1, -1, 1, 0, 1, -1, 1, 0, -1, 1, -1, 0], [0, 0, 0, 0, 1, 1, -1, 0, 1, 1, -1, 0, -1, -1, 1, 0]]
def Xr_B : List (List ℤ) := [[0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 0, 0], [0, 1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0]]
def Xr_U : List (List ℤ) := [[0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [4, 0, 0, 0, 0, 0, 0, 0, 0], [0, 4, 0, 0, 0, 0, 0, 0, 0], [0, 0, 4, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 4, 0, 0, 0, 0, 0], [0, 0, 0, 0, 4, 0, 0, 0, 0], [0, 0, 0, 0, 0, 4, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 4, 0, 0], [0, 0, 0, 0, 0, 0, 0, 4, 0], [0, 0, 0, 0, 0, 0, 0, 0, 4], [0, 0, 0, 0, 0, 0, 0, 0, 0]]
def Xr_V : List (List ℤ) := [[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0], [0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0], [0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0], [0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0], [0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0]]
def Xr_d : ℤ := 4
theorem Xr_H_eq : Xr_H = hessL Xr := by decide +kernel
theorem Xr_sing : singular Xr := by decide +kernel
theorem Xr_c : compCount Xr = 2 := by decide +kernel
/-- ∂²perm/∂x₂₁∂x₃₂ = 1 (0-basiert): Hesse-Matrix verschwindet nicht. -/
theorem Xr_entry : ((hessL Xr).getD (2*4+1) []).getD (3*4+2) 0 = 1 := by decide +kernel
theorem Xr_rank : ((ofL 16 16 (hessL Xr)).map (Int.cast : ℤ → ℚ)).rank = 9 := by
  rw [← Xr_H_eq]
  exact rank_cert (ofL 16 16 Xr_H) (ofL 9 16 Xr_A) (ofL 16 9 Xr_B) (ofL 16 9 Xr_U) (ofL 9 16 Xr_V) Xr_d
    (by decide) (by decide +kernel) (by decide +kernel)

end C_T009d

#print axioms C_T009d.Xr_H_eq
#print axioms C_T009d.Xr_sing
#print axioms C_T009d.Xr_c
#print axioms C_T009d.Xr_entry
#print axioms C_T009d.Xr_rank
#print axioms C_T009d.rank_cert
