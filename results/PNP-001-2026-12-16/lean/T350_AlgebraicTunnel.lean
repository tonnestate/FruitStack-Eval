/-
PNP-001 T350 — asynchronous algebraic tunnel with interpolative reconstruction
(owner directive 2026-12-04; formalised by Claude). Implementation: checks/t316/src/bin/t350.rs.
§1 end-to-end exactness of a certified, pruned layered search:
   solve m s ⟺ a valid choice path of length m exists; pruning with certified-bad registers changes nothing.
§2 correction law Δq = (1+β)a + (1+α)b + ab for q = (1+α)(1+β); the correction is additive exactly up to the
   cross term ab′ + a′b, so it is linear on subspaces where that term vanishes (e.g. a = 0: pure β-correction).
§3 certified amplification: M′ = M, 2N′ ≤ N ⇒ p′ ≥ 2p; at most log₂ N₀ such halvings exist while M ≥ 1.
§4 interpolative receiver: a polynomial of degree < n is determined by n evaluations at distinct points.
-/
import Mathlib

namespace T350

/-! ## 1. End-to-end exactness -/

variable {σ C : Type*}

/-- execute a list of choices in a partial transition system -/
def exec (step : σ → C → Option σ) : List C → σ → Option σ
  | [], s => some s
  | c :: l, s => (step s c).bind (exec step l)

/-- the register "m further steps can be completed from s" -/
def solve (step : σ → C → Option σ) : ℕ → σ → Prop
  | 0, _ => True
  | m + 1, s => ∃ c s', step s c = some s' ∧ solve step m s'

/-- the same register with certified pruning: children marked bad are never requested -/
def solveP (step : σ → C → Option σ) (bad : ℕ → σ → Prop) : ℕ → σ → Prop
  | 0, _ => True
  | m + 1, s => ∃ c s', step s c = some s' ∧ ¬ bad m s' ∧ solveP step bad m s'

theorem solve_iff_path (step : σ → C → Option σ) :
    ∀ (m : ℕ) (s : σ), solve step m s ↔ ∃ l : List C, l.length = m ∧ (exec step l s).isSome := by
  intro m
  induction m with
  | zero =>
    intro s
    constructor
    · intro _; exact ⟨[], rfl, rfl⟩
    · intro _; trivial
  | succ m ih =>
    intro s
    constructor
    · rintro ⟨c, s', hs, h⟩
      obtain ⟨l, hl, he⟩ := (ih s').mp h
      exact ⟨c :: l, by simp [hl], by simp [exec, hs, he]⟩
    · rintro ⟨l, hl, he⟩
      match l, hl, he with
      | c :: l, hl, he =>
        simp only [exec] at he
        cases hs : step s c with
        | none => simp [hs] at he
        | some s' =>
          simp only [hs, Option.bind_some] at he
          exact ⟨c, s', hs, (ih s').mpr ⟨l, by simpa using hl, he⟩⟩

/-- exact feasibility preservation: pruning certified-bad registers never changes the answer -/
theorem pruning_exact (step : σ → C → Option σ) (bad : ℕ → σ → Prop)
    (hbad : ∀ m s, bad m s → ¬ solve step m s) :
    ∀ (m : ℕ) (s : σ), solveP step bad m s ↔ solve step m s := by
  intro m
  induction m with
  | zero => intro s; exact Iff.rfl
  | succ m ih =>
    intro s
    constructor
    · rintro ⟨c, s', hs, _, h⟩; exact ⟨c, s', hs, (ih s').mp h⟩
    · rintro ⟨c, s', hs, h⟩
      exact ⟨c, s', hs, fun hb => hbad m s' hb h, (ih s').mpr h⟩

/-! ## 2. Correction law -/

theorem delta_q {R : Type*} [CommRing R] (α β a b : R) :
    (1 + (α + a)) * (1 + (β + b)) - (1 + α) * (1 + β) = (1 + β) * a + (1 + α) * b + a * b := by
  ring

/-- the correction is additive up to the cross term a b′ + a′ b -/
theorem correction_additive {R : Type*} [CommRing R] (α β a b a' b' : R) :
    (1 + β) * (a + a') + (1 + α) * (b + b') + (a + a') * (b + b') =
      ((1 + β) * a + (1 + α) * b + a * b) + ((1 + β) * a' + (1 + α) * b' + a' * b') + (a * b' + a' * b) := by
  ring

/-- pure β-correction (a = 0) is linear: Δq = (1 + α) b -/
theorem beta_correction {R : Type*} [CommRing R] (α β b : R) :
    (1 + β) * 0 + (1 + α) * b + 0 * b = (1 + α) * b := by
  ring

/-! ## 3. Certified amplification -/

theorem amplification (M N N' : ℝ) (hM : 0 ≤ M) (hN' : 0 < N') (h : 2 * N' ≤ N) :
    2 * (M / N) ≤ M / N' := by
  have hN : 0 < N := by linarith
  rw [show 2 * (M / N) = (2 * M) / N by ring, div_le_div_iff₀ hN hN']
  nlinarith [mul_nonneg hM (sub_nonneg.mpr h)]

theorem halvings_bounded (M N₀ Nk k : ℕ) (hM : 1 ≤ M) (hMN : M ≤ Nk) (h : Nk * 2 ^ k ≤ N₀) :
    2 ^ k ≤ N₀ := by
  have h1 : 1 * 2 ^ k ≤ Nk * 2 ^ k := Nat.mul_le_mul_right _ (le_trans hM hMN)
  simpa using le_trans h1 h

/-! ## 4. Interpolative receiver and family projection -/

/-- eliminating variables (projecting a state family) preserves feasibility exactly -/
theorem projection_exact {X Y : Type*} [DecidableEq Y] (S : Finset X) (π : X → Y) :
    (S.image π).Nonempty ↔ S.Nonempty := Finset.image_nonempty

theorem receiver_unique {F : Type*} [Field F] (s : Finset F) (P Q : Polynomial F)
    (hP : P.degree < s.card) (hQ : Q.degree < s.card) (h : ∀ x ∈ s, P.eval x = Q.eval x) : P = Q :=
  Polynomial.eq_of_degrees_lt_of_eval_finset_eq s hP hQ h

end T350
