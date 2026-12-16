-- T38-observable-spaces-exact-abstraction-2026-11-17.md, Z. 69-72, 109-110: "X={0,1,2,3}, δ: 0↦1,1↦1,2↦3,3↦3, F=[x=3], h verschmilzt 1 und 2: abstraktes System hat Pfad h(0)→{1,2}→3 (accept), konkret verwirft" / "F∘δ⊕F=x_0x_1⋯x_{n−2} (Grad n−1)"
/-
(1) Gegenbeispiel explizit, Klassen von h: {0}↦0, {1,2}↦1, {3}↦2; existentieller Quotient: y →' y' gdw ∃x, h x = y ∧ h(δ x) = y'.
(2) Binärzähler auf n Bits (x_0 = LSB), δ(x) = x+1 mod 2^n, F = oberstes Bit x_{n−1}:
    F(δ x) ⊕ F(x) = x_0 ∧ … ∧ x_{n−2}; per decide für 2 ≤ n ≤ 10 (allgemeines n NICHT formalisiert).
    Grad n−1: das Monom x_0⋯x_{n−2} hat Grad n−1 (trivial, nicht weiter formalisiert).
-/
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fin.Basic
import Mathlib.Logic.Function.Iterate

namespace C_T038

def δ : Fin 4 → Fin 4 := ![1, 1, 3, 3]
def acc (x : Fin 4) : Bool := x == 3
def h : Fin 4 → Fin 3 := ![0, 1, 1, 2]
def absStep (y y' : Fin 3) : Bool := (List.finRange 4).any fun x => h x == y && h (δ x) == y'

/-- konkret: 0 erreicht 3 nie (verwirft) -/
theorem concrete_rejects : ∀ k : ℕ, δ^[k] 0 ≠ 3 := by
  have h01 : ∀ k : ℕ, δ^[k] 0 = 0 ∨ δ^[k] 0 = 1 := by
    intro k; induction k with
    | zero => simp
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      rcases ih with h | h <;> rw [h] <;> decide
  intro k; rcases h01 k with h | h <;> rw [h] <;> decide
/-- abstrakt: Pfad h(0) → {1,2} → 3 (akzeptierend) -/
theorem abstract_accepts : absStep (h 0) 1 = true ∧ absStep 1 (h 3) = true ∧ acc 3 = true := by decide

def topBit (n x : ℕ) : Bool := Nat.testBit x (n - 1)
def counterIdentity (n : ℕ) : Bool :=
  (List.range (2 ^ n)).all fun x =>
    (topBit n ((x + 1) % 2 ^ n) != topBit n x) == ((List.range (n - 1)).all fun i => Nat.testBit x i)
theorem counter_xor : ∀ n ∈ List.range 11, 2 ≤ n → counterIdentity n = true := by decide +kernel

end C_T038

#print axioms C_T038.concrete_rejects
#print axioms C_T038.abstract_accepts
#print axioms C_T038.counter_xor
