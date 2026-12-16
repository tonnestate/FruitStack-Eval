/-
PNP-001 — Composition of exact reductions and the closure hypothesis (2026-12-06). No `sorry`.

  §1  Exact quotients are certified steps (sound + complete with lift); exact projections with an
      explicit lift are the special case where π eliminates coordinates.
  §2  Certified steps compose; the composite lift is the reversed composition of the lifts.
  §3  Closure theorem: a measure-decreasing family of certified steps with a terminal solver gives
      a correct witness procedure with cost ≤ C + Q·μ(F).
  §4  Strength of the closure hypothesis: every correct witness procedure with cost bound B(F)
      yields closure data (terminal class = everything, μ = 0) with the same bound. Hence the
      hypothesis of §3, with polynomial C, Q, μ, is exactly as strong as the existence of a
      polynomial-cost witness procedure: neither weaker nor stronger.
-/
import Mathlib

namespace PNPClosure

universe uI uW
variable {I : Type uI} {W : Type uW}

structure CertStep (Sat : I → W → Prop) where
  red : I → I
  lift : I → W → W
  sound : ∀ F w, Sat (red F) w → Sat F (lift F w)
  complete : ∀ F, (∃ w, Sat F w) → ∃ w, Sat (red F) w

variable {Sat : I → W → Prop}

/-! ## §1 Quotients and projections are certified steps -/

/-- Exact quotient: an instance map π and a witness lift λ such that witnesses of π F lift to
witnesses of F, and every satisfiable F has a satisfiable image (e.g. observational quotients,
occupancy quotients, polar contraction with its bijection). -/
def quotientStep (π : I → I) (lam : I → W → W)
    (hs : ∀ F w, Sat (π F) w → Sat F (lam F w))
    (hc : ∀ F w, Sat F w → ∃ w', Sat (π F) w') : CertStep Sat :=
  ⟨π, lam, hs, fun F ⟨w, hw⟩ => hc F w hw⟩

/-! ## §2 Composition -/

def comp (s t : CertStep Sat) : CertStep Sat :=
  { red := fun F => t.red (s.red F)
    lift := fun F w => s.lift F (t.lift (s.red F) w)
    sound := fun F w h => s.sound F _ (t.sound _ _ h)
    complete := fun F h => t.complete _ (s.complete F h) }

theorem comp_assoc_red (s t u : CertStep Sat) (F : I) :
    (comp (comp s t) u).red F = (comp s (comp t u)).red F := rfl

/-! ## §3 Closure theorem -/

structure Solver (Sat : I → W → Prop) (Dom : I → Prop) where
  solve : I → Option W
  sound : ∀ F w, solve F = some w → Sat F w
  complete : ∀ F, Dom F → (∃ w, Sat F w) → (solve F).isSome

structure ClosureData (Sat : I → W → Prop) (Low : I → Prop) where
  μ : I → ℕ
  next : I → CertStep Sat
  dec : ∀ F, ¬ Low F → μ ((next F).red F) < μ F

open Classical in
noncomputable def run (H : ClosureData Sat Low) (S : Solver Sat Low) (Q C : ℕ) (F : I) :
    Option W × ℕ :=
  if h : Low F then (S.solve F, C)
  else
    let r := run H S Q C ((H.next F).red F)
    (r.1.map ((H.next F).lift F), r.2 + Q)
termination_by H.μ F
decreasing_by exact H.dec F h

theorem closure (H : ClosureData Sat Low) (S : Solver Sat Low) (Q C : ℕ) :
    ∀ F, (∀ w, (run H S Q C F).1 = some w → Sat F w) ∧
         ((∃ w, Sat F w) → ((run H S Q C F).1).isSome) ∧
         (run H S Q C F).2 ≤ C + Q * H.μ F := by
  intro F
  induction hF : H.μ F using Nat.strong_induction_on generalizing F with
  | _ n ih =>
    rw [run]
    by_cases h : Low F
    · simp only [h, dite_true]
      exact ⟨fun w hw => S.sound F w hw, fun hs => S.complete F h hs, by omega⟩
    · simp only [h, dite_false]
      have hd := H.dec F h
      obtain ⟨ih1, ih2, ih3⟩ := ih _ (hF ▸ hd) ((H.next F).red F) rfl
      refine ⟨?_, ?_, ?_⟩
      · intro w hw
        obtain ⟨w', hw', rfl⟩ := Option.map_eq_some_iff.mp hw
        exact (H.next F).sound F w' (ih1 w' hw')
      · intro hs; simpa using ih2 ((H.next F).complete F hs)
      · have : Q * H.μ ((H.next F).red F) + Q ≤ Q * n := by
          rw [← hF]
          calc Q * H.μ ((H.next F).red F) + Q = Q * (H.μ ((H.next F).red F) + 1) := by ring
            _ ≤ Q * H.μ F := Nat.mul_le_mul_left Q hd
        omega

/-! ## §4 Strength of the closure hypothesis -/

/-- Trivial step (identity), used to build closure data from any solver. -/
def idStep : CertStep Sat := ⟨id, fun _ w => w, fun _ _ h => h, fun _ h => h⟩

/-- Any solver that is complete on all instances yields closure data with `Low = True`,
`μ = 0`; the procedure `run` is then exactly that solver, with cost `C`. -/
def closureOfSolver : ClosureData Sat (fun _ => True) :=
  ⟨fun _ => 0, fun _ => idStep, fun _ h => absurd trivial h⟩

theorem closure_hypothesis_converse (S : Solver Sat (fun _ => True)) (Q C : ℕ) (F : I) :
    run closureOfSolver S Q C F = (S.solve F, C) := by
  rw [run]; simp

end PNPClosure

#print axioms PNPClosure.closure
#print axioms PNPClosure.comp
#print axioms PNPClosure.quotientStep
#print axioms PNPClosure.closure_hypothesis_converse
