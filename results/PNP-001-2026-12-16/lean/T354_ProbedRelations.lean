/-
PNP-001 T354 — non-local relation certificates by gauged probing (Claude, 2026-12-04; continues T353).
Implementation: checks/t316/src/bin/t354.rs.
§1 gauge transfer: a colour-permutation-invariant statement that holds for all colourings with c a = 0, c b = 1 on an
   edge ab holds for all colourings (S₃ gauge, T332).
§2 probing: a complete case split over the colour of u, each case closed by a sound propagation, certifies
   c u = c v (merge) or c u ≠ c v (edge); a forced relation gives an exact transformation.
§3 if every case of the split is refuted, there is no colouring.
-/
import Mathlib

namespace T354

def Proper {V : Type*} (adj : V → V → Prop) (c : V → Fin 3) : Prop := ∀ x y, adj x y → c x ≠ c y

theorem perm_exists : ∀ x y : Fin 3, x ≠ y →
    (Equiv.swap (Equiv.swap x 0 y) 1 * Equiv.swap x 0) x = 0 ∧
    (Equiv.swap (Equiv.swap x 0 y) 1 * Equiv.swap x 0) y = 1 := by decide

theorem proper_perm {V : Type*} (adj : V → V → Prop) (c : V → Fin 3) (σ : Equiv.Perm (Fin 3))
    (h : Proper adj c) : Proper adj (σ ∘ c) :=
  fun x y hxy he => h x y hxy (σ.injective he)

/-- gauge transfer -/
theorem gauged {V : Type*} (adj : V → V → Prop) (a b : V) (hab : adj a b) (S : (V → Fin 3) → Prop)
    (hS : ∀ (c : V → Fin 3) (σ : Equiv.Perm (Fin 3)), S (σ ∘ c) → S c)
    (h : ∀ c, Proper adj c → c a = 0 → c b = 1 → S c) : ∀ c, Proper adj c → S c := by
  intro c hc
  obtain ⟨h0, h1⟩ := perm_exists (c a) (c b) (hc a b hab)
  exact hS c _ (h _ (proper_perm adj c _ hc) h0 h1)

theorem eq_invariant {V : Type*} (u v : V) (c : V → Fin 3) (σ : Equiv.Perm (Fin 3))
    (h : (σ ∘ c) u = (σ ∘ c) v) : c u = c v := σ.injective h

theorem ne_invariant {V : Type*} (u v : V) (c : V → Fin 3) (σ : Equiv.Perm (Fin 3))
    (h : (σ ∘ c) u ≠ (σ ∘ c) v) : c u ≠ c v := fun he => h (congrArg σ he)

/-- probing: a complete case split over c u with sound per-case conclusions certifies the relation -/
theorem probe {V : Type*} (adj : V → V → Prop) (u : V) (S : (V → Fin 3) → Prop)
    (h : ∀ k : Fin 3, ∀ c, Proper adj c → c u = k → S c) : ∀ c, Proper adj c → S c :=
  fun c hc => h (c u) c hc rfl

/-- a forced equality is an exact merge; Decode is the identity on the pulled-back colouring -/
theorem forced_merge {V : Type*} (adj : V → V → Prop) (u v : V) (h : ∀ c, Proper adj c → c u = c v) :
    (∃ c, Proper adj c) ↔ ∃ c, Proper adj c ∧ c u = c v :=
  ⟨fun ⟨c, hc⟩ => ⟨c, hc, h c hc⟩, fun ⟨c, hc, _⟩ => ⟨c, hc⟩⟩

/-- a forced equality on an edge, or a split with every case refuted, refutes the graph -/
theorem forced_conflict {V : Type*} (adj : V → V → Prop) (u v : V) (huv : adj u v)
    (h : ∀ c, Proper adj c → c u = c v) : ¬ ∃ c, Proper adj c :=
  fun ⟨c, hc⟩ => hc u v huv (h c hc)

theorem split_refutation {V : Type*} (adj : V → V → Prop) (u : V)
    (h : ∀ k : Fin 3, ∀ c, Proper adj c → c u = k → False) : ¬ ∃ c, Proper adj c :=
  fun ⟨c, hc⟩ => h (c u) c hc rfl

/-- a merge is solution-preserving iff G is uncolourable or some colouring already has c u = c v: certifying a
safe but unforced merge on a colourable graph is exhibiting a colouring of G/uv -/
theorem safe_iff {V : Type*} (adj : V → V → Prop) (u v : V) :
    ((∃ c, Proper adj c) → ∃ c, Proper adj c ∧ c u = c v) ↔
      (¬ (∃ c, Proper adj c) ∨ ∃ c, Proper adj c ∧ c u = c v) := by
  tauto

end T354
