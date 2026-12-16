/-
PNP-001 T311 — observational winding compression (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t311/boundary.rs. V26 and T273–T310 unchanged.
§1 exact shortest-path projection of a winding class onto the boundary B and constructive interior reconstruction
   t_x = min_{a∈B} (τ_a + d(a,x));
§2 dominance D¹ ≤ D² (componentwise on B) is safe: every boundary state of class 1 is realised by class 2;
§3 limit: k disjoint 5-cycles with boundary {0,2} give 2^k winding classes whose boundary-colour images are
   pairwise ⊆-incomparable, so no dominance/containment pruning leaves fewer than 2^k = 2^{|B|/2} states.
-/
import Mathlib

namespace T311

variable {V : Type*}

def Feas (arcs : Set (V × V × ℤ)) (t : V → ℤ) : Prop := ∀ a ∈ arcs, t a.2.1 - t a.1 ≤ a.2.2

/-! ## 1. Exact projection and reconstruction -/

section Projection
variable (arcs : Set (V × V × ℤ)) (d : V → V → ℤ)
  (hd0 : ∀ x, d x x = 0) (hrel : ∀ x y z c, (y, z, c) ∈ arcs → d x z ≤ d x y + c)
  (hsound : ∀ t, Feas arcs t → ∀ x y, t y - t x ≤ d x y)
include hd0 hrel

/-- Reconstruction: any boundary vector satisfying the projected difference constraints extends to a feasible
potential, explicitly t_x = min_{a ∈ B} (τ_a + d(a, x)), agreeing with τ on B. -/
theorem reconstruct (B : Finset V) (hB : B.Nonempty) (τ : V → ℤ)
    (hτ : ∀ a ∈ B, ∀ b ∈ B, τ b - τ a ≤ d a b) :
    Feas arcs (fun x => B.inf' hB (fun a => τ a + d a x)) ∧
      ∀ b ∈ B, B.inf' hB (fun a => τ a + d a b) = τ b := by
  constructor
  · rintro ⟨y, z, c⟩ hyz
    simp only
    obtain ⟨a, ha, hya⟩ := Finset.exists_mem_eq_inf' hB (fun a => τ a + d a y)
    rw [hya]
    have := Finset.inf'_le (fun a => τ a + d a z) ha
    have := hrel a y z c hyz
    linarith
  · intro b hb
    apply le_antisymm
    · have := Finset.inf'_le (fun a => τ a + d a b) hb; simp only [hd0, add_zero] at this; exact this
    · exact Finset.le_inf' hB _ (fun a ha => by have := hτ a ha b hb; linarith)

include hsound in
/-- Exact projection: the restrictions of feasible potentials to B are exactly the solutions of D_B. -/
theorem projection_exact (B : Finset V) (hB : B.Nonempty) (τ : V → ℤ) :
    (∃ t, Feas arcs t ∧ ∀ b ∈ B, t b = τ b) ↔ ∀ a ∈ B, ∀ b ∈ B, τ b - τ a ≤ d a b := by
  constructor
  · rintro ⟨t, ht, htb⟩ a ha b hb
    rw [← htb a ha, ← htb b hb]; exact hsound t ht a b
  · intro hτ
    obtain ⟨h1, h2⟩ := reconstruct arcs d hd0 hrel B hB τ hτ
    exact ⟨_, h1, h2⟩

end Projection

/-! ## 2. Dominance -/

/-- If D¹ ≤ D² on B, every boundary vector realised by class 1 is realised by class 2 (with reconstruction);
future edges see only boundary colours (2t + p mod 3), so discarding class 1 loses no future extension. -/
theorem dominance_safe (arcs₁ arcs₂ : Set (V × V × ℤ)) (d₁ d₂ : V → V → ℤ)
    (hd0 : ∀ x, d₂ x x = 0) (hrel : ∀ x y z c, (y, z, c) ∈ arcs₂ → d₂ x z ≤ d₂ x y + c)
    (hsound₁ : ∀ t, Feas arcs₁ t → ∀ x y, t y - t x ≤ d₁ x y)
    (B : Finset V) (hB : B.Nonempty) (hdom : ∀ a ∈ B, ∀ b ∈ B, d₁ a b ≤ d₂ a b)
    (t₁ : V → ℤ) (h₁ : Feas arcs₁ t₁) : ∃ t₂, Feas arcs₂ t₂ ∧ ∀ b ∈ B, t₂ b = t₁ b := by
  obtain ⟨h1, h2⟩ := reconstruct arcs₂ d₂ hd0 hrel B hB t₁
    (fun a ha b hb => (hsound₁ t₁ h₁ a b).trans (hdom a ha b hb))
  exact ⟨_, h1, h2⟩

/-! ## 3. Exponential antichain of nonredundant classes -/

/-- ±1 step of a proper edge. -/
def st (x y : ZMod 3) : ℤ := if y - x = 1 then 1 else -1

def S5 (a b c d e : ZMod 3) : ℤ := st a b + st b c + st c d + st d e + st e a

set_option maxRecDepth 100000

/-- On C5 every proper colouring has winding ±1; with boundary {0, 2} the two classes have boundary differences
c₂ − c₀ ∈ {0, 2} (w = +1) and {0, 1} (w = −1), each value attained. -/
theorem c5_classes : ∀ a b c d e : ZMod 3, a ≠ b → b ≠ c → c ≠ d → d ≠ e → e ≠ a →
      (S5 a b c d e = 3 ∨ S5 a b c d e = -3) ∧ (S5 a b c d e = 3 → c - a ≠ 1) ∧ (S5 a b c d e = -3 → c - a ≠ 2) := by
  unfold S5 st; decide

theorem c5_witnesses :
    (S5 0 1 2 0 1 = 3 ∧ (2 : ZMod 3) - 0 = 2) ∧ (S5 0 1 0 1 2 = 3 ∧ (0 : ZMod 3) - 0 = 0) ∧
      (S5 0 2 1 0 2 = -3 ∧ (1 : ZMod 3) - 0 = 1) ∧ (S5 0 2 0 2 1 = -3 ∧ (0 : ZMod 3) - 0 = 0) := by
  unfold S5 st; decide

/-- Products of pairwise ⊆-incomparable nonempty factors are pairwise ⊆-incomparable: the classes of k disjoint
components (one bit each) give 2^k boundary images none of which contains another. -/
theorem product_incomparable {ι α : Type*} [DecidableEq ι] (A : ι → Bool → Set α)
    (hne : ∀ i b, (A i b).Nonempty) (hinc : ∀ i b, ¬ A i b ⊆ A i (!b)) (s s' : ι → Bool) (h : s ≠ s') :
    ¬ (Set.pi Set.univ (fun i => A i (s i)) ⊆ Set.pi Set.univ (fun i => A i (s' i))) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  have hs' : s' i = !(s i) := by cases hsi : s i <;> cases hs'i : s' i <;> simp_all
  obtain ⟨x, hx, hnx⟩ := Set.not_subset.1 (hinc i (s i))
  intro hsub
  let f : ι → α := fun j => if j = i then x else (hne j (s j)).some
  have hf : f ∈ Set.pi Set.univ (fun j => A j (s j)) := by
    intro j _
    by_cases hj : j = i
    · subst hj; simpa [f] using hx
    · simpa [f, hj] using (hne j (s j)).some_mem
  have := hsub hf i (Set.mem_univ _)
  simp only [f, if_pos rfl] at this
  rw [hs'] at this; exact hnx this

end T311
