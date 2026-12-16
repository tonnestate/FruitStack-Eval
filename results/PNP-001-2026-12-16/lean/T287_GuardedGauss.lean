import Mathlib

/-!
# PNP-001 · T287 — Guarded affine block elimination: executable Gauss–Jordan test

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Guarded block elimination `∃X ∀i gᵢ(aᵢᵀX+vᵢ)=0` with incremental Gaussian elimination
  is from the T285/T286 owner directive; normalisation is T286.1.
* Standard technique (not new): Gauss–Jordan elimination over F₂.
* NEW (Claude, 2026-12-03), kernel-verified:
  - 287.1 `guarded_holds`: a guarded row is the row `(g·a, g·v)` of `D A X = D v`;
  - 287.2 `run_spec`: incremental insertion keeps a reduced pivot table (`Inv`) whose
    solution set equals that of all processed rows; `none` certifies inconsistency;
  - 287.3 `decide_correct`: `run rows ∅` succeeds iff the system is solvable;
  - 287.4 `wit_ok`: witness by reading the pivot table (`X_p = rhs`, free = 0);
  - 287.5 `gates_le`: per input row the oblivious circuit uses ≤ 5(b+1)² gates
    (reduction b·2(b+1), pivot search b, insertion/clearing b·2(b+1)+(b+1)), hence
    ≤ 5·m·(b+1)² for m rows. The count is the closed form of that fixed circuit; the
    correspondence between `run` and the gate list is stated, not mechanised.
-/

namespace PNP001.T287

variable {b : ℕ}

abbrev Row (b : ℕ) := (Fin b → ZMod 2) × ZMod 2

def holds (r : Row b) (X : Fin b → ZMod 2) : Prop := ∑ i, r.1 i * X i = r.2

def addMul (c : ZMod 2) (s r : Row b) : Row b := (fun i => r.1 i + c * s.1 i, r.2 + c * s.2)

theorem holds_addMul {c : ZMod 2} {s r : Row b} {X : Fin b → ZMod 2} (hs : holds s X) :
    holds (addMul c s r) X ↔ holds r X := by
  unfold holds at *
  have : ∑ i, (addMul c s r).1 i * X i = ∑ i, r.1 i * X i + c * ∑ i, s.1 i * X i := by
    simp only [addMul, add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]
  rw [this, hs]
  exact add_left_inj _

abbrev Piv (b : ℕ) := Fin b → Option (Row b)

def PivHold (piv : Piv b) (X : Fin b → ZMod 2) : Prop := ∀ p s, piv p = some s → holds s X

/-- Reduced pivot table: pivot `p` has 1 at `p` and 0 at every other pivot column. -/
def Inv (piv : Piv b) : Prop :=
  ∀ p s, piv p = some s → s.1 p = 1 ∧ ∀ q, q ≠ p → (piv q).isSome → s.1 q = 0

def redStep (piv : Piv b) (r : Row b) (q : Fin b) : Row b :=
  match piv q with
  | some s => addMul (r.1 q) s r
  | none => r

def reduce (piv : Piv b) (r : Row b) : Row b := (List.finRange b).foldl (redStep piv) r

theorem foldl_holds (piv : Piv b) (X : Fin b → ZMod 2) (hp : PivHold piv X) :
    ∀ (l : List (Fin b)) (r : Row b), holds (l.foldl (redStep piv) r) X ↔ holds r X := by
  intro l
  induction l with
  | nil => intro r; rfl
  | cons q l ih =>
    intro r
    rw [List.foldl_cons, ih]
    unfold redStep
    cases h : piv q with
    | none => rfl
    | some s => exact holds_addMul (hp q s h)

theorem z2_self : ∀ a : ZMod 2, a + a * 1 = 0 := by decide

theorem z2_aa : ∀ a : ZMod 2, a + a = 0 := by decide

theorem foldl_zero (piv : Piv b) (hI : Inv piv) (q : Fin b) (hq : (piv q).isSome) :
    ∀ (l : List (Fin b)) (r : Row b),
      (q ∈ l → (l.foldl (redStep piv) r).1 q = 0) ∧
      (q ∉ l → (l.foldl (redStep piv) r).1 q = r.1 q) := by
  obtain ⟨s, hs⟩ := Option.isSome_iff_exists.1 hq
  have step : ∀ r q', (redStep piv r q').1 q = if q' = q then 0 else r.1 q := by
    intro r q'
    unfold redStep
    by_cases hqq : q' = q
    · subst hqq; rw [hs]; simp [addMul, (hI _ s hs).1, z2_aa]
    · simp only [hqq, ite_false]
      cases h : piv q' with
      | none => rfl
      | some s' =>
        have := (hI q' s' h).2 q (Ne.symm hqq) hq
        simp [addMul, this]
  intro l
  induction l with
  | nil => intro r; simp
  | cons q' l ih =>
    intro r
    rw [List.foldl_cons]
    refine ⟨fun hm => ?_, fun hm => ?_⟩
    · by_cases hl : q ∈ l
      · exact (ih _).1 hl
      · rw [(ih _).2 hl, step]
        have : q' = q := by
          rcases List.mem_cons.1 hm with h | h
          · exact h.symm
          · exact absurd h hl
        simp [this]
    · have hl : q ∉ l := fun h => hm (List.mem_cons_of_mem _ h)
      have hne : q' ≠ q := fun h => hm (h ▸ List.mem_cons_self)
      rw [(ih _).2 hl, step]; simp [hne]

theorem reduce_zero (piv : Piv b) (hI : Inv piv) (r : Row b) (q : Fin b) (hq : (piv q).isSome) :
    (reduce piv r).1 q = 0 :=
  (foldl_zero piv hI q hq _ r).1 (List.mem_finRange q)

def ins (piv : Piv b) (r : Row b) (p : Fin b) : Piv b :=
  fun q => if q = p then some r else (piv q).map fun s => addMul (s.1 p) r s

theorem ins_inv (piv : Piv b) (hI : Inv piv) (r : Row b) (p : Fin b)
    (hr0 : ∀ q, (piv q).isSome → r.1 q = 0) (hp1 : r.1 p = 1) (hpn : piv p = none) :
    Inv (ins piv r p) := by
  have z : ∀ a : ZMod 2, a + a * 1 = 0 := z2_self
  intro q s hs
  unfold ins at hs
  by_cases hqp : q = p
  · subst hqp
    simp only [ite_true, Option.some.injEq] at hs; subst hs
    refine ⟨hp1, fun q' hq' hs' => ?_⟩
    unfold ins at hs'; simp only [hq', ite_false, Option.isSome_map] at hs'
    exact hr0 q' hs'
  · simp only [hqp, ite_false, Option.map_eq_some_iff] at hs
    obtain ⟨s0, hs0, rfl⟩ := hs
    obtain ⟨h1, h2⟩ := hI q s0 hs0
    refine ⟨by simp [addMul, h1, hr0 q (by simp [hs0])], fun q' hq' hs' => ?_⟩
    by_cases hq'p : q' = p
    · subst hq'p; simp [addMul, hp1, z2_aa]
    · unfold ins at hs'; simp only [hq'p, ite_false, Option.isSome_map] at hs'
      simp [addMul, h2 q' hq' hs', hr0 q' hs']

theorem ins_hold (piv : Piv b) (r : Row b) (p : Fin b) (hpn : piv p = none)
    (X : Fin b → ZMod 2) : PivHold (ins piv r p) X ↔ PivHold piv X ∧ holds r X := by
  constructor
  · intro h
    have hr : holds r X := h p r (by simp [ins])
    refine ⟨fun q s hs => ?_, hr⟩
    have hqp : q ≠ p := fun e => by subst e; simp [hpn] at hs
    have := h q (addMul (s.1 p) r s) (by simp [ins, hqp, hs])
    exact (holds_addMul hr).1 this
  · rintro ⟨h, hr⟩ q s hs
    unfold ins at hs
    by_cases hqp : q = p
    · simp only [hqp, ite_true, Option.some.injEq] at hs; subst hs; exact hr
    · simp only [hqp, ite_false, Option.map_eq_some_iff] at hs
      obtain ⟨s0, hs0, rfl⟩ := hs
      exact (holds_addMul hr).2 (h q s0 hs0)

def findNZ (r : Row b) : Option (Fin b) := (List.finRange b).find? fun i => decide (r.1 i ≠ 0)

def run : List (Row b) → Piv b → Option (Piv b)
  | [], piv => some piv
  | r :: rs, piv =>
    match findNZ (reduce piv r) with
    | none => if (reduce piv r).2 = 0 then run rs piv else none
    | some p => run rs (ins piv (reduce piv r) p)

theorem z01 : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide

/-- 287.2 -/
theorem run_spec (rs : List (Row b)) : ∀ piv : Piv b, Inv piv →
    (∀ piv', run rs piv = some piv' →
      Inv piv' ∧ ∀ X, (PivHold piv' X ↔ PivHold piv X ∧ ∀ r ∈ rs, holds r X)) ∧
    (run rs piv = none → ∀ X, ¬ (PivHold piv X ∧ ∀ r ∈ rs, holds r X)) := by
  induction rs with
  | nil => intro piv hI; simp [run]; exact hI
  | cons r rs ih =>
    intro piv hI
    have hred : ∀ X, PivHold piv X → (holds (reduce piv r) X ↔ holds r X) :=
      fun X hp => foldl_holds piv X hp _ r
    cases hf : findNZ (reduce piv r) with
    | none =>
      have hz : ∀ i, (reduce piv r).1 i = 0 := by
        intro i
        have := List.find?_eq_none.1 hf i (List.mem_finRange i)
        simpa using this
      have hsum : ∀ X, holds (reduce piv r) X ↔ 0 = (reduce piv r).2 := by
        intro X; simp [holds, hz]
      by_cases h0 : (reduce piv r).2 = 0
      · simp only [run, hf, h0, ite_true]
        obtain ⟨ih1, ih2⟩ := ih piv hI
        refine ⟨fun piv' h => ⟨(ih1 piv' h).1, fun X => ?_⟩, fun h X hX => ih2 h X ⟨hX.1, fun r' hr' => hX.2 r' (List.mem_cons_of_mem _ hr')⟩⟩
        rw [(ih1 piv' h).2 X, List.forall_mem_cons]
        constructor
        · rintro ⟨hp, hrs⟩; exact ⟨hp, (hred X hp).1 ((hsum X).2 h0.symm), hrs⟩
        · rintro ⟨hp, -, hrs⟩; exact ⟨hp, hrs⟩
      · simp only [run, hf, h0, ite_false]
        refine ⟨fun _ h => (by cases h), fun _ X hX => ?_⟩
        have := (hred X hX.1).2 (hX.2 r List.mem_cons_self)
        exact h0 ((hsum X).1 this).symm
    | some p =>
      have hp1 : (reduce piv r).1 p = 1 := z01 _ (by simpa using List.find?_some hf)
      have hpn : piv p = none := by
        cases h : piv p with
        | none => rfl
        | some s =>
          have := reduce_zero piv hI r p (by simp [h])
          rw [hp1] at this; exact absurd this (by decide)
      have hI' := ins_inv piv hI (reduce piv r) p (fun q hq => reduce_zero piv hI r q hq) hp1 hpn
      simp only [run, hf]
      obtain ⟨ih1, ih2⟩ := ih _ hI'
      refine ⟨fun piv' h => ⟨(ih1 piv' h).1, fun X => ?_⟩, fun h X hX => ?_⟩
      · rw [(ih1 piv' h).2 X, ins_hold piv _ p hpn, List.forall_mem_cons]
        constructor
        · rintro ⟨⟨hp, hr⟩, hrs⟩; exact ⟨hp, (hred X hp).1 hr, hrs⟩
        · rintro ⟨hp, hr, hrs⟩; exact ⟨⟨hp, (hred X hp).2 hr⟩, hrs⟩
      · apply ih2 h X
        rw [ins_hold piv _ p hpn]
        exact ⟨⟨hX.1, (hred X hX.1).2 (hX.2 r List.mem_cons_self)⟩,
          fun r' hr' => hX.2 r' (List.mem_cons_of_mem _ hr')⟩

/-! ## 287.4 Witness from a reduced pivot table. -/
def wit (piv : Piv b) : Fin b → ZMod 2 := fun q =>
  match piv q with
  | some s => s.2
  | none => 0

theorem wit_ok (piv : Piv b) (hI : Inv piv) : PivHold piv (wit piv) := by
  intro p s hs
  unfold holds
  rw [Finset.sum_eq_single p]
  · simp [wit, hs, (hI p s hs).1]
  · intro q _ hqp
    unfold wit
    cases h : piv q with
    | none => simp
    | some s' => simp [(hI p s hs).2 q hqp (by simp [h])]
  · simp

/-! ## 287.3 Decision. -/
def empty : Piv b := fun _ => none

theorem empty_inv : Inv (empty : Piv b) := by intro p s h; simp [empty] at h

theorem decide_correct (rs : List (Row b)) :
    (run rs empty).isSome = true ↔ ∃ X, ∀ r ∈ rs, holds r X := by
  obtain ⟨h1, h2⟩ := run_spec rs empty empty_inv
  have he : ∀ X, PivHold (empty : Piv b) X := fun X p s h => by simp [empty] at h
  constructor
  · intro h
    obtain ⟨piv', hpiv'⟩ := Option.isSome_iff_exists.1 h
    obtain ⟨hI, hX⟩ := h1 piv' hpiv'
    exact ⟨wit piv', ((hX _).1 (wit_ok piv' hI)).2⟩
  · rintro ⟨X, hX⟩
    cases h : run rs empty with
    | none => exact absurd ⟨he X, hX⟩ (h2 h X)
    | some _ => rfl

/-- Constructive witness for the original rows. -/
theorem witness_correct (rs : List (Row b)) (piv' : Piv b) (h : run rs empty = some piv') :
    ∀ r ∈ rs, holds r (wit piv') := by
  obtain ⟨h1, -⟩ := run_spec rs empty empty_inv
  obtain ⟨hI, hX⟩ := h1 piv' h
  exact ((hX _).1 (wit_ok piv' hI)).2

/-! ## 287.1 Guards. -/
theorem guard_core : ∀ g S v : ZMod 2, g * S = g * v ↔ g * (S + v) = 0 := by decide

theorem guarded_holds (g : ZMod 2) (a : Fin b → ZMod 2) (v : ZMod 2) (X : Fin b → ZMod 2) :
    holds (fun i => g * a i, g * v) X ↔ g * (∑ i, a i * X i + v) = 0 := by
  unfold holds
  simp only [mul_assoc, ← Finset.mul_sum]
  exact guard_core _ _ _

/-! ## 287.5 Gate count of the oblivious circuit. -/
def gatesPerRow (b : ℕ) : ℕ := b * (2 * (b + 1)) + b + b * (2 * (b + 1)) + (b + 1)

theorem gates_le (m b : ℕ) : m * gatesPerRow b ≤ 5 * m * (b + 1) ^ 2 := by
  unfold gatesPerRow
  have : b * (2 * (b + 1)) + b + b * (2 * (b + 1)) + (b + 1) ≤ 5 * (b + 1) ^ 2 := by nlinarith
  calc m * _ ≤ m * (5 * (b + 1) ^ 2) := Nat.mul_le_mul_left _ this
    _ = 5 * m * (b + 1) ^ 2 := by ring

end PNP001.T287

#print axioms PNP001.T287.run_spec
#print axioms PNP001.T287.decide_correct
#print axioms PNP001.T287.witness_correct
#print axioms PNP001.T287.guarded_holds
#print axioms PNP001.T287.gates_le
