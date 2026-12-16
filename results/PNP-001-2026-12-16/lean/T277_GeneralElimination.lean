import Mathlib

/-!
# PNP-001 · T277 — General symbolic elimination over F₂ and the rank-2 closure obstruction

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Builds on T276 (affine-pair representation of Positive Exact-One, exact and linear-size).
* Identities 277.1–277.3 were proposed in the T277 owner directive (derived by ChatGPT);
  they are verified here, not originated here.
* NEW in T277 (Claude, 2026-12-03), kernel-verified:
  - 277.4 witness reconstruction `x = ⋁ mᵢaᵢ` for simultaneous elimination;
  - 277.5 whole-system obstruction: an irreducible T276-residual system `Q` (two pairs,
    four variables, no further constraints) whose exact elimination of `x` has a
    solution set that NO conjunction of affine equations / affine pairs (rank ≤ 2)
    defines. Since `Q` is the entire system, the "remaining ideal" `I` imposes nothing:
    there is no `q` of rank ≤ 2 with `p − q ∈ I`. Global context cannot repair it here.
  Scope of 277.5: it is an obstruction to the *fixed-variable* step (eliminate `x`, then
  close in rank ≤ 2). For this `Q` another elimination order succeeds; the choice of order
  is therefore part of the open obligation. No claim about the complexity of the class.
-/

namespace PNP001.T277

/-! ## 277.1 Normalisation `(x+a)(x+b) = (x+a)(1+a+b)` (Boolean values). -/
theorem normalise : ∀ x a b : ZMod 2, (x + a) * (x + b) = (x + a) * (1 + a + b) := by decide

/-! ## 277.2 One-coefficient elimination `∃x, A + xB = 0 ⇔ A(1+B) = 0`. -/
theorem elim_linear : ∀ A B : ZMod 2, (∃ x, A + x * B = 0) ↔ A * (1 + B) = 0 := by decide

/-! ## 277.3 Simultaneous elimination: `∃x ∀i (x+aᵢ)mᵢ = 0 ⇔ ∀i,j mᵢmⱼ(aᵢ+aⱼ) = 0`. -/

/-- Boolean OR on F₂. -/
def bor (u v : ZMod 2) : ZMod 2 := u + v + u * v

/-- Reconstructed witness `⋁ mᵢ aᵢ`. -/
def witness (L : List (ZMod 2 × ZMod 2)) : ZMod 2 := (L.map fun p => p.2 * p.1).foldr bor 0

theorem pair_consequence : ∀ x a b m n : ZMod 2,
    (x + a) * m = 0 → (x + b) * n = 0 → m * n * (a + b) = 0 := by decide

theorem bor_key : ∀ c u v : ZMod 2, (u = 0 ∨ u = c) → (v = 0 ∨ v = c) →
    bor u v = 0 ∨ bor u v = c := by decide
theorem bor_unit : ∀ c u : ZMod 2, (u = 0 ∨ u = c) → bor u c = c := by decide

theorem fold_two_valued (c : ZMod 2) : ∀ l : List (ZMod 2),
    (∀ u ∈ l, u = 0 ∨ u = c) → c ∈ l → l.foldr bor 0 = c := by
  have key := bor_key c
  have fold01 : ∀ l : List (ZMod 2), (∀ u ∈ l, u = 0 ∨ u = c) → l.foldr bor 0 = 0 ∨ l.foldr bor 0 = c := by
    intro l; induction l with
    | nil => simp
    | cons u l ih =>
      intro h; simp only [List.foldr_cons]
      exact key _ _ (h u (by simp)) (ih fun v hv => h v (by simp [hv]))
  intro l; induction l with
  | nil => simp
  | cons u l ih =>
    intro h hc
    simp only [List.foldr_cons]
    have hl : ∀ v ∈ l, v = 0 ∨ v = c := fun v hv => h v (by simp [hv])
    have absorb : ∀ u v : ZMod 2, (v = 0 ∨ v = u) → bor u v = u := by decide
    have unit := bor_unit c
    rcases List.mem_cons.1 hc with rfl | hc'
    · exact absorb _ _ (fold01 l hl)
    · rw [ih hl hc']; exact unit u (h u (by simp))

theorem simultaneous_elim (L : List (ZMod 2 × ZMod 2)) :
    (∃ x, ∀ p ∈ L, (x + p.1) * p.2 = 0) ↔
    ∀ p ∈ L, ∀ q ∈ L, p.2 * q.2 * (p.1 + q.1) = 0 := by
  constructor
  · rintro ⟨x, hx⟩ p hp q hq; exact pair_consequence x _ _ _ _ (hx p hp) (hx q hq)
  · intro h
    exact ⟨witness L, (witness_ok L h)⟩
where
  /-- 277.4 the reconstructed witness satisfies every constraint. -/
  witness_ok (L : List (ZMod 2 × ZMod 2))
      (h : ∀ p ∈ L, ∀ q ∈ L, p.2 * q.2 * (p.1 + q.1) = 0) :
      ∀ p ∈ L, (witness L + p.1) * p.2 = 0 := by
    have z2self : ∀ a : ZMod 2, a + a = 0 := by decide
    intro p hp
    have z01 : ∀ v : ZMod 2, v = 0 ∨ v = 1 := by decide
    rcases z01 p.2 with h2 | h2
    · simp [h2]
    · have hw : witness L = p.1 := by
        apply fold_two_valued
        · intro u hu
          obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hu
          have := h p hp q hq
          rw [h2] at this
          rcases z01 q.2 with h3 | h3
          · left; simp [h3]
          · right; rw [h3] at this ⊢
            have : ∀ a b : ZMod 2, 1 * 1 * (a + b) = 0 → 1 * b = a := by decide
            exact this _ _ ‹_›
        · exact List.mem_map.2 ⟨p, hp, by simp [h2]⟩
      rw [hw, h2, z2self]; simp

/-! ## 277.5 Whole-system obstruction to rank-≤2 closure.
System `Q` on `(x, y₀, y₁, y₂)`: pairs `x · y₀ = 0` and `(x + y₂) · y₁ = 0`
(both irreducible in the sense of T276). Eliminating `x` (277.3) gives the cubic
`y₀ y₁ y₂ = 0`; its solution set is `F₂³ ∖ {(1,1,1)}`.
Affine forms on `F₂³` are written `c + l₀y₀ + l₁y₁ + l₂y₂`. -/

def S (y₀ y₁ y₂ : ZMod 2) : Prop := ∃ x : ZMod 2, x * y₀ = 0 ∧ (x + y₂) * y₁ = 0

instance (y₀ y₁ y₂ : ZMod 2) : Decidable (S y₀ y₁ y₂) := by unfold S; infer_instance

def aff (f : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) (y₀ y₁ y₂ : ZMod 2) : ZMod 2 :=
  f.1 + f.2.1 * y₀ + f.2.2.1 * y₁ + f.2.2.2 * y₂

theorem S_eq_cubic : ∀ y₀ y₁ y₂ : ZMod 2, S y₀ y₁ y₂ ↔ y₀ * y₁ * y₂ = 0 := by decide

theorem hole : ¬ S 1 1 1 := by decide

/-- Every affine pair (hence every affine equation `(ℓ,ℓ)`) valid on `S` is valid at the hole. -/
theorem pair_valid_at_hole : ∀ f g : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2,
    (∀ y₀ y₁ y₂ : ZMod 2, S y₀ y₁ y₂ → aff f y₀ y₁ y₂ * aff g y₀ y₁ y₂ = 0) →
    aff f 1 1 1 * aff g 1 1 1 = 0 := by
  decide

/-- 277.5 No conjunction of rank-≤2 constraints defines `∃x. Q`. -/
theorem no_rank_two_closure :
    ¬ ∃ Qs : List ((ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) × (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2)),
      ∀ y₀ y₁ y₂, S y₀ y₁ y₂ ↔ ∀ q ∈ Qs, aff q.1 y₀ y₁ y₂ * aff q.2 y₀ y₁ y₂ = 0 := by
  rintro ⟨Qs, h⟩
  exact hole ((h 1 1 1).2 fun q hq =>
    pair_valid_at_hole q.1 q.2 fun y₀ y₁ y₂ hs => (h y₀ y₁ y₂).1 hs q hq)

end PNP001.T277

#print axioms PNP001.T277.normalise
#print axioms PNP001.T277.elim_linear
#print axioms PNP001.T277.simultaneous_elim
#print axioms PNP001.T277.no_rank_two_closure
