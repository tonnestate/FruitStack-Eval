import Mathlib

namespace PNPRepairCompensation

/-- A coupled exception bound implies the strict repair-count condition. -/
theorem compensated_repair_count (K e a b capacity : ℕ)
    (hK : 0 < K)
    (hbound : K * e ≤ 2 * a * b)
    (hslack : 2 * a * b < K * capacity) :
    e < capacity := by
  by_contra h
  have hle : capacity ≤ e := Nat.le_of_not_gt h
  have hmul : K * capacity ≤ K * e := Nat.mul_le_mul_left K hle
  omega

/-- The strict inequality can be checked without division or rounding. -/
theorem compensated_repair_power (s h e a b : ℕ)
    (hbound : 2 ^ s * e ≤ 2 * a * b)
    (hslack : 2 * a * b < 2 ^ (s + h)) :
    e < 2 ^ h := by
  apply compensated_repair_count (2 ^ s) e a b (2 ^ h) (by positivity) hbound
  simpa [pow_add] using hslack

#print axioms compensated_repair_count
#print axioms compensated_repair_power

end PNPRepairCompensation
