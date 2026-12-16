-- theory/T145-subspace-rules-verification-demand-driven-2026-11-29.md Z.13-15 (§1): "h_U=∏_{u∈Basis}(1+u) basisunabhängig (R2: h_U²=h_U); x_ax_b=h_{⟨1+x_a,1+x_b⟩}; 21 Klauseln ⇒ 18 distinkte 2-dim Unterräume".
-- Formalisiert (Boolesche Funktionen über F₂, punktweise): h_U(x) = [alle Basiselemente verschwinden in x]; daher hängt h_U
-- nur vom Spann ab (jedes Element des Spanns verschwindet dann ebenfalls, und umgekehrt bei gleichem Spann), h_U² = h_U,
-- x_a x_b = (1+(1+x_a))(1+(1+x_b)). NICHT formalisiert: die Instanz mit 21 Klauseln / 18 Unterräumen.
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

namespace C_T145

lemma one_add : ∀ u : ZMod 2, 1 + u = if u = 0 then 1 else 0 := by decide

theorem h_indicator {k : ℕ} (u : Fin k → ZMod 2) : ∏ i, (1 + u i) = if ∀ i, u i = 0 then 1 else 0 := by
  simp only [one_add]
  split_ifs with h
  · exact Finset.prod_eq_one (fun i _ => if_pos (h i))
  · push_neg at h; obtain ⟨i, hi⟩ := h; exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

/-- Basisunabhängigkeit: sind die u'_j Linearkombinationen der u_i und umgekehrt (gleicher Spann, punktweise
    ausgewertet), so stimmen h_U und h_U' überein. -/
theorem basis_indep {k l : ℕ} (u : Fin k → ZMod 2) (u' : Fin l → ZMod 2)
    (C : Fin l → Fin k → ZMod 2) (D : Fin k → Fin l → ZMod 2)
    (hC : ∀ j, u' j = ∑ i, C j i * u i) (hD : ∀ i, u i = ∑ j, D i j * u' j) :
    ∏ i, (1 + u i) = ∏ j, (1 + u' j) := by
  rw [h_indicator, h_indicator]
  have h1 : (∀ i, u i = 0) → ∀ j, u' j = 0 := fun h j => by simp [hC j, h]
  have h2 : (∀ j, u' j = 0) → ∀ i, u i = 0 := fun h i => by simp [hD i, h]
  by_cases h : ∀ i, u i = 0
  · rw [if_pos h, if_pos (h1 h)]
  · rw [if_neg h, if_neg (fun h' => h (h2 h'))]

theorem idempotent {k : ℕ} (u : Fin k → ZMod 2) : (∏ i, (1 + u i)) ^ 2 = ∏ i, (1 + u i) := by
  rw [h_indicator]; split_ifs <;> simp

theorem xaxb {R : Type} [CommRing R] (h2 : (2 : R) = 0) (xa xb : R) :
    xa * xb = (1 + (1 + xa)) * (1 + (1 + xb)) := by
  linear_combination (-(2 + xa + xb)) * h2

end C_T145

#print axioms C_T145.h_indicator
#print axioms C_T145.basis_indep
#print axioms C_T145.idempotent
#print axioms C_T145.xaxb
