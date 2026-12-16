-- T199-joint-matrix-reduction-exact-one-F3-2026-12-01.md, Z. 16–19: „Fano: parity-feasible assignments have 1 violated clause (7 assignments) or 7 violated clauses (1 assignment); min E = 4 on the parity space“; „Counterexample a+e+f = … : integer solution (−1,0,0,0,1,1), no Boolean solution. No linear certificate over any field exists“; „Exact-One ⟺ Ax ≡ 1 (mod 3) on {0,1}^N“; „z = x + 1: Positive 1-in-3 ⟺ ∃ z ∈ {±1}^N: Az = 1 over F_3 (A1 = 0, three occurrences per row)“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T199

/-! ### Fano (Geraden von PG(2,2) wie in checks/T199/contraction.py) -/
def fano : List (Fin 7 × Fin 7 × Fin 7) := [(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
def lsum (x : Fin 7 → Bool) (l : Fin 7 × Fin 7 × Fin 7) : ℕ := (x l.1).toNat + (x l.2.1).toNat + (x l.2.2).toNat
def parity (x : Fin 7 → Bool) : Bool := fano.all fun l => lsum x l % 2 == 1
def viol (x : Fin 7 → Bool) : ℕ := (fano.filter fun l => lsum x l != 1).length
/-- E = Σ_j (Σ_{v∈j} x_v − 1)² (Annahme: quadratische Residuenenergie; Definition nicht im Wortlaut). -/
def energy (x : Fin 7 → Bool) : ℕ := (fano.map fun l => (lsum x l - 1) ^ 2).sum

theorem fano_parity_card : (Finset.univ.filter fun x => parity x = true).card = 8 := by decide +kernel
theorem fano_viol1 : (Finset.univ.filter fun x => parity x = true ∧ viol x = 1).card = 7 := by decide +kernel
theorem fano_viol7 : (Finset.univ.filter fun x => parity x = true ∧ viol x = 7).card = 1 := by decide +kernel
theorem fano_minE : (∀ x, parity x = true → 4 ≤ energy x) ∧ ∃ x, parity x = true ∧ energy x = 4 := by
  decide +kernel

/-! ### Gegenbeispiel (Klauseln aus checks/T199/contraction.py, a..f = 0..5) -/
def CE : List (Fin 6 × Fin 6 × Fin 6) := [(0,4,5),(1,2,5),(1,3,5),(2,3,4),(2,3,5)]
def xi : Fin 6 → ℤ := ![-1, 0, 0, 0, 1, 1]
theorem xi_solves : CE.all (fun c => xi c.1 + xi c.2.1 + xi c.2.2 == 1) = true := by decide
theorem no_boolean : ∀ x : Fin 6 → Bool,
    CE.any (fun c => (x c.1).toNat + (x c.2.1).toNat + (x c.2.2).toNat != 1) = true := by decide
/-- Kein lineares Zertifikat über irgendeinem kommutativen Ring R: Ist w eine Kombination der Zeilen mit
    wᵀA = 0, so folgt wᵀ1 = 0 (Auswertung an der Bild-Lösung von xi). -/
def Ainc (j : Fin 5) (v : Fin 6) : ℤ :=
  let c := CE.getD j (0,0,0); if v = c.1 ∨ v = c.2.1 ∨ v = c.2.2 then 1 else 0
theorem rows_at_xi : ∀ j, ∑ v, Ainc j v * xi v = 1 := by decide
theorem no_linear_certificate (R : Type) [CommRing R] (w : Fin 5 → R)
    (hw : ∀ v : Fin 6, ∑ j, w j * (Ainc j v : R) = 0) : ∑ j, w j = 0 := by
  have key : ∀ j, ∑ v, (Ainc j v : R) * (xi v : R) = 1 := by
    intro j; have := congrArg (Int.cast : ℤ → R) (rows_at_xi j); push_cast at this; exact this
  calc ∑ j, w j = ∑ j, w j * ∑ v, (Ainc j v : R) * (xi v : R) := by simp [key]
    _ = ∑ v, (∑ j, w j * (Ainc j v : R)) * (xi v : R) := by
        simp only [Finset.mul_sum, Finset.sum_mul]; rw [Finset.sum_comm]; congr 1; ext v; congr 1; ext j; ring
    _ = 0 := by simp [hw]

/-! ### Exact-One mod 3 und z = x + 1 -/
theorem exact_one_mod3 : ∀ a b c : Bool,
    (a.toNat + b.toNat + c.toNat = 1) ↔ ((a.toNat + b.toNat + c.toNat : ℕ) : ZMod 3) = 1 := by decide
theorem bool_iff_pm1 : ∀ x : ZMod 3, (x = 0 ∨ x = 1) ↔ (x + 1 = 1 ∨ x + 1 = -1) := by decide
/-- Zeile mit drei Einsen: A(x+1) = Ax + A1 = Ax über F_3 (A1 = 3 = 0). -/
theorem shift_row : ∀ a b c : ZMod 3, (a + 1) + (b + 1) + (c + 1) = a + b + c := by decide

end C_T199
#print axioms C_T199.fano_parity_card
#print axioms C_T199.fano_viol1
#print axioms C_T199.fano_viol7
#print axioms C_T199.fano_minE
#print axioms C_T199.xi_solves
#print axioms C_T199.no_boolean
#print axioms C_T199.rows_at_xi
#print axioms C_T199.no_linear_certificate
#print axioms C_T199.exact_one_mod3
#print axioms C_T199.bool_iff_pm1
#print axioms C_T199.shift_row
