-- T76-ofa-rsc-recursive-compression-2026-11-28.md, Z. 15 (§2d): "Hadamard-Quadrierung von 1·1ᵀ+uvᵀ hat Rang 2^k+1 (kein Kollaps)"
/-
Formalisiert nur die konkreten Instanzen u = v = (0,1,…,5), k = 1, 2: die 6×6-Matrix ((1+u_i v_j)^{2^k}) (k-fache
Hadamard-Quadrierung von 1·1ᵀ+uvᵀ) hat über ℚ Rang 2^k+1 = 3 bzw. 5 (Mathlib `Matrix.rank`, per Zertifikat).
Die allgemeine Aussage (alle k, alle u, v) ist nicht formalisiert.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Order.Ring.Rat

namespace C_T076b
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

def hadM (k : ℕ) : List (List ℤ) :=
  (List.range 6).map fun (i : ℕ) => (List.range 6).map fun (j : ℕ) => (1 + (i : ℤ) * (j : ℤ)) ^ (2 ^ k)

-- H1: m=6 n=6 rank=3
def H1_H : List (List ℤ) := [[1, 1, 1, 1, 1, 1], [1, 4, 9, 16, 25, 36], [1, 9, 25, 49, 81, 121], [1, 16, 49, 100, 169, 256], [1, 25, 81, 169, 289, 441], [1, 36, 121, 256, 441, 676]]
def H1_A : List (List ℤ) := [[19, -16, 5, 0, 0, 0], [-16, 24, -8, 0, 0, 0], [5, -8, 3, 0, 0, 0]]
def H1_B : List (List ℤ) := [[1, 0, 0], [0, 1, 0], [0, 0, 1], [0, 0, 0], [0, 0, 0], [0, 0, 0]]
def H1_U : List (List ℤ) := [[8, 0, 0], [0, 8, 0], [0, 0, 8], [8, -24, 24], [24, -64, 48], [48, -120, 80]]
def H1_V : List (List ℤ) := [[1, 1, 1, 1, 1, 1], [1, 4, 9, 16, 25, 36], [1, 9, 25, 49, 81, 121]]
def H1_d : ℤ := 8
-- H2: m=6 n=6 rank=5
def H2_H : List (List ℤ) := [[1, 1, 1, 1, 1, 1], [1, 16, 81, 256, 625, 1296], [1, 81, 625, 2401, 6561, 14641], [1, 256, 2401, 10000, 28561, 65536], [1, 625, 6561, 28561, 83521, 194481], [1, 1296, 14641, 65536, 194481, 456976]]
def H2_A : List (List ℤ) := [[8587, -11404, 10146, -4804, 931, 0], [-11404, 26680, -24960, 12040, -2356, 0], [10146, -24960, 24444, -12000, 2370, 0], [-4804, 12040, -12000, 5944, -1180, 0], [931, -2356, 2370, -1180, 235, 0]]
def H2_B : List (List ℤ) := [[1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [0, 0, 0, 0, 1], [0, 0, 0, 0, 0]]
def H2_U : List (List ℤ) := [[3456, 0, 0, 0, 0], [0, 3456, 0, 0, 0], [0, 0, 3456, 0, 0], [0, 0, 0, 3456, 0], [0, 0, 0, 0, 3456], [3456, -17280, 34560, -34560, 17280]]
def H2_V : List (List ℤ) := [[1, 1, 1, 1, 1, 1], [1, 16, 81, 256, 625, 1296], [1, 81, 625, 2401, 6561, 14641], [1, 256, 2401, 10000, 28561, 65536], [1, 625, 6561, 28561, 83521, 194481]]
def H2_d : ℤ := 3456

theorem H1_eq : H1_H = hadM 1 := by decide +kernel
theorem H2_eq : H2_H = hadM 2 := by decide +kernel

theorem hadamard_k1_rank : ((ofL 6 6 (hadM 1)).map (Int.cast : ℤ → ℚ)).rank = 2 ^ 1 + 1 := by
  rw [← H1_eq]
  exact rank_cert (ofL 6 6 H1_H) (ofL 3 6 H1_A) (ofL 6 3 H1_B) (ofL 6 3 H1_U) (ofL 3 6 H1_V) H1_d
    (by decide) (by decide +kernel) (by decide +kernel)

theorem hadamard_k2_rank : ((ofL 6 6 (hadM 2)).map (Int.cast : ℤ → ℚ)).rank = 2 ^ 2 + 1 := by
  rw [← H2_eq]
  exact rank_cert (ofL 6 6 H2_H) (ofL 5 6 H2_A) (ofL 6 5 H2_B) (ofL 6 5 H2_U) (ofL 5 6 H2_V) H2_d
    (by decide) (by decide +kernel) (by decide +kernel)

end C_T076b

#print axioms C_T076b.rank_cert
#print axioms C_T076b.hadamard_k1_rank
#print axioms C_T076b.hadamard_k2_rank
