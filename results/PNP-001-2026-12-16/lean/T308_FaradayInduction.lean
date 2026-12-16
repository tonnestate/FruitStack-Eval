/-
PNP-001 T308 — exactness of the edge-insertion ("Faraday induction") law (owner directive
"Constructive Faraday Induction", 2026-12-04; formalised by Claude). Implementation: checks/t308/induct.rs.
Convention (T306 representation): new edge (u,v), d = t_u − t_v, D = p_u − p_v, δ = 3w − D − 2d.
§1 integer law:  ∃ d ∈ [ℓ,h] with δ odd, |δ| ≤ 1  ⇔  D + 2ℓ − 1 ≤ 3w ≤ D + 2h + 1 ∧ w ≡ D + 1 (mod 2).
§2 the achievable differences of a system of difference constraints form an integer interval
   (min-lattice + translation + discrete intermediate-value theorem).
§3 combined: with ℓ, h the extreme achievable differences, the law describes EXACTLY the windings w for which the
   enlarged system is feasible (earlier windings fixed).
-/
import Mathlib

namespace T308

/-! ## 1. Integer law -/

theorem law_exact (D l h w : ℤ) (hlh : l ≤ h) :
    (∃ d, l ≤ d ∧ d ≤ h ∧ Odd (3 * w - D - 2 * d) ∧ -1 ≤ 3 * w - D - 2 * d ∧ 3 * w - D - 2 * d ≤ 1) ↔
      (D + 2 * l - 1 ≤ 3 * w ∧ 3 * w ≤ D + 2 * h + 1 ∧ (w - D - 1) % 2 = 0) := by
  constructor
  · rintro ⟨d, h1, h2, ho, h3, h4⟩
    have := Int.odd_iff.mp ho
    omega
  · rintro ⟨h1, h2, hp⟩
    by_cases hd : l ≤ (3 * w - D - 1) / 2
    · refine ⟨(3 * w - D - 1) / 2, hd, ?_, Int.odd_iff.mpr ?_, ?_, ?_⟩ <;> omega
    · have hx : (3 * w - D - 1) / 2 < l := lt_of_not_ge hd
      refine ⟨(3 * w - D - 1) / 2 + 1, ?_, ?_, Int.odd_iff.mpr ?_, ?_, ?_⟩
      · omega
      · omega
      · omega
      · omega
      · omega

/-- The hypothesis ℓ ≤ h is necessary: D = 0, ℓ = 2, h = 1, w = 1 satisfies the law but no d ∈ [ℓ,h] exists. -/
theorem law_needs_nonempty :
    (0 + 2 * 2 - 1 ≤ 3 * 1 ∧ 3 * 1 ≤ 0 + 2 * 1 + 1 ∧ ((1 : ℤ) - 0 - 1) % 2 = 0) ∧
      ¬ ∃ d : ℤ, 2 ≤ d ∧ d ≤ 1 := by
  refine ⟨by norm_num, ?_⟩; rintro ⟨d, h1, h2⟩; omega

/-- The extension set is the parity class w ≡ D+1 (mod 2) inside an explicit integer interval. -/
theorem extension_interval (D l h w : ℤ) :
    (D + 2 * l - 1 ≤ 3 * w ∧ 3 * w ≤ D + 2 * h + 1) ↔
      ((D + 2 * l - 1 + 2) / 3 ≤ w ∧ w ≤ (D + 2 * h + 1) / 3) := by omega

/-! ## 2. Achievable differences form an interval -/

variable {V : Type*}

/-- Feasibility of a potential for difference constraints t y − t x ≤ c, arcs (x, y, c). -/
def Feas (arcs : Set (V × V × ℤ)) (t : V → ℤ) : Prop := ∀ a ∈ arcs, t a.2.1 - t a.1 ≤ a.2.2

theorem feas_min {arcs : Set (V × V × ℤ)} {t₁ t₂ : V → ℤ} (h₁ : Feas arcs t₁) (h₂ : Feas arcs t₂) :
    Feas arcs (fun x => min (t₁ x) (t₂ x)) := by
  intro a ha; have := h₁ a ha; have := h₂ a ha; simp only; omega

theorem feas_shift {arcs : Set (V × V × ℤ)} {t : V → ℤ} (h : Feas arcs t) (k : ℤ) :
    Feas arcs (fun x => t x + k) := by
  intro a ha; have := h a ha; simp only; omega

/-- Discrete intermediate-value theorem for unit-step integer sequences. -/
theorem discrete_ivt (f : ℤ → ℤ) (hf : ∀ k, f k ≤ f (k + 1) + 1 ∧ f (k + 1) ≤ f k + 1) (k₀ d : ℤ) :
    ∀ n : ℕ, f k₀ ≤ d → d ≤ f (k₀ + n) → ∃ k, f k = d := by
  intro n
  induction n with
  | zero => intro h1 h2; exact ⟨k₀, by simp at h2; omega⟩
  | succ n ih =>
    intro h1 h2
    by_cases hn : d ≤ f (k₀ + n)
    · exact ih h1 hn
    · refine ⟨k₀ + (n + 1 : ℕ), ?_⟩
      have := (hf (k₀ + n)).2
      push_cast at h2 ⊢
      rw [← add_assoc] at h2 ⊢
      omega

/-- Every integer between two achievable differences t_u − t_v is achievable (u, v fixed). -/
theorem differences_interval {arcs : Set (V × V × ℤ)} {t₁ t₂ : V → ℤ} (h₁ : Feas arcs t₁) (h₂ : Feas arcs t₂)
    (u v : V) (d : ℤ) (ha : t₁ u - t₁ v ≤ d) (hb : d ≤ t₂ u - t₂ v) :
    ∃ t, Feas arcs t ∧ t u - t v = d := by
  let g : ℤ → V → ℤ := fun k x => min (t₂ x) (t₁ x + k)
  let f : ℤ → ℤ := fun k => g k u - g k v
  have hf : ∀ k, f k ≤ f (k + 1) + 1 ∧ f (k + 1) ≤ f k + 1 := by intro k; simp only [f, g]; omega
  let k₀ := min (t₂ u - t₁ u) (t₂ v - t₁ v)
  let k₁ := max (t₂ u - t₁ u) (t₂ v - t₁ v)
  have e0 : f k₀ = t₁ u - t₁ v := by simp only [f, g, k₀]; omega
  have e1 : f (k₀ + ((k₁ - k₀).toNat : ℕ)) = t₂ u - t₂ v := by
    have : ((k₁ - k₀).toNat : ℤ) = k₁ - k₀ := Int.toNat_of_nonneg (by omega)
    rw [this]; simp only [f, g, k₁, k₀]; omega
  obtain ⟨k, hk⟩ := discrete_ivt f hf k₀ d _ (by rw [e0]; exact ha) (by rw [e1]; exact hb)
  exact ⟨g k, feas_min h₂ (feas_shift h₁ k), hk⟩

/-! ## 3. Exactness of the complete winding-extension set -/

/-- If ℓ and h are attained and are the extreme achievable values of t_u − t_v, then for every winding w of the
new edge: the enlarged system is feasible ⇔ the owner's law holds. -/
theorem extension_exact {arcs : Set (V × V × ℤ)} (u v : V) (D l h w : ℤ)
    (hl : ∃ t, Feas arcs t ∧ t u - t v = l) (hh : ∃ t, Feas arcs t ∧ t u - t v = h)
    (hext : ∀ t, Feas arcs t → l ≤ t u - t v ∧ t u - t v ≤ h) :
    (∃ t, Feas arcs t ∧ Odd (3 * w - D - 2 * (t u - t v)) ∧
        -1 ≤ 3 * w - D - 2 * (t u - t v) ∧ 3 * w - D - 2 * (t u - t v) ≤ 1) ↔
      (D + 2 * l - 1 ≤ 3 * w ∧ 3 * w ≤ D + 2 * h + 1 ∧ (w - D - 1) % 2 = 0) := by
  have hlh : l ≤ h := by obtain ⟨t, ft, et⟩ := hl; have := hext t ft; omega
  rw [← law_exact D l h w hlh]
  constructor
  · rintro ⟨t, ht, ho, h1, h2⟩
    exact ⟨t u - t v, (hext t ht).1, (hext t ht).2, ho, h1, h2⟩
  · rintro ⟨d, h1, h2, ho, h3, h4⟩
    obtain ⟨t₁, f₁, e₁⟩ := hl; obtain ⟨t₂, f₂, e₂⟩ := hh
    obtain ⟨t, ft, et⟩ := differences_interval f₁ f₂ u v d (by omega) (by omega)
    exact ⟨t, ft, by rw [et]; exact ho, by rw [et]; exact h3, by rw [et]; exact h4⟩

/-- Induction step over graph construction: G_{k+1} = G_k + e is feasible ⇔ SOME feasible state of G_k
(windings w_old, extremes ℓ(w_old), h(w_old)) has a nonempty extension set. The existential over earlier
winding states is not removed by §1–§3. -/
theorem induction_step {S : Type*} (ok : S → Prop) (l h D : S → ℤ) :
    (∃ s, ok s ∧ ∃ w, D s + 2 * l s - 1 ≤ 3 * w ∧ 3 * w ≤ D s + 2 * h s + 1 ∧ (w - D s - 1) % 2 = 0) ↔
      ∃ s, ok s ∧ D s + 2 * l s - 1 ≤ D s + 2 * h s + 1 - 0 ∧
        ∃ w, (D s + 2 * l s - 1 + 2) / 3 ≤ w ∧ w ≤ (D s + 2 * h s + 1) / 3 ∧ (w - D s - 1) % 2 = 0 := by
  constructor
  · rintro ⟨s, hs, w, h1, h2, h3⟩; exact ⟨s, hs, by omega, w, by omega, by omega, h3⟩
  · rintro ⟨s, hs, _, w, h1, h2, h3⟩; exact ⟨s, hs, w, by omega, by omega, h3⟩

end T308
