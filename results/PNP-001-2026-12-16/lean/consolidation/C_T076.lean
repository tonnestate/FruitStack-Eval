-- T76-ofa-rsc-recursive-compression-2026-11-28.md, Z. 15, 35, 36, 37, 124/152: "§2d Hadamard-Quadrierung von 1·1ᵀ+uvᵀ hat Rang 2^k+1" / "§5A W(1,2,3,4,8,16)=1,4,10,16,64,256 (W(2^m)=r²)" / "§5B L_b(2^k)=2N²-N" / "§5C swap und Transvektion: beide Rang 2, M+I verschiedene Kerne" / "§11b N_k ≤ B^k WIDERLEGT (d=5,k=2: N_2=2B(B-1)>B² für B>2)"
/-
§2d: konkret u = v = (0,1,…,5), k = 1, 2: Matrix ((1+u_i v_j)^{2^k}) hat Rang 2^k+1 = 3 bzw. 5 über ℚ (Zertifikat).
     Allgemeine (generische) u, v und alle k NICHT formalisiert.
§5A: W per DP über alle Baumformen (= min, nicht nur Greedy); Werte und geschlossene Form für n ≤ 64.
§5B: allgemein (alle k); „N=3 gibt 18“ und „verifiziert auf allen Eingaben“ NICHT formalisiert (Konstruktion nicht im Bericht).
§5C: über F2 und „kein gemeinsamer Eigenvektor“ über jedem Körper.
§11b: allgemein für alle B > 2.
-/
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

namespace C_T076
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

/-! §5A: W(r) = min Σ 2^{d_i} über Binärbäume mit r Blättern (Einheitsgewichte): W(1)=1, W(r) = min_{a+b=r} 2(W(a)+W(b)) -/
def Wlist : ℕ → List ℕ
  | 0 => [1]
  | k+1 => let L := Wlist k
      let r := k + 2
      L ++ [((List.range (r - 1)).map fun i => 2 * (L.getD i 0 + L.getD (r - 2 - i) 0)).foldr min (2 ^ 64)]
def W (r : ℕ) : ℕ := (Wlist 70).getD (r - 1) 0
theorem W_values : [W 1, W 2, W 3, W 4, W 8, W 16] = [1, 4, 10, 16, 64, 256] := by decide +kernel
/-- W(n) = 4^l + 3k·2^l = n² + k·2^l − k² für n = 2^l + k, 0 ≤ k < 2^l (geprüft n ≤ 64) -/
theorem W_formula : ∀ l ∈ List.range 6, ∀ k < 2 ^ l,
    W (2 ^ l + k) = 4 ^ l + 3 * k * 2 ^ l ∧ W (2 ^ l + k) + k ^ 2 = (2 ^ l + k) ^ 2 + k * 2 ^ l := by decide +kernel

/-! §5B: L_b(1) = 1, L_b(N) = 4 L_b(N/2) + N ⇒ L_b(2^k) = 2N² − N (allgemein) -/
def Lb : ℕ → ℕ
  | 0 => 1
  | k+1 => 4 * Lb k + 2 ^ (k + 1)
theorem Lb_closed (k : ℕ) : Lb k + 2 ^ k = 2 * (2 ^ k) ^ 2 := by
  induction k with
  | zero => simp [Lb]
  | succ k ih =>
    have e : Lb (k+1) = 4 * Lb k + 2 ^ (k+1) := rfl
    rw [e, pow_succ]; nlinarith [ih]

/-! §5C: Swap und Transvektion über F2 -/
def S2 : Matrix (Fin 2) (Fin 2) (ZMod 2) := !![0, 1; 1, 0]
def T2 : Matrix (Fin 2) (Fin 2) (ZMod 2) := !![1, 1; 0, 1]
theorem both_invertible : S2.det = 1 ∧ T2.det = 1 := by
  refine ⟨?_, ?_⟩ <;> simp [S2, T2, Matrix.det_fin_two_of] <;> decide
theorem kernels : (∀ v : Fin 2 → ZMod 2, (S2 + 1).mulVec v = 0 ↔ v = 0 ∨ v = ![1, 1]) ∧
    (∀ v : Fin 2 → ZMod 2, (T2 + 1).mulVec v = 0 ↔ v = 0 ∨ v = ![1, 0]) := by decide +kernel
/-- kein gemeinsamer Eigenvektor über JEDEM Körper K (Einträge 0/1 als Elemente von K) -/
theorem no_common_eigenvector {K : Type} [Field K] (v : Fin 2 → K) (l m : K)
    (hS : v 1 = l * v 0 ∧ v 0 = l * v 1) (hT : v 0 + v 1 = m * v 0 ∧ v 1 = m * v 1) : v = 0 := by
  have h1 : v 1 = 0 := by
    by_contra h
    have h' : (m - 1) * v 1 = 0 := by linear_combination -hT.2
    have hm : m = 1 := by
      rcases mul_eq_zero.mp h' with h'' | h''
      · linear_combination h''
      · exact absurd h'' h
    rw [hm] at hT
    exact h (by linear_combination hT.1)
  have h0 : v 0 = 0 := by rw [hS.2, h1, mul_zero]
  ext i; fin_cases i <;> simp [h0, h1]
/-- erzeugte Gruppe hat 6 Elemente (S3) -/
def gens : List (Matrix (Fin 2) (Fin 2) (ZMod 2)) := [1, S2, T2, S2 * T2, T2 * S2, S2 * T2 * S2]
theorem generates_S3 : gens.Nodup ∧ ∀ A ∈ gens, S2 * A ∈ gens ∧ T2 * A ∈ gens := by decide +kernel

/-! §11b: N_k = C(B,k)·C(d−1,k−1) ≤ B^k ist falsch (d=5, k=2): N_2 = 4·C(B,2) = 2B(B−1) > B² für B > 2;
korrekt C(B,k) ≤ B^k/k! -/
theorem Nk_d5_k2 (B : ℕ) : Nat.choose B 2 * Nat.choose 4 1 = B * (B - 1) * 2 := by
  rw [Nat.choose_two_right, Nat.choose_one_right]
  obtain ⟨c, hc⟩ := (Nat.even_mul_pred_self B).two_dvd
  rw [hc]; omega
theorem Nk_refuted (B : ℕ) (hB : 2 < B) : B ^ 2 < Nat.choose B 2 * Nat.choose 4 1 := by
  rw [Nk_d5_k2]
  obtain ⟨c, rfl⟩ : ∃ c, B = c + 3 := ⟨B - 3, by omega⟩
  rw [show c + 3 - 1 = c + 2 by omega]; nlinarith
theorem choose_le (B k : ℕ) : (Nat.choose B k : ℚ) ≤ (B ^ k : ℚ) / k.factorial := Nat.choose_le_pow_div k B
-- §2d (Hadamard-Quadrierung): siehe C_T076b.lean

end C_T076

#print axioms C_T076.W_values
#print axioms C_T076.W_formula
#print axioms C_T076.Lb_closed
#print axioms C_T076.both_invertible
#print axioms C_T076.kernels
#print axioms C_T076.no_common_eigenvector
#print axioms C_T076.generates_S3
#print axioms C_T076.Nk_d5_k2
#print axioms C_T076.Nk_refuted
#print axioms C_T076.choose_le
