/-
PNP-001 T306 — fixed-winding difference-constraint representation (Claude, 2026-12-04).
Owner directive: "For fixed fundamental-cycle windings, represent δ_uv = 2(t_v − t_u) + p_v − p_u + 3w_uv,
enforce odd parity and −1 ≤ δ ≤ 1 … formalize this equivalence in Lean". Implementation: checks/t306/winding.rs.
Formalised: edge-level equivalence, global equivalence with 3-colourability (any fixed 0/1 parity labelling p),
reduction of a fixed winding to integer difference constraints, and the cycle certificate for infeasible windings.
NOT formalised: Bellman–Ford sufficiency (no negative cycle ⇒ potential); Rust verifies every reconstructed colouring.
-/
import Mathlib

namespace T306W

/-! ## 1. Global equivalence -/

/-- Soundness: integer data (t, p, w) with every δ_e odd and in [−1, 1] gives the proper colouring
`c v = 2 t_v + p_v (mod 3)`. -/
theorem colouring_of_data {V E : Type*} (src dst : E → V) (t p : V → ℤ) (w : E → ℤ)
    (h : ∀ e, Odd (2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e) ∧
      -1 ≤ 2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e ∧
      2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e ≤ 1) :
    ∀ e, (((2 * t (src e) + p (src e) : ℤ)) : ZMod 3) ≠ ((2 * t (dst e) + p (dst e) : ℤ) : ZMod 3) := by
  intro e heq
  obtain ⟨ho, h1, h2⟩ := h e
  have h0 : (((2 * t (dst e) + p (dst e)) - (2 * t (src e) + p (src e)) : ℤ) : ZMod 3) = 0 := by
    rw [Int.cast_sub, heq, sub_self]
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp h0
  have ho2 := Int.odd_iff.mp ho
  omega

/-- Completeness: every proper colouring (values 0,1,2 as integers) and every 0/1 labelling p
(e.g. spanning-tree depth parity) admit t, w with all δ_e odd and in [−1, 1]. -/
theorem data_of_colouring {V E : Type*} (src dst : E → V) (c p : V → ℤ)
    (hc : ∀ v, 0 ≤ c v ∧ c v < 3) (hp : ∀ v, p v = 0 ∨ p v = 1)
    (hprop : ∀ e, c (src e) ≠ c (dst e)) :
    ∃ t : V → ℤ, ∃ w : E → ℤ, ∀ e,
      Odd (2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e) ∧
      -1 ≤ 2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e ∧
      2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e ≤ 1 := by
  -- φ = CRT(c mod 3, p mod 2) ∈ [0,6), t = (φ − p)/2, δ = ±1 ≡ φ_v − φ_u (mod 3), w = (δ − (φ_v − φ_u))/3
  let φ : V → ℤ := fun v => (4 * c v + 3 * p v) % 6
  let δ : E → ℤ := fun e => if (c (dst e) - c (src e)) % 3 = 1 then 1 else -1
  refine ⟨fun v => (φ v - p v) / 2, fun e => (δ e - (φ (dst e) - φ (src e))) / 3, fun e => ?_⟩
  have hu := hc (src e); have hv := hc (dst e); have hne := hprop e
  rcases hp (src e) with pu | pu <;> rcases hp (dst e) with pv | pv <;>
    simp only [φ, δ, pu, pv] <;> split_ifs <;> refine ⟨Int.odd_iff.mpr ?_, ?_, ?_⟩ <;> omega


/-! ## 2. Fixed winding ⇒ integer difference constraints -/

/-- With r = p_v − p_u + 3w fixed: if r is even no t works (δ even); if r is odd, oddness is automatic and
the edge condition is exactly the difference constraint (−1 − r)/2 ≤ t_v − t_u ≤ (1 − r)/2. -/
theorem edge_even_infeasible (d r : ℤ) (hr : Even r) : ¬ Odd (2 * d + r) := by
  rw [Int.not_odd_iff_even]; exact (even_two_mul d).add hr

theorem edge_difference (d r : ℤ) (hr : Odd r) :
    (Odd (2 * d + r) ∧ -1 ≤ 2 * d + r ∧ 2 * d + r ≤ 1) ↔ ((-1 - r) / 2 ≤ d ∧ d ≤ (1 - r) / 2) := by
  have := Int.odd_iff.mp hr
  constructor
  · rintro ⟨_, h1, h2⟩; omega
  · rintro ⟨h1, h2⟩; refine ⟨Int.odd_iff.mpr ?_, ?_, ?_⟩ <;> omega

/-- Parity consistency of a winding: r_e odd on every edge of a closed walk forces
Σ (p_{i+1} − p_i + w_i) ≡ L (mod 2), i.e. Σ w ≡ L (mod 2) (the parity law of Part B/C). -/
theorem cycle_telescope {L : ℕ} [NeZero L] (f : Fin L → ℤ) : ∑ i, (f (i + 1) - f i) = 0 := by
  rw [Finset.sum_sub_distrib, sub_eq_zero]
  exact Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)

/-- Negative-cycle certificate: along a closed walk v_0 … v_{L−1} with δ_i ∈ [−1, 1],
Σ δ_i = 3 Σ w_i (t and p telescope), so |3 Σ w_i| ≤ L. A cycle with |3 W(C)| > |C| refutes the winding. -/
theorem cycle_certificate {L : ℕ} [NeZero L] (t p : Fin L → ℤ) (w : Fin L → ℤ)
    (h : ∀ i, -1 ≤ 2 * (t (i + 1) - t i) + p (i + 1) - p i + 3 * w i ∧
      2 * (t (i + 1) - t i) + p (i + 1) - p i + 3 * w i ≤ 1) :
    |3 * ∑ i, w i| ≤ L := by
  have hs : ∑ i, (2 * (t (i + 1) - t i) + p (i + 1) - p i + 3 * w i) = 3 * ∑ i, w i := by
    have h1 := cycle_telescope t; have h2 := cycle_telescope p
    rw [Finset.mul_sum]
    have : ∀ i, 2 * (t (i + 1) - t i) + p (i + 1) - p i + 3 * w i
        = 2 * (t (i + 1) - t i) + (p (i + 1) - p i) + 3 * w i := fun i => by ring
    simp_rw [this, Finset.sum_add_distrib, ← Finset.mul_sum, h1, h2]; ring
  rw [← hs, abs_le]
  constructor
  · calc -(L : ℤ) = ∑ _i : Fin L, (-1 : ℤ) := by simp
      _ ≤ _ := Finset.sum_le_sum (fun i _ => (h i).1)
  · calc _ ≤ ∑ _i : Fin L, (1 : ℤ) := Finset.sum_le_sum (fun i _ => (h i).2)
      _ = L := by simp

/-! ## 3. Consequence: the selection problem carries the full difficulty -/

/-- 3-colourability ⇔ existence of an edge winding w admitting a potential t (for any fixed 0/1 labelling p).
For fixed w the inner existence is a system of integer difference constraints (§2). -/
theorem colourable_iff_winding {V E : Type*} (src dst : E → V) (p : V → ℤ)
    (hp : ∀ v, p v = 0 ∨ p v = 1) :
    (∃ c : V → ℤ, (∀ v, 0 ≤ c v ∧ c v < 3) ∧ ∀ e, c (src e) ≠ c (dst e)) ↔
      ∃ w : E → ℤ, ∃ t : V → ℤ, ∀ e,
        Odd (2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e) ∧
        -1 ≤ 2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e ∧
        2 * (t (dst e) - t (src e)) + p (dst e) - p (src e) + 3 * w e ≤ 1 := by
  constructor
  · rintro ⟨c, hc, hprop⟩
    obtain ⟨t, w, h⟩ := data_of_colouring src dst c p hc hp hprop
    exact ⟨w, t, h⟩
  · rintro ⟨w, t, h⟩
    refine ⟨fun v => (2 * t v + p v) % 3, fun v => ⟨Int.emod_nonneg _ (by norm_num), Int.emod_lt_of_pos _ (by norm_num)⟩, fun e heq => ?_⟩
    have hne := colouring_of_data src dst t p w h e
    apply hne
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
    simp only at heq
    exact Int.ModEq.dvd heq

end T306W
