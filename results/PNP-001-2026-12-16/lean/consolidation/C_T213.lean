-- T213-overlap-order-rank-degree-communication-bounds-2026-12-01.md, Z. 12: „Fano: k_min^ℚ = 2 (rank 7/8 at k=1, 8/8 at k=2); GF(3)-blind: k = 1. Over F₂, Fano has k_min = 1“ (Ordnung-k-Überlappungszeuge: 1_A im Spann der Produkte von ≤ k Indikatoren f_i der Fehlermengen E_i auf A)
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T213

def fano : List (Fin 7 × Fin 7 × Fin 7) := [(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
def lsum (x : Fin 7 → Bool) (i : Fin 7) : ℕ :=
  let l := fano.getD i (0,0,0); (x l.1).toNat + (x l.2.1).toNat + (x l.2.2).toNat
def inA (x : Fin 7 → Bool) : Bool := (List.finRange 7).all fun i => lsum x i % 2 == 1
def fb (x : Fin 7 → Bool) (i : Fin 7) : Bool := lsum x i != 1
/-- p_i = Indikator der Geraden i: in A, verletzt genau Klausel i. -/
def p (i : Fin 7) : Fin 7 → Bool := fun v =>
  let l := fano.getD i (0,0,0); v == l.1 || v == l.2.1 || v == l.2.2
def one : Fin 7 → Bool := fun _ => true

theorem p_in_A : ∀ i, inA (p i) = true := by decide
theorem p_delta : ∀ i j, fb (p i) j = decide (i = j) := by decide
theorem one_in_A : inA one = true ∧ ∀ j, fb one j = true := by decide

def fq (x : Fin 7 → Bool) (j : Fin 7) : ℚ := if fb x j then 1 else 0

/-- Ordnung 1, Rang 7: die f_i sind auf A linear unabhängig über Q. -/
theorem rank7 (c : Fin 7 → ℚ) (h : ∀ x, inA x = true → ∑ j, c j * fq x j = 0) : c = 0 := by
  funext i
  have := h (p i) (p_in_A i)
  simpa [fq, p_delta, Finset.sum_ite_eq] using this
/-- Ordnung 1 reicht über Q nicht: 1_A liegt nicht im Spann der f_i (Rang wächst auf 8). -/
theorem order1_fails (c : Fin 7 → ℚ) : ¬ ∀ x, inA x = true → ∑ j, c j * fq x j = 1 := by
  intro h
  have hc : ∀ i, c i = 1 := fun i => by
    have := h (p i) (p_in_A i); simpa [fq, p_delta, Finset.sum_ite_eq] using this
  have h1 := h one one_in_A.1
  norm_num [fq, one_in_A.2, hc, Finset.sum_const] at h1
/-- Ordnung 2 reicht über Q: 1_A = Σ f_i − 6 f_0 f_1 auf A (f_0 f_1 = Indikator von 1111111). -/
theorem order2_witness : ∀ x, inA x = true →
    ((List.finRange 7).map fun j => (fb x j).toNat).sum = 1 + 6 * ((fb x 0 && fb x 1).toNat) := by decide +kernel
/-- Über F_2 reicht Ordnung 1: Σ f_i ≡ 1 (mod 2) auf A (1 bzw. 7 verletzte Klauseln). -/
theorem order1_F2 : ∀ x, inA x = true →
    ((List.finRange 7).map fun j => (fb x j).toNat).sum % 2 = 1 := by decide +kernel

/-! GF(3)-blinde Eigentümerinstanz (Klauseln aus checks/T213/kmin.py, a..f = 0..5): Ordnung 1 reicht,
    denn E_{aef} = A, also 1_A = f_{aef}. -/
def CE : List (Fin 6 × Fin 6 × Fin 6) := [(0,4,5),(1,2,5),(1,3,5),(2,3,4),(2,3,5)]
def csum (x : Fin 6 → Bool) (c : Fin 6 × Fin 6 × Fin 6) : ℕ := (x c.1).toNat + (x c.2.1).toNat + (x c.2.2).toNat
def inA6 (x : Fin 6 → Bool) : Bool := CE.all fun c => csum x c % 2 == 1
theorem blind_A_card : (Finset.univ.filter fun x => inA6 x = true).card = 2 := by decide
theorem blind_order1 : ∀ x, inA6 x = true → csum x (0,4,5) ≠ 1 := by decide

end C_T213
#print axioms C_T213.p_in_A
#print axioms C_T213.p_delta
#print axioms C_T213.rank7
#print axioms C_T213.order1_fails
#print axioms C_T213.order2_witness
#print axioms C_T213.order1_F2
#print axioms C_T213.blind_A_card
#print axioms C_T213.blind_order1
