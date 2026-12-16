/-
PNP-001 T356 — qutrit projector, sign families, decoding radius and recovery (owner directive 2026-12-04;
formalised by Claude). Implementation: checks/t316/src/bin/t356.rs.
§1 edge projector: for ω³ = 1, ω ≠ 1 the operator (2 − Z_u Z_v† − Z_u† Z_v)/3 has eigenvalue
   (2 − ω^d − ω^{2d})/3 on colour difference d, i.e. 0 for d = 0 and 1 for d = 1, 2.
§2 sign families: [d ≠ 0] = [d = 1] + [d = 2]; for a fixed sign vector s the constraints c u − c v = s are affine
   over F₃ (two solutions differ by a function that is constant along every edge), and a colouring is proper iff it
   lies in one sign family.
§3 decoding radius: with decoding radius ℓ (2ℓ + 1 ≤ girth ≤ n) and 3n ≤ 2m (minimum degree 3) one has 3ℓ < m;
   the semicircle value (√(x/3) + √(2(1−x)/3))² is < 1 for x ≠ 1/3.
§4 Petz recovery on commuting (diagonal) data is Bayes inversion and recovers the reference distribution.
-/
import Mathlib

namespace T356

/-! ## 1. Edge projector -/

theorem omega_sum {K : Type*} [Field K] (ω : K) (h3 : ω ^ 3 = 1) (h1 : ω ≠ 1) : ω ^ 2 + ω + 1 = 0 := by
  have h : (ω - 1) * (ω ^ 2 + ω + 1) = 0 := by linear_combination h3
  rcases mul_eq_zero.mp h with h | h
  · exact absurd (sub_eq_zero.mp h) h1
  · exact h

theorem projector_eigen {K : Type*} [Field K] (ω : K) (h3 : ω ^ 3 = 1) (h1 : ω ≠ 1) :
    (2 - ω ^ 0 - ω ^ 0 = (0 : K)) ∧ (2 - ω ^ 1 - ω ^ 2 = (3 : K)) ∧ (2 - ω ^ 2 - ω ^ 4 = (3 : K)) := by
  have hs := omega_sum ω h3 h1
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination (-1 : K) * hs
  · linear_combination (-1 : K) * hs - ω * h3

/-! ## 2. Sign families -/

theorem sign_split : ∀ d : ZMod 3, d ≠ 0 ↔ (d = 1 ∨ d = 2) := by decide

theorem proper_iff_family {V : Type*} (adj : V → V → Prop) (c : V → ZMod 3) :
    (∀ u v, adj u v → c u ≠ c v) ↔
      ∃ s : V → V → ZMod 3, ∀ u v, adj u v → (s u v = 1 ∨ s u v = 2) ∧ c u - c v = s u v := by
  constructor
  · intro h
    exact ⟨fun u v => c u - c v, fun u v huv =>
      ⟨(sign_split _).mp (sub_ne_zero.mpr (h u v huv)), rfl⟩⟩
  · rintro ⟨s, hs⟩ u v huv he
    obtain ⟨h12, hd⟩ := hs u v huv
    rw [he, sub_self] at hd
    rcases h12 with h | h <;> rw [h] at hd <;> exact absurd hd (by decide)

/-- a sign family is affine: two members differ by a function that is constant along edges -/
theorem family_affine {V : Type*} (adj : V → V → Prop) (s : V → V → ZMod 3) (c c' : V → ZMod 3)
    (h : ∀ u v, adj u v → c u - c v = s u v) (h' : ∀ u v, adj u v → c' u - c' v = s u v) :
    ∀ u v, adj u v → c u - c' u = c v - c' v := by
  intro u v huv
  have := h u v huv; have := h' u v huv
  linear_combination h u v huv - h' u v huv

/-- constructive recovery: along an edge the colour is the neighbour's colour plus the sign -/
theorem recover_step {V : Type*} (s : V → V → ZMod 3) (c : V → ZMod 3) (u v : V) (h : c u - c v = s u v) :
    c u = c v + s u v := by rw [← h]; ring

/-! ## 3. Decoding radius -/

theorem radius_bound (g n m l : ℕ) (hg : g ≤ n) (hdeg : 3 * n ≤ 2 * m) (hl : 2 * l + 1 ≤ g) : 3 * l < m := by
  omega

theorem semicircle_strict (a b x : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (ha2 : a ^ 2 = x / 3)
    (hb2 : b ^ 2 = 2 * (1 - x) / 3) (hx : x ≠ 1 / 3) : (a + b) ^ 2 < 1 := by
  have hx0 : 0 ≤ x := by nlinarith [sq_nonneg a]
  have hne : 3 * x - 1 ≠ 0 := fun h => hx (by linarith)
  have hpos : 0 < (3 * x - 1) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hne))
  have hsq : (2 * a * b) * (2 * a * b) < ((1 + x) / 3) * ((1 + x) / 3) := by
    have e : (2 * a * b) * (2 * a * b) = 4 * a ^ 2 * b ^ 2 := by ring
    rw [e, ha2, hb2]; nlinarith
  have hlt : 2 * a * b < (1 + x) / 3 := by
    by_contra hc; push_neg at hc
    have := mul_self_le_mul_self (by linarith : (0 : ℝ) ≤ (1 + x) / 3) hc
    linarith
  nlinarith

/-! ## 4. Petz recovery on diagonal data -/

theorem petz_recovers {X Y : Type*} [Fintype X] [Fintype Y] (π : X → ℝ) (N : X → Y → ℝ)
    (hN : ∀ x, ∑ y, N x y = 1) (hq : ∀ y, ∑ x, π x * N x y ≠ 0) (x : X) :
    ∑ y, (∑ x', π x' * N x' y) * (π x * N x y / ∑ x', π x' * N x' y) = π x := by
  have h : ∀ y, (∑ x', π x' * N x' y) * (π x * N x y / ∑ x', π x' * N x' y) = π x * N x y :=
    fun y => by field_simp [hq y]
  simp_rw [h]
  rw [← Finset.mul_sum, hN x, mul_one]

end T356
