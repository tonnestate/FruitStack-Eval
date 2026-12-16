-- theory/T175-telescoping-acceptance-identity-point-dichotomy-2026-11-30.md Z.6-14 (§0): "F_r = o, F_{g-1} = F_g|_{c_g=h_g}; α = F_g(0), β = F_g(2) − F_g(1), γ = −(F_g(0)+F_g(1)+F_g(2)); L_g = β + γ(c_g+h_g); über F₃ mit c³=c: F_g−F_{g−1}=(c_g−h_g)L_g; o(c)−D_U(x)=Σ_g(c_g−h_g)L_g".
-- Formalisiert: die lokale Identität für jede Funktion F : F3 → F3 (= F_g als Funktion von c_g, übrige Variablen fest)
-- und die Teleskopsumme. NICHT formalisiert: Soundness im ehrlichen Punkt c*, Skriptprüfungen.
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Intervals

namespace C_T175

/-- F_g(c) − F_g(h) = (c − h)·(β + γ(c + h)), β = F(2)−F(1), γ = −(F(0)+F(1)+F(2)). -/
theorem local_identity : ∀ F : ZMod 3 → ZMod 3, ∀ c h : ZMod 3,
    F c - F h = (c - h) * ((F 2 - F 1) + (-(F 0 + F 1 + F 2)) * (c + h)) := by decide

/-- Teleskop: F_r − F_0 = Σ_{g=1}^{r} (F_g − F_{g−1}). -/
theorem telescope {M : Type} [AddCommGroup M] (F : ℕ → M) (r : ℕ) :
    F r - F 0 = ∑ g ∈ Finset.range r, (F (g + 1) - F g) := (Finset.sum_range_sub F r).symm

end C_T175

#print axioms C_T175.local_identity
#print axioms C_T175.telescope
