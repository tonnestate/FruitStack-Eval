-- /root/contracts/T108-MABL-CLASSIFICATION-OWNER-2026-11-29.md Z.10 (D4): "Explanation of the extra 10: two disjoint triangles (labelled copies C(6,3)/2=10; S=6, no bipartite comps). ... So solvable mod 2 and 6 but not mod 4,8,12; blind for odd m (Boolean-unsat via the triangle). It is NOT minimal: deleting one triangle edge gives triangle+P3, which has the integer solution (blind for all m)."
-- Formalisiert (k=4, n=6, Komplementgraph 2K3 = {0,1,2},{3,4,5}): Lösbarkeit mod 2 und mod 6, Unlösbarkeit für alle m mit 4 | m,
-- Lösbarkeit für alle ungeraden m, Boolesche Unerfüllbarkeit, Nicht-Minimalität (Teilsystem nach Streichen von {4,5} hat
-- ganzzahlige Lösung und ist Boolesch unerfüllbar), Anzahl C(6,3)/2 = 10.
-- NICHT formalisiert: dass die zusätzlichen 10 der 70 blinden Mengen genau diese sind (Enumeration über 2^15 Familien).
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace C_T108

def edges2K3 : List (Fin 6 × Fin 6) := [(0,1), (0,2), (1,2), (3,4), (3,5), (4,5)]
def edgesTP3 : List (Fin 6 × Fin 6) := [(0,1), (0,2), (1,2), (3,4), (3,5)]

def Sys {R : Type} [CommRing R] (E : List (Fin 6 × Fin 6)) (z : Fin 6 → R) : Prop :=
  ∀ e ∈ E, (z 0 + z 1 + z 2 + z 3 + z 4 + z 5) - z e.1 - z e.2 = 1

instance {R : Type} [CommRing R] [DecidableEq R] (E) (z : Fin 6 → R) : Decidable (Sys E z) := by
  unfold Sys; infer_instance

theorem sol_mod2 : Sys edges2K3 (R := ZMod 2) ![1, 1, 1, 0, 0, 0] := by decide
theorem sol_mod6 : Sys edges2K3 (R := ZMod 6) ![1, 1, 1, 4, 4, 4] := by decide

/-- Zertifikat: Summe der sechs Gleichungen ergibt 4T = 6. -/
theorem cert {R : Type} [CommRing R] (z : Fin 6 → R) (h : Sys edges2K3 z) :
    4 * (z 0 + z 1 + z 2 + z 3 + z 4 + z 5) = 6 := by
  have h1 := h (0,1) (by simp [edges2K3]); have h2 := h (0,2) (by simp [edges2K3])
  have h3 := h (1,2) (by simp [edges2K3]); have h4 := h (3,4) (by simp [edges2K3])
  have h5 := h (3,5) (by simp [edges2K3]); have h6 := h (4,5) (by simp [edges2K3])
  simp only at h1 h2 h3 h4 h5 h6
  linear_combination h1 + h2 + h3 + h4 + h5 + h6

theorem unsolvable_of_four_dvd (m : ℕ) (hm : 4 ∣ m) : ¬ ∃ z : Fin 6 → ZMod m, Sys edges2K3 z := by
  rintro ⟨z, hz⟩
  let f := ZMod.castHom hm (ZMod 4)
  have h := congrArg f (cert z hz)
  simp only [map_mul, map_add, map_ofNat] at h
  have h4 : (4 : ZMod 4) = 0 := by decide
  rw [h4, zero_mul] at h
  exact absurd h (by decide)

theorem unsolvable_4_8_12 : (¬ ∃ z : Fin 6 → ZMod 4, Sys edges2K3 z) ∧ (¬ ∃ z : Fin 6 → ZMod 8, Sys edges2K3 z) ∧
    (¬ ∃ z : Fin 6 → ZMod 12, Sys edges2K3 z) :=
  ⟨unsolvable_of_four_dvd 4 (by norm_num), unsolvable_of_four_dvd 8 (by norm_num),
   unsolvable_of_four_dvd 12 (by norm_num)⟩

/-- Lösbar für jedes ungerade m: z ≡ t mit 4t = 1, t = ((m+1)/2)². -/
theorem solvable_odd (m : ℕ) (hm : m % 2 = 1) : ∃ z : Fin 6 → ZMod m, Sys edges2K3 z := by
  obtain ⟨t, rfl⟩ : ∃ t, m = 2 * t + 1 := ⟨m / 2, by omega⟩
  have key : ((4 * (t + 1) ^ 2 : ℕ) : ZMod (2 * t + 1)) = 1 := by
    have : 4 * (t + 1) ^ 2 = 1 + (2 * t + 3) * (2 * t + 1) := by ring
    rw [this]; push_cast
    have h0 : ((2 * t + 1 : ℕ) : ZMod (2 * t + 1)) = 0 := ZMod.natCast_self _
    push_cast at h0; rw [h0, mul_zero, add_zero]
  refine ⟨fun _ => (((t + 1) ^ 2 : ℕ) : ZMod (2 * t + 1)), ?_⟩
  intro e he
  push_cast at key ⊢
  linear_combination key

def boolOK (E : List (Fin 6 × Fin 6)) (x : Fin 6 → Bool) : Bool :=
  E.all fun e => (List.finRange 6).countP (fun i => i ≠ e.1 && i ≠ e.2 && x i) == 1

theorem bool_unsat_2K3 : ∀ x : Fin 6 → Bool, boolOK edges2K3 x = false := by decide
theorem bool_unsat_TP3 : ∀ x : Fin 6 → Bool, boolOK edgesTP3 x = false := by decide

/-- Nicht minimal: Teilsystem (Kante {4,5} gestrichen) hat ganzzahlige Lösung. -/
theorem sub_int_solution : Sys edgesTP3 (R := ℤ) ![1, 1, 1, 4, -2, -2] := by decide

theorem sub_is_subset : edgesTP3 ⊆ edges2K3 := by decide

theorem count10 : Nat.choose 6 3 / 2 = 10 := by decide

end C_T108

#print axioms C_T108.sol_mod2
#print axioms C_T108.sol_mod6
#print axioms C_T108.cert
#print axioms C_T108.unsolvable_of_four_dvd
#print axioms C_T108.unsolvable_4_8_12
#print axioms C_T108.solvable_odd
#print axioms C_T108.bool_unsat_2K3
#print axioms C_T108.bool_unsat_TP3
#print axioms C_T108.sub_int_solution
#print axioms C_T108.sub_is_subset
#print axioms C_T108.count10
