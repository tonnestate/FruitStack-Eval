-- theory/T180-exact-semantic-cut-reduction-2026-11-30.md Z.7-12, 16-23 (§1): "Projected cut predicate: P̂_t(a) = ∃b P_t(a,b) = 1 − ∏_b(1 − P_t(a,b)). Safety criterion: P̂_t admissible ⇔ π_S(P_t) ∩ π_S(B_t) = ∅ ... safety ⇔ S is a transversal (hitting set) of H_t [edges D(p,b) = {i : p_i ≠ b_i}] ... F_3 form: J_s(p,b) = ∏_i [1 − s_i(p_i−b_i)²], and the safety identity P_t(p)[1 − P_{t+1}(U_t(b))]J_s(p,b) ≡ 0." "The F_3 existential projection is correct for 0/1 values ... Transversal characterisation: π_S(p) = π_S(b) ⇔ S ∩ D(p,b) = ∅ ... 3^8 disjoint ordered pairs (P,B) on {0,1}^3 × 8 coordinate sets = 52488 checks".
-- Formalisiert allgemein (beliebiges n statt n = 3): Existenzprojektion, Äquivalenz Disjunktheit der Projektionen ⇔
-- Transversale ⇔ F3-Sicherheitsidentität (B als Menge der schlechten Punkte, [1 − P_{t+1}(U_t(b))] = [b ∈ B]).
-- Die Lift-Aussage (Ẑ = π_S⁻¹(π_S(P)) meidet B ⇔ Projektionen disjunkt) ist dieselbe Aussage wie disjoint_iff_transversal.
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin

namespace C_T180

def c3 (x : Bool) : ZMod 3 := if x then 1 else 0

theorem exists_projection {β : Type} [Fintype β] (P : β → Bool) :
    1 - ∏ b, (1 - c3 (P b)) = c3 (decide (∃ b, P b = true)) := by
  by_cases h : ∃ b, P b = true
  · obtain ⟨b, hb⟩ := h
    rw [Finset.prod_eq_zero (Finset.mem_univ b) (by simp [c3, hb])]
    simp [c3, show ∃ b, P b = true from ⟨b, hb⟩]
  · push_neg at h
    rw [Finset.prod_eq_one (fun b _ => by simp [c3, h b])]
    simp [c3, show ¬ ∃ b, P b = true from fun ⟨b, hb⟩ => by simp [h b] at hb]

variable {n : ℕ}

def projEq (S : Fin n → Bool) (p b : Fin n → Bool) : Prop := ∀ i, S i = true → p i = b i

instance (S p b : Fin n → Bool) : Decidable (projEq S p b) := by unfold projEq; infer_instance

/-- π_S(P) ∩ π_S(B) = ∅  ⇔  S trifft jedes D(p,b), p ∈ P, b ∈ B. -/
theorem disjoint_iff_transversal (S : Fin n → Bool) (P B : (Fin n → Bool) → Prop) :
    (¬ ∃ p b, P p ∧ B b ∧ projEq S p b) ↔ ∀ p b, P p → B b → ∃ i, S i = true ∧ p i ≠ b i := by
  constructor
  · intro h p b hp hb; by_contra hc; push_neg at hc; exact h ⟨p, b, hp, hb, hc⟩
  · rintro h ⟨p, b, hp, hb, he⟩; obtain ⟨i, hi, hne⟩ := h p b hp hb; exact hne (he i hi)

lemma J_local : ∀ s x y : Bool, 1 - c3 s * (c3 x - c3 y) ^ 2 = if (s = true → x = y) then 1 else 0 := by decide

theorem J_selector (S p b : Fin n → Bool) :
    ∏ i, (1 - c3 (S i) * (c3 (p i) - c3 (b i)) ^ 2) = if projEq S p b then 1 else 0 := by
  simp only [J_local]
  by_cases h : projEq S p b
  · rw [if_pos h]; exact Finset.prod_eq_one (fun i _ => if_pos (h i))
  · rw [if_neg h]; unfold projEq at h; push_neg at h; obtain ⟨i, hi, hne⟩ := h
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg (by simp [hi, hne]))

/-- F3-Sicherheitsidentität ⇔ Disjunktheit der Projektionen. -/
theorem safety_identity (S : Fin n → Bool) (P B : (Fin n → Bool) → Bool) :
    (∀ p b, c3 (P p) * c3 (B b) * ∏ i, (1 - c3 (S i) * (c3 (p i) - c3 (b i)) ^ 2) = 0) ↔
    ¬ ∃ p b, P p = true ∧ B b = true ∧ projEq S p b := by
  simp only [J_selector]
  constructor
  · rintro h ⟨p, b, hp, hb, he⟩; have := h p b; simp [c3, hp, hb, he] at this
  · intro h p b
    by_cases hp : P p = true <;> by_cases hb : B b = true <;> by_cases he : projEq S p b <;>
      simp_all [c3]

end C_T180

#print axioms C_T180.exists_projection
#print axioms C_T180.disjoint_iff_transversal
#print axioms C_T180.J_selector
#print axioms C_T180.safety_identity
