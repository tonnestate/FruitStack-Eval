import BSD001.MordellWeilGen
import BSD001.RegulatorPos
import Mathlib.AlgebraicGeometry.EllipticCurve.LFunction

/-!
# BSD-STMT: a precise Lean statement of the weak BSD conjecture over ℚ

This file proves nothing about BSD. It fixes the *statement*, using only objects that are now
well-defined in Lean:

* `algRank W := finrank ℤ E(ℚ)`. This is meaningful because `E(ℚ)` is finitely generated
  (`mordellWeil_rat`, BEWIESEN). `finrank` over ℤ ignores torsion.
* `W.LSeries` is Mathlib's Euler product `∏ₚ (1 - aₚ p^{-s} + p^{1-2s})⁻¹` (bad factors as usual).
* The analytic continuation is not in Mathlib. It is known from modularity (Wiles, Taylor–Wiles,
  Breuil–Conrad–Diamond–Taylor). That fact is EXTERN, not formalised. So the statement quantifies
  over every entire function agreeing with the L-series on `Re s > 3/2`. By the identity theorem
  there is at most one such function.

`BSDRank W` is the weak BSD conjecture for `W`. It is an open problem (Clay Millennium) in
general. It is known (EXTERN) when the analytic rank is ≤ 1.
-/

open WeierstrassCurve

namespace BSD001

/-- The algebraic rank of `E(ℚ)`. -/
noncomputable def algRank (W : WeierstrassCurve ℚ) : ℕ := Module.finrank ℤ W.toAffine.Point

/-- **Weak BSD conjecture (statement only).** For every entire continuation `f` of `L(E,s)`, the
order of vanishing of `f` at `s = 1` equals the algebraic rank. -/
def BSDRank (W : WeierstrassCurve ℚ) [W.IsElliptic] : Prop :=
  ∀ f : ℂ → ℂ, Differentiable ℂ f → (∀ s : ℂ, 3 / 2 < s.re → f s = W.LSeries s) →
    analyticOrderAt f 1 = (algRank W : ℕ∞)

/-- Sanity: the algebraic rank is the size of a maximal ℤ-independent family. Any ℤ-independent
family has regulator > 0 (REG-POS). -/
theorem card_le_algRank (W : WeierstrassCurve ℚ) [W.IsElliptic] {r : ℕ}
    (P : Fin r → W.toAffine.Point) (hP : LinearIndependent ℤ P) : r ≤ algRank W := by
  have : Module.Finite ℤ W.toAffine.Point :=
    Module.Finite.iff_addGroup_fg.mpr (mordellWeil_rat W)
  simpa [algRank] using hP.fintype_card_le_finrank

end BSD001
