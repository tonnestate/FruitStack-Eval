-- /root/contracts/T107-MINIMUM-AFFINE-BLINDNESS-LAW-OWNER-2026-11-29.md Z.7 (L3): "Construction k>=4: G = triangle + K_{l,r}, l+r=k-1 ...; equation reduces to k a+(l-r)d=1. k even: l=(k-2)/2, r=k/2, a=1, d=k-1; k odd: l=(k-3)/2, r=(k+1)/2, a=1, d=(k-1)/2. Integer affine solution => blind mod EVERY m; hence B(k,m)<=k+2 for k>=4. k=4 example: z=(1,1,1,4,-2,-2)."
-- Formalisiert: (i) k=4-Beispiel vollständig (n=6, Komplementgraph Dreieck{0,1,2} + K_{1,2} mit L={3}, R={4,5}):
-- ganzzahlige Lösung (also Lösung mod jedem m) und Boolesche Unerfüllbarkeit; (ii) die Identität k·a+(l−r)·d = 1 für alle k ≥ 4.
-- NICHT formalisiert: allgemeine Graphkonstruktion für k ≥ 5.
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring

namespace C_T107

/-- Klausel zur Kante {u,v} des Komplementgraphen: Summe über alle i ∉ {u,v}. -/
def edges : List (Fin 6 × Fin 6) := [(0,1), (0,2), (1,2), (3,4), (3,5)]

def Sys {R : Type} [CommRing R] (z : Fin 6 → R) : Prop :=
  ∀ e ∈ edges, (∑ i, z i) - z e.1 - z e.2 = 1

theorem int_solution : Sys (R := ℤ) ![1, 1, 1, 4, -2, -2] := by
  intro e he; simp [edges] at he; rcases he with h | h | h | h | h <;> subst h <;> decide

/-- Lösung mod jedem m (Bild der ganzzahligen Lösung). -/
theorem sol_every_m (m : ℕ) : Sys (R := ZMod m) (fun i => ((![1, 1, 1, 4, -2, -2] : Fin 6 → ℤ) i : ZMod m)) := by
  intro e he
  have h := int_solution e he
  have := congrArg (Int.castRingHom (ZMod m)) h
  simp only [map_sub, map_sum, map_one, eq_intCast] at this
  exact this

/-- Boolesch unerfüllbar (Exact-One über ℕ, 64 Belegungen). -/
theorem bool_unsat : ∀ x : Fin 6 → Bool,
    ¬ (∀ e ∈ edges, (∑ i, (x i).toNat) - (x e.1).toNat - (x e.2).toNat = 1 ∧
       (x e.1).toNat + (x e.2).toNat ≤ ∑ i, (x i).toNat) := by
  decide

/-- Identität k·a + (l−r)·d = 1 der Konstruktion (a = 1). -/
theorem identity_even (j : ℤ) : (2 * j) * 1 + (((2 * j - 2) / 2) - (2 * j) / 2) * (2 * j - 1) = 1 := by
  have h1 : (2 * j - 2) / 2 = j - 1 := by omega
  have h2 : (2 * j) / 2 = j := by omega
  rw [h1, h2]; ring

theorem identity_odd (j : ℤ) :
    (2 * j + 1) * 1 + (((2 * j + 1 - 3) / 2) - (2 * j + 1 + 1) / 2) * ((2 * j + 1 - 1) / 2) = 1 := by
  have h1 : (2 * j + 1 - 3) / 2 = j - 1 := by omega
  have h2 : (2 * j + 1 + 1) / 2 = j + 1 := by omega
  have h3 : (2 * j + 1 - 1) / 2 = j := by omega
  rw [h1, h2, h3]; ring

end C_T107

#print axioms C_T107.int_solution
#print axioms C_T107.sol_every_m
#print axioms C_T107.bool_unsat
#print axioms C_T107.identity_even
#print axioms C_T107.identity_odd
