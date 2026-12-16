/-
Shared-direction compensation (owner contract 2026-12-06, §2), with grouping.
Allowed local syndromes A_j = a_j + {0, e_{g(j)}, v_j}; after subtracting Σ a_j the target is t.
(1) single shared direction: feasibility ⇔ ∃ (b,c) solving Σ b_j v_j + c e = t that is not
    the all-ones vector (c = 1 ∧ ∀ j, b_j = 1).
(2) r shared directions e_1..e_r, block j uses e_{grp j}: feasibility ⇔ ∃ (b,c) solving
    Σ b_j v_j + Σ_g c_g e_g = t with: c_g = 1 ⇒ some j in group g has b_j = 0.
No independence hypothesis on e, v_j is needed.
-/
import Mathlib

namespace SharedDir
open Finset

variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]

lemma z2 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide

/-- grouped version -/
theorem grouped {J r : ℕ} (grp : Fin J → Fin r) (e : Fin r → V) (v : Fin J → V) (t : V) :
    (∃ x : Fin J → V, (∀ j, x j = 0 ∨ x j = e (grp j) ∨ x j = v j) ∧ ∑ j, x j = t) ↔
    (∃ (b : Fin J → ZMod 2) (c : Fin r → ZMod 2),
        ∑ j, b j • v j + ∑ g, c g • e g = t ∧
        ∀ g, c g = 1 → ∃ j, grp j = g ∧ b j = 0) := by
  classical
  constructor
  · rintro ⟨x, hx, hs⟩
    let b : Fin J → ZMod 2 := fun j => if x j = v j then 1 else 0
    let cj : Fin J → ZMod 2 := fun j => if x j = v j then 0 else if x j = e (grp j) then 1 else 0
    have hxj : ∀ j, x j = b j • v j + cj j • e (grp j) := by
      intro j
      by_cases h1 : x j = v j
      · simp only [b, cj, if_pos h1, one_smul, zero_smul, add_zero]; exact h1
      · by_cases h2 : x j = e (grp j)
        · simp only [b, cj, if_neg h1, if_pos h2, one_smul, zero_smul, zero_add]; exact h2
        · have h0 : x j = 0 := by
            rcases hx j with h | h | h
            · exact h
            · exact absurd h h2
            · exact absurd h h1
          simp only [b, cj, if_neg h1, if_neg h2, zero_smul, add_zero]; exact h0
    let c : Fin r → ZMod 2 := fun g => ∑ j ∈ univ.filter (fun j => grp j = g), cj j
    refine ⟨b, c, ?_, ?_⟩
    · have hsplit : ∑ j, x j = ∑ j, b j • v j + ∑ j, cj j • e (grp j) := by
        rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl (fun j _ => hxj j)
      have hfib : ∑ j, cj j • e (grp j) = ∑ g, c g • e g := by
        rw [← Finset.sum_fiberwise (s := univ) (g := grp) (f := fun j => cj j • e (grp j))]
        refine Finset.sum_congr rfl (fun g _ => ?_)
        simp only [c, Finset.sum_smul]
        refine Finset.sum_congr rfl (fun j hj => ?_)
        rw [(Finset.mem_filter.mp hj).2]
      rw [← hfib, ← hsplit, hs]
    · intro g hg
      by_contra hn
      push Not at hn
      have hz : ∀ j ∈ univ.filter (fun j => grp j = g), cj j = 0 := by
        intro j hj
        have hb := hn j (Finset.mem_filter.mp hj).2
        by_cases h1 : x j = v j
        · simp [cj, h1]
        · exact absurd (by simp [b, h1]) hb
      have : c g = 0 := Finset.sum_eq_zero hz
      rw [this] at hg; exact zero_ne_one hg
  · rintro ⟨b, c, hs, hc⟩
    let j0 : Fin r → Option (Fin J) := fun g =>
      if h : c g = 1 then some (Classical.choose (hc g h)) else none
    have hj0 : ∀ g j, j0 g = some j → grp j = g ∧ b j = 0 := by
      intro g j h
      by_cases hg : c g = 1
      · simp only [j0, hg, dite_true, Option.some.injEq] at h
        subst h; exact Classical.choose_spec (hc g hg)
      · simp [j0, hg] at h
    let cj : Fin J → ZMod 2 := fun j => if j0 (grp j) = some j then 1 else 0
    refine ⟨fun j => b j • v j + cj j • e (grp j), ?_, ?_⟩
    · intro j
      by_cases h : j0 (grp j) = some j
      · have hb := (hj0 _ _ h).2
        right; left; simp [cj, h, hb]
      · rcases z2 (b j) with hb | hb
        · left; simp [cj, h, hb]
        · right; right; simp [cj, h, hb]
    · have hfib : ∑ j, cj j • e (grp j) = ∑ g, c g • e g := by
        rw [← Finset.sum_fiberwise (s := univ) (g := grp) (f := fun j => cj j • e (grp j))]
        refine Finset.sum_congr rfl (fun g _ => ?_)
        have hin : ∀ j ∈ univ.filter (fun j => grp j = g), cj j • e (grp j) = cj j • e g := by
          intro j hj; rw [(Finset.mem_filter.mp hj).2]
        rw [Finset.sum_congr rfl hin, ← Finset.sum_smul]
        congr 1
        by_cases hg : c g = 1
        · set k := Classical.choose (hc g hg) with hk
          have hk' := Classical.choose_spec (hc g hg)
          have hj0g : j0 g = some k := by simp [j0, hg, hk]
          rw [hg, Finset.sum_eq_single k]
          · have : grp k = g := hk'.1
            simp [cj, this, hj0g]
          · intro j hj hjk
            have : grp j = g := (Finset.mem_filter.mp hj).2
            simp [cj, this, hj0g, Ne.symm hjk]
          · intro hk2; exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_univ k, hk'.1⟩) hk2
        · have hc0 : c g = 0 := by rcases z2 (c g) with h | h <;> simp_all
          rw [hc0]
          refine Finset.sum_eq_zero (fun j hj => ?_)
          have : grp j = g := (Finset.mem_filter.mp hj).2
          simp [cj, this, j0, hg]
      rw [Finset.sum_add_distrib, hfib, hs]

/-- single shared direction (owner's statement): r = 1. -/
theorem single {J : ℕ} (e : V) (v : Fin J → V) (t : V) :
    (∃ x : Fin J → V, (∀ j, x j = 0 ∨ x j = e ∨ x j = v j) ∧ ∑ j, x j = t) ↔
    (∃ (b : Fin J → ZMod 2) (c : ZMod 2),
        ∑ j, b j • v j + c • e = t ∧ ¬ (c = 1 ∧ ∀ j, b j = 1)) := by
  have h := grouped (r := 1) (fun _ => 0) (fun _ => e) v t
  rw [h]
  constructor
  · rintro ⟨b, c, hs, hc⟩
    refine ⟨b, c 0, by simpa using hs, ?_⟩
    rintro ⟨h1, hall⟩
    obtain ⟨j, -, hj⟩ := hc 0 h1
    rw [hall j] at hj; exact one_ne_zero hj
  · rintro ⟨b, c, hs, hc⟩
    refine ⟨b, fun _ => c, by simpa using hs, ?_⟩
    intro g hg
    have g0 : g = 0 := Subsingleton.elim _ _
    by_contra hn; push Not at hn
    exact hc ⟨hg, fun j => by rcases z2 (b j) with h | h; exact absurd h (hn j (by rw [g0])); exact h⟩

end SharedDir

#print axioms SharedDir.grouped
#print axioms SharedDir.single
