/-
PNP-001 T331–T340 — demand-driven dual elimination (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t331.rs.
A 3-colouring is L = (α, β) : X →+ F₂² with L s ≠ 0 for every constraint form s ∈ S.
§1 β-elimination: L s ≠ 0 ⟺ (α s = 0 → β s = 1). For fixed α the remaining condition on β is LINEAR:
   β = 1 on S ∩ ker α (all quadratic products disappear).
§2 odd-dependency certificate: if D ⊆ S ∩ ker α, Σ D = 0 and |D| odd, no β exists (parity).
§3 global conflict: hence every colouring satisfies ⋁_{s∈D} α s = 1, i.e. α avoids the subspace ann(span D).
   The conflict is independent of the particular α that produced D (it is a whole forbidden family).
The converse (no odd dependency ⇒ β exists) is the F₂ Fredholm alternative; t331 certifies it per run by an
explicit β checked against every constraint.
-/
import Mathlib

namespace T331

set_option synthInstance.maxSize 100000

abbrev V := Fin 2 × Fin 2

/-! ## 1. β-elimination -/

theorem nonzero_iff : ∀ v : V, v ≠ 0 ↔ (v.1 = 0 → v.2 = 1) := by decide

theorem beta_elimination {X : Type*} [AddCommGroup X] (L : X →+ V) (S : Set X) :
    (∀ s ∈ S, L s ≠ 0) ↔ ∀ s ∈ S, (L s).1 = 0 → (L s).2 = 1 :=
  ⟨fun h s hs => (nonzero_iff _).mp (h s hs), fun h s hs => (nonzero_iff _).mpr (h s hs)⟩

/-! ## 2. Odd-dependency certificates -/

def par : ℕ → Fin 2
  | 0 => 0
  | n + 1 => par n + 1

theorem sum_ones {X : Type*} [AddCommGroup X] (β : X →+ Fin 2) :
    ∀ D : List X, (∀ s ∈ D, β s = 1) → (D.map β).sum = par D.length := by
  intro D; induction D with
  | nil => intro _; rfl
  | cons x D ih =>
    intro h
    rw [List.map_cons, List.sum_cons, h x (List.mem_cons_self ..),
      ih (fun s hs => h s (List.mem_cons_of_mem _ hs)), List.length_cons, par]
    exact (by decide : ∀ a : Fin 2, 1 + a = a + 1) _

theorem odd_conflict {X : Type*} [AddCommGroup X] (β : X →+ Fin 2) (D : List X)
    (h0 : D.sum = 0) (hodd : par D.length = 1) : ¬ ∀ s ∈ D, β s = 1 := by
  intro h
  have h1 := sum_ones β D h
  rw [← map_list_sum, h0, map_zero, hodd] at h1
  exact absurd h1 (by decide)

/-! ## 3. Global conflict: a forbidden subspace for α -/

theorem global_conflict {X : Type*} [AddCommGroup X] (L : X →+ V) (D : List X)
    (h0 : D.sum = 0) (hodd : par D.length = 1) (hS : ∀ s ∈ D, L s ≠ 0) : ∃ s ∈ D, (L s).1 = 1 := by
  by_contra hn
  push_neg at hn
  have hα : ∀ s ∈ D, (L s).1 = 0 := fun s hs =>
    (by decide : ∀ a : Fin 2, a ≠ 1 → a = 0) _ (hn s hs)
  apply odd_conflict ((AddMonoidHom.snd (Fin 2) (Fin 2)).comp L) D h0 hodd
  intro s hs
  exact (nonzero_iff _).mp (hS s hs) (hα s hs)

/-- Conflicts are statements about α alone: α ∉ ann(span D) is preserved by adding further forms to D's
complement, i.e. a conflict learned under one α excludes every α' vanishing on D. -/
theorem conflict_family {X : Type*} [AddCommGroup X] (L : X →+ V) (D : List X)
    (h0 : D.sum = 0) (hodd : par D.length = 1) (hS : ∀ s ∈ D, L s ≠ 0) : ¬ ∀ s ∈ D, (L s).1 = 0 := by
  obtain ⟨s, hs, h1⟩ := global_conflict L D h0 hodd hS
  intro h; rw [h s hs] at h1; exact absurd h1 (by decide)

end T331
