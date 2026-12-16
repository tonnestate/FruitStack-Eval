-- T67-counterexample-driven-observable-space-construction-2026-11-28.md, Z. 30, 44: "Zähler F(x)=x+1 über Z/2^w, g=x: freier Modul Rang 2 …; MSB ist billige Ausgabe π=x>>(w-1)" / "Φ=(2x,2), M=[[1,1],[0,1]] über Z/16 gibt g(F^T x)=2x+2T (T<40)"
/-
Formalisiert: (1) g∘F^T = x + T·1 liegt im Modul ⟨x, 1⟩, und x, 1 sind über Z/2^w linear unabhängig (allgemein, jedes w ≥ 1):
    der Modul ist frei vom Rang 2. (2) Φ(x) = (2x, 2), M = [[1,1],[0,1]] über Z/16: Φ(F x) = M Φ(x) für alle x, und
    (M^T Φ(x))_1 = 2x + 2T = g(F^T x) für g = 2x, alle x, T < 40.
NICHT formalisiert: die Anfragezahlen („2 Anfragen“, „max. 3“) und Generatorzahlen des Algorithmus (algorithmenabhängig).
-/
import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic

namespace C_T067

theorem orbit_in_span (w T : ℕ) (x : ZMod (2 ^ w)) : x + (T : ZMod (2 ^ w)) = 1 * x + (T : ZMod (2 ^ w)) * 1 := by ring
theorem x_one_independent (w : ℕ) (a b : ZMod (2 ^ w)) (h : ∀ x : ZMod (2 ^ w), a * x + b * 1 = 0) : a = 0 ∧ b = 0 := by
  have h0 := h 0; have h1 := h 1
  simp at h0 h1
  exact ⟨by rw [h0] at h1; simpa using h1, h0⟩

def Φ (x : ZMod 16) : ZMod 16 × ZMod 16 := (2 * x, 2)
def Mmul (v : ZMod 16 × ZMod 16) : ZMod 16 × ZMod 16 := (v.1 + v.2, v.2)
def Mpow : ℕ → ZMod 16 × ZMod 16 → ZMod 16 × ZMod 16
  | 0, v => v
  | T+1, v => Mmul (Mpow T v)
theorem intertwining : ∀ x : ZMod 16, Φ (x + 1) = Mmul (Φ x) := by decide
theorem readout : ∀ T < 40, ∀ x : ZMod 16, (Mpow T (Φ x)).1 = 2 * x + 2 * (T : ZMod 16) := by decide +kernel

end C_T067

#print axioms C_T067.orbit_in_span
#print axioms C_T067.x_one_independent
#print axioms C_T067.intertwining
#print axioms C_T067.readout
