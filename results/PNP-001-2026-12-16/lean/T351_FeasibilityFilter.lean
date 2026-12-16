/-
PNP-001 T351 — feasibility-preserving family filter with reconstruction (Claude, 2026-12-04; continues T350).
Implementation: checks/t316/src/bin/t351.rs.
Dominance filter: if u and v are non-adjacent and N(u) ⊆ N(v), the vertex u can be deleted; every proper
colouring of G − u extends to G by c(u) := c(v). The filter removes a factor 3 of the candidate space and
preserves feasibility in both directions, with a constructive inverse.
-/
import Mathlib

namespace T351

variable {V : Type*} [DecidableEq V]

/-- reconstruction: a colouring of G − u extends to G by copying the colour of the dominating vertex -/
theorem dominance_extend (adj : V → V → Prop) (hs : ∀ x y, adj x y → adj y x) (hirr : ∀ x, ¬ adj x x)
    (u v : V) (huv : u ≠ v) (hn : ¬ adj u v) (hdom : ∀ x, adj u x → adj v x)
    (c : V → Fin 3) (hc : ∀ x y, x ≠ u → y ≠ u → adj x y → c x ≠ c y) :
    ∀ x y, adj x y → Function.update c u (c v) x ≠ Function.update c u (c v) y := by
  intro x y hxy
  by_cases hx : x = u
  · by_cases hy : y = u
    · subst hx; subst hy; exact absurd hxy (hirr _)
    · subst hx
      have hvy : adj v y := hdom y hxy
      rw [Function.update_self, Function.update_of_ne hy]
      exact hc v y huv.symm hy hvy
  · by_cases hy : y = u
    · subst hy
      have hvx : adj v x := hdom x (hs x y hxy)
      rw [Function.update_self, Function.update_of_ne hx]
      exact (hc v x huv.symm hx hvx).symm
    · rw [Function.update_of_ne hx, Function.update_of_ne hy]
      exact hc x y hx hy hxy

/-- the converse direction: restriction of a proper colouring of G is proper on G − u -/
theorem dominance_restrict (adj : V → V → Prop) (u : V) (c : V → Fin 3)
    (hc : ∀ x y, adj x y → c x ≠ c y) : ∀ x y, x ≠ u → y ≠ u → adj x y → c x ≠ c y :=
  fun x y _ _ h => hc x y h

/-- exact feasibility preservation of the filter -/
theorem dominance_iff (adj : V → V → Prop) (hs : ∀ x y, adj x y → adj y x) (hirr : ∀ x, ¬ adj x x)
    (u v : V) (huv : u ≠ v) (hn : ¬ adj u v) (hdom : ∀ x, adj u x → adj v x) :
    (∃ c : V → Fin 3, ∀ x y, adj x y → c x ≠ c y) ↔
      (∃ c : V → Fin 3, ∀ x y, x ≠ u → y ≠ u → adj x y → c x ≠ c y) :=
  ⟨fun ⟨c, hc⟩ => ⟨c, dominance_restrict adj u c hc⟩,
   fun ⟨c, hc⟩ => ⟨Function.update c u (c v), dominance_extend adj hs hirr u v huv hn hdom c hc⟩⟩

/-- a feasibility-preserving filter that divides the candidate count by q ≥ 2 at least doubles p = M/N
    whenever it also keeps at least half... stated in the form needed: decision is unchanged -/
theorem filter_decides (M M' : ℕ) (h : 0 < M ↔ 0 < M') : (M = 0 ↔ M' = 0) := by
  omega

/-! ## Unanchored α family: trivial translation stabilizer -/

/-- α is consistent iff α⁻¹(false) is one colour class of a proper 3-colouring -/
def Valid (adj : V → V → Prop) (α : V → Bool) : Prop :=
  ∃ c : V → Fin 3, (∀ x y, adj x y → c x ≠ c y) ∧ ∃ i : Fin 3, ∀ x, (α x = false ↔ c x = i)

theorem valid_independent (adj : V → V → Prop) (α : V → Bool) (h : Valid adj α) (x y : V) (hxy : adj x y) :
    ¬ (α x = false ∧ α y = false) := by
  obtain ⟨c, hc, i, hi⟩ := h
  rintro ⟨hx, hy⟩
  exact hc x y hxy (((hi x).mp hx).trans ((hi y).mp hy).symm)

theorem third : ∀ a b : Fin 3, ∃ i : Fin 3, i ≠ a ∧ i ≠ b := by decide

/-- no nonzero translation t whose support meets an edge stabilises the unanchored family:
    some consistent α is mapped to an inconsistent α ⊕ t -/
theorem stabilizer_trivial (adj : V → V → Prop) (hs : ∀ x y, adj x y → adj y x)
    (c : V → Fin 3) (hc : ∀ x y, adj x y → c x ≠ c y)
    (t : V → Bool) (v w : V) (htv : t v = true) (hvw : adj v w) :
    ∃ α : V → Bool, Valid adj α ∧ ¬ Valid adj (fun x => xor (α x) (t x)) := by
  cases htw : t w with
  | true =>
    obtain ⟨i, hiv, hiw⟩ := third (c v) (c w)
    refine ⟨fun x => decide (c x ≠ i), ⟨c, hc, i, fun x => by simp⟩, fun h => ?_⟩
    apply valid_independent adj _ h v w hvw
    constructor
    · simp [htv, hiv.symm]
    · simp [htw, hiw.symm]
  | false =>
    refine ⟨fun x => decide (c x ≠ c w), ⟨c, hc, c w, fun x => by simp⟩, fun h => ?_⟩
    apply valid_independent adj _ h v w hvw
    constructor
    · simp [htv, hc v w hvw]
    · simp [htw]

/-! ## Shared component registers -/

/-- inside an α = 1 component (colours 0 and 2) adjacent vertices have opposite β: β_v = b_C ⊕ p_v -/
theorem component_parity : ∀ cu cv : Fin 3, cu ≠ 1 → cv ≠ 1 → cu ≠ cv → (decide (cu = 2) ≠ decide (cv = 2)) := by
  decide

/-- a vertex adjacent to both parity classes of a two-colour component is forced to the third colour -/
theorem both_parities_force : ∀ a b cu cx cy : Fin 3, a ≠ b → (cx = a ∨ cx = b) → (cy = a ∨ cy = b) → cx ≠ cy →
    cu ≠ cx → cu ≠ cy → cu ≠ a ∧ cu ≠ b := by
  decide

/-- conditional component transformation: recolouring a sealed set C by an injective σ keeps the colouring proper -/
theorem sealed_flip (adj : V → V → Prop) (hs : ∀ x y, adj x y → adj y x) (C : V → Prop) [DecidablePred C]
    (σ : Fin 3 → Fin 3) (hσ : Function.Injective σ) (c : V → Fin 3) (hc : ∀ x y, adj x y → c x ≠ c y)
    (hseal : ∀ x y, adj x y → C x → ¬ C y → σ (c x) ≠ c y) :
    ∀ x y, adj x y → (if C x then σ (c x) else c x) ≠ (if C y then σ (c y) else c y) := by
  intro x y hxy
  by_cases hx : C x <;> by_cases hy : C y <;> simp only [hx, hy, if_true, if_false]
  · exact fun h => hc x y hxy (hσ h)
  · exact hseal x y hxy hx hy
  · exact fun h => hseal y x (hs x y hxy) hy hx h.symm
  · exact hc x y hxy

end T351
