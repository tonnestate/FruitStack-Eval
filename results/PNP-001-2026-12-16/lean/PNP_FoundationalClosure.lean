/-
PNP-001 — Foundational closure (2026-12-06). No `sorry`.
  §1 Bounded selection: a computable global selection function exists for every decidable
     witness relation with a computable witness bound (no choice principle needed).
  §2 Level analysis: abstract form of "P≠NP ⇔ every level is refutable" for a theory that is
     Σ₁-complete and Σ₁-sound with respect to the level counterexample predicates.
  §3 Monotonicity of the level bounds (n+2)^c.
  §4 Relativization schema: a statement refuted at one oracle is not derivable uniformly.
-/
import Mathlib

namespace PNPFoundation

/-! ## §1 Bounded selection -/

/-- Least witness below the bound, by bounded search. -/
def sel {I : Type} (Sat : I → ℕ → Prop) [∀ F, DecidablePred (Sat F)] (B : I → ℕ) (F : I) :
    Option ℕ :=
  (List.range (B F)).find? (fun w => decide (Sat F w))

theorem sel_sound {I : Type} (Sat : I → ℕ → Prop) [∀ F, DecidablePred (Sat F)] (B : I → ℕ)
    (F : I) (w : ℕ) (h : sel Sat B F = some w) : Sat F w := by
  unfold sel at h
  simpa using List.find?_some h

theorem sel_complete {I : Type} (Sat : I → ℕ → Prop) [∀ F, DecidablePred (Sat F)] (B : I → ℕ)
    (hB : ∀ F w, Sat F w → w < B F) (F : I) (h : ∃ w, Sat F w) : (sel Sat B F).isSome := by
  obtain ⟨w, hw⟩ := h
  unfold sel
  rw [Option.isSome_iff_exists]
  by_contra hn
  push Not at hn
  have : (List.range (B F)).find? (fun w => decide (Sat F w)) = none := by
    cases e : (List.range (B F)).find? (fun w => decide (Sat F w)) with
    | none => rfl
    | some a => exact absurd e (hn a)
  rw [List.find?_eq_none] at this
  have := this w (List.mem_range.mpr (hB F w hw))
  simp [hw] at this

/-! ## §2 Level analysis -/

/-- `Bad c F`: F is a counterexample to level c (a decidable finite check).
`ψ c := ∀ F, ¬ Bad c F`. `Ref c`: the theory proves `¬ψ c` (a Σ₁ sentence).
`complete`: true Σ₁ sentences are provable. `sound`: provable Σ₁ sentences are true. -/
theorem levels_refutable_iff {Bad : ℕ → ℕ → Prop} {Ref : ℕ → Prop}
    (complete : ∀ c F, Bad c F → Ref c) (sound : ∀ c, Ref c → ∃ F, Bad c F) :
    (∀ c, Ref c) ↔ ¬ ∃ c, ∀ F, ¬ Bad c F := by
  constructor
  · rintro h ⟨c, hc⟩
    obtain ⟨F, hF⟩ := sound c (h c)
    exact hc F hF
  · intro h c
    push Not at h
    obtain ⟨F, hF⟩ := h c
    exact complete c F hF

/-- A level that is not refuted is true (uses only soundness-free completeness). -/
theorem unrefuted_level_true {Bad : ℕ → ℕ → Prop} {Ref : ℕ → Prop}
    (complete : ∀ c F, Bad c F → Ref c) (c : ℕ) (h : ¬ Ref c) : ∀ F, ¬ Bad c F :=
  fun F hF => h (complete c F hF)

/-! ## §3 Monotone level bounds -/

theorem level_bound_mono (n c c' : ℕ) (h : c ≤ c') : (n + 2) ^ c ≤ (n + 2) ^ c' :=
  Nat.pow_le_pow_right (by omega) h

/-- If the level predicate is "runtime exceeds (n+2)^c", higher levels have fewer counterexamples. -/
theorem level_mono (time size : ℕ → ℕ) (c c' : ℕ) (h : c ≤ c')
    (hc : ∀ F, time F ≤ (size F + 2) ^ c) : ∀ F, time F ≤ (size F + 2) ^ c' :=
  fun F => (hc F).trans (level_bound_mono _ _ _ h)

/-! ## §4 Relativization schema -/

theorem not_uniform_of_counter_oracle {Oracle : Type} (E : Oracle → Prop) (B : Oracle)
    (hB : ¬ E B) : ¬ ∀ A, E A := fun h => hB (h B)

end PNPFoundation

#print axioms PNPFoundation.sel_sound
#print axioms PNPFoundation.sel_complete
#print axioms PNPFoundation.levels_refutable_iff
#print axioms PNPFoundation.unrefuted_level_true
#print axioms PNPFoundation.level_mono
