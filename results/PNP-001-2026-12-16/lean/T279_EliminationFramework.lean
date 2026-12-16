import Mathlib

/-!
# PNP-001 · T279 — Formal framework for exact elimination; status of obligations 1–6

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Builds on T276–T278 (affine pairs, simultaneous/aggregated elimination = Shannon rule).
* NEW in T279 (Claude, 2026-12-03), kernel-verified:
  - `ElimRep`: ANY representation with an exact Shannon elimination operator
    (tensor/algebraic/compressed — only the semantic law `elim_sat` is required);
  - Obl. 1+2 (`elimAll_sat`): exactness under arbitrarily repeated elimination;
  - Obl. 5 (`wit_sat`): witness reconstruction with one evaluation per variable;
  - Obl. 4 given 3 (`runCost_le`): total cost ≤ (3n+1)·M if every stage costs ≤ M;
  - Obl. 6 (`exactOne_poly_of`): CONDITIONAL — from `PolyElim E enc` (the explicit
    statement of obligations 3–4) follows an exact polynomial-cost decision with witness
    for Positive Exact-One in this cost model;
  - tree instance (`Circ`): satisfies everything except `PolyElim`; its size is exactly
    `2^n (s+1) − 1` (`tree_size`).
* NOT established: `PolyElim E enc` for any `E`. The final theorem is NOT marked as
  established. The link "polynomial Exact-One decision ⇒ P = NP" (V26 Prop. 2.1,
  reduction from 3-SAT, machine model) is not formalised here.
* Cost model (disclosed assumption): `costElim`/`costEval` are fields supplied by the
  representation; for `Circ` they are node counts. They are not derived from a machine model.
-/

namespace PNP001.T279

abbrev Asg := ℕ → Bool

def upd (x : Asg) (i : ℕ) (b : Bool) : Asg := Function.update x i b

/-- A representation with an exact existential elimination operator. -/
structure ElimRep where
  R : Type
  sat : R → Asg → Bool
  elim : ℕ → R → R
  elim_sat : ∀ r i x, sat (elim i r) x = (sat r (upd x i false) || sat r (upd x i true))
  costElim : R → ℕ
  costEval : R → ℕ

variable (E : ElimRep)

def elimAll : List ℕ → E.R → E.R
  | [], r => r
  | i :: vs, r => E.elim i (elimAll vs r)

/-! ## Obligations 1 + 2: exactness under repeated elimination. -/
theorem elimAll_sat (vs : List ℕ) (r : E.R) (x : Asg) :
    E.sat (elimAll E vs r) x = true ↔ ∃ y, (∀ j, j ∉ vs → y j = x j) ∧ E.sat r y = true := by
  induction vs generalizing x with
  | nil =>
    refine ⟨fun h => ⟨x, fun _ _ => rfl, h⟩, fun ⟨y, hy, h⟩ => ?_⟩
    have : y = x := funext fun j => hy j (by simp)
    subst this; exact h
  | cons i vs ih =>
    simp only [elimAll, E.elim_sat, Bool.or_eq_true, ih]
    constructor
    · rintro (⟨y, hy, h⟩ | ⟨y, hy, h⟩) <;> refine ⟨y, fun j hj => ?_, h⟩ <;>
      · have hji : j ≠ i := fun e => hj (by simp [e])
        rw [hy j (fun h' => hj (by simp [h'])), upd, Function.update_of_ne hji]
    · rintro ⟨y, hy, h⟩
      have key : ∀ b, y i = b → ∀ j, j ∉ vs → y j = upd x i b j := by
        intro b hb j hj
        by_cases hji : j = i
        · subst hji; simp [upd, hb]
        · rw [upd, Function.update_of_ne hji]; exact hy j (by simp [hji, hj])
      cases hb : y i
      · exact Or.inl ⟨y, key false hb, h⟩
      · exact Or.inr ⟨y, key true hb, h⟩

/-! ## Obligation 5: witness reconstruction. -/
def wit : List ℕ → E.R → Asg → Asg
  | [], _, x => x
  | i :: vs, r, x => wit vs r (upd x i (!E.sat (elimAll E vs r) (upd x i false)))

theorem wit_sat (vs : List ℕ) (r : E.R) (x : Asg) (h : E.sat (elimAll E vs r) x = true) :
    E.sat r (wit E vs r x) = true := by
  induction vs generalizing x with
  | nil => exact h
  | cons i vs ih =>
    simp only [elimAll, E.elim_sat, Bool.or_eq_true] at h
    simp only [wit]
    apply ih
    cases h0 : E.sat (elimAll E vs r) (upd x i false)
    · simpa [h0] using h
    · simpa using h0

/-! ## Obligation 4 from 3: total cost. Per eliminated variable: one elimination and
two evaluations (decision bit + witness bit); plus the final evaluation. -/
def runCost : List ℕ → E.R → ℕ
  | [], r => E.costEval r
  | i :: vs, r =>
    E.costElim (elimAll E (i :: vs) r) + 2 * E.costEval (elimAll E (i :: vs) r) + runCost vs r

theorem runCost_le (vs : List ℕ) (r : E.R) (M : ℕ)
    (h : ∀ j ≤ vs.length, E.costElim (elimAll E (vs.drop j) r) ≤ M ∧
      E.costEval (elimAll E (vs.drop j) r) ≤ M) :
    runCost E vs r ≤ (3 * vs.length + 1) * M := by
  induction vs with
  | nil => simpa [runCost, elimAll] using (h 0 (le_refl _)).2
  | cons i vs ih =>
    have h0 := h 0 (Nat.zero_le _)
    have hr := ih fun j hj => h (j + 1) (by simp; omega)
    simp only [List.drop_zero] at h0
    simp only [runCost, List.length_cons]
    nlinarith [h0.1, h0.2, hr]

/-! ## Positive Exact-One. -/
abbrev Inst := List (ℕ × ℕ × ℕ)

def clauseOK (x : Asg) (cl : ℕ × ℕ × ℕ) : Prop :=
  (x cl.1).toNat + (x cl.2.1).toNat + (x cl.2.2).toNat = 1

def ExactOneSat (F : Inst) : Prop := ∃ x : Asg, ∀ cl ∈ F, clauseOK x cl

def vars (F : Inst) : List ℕ := F.flatMap fun cl => [cl.1, cl.2.1, cl.2.2]

theorem vars_length (F : Inst) : (vars F).length = 3 * F.length := by
  induction F with
  | nil => simp [vars]
  | cons cl F ih => simp only [vars, List.flatMap_cons, List.length_append] at ih ⊢; simp [ih]; ring

/-- Obligations 3 + 4 as an explicit, unproved proposition (NOT an axiom). -/
def PolyElim (enc : Inst → E.R) : Prop :=
  ∃ C k : ℕ, ∀ F : Inst, ∀ j ≤ (vars F).length,
    E.costElim (elimAll E ((vars F).drop j) (enc F)) ≤ C * (F.length + 1) ^ k ∧
    E.costEval (elimAll E ((vars F).drop j) (enc F)) ≤ C * (F.length + 1) ^ k

/-! ## Obligation 6 (conditional). -/
theorem exactOne_poly_of (enc : Inst → E.R)
    (henc : ∀ F x, E.sat (enc F) x = true ↔ ∀ cl ∈ F, clauseOK x cl)
    (hp : PolyElim E enc) :
    ∃ C k : ℕ, ∀ F : Inst,
      (E.sat (elimAll E (vars F) (enc F)) (fun _ => false) = true ↔ ExactOneSat F) ∧
      (ExactOneSat F → ∀ cl ∈ F, clauseOK (wit E (vars F) (enc F) (fun _ => false)) cl) ∧
      runCost E (vars F) (enc F) ≤ C * (F.length + 1) ^ k := by
  obtain ⟨C, k, hC⟩ := hp
  have dec : ∀ F, E.sat (elimAll E (vars F) (enc F)) (fun _ => false) = true ↔ ExactOneSat F := by
    intro F
    rw [elimAll_sat]
    constructor
    · rintro ⟨y, -, h⟩; exact ⟨y, (henc F y).1 h⟩
    · rintro ⟨y, hy⟩
      classical
      refine ⟨fun j => if j ∈ vars F then y j else false, fun j hj => by simp [hj], (henc F _).2 ?_⟩
      intro cl hcl
      have m : ∀ v ∈ [cl.1, cl.2.1, cl.2.2], v ∈ vars F := fun v hv =>
        List.mem_flatMap.2 ⟨cl, hcl, hv⟩
      simpa [clauseOK, m cl.1 (by simp), m cl.2.1 (by simp), m cl.2.2 (by simp)] using hy cl hcl
  refine ⟨10 * C, k + 1, fun F => ⟨dec F, fun hs => (henc F _).1 (wit_sat E _ _ _ ((dec F).2 hs)), ?_⟩⟩
  have h := runCost_le E (vars F) (enc F) _ (hC F)
  rw [vars_length] at h
  calc runCost E (vars F) (enc F) ≤ (3 * (3 * F.length) + 1) * (C * (F.length + 1) ^ k) := h
    _ ≤ 10 * C * (F.length + 1) ^ (k + 1) := by
      rw [pow_succ]
      have : 3 * (3 * F.length) + 1 ≤ 10 * (F.length + 1) := by omega
      calc (3 * (3 * F.length) + 1) * (C * (F.length + 1) ^ k)
          ≤ 10 * (F.length + 1) * (C * (F.length + 1) ^ k) := Nat.mul_le_mul_right _ this
        _ = 10 * C * ((F.length + 1) ^ k * (F.length + 1)) := by ring

/-! ## Tree instance: satisfies every obligation except `PolyElim`. -/
inductive Circ
  | lit (b : Bool)
  | var (i : ℕ)
  | neg (c : Circ)
  | and (c d : Circ)
  | or (c d : Circ)

namespace Circ

def eval : Circ → Asg → Bool
  | lit b, _ => b
  | var i, x => x i
  | neg c, x => !c.eval x
  | and c d, x => c.eval x && d.eval x
  | or c d, x => c.eval x || d.eval x

def subst (i : ℕ) (b : Bool) : Circ → Circ
  | lit a => lit a
  | var j => if j = i then lit b else var j
  | neg c => neg (c.subst i b)
  | and c d => and (c.subst i b) (d.subst i b)
  | or c d => or (c.subst i b) (d.subst i b)

def size : Circ → ℕ
  | lit _ => 1
  | var _ => 1
  | neg c => c.size + 1
  | and c d => c.size + d.size + 1
  | or c d => c.size + d.size + 1

theorem eval_subst (i : ℕ) (b : Bool) (c : Circ) (x : Asg) :
    (c.subst i b).eval x = c.eval (upd x i b) := by
  induction c with
  | lit a => rfl
  | var j => by_cases h : j = i <;> simp [subst, eval, upd, h]
  | neg c ih => simp [subst, eval, ih]
  | and c d ihc ihd => simp [subst, eval, ihc, ihd]
  | or c d ihc ihd => simp [subst, eval, ihc, ihd]

theorem size_subst (i : ℕ) (b : Bool) (c : Circ) : (c.subst i b).size = c.size := by
  induction c with
  | lit a => rfl
  | var j => by_cases h : j = i <;> simp [subst, size, h]
  | neg c ih => simp [subst, size, ih]
  | and c d ihc ihd => simp [subst, size, ihc, ihd]
  | or c d ihc ihd => simp [subst, size, ihc, ihd]

end Circ

abbrev treeRep : ElimRep where
  R := Circ
  sat := Circ.eval
  elim i c := .or (c.subst i false) (c.subst i true)
  elim_sat r i x := by simp [Circ.eval, Circ.eval_subst]
  costElim := Circ.size
  costEval := Circ.size

theorem tree_size (vs : List ℕ) (c : Circ) :
    (elimAll treeRep vs c : Circ).size + 1 = 2 ^ vs.length * (c.size + 1) := by
  induction vs with
  | nil => simp [elimAll]
  | cons i vs ih =>
    change (Circ.or _ _).size + 1 = _
    simp only [Circ.size, List.length_cons, pow_succ]
    rw [Circ.size_subst, Circ.size_subst]
    linarith

def clauseC (cl : ℕ × ℕ × ℕ) : Circ :=
  let a := Circ.var cl.1; let b := Circ.var cl.2.1; let c := Circ.var cl.2.2
  .or (.and a (.and (.neg b) (.neg c)))
    (.or (.and (.neg a) (.and b (.neg c))) (.and (.neg a) (.and (.neg b) c)))

def encTree (F : Inst) : Circ := F.foldr (fun cl acc => .and (clauseC cl) acc) (.lit true)

theorem clause_eval (cl : ℕ × ℕ × ℕ) (x : Asg) :
    (clauseC cl).eval x = true ↔ clauseOK x cl := by
  simp only [clauseC, Circ.eval, clauseOK]
  cases x cl.1 <;> cases x cl.2.1 <;> cases x cl.2.2 <;> simp

theorem encTree_sat (F : Inst) (x : Asg) :
    (encTree F).eval x = true ↔ ∀ cl ∈ F, clauseOK x cl := by
  induction F with
  | nil => simp [encTree, Circ.eval]
  | cons cl F ih =>
    have : encTree (cl :: F) = .and (clauseC cl) (encTree F) := rfl
    rw [this, List.forall_mem_cons, ← ih, ← clause_eval]
    simp [Circ.eval]

/-- Obligations 1, 2, 5 instantiated for the tree representation. -/
theorem tree_exact (F : Inst) :
    (elimAll treeRep (vars F) (encTree F) : Circ).eval (fun _ => false) = true ↔ ExactOneSat F := by
  change treeRep.sat _ _ = true ↔ _
  rw [elimAll_sat]
  constructor
  · rintro ⟨y, -, h⟩; exact ⟨y, (encTree_sat F y).1 h⟩
  · rintro ⟨y, hy⟩
    classical
    refine ⟨fun j => if j ∈ vars F then y j else false, fun j hj => by simp [hj], ?_⟩
    change (encTree F).eval _ = true
    rw [encTree_sat]
    intro cl hcl
    have m : ∀ v ∈ [cl.1, cl.2.1, cl.2.2], v ∈ vars F := fun v hv =>
      List.mem_flatMap.2 ⟨cl, hcl, hv⟩
    simpa [clauseOK, m cl.1 (by simp), m cl.2.1 (by simp), m cl.2.2 (by simp)] using hy cl hcl

end PNP001.T279

#print axioms PNP001.T279.elimAll_sat
#print axioms PNP001.T279.wit_sat
#print axioms PNP001.T279.runCost_le
#print axioms PNP001.T279.exactOne_poly_of
#print axioms PNP001.T279.tree_size
#print axioms PNP001.T279.tree_exact
