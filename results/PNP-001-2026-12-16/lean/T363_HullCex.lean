/-
T363 §23.21 (Claude, 2026-12-05): owner counterexample — hull closure is not preserved by polar contraction.
System on (p,u,v) ∈ F₂³: q₁ = p(1+u), q₂ = (p+v)u, q₃ = (p+u+1)v.
(a) no nontrivial combination Σλ_i q_i is affine (all second differences vanish ⇒ λ = 0): hull-closed, Q₀ = 0;
(b) q₁+q₂ = p+uv is a pivot; substitution p := uv gives q₁' = q₂' = 0, q₃' = v;
(c) so v = 0 is a new affine consequence, valid on all solutions.
Only finite pointwise checks over F₂ (one fixed 3-variable system); no enumeration experiment.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Prod

namespace T363HC

def q1 (p u _v : ZMod 2) : ZMod 2 := p * (1 + u)
def q2 (p u v : ZMod 2) : ZMod 2 := (p + v) * u
def q3 (p u v : ZMod 2) : ZMod 2 := (p + u + 1) * v

/-- combination Σ λ_i q_i -/
def Q (l1 l2 l3 p u v : ZMod 2) : ZMod 2 := l1 * q1 p u v + l2 * q2 p u v + l3 * q3 p u v

/-- second difference in directions h, k at x -/
def D2 (l1 l2 l3 : ZMod 2) (x h k : ZMod 2 × ZMod 2 × ZMod 2) : ZMod 2 :=
  let f := fun y : ZMod 2 × ZMod 2 × ZMod 2 => Q l1 l2 l3 y.1 y.2.1 y.2.2
  f (x + h + k) + f (x + h) + f (x + k) + f x

/-- (a) hull-closed: a combination with vanishing second differences (= affine) is trivial -/
theorem no_affine_member : ∀ l1 l2 l3 : ZMod 2,
    (∀ x h k, D2 l1 l2 l3 x h k = 0) → l1 = 0 ∧ l2 = 0 ∧ l3 = 0 := by
  unfold D2 Q q1 q2 q3; decide

/-- (b) pivot -/
theorem pivot : ∀ p u v : ZMod 2, q1 p u v + q2 p u v = p + u * v := by
  unfold q1 q2; decide

/-- (b) substitution p := uv -/
theorem subst : ∀ u v : ZMod 2,
    q1 (u * v) u v = 0 ∧ q2 (u * v) u v = 0 ∧ q3 (u * v) u v = v := by
  unfold q1 q2 q3; decide

/-- (c) the new affine equation holds on every solution of the original system -/
theorem new_affine : ∀ p u v : ZMod 2,
    q1 p u v = 0 → q2 p u v = 0 → q3 p u v = 0 → v = 0 := by
  unfold q1 q2 q3; decide

end T363HC

#print axioms T363HC.no_affine_member
#print axioms T363HC.subst
#print axioms T363HC.new_affine
