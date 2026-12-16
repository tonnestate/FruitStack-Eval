import QuantumMorpher

open scoped BigOperators

namespace QuantumMorpher.ExactOne

abbrev Assignment (n : ℕ) := Fin n → Bool
abbrev Clause (n : ℕ) := Fin n × Fin n × Fin n
abbrev Instance (n m : ℕ) := Fin m → Clause n

def one (a b c : Bool) : Bool :=
  (a && !b && !c) || (!a && b && !c) || (!a && !b && c)

def odd {n : ℕ} (C : Clause n) (x : Assignment n) : Bool :=
  Bool.xor (Bool.xor (x C.1) (x C.2.1)) (x C.2.2)

def defect {n : ℕ} (C : Clause n) (x : Assignment n) : Bool :=
  x C.1 && x C.2.1

def satisfies {n m : ℕ} (F : Instance n m) (x : Assignment n) : Prop :=
  ∀ j, one (x (F j).1) (x (F j).2.1) (x (F j).2.2) = true

def window {n m : ℕ} (F : Instance n m) (x : Assignment n) : Bool :=
  decide (∀ j, odd (F j) x = true)

theorem satisfies_iff {n m : ℕ} (F : Instance n m) (x : Assignment n) :
    satisfies F x ↔ window F x = true ∧ ∀ j, defect (F j) x = false := by
  have localRule (a b c : Bool) :
      one a b c = true ↔ Bool.xor (Bool.xor a b) c = true ∧ (a && b) = false := by
    cases a <;> cases b <;> cases c <;> decide
  unfold window
  rw [decide_eq_true_eq]
  simp only [satisfies, odd, defect, localRule, forall_and]

/-- On the parity window the solution set is the union of the affine sections
obtained by setting one chosen factor of each product to zero. -/
theorem satisfies_iff_affine_section {n m : ℕ} (F : Instance n m) (x : Assignment n) :
    satisfies F x ↔ window F x = true ∧
      ∃ s : Assignment m,
        ∀ j, (if s j then x (F j).2.1 else x (F j).1) = false := by
  rw [satisfies_iff]
  constructor
  · rintro ⟨hw, hd⟩
    refine ⟨hw, fun j => x (F j).1, fun j => ?_⟩
    have hj := hd j
    unfold defect at hj
    cases h : x (F j).1 <;> simp_all
  · rintro ⟨hw, s, hs⟩
    refine ⟨hw, fun j => ?_⟩
    have hj := hs j
    unfold defect
    cases h : s j <;> simp_all

def char (z : ZMod 2) : ℤ := sign (decide (z ≠ 0))

private theorem char_add (a b : ZMod 2) : char (a + b) = char a * char b :=
  (by decide : ∀ a b : ZMod 2, char (a + b) = char a * char b) a b

private theorem char_sum {ι : Type*} (s : Finset ι) (q : ι → ZMod 2) :
    char (∑ j ∈ s, q j) = ∏ j ∈ s, char (q j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [char, sign]
  | insert j s hj ih => rw [Finset.sum_insert hj, Finset.prod_insert hj, char_add, ih]

def phase {n m : ℕ} (F : Instance n m) (s : Assignment m) (x : Assignment n) : Bool :=
  decide ((∑ j, if defect (F j) x && s j then (1 : ZMod 2) else 0) ≠ 0)

def component {n m : ℕ} (F : Instance n m) (s : Assignment m) (x : Assignment n) : ℤ :=
  atom (window F x) (phase F s x)

def componentValue {n m : ℕ} (F : Instance n m) (x : Assignment n) : ℤ :=
  value (component F) (fun _ => 1) x

private theorem sign_phase {n m : ℕ} (F : Instance n m) (s : Assignment m) (x : Assignment n) :
    sign (phase F s x) = ∏ j, sign (defect (F j) x && s j) := by
  change char (∑ j, if defect (F j) x && s j then (1 : ZMod 2) else 0) = _
  rw [char_sum]
  apply Finset.prod_congr rfl
  intro j _
  cases (defect (F j) x && s j) <;> simp [char, sign]

theorem componentValue_eq {n m : ℕ} (F : Instance n m) (x : Assignment n) :
    componentValue F x =
      if window F x then (if ∀ j, defect (F j) x = false then 2 ^ m else 0) else 0 := by
  simp only [componentValue, value, one_mul, component, atom]
  cases window F x
  · simp
  · simp only [ite_true, sign_phase]
    exact selector_sum (fun j => defect (F j) x)

theorem componentValue_support {n m : ℕ} (F : Instance n m) (x : Assignment n) :
    componentValue F x ≠ 0 ↔ satisfies F x := by
  rw [componentValue_eq, satisfies_iff]
  cases window F x
  · simp
  · by_cases hd : ∀ j, defect (F j) x = false
    · simp [hd]
    · simp [hd]

def encodedSatisfies {n m : ℕ} (F : Instance n m) (xs : List Bool) : Prop :=
  ∃ x : Assignment n, List.ofFn x = xs ∧ satisfies F x

private theorem hasSupport_eq {n m : ℕ} (F : Instance n m) :
    hasSupport List.ofFn (component F) (fun _ => 1) = encodedSatisfies F := by
  funext xs
  simp only [hasSupport, encodedSatisfies, ← componentValue_support, componentValue]

private theorem exists_encodedSatisfies {n m : ℕ} (F : Instance n m) :
    (∃ xs, List.length xs = n ∧ encodedSatisfies F xs) ↔ ∃ x, satisfies F x := by
  constructor
  · rintro ⟨_, _, x, _, hx⟩
    exact ⟨x, hx⟩
  · rintro ⟨x, hx⟩
    exact ⟨List.ofFn x, List.length_ofFn, x, rfl, hx⟩

theorem reconstruct_exact_one_from_fibres {n m : ℕ} (F : Instance n m)
    (entries : List Bool → ℕ → Assignment m → Assignment m → ℤ)
    (certificates : ∀ p k i j, FibreCertificate
      (fun x => prefixMask List.ofFn p k x && (window F x && window F x))
      (fun x => Bool.xor (phase F i x) (phase F j x)) (entries p k i j)) :
    (reconstruct (entryProbe entries (fun _ => 1)) n = none ↔ ¬ ∃ x, satisfies F x) ∧
      ∀ xs, reconstruct (entryProbe entries (fun _ => 1)) n = some xs →
        encodedSatisfies F xs := by
  have result := reconstruct_from_fibres List.ofFn (fun _ => window F) (phase F)
    (fun _ => 1) entries certificates n
  change (_ ↔ ¬ ∃ xs : List Bool,
      xs.length = n ∧ hasSupport List.ofFn (component F) (fun _ => 1) xs) ∧ _ at result
  rw [hasSupport_eq, exists_encodedSatisfies] at result
  refine ⟨result.1, fun xs h => ?_⟩
  have support : hasSupport List.ofFn (component F) (fun _ => 1) xs :=
    (result.2 xs h).2.1
  rwa [hasSupport_eq] at support

/-- Exact reference probe. The ordered sums can instead use the symbolic contractions of §5.12. -/
def directProbe {n m : ℕ} (F : Instance n m) (p : List Bool) (k : ℕ) : Bool :=
  decide ((∑ s : Assignment m, ∑ x : Assignment n,
    if prefixMask List.ofFn p k x then component F s x else 0) ≠ 0)

theorem directProbe_correct {n m : ℕ} (F : Instance n m) :
    ProbeCorrect (directProbe F) (encodedSatisfies F) := by
  let entries (p : List Bool) (k : ℕ) :=
    gram (pin (prefixMask List.ofFn p k) (component F))
  rw [← hasSupport_eq]
  have correct := entryProbe_correct List.ofFn (component F) (fun _ => 1) entries
    (fun _ _ _ _ => rfl)
  intro p k
  rw [← correct p k]
  simp only [directProbe, entryProbe, entries, mul_one, one_mul, decide_eq_true_eq]
  have norm_eq : gramNorm (pin (prefixMask List.ofFn p k) (component F)) (fun _ => 1) =
      ∑ i, ∑ j, gram (pin (prefixMask List.ofFn p k) (component F)) i j := by
    simp [gramNorm]
  rw [Finset.sum_comm, ← norm_eq, pinned_gram_nonzero]
  have sum_eq (x : Assignment n) :
      (∑ s : Assignment m, if prefixMask List.ofFn p k x then component F s x else 0) =
        if prefixMask List.ofFn p k x then componentValue F x else 0 := by
    cases prefixMask List.ofFn p k x <;> simp [componentValue, value]
  simp only [sum_eq]
  constructor
  · intro nonzero
    by_contra absent
    apply nonzero
    apply Finset.sum_eq_zero
    intro x _
    cases keep : prefixMask List.ofFn p k x
    · simp
    · have zero : componentValue F x = 0 := by
        by_contra hx
        exact absent ⟨x, keep, hx⟩
      simp [zero]
  · rintro ⟨x, keep, hx⟩
    have nonneg (y : Assignment n) :
        0 ≤ if prefixMask List.ofFn p k y then componentValue F y else 0 := by
      rw [componentValue_eq]
      split_ifs <;> first | exact le_rfl | exact pow_nonneg (by decide : (0 : ℤ) ≤ 2) m
    have positive : 0 < (if prefixMask List.ofFn p k x then componentValue F x else 0) :=
      lt_of_le_of_ne (nonneg x) (by simpa [keep, componentValue, ne_comm] using hx)
    exact ne_of_gt (lt_of_lt_of_le positive
      (Finset.single_le_sum (fun y _ => nonneg y) (Finset.mem_univ x)))

theorem reconstruct_exact_one {n m : ℕ} (F : Instance n m) :
    (reconstruct (directProbe F) n = none ↔ ¬ ∃ x, satisfies F x) ∧
      ∀ xs, reconstruct (directProbe F) n = some xs → encodedSatisfies F xs := by
  have result := reconstruct_correct _ _ (directProbe_correct F) n
  rw [exists_encodedSatisfies] at result
  exact ⟨result.1, fun xs h => (result.2 xs h).2.1⟩

#print axioms reconstruct_exact_one_from_fibres
#print axioms reconstruct_exact_one
#print axioms satisfies_iff_affine_section

end QuantumMorpher.ExactOne
