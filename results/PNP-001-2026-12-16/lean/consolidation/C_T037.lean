-- T37-algebraic-interface-compression-alias-correction-2026-11-17.md, Z. 7-8: "W=(1,1,1,1,2,2,2,2,2), t=4: c_t=41; −Σ_{x∈F_41^*}x^{36}P(x) ≡ 0 (mod 41); Groks „exakte Entscheidung durch eine Charaktersumme“ ist widerlegt"
/-
P(x) = Π_i (1 + x^{w_i}) (Erzeugende Funktion der Teilsummen). Formalisiert: c_4 = 41 (Aufzählung aller 2^9 Teilmengen),
−Σ_{x=1}^{40} x^{36} P(x) = 0 in ZMod 41, obwohl eine Lösung existiert (c_4 > 0): eine einzelne Charaktersumme modulo p
entscheidet die Existenz nicht.
-/
import Mathlib.Data.ZMod.Basic

namespace C_T037

def W : List ℕ := [1,1,1,1,2,2,2,2,2]
def subsetSum (mask : ℕ) : ℕ := ((List.range 9).filter (fun i => Nat.testBit mask i)).map (fun i => W.getD i 0) |>.sum
def ct (t : ℕ) : ℕ := ((List.range (2 ^ 9)).filter (fun mask => subsetSum mask == t)).length

theorem c4 : ct 4 = 41 := by decide +kernel

def P (x : ZMod 41) : ZMod 41 := (W.map fun w => 1 + x ^ w).prod
theorem charsum_zero : -((List.range 40).map (fun i => ((i + 1 : ℕ) : ZMod 41) ^ 36 * P ((i + 1 : ℕ) : ZMod 41))).sum = 0 := by
  decide +kernel
theorem solution_exists_but_sum_zero : ct 4 > 0 ∧ (ct 4 : ZMod 41) = 0 := by
  refine ⟨by rw [c4]; decide, by rw [c4]; decide⟩

end C_T037

#print axioms C_T037.c4
#print axioms C_T037.charsum_zero
#print axioms C_T037.solution_exists_but_sum_zero
