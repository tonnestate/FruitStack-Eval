import Mathlib

/-!
# PNP-001 · T284 — Exact-One variable elimination without cofactors

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* The elimination identity and witness `x = 1 ⊕ a₁ ⊕ b₁` are from the T284 owner
  directive; verified here (284.1, 284.2).
* NEW (Claude, 2026-12-03), kernel-verified:
  - 284.3 local construction: exactly `k` exclusions and `k−1` XOR equations;
  - 284.4 every produced constraint is an affine pair in the T276 sense
    (`ab = 0` is the pair `(a,b)`, `a⊕b⊕a₁⊕b₁ = 0` is the pair `(ℓ,ℓ)`), so one
    elimination maps Exact-One clauses into the T276 affine-pair class.
-/

namespace PNP001.T284

def E (x a b : Bool) : Prop := x.toNat + a.toNat + b.toNat = 1

theorem E_iff : ∀ x a b : Bool, E x a b ↔ ((a && b) = false ∧ x = !(a ^^ b)) := by
  intro x a b; cases x <;> cases a <;> cases b <;> simp [E]

/-- 284.1 Elimination identity (k ≥ 1: head pair `p₁`, tail `L`). -/
theorem elim_identity (p₁ : Bool × Bool) (L : List (Bool × Bool)) :
    (∃ x, ∀ p ∈ p₁ :: L, E x p.1 p.2) ↔
    (∀ p ∈ p₁ :: L, (p.1 && p.2) = false) ∧ (∀ p ∈ L, (p.1 ^^ p.2) = (p₁.1 ^^ p₁.2)) := by
  simp only [E_iff]
  constructor
  · rintro ⟨x, hx⟩
    refine ⟨fun p hp => (hx p hp).1, fun p hp => ?_⟩
    have h1 := (hx p₁ (by simp)).2
    have h2 := (hx p (by simp [hp])).2
    rw [h1] at h2
    simpa using h2.symm
  · rintro ⟨hex, hxor⟩
    refine ⟨!(p₁.1 ^^ p₁.2), fun p hp => ⟨hex p hp, ?_⟩⟩
    rcases List.mem_cons.1 hp with rfl | hp
    · rfl
    · rw [hxor p hp]

/-- 284.2 Witness reconstruction. -/
theorem witness (p₁ : Bool × Bool) (L : List (Bool × Bool))
    (h : (∀ p ∈ p₁ :: L, (p.1 && p.2) = false) ∧ (∀ p ∈ L, (p.1 ^^ p.2) = (p₁.1 ^^ p₁.2))) :
    ∀ p ∈ p₁ :: L, E (!(p₁.1 ^^ p₁.2)) p.1 p.2 := by
  intro p hp
  rw [E_iff]
  refine ⟨h.1 p hp, ?_⟩
  rcases List.mem_cons.1 hp with rfl | hp
  · rfl
  · rw [h.2 p hp]

/-! ## 284.3 Symbolic construction on variable indices. -/
inductive Con
  | excl (a b : ℕ)              -- a · b = 0
  | xorEq (a b c d : ℕ)         -- a ⊕ b = c ⊕ d

def Con.holds (x : ℕ → Bool) : Con → Prop
  | .excl a b => (x a && x b) = false
  | .xorEq a b c d => (x a ^^ x b) = (x c ^^ x d)

/-- Eliminate a variable occurring in clauses `E(v, aᵢ, bᵢ)`, `v ∉ {aᵢ, bᵢ}`. -/
def elimV (p₁ : ℕ × ℕ) (L : List (ℕ × ℕ)) : List Con :=
  (p₁ :: L).map (fun p => .excl p.1 p.2) ++ L.map (fun p => .xorEq p.1 p.2 p₁.1 p₁.2)

theorem elimV_length (p₁ : ℕ × ℕ) (L : List (ℕ × ℕ)) :
    (elimV p₁ L).length = (L.length + 1) + L.length := by
  simp [elimV]; omega

theorem elimV_exact (p₁ : ℕ × ℕ) (L : List (ℕ × ℕ)) (x : ℕ → Bool) :
    (∃ v, ∀ p ∈ p₁ :: L, E v (x p.1) (x p.2)) ↔ ∀ c ∈ elimV p₁ L, c.holds x := by
  constructor
  · rintro ⟨v, hv⟩ c hc
    rcases List.mem_append.1 hc with hc | hc
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hc
      exact ((E_iff _ _ _).1 (hv p hp)).1
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hc
      have h1 := ((E_iff _ _ _).1 (hv p (List.mem_cons_of_mem _ hp))).2
      have h2 := ((E_iff _ _ _).1 (hv p₁ List.mem_cons_self)).2
      rw [h1] at h2
      simpa [Con.holds] using h2
  · intro h
    refine ⟨!(x p₁.1 ^^ x p₁.2), fun p hp => (E_iff _ _ _).2 ⟨?_, ?_⟩⟩
    · exact h _ (List.mem_append_left _ (List.mem_map.2 ⟨p, hp, rfl⟩))
    · rcases List.mem_cons.1 hp with rfl | hp
      · rfl
      · have := h _ (List.mem_append_right _ (List.mem_map.2 ⟨p, hp, rfl⟩))
        simp only [Con.holds] at this
        rw [this]

/-! ## 284.4 Produced constraints are T276 affine pairs over F₂. -/
def toZ (b : Bool) : ZMod 2 := if b then 1 else 0

theorem excl_is_pair (u v : Bool) : (u && v) = false ↔ toZ u * toZ v = 0 := by
  cases u <;> cases v <;> decide

theorem xor_is_pair (a b c d : Bool) :
    (a ^^ b) = (c ^^ d) ↔ (toZ a + toZ b + toZ c + toZ d) * (toZ a + toZ b + toZ c + toZ d) = 0 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

end PNP001.T284

#print axioms PNP001.T284.elim_identity
#print axioms PNP001.T284.witness
#print axioms PNP001.T284.elimV_exact
#print axioms PNP001.T284.xor_is_pair
