import Mathlib

namespace PNPSingleExceptionRepair

/-- XOR with a nonzero binary direction leaves the unique forbidden pair. -/
theorem escapes_forbidden (a b : Bool) (hne : (a, b) ≠ (false, false)) :
    (Bool.xor true a, Bool.xor true b) ≠ (true, true) := by
  cases a <;> cases b <;> simp_all

/-- An affine update that changes only block j repairs j and preserves every other block. -/
theorem repair_single_exception {I T : Type*} [DecidableEq I]
    (x : I → T → Bool × Bool) (t t' : T) (j : I) (a b : Bool)
    (hbad : x j t = (true, true))
    (hstep : x j t' = (Bool.xor (x j t).1 a, Bool.xor (x j t).2 b))
    (hne : (a, b) ≠ (false, false))
    (hkeep : ∀ i, i ≠ j → x i t' = x i t) :
    x j t' ≠ (true, true) ∧ ∀ i, i ≠ j → x i t' = x i t := by
  constructor
  · rw [hstep, hbad]
    exact escapes_forbidden a b hne
  · exact hkeep

#print axioms escapes_forbidden
#print axioms repair_single_exception

end PNPSingleExceptionRepair
