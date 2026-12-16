/-
T363 §23.8 (Claude, 2026-12-05): greedy parity sets under contraction (closes Vermutung E for one hyperplane).
Greedy over a fixed list of "pair spaces" P (finrank P ≤ 2): accept P iff finrank (U ⊔ P) = finrank U + 2.
Original run starts at U = ⊥, contracted run (A/λ) at W = span{λ}. Then g(A/λ) ∈ {g(A), g(A) − 1}.
Proof idea from an external answer (2026-12-05); verified here.
-/
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finrank

namespace T363G

open Module Submodule

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- one greedy step -/
noncomputable def step (s : Submodule K V × ℕ) (P : Submodule K V) : Submodule K V × ℕ :=
  if finrank K ↥(s.1 ⊔ P) = finrank K ↥s.1 + 2 then (s.1 ⊔ P, s.2 + 1) else s

noncomputable def greedy (U0 : Submodule K V) (l : List (Submodule K V)) : Submodule K V × ℕ :=
  l.foldl step (U0, 0)

def Inv (U W : Submodule K V) : Prop :=
  (U ≤ W ∧ finrank K W = finrank K U + 1) ∨ (W ≤ U ∧ finrank K U = finrank K W + 1)

lemma inv_symm {U W : Submodule K V} : Inv U W → Inv W U := by
  rintro (h | h)
  · exact Or.inr h
  · exact Or.inl h

lemma sup_le2 (X P : Submodule K V) (hP : finrank K P ≤ 2) :
    finrank K ↥(X ⊔ P) ≤ finrank K X + 2 :=
  (Submodule.finrank_add_le_finrank_add_finrank X P).trans (by omega)

/-- core step: X ≤ Y with codim 1 -/
lemma key (X Y P : Submodule K V) (h : X ≤ Y) (hd : finrank K Y = finrank K X + 1)
    (hP : finrank K P ≤ 2) :
    Inv (step (X, 0) P).1 (step (Y, 0) P).1 ∧
    ((finrank K ↥(Y ⊔ P) = finrank K Y + 2) → (finrank K ↥(X ⊔ P) = finrank K X + 2)) := by
  -- dimension formula with A = X ⊔ P, B = Y
  have hAB : (X ⊔ P) ⊔ Y = Y ⊔ P := by
    apply le_antisymm
    · exact sup_le (sup_le (h.trans le_sup_left) le_sup_right) le_sup_left
    · exact sup_le le_sup_right (le_sup_right.trans le_sup_left)
  have hform := Submodule.finrank_sup_add_finrank_inf_eq (X ⊔ P) Y
  rw [hAB] at hform
  have hXinf : X ≤ (X ⊔ P) ⊓ Y := le_inf le_sup_left h
  have hinf_ge : finrank K X ≤ finrank K ↥((X ⊔ P) ⊓ Y) := Submodule.finrank_mono hXinf
  have hinf_le : finrank K ↥((X ⊔ P) ⊓ Y) ≤ finrank K Y := Submodule.finrank_mono inf_le_right
  have hX2 := sup_le2 X P hP
  have hY2 := sup_le2 Y P hP
  have hXle : finrank K X ≤ finrank K ↥(X ⊔ P) := Submodule.finrank_mono le_sup_left
  have hYle : finrank K Y ≤ finrank K ↥(Y ⊔ P) := Submodule.finrank_mono le_sup_left
  have himp : (finrank K ↥(Y ⊔ P) = finrank K Y + 2) → (finrank K ↥(X ⊔ P) = finrank K X + 2) := by
    intro hy; omega
  refine ⟨?_, himp⟩
  unfold step
  by_cases ha : finrank K ↥(X ⊔ P) = finrank K X + 2
  · by_cases hb : finrank K ↥(Y ⊔ P) = finrank K Y + 2
    · simp only [ha, hb, ite_true]
      left; exact ⟨sup_le_sup_right h P, by omega⟩
    · simp only [ha, hb, ite_true, ite_false]
      right
      -- Y ≤ X ⊔ P : the infimum has full dimension
      have hinf_eq : (X ⊔ P) ⊓ Y = Y :=
        Submodule.eq_of_le_of_finrank_le inf_le_right (by omega)
      refine ⟨?_, by omega⟩
      rw [← hinf_eq]; exact inf_le_left
  · have hb : ¬ finrank K ↥(Y ⊔ P) = finrank K Y + 2 := fun hy => ha (himp hy)
    simp only [ha, hb, ite_false]
    left; exact ⟨h, hd⟩

lemma step_fst (s : Submodule K V × ℕ) (P : Submodule K V) :
    (step s P).1 = (step (s.1, 0) P).1 := by
  by_cases ha : finrank K ↥(s.1 ⊔ P) = finrank K ↥s.1 + 2 <;> simp [step, ha]

lemma step_inv (s t : Submodule K V × ℕ) (P : Submodule K V) (hP : finrank K P ≤ 2)
    (h : Inv s.1 t.1) : Inv (step s P).1 (step t P).1 := by
  rw [step_fst s, step_fst t]
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact (key s.1 t.1 P h1 h2 hP).1
  · exact inv_symm (key t.1 s.1 P h1 h2 hP).1

lemma step_dim (s : Submodule K V × ℕ) (P : Submodule K V) (c : ℕ)
    (h : finrank K s.1 = 2 * s.2 + c) :
    finrank K (step s P).1 = 2 * (step s P).2 + c := by
  by_cases ha : finrank K ↥(s.1 ⊔ P) = finrank K ↥s.1 + 2
  · have e : step s P = (s.1 ⊔ P, s.2 + 1) := by simp [step, ha]
    rw [e]; simp only; omega
  · have e : step s P = s := by simp [step, ha]
    rw [e]; exact h

lemma fold_inv (l : List (Submodule K V)) (hl : ∀ P ∈ l, finrank K P ≤ 2) :
    ∀ (s t : Submodule K V × ℕ), Inv s.1 t.1 → finrank K s.1 = 2 * s.2 →
      finrank K t.1 = 2 * t.2 + 1 →
      Inv (l.foldl step s).1 (l.foldl step t).1 ∧
      finrank K (l.foldl step s).1 = 2 * (l.foldl step s).2 ∧
      finrank K (l.foldl step t).1 = 2 * (l.foldl step t).2 + 1 := by
  induction l with
  | nil => intro s t h hu hw; exact ⟨h, hu, hw⟩
  | cons P l ih =>
    intro s t h hu hw
    have hP := hl P (List.mem_cons_self ..)
    have hl' : ∀ Q ∈ l, finrank K Q ≤ 2 := fun Q hQ => hl Q (List.mem_cons_of_mem _ hQ)
    exact ih hl' (step s P) (step t P) (step_inv s t P hP h)
      (by simpa using step_dim s P 0 (by simpa using hu)) (step_dim t P 1 hw)

/-- §23.8: contracting one nonzero vector λ changes the greedy parity count by 0 or −1. -/
theorem greedy_contraction (l : List (Submodule K V)) (hl : ∀ P ∈ l, finrank K P ≤ 2)
    (lam : V) (hlam : lam ≠ 0) :
    (greedy (K ∙ lam) l).2 = (greedy ⊥ l).2 ∨ (greedy (K ∙ lam) l).2 + 1 = (greedy ⊥ l).2 := by
  have h0 : Inv (⊥ : Submodule K V) (K ∙ lam) := by
    left; refine ⟨bot_le, ?_⟩; rw [finrank_span_singleton hlam]; simp
  obtain ⟨hi, hu, hw⟩ := fold_inv l hl (⊥, 0) (K ∙ lam, 0) h0 (by simp)
    (by simp [finrank_span_singleton hlam])
  unfold greedy
  rcases hi with ⟨_, h2⟩ | ⟨_, h2⟩ <;> omega

end T363G

#print axioms T363G.greedy_contraction
