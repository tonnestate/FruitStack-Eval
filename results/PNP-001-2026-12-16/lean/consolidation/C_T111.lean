-- /root/contracts/T111-PRIME-POWER-SENSITIVE-MINIMAL-CORE-OWNER-2026-11-29.md Z.2-6: "Core (x1..x8, k=4): E1: x2+x4+x5+x6=1; E2: x1+x2+x6+x8=1; E3: x4+x5+x7+x8=1; E4: x1+x3+x4+x5=1; E5: x2+x3+x6+x7=1. V1 0 Boolean solutions of 256; 16 solutions mod 2; 0 solutions mod 4 (of 65536). V2 Certificate 2E1+E2+3E3+3E4+E5: coefficients (4,4,4,8,8,4,4,4), RHS 10 => 0=2 mod 4. V3 Minimal: deleting any one clause leaves a Boolean-satisfiable system. V4 Consistent mod m iff 4 does not divide m (m=2..40)."
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation

namespace C_T111

/-- Klauseln (Variablen x1..x8 als Indizes 0..7). -/
def clauses : List (List Nat) :=
  [[1,3,4,5], [0,1,5,7], [3,4,6,7], [0,2,3,4], [1,2,5,6]]

/-- Bitsumme einer Klausel unter der Belegung `v` (Bit i = x_{i+1}). -/
def csum (v : Nat) (c : List Nat) : Nat := (c.map (fun i => if v.testBit i then 1 else 0)).sum

def boolSat (cs : List (List Nat)) (v : Nat) : Bool := cs.all (fun c => csum v c == 1)
def mod2Sat (cs : List (List Nat)) (v : Nat) : Bool := cs.all (fun c => csum v c % 2 == 1)

/-- V1 (Teil 1): 0 Boolesche Lösungen von 256. -/
theorem v1_bool : ((List.range 256).filter (boolSat clauses)).length = 0 := by decide

/-- V1 (Teil 2): 16 Lösungen mod 2 (von 256). -/
theorem v1_mod2 : ((List.range 256).filter (mod2Sat clauses)).length = 16 := by decide

/-- V3: Streichen jeder einzelnen Klausel ergibt ein Boolesch erfüllbares System. -/
theorem v3_minimal : ∀ j < 5, (List.range 256).any (boolSat (clauses.eraseIdx j)) = true := by
  decide

/-- V2: Koeffizienten der Kombination 2E1+E2+3E3+3E4+E5 sind (4,4,4,8,8,4,4,4), rechte Seite 2+1+3+3+1 = 10. -/
def coeffs : List Nat := [2,1,3,3,1]
theorem v2_coeffs :
    (List.range 8).map (fun i => ((clauses.zip coeffs).map (fun p => if p.1.contains i then p.2 else 0)).sum)
      = [4,4,4,8,8,4,4,4] ∧ coeffs.sum = 10 := by decide

/-- Das System über einem beliebigen Ring. -/
def Sys {R : Type} [CommRing R] (x : Fin 8 → R) : Prop :=
  x 1 + x 3 + x 4 + x 5 = 1 ∧ x 0 + x 1 + x 5 + x 7 = 1 ∧ x 4 + x 3 + x 6 + x 7 = 1 ∧
  x 0 + x 2 + x 3 + x 4 = 1 ∧ x 1 + x 2 + x 5 + x 6 = 1

/-- V2 (Folgerung): jede Lösung erfüllt 4·(x1+x2+x3+2x4+2x5+x6+x7+x8) = 10. -/
theorem v2_cert {R : Type} [CommRing R] (x : Fin 8 → R) (h : Sys x) :
    4 * (x 0 + x 1 + x 2 + 2 * x 3 + 2 * x 4 + x 5 + x 6 + x 7) = 10 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  linear_combination 2 * h1 + h2 + 3 * h3 + 3 * h4 + h5

/-- V1 (Teil 3) / V2: keine Lösung mod 4 (also keine der 65536). -/
theorem v1_mod4 (x : Fin 8 → ZMod 4) : ¬ Sys x := by
  intro h
  have := v2_cert x h
  have h4 : (4 : ZMod 4) = 0 := by decide
  rw [h4, zero_mul] at this
  exact absurd this (by decide)

lemma exists_b (m : ℕ) (hm : ¬ 4 ∣ m) : ∃ b : ZMod m, 4 * b = 2 := by
  have : ∃ c j : ℕ, 4 * c = 2 + j * m := by
    rcases Nat.even_or_odd m with ⟨t, ht⟩ | ⟨t, ht⟩
    · exact ⟨(m + 2) / 4, 1, by omega⟩
    · exact ⟨t + 1, 2, by omega⟩
  obtain ⟨c, j, hc⟩ := this
  refine ⟨(c : ZMod m), ?_⟩
  have : ((4 * c : ℕ) : ZMod m) = ((2 + j * m : ℕ) : ZMod m) := by rw [hc]
  push_cast at this
  rw [ZMod.natCast_self, mul_zero, add_zero] at this
  exact this

/-- V4 (allgemein, für jedes m, insbesondere m = 2..40): konsistent mod m ⇔ 4 ∤ m. -/
theorem v4_spectrum (m : ℕ) : (∃ x : Fin 8 → ZMod m, Sys x) ↔ ¬ 4 ∣ m := by
  constructor
  · rintro ⟨x, hx⟩ h4
    let f := ZMod.castHom h4 (ZMod 4)
    apply v1_mod4 (fun i => f (x i))
    obtain ⟨h1, h2, h3, h4, h5⟩ := hx
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [← map_add, ← map_one f] <;> congr 1
  · intro hm
    obtain ⟨b, hb⟩ := exists_b m hm
    refine ⟨![b, b, 0, 1 - b, 0, 0, 3 * b - 1, 1 - 2 * b], ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp <;> first | linear_combination hb | linear_combination (0 : ZMod m) * hb

theorem v4_range : ∀ m ∈ Finset.Icc 2 40, ((∃ x : Fin 8 → ZMod m, Sys x) ↔ ¬ 4 ∣ m) :=
  fun m _ => v4_spectrum m

end C_T111

#print axioms C_T111.v1_bool
#print axioms C_T111.v1_mod2
#print axioms C_T111.v3_minimal
#print axioms C_T111.v2_coeffs
#print axioms C_T111.v2_cert
#print axioms C_T111.v1_mod4
#print axioms C_T111.v4_spectrum
#print axioms C_T111.v4_range
