-- T40-subset-sum-coverage-correlation-exponent-dichotomy-2026-11-18.md, Z. 119-121: "Lemma G. R_k(S) = ⟨S⟩ for EVERY finite sequence S in G ⇔ exp(G) ≤ 2. Proof. (⇐) In exponent 2, ⟨S⟩ = {Σ z_i g_i : z_i ∈ Z/2} … (⇒) If g has order ≥ 3, take S = (g): R_1 = {0, g} ≠ ⟨g⟩."
/-
Allgemeiner Beweis (ersetzt die endliche Prüfung auf (ℤ/2)³, die > 6 GB Kernel-Speicher brauchte).
Modell: G beliebige additive abelsche Gruppe; R(S) für eine Liste S = [g_k, …, g_1] rekursiv: R([]) = {0},
R(g :: S) = R(S) ∪ (R(S) + g)  (= Berichtsdefinition R_k = R_{k−1} ∪ (R_{k−1} + g_k), Folge von rechts gelesen;
da über ALLE Folgen quantifiziert wird, ist die Leserichtung unerheblich). exp(G) ≤ 2 ⇔ ∀ x, x + x = 0.
-/
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Group.Subgroup.Pointwise

namespace C_T040f

variable {G : Type*} [AddCommGroup G]

def R : List G → Set G
  | [] => {0}
  | g :: S => R S ∪ (fun r => r + g) '' R S

theorem zero_mem_R (S : List G) : (0 : G) ∈ R S := by
  induction S with
  | nil => simp [R]
  | cons g S ih => exact Or.inl ih

theorem R_sub (S : List G) : R S ⊆ (AddSubgroup.closure {x | x ∈ S} : Set G) := by
  induction S with
  | nil => intro x hx; simp [R] at hx; subst hx; exact zero_mem _
  | cons g S ih =>
    have hmono : (AddSubgroup.closure {x | x ∈ S} : Set G) ⊆ AddSubgroup.closure {x | x ∈ g :: S} :=
      AddSubgroup.closure_mono (fun x hx => List.mem_cons_of_mem g hx)
    have hg : g ∈ AddSubgroup.closure {x | x ∈ g :: S} := AddSubgroup.subset_closure (List.mem_cons_self ..)
    rintro x (hx | ⟨r, hr, rfl⟩)
    · exact hmono (ih hx)
    · exact add_mem (hmono (ih hr)) hg

theorem R_shift (h2 : ∀ x : G, x + x = 0) (S : List G) : ∀ j ∈ S, ∀ r ∈ R S, r + j ∈ R S := by
  induction S with
  | nil => intro j hj; simp at hj
  | cons g S ih =>
    intro j hj r hr
    rcases List.mem_cons.1 hj with rfl | hjS
    · rcases hr with hr | ⟨r', hr', rfl⟩
      · exact Or.inr ⟨r, hr, rfl⟩
      · left; rw [add_assoc, h2, add_zero]; exact hr'
    · rcases hr with hr | ⟨r', hr', rfl⟩
      · exact Or.inl (ih j hjS r hr)
      · right; exact ⟨r' + j, ih j hjS r' hr', add_right_comm r' j g⟩

theorem closure_sub (h2 : ∀ x : G, x + x = 0) (S : List G) :
    (AddSubgroup.closure {x | x ∈ S} : Set G) ⊆ R S := by
  intro x hx
  have key : ∀ r ∈ R S, r + x ∈ R S := by
    induction hx using AddSubgroup.closure_induction with
    | mem y hy => exact fun r hr => R_shift h2 S y hy r hr
    | zero => simp
    | add y z _ _ hy hz => intro r hr; rw [← add_assoc]; exact hz _ (hy r hr)
    | neg y _ hy =>
      have : -y = y := neg_eq_of_add_eq_zero_left (h2 y)
      rw [this]; exact hy
  simpa using key 0 (zero_mem_R S)

/-- Lemma G (beide Richtungen) -/
theorem lemmaG : (∀ S : List G, R S = (AddSubgroup.closure {x | x ∈ S} : Set G)) ↔ ∀ x : G, x + x = 0 := by
  constructor
  · intro h x
    have hx : x + x ∈ R [x] := by
      rw [h [x]]; exact add_mem (AddSubgroup.subset_closure (by simp)) (AddSubgroup.subset_closure (by simp))
    simp only [R, Set.image_singleton, zero_add, Set.union_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hx
    rcases hx with hx | hx
    · have : x = 0 := by
        have := congrArg (· - x) hx; simpa using this
      rw [this, add_zero]
    · exact hx
  · intro h2 S
    exact Set.Subset.antisymm (R_sub S) (closure_sub h2 S)

end C_T040f

#print axioms C_T040f.lemmaG
