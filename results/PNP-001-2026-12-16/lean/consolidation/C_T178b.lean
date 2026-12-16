-- theory/T178-temporal-activation-rank-normalisation-2026-11-30.md Z.23: "Binary search. After a passing check, B is monotone at every (j,t) because the ∀ ranges over all pairs. So binary search over [0,H] finds ρ_u(j) with O(log H) = O(n³) evaluations of B."
-- Formalisiert allgemein: B : ℕ → Bool monoton (t ≤ t' ∧ B t ⇒ B t'), B H = true; Binärsuche mit Brennstoff f, ein B-Aufruf
-- je Schritt; mit f = log₂ H + 1 Schritten liefert sie das kleinste t mit B t (= ρ_u(j)). Offene Annahmen: H = 2^{O(n³)}
-- (aus dem Bericht, nicht formalisiert; daraus O(log H) = O(n³)). Monotonie ist Voraussetzung (laut Bericht durch die bestandene Prüfung).
import Mathlib.Data.Nat.Log

namespace C_T178b

/-- Binärsuche auf [lo, hi]; jeder Brennstoffschritt wertet B genau einmal aus. -/
def bs (B : ℕ → Bool) : ℕ → ℕ → ℕ → ℕ
  | 0, _, hi => hi
  | f + 1, lo, hi =>
    if hi ≤ lo then hi
    else if B ((lo + hi) / 2) then bs B f lo ((lo + hi) / 2) else bs B f ((lo + hi) / 2 + 1) hi

theorem bs_correct (B : ℕ → Bool) (mono : ∀ t t', t ≤ t' → B t = true → B t' = true) :
    ∀ f lo hi, lo ≤ hi → hi - lo < 2 ^ f → B hi = true → (∀ t < lo, B t = false) →
      B (bs B f lo hi) = true ∧ ∀ t < bs B f lo hi, B t = false := by
  intro f
  induction f with
  | zero =>
    intro lo hi _ hlt hB hlo
    simp only [bs]
    refine ⟨hB, fun t ht => hlo t (by simp at hlt; omega)⟩
  | succ f ih =>
    intro lo hi hle hlt hB hlo
    simp only [bs]
    split_ifs with h1 h2
    · exact ⟨hB, fun t ht => hlo t (by omega)⟩
    · apply ih lo ((lo + hi) / 2) (by omega) _ h2 hlo
      rw [Nat.pow_succ] at hlt; omega
    · apply ih ((lo + hi) / 2 + 1) hi (by omega) _ hB
      · intro t ht
        by_cases h : t < lo
        · exact hlo t h
        · cases hBt : B t
          · rfl
          · exact absurd (mono t ((lo + hi) / 2) (by omega) hBt) h2
      · rw [Nat.pow_succ] at hlt; omega

/-- Über [0, H] mit log₂ H + 1 Auswertungen: Ergebnis ist das kleinste t mit B t = true. -/
theorem binary_search (B : ℕ → Bool) (mono : ∀ t t', t ≤ t' → B t = true → B t' = true)
    (H : ℕ) (hH : B H = true) :
    let ρ := bs B (Nat.log 2 H + 1) 0 H
    B ρ = true ∧ ∀ t < ρ, B t = false :=
  bs_correct B mono _ 0 H (Nat.zero_le _)
    (by simpa using Nat.lt_pow_succ_log_self Nat.one_lt_two H) hH (fun _ h => absurd h (Nat.not_lt_zero _))

end C_T178b

#print axioms C_T178b.binary_search
