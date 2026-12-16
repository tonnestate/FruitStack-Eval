-- T217-fourier-weight-profiles-coset-weight-enumerator-2026-12-01.md, Z. 17–20: „K_n: |A| = 4^n: each vertex is in state 100, 010, 001 or 111, and the slacks are forced. E = n_* + Σ_c C(n_c + n_*, 2), with 35/56/84 = C(n+3, 3) profiles. No profile has E = 0 for n ≥ 4.“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Nat.Choose.Basic

set_option maxRecDepth 100000
set_option linter.all false
namespace C_T217

/-- Ecken-Paritätszustände: x ∈ {0,1}^3 mit ungerader Summe = {100, 010, 001, 111}. -/
theorem vertex_states : (Finset.univ.filter fun x : Fin 3 → Bool =>
    ((x 0).toNat + (x 1).toNat + (x 2).toNat) % 2 = 1).card = 4 := by decide
/-- Profile (n_0, n_1, n_2, n_*) mit Summe n. -/
def profiles (n : ℕ) : List (ℕ × ℕ × ℕ × ℕ) :=
  (List.range (n+1)).flatMap fun a => (List.range (n+1)).flatMap fun b => (List.range (n+1)).flatMap fun c =>
    if a + b + c ≤ n then [(a, b, c, n - a - b - c)] else []
theorem profile_counts : (profiles 4).length = 35 ∧ (profiles 5).length = 56 ∧ (profiles 6).length = 84 ∧
    Nat.choose 7 3 = 35 ∧ Nat.choose 8 3 = 56 ∧ Nat.choose 9 3 = 84 := by decide
def E (a b c s : ℕ) : ℕ := s + Nat.choose (a + s) 2 + Nat.choose (b + s) 2 + Nat.choose (c + s) 2
/-- Kein Profil mit E = 0 für n ≥ 4 (allgemein). -/
theorem no_zero (a b c s : ℕ) (hn : 4 ≤ a + b + c + s) : E a b c s ≠ 0 := by
  intro h; unfold E at h
  have hs : s = 0 := by omega
  have ha : Nat.choose (a + s) 2 = 0 := by omega
  have hb : Nat.choose (b + s) 2 = 0 := by omega
  have hc : Nat.choose (c + s) 2 = 0 := by omega
  rw [Nat.choose_eq_zero_iff] at ha hb hc
  omega

end C_T217
#print axioms C_T217.vertex_states
#print axioms C_T217.profile_counts
#print axioms C_T217.no_zero
