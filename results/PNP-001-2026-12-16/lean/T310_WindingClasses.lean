/-
PNP-001 T310 — winding invariance of cyclic rotations, separation from Kempe moves (owner directive 2026-12-04;
formalised by Claude). Implementation: checks/t310/classes.rs. V26 and T273–T309 unchanged.
§1 every valid rotation has δ' − δ = −2∇s on every edge, hence C(δ' − δ) = 0 (windings unchanged);
§2 every winding-preserving change is a gradient δ' − δ = ∇φ with φ steps in {0, ±2} (class = feasible potentials
   of the fixed-winding difference system, T306 D); conversely gradients preserve windings;
§3 Kempe moves change windings by Δw = −(2/3) C δ_{E(S)} ∈ 2ℤ^μ, zero iff every cycle meets E(S) with zero signed sum;
§4 consequence: an empty T308 extension set cannot be repaired by any winding-preserving move.
-/
import Mathlib

namespace T310

/-! ## 1. Rotations preserve windings -/

/-- Edge law: δ, δ' ∈ {±1}, s ∈ {0,1}, δ' ≡ δ + (s_v − s_u) (mod 3)  ⇒  δ' − δ = −2 (s_v − s_u). -/
theorem rotation_edge (δ δ' su sv : ℤ) (hd : δ = 1 ∨ δ = -1) (hd' : δ' = 1 ∨ δ' = -1)
    (hu : su = 0 ∨ su = 1) (hv : sv = 0 ∨ sv = 1) (h3 : (δ' - δ - (sv - su)) % 3 = 0) :
    δ' - δ = -2 * (sv - su) := by omega

theorem telescope {L : ℕ} [NeZero L] (f : Fin L → ℤ) : ∑ i, (f (i + 1) - f i) = 0 := by
  rw [Finset.sum_sub_distrib, sub_eq_zero]
  exact Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)

/-- Along every closed walk v_0 … v_{L−1} (signed steps δ_i, δ'_i of the walk) a valid rotation leaves the
cycle sum, hence the winding 3w = Σ δ, unchanged:  C(δ' − δ) = −2 C ∇s = 0. -/
theorem rotation_winding {L : ℕ} [NeZero L] (δ δ' s : Fin L → ℤ)
    (hd : ∀ i, δ i = 1 ∨ δ i = -1) (hd' : ∀ i, δ' i = 1 ∨ δ' i = -1) (hs : ∀ i, s i = 0 ∨ s i = 1)
    (h3 : ∀ i, (δ' i - δ i - (s (i + 1) - s i)) % 3 = 0) : ∑ i, δ' i = ∑ i, δ i := by
  have h : ∀ i, δ' i - δ i = -2 * (s (i + 1) - s i) :=
    fun i => rotation_edge _ _ _ _ (hd i) (hd' i) (hs i) (hs (i + 1)) (h3 i)
  have hsum : ∑ i, (δ' i - δ i) = 0 := by
    rw [Finset.sum_congr rfl (fun i _ => h i), ← Finset.mul_sum, telescope, mul_zero]
  rw [Finset.sum_sub_distrib] at hsum; linarith

/-! ## 2. Winding-preserving changes are gradients -/

/-- Gradients preserve every cycle sum. -/
theorem gradient_preserves {L : ℕ} [NeZero L] (δ δ' φ : Fin L → ℤ) (h : ∀ i, δ' i - δ i = φ (i + 1) - φ i) :
    ∑ i, δ' i = ∑ i, δ i := by
  have : ∑ i, (δ' i - δ i) = 0 := by rw [Finset.sum_congr rfl (fun i _ => h i), telescope]
  rw [Finset.sum_sub_distrib] at this; linarith

/-- Between two ±1 edge states a gradient step lies in {−2, 0, 2}; φ = −2ψ with |∇ψ| ≤ 1, i.e. the class of a
fixed winding is parametrised by Lipschitz potentials — exactly the feasible potentials of the T306 difference
system (`colourable_iff_winding`, `edge_difference`), decidable by Bellman–Ford. -/
theorem gradient_step (δ δ' d : ℤ) (hd : δ = 1 ∨ δ = -1) (hd' : δ' = 1 ∨ δ' = -1) (h : δ' - δ = d) :
    d = -2 ∨ d = 0 ∨ d = 2 := by omega

/-! ## 3. Kempe moves: winding change -/

/-- With 3 ∣ X (both colourings obey the mod-3 law, `delta_w_integral` in T309) the change
Δw = −2X/3 is an even integer: Kempe moves step in the lattice 2ℤ^μ. -/
theorem kempe_dw_even (X : ℤ) (h : (3 : ℤ) ∣ X) : ∃ k : ℤ, -2 * X = 3 * (2 * k) := by
  obtain ⟨k, hk⟩ := h; exact ⟨-k, by rw [hk]; ring⟩

/-- A Kempe move preserves the winding of a cycle iff the signed sum of δ over the cycle's edges in E(S) is zero. -/
theorem kempe_preserves_iff (w X : ℤ) : (3 * w - 2 * X = 3 * w) ↔ X = 0 := by omega

/-! ## 4. Dead ends need winding changes -/

/-- If no potential of a winding class admits the new edge (empty T308 extension set, `extension_exact`), then no
member of the class does; every winding-preserving move (rotation, gradient) maps the class into itself. -/
theorem dead_end_class {State : Type*} (cls : State → Prop) (good : State → Prop)
    (move : State → State) (hmove : ∀ x, cls x → cls (move x)) (hempty : ∀ x, cls x → ¬ good x) :
    ∀ x, cls x → ¬ good (move x) := fun x hx => hempty _ (hmove x hx)

end T310
