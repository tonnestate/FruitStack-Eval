-- T212-cross-system-witnesses-cover-f2-colour-2026-12-01.md, Z. 14–18: „Fano plane: |A| = 8, |E_i| = 2, and the common intersection is the single point 1111111. Σf_i − 6f_∩ ≡ 1 holds on A. … F₂ witness for Fano: ⊕f_i ≡ 1 on A (every x violates an odd number of clauses).“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T212

def fano : List (Fin 7 × Fin 7 × Fin 7) := [(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
def lsum (x : Fin 7 → Bool) (i : Fin 7) : ℕ :=
  let l := fano.getD i (0,0,0); (x l.1).toNat + (x l.2.1).toNat + (x l.2.2).toNat
/-- A = Paritätsraum (jede Klausel ungerade). -/
def inA (x : Fin 7 → Bool) : Bool := (List.finRange 7).all fun i => lsum x i % 2 == 1
/-- f_i = Indikator von E_i (Klausel i verletzt). -/
def f (x : Fin 7 → Bool) (i : Fin 7) : ℕ := if lsum x i ≠ 1 then 1 else 0
def fcap (x : Fin 7 → Bool) : ℕ := if ∀ i, lsum x i ≠ 1 then 1 else 0

theorem card_A : (Finset.univ.filter fun x => inA x = true).card = 8 := by decide +kernel
theorem card_E : ∀ i, (Finset.univ.filter fun x => inA x = true ∧ lsum x i ≠ 1).card = 2 := by decide +kernel
theorem cap_point : ∀ x, inA x = true → ((∀ i, lsum x i ≠ 1) ↔ x = fun _ => true) := by decide +kernel
theorem witness_Q : ∀ x, inA x = true → (List.finRange 7).foldl (fun s i => s + f x i) 0 = 1 + 6 * fcap x := by
  decide +kernel
theorem witness_F2 : ∀ x, inA x = true → (List.finRange 7).foldl (fun s i => s + f x i) 0 % 2 = 1 := by
  decide +kernel

end C_T212
#print axioms C_T212.card_A
#print axioms C_T212.card_E
#print axioms C_T212.cap_point
#print axioms C_T212.witness_Q
#print axioms C_T212.witness_F2
