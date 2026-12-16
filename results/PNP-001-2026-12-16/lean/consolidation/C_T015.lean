-- T15-cubic-bound-audit-2026-11-17.md, Z. 22-23: "K(n,h)=Σ_{a+b=h+1} C(n,a)C(n−1,b)C(h,b); = Entwicklung für n ≤ 5; K ≤ 2^h C(2n−1,h+1); K=0 genau für h+1>2n−1 (n ≤ 7)"
/-
K(n,h) := [H^{h+1} U^{n−1} V^{n−1}] (H+U)^n (H+V)^{n−1} (U+V)^h (checks/t15/polar_count.py, Docstring).
„Entwicklung“ hier unabhängig als Dreifachsumme über die Exponenten der drei Faktoren formalisiert
(i H's aus (H+U)^n, j H's aus (H+V)^{n−1}, k U's aus (U+V)^h).
Geprüft per decide: Gleichheit für n ≤ 5, h < 2n (wie im Skript); Schranke K ≤ 2^h C(2n−1,h+1) für n ≤ 7, h ≤ 2n+5;
„K = 0 genau dann, wenn h+1 > 2n−1“ (beide Richtungen) für 1 ≤ n ≤ 7, h ≤ 2n+5.
(Das Skript prüfte die Schranke nur n ≤ 5 und die Nullstellen nur in Richtung „⇐“.)
-/
import Mathlib.Data.Nat.Choose.Basic

namespace C_T015

def K (n h : ℕ) : ℕ :=
  ((List.range (h + 2)).map fun a => Nat.choose n a * Nat.choose (n - 1) (h + 1 - a) * Nat.choose h (h + 1 - a)).sum

/-- Koeffizient von H^A U^B V^C in (H+U)^n (H+V)^m (U+V)^h als Dreifachsumme -/
def expCoeff (n m h A B C : ℕ) : ℕ :=
  ((List.range (n + 1)).map fun i => ((List.range (m + 1)).map fun j => ((List.range (h + 1)).map fun k =>
    if i + j = A ∧ (n - i) + k = B ∧ (m - j) + (h - k) = C then
      Nat.choose n i * Nat.choose m j * Nat.choose h k else 0).sum).sum).sum

theorem K_eq_expansion : ∀ n ∈ List.range 6, ∀ h < 2 * n,
    K n h = expCoeff n (n - 1) h (h + 1) (n - 1) (n - 1) := by decide +kernel

theorem K_bound : ∀ n ∈ List.range 8, 1 ≤ n → ∀ h < 2 * n + 6, K n h ≤ 2 ^ h * Nat.choose (2 * n - 1) (h + 1) := by
  decide +kernel

theorem K_zero_iff : ∀ n ∈ List.range 8, 1 ≤ n → ∀ h < 2 * n + 6, (K n h = 0 ↔ h + 1 > 2 * n - 1) := by
  decide +kernel

end C_T015

#print axioms C_T015.K_eq_expansion
#print axioms C_T015.K_bound
#print axioms C_T015.K_zero_iff
