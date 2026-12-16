/-
PNP-001 T349 — asynchronous bidirectional algebraic streaming (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t349.rs.
§1 differential contraction: Δ(AB) = (ΔA)B + A(ΔB) + (ΔA)(ΔB) in every ring.
§2 asynchronous saturation: operators f_i that are monotone and deflationary on a partial order.
   soundness: every reachable state lies above every common fixed point below the start (no solution is lost);
   order independence: two schedules that both end in a common fixed point end in the same state;
   termination: with a measure μ that strictly drops on every changing step, any schedule performs at most
   μ(x₀) changing steps.
§3 parallel acceleration is not elimination of work: W operations on p processors need at least ⌈W/p⌉ rounds.
-/
import Mathlib

namespace T349

/-! ## 1. Differential contraction -/

theorem delta_mul {R : Type*} [Ring R] (A B dA dB : R) :
    (A + dA) * (B + dB) - A * B = dA * B + A * dB + dA * dB := by
  noncomm_ring

/-! ## 2. Asynchronous saturation -/

variable {α ι : Type*} [PartialOrder α]

/-- states reachable from x₀ by applying the operators in any order -/
inductive Reach (f : ι → α → α) (x₀ : α) : α → Prop
  | start : Reach f x₀ x₀
  | step (i : ι) {s : α} : Reach f x₀ s → Reach f x₀ (f i s)

theorem reach_le (f : ι → α → α) (hdefl : ∀ i x, f i x ≤ x) (x₀ : α) :
    ∀ s, Reach f x₀ s → s ≤ x₀ := by
  intro s h
  induction h with
  | start => exact le_refl _
  | step i _ ih => exact le_trans (hdefl i _) ih

/-- soundness: nothing below the start that every operator fixes is ever removed -/
theorem sound (f : ι → α → α) (hmono : ∀ i, Monotone (f i)) (x₀ q : α) (hq : ∀ i, f i q = q)
    (hq0 : q ≤ x₀) : ∀ s, Reach f x₀ s → q ≤ s := by
  intro s h
  induction h with
  | start => exact hq0
  | step i _ ih => rw [← hq i]; exact hmono i ih

/-- order independence: any two terminal states of asynchronous schedules coincide -/
theorem order_independent (f : ι → α → α) (hmono : ∀ i, Monotone (f i)) (hdefl : ∀ i x, f i x ≤ x)
    (x₀ s₁ s₂ : α) (h₁ : Reach f x₀ s₁) (h₂ : Reach f x₀ s₂)
    (hf₁ : ∀ i, f i s₁ = s₁) (hf₂ : ∀ i, f i s₂ = s₂) : s₁ = s₂ :=
  le_antisymm
    (sound f hmono x₀ s₁ hf₁ (reach_le f hdefl x₀ s₁ h₁) s₂ h₂)
    (sound f hmono x₀ s₂ hf₂ (reach_le f hdefl x₀ s₂ h₂) s₁ h₁)

/-- run a schedule (list of operator indices) -/
def run (f : ι → α → α) : List ι → α → α
  | [], x => x
  | i :: l, x => run f l (f i x)

/-- number of steps of a schedule that change the state -/
def changes [DecidableEq α] (f : ι → α → α) : List ι → α → ℕ
  | [], _ => 0
  | i :: l, x => (if f i x = x then 0 else 1) + changes f l (f i x)

theorem run_reach (f : ι → α → α) (x₀ : α) : ∀ (l : List ι) (x : α), Reach f x₀ x → Reach f x₀ (run f l x) := by
  intro l
  induction l with
  | nil => intro x h; exact h
  | cons i l ih => intro x h; exact ih (f i x) (Reach.step i h)

/-- termination: at most μ(x) changing steps in any schedule -/
theorem termination [DecidableEq α] (f : ι → α → α) (μ : α → ℕ)
    (hμ : ∀ i x, f i x ≠ x → μ (f i x) < μ x) :
    ∀ (l : List ι) (x : α), μ (run f l x) + changes f l x ≤ μ x := by
  intro l
  induction l with
  | nil => intro x; simp [run, changes]
  | cons i l ih =>
    intro x
    have h := ih (f i x)
    by_cases hx : f i x = x
    · simp only [run, changes, hx, if_true, zero_add]
      rw [hx] at h; exact h
    · have := hμ i x hx
      simp only [run, changes, hx, if_false]
      omega

/-! ## 3. Parallel acceleration versus work -/

theorem parallel_rounds (W p T : ℕ) (h : W ≤ p * T) : W / p ≤ T := by
  rcases Nat.eq_zero_or_pos p with hp | hp
  · subst hp; simp
  · exact Nat.div_le_of_le_mul h

end T349
