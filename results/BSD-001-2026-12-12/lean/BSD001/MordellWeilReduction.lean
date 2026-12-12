/-
BSD-001 · MW-RED: Mordell–Weil ⇐ weak Mordell–Weil, over every number field.

For an elliptic curve W over a number field K:
    (2 • W(K)) has finite index in W(K)   ⟹   W(K) is finitely generated.
Assembled from Mathlib (M. Stoll 2026): `AddCommGroup.fg_of_descent'`,
`WeierstrassCurve.Affine.approx_parallelogram_law`, Northcott for number fields.
Consequence for BSD-001: weak Mordell–Weil (finiteness of W(K)/2W(K)) is the ONLY missing
input for BSD-MW in Lean. Status target: BEWIESEN (Lean).
-/
import Mathlib

open WeierstrassCurve WeierstrassCurve.Affine

namespace BSD001

theorem mordellWeil_of_weak {K : Type*} [Field K] [NumberField K] [DecidableEq K]
    (W : WeierstrassCurve.Affine K) [W.IsElliptic]
    (hweak : (AddMonoidHom.range (nsmulAddMonoidHom (α := W.Point) 2)).FiniteIndex) :
    AddGroup.FG W.Point := by
  obtain ⟨C, hC⟩ := approx_parallelogram_law W
  refine AddCommGroup.fg_of_descent' (h := Point.naiveHeight) (C := C) hweak
    (fun P => by rw [Point.naiveHeight_eq_logHeight]; exact Height.logHeight_nonneg _)
    (fun P Q => ?_)
  simpa [sub_eq_add_neg] using hC P Q

end BSD001

#print axioms BSD001.mordellWeil_of_weak
