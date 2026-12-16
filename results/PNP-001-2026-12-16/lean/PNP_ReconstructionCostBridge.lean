/-
PNP-001 — Bridge between universal symbolic reconstruction and the cost-compensation
theorem (V17 Thm 11.5), 2026-12-06.

Contents (all statements generic; no `sorry`):
  §1  Certified reduction steps with explicit lifts compose; one complete witness call on the
      residual plus backward lifting decides and constructs (paper V28, Cor. 8.10).
  §2  Universal symbolic reconstruction (T141): ∃a ∀i q_i(a) = 0 with q_i = (a ? v_i : u_i)
      is decided by the explicit lift a* := "some u_i = 1"; the projected condition is U·V = 0.
  §3  Cost-compensation theorem (telescoping) and its converse (any run satisfies the premise
      with Ψ = remaining work), re-proved here so the file is self-contained.
  §4  Bridge: a measure-decreasing family of certified steps (the form of the open step R5* of the
      clocked route, R5-DEPENDENCY-AUDIT §4; not H-21) plus a complete
      solver on the terminal class yields a correct constructive procedure with
        cost ≤ C + Q · μ(F).
      This is §3 with Ψ ≡ 0, u = μ.  It is CONDITIONAL: the existence of the step family
      (R5*-form) is a hypothesis of the theorem, not proved here; it is route-specific.
-/
import Mathlib

namespace PNPBridge

open Finset

universe uI uW
variable {I : Type uI} {W : Type uW}

/-! ## §1 Certified steps and backward lifting -/

/-- A certified reduction step for a satisfaction relation `Sat`. -/
structure CertStep (Sat : I → W → Prop) where
  red : I → I
  lift : I → W → W
  sound : ∀ F w, Sat (red F) w → Sat F (lift F w)
  complete : ∀ F, (∃ w, Sat F w) → ∃ w, Sat (red F) w

variable {Sat : I → W → Prop}

/-- Apply a list of steps. -/
def redAll : List (CertStep Sat) → I → I
  | [], F => F
  | s :: ss, F => redAll ss (s.red F)

/-- Lift back through a list of steps (reverse order). -/
def liftAll : List (CertStep Sat) → I → W → W
  | [], _, w => w
  | s :: ss, F, w => s.lift F (liftAll ss (s.red F) w)

theorem sound_all : ∀ (ss : List (CertStep Sat)) (F : I) (w : W),
    Sat (redAll ss F) w → Sat F (liftAll ss F w)
  | [], _, _, h => h
  | s :: ss, F, w, h => s.sound F _ (sound_all ss (s.red F) w h)

theorem complete_all : ∀ (ss : List (CertStep Sat)) (F : I),
    (∃ w, Sat F w) → ∃ w, Sat (redAll ss F) w
  | [], _, h => h
  | s :: ss, F, h => complete_all ss (s.red F) (s.complete F h)

/-- A witness procedure: sound everywhere, complete on the instances satisfying `Dom`. -/
structure Solver (Sat : I → W → Prop) (Dom : I → Prop) where
  solve : I → Option W
  sound : ∀ F w, solve F = some w → Sat F w
  complete : ∀ F, Dom F → (∃ w, Sat F w) → (solve F).isSome

/-- Single residual witness call (V28 Cor. 8.10): reduce, call once, lift back. -/
def reconstruct (ss : List (CertStep Sat)) (S : Solver Sat Dom) (F : I) : Option W :=
  (S.solve (redAll ss F)).map (liftAll ss F)

theorem reconstruct_sound (ss : List (CertStep Sat)) (S : Solver Sat Dom) (F : I) (w : W)
    (h : reconstruct ss S F = some w) : Sat F w := by
  unfold reconstruct at h
  obtain ⟨w', hw', rfl⟩ := Option.map_eq_some_iff.mp h
  exact sound_all ss F w' (S.sound _ _ hw')

theorem reconstruct_complete (ss : List (CertStep Sat)) (S : Solver Sat Dom) (F : I)
    (hD : Dom (redAll ss F)) :
    (∃ w, Sat F w) ↔ (reconstruct ss S F).isSome := by
  constructor
  · intro h
    have := S.complete _ hD (complete_all ss F h)
    simpa [reconstruct] using this
  · intro h
    obtain ⟨w, hw⟩ := Option.isSome_iff_exists.mp h
    exact ⟨w, reconstruct_sound ss S F w hw⟩

/-! ## §2 Universal symbolic reconstruction (T141), explicit lift a* = U -/

/-- The explicit lift: `a* = true` iff some `u i` is true. -/
def aStar {ι : Type} [Fintype ι] (u : ι → Bool) : Bool := decide (∃ i, u i = true)

theorem t141_lift {ι : Type} [Fintype ι] (u v : ι → Bool) :
    (∃ a : Bool, ∀ i, (if a then v i else u i) = false) ↔
      ∀ i, (if aStar u then v i else u i) = false := by
  constructor
  · rintro ⟨a, ha⟩ i
    by_cases hU : ∃ j, u j = true
    · have hs : aStar u = true := by simp [aStar, hU]
      rw [hs]; simp only [ite_true]
      cases a with
      | true => simpa using ha i
      | false =>
        obtain ⟨j, hj⟩ := hU
        have := ha j; simp [hj] at this
    · have hs : aStar u = false := by simp [aStar, hU]
      rw [hs]; push Not at hU; simpa using hU i
  · intro h; exact ⟨aStar u, h⟩

/-- Projected condition: `U · V = 0`, i.e. `∀ i j, u i ∧ v j` is false. -/
theorem t141_projection {ι : Type} [Fintype ι] (u v : ι → Bool) :
    (∃ a : Bool, ∀ i, (if a then v i else u i) = false) ↔ ∀ i j, (u i && v j) = false := by
  constructor
  · rintro ⟨a, ha⟩ i j
    cases a with
    | false => have := ha i; simp at this; simp [this]
    | true => have := ha j; simp at this; simp [this]
  · intro h
    by_cases hU : ∃ i, u i = true
    · obtain ⟨i, hi⟩ := hU
      refine ⟨true, fun j => ?_⟩
      have := h i j; simp [hi] at this; simpa using this
    · push Not at hU
      exact ⟨false, fun j => by simpa using hU j⟩

/-! ## §3 Cost-compensation theorem (telescoping) and its converse -/

theorem telescope_bound (T : ℕ) (w Ψ u : ℕ → ℤ) (Q : ℤ)
    (h : ∀ i < T, w i + Ψ (i+1) - Ψ i ≤ Q * (u i - u (i+1)))
    (hΨ : 0 ≤ Ψ T) (hu : 0 ≤ u T) (hQ : 0 ≤ Q) :
    ∑ i ∈ range T, w i ≤ Ψ 0 + Q * u 0 := by
  have key : ∀ t ≤ T, ∑ i ∈ range t, w i + Ψ t ≤ Ψ 0 + Q * (u 0 - u t) := by
    intro t ht
    induction t with
    | zero => simp
    | succ t ih =>
      have := ih (by omega)
      have ht' := h t (by omega)
      rw [sum_range_succ]
      nlinarith
  have := key T le_rfl
  nlinarith

def rest (T : ℕ) (w : ℕ → ℤ) (i : ℕ) : ℤ := ∑ j ∈ Ico i T, w j

/-- Converse: every run satisfies the premise with `Q = 0`, `Ψ = remaining work`.
The theorem therefore carries no content beyond the choice of `(Ψ, u)`. -/
theorem premise_of_any_run (T : ℕ) (w : ℕ → ℤ) :
    (∀ i < T, w i + rest T w (i+1) - rest T w i ≤ 0 * (0 - 0)) ∧
    rest T w 0 = ∑ i ∈ range T, w i := by
  refine ⟨fun i hi => ?_, by simp [rest, ← Nat.Ico_zero_eq_range]⟩
  have : rest T w i = w i + rest T w (i+1) := by
    unfold rest
    rw [sum_eq_sum_Ico_succ_bot hi]
  simp [this]

/-! ## §4 Bridge: measure-decreasing certified steps (R5*-form) ⇒ constructive procedure -/

/-- Route hypothesis (R5*-form): outside the terminal class `Low`, a certified step
strictly lowers the measure `μ`.  Its existence is ASSUMED, not proved. -/
structure MIHyp (Sat : I → W → Prop) (Low : I → Prop) where
  μ : I → ℕ
  next : I → CertStep Sat
  dec : ∀ F, ¬ Low F → μ ((next F).red F) < μ F

open Classical in
/-- Reduce while not terminal, then one solver call, then lift. Returns (witness?, cost),
charging `Q` per step (reduction + lift) and `C` for the terminal call. -/
noncomputable def run (H : MIHyp Sat Low) (S : Solver Sat Low) (Q C : ℕ) (F : I) :
    Option W × ℕ :=
  if h : Low F then (S.solve F, C)
  else
    let r := run H S Q C ((H.next F).red F)
    (r.1.map ((H.next F).lift F), r.2 + Q)
termination_by H.μ F
decreasing_by exact H.dec F h

theorem run_correct (H : MIHyp Sat Low) (S : Solver Sat Low) (Q C : ℕ) :
    ∀ F, (∀ w, (run H S Q C F).1 = some w → Sat F w) ∧
         ((∃ w, Sat F w) → ((run H S Q C F).1).isSome) ∧
         (run H S Q C F).2 ≤ C + Q * H.μ F := by
  intro F
  induction hF : H.μ F using Nat.strong_induction_on generalizing F with
  | _ n ih =>
    rw [run]
    by_cases h : Low F
    · simp only [h, dite_true]
      refine ⟨fun w hw => S.sound F w hw, fun hs => S.complete F h hs, by omega⟩
    · simp only [h, dite_false]
      have hd := H.dec F h
      obtain ⟨ih1, ih2, ih3⟩ := ih _ (hF ▸ hd) ((H.next F).red F) rfl
      refine ⟨?_, ?_, ?_⟩
      · intro w hw
        obtain ⟨w', hw', rfl⟩ := Option.map_eq_some_iff.mp hw
        exact (H.next F).sound F w' (ih1 w' hw')
      · intro hs
        simpa using ih2 ((H.next F).complete F hs)
      · have : Q * H.μ ((H.next F).red F) + Q ≤ Q * n := by
          rw [← hF]
          calc Q * H.μ ((H.next F).red F) + Q = Q * (H.μ ((H.next F).red F) + 1) := by ring
            _ ≤ Q * H.μ F := Nat.mul_le_mul_left Q hd
        omega

end PNPBridge

#print axioms PNPBridge.sound_all
#print axioms PNPBridge.reconstruct_complete
#print axioms PNPBridge.t141_lift
#print axioms PNPBridge.t141_projection
#print axioms PNPBridge.telescope_bound
#print axioms PNPBridge.premise_of_any_run
#print axioms PNPBridge.run_correct
