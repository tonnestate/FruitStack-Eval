/-
R-Weg, abstrakter Hauptsatz (Owner 2026-12-05): Fortschritt nur auf ERREICHBAREN erfüllbaren Zuständen.
States σ, deterministic step, measure μ (e.g. dim S ≤ n). If every reachable satisfiable non-final state
steps to a satisfiable state with smaller μ, then from any satisfiable start a satisfiable final state is
reached within μ(s₀) steps. Witness lifting and bit costs are not modelled here (prose: §23.19 (D), Thm 11.5).
-/
import Mathlib.Logic.Function.Iterate
import Mathlib.Order.Basic

namespace R5

variable {σ : Type*} (step : σ → σ) (sat fin : σ → Prop) (μ : σ → ℕ)

/-- states reachable from s₀ -/
def Reach (s₀ s : σ) : Prop := ∃ k, step^[k] s₀ = s

/-- R5_reach: progress on every reachable satisfiable non-final state -/
def R5reach (s₀ : σ) : Prop :=
  ∀ s, Reach step s₀ s → sat s → ¬ fin s → sat (step s) ∧ μ (step s) < μ s

theorem reach_final (s₀ : σ) (h : R5reach step sat fin μ s₀) (hs : sat s₀) :
    ∃ k ≤ μ s₀, sat (step^[k] s₀) ∧ fin (step^[k] s₀) := by
  -- strengthen: for every reachable satisfiable s, a final state within μ s further steps
  suffices H : ∀ m, ∀ j, μ (step^[j] s₀) ≤ m → sat (step^[j] s₀) →
      ∃ k ≤ μ (step^[j] s₀), sat (step^[k + j] s₀) ∧ fin (step^[k + j] s₀) by
    simpa using H (μ s₀) 0 (by simp) (by simpa using hs)
  intro m
  induction m with
  | zero =>
    intro j hj hsj
    by_cases hf : fin (step^[j] s₀)
    · exact ⟨0, Nat.zero_le _, by simpa using hsj, by simpa using hf⟩
    · have := (h _ ⟨j, rfl⟩ hsj hf).2; omega
  | succ m ih =>
    intro j hj hsj
    by_cases hf : fin (step^[j] s₀)
    · exact ⟨0, Nat.zero_le _, by simpa using hsj, by simpa using hf⟩
    · obtain ⟨hs', hμ⟩ := h _ ⟨j, rfl⟩ hsj hf
      have e : step (step^[j] s₀) = step^[j + 1] s₀ := by
        rw [Function.iterate_succ_apply']
      rw [e] at hs' hμ
      obtain ⟨k, hk, h1, h2⟩ := ih (j + 1) (by omega) hs'
      refine ⟨k + 1, by omega, ?_, ?_⟩
      · rwa [show k + 1 + j = k + (j + 1) by omega]
      · rwa [show k + 1 + j = k + (j + 1) by omega]

end R5

#print axioms R5.reach_final
