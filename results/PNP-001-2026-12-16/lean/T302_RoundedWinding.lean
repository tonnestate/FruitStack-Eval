/-
PNP-001 T302: global rounded winding separation (Claude, 2026-12-04).
Owner directive "Global Rounded Winding Separation" (formulas: owner; formalisation: Claude).
Sorry-free. Bellman–Ford completeness (no negative cycle ⇒ feasible potential) is EXTERN-classical
and not used by any theorem below; the certificate directions are proved here.
-/
import Mathlib

namespace PNP001.T302

/-- owner's rounding offset `r_L`. -/
def r (L : ℤ) : ℤ := if L % 3 = 0 then 0 else if L % 3 = 1 then 4 else 2

/-- Rounding (owner 2): `|3w| ≤ L` and `w ≡ L (mod 2)` give `3|w| ≤ L - r_L`. -/
theorem rounding (w L : ℤ) (h1 : 3 * w ≤ L) (h2 : -L ≤ 3 * w) (hp : (w - L) % 2 = 0) :
    3 * w ≤ L - r L ∧ -(L - r L) ≤ 3 * w := by
  unfold r; split_ifs <;> omega

/-- Subadditivity used for simple-cycle extraction. -/
theorem r_subadd (a b : ℤ) : r (a + b) ≤ r a + r b := by
  unfold r; split_ifs <;> omega

theorem r_nonneg (L : ℤ) : 0 ≤ r L := by unfold r; split_ifs <;> omega

/-- `r_L ≤ L` for `L ≥ 2`: with all weights `d = 1` (i.e. `w = 0`) no closed walk of length ≥ 2
violates a rounded cycle inequality. Hence the rational rounded relaxation is feasible for
EVERY graph; it cannot refute anything without integrality. -/
theorem r_le (L : ℤ) (h : 2 ≤ L) : r L ≤ L := by unfold r; split_ifs <;> omega

/-- Parity substitution (owner 1): with `p = h + 2t`, `a = q + h_v - h_u` odd,
`q + p_v - p_u ∈ {±1}` iff `(-1-a)/2 ≤ t_v - t_u ≤ (1-a)/2` (integral bounds). -/
theorem parity_interval (q hu hv tu tv : ℤ) (hodd : (q + hv - hu) % 2 = 1) :
    (q + (hv + 2 * tv) - (hu + 2 * tu) = 1 ∨ q + (hv + 2 * tv) - (hu + 2 * tu) = -1) ↔
      ((-1 - (q + hv - hu)) / 2 ≤ tv - tu ∧ tv - tu ≤ (1 - (q + hv - hu)) / 2) := by
  omega

/-- If `a` is even the edge constraint is unsatisfiable (parity certificate). -/
theorem parity_fail (q hu hv tu tv : ℤ) (hev : (q + hv - hu) % 2 = 0) :
    ¬ (q + (hv + 2 * tv) - (hu + 2 * tu) = 1 ∨ q + (hv + 2 * tv) - (hu + 2 * tu) = -1) := by
  omega

/-- Telescoping over a closed walk `v 0, …, v L = v 0`. -/
theorem closed_sum {V : Type*} (f : V → ℤ) (v : ℕ → V) (L : ℕ) (hc : v L = v 0) :
    ∑ i ∈ Finset.range L, (f (v (i + 1)) - f (v i)) = 0 := by
  rw [Finset.sum_range_sub (fun i => f (v i)), hc, sub_self]

/-- Negative-cycle certificate: difference constraints `t_{v(i+1)} - t_{v i} ≤ c i` around a
closed walk force `Σ c ≥ 0`; a negative closed walk refutes the fixed-winding system. -/
theorem neg_cycle {V : Type*} (t : V → ℤ) (v : ℕ → V) (c : ℕ → ℤ) (L : ℕ) (hc : v L = v 0)
    (h : ∀ i < L, t (v (i + 1)) - t (v i) ≤ c i) : 0 ≤ ∑ i ∈ Finset.range L, c i := by
  have := Finset.sum_le_sum (s := Finset.range L) fun i hi => h i (Finset.mem_range.mp hi)
  rwa [closed_sum t v L hc] at this

/-- Representation (owner 1): if `δ = q + dp` on every edge, the q-sum of a closed walk equals
its δ-sum; with `q = 0` on tree edges the fundamental cycle of `e` gives `q_e = Σ_C δ = 3 w_C`. -/
theorem walk_q_eq_delta {V : Type*} (δ q : V → V → ℤ) (p : V → ℤ) (v : ℕ → V) (L : ℕ)
    (hc : v L = v 0) (hrep : ∀ i < L, δ (v i) (v (i + 1)) = q (v i) (v (i + 1)) + p (v (i + 1)) - p (v i)) :
    ∑ i ∈ Finset.range L, δ (v i) (v (i + 1)) = ∑ i ∈ Finset.range L, q (v i) (v (i + 1)) := by
  have h1 : ∑ i ∈ Finset.range L, δ (v i) (v (i + 1))
      = ∑ i ∈ Finset.range L, (q (v i) (v (i + 1)) + (p (v (i + 1)) - p (v i))) :=
    Finset.sum_congr rfl fun i hi => by rw [hrep i (Finset.mem_range.mp hi)]; ring
  rw [h1, Finset.sum_add_distrib, closed_sum p v L hc, add_zero]

/-- Constructive colour reconstruction: an integer solution of the fixed-winding system
(`3 ∣ q`, `q + p_v - p_u = ±1`) gives the proper colouring `p mod 3`. -/
theorem reconstruct (q : ℤ) (pu pv : ℤ) (h3 : 3 ∣ q) (h : q + pv - pu = 1 ∨ q + pv - pu = -1) :
    pu % 3 ≠ pv % 3 := by omega

/-- Exact equivalence: G is 3-colourable iff the integer winding system is feasible.
Hence polynomial integer feasibility of this family is equivalent to a polynomial 3-COL
decision; polynomial separation of the rational relaxation does not imply it. -/
theorem colourable_iff_integer_system {V : Type*} (adj : V → V → Prop) :
    (∃ c : V → ℤ, (∀ v, 0 ≤ c v ∧ c v < 3) ∧ ∀ u v, adj u v → c u ≠ c v) ↔
    (∃ p : V → ℤ, ∃ q : V → V → ℤ, ∀ u v, adj u v →
      3 ∣ q u v ∧ (q u v + p v - p u = 1 ∨ q u v + p v - p u = -1)) := by
  constructor
  · rintro ⟨c, hc, hp⟩
    refine ⟨c, fun u v => (if (c v - c u) % 3 = 1 then 1 else -1) - (c v - c u), fun u v huv => ?_⟩
    have := hc u; have := hc v; have := hp u v huv
    dsimp only
    split_ifs <;> omega
  · rintro ⟨p, q, h⟩
    refine ⟨fun v => p v % 3, fun v => ⟨Int.emod_nonneg _ (by norm_num), Int.emod_lt_of_pos _ (by norm_num)⟩, fun u v huv => ?_⟩
    obtain ⟨h3, h1⟩ := h u v huv
    exact reconstruct _ _ _ h3 h1

end PNP001.T302

#print axioms PNP001.T302.rounding
#print axioms PNP001.T302.r_subadd
#print axioms PNP001.T302.r_le
#print axioms PNP001.T302.parity_interval
#print axioms PNP001.T302.neg_cycle
#print axioms PNP001.T302.walk_q_eq_delta
#print axioms PNP001.T302.colourable_iff_integer_system
