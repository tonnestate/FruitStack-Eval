/-
PNP-001 T344 — reversible algebraic compression and recombination (owner directives 2026-12-04; by Claude).
Implementation: checks/t316/src/bin/pnp.rs (encoder → kernel K + reconstruction program R → solver → decoder).
§1 reversible composition: (Tₙ ∘ … ∘ T₁)⁻¹ = T₁⁻¹ ∘ … ∘ Tₙ⁻¹ (list form); reconstruction invariant
   σ δ = 1 ⇒ δ = σ⁻¹ (recompute instead of storing history, cf. arXiv 2610.22367 §BM).
§2 peel reconstruction: a vertex with ≤ 2 coloured neighbours always has a free colour.
§3 affine autoencoder: Walsh–Hadamard law Σ_x (−1)^{x·y} = 2^k [y = 0], i.e. H^{⊗k} maps the uniform
   superposition on F₂^k to |0^k⟩; latent weight law Σ_α 2^{k_α} = #solutions (fibres of size 2^{k_α}).
§4 2-adic decision limit: N mod 2^p decides N > 0 iff p exceeds log₂ N for every candidate N; for every p
   there is N > 0 with N ≡ 0 (mod 2^p).
-/
import Mathlib

namespace T344

/-! ## 1. Reversible composition and reconstruction invariant -/

/-- composition of a list of reversible transformations (first element applied first) -/
def comp {α : Type*} : List (α ≃ α) → (α ≃ α)
  | [] => Equiv.refl α
  | t :: ts => t.trans (comp ts)

/-- inverse composition: apply the inverses in reverse order -/
def invComp {α : Type*} : List (α ≃ α) → (α ≃ α)
  | [] => Equiv.refl α
  | t :: ts => (invComp ts).trans t.symm

theorem comp_inverse {α : Type*} (ts : List (α ≃ α)) : (comp ts).symm = invComp ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => ext x; simp [comp, invComp, ← ih]

theorem decode_encode {α : Type*} (ts : List (α ≃ α)) (x : α) : invComp ts (comp ts x) = x := by
  rw [← comp_inverse]; exact (comp ts).symm_apply_apply x

theorem reconstruct {K : Type*} [DivisionRing K] (σ δ : K) (h : σ * δ = 1) : δ = σ⁻¹ :=
  (eq_inv_of_mul_eq_one_right h)

/-! ## 2. Peel reconstruction -/

theorem peel_free : ∀ a b : Fin 3, ∃ c : Fin 3, c ≠ a ∧ c ≠ b := by decide

/-! ## 3. Affine autoencoder -/

theorem walsh_hadamard (k : ℕ) (y : Fin k → Fin 2) :
    ∑ x : Fin k → Fin 2, ∏ i, ((-1 : ℤ) ^ ((x i).val * (y i).val)) = if y = 0 then 2 ^ k else 0 := by
  rw [← Fintype.prod_sum (fun i (a : Fin 2) => (-1 : ℤ) ^ (a.val * (y i).val))]
  have h1 : ∀ i, ∑ a : Fin 2, (-1 : ℤ) ^ (a.val * (y i).val) = if y i = 0 then 2 else 0 := by
    intro i; generalize y i = b; fin_cases b <;> simp [Fin.sum_univ_two]
  simp_rw [h1]
  split_ifs with hy
  · subst hy; simp
  · obtain ⟨i, hi⟩ : ∃ i, y i ≠ 0 := by
      by_contra h; push_neg at h; exact hy (funext h)
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])

/-- latent weight law: a solution set fibred over α with fibre sizes 2^{k α} has Σ_α 2^{k α} elements;
this is ‖Σ_α 2^{k_α/2} |α⟩‖², the norm the latent register must carry. -/
theorem latent_weight {A B : Type*} [DecidableEq A] (T : Finset (A × B)) (k : A → ℕ)
    (h : ∀ a ∈ T.image Prod.fst, (T.filter (fun x => x.1 = a)).card = 2 ^ k a) :
    T.card = ∑ a ∈ T.image Prod.fst, 2 ^ k a := by
  rw [Finset.card_eq_sum_card_image Prod.fst T]
  exact Finset.sum_congr rfl (fun a ha => h a ha)

/-! ## 4. 2-adic decision limit -/

theorem two_adic_decides (N p : ℕ) (h0 : 0 < N) (hp : N < 2 ^ p) : N % 2 ^ p ≠ 0 := by
  rw [Nat.mod_eq_of_lt hp]; omega

theorem two_adic_blind (p : ℕ) : ∃ N : ℕ, 0 < N ∧ N % 2 ^ p = 0 :=
  ⟨2 ^ p, Nat.pos_of_ne_zero (by positivity), Nat.mod_self _⟩

end T344
