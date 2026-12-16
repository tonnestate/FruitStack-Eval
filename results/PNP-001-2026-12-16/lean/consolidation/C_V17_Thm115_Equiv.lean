-- V17 Thm 11.5 (amortisierte Teleskopierung): Prämisse w_i + Ψ_{i+1} − Ψ_i ≤ Q(u_i − u_{i+1}).
-- Satz: (a) Prämisse ⇒ Σ w ≤ Ψ_0 + Q·u_0 (mit Ψ, u ≥ 0);
--       (b) Umkehrung: jede Laufzeit Σ w ≤ B erfüllt die Prämisse mit Q = 0, u ≡ 0,
--           Ψ_i := Restarbeit Σ_{j≥i} w_j, Ψ_0 ≤ B.
-- Folge: Thm 11.5 charakterisiert polynomiale Arbeit vollständig; der Beweisgehalt liegt allein in (Ψ,u).
import Mathlib

namespace V17Thm115

open Finset

/-- (a) Teleskopierung über ℤ. -/
theorem telescope_bound (T : ℕ) (w Ψ u : ℕ → ℤ) (Q : ℤ)
    (h : ∀ i < T, w i + Ψ (i+1) - Ψ i ≤ Q * (u i - u (i+1)))
    (hΨ : 0 ≤ Ψ T) (hu : 0 ≤ u T) (hQ : 0 ≤ Q) :
    ∑ i ∈ range T, w i ≤ Ψ 0 + Q * u 0 := by
  have key : ∀ t ≤ T, ∑ i ∈ range t, w i + Ψ t ≤ Ψ 0 + Q * (u 0 - u t) := by
    intro t ht
    induction t with
    | zero => simp
    | succ t ih =>
      have := ih (by omega)
      have ht' := h t (by omega)
      rw [sum_range_succ]
      nlinarith
  have := key T le_rfl
  nlinarith

/-- Restarbeit. -/
def rest (T : ℕ) (w : ℕ → ℤ) (i : ℕ) : ℤ := ∑ j ∈ Ico i T, w j

/-- (b) Umkehrung: Prämisse gilt mit Q = 0 und Ψ = Restarbeit, und Ψ_0 = Gesamtarbeit. -/
theorem premise_of_any_run (T : ℕ) (w : ℕ → ℤ) :
    (∀ i < T, w i + rest T w (i+1) - rest T w i ≤ 0 * (0 - 0)) ∧
    rest T w 0 = ∑ i ∈ range T, w i := by
  refine ⟨fun i hi => ?_, by simp [rest, ← Nat.Ico_zero_eq_range]⟩
  have : rest T w i = w i + rest T w (i+1) := by
    unfold rest
    rw [sum_eq_sum_Ico_succ_bot hi]
  simp [this]

end V17Thm115

#print axioms V17Thm115.telescope_bound
#print axioms V17Thm115.premise_of_any_run
