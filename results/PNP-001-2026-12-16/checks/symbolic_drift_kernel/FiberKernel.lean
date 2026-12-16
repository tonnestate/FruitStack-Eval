import Std

def xorValues {α : Type} (f : α → Bool) : List α → Bool
  | [] => false
  | a :: xs => f a ^^ xorValues f xs

theorem xorValues_false {α : Type} (f : α → Bool) (xs : List α)
    (h : ∀ a ∈ xs, f a = false) : xorValues f xs = false := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
      simp only [List.mem_cons, forall_eq_or_imp] at h
      simp [xorValues, h.1, ih h.2]

theorem fiber_intersection_kernel {X Y J : Type}
    (q : X → Y → J → Bool) (x₀ : X) (K : List X)
    (coeff : X → J → List (X × J))
    (selected : ∀ x j, ∀ e ∈ coeff x j, e.1 ∈ K)
    (transition : ∀ x y j,
      q x y j ^^ q x₀ y j =
        xorValues (fun e => q e.1 y e.2 ^^ q x₀ y e.2) (coeff x j))
    (y : Y) (base : ∀ j, q x₀ y j = false)
    (hlocal : ∀ x ∈ K, ∀ j, q x y j = false) :
    ∀ x j, q x y j = false := by
  intro x j
  have zero : xorValues (fun e => q e.1 y e.2 ^^ q x₀ y e.2) (coeff x j) = false := by
    apply xorValues_false
    intro e he
    simp [hlocal e.1 (selected x j e he) e.2, base e.2]
  have eq := transition x y j
  rw [zero, base j] at eq
  simpa using eq
