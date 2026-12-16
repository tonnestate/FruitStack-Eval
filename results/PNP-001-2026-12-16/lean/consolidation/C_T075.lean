-- T75-ofa-literature-composition-2026-11-28.md, Z. 27: "1-dim Automat μ(x,y)=2xy auf DAG mit h Knoten: Wert > 2^h Bit (10588 Bit bei h=12, Baumgröße 8191); arithmetische Kosten h, Bit-Kosten exponentiell"
/-
DAG-Kette v_0 = x, v_{i+1} = μ(v_i, v_i) = 2·v_i²: allgemein v_h = 2^{2^h−1}·x^{2^h} (für jedes x ∈ ℕ), Baumgröße der Entfaltung 2^{h+1}−1.
Für x ≥ 1 ist die Bitlänge ≥ 2^h (v_h ≥ 2^{2^h−1}). Die Zahl 10588 setzt einen Startwert voraus, den der Bericht nicht nennt;
mit x = 3 (Rekonstruktion) gilt 2^10587 ≤ v_12 < 2^10588, also genau 10588 Bit.
-/

import Mathlib.Tactic.Ring

namespace C_T075

def v (x : ℕ) : ℕ → ℕ
  | 0 => x
  | i+1 => 2 * v x i * v x i
theorem closed_form (x h : ℕ) : v x h * 2 = 2 ^ (2 ^ h) * x ^ (2 ^ h) := by
  induction h with
  | zero => simp [v, mul_comm]
  | succ h ih =>
    have : v x (h+1) * 2 = (v x h * 2) * (v x h * 2) := by simp only [v]; ring
    rw [this, ih, pow_succ 2 h, pow_mul, pow_mul]; ring
theorem tree_size : 2 ^ (12 + 1) - 1 = 8191 := by decide
theorem bits_h12_x3 : 2 ^ 10587 ≤ v 3 12 ∧ v 3 12 < 2 ^ 10588 := by decide +kernel
theorem at_least_2h_bits (x h : ℕ) (hx : 1 ≤ x) : 2 ^ (2 ^ h) ≤ v x h * 2 := by
  rw [closed_form]
  exact Nat.le_mul_of_pos_right _ (Nat.pow_pos hx)

end C_T075

#print axioms C_T075.closed_form
#print axioms C_T075.tree_size
#print axioms C_T075.bits_h12_x3
#print axioms C_T075.at_least_2h_bits
