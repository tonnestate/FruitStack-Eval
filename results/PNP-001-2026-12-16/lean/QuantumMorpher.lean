import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace QuantumMorpher

def sign (phase : Bool) : ℤ := if phase then -1 else 1

def atom (support phase : Bool) : ℤ := if support then sign phase else 0

theorem atom_mul (s t q r : Bool) :
    atom s q * atom t r = atom (s && t) (Bool.xor q r) := by
  cases s <;> cases t <;> cases q <;> cases r <;> decide

section Gram

variable {I X : Type*} [Fintype I] [Fintype X]

def value (a : I → X → ℤ) (c : I → ℤ) (x : X) : ℤ :=
  ∑ i, c i * a i x

def gram (a : I → X → ℤ) (i j : I) : ℤ :=
  ∑ x, a i x * a j x

def gramNorm (a : I → X → ℤ) (c : I → ℤ) : ℤ :=
  ∑ i, ∑ j, (c i * c j) * gram a i j

omit [Fintype I] in
theorem gram_entry (support phase : I → X → Bool) (i j : I) :
    gram (fun i x => atom (support i x) (phase i x)) i j =
      ∑ x, atom (support i x && support j x) (Bool.xor (phase i x) (phase j x)) := by
  unfold gram
  exact Finset.sum_congr rfl fun x _ => atom_mul _ _ _ _

theorem gramNorm_eq (a : I → X → ℤ) (c : I → ℤ) :
    gramNorm a c = ∑ x, value a c x * value a c x := by
  simp only [gramNorm, gram, Finset.mul_sum]
  conv_lhs =>
    enter [2, i]
    rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp only [value, Finset.sum_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

/-- Pinning is multiplication by a common indicator, so linear combinations commute with it. -/
def pin (keep : X → Bool) (a : I → X → ℤ) (i : I) (x : X) : ℤ :=
  if keep x then a i x else 0

omit [Fintype X] in
theorem pin_value (keep : X → Bool) (a : I → X → ℤ) (c : I → ℤ) (x : X) :
    value (pin keep a) c x = if keep x then value a c x else 0 := by
  cases h : keep x <;> simp [value, pin, h]

theorem gram_nonzero (a : I → X → ℤ) (c : I → ℤ) :
    gramNorm a c ≠ 0 ↔ ∃ x, value a c x ≠ 0 := by
  classical
  rw [ne_eq, gramNorm_eq, Finset.sum_mul_self_eq_zero_iff]
  simp

theorem gram_nonneg (a : I → X → ℤ) (c : I → ℤ) : 0 ≤ gramNorm a c := by
  rw [gramNorm_eq]
  exact Finset.sum_nonneg fun x _ => mul_self_nonneg (value a c x)

theorem gram_positive (a : I → X → ℤ) (c : I → ℤ) :
    0 < gramNorm a c ↔ ∃ x, value a c x ≠ 0 := by
  rw [← gram_nonzero]
  exact ⟨fun h => ne_of_gt h, fun h => lt_of_le_of_ne (gram_nonneg a c) h.symm⟩

theorem gaussian_gram_nonzero (a : I → X → ℤ) (re im : I → ℤ) :
    gramNorm a re + gramNorm a im ≠ 0 ↔
      ∃ x, value a re x ≠ 0 ∨ value a im x ≠ 0 := by
  classical
  rw [ne_eq, add_eq_zero_iff_of_nonneg (gram_nonneg a re) (gram_nonneg a im)]
  rw [not_and_or, ← ne_eq, ← ne_eq, gram_nonzero, gram_nonzero, exists_or]

theorem indicator_norm_eq_sum (a : I → X → ℤ) (c : I → ℤ)
    (indicator : ∀ x, value a c x = 0 ∨ value a c x = 1) :
    gramNorm a c = ∑ x, value a c x := by
  rw [gramNorm_eq]
  refine Finset.sum_congr rfl fun x _ => ?_
  rcases indicator x with h | h <;> simp [h]

theorem pinned_gram_nonzero (keep : X → Bool) (a : I → X → ℤ) (c : I → ℤ) :
    gramNorm (pin keep a) c ≠ 0 ↔ ∃ x, keep x = true ∧ value a c x ≠ 0 := by
  rw [gram_nonzero]
  apply exists_congr
  intro x
  cases h : keep x <;> simp [pin_value, h]

omit [Fintype I] in
theorem pinned_gram_entry (keep : X → Bool) (support phase : I → X → Bool) (i j : I) :
    gram (pin keep (fun i x => atom (support i x) (phase i x))) i j =
      ∑ x, atom (keep x && (support i x && support j x))
        (Bool.xor (phase i x) (phase j x)) := by
  unfold gram
  refine Finset.sum_congr rfl fun x _ => ?_
  cases h : keep x
  · simp [pin, h, atom]
  · simpa only [pin, h, ite_true, Bool.true_and] using
      atom_mul (support i x) (support j x) (phase i x) (phase j x)

end Gram

section Fibre

/-- Split a vector into one symplectic pair and its orthogonal complement. -/
theorem polar_pivot {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]
    (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (a b v : V)
    (haa : B a a = 0) (hbb : B b b = 0) (hab : B a b = 1) (hba : B b a = 1) :
    let u := v + B v b • a + B v a • b
    B u a = 0 ∧ B u b = 0 ∧ u + B v b • a + B v a • b = v := by
  have two_zero (t : ZMod 2) : t + t = 0 := by
    rw [← two_mul, show (2 : ZMod 2) = 0 from rfl, zero_mul]
  have smul_twice (t : ZMod 2) (w : V) : t • w + t • w = 0 := by
    rw [← add_smul, two_zero, zero_smul]
  dsimp only
  constructor
  · simp [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, haa, hba, two_zero]
  constructor
  · simp [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hab, hbb, two_zero]
  · calc
      _ = v + (B v b • a + B v b • a) + (B v a • b + B v a • b) := by abel
      _ = v := by simp [smul_twice]

def pairWeight (a b : Bool) (p : Bool × Bool) : ℤ :=
  sign (Bool.xor (p.1 && p.2) (Bool.xor (a && p.1) (b && p.2)))

theorem pair_sum (a b : Bool) :
    (∑ p : Bool × Bool, pairWeight a b p) = 2 * sign (a && b) := by
  cases a <;> cases b <;> decide

theorem radical_sum (c : Bool) :
    (∑ z : Bool, sign (c && z)) = if c then 0 else 2 := by
  cases c <;> decide

private theorem radical_product {s : ℕ} (c : Fin s → Bool) :
    (∏ j, (if c j then 0 else 2 : ℤ)) = if ∀ j, c j = false then 2 ^ s else 0 := by
  classical
  by_cases h : ∀ j, c j = false
  · simp [h]
  · rw [ite_eq_right h]
    push Not at h
    obtain ⟨j, hj⟩ := h
    exact Finset.prod_eq_zero (Finset.mem_univ j) (by simp [Bool.eq_true_of_not_eq_false hj])

/-- The unnormalised selector sum in §6 is zero or its full cardinality. -/
theorem selector_sum {s : ℕ} (q : Fin s → Bool) :
    (∑ z : Fin s → Bool, ∏ j, sign (q j && z j)) =
      if ∀ j, q j = false then 2 ^ s else 0 := by
  rw [← Fintype.prod_sum (fun (j : Fin s) (z : Bool) => sign (q j && z))]
  simpa only [radical_sum] using radical_product q

/-- Sum over a polar normal form. All parameters can be functions of the retained boundary. -/
theorem normal_fibre_sum {r s : ℕ} (a b : Fin r → Bool) (c : Fin s → Bool) (offset : Bool) :
    (∑ p : (Fin r → Bool × Bool) × (Fin s → Bool),
      sign offset * (∏ i, pairWeight (a i) (b i) (p.1 i)) *
        (∏ j, sign (c j && p.2 j))) =
      if ∀ j, c j = false then 2 ^ (r + s) *
        (sign offset * ∏ i, sign (a i && b i)) else 0 := by
  classical
  rw [Fintype.sum_prod_type' (fun (x : Fin r → Bool × Bool) (z : Fin s → Bool) =>
    sign offset * (∏ i, pairWeight (a i) (b i) (x i)) * ∏ j, sign (c j && z j))]
  simp only [← Finset.mul_sum, ← Finset.sum_mul,
    ← Fintype.prod_sum (fun (i : Fin r) (p : Bool × Bool) => pairWeight (a i) (b i) p),
    pair_sum, selector_sum]
  by_cases h : ∀ j, c j = false
  · simp only [ite_eq_left h]
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin, pow_add]
    ring
  · simp [h]

/-- A supplied affine fibre parametrisation transfers the closed form back to the original fibre. -/
theorem contract_fibre {X : Type*} [Fintype X] {r s : ℕ}
    (coords : X ≃ (Fin r → Bool × Bool) × (Fin s → Bool))
    (weight : X → ℤ) (a b : Fin r → Bool) (c : Fin s → Bool) (offset : Bool)
    (h : ∀ x, weight x = sign offset * (∏ i, pairWeight (a i) (b i) ((coords x).1 i)) *
      (∏ j, sign (c j && (coords x).2 j))) :
    (∑ x, weight x) = if ∀ j, c j = false then 2 ^ (r + s) *
      (sign offset * ∏ i, sign (a i && b i)) else 0 := by
  rw [Fintype.sum_equiv coords weight (fun p =>
    sign offset * (∏ i, pairWeight (a i) (b i) (p.1 i)) *
      (∏ j, sign (c j && p.2 j))) h, normal_fibre_sum]

/-- The fibre is the subtype cut out by the support equations. -/
theorem contract_on_support {X : Type*} [Fintype X] {r s : ℕ}
    (support phase : X → Bool)
    (coords : {x : X // support x = true} ≃ (Fin r → Bool × Bool) × (Fin s → Bool))
    (a b : Fin r → Bool) (c : Fin s → Bool) (offset : Bool)
    (h : ∀ x : {x : X // support x = true},
      sign (phase x) = sign offset * (∏ i, pairWeight (a i) (b i) ((coords x).1 i)) *
        (∏ j, sign (c j && (coords x).2 j))) :
    (∑ x, atom (support x) (phase x)) = if ∀ j, c j = false then 2 ^ (r + s) *
      (sign offset * ∏ i, sign (a i && b i)) else 0 := by
  classical
  change (∑ x, if support x = true then sign (phase x) else 0) = _
  rw [← Finset.sum_filter, Finset.sum_subtype (p := fun x => support x = true) _ (by simp)]
  exact contract_fibre coords (fun x => sign (phase x)) a b c offset h

/-- A claimed scalar has either empty support or a signed polar normal form. -/
inductive FibreCertificate {X : Type*} (support phase : X → Bool) : ℤ → Prop
  | empty (h : ∀ x, support x = false) : FibreCertificate support phase 0
  | polar {r s : ℕ}
      (coords : {x : X // support x = true} ≃ (Fin r → Bool × Bool) × (Fin s → Bool))
      (a b : Fin r → Bool) (c : Fin s → Bool) (offset : Bool)
      (h : ∀ x : {x : X // support x = true},
        sign (phase x) = sign offset * (∏ i, pairWeight (a i) (b i) ((coords x).1 i)) *
          (∏ j, sign (c j && (coords x).2 j))) :
      FibreCertificate support phase (if ∀ j, c j = false then 2 ^ (r + s) *
        (sign offset * ∏ i, sign (a i && b i)) else 0)

theorem fibre_certificate_sound {X : Type*} [Fintype X] {support phase : X → Bool}
    {g : ℤ} (certificate : FibreCertificate support phase g) :
    g = ∑ x, atom (support x) (phase x) := by
  cases certificate with
  | empty h => simp [atom, h]
  | polar coords a b c offset h => exact (contract_on_support support phase coords a b c offset h).symm

end Fibre

section Witness

def BitLT (a b : Bool) : Prop := a = false ∧ b = true

def First (xs ys : List Bool) : Prop := xs = ys ∨ List.Lex BitLT xs ys

private theorem first_cons {xs ys : List Bool} (h : First xs ys) (b : Bool) :
    First (b :: xs) (b :: ys) := by
  rcases h with rfl | h
  · exact Or.inl rfl
  · exact Or.inr (.cons h)

def chooseSuffix (probe : List Bool → ℕ → Bool) : ℕ → List Bool → List Bool
  | 0, _ => []
  | m + 1, p =>
    let b := !(probe (p ++ [false]) m)
    b :: chooseSuffix probe m (p ++ [b])

def reconstruct (probe : List Bool → ℕ → Bool) (n : ℕ) : Option (List Bool) :=
  if probe [] n then some (chooseSuffix probe n []) else none

def ProbeCorrect (probe : List Bool → ℕ → Bool) (valid : List Bool → Prop) : Prop :=
  ∀ p m, probe p m = true ↔ ∃ xs : List Bool, xs.length = m ∧ valid (p ++ xs)

theorem choose_correct (probe : List Bool → ℕ → Bool) (valid : List Bool → Prop)
    (correct : ProbeCorrect probe valid) (m : ℕ) (p : List Bool)
    (live : probe p m = true) :
    let xs := chooseSuffix probe m p
    xs.length = m ∧ valid (p ++ xs) ∧
      ∀ ys : List Bool, ys.length = m → valid (p ++ ys) → First xs ys := by
  induction m generalizing p with
  | zero =>
    obtain ⟨ys, hy, hv⟩ := (correct p 0).mp live
    simp only [List.length_eq_zero_iff] at hy
    subst ys
    exact ⟨rfl, hv, fun zs hz _ => Or.inl (List.length_eq_zero_iff.mp hz).symm⟩
  | succ m ih =>
    let b := !(probe (p ++ [false]) m)
    have branch : ∀ bit : Bool, probe (p ++ [bit]) m = true ↔
        ∃ ys : List Bool, ys.length = m ∧ valid (p ++ bit :: ys) := by
      intro bit
      simpa [List.append_assoc] using correct (p ++ [bit]) m
    have next : probe (p ++ [b]) m = true := by
      cases h : probe (p ++ [false]) m with
      | true => simp [b, h]
      | false =>
        obtain ⟨ys, hy, hv⟩ := (correct p (m + 1)).mp live
        cases ys with
        | nil => simp at hy
        | cons bit tail =>
          have ht : tail.length = m := by simpa using hy
          have hb := (branch bit).mpr ⟨tail, ht, hv⟩
          cases bit
          · simp [h] at hb
          · simpa [b, h] using hb
    obtain ⟨hlen, hv, hfirst⟩ := ih (p ++ [b]) next
    change (b :: chooseSuffix probe m (p ++ [b])).length = m + 1 ∧
      valid (p ++ b :: chooseSuffix probe m (p ++ [b])) ∧ _
    refine ⟨by simp [hlen], by simpa [List.append_assoc] using hv, ?_⟩
    intro ys hy hyv
    cases ys with
    | nil => simp at hy
    | cons bit tail =>
      have ht : tail.length = m := by simpa using hy
      by_cases equal : bit = b
      · subst bit
        exact first_cons (hfirst tail ht (by simpa [List.append_assoc] using hyv)) b
      · cases hb : b <;> cases bit
        · exact False.elim (equal hb.symm)
        · change First (b :: chooseSuffix probe m (p ++ [b])) (true :: tail)
          rw [hb]
          exact Or.inr (.rel ⟨rfl, rfl⟩)
        · have hz := (branch false).mpr ⟨tail, ht, hyv⟩
          simp [b, hz] at hb
        · exact False.elim (equal hb.symm)

theorem reconstruct_correct (probe : List Bool → ℕ → Bool) (valid : List Bool → Prop)
    (correct : ProbeCorrect probe valid) (n : ℕ) :
    (reconstruct probe n = none ↔ ¬ ∃ xs : List Bool, xs.length = n ∧ valid xs) ∧
    ∀ xs, reconstruct probe n = some xs →
      xs.length = n ∧ valid xs ∧
        ∀ ys : List Bool, ys.length = n → valid ys → First xs ys := by
  cases h : probe [] n with
  | false =>
    have hn : ¬ ∃ xs : List Bool, xs.length = n ∧ valid xs := by
      simpa [h] using (correct [] n).symm
    simp [reconstruct, h, hn]
  | true =>
    have he : ∃ xs : List Bool, xs.length = n ∧ valid xs := by
      simpa using (correct [] n).mp h
    constructor
    · simp [reconstruct, h, he]
    · intro xs hx
      have hx' : chooseSuffix probe n [] = xs := by simpa [reconstruct, h] using hx
      subst xs
      simpa using choose_correct probe valid correct n [] h

end Witness

section GramWitness

variable {I X : Type*} [Fintype I] [Fintype X]

def hasSupport (label : X → List Bool) (a : I → X → ℤ) (c : I → ℤ)
    (xs : List Bool) : Prop :=
  ∃ x, label x = xs ∧ value a c x ≠ 0

def prefixMask (label : X → List Bool) (p : List Bool) (m : ℕ) (x : X) : Bool :=
  p.isPrefixOf (label x) && decide ((label x).length = p.length + m)

/-- The oracle consumes a Gram entry evaluator for each pinned state. -/
def entryProbe (entries : List Bool → ℕ → I → I → ℤ) (c : I → ℤ)
    (p : List Bool) (m : ℕ) : Bool :=
  decide ((∑ i, ∑ j, (c i * c j) * entries p m i j) ≠ 0)

theorem entryProbe_correct (label : X → List Bool) (a : I → X → ℤ) (c : I → ℤ)
    (entries : List Bool → ℕ → I → I → ℤ)
    (entry_correct : ∀ p m i j, entries p m i j = gram (pin (prefixMask label p m) a) i j) :
    ProbeCorrect (entryProbe entries c) (hasSupport label a c) := by
  intro p m
  simp only [entryProbe, decide_eq_true_eq, entry_correct]
  change gramNorm (pin (prefixMask label p m) a) c ≠ 0 ↔ _
  simp only [pinned_gram_nonzero, prefixMask, Bool.and_eq_true, decide_eq_true_eq,
    List.isPrefixOf_iff_prefix, List.prefix_iff_exists_append_eq, hasSupport]
  constructor
  · rintro ⟨x, ⟨⟨xs, heq⟩, hlen⟩, hx⟩
    rw [← heq, List.length_append, Nat.add_left_cancel_iff] at hlen
    exact ⟨xs, hlen, x, heq.symm, hx⟩
  · rintro ⟨xs, hlen, x, heq, hx⟩
    exact ⟨x, ⟨⟨xs, heq.symm⟩, by simp [heq, hlen]⟩, hx⟩

/-- Exact entries suffice for the complete algorithm, including cancellations under pins. -/
theorem reconstruct_with_gram (label : X → List Bool) (a : I → X → ℤ) (c : I → ℤ)
    (entries : List Bool → ℕ → I → I → ℤ)
    (entry_correct : ∀ p m i j, entries p m i j = gram (pin (prefixMask label p m) a) i j)
    (n : ℕ) :
    (reconstruct (entryProbe entries c) n = none ↔
      ¬ ∃ xs : List Bool, xs.length = n ∧ hasSupport label a c xs) ∧
    ∀ xs, reconstruct (entryProbe entries c) n = some xs →
      xs.length = n ∧ hasSupport label a c xs ∧
      ∀ ys : List Bool, ys.length = n → hasSupport label a c ys → First xs ys :=
  reconstruct_correct _ _ (entryProbe_correct label a c entries entry_correct) n

/-- Connect the local affine-quadratic fibre certificates to the global witness. -/
theorem reconstruct_from_fibres (label : X → List Bool) (support phase : I → X → Bool)
    (c : I → ℤ) (entries : List Bool → ℕ → I → I → ℤ)
    (certificates : ∀ p m i j, FibreCertificate
      (fun x => prefixMask label p m x && (support i x && support j x))
      (fun x => Bool.xor (phase i x) (phase j x)) (entries p m i j))
    (n : ℕ) :
    let valid := hasSupport label (fun i x => atom (support i x) (phase i x)) c
    (reconstruct (entryProbe entries c) n = none ↔
      ¬ ∃ xs : List Bool, xs.length = n ∧ valid xs) ∧
    ∀ xs, reconstruct (entryProbe entries c) n = some xs →
      xs.length = n ∧ valid xs ∧
      ∀ ys : List Bool, ys.length = n → valid ys → First xs ys := by
  apply reconstruct_with_gram
  intro p m i j
  rw [pinned_gram_entry]
  exact fibre_certificate_sound (certificates p m i j)

end GramWitness

section FactoredStream

/-- Equality against one representative per label is sufficient for an original assignment. -/
theorem occurrence_glue {O V : Type*} (label : O → V) (first : V → O)
    (hfirst : ∀ v, label (first v) = v) (bits : O → Bool) :
    (∀ i, bits i = bits (first (label i))) ↔
      ∃ x : V → Bool, ∀ i, bits i = x (label i) := by
  constructor
  · intro h
    exact ⟨fun v => bits (first v), h⟩
  · rintro ⟨x, h⟩ i
    rw [h i, h (first (label i)), hfirst]

/-- The factor acceptance predicate survives gluing to the original coordinates. -/
theorem factored_support {O V : Type*} (label : O → V) (first : V → O)
    (hfirst : ∀ v, label (first v) = v) (accept : (O → Bool) → Prop) :
    (∃ bits : O → Bool, (∀ i, bits i = bits (first (label i))) ∧ accept bits) ↔
      ∃ x : V → Bool, accept (fun i => x (label i)) := by
  constructor
  · rintro ⟨bits, hg, ha⟩
    obtain ⟨x, hx⟩ := (occurrence_glue label first hfirst bits).1 hg
    exact ⟨x, (funext hx) ▸ ha⟩
  · rintro ⟨x, hx⟩
    exact ⟨_, (occurrence_glue label first hfirst _).2 ⟨x, fun _ => rfl⟩, hx⟩

/-- Every residual solution lifts when the removed block has the full observed coset. -/
theorem absorb_with_lift {V W I J : Type*} [AddCommGroup V] [AddCommGroup W]
    (observe : V →+ W) (target offset : V) (port : I → V) (residual : J → V)
    (full : ∀ z, (∃ i, port i = z) ↔ observe z = observe offset) (j : J) :
    (∃ i, port i + residual j = target) ↔ observe (residual j) = observe (target - offset) := by
  calc
    (∃ i, port i + residual j = target) ↔ ∃ i, port i = target - residual j := by
      simp only [eq_sub_iff_add_eq]
    _ ↔ observe (target - residual j) = observe offset := full _
    _ ↔ observe (residual j) = observe (target - offset) := by
      rw [map_sub, map_sub, sub_eq_iff_eq_add, eq_sub_iff_add_eq]
      rw [add_comm (observe offset)]
      exact eq_comm

/-- Two sets with total cardinality above the ambient size cover every sum target. -/
theorem full_pair_cover {V : Type*} [AddCommGroup V] [Fintype V] [DecidableEq V]
    (a b : Finset V) (size : Fintype.card V < a.card + b.card) (target : V) :
    ∃ x ∈ a, ∃ y ∈ b, x + y = target := by
  let shift : V ↪ V :=
    ⟨fun y => target - y, fun x y h => by
      simpa using congrArg (fun z => target - z) h⟩
  by_contra h
  have disjoint : Disjoint a (b.map shift) := Finset.disjoint_left.mpr (by
    intro x hx hmap
    obtain ⟨y, hy, heq⟩ := Finset.mem_map.mp hmap
    exact h ⟨x, hx, y, hy, sub_eq_iff_eq_add.mp heq |>.symm⟩)
  have bound := Finset.card_le_univ (a ∪ b.map shift)
  rw [Finset.card_union_of_disjoint disjoint, Finset.card_map] at bound
  exact (not_lt_of_ge bound) size

/-- In a product of two independent factor spaces, each child target is sufficient. -/
theorem independent_product {I J X Y : Type*} (a : I → X) (b : J → Y)
    (x : X) (y : Y) :
    (∃ p : I × J, (a p.1, b p.2) = (x, y)) ↔ (∃ i, a i = x) ∧ (∃ j, b j = y) := by
  constructor
  · rintro ⟨⟨i, j⟩, h⟩
    exact ⟨⟨i, congrArg Prod.fst h⟩, ⟨j, congrArg Prod.snd h⟩⟩
  · rintro ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
    exact ⟨(i, j), Prod.ext hi hj⟩

end FactoredStream

section FrontierStream

variable {B : Type*}

def frontierProject (f : B → Bool → Bool) (b : B) : Bool :=
  f b false || f b true

/-- Choose the high cofactor exactly when it is a valid section. -/
def frontierSelect (f : B → Bool → Bool) (b : B) : Bool := f b true

theorem frontier_project_iff (f : B → Bool → Bool) (b : B) :
    frontierProject f b = true ↔ ∃ x : Bool, f b x = true := by
  simp only [frontierProject, Bool.or_eq_true]
  constructor
  · rintro (h | h)
    · exact ⟨false, h⟩
    · exact ⟨true, h⟩
  · rintro ⟨x, h⟩
    cases x
    · exact Or.inl h
    · exact Or.inr h

theorem frontier_select_sound (f : B → Bool → Bool) (b : B)
    (h : frontierProject f b = true) : f b (frontierSelect f b) = true := by
  cases high : f b true <;> simp_all [frontierProject, frontierSelect]

/-- A factor independent of the retired coordinate stays outside the projection. -/
theorem frontier_factor (f : B → Bool → Bool) (outside : B → Bool) (b : B) :
    frontierProject (fun b x => f b x && outside b) b =
      (frontierProject f b && outside b) := by
  cases h : outside b <;> simp [frontierProject, h]

theorem frontier_dual (f : B → Bool → Bool) (b : B) :
    Bool.not (frontierProject f b) = (Bool.not (f b false) && Bool.not (f b true)) := by
  cases h₀ : f b false <;> cases h₁ : f b true <;> simp [frontierProject, h₀, h₁]

theorem frontier_correction (s e : Bool) :
    (s && e).toNat = s.toNat - (s && Bool.not e).toNat ∧
      Bool.not (s && e) = (Bool.not s || (s && Bool.not e)) := by
  cases s <;> cases e <;> decide

def rgbInterpolate (a b : Bool) : Option Bool :=
  if a && b then none else some (Bool.not (a || b))

theorem rgb_interpolate_iff (a b c : Bool) :
    rgbInterpolate a b = some c ↔ a.toNat + b.toNat + c.toNat = 1 := by
  cases a <;> cases b <;> cases c <;> decide

theorem rgb_parity_relaxation (a b c : Bool)
    (h : rgbInterpolate a b = some c) : Bool.xor (Bool.xor a b) c = true := by
  cases a <;> cases b <;> cases c <;> simp_all [rgbInterpolate]

theorem rgb_binary_affine (a b : Bool) :
    rgbInterpolate a b = some false ↔ Bool.xor a b = true := by
  cases a <;> cases b <;> decide

theorem rgb_odd_defect (a b c : Bool) :
    rgbInterpolate a b = some c ↔
      Bool.xor (Bool.xor a b) c = true ∧ ¬ (a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

theorem rgb_fixed_one_section (b c : Bool) (h : Bool.xor b c = false) :
    rgbInterpolate true b = some c ↔ b = false := by
  cases b <;> cases c <;> simp_all [rgbInterpolate]

theorem field_fourier_guard (lhs rhs : Bool) :
    sign false + sign (Bool.xor lhs rhs) = if lhs = rhs then 2 else 0 := by
  cases lhs <;> cases rhs <;> decide

theorem field_fourier_lift (q r₀ r₁ : Bool) :
    (sign false + sign q) * sign r₀ +
      (sign false + sign (Bool.not q)) * sign r₁ =
      2 * sign (if q then r₁ else r₀) := by
  cases q <;> cases r₀ <;> cases r₁ <;> decide

theorem field_join_delta (a b da db : ℤ) :
    (a + da) * (b + db) - a * b = da * b + a * db + da * db := by
  ring

theorem frontier_pin (f : B → Bool → Bool) (x p : Bool) (y : B)
    (rejected : f y (Bool.not p) = false) :
    f y x = true ↔ x = p ∧ f y p = true := by
  cases x <;> cases p <;> simp_all

theorem frontier_pin_context (f g : B → Bool → Bool) (x p : Bool) (y : B)
    (rejected : f y (Bool.not p) = false) :
    (f y x && g y x) = true ↔ x = p ∧ (f y p && g y p) = true := by
  exact frontier_pin (fun b v => f b v && g b v) x p y (by simp [rejected])

def frontierRepair (f : B → Bool → Bool) (b : B) (preferred : Bool) : Bool :=
  if f b preferred then preferred else Bool.not preferred

theorem frontier_repair_retains (f : B → Bool → Bool) (b : B) (p : Bool)
    (h : f b p = true) : frontierRepair f b p = p := by
  simp [frontierRepair, h]

theorem frontier_repair_sound (f : B → Bool → Bool) (b : B) (p : Bool)
    (h : frontierProject f b = true) : f b (frontierRepair f b p) = true := by
  cases p <;> cases h₀ : f b false <;> cases h₁ : f b true <;>
    simp_all [frontierProject, frontierRepair]

/-- A boundary word is lost exactly when it was attainable and both
    of its updated extensions fail. -/
theorem frontier_projected_defect (f e : B → Bool → Bool) (b : B) :
    frontierProject (fun y x => f y x && e y x) b =
      (frontierProject f b && Bool.not (frontierProject f b &&
        (Bool.not (f b false && e b false) && Bool.not (f b true && e b true)))) := by
  cases h₀ : f b false <;> cases h₁ : f b true <;>
    cases e₀ : e b false <;> cases e₁ : e b true <;> simp [frontierProject, h₀, h₁, e₀, e₁]

def frontierReverse {X : Nat → Type*} (sectionAt : ∀ t, X (t + 1) → X t) :
    (t : Nat) → X t → X 0
  | 0, x => x
  | t + 1, x => frontierReverse sectionAt t (sectionAt t x)

theorem frontier_reverse_sound {X : Nat → Type*} (sectionAt : ∀ t, X (t + 1) → X t)
    (good : ∀ t, X t → Prop) (liftGood : ∀ t x, good (t + 1) x → good t (sectionAt t x))
    (t : Nat) (x : X t) (h : good t x) : good 0 (frontierReverse sectionAt t x) := by
  induction t with
  | zero => exact h
  | succ t ih => exact ih (sectionAt t x) (liftGood t x h)

end FrontierStream

end QuantumMorpher

#print axioms QuantumMorpher.polar_pivot
#print axioms QuantumMorpher.contract_on_support
#print axioms QuantumMorpher.selector_sum
#print axioms QuantumMorpher.gramNorm_eq
#print axioms QuantumMorpher.gram_positive
#print axioms QuantumMorpher.gaussian_gram_nonzero
#print axioms QuantumMorpher.indicator_norm_eq_sum
#print axioms QuantumMorpher.pinned_gram_entry
#print axioms QuantumMorpher.reconstruct_from_fibres
#print axioms QuantumMorpher.occurrence_glue
#print axioms QuantumMorpher.absorb_with_lift
#print axioms QuantumMorpher.full_pair_cover
#print axioms QuantumMorpher.independent_product
#print axioms QuantumMorpher.factored_support
#print axioms QuantumMorpher.frontier_project_iff
#print axioms QuantumMorpher.frontier_select_sound
#print axioms QuantumMorpher.frontier_factor
#print axioms QuantumMorpher.frontier_dual
#print axioms QuantumMorpher.frontier_correction
#print axioms QuantumMorpher.rgb_interpolate_iff
#print axioms QuantumMorpher.rgb_parity_relaxation
#print axioms QuantumMorpher.rgb_binary_affine
#print axioms QuantumMorpher.rgb_odd_defect
#print axioms QuantumMorpher.rgb_fixed_one_section
#print axioms QuantumMorpher.field_fourier_guard
#print axioms QuantumMorpher.field_fourier_lift
#print axioms QuantumMorpher.field_join_delta
#print axioms QuantumMorpher.frontier_pin
#print axioms QuantumMorpher.frontier_pin_context
#print axioms QuantumMorpher.frontier_repair_retains
#print axioms QuantumMorpher.frontier_repair_sound
#print axioms QuantumMorpher.frontier_projected_defect
#print axioms QuantumMorpher.frontier_reverse_sound
