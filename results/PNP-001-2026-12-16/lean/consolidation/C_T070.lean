-- T70-algebraic-residual-conservation-2026-11-28.md, Z. 12-14: "Thm 2 Residuum-Erhaltung: r=b+x·y; bei Schritt x'=x+a, y'=y+c, b'=b+a·y+x·c+a·c gilt b'+x'·y'=b+x·y (Char 2)"
/- Allgemein für jeden kommutativen Ring der Charakteristik 2. -/
import Mathlib.Algebra.CharP.Defs
import Mathlib.Tactic.LinearCombination

namespace C_T070

theorem residual_conservation {R : Type} [CommRing R] [CharP R 2] (a b c x y : R) :
    (b + a * y + x * c + a * c) + (x + a) * (y + c) = b + x * y := by
  have h2 : (2 : R) = 0 := by exact_mod_cast CharP.cast_eq_zero R 2
  linear_combination (a * y + x * c + a * c) * h2

end C_T070

#print axioms C_T070.residual_conservation
