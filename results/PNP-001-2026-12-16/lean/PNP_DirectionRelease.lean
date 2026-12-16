import Lean

namespace PNPDirectionRelease

def selected (b : Bool) (x : Bool × Bool) : Bool := if b then x.2 else x.1

theorem selected_zero_safe (b : Bool) (x : Bool × Bool)
    (h : selected b x = false) : x ≠ (true, true) := by
  intro hx
  subst x
  cases b <;> simp [selected] at h

/-- A repair may change other blocks, provided one selected zero remains zero in each. -/
theorem simultaneous_repair {I T : Type}
    (x : I → T → Bool × Bool) (t' : T) (j : I) (choice : I → Bool)
    (hother : ∀ i, i ≠ j → selected (choice i) (x i t') = false)
    (htarget : selected (choice j) (x j t') = false) :
    ∀ i, x i t' ≠ (true, true) := by
  intro i
  by_cases hij : i = j
  · subst i
    exact selected_zero_safe _ _ htarget
  · exact selected_zero_safe _ _ (hother i hij)

/-- Linear increments preserve selected zeros and can flip a target one. -/
theorem release_selected_directions {I : Type}
    (before delta : I → Bool × Bool) (j : I) (choice : I → Bool)
    (previously_valid : I → Prop)
    (hsafe : ∀ i, previously_valid i →
      selected (choice i) (before i) = false ∧
      selected (choice i) (delta i) = false)
    (htarget : selected (choice j) (before j) = true ∧
      selected (choice j) (delta j) = true) :
    (∀ i, previously_valid i →
      (Bool.xor (before i).1 (delta i).1,
       Bool.xor (before i).2 (delta i).2) ≠ (true, true)) ∧
    (Bool.xor (before j).1 (delta j).1,
     Bool.xor (before j).2 (delta j).2) ≠ (true, true) := by
  constructor
  · intro i hi
    apply selected_zero_safe (choice i)
    have h := hsafe i hi
    cases hc : choice i <;> simp [selected, hc] at h ⊢ <;> simp [h.1, h.2]
  · apply selected_zero_safe (choice j)
    cases hc : choice j <;> simp [selected, hc] at htarget ⊢ <;>
      simp [htarget.1, htarget.2]

#print axioms simultaneous_repair
#print axioms release_selected_directions
end PNPDirectionRelease
