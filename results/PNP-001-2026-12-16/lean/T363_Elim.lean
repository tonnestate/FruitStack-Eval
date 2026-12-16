/-
T363 §19 (Claude, 2026-12-05): exact one-variable elimination over F₂ (owner's formula for
q_i(p,z) = b_i(z) + p·c_i(z); cf. Greve–Ytrehus–Raddum–Fløystad 2019, EXTERN, not read).
Pointwise statement: for values b, c : ι → ZMod 2,
  (∃ p, ∀ i, b i + p * c i = 0)  ↔  (∀ i, b i * (1 + c i) = 0) ∧ (∀ i j, b i * c j + b j * c i = 0).
-/
import Mathlib.Data.ZMod.Basic

namespace T363E

lemma z2 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by
  decide

theorem elim_exact {ι : Type*} (b c : ι → ZMod 2) :
    (∃ p, ∀ i, b i + p * c i = 0) ↔
      (∀ i, b i * (1 + c i) = 0) ∧ (∀ i j, b i * c j + b j * c i = 0) := by
  constructor
  · rintro ⟨p, hp⟩
    refine ⟨fun i => ?_, fun i j => ?_⟩
    · have h := hp i
      rcases z2 p with rfl | rfl <;> rcases z2 (b i) with hb | hb <;> rcases z2 (c i) with hc | hc <;>
        simp_all
    · have hi := hp i; have hj := hp j
      rcases z2 p with rfl | rfl <;> rcases z2 (b i) with hb | hb <;> rcases z2 (c i) with hc | hc <;>
        rcases z2 (b j) with hb' | hb' <;> rcases z2 (c j) with hc' | hc' <;>
        simp_all
  · rintro ⟨h1, h2⟩
    by_cases hex : ∃ i, c i = 1
    · obtain ⟨i, hi⟩ := hex
      refine ⟨b i, fun j => ?_⟩
      have a := h1 j; have e := h2 i j
      rcases z2 (b i) with hb | hb <;> rcases z2 (b j) with hb' | hb' <;> rcases z2 (c j) with hc' | hc' <;>
        simp_all
    · refine ⟨0, fun j => ?_⟩
      have a := h1 j
      have hc : c j = 0 := (z2 (c j)).resolve_right (fun h => hex ⟨j, h⟩)
      simp_all

end T363E
