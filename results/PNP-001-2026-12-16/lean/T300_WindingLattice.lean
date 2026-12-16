/-
PNP-001 T300 — winding (ℤ-lift) lattice certificate for 3-colouring (Claude, 2026-12-04).
Continuation of T299 ("certified exclusions beyond the neighbourhood, without branching").
Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged.

A proper 3-colouring defines on every oriented edge δ(u,v) = d(c u, c v) ∈ {±1}
(+1 iff c v = c u + 1 mod 3): the ℤ-lift of the colouring to the universal cover of K₃.
* every δ is odd;
* around every 4-cycle the signed δ-sum is 0 (four ±1 summing to a multiple of 3).
Certificate: integer multipliers λ on 4-cycles with Σ_s λ_s ∂s = 2z (z integral) and Σ z odd.
Then 2·Σ z δ = Σ λ_s·0 = 0, but Σ z δ ≡ Σ z ≡ 1 (mod 2). No branching: deciding existence of
λ ∈ {0,1}^S is GF(2) linear algebra (checks/t300/wind.rs).
-/
import Mathlib

namespace PNP001.T300

def d (a b : Fin 3) : ℤ := if b = a + 1 then 1 else -1

theorem d_square : ∀ a b c e : Fin 3, a ≠ b → b ≠ c → c ≠ e → e ≠ a →
    d a b + d b c + d c e + d e a = 0 := by decide

theorem d_anti : ∀ a b : Fin 3, a ≠ b → d b a = - d a b := by decide

theorem d_odd (a b : Fin 3) : d a b % 2 = 1 := by unfold d; split_ifs <;> norm_num

/-- 300.1 abstract lattice parity argument -/
theorem winding_abstract {E S : Type*} [Fintype E] [Fintype S] (B : E → S → ℤ) (δ : E → ℤ)
    (hodd : ∀ e, δ e % 2 = 1) (hsq : ∀ s, ∑ e, B e s * δ e = 0) (lam : S → ℤ) (z : E → ℤ)
    (hz : ∀ e, 2 * z e = ∑ s, B e s * lam s) (hpar : (∑ e, z e) % 2 = 1) : False := by
  have h1 : 2 * ∑ e, z e * δ e = 0 := by
    have hh : ∀ e, 2 * (z e * δ e) = ∑ s, B e s * lam s * δ e := fun e => by
      rw [← mul_assoc, hz e, Finset.sum_mul]
    rw [Finset.mul_sum, Finset.sum_congr rfl (fun e _ => hh e), Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro s _
    have e1 : ∑ e, B e s * lam s * δ e = lam s * ∑ e, B e s * δ e := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun e _ => by ring)
    rw [e1, hsq s, mul_zero]
  have hk : ∀ e, ∃ k, z e * δ e = z e + 2 * k := fun e => by
    obtain ⟨k, hk⟩ : ∃ k, δ e = 1 + 2 * k := ⟨δ e / 2, by have := hodd e; omega⟩
    exact ⟨z e * k, by rw [hk]; ring⟩
  choose K hK using hk
  have h2 : ∑ e, z e * δ e = ∑ e, z e + 2 * ∑ e, K e := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl (fun e _ => hK e)
  omega

section graph
variable {V : Type*} [LinearOrder V] [Fintype V]

def orient (x y : V) : V × V := if x < y then (x, y) else (y, x)
def sgn (x y : V) : ℤ := if x < y then 1 else -1

/-- signed incidence of the oriented edge `e` in the cyclic 4-walk `q` -/
def inc (q : Fin 4 → V) (e : V × V) : ℤ :=
  ∑ i : Fin 4, if orient (q i) (q (i + 1)) = e then sgn (q i) (q (i + 1)) else 0

omit [Fintype V] in
theorem step_val (c : V → Fin 3) {x y : V} (hxy : x ≠ y) (hc : c x ≠ c y) :
    sgn x y * d (c (orient x y).1) (c (orient x y).2) = d (c x) (c y) := by
  unfold sgn orient
  rcases lt_or_gt_of_ne hxy with h | h
  · simp [h]
  · simp [not_lt.mpr h.le, d_anti (c x) (c y) hc]

/-- 300.2 every 4-cycle has δ-sum 0 under a proper colouring -/
theorem square_zero (adj : V → V → Prop) (irr : ∀ x, ¬ adj x x) (c : V → Fin 3)
    (hc : ∀ a b, adj a b → c a ≠ c b) (q : Fin 4 → V) (hq : ∀ i, adj (q i) (q (i + 1))) :
    ∑ e : V × V, inc q e * d (c e.1) (c e.2) = 0 := by
  unfold inc
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  have hi : ∀ i : Fin 4, ∑ e : V × V, (if orient (q i) (q (i + 1)) = e then sgn (q i) (q (i + 1))
      else 0) * d (c e.1) (c e.2) = d (c (q i)) (c (q (i + 1))) := by
    intro i
    rw [Finset.sum_eq_single (orient (q i) (q (i + 1)))]
    · simp only [↓reduceIte]
      exact step_val c (fun h => irr _ (h ▸ hq i)) (hc _ _ (hq i))
    · intro b _ hb; simp [Ne.symm hb]
    · intro h; exact absurd (Finset.mem_univ _) h
  rw [Finset.sum_congr rfl (fun i _ => hi i), Fin.sum_univ_four]
  show d (c (q 0)) (c (q 1)) + d (c (q 1)) (c (q 2)) + d (c (q 2)) (c (q 3)) +
    d (c (q 3)) (c (q 0)) = 0
  exact d_square _ _ _ _ (hc _ _ (hq 0)) (hc _ _ (hq 1)) (hc _ _ (hq 2)) (hc _ _ (hq 3))

/-- 300.3 Winding certificate refutes 3-colourability. -/
theorem winding_cert (adj : V → V → Prop) (irr : ∀ x, ¬ adj x x) {S : Type*} [Fintype S]
    (sq : S → Fin 4 → V) (hsq : ∀ s i, adj (sq s i) (sq s (i + 1))) (lam : S → ℤ)
    (z : V × V → ℤ) (hz : ∀ e, 2 * z e = ∑ s, inc (sq s) e * lam s)
    (hpar : (∑ e, z e) % 2 = 1) : ¬ ∃ c : V → Fin 3, ∀ a b, adj a b → c a ≠ c b := by
  rintro ⟨c, hc⟩
  exact winding_abstract (fun e s => inc (sq s) e) (fun e => d (c e.1) (c e.2))
    (fun e => d_odd _ _) (fun s => square_zero adj irr c hc (sq s) (hsq s)) lam z hz hpar

end graph
end PNP001.T300

#print axioms PNP001.T300.winding_abstract
#print axioms PNP001.T300.winding_cert
