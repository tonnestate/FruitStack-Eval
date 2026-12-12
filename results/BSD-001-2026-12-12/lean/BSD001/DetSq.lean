import Mathlib
/-! Algebraic core of the fixed-prime determinant identity (EXPERIMENTS.md, Satz S).
  det2 u v = u₀v₁ − u₁v₀ on R². -/
namespace BSD001
variable {R : Type*} [CommRing R]

def det2 (u v : R × R) : R := u.1 * v.2 - u.2 * v.1

/-- Mixed component of the 2×2 Mazur–Tate regulator equals −Δ². -/
theorem mixed_regulator (x1 x2 y1 y2 : R) :
    (2 * x1 * y1) * (2 * x2 * y2) - (x1 * y2 + x2 * y1) ^ 2 = -(x1 * y2 - x2 * y1) ^ 2 := by ring

/-- Plücker relation for four vectors in R². -/
theorem plucker (a b c d : R × R) :
    det2 a b * det2 c d - det2 a c * det2 b d + det2 a d * det2 b c = 0 := by
  unfold det2; ring

/-- Reciprocity elimination: if π₁ s + Σ Rᵢ₁ vᵢ = 0 and π₂ s + Σ Rᵢ₂ vᵢ = 0 (componentwise),
then (π₂R₁₁ − π₁R₁₂)·[s,v₃] = −(R₁₁R₂₂ − R₂₁R₁₂)·[v₂,v₃]. -/
theorem reciprocity_elim (s v1 v2 v3 : R × R) (p1 p2 R11 R12 R21 R22 R31 R32 : R)
    (h1x : p1 * s.1 + R11 * v1.1 + R21 * v2.1 + R31 * v3.1 = 0)
    (h1y : p1 * s.2 + R11 * v1.2 + R21 * v2.2 + R31 * v3.2 = 0)
    (h2x : p2 * s.1 + R12 * v1.1 + R22 * v2.1 + R32 * v3.1 = 0)
    (h2y : p2 * s.2 + R12 * v1.2 + R22 * v2.2 + R32 * v3.2 = 0) :
    (p2 * R11 - p1 * R12) * det2 s v3 = -(R11 * R22 - R21 * R12) * det2 v2 v3 := by
  unfold det2
  linear_combination R11 * (v3.2 * h2x - v3.1 * h2y) - R12 * (v3.2 * h1x - v3.1 * h1y)

end BSD001
