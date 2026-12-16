import Mathlib

/-!
# PNP-001 · T276 — Symbolic elimination without branching (affine-pair calculus)

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* V26 results used (not new): Exact-One `E(a,b,c) = a⊕b⊕c⊕abc` (§2.1), affine defect
  and quadratic-phase view (§5–6), §7.3 obligation.
* Builds on T274 (exact implicit representation; size additive under merge).
* Standard tool used (not new): Gaussian substitution over F₂.
* NEW in T276 (Claude, 2026-12-03), kernel-verified:
  - 276.1 pairwise XOR identity: Exact-One(u,v,w) ⇔ u+v+w=1 ∧ uv=vw=uw=0 over F₂, so an
    instance is exactly a list of affine pairs `ℓ(t)·m(t) = 0` (equations are pairs `(ℓ,ℓ)`);
  - 276.2 exact symbolic rules on affine pairs: constant factor, equal linear parts
    (same constant ⇒ equation, complementary ⇒ tautology), and equation elimination by
    substitution (pivot variable removed from every form) — no assignment is enumerated;
  - 276.3 evaluator `run`, exact for every fuel (`run_exact`), irreducible residual when
    fuel ≥ #pairs (`run_irreducible`);
  - 276.4 proved polynomial bound: cost ≤ m · (2(m+1)(2n+2) + n) for m pairs, n variables.
  Scope: decision is complete whenever the residual is empty or `none`. The residual
  (pairs with nonconstant, distinct, non-complementary linear parts) is the remaining
  §7.3 obligation; no claim is made about it here.
-/

namespace PNP001.T276

variable {n : ℕ}

abbrev Aff (n : ℕ) := (Fin n → ZMod 2) × ZMod 2

/-- Affine form `ℓ(t) = c + Σ a_i t_i` over F₂. -/
def ev (ℓ : Aff n) (t : Fin n → ZMod 2) : ZMod 2 := ℓ.2 + ∑ i, ℓ.1 i * t i

theorem z2_add_self : ∀ x : ZMod 2, x + x = 0 := by decide
theorem z2_ne_zero : ∀ x : ZMod 2, x ≠ 0 → x = 1 := by decide
theorem z2_sq : ∀ x : ZMod 2, x * x = 0 ↔ x = 0 := by decide
theorem z2_compl : ∀ x : ZMod 2, x * (x + 1) = 0 := by decide
theorem z2_diff : ∀ a b : ZMod 2, a ≠ b → b - a = 1 := by decide

def axpy (k : ZMod 2) (e ℓ : Aff n) : Aff n := (fun i => ℓ.1 i + k * e.1 i, ℓ.2 + k * e.2)

theorem ev_axpy (k : ZMod 2) (e ℓ : Aff n) (t : Fin n → ZMod 2) :
    ev (axpy k e ℓ) t = ev ℓ t + k * ev e t := by
  simp only [ev, axpy, add_mul, Finset.sum_add_distrib, mul_add, Finset.mul_sum, mul_assoc]
  ring

theorem ev_update (ℓ : Aff n) (t : Fin n → ZMod 2) (j : Fin n) (s : ZMod 2) :
    ev ℓ (Function.update t j s) = ev ℓ t + ℓ.1 j * (s - t j) := by
  simp only [ev]
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j),
    ← Finset.add_sum_erase _ _ (Finset.mem_univ j)]
  have : ∑ i ∈ Finset.univ.erase j, ℓ.1 i * Function.update t j s i =
      ∑ i ∈ Finset.univ.erase j, ℓ.1 i * t i :=
    Finset.sum_congr rfl fun i hi => by rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)]
  rw [this, Function.update_self]
  ring

theorem ev_indep (ℓ : Aff n) (t : Fin n → ZMod 2) (j : Fin n) (s : ZMod 2) (h : ℓ.1 j = 0) :
    ev ℓ (Function.update t j s) = ev ℓ t := by
  rw [ev_update, h]; ring

theorem ev_const (ℓ : Aff n) (t : Fin n → ZMod 2) (h : ℓ.1 = 0) : ev ℓ t = ℓ.2 := by
  simp [ev, h]

/-! ## 276.2 Equation elimination by substitution. -/

def pivot (e : Aff n) : Option (Fin n) := (List.finRange n).find? fun j => decide (e.1 j ≠ 0)

theorem pivot_some {e : Aff n} {j : Fin n} (h : pivot e = some j) : e.1 j = 1 :=
  z2_ne_zero _ (by simpa using List.find?_some h)

theorem pivot_none {e : Aff n} (h : pivot e = none) : e.1 = 0 :=
  funext fun j => by simpa using List.find?_eq_none.1 h j (List.mem_finRange j)

/-- Remove pivot `j` of equation `e` from `ℓ`. -/
def elim (j : Fin n) (e ℓ : Aff n) : Aff n := axpy (ℓ.1 j) e ℓ

theorem elim_coef (j : Fin n) (e ℓ : Aff n) (he : e.1 j = 1) : (elim j e ℓ).1 j = 0 := by
  simp [elim, axpy, he, z2_add_self]

theorem ev_elim (j : Fin n) (e ℓ : Aff n) (t : Fin n → ZMod 2) (h0 : ev e t = 0) :
    ev (elim j e ℓ) t = ev ℓ t := by
  simp [elim, ev_axpy, h0]

abbrev Pair (n : ℕ) := Aff n × Aff n

def holds (P : List (Pair n)) (t : Fin n → ZMod 2) : Prop := ∀ p ∈ P, ev p.1 t * ev p.2 t = 0

theorem holds_cons (x : Pair n) (P : List (Pair n)) (t : Fin n → ZMod 2) :
    holds (x :: P) t ↔ ev x.1 t * ev x.2 t = 0 ∧ holds P t := by
  simp [holds]

def Sem : Option (List (Pair n)) → Prop
  | none => False
  | some P => ∃ t, holds P t

def addEq (e : Aff n) (P : List (Pair n)) : Option (List (Pair n)) :=
  match pivot e with
  | none => if e.2 = 0 then some P else none
  | some j => some (P.map fun p => (elim j e p.1, elim j e p.2))

theorem addEq_length {e : Aff n} {P R : List (Pair n)} (h : addEq e P = some R) :
    R.length = P.length := by
  unfold addEq at h
  split at h
  · split_ifs at h; cases h; rfl
  · cases h; simp

theorem addEq_exact (e : Aff n) (P : List (Pair n)) :
    Sem (addEq e P) ↔ ∃ t, ev e t = 0 ∧ holds P t := by
  unfold addEq
  cases hp : pivot e with
  | none =>
    have hev : ∀ t, ev e t = e.2 := fun t => ev_const e t (pivot_none hp)
    by_cases hc : e.2 = 0 <;> simp [Sem, hc, hev]
  | some j =>
    have hj := pivot_some hp
    simp only [Sem, holds, List.forall_mem_map]
    constructor
    · rintro ⟨t, ht⟩
      have he' : ev e (Function.update t j (t j + ev e t)) = 0 := by
        rw [ev_update, hj, one_mul, add_sub_cancel_left, z2_add_self]
      refine ⟨_, he', fun p hp => ?_⟩
      rw [← ev_elim j e p.1 _ he', ← ev_elim j e p.2 _ he',
        ev_indep _ _ _ _ (elim_coef j e p.1 hj), ev_indep _ _ _ _ (elim_coef j e p.2 hj)]
      exact ht p hp
    · rintro ⟨t, he, ht⟩
      exact ⟨t, fun p hp => by rw [ev_elim _ _ _ _ he, ev_elim _ _ _ _ he]; exact ht p hp⟩

/-! ## 276.2 Pair rules. -/

inductive Out (n : ℕ)
  | drop
  | eq (ℓ : Aff n)
  | stuck

def Out.isStuck : Out n → Bool
  | .stuck => true
  | _ => false

def OutSem : Out n → (Fin n → ZMod 2) → Prop
  | .drop, _ => True
  | .eq ℓ, t => ev ℓ t = 0
  | .stuck, _ => False

def classify (p q : Aff n) : Out n :=
  if p.1 = 0 then (if p.2 = 0 then .drop else .eq q)
  else if q.1 = 0 then (if q.2 = 0 then .drop else .eq p)
  else if p.1 = q.1 then (if p.2 = q.2 then .eq p else .drop)
  else .stuck

theorem classify_sem (p q : Aff n) (t : Fin n → ZMod 2) (h : (classify p q).isStuck = false) :
    ev p t * ev q t = 0 ↔ OutSem (classify p q) t := by
  unfold classify at h ⊢
  split_ifs at h ⊢ with h1 h2 h3 h4 h5 h6
  · simp [OutSem, ev_const p t h1, h2]
  · simp [OutSem, ev_const p t h1, z2_ne_zero _ h2]
  · simp [OutSem, ev_const q t h3, h4]
  · simp [OutSem, ev_const q t h3, z2_ne_zero _ h4]
  · have : ev q t = ev p t := by simp [ev, h5, h6]
    simp [OutSem, this]
  · have : ev q t = ev p t + 1 := by
      rw [← z2_diff _ _ h6]; simp [ev, h5]; ring
    simp [OutSem, this, z2_compl]
  · simp [Out.isStuck] at h

def extract : List (Pair n) → Option (Out n × List (Pair n))
  | [] => none
  | x :: xs =>
    if (classify x.1 x.2).isStuck then (extract xs).map fun r => (r.1, x :: r.2)
    else some (classify x.1 x.2, xs)

theorem extract_spec : ∀ (P : List (Pair n)) (o : Out n) (R : List (Pair n)),
    extract P = some (o, R) →
    o.isStuck = false ∧ R.length + 1 = P.length ∧ ∀ t, (holds P t ↔ OutSem o t ∧ holds R t)
  | [], _, _, h => by simp [extract] at h
  | x :: xs, o, R, h => by
    unfold extract at h
    split_ifs at h with hs
    · obtain ⟨⟨o', R0⟩, h0, heq⟩ := Option.map_eq_some_iff.1 h
      cases heq
      obtain ⟨s1, s2, s3⟩ := extract_spec xs o' R0 h0
      refine ⟨s1, by simp [s2], fun t => ?_⟩
      simp only [holds_cons, s3]; tauto
    · cases h
      refine ⟨by simpa using hs, rfl, fun t => ?_⟩
      rw [holds_cons, classify_sem _ _ _ (by simpa using hs)]

/-! ## 276.3 The evaluator. -/

def run : ℕ → List (Pair n) → Option (List (Pair n))
  | 0, P => some P
  | k + 1, P =>
    match extract P with
    | none => some P
    | some (.drop, R) => run k R
    | some (.eq ℓ, R) => (addEq ℓ R).bind (run k)
    | some (.stuck, _) => some P

theorem run_exact (k : ℕ) : ∀ P : List (Pair n), Sem (run k P) ↔ ∃ t, holds P t := by
  induction k with
  | zero => intro P; simp [run, Sem]
  | succ k ih =>
    intro P
    cases he : extract P with
    | none => simp [run, he, Sem]
    | some r =>
      obtain ⟨o, R⟩ := r
      obtain ⟨s1, -, s3⟩ := extract_spec P o R he
      cases o with
      | drop => simp only [run, he, ih, s3, OutSem, true_and]
      | eq ℓ =>
        simp only [run, he]
        cases ha : addEq ℓ R with
        | none =>
          have := (addEq_exact ℓ R).not.1 (by simp [ha, Sem])
          simp only [Option.bind_none, Sem, false_iff]
          rintro ⟨t, ht⟩; exact this ⟨t, ((s3 t).1 ht).1, ((s3 t).1 ht).2⟩
        | some R' =>
          have h2 := addEq_exact ℓ R; rw [ha] at h2
          simp only [Option.bind_some, ih]
          rw [show (∃ t, holds R' t) ↔ Sem (some R') from Iff.rfl, h2]
          simp only [s3, OutSem]
      | stuck => simp [Out.isStuck] at s1

theorem run_irreducible (k : ℕ) : ∀ P R : List (Pair n), P.length ≤ k → run k P = some R →
    extract R = none := by
  induction k with
  | zero =>
    intro P R hl h
    obtain rfl : P = [] := List.eq_nil_of_length_eq_zero (by omega)
    simp [run] at h; subst h; rfl
  | succ k ih =>
    intro P R hl h
    cases he : extract P with
    | none => simp [run, he] at h; subst h; exact he
    | some r =>
      obtain ⟨o, R0⟩ := r
      obtain ⟨s1, s2, -⟩ := extract_spec P o R0 he
      cases o with
      | drop => simp only [run, he] at h; exact ih R0 R (by omega) h
      | eq ℓ =>
        simp only [run, he] at h
        cases ha : addEq ℓ R0 with
        | none => simp [ha] at h
        | some R' =>
          simp only [ha, Option.bind_some] at h
          exact ih R' R (by rw [addEq_length ha]; omega) h
      | stuck => simp [Out.isStuck] at s1

/-! ## 276.4 Cost model and proved polynomial bound. Unit = one coefficient cell.
`classify` reads two forms (`2n+2` cells) per pair during the scan; `addEq` finds a
pivot (`≤ n`) and rewrites every remaining pair (`2n+2` cells each). -/

def cost : ℕ → List (Pair n) → ℕ
  | 0, _ => 0
  | k + 1, P =>
    (P.length + 1) * (2 * n + 2) +
    match extract P with
    | none => 0
    | some (.drop, R) => cost k R
    | some (.eq ℓ, R) =>
      R.length * (2 * n + 2) + n +
      match addEq ℓ R with
      | none => 0
      | some R' => cost k R'
    | some (.stuck, _) => 0

def B (n m : ℕ) : ℕ := 2 * (m + 1) * (2 * n + 2) + n

theorem cost_bound (m k : ℕ) : ∀ P : List (Pair n), P.length ≤ m → cost k P ≤ k * B n m := by
  induction k with
  | zero => intro P _; simp [cost]
  | succ k ih =>
    intro P hl
    have hP : (P.length + 1) * (2 * n + 2) ≤ (m + 1) * (2 * n + 2) :=
      Nat.mul_le_mul_right _ (by omega)
    have e : (k + 1) * B n m = B n m + k * B n m := by ring
    have hB : B n m = 2 * ((m + 1) * (2 * n + 2)) + n := by unfold B; ring
    have hk := Nat.zero_le (k * B n m)
    cases he : extract P with
    | none => simp only [cost, he]; rw [e]; generalize k * B n m = Y at *; linarith
    | some r =>
      obtain ⟨o, R⟩ := r
      obtain ⟨-, s2, -⟩ := extract_spec P o R he
      have hR : R.length * (2 * n + 2) ≤ (m + 1) * (2 * n + 2) :=
        Nat.mul_le_mul_right _ (by omega)
      cases o with
      | drop =>
        have := ih R (by omega)
        simp only [cost, he]; rw [e]; generalize k * B n m = Y at *; linarith
      | eq ℓ =>
        cases ha : addEq ℓ R with
        | none => simp only [cost, he, ha]; rw [e]; generalize k * B n m = Y at *; linarith
        | some R' =>
          have := ih R' (by rw [addEq_length ha]; omega)
          simp only [cost, he, ha]; rw [e]; generalize k * B n m = Y at *; linarith
      | stuck => simp only [cost, he]; rw [e]; generalize k * B n m = Y at *; linarith

/-! ## 276.1 Encoding Positive Exact-One and the full decision theorem. -/

def ExactOne (t : Fin n → ZMod 2) (cl : Fin n × Fin n × Fin n) : Prop :=
  (t cl.1).val + (t cl.2.1).val + (t cl.2.2).val = 1

/-- 276.1 pairwise XOR identity (derived from V26 `E = a⊕b⊕c⊕abc`). -/
theorem xor_identity : ∀ u v w : ZMod 2,
    u.val + v.val + w.val = 1 ↔ (1 + (u + v + w) = 0 ∧ u * v = 0 ∧ v * w = 0 ∧ u * w = 0) := by
  decide

def var (a : Fin n) : Aff n := (Pi.single a 1, 0)

theorem ev_var (a : Fin n) (t : Fin n → ZMod 2) : ev (var a) t = t a := by
  simp [ev, var, Pi.single_apply]

def parity (a b c : Fin n) : Aff n := (Pi.single a 1 + Pi.single b 1 + Pi.single c 1, 1)

theorem ev_parity (a b c : Fin n) (t : Fin n → ZMod 2) :
    ev (parity a b c) t = 1 + (t a + t b + t c) := by
  simp [ev, parity, add_mul, Finset.sum_add_distrib, Pi.single_apply]

def clausePairs (cl : Fin n × Fin n × Fin n) : List (Pair n) :=
  let (a, b, c) := cl
  [(parity a b c, parity a b c), (var a, var b), (var b, var c), (var a, var c)]

theorem holds_clause (cl : Fin n × Fin n × Fin n) (t : Fin n → ZMod 2) :
    holds (clausePairs cl) t ↔ ExactOne t cl := by
  obtain ⟨a, b, c⟩ := cl
  simp only [clausePairs, holds_cons, ev_parity, ev_var, z2_sq, ExactOne, xor_identity]
  simp [holds]

def encode (F : List (Fin n × Fin n × Fin n)) : List (Pair n) := F.flatMap clausePairs

theorem holds_encode (F : List (Fin n × Fin n × Fin n)) (t : Fin n → ZMod 2) :
    holds (encode F) t ↔ ∀ cl ∈ F, ExactOne t cl := by
  simp only [← holds_clause]
  simp only [holds, encode, List.mem_flatMap]
  constructor
  · intro h cl hcl p hp; exact h p ⟨cl, hcl, hp⟩
  · rintro h p ⟨cl, hcl, hp⟩; exact h cl hcl p hp

/-- Symbolic decision of Positive Exact-One: exact, residual irreducible, polynomial. -/
def decideX (F : List (Fin n × Fin n × Fin n)) : Option (List (Pair n)) :=
  run (encode F).length (encode F)

theorem decideX_exact (F : List (Fin n × Fin n × Fin n)) :
    Sem (decideX F) ↔ ∃ t, ∀ cl ∈ F, ExactOne t cl := by
  simp only [decideX, run_exact, holds_encode]

theorem decideX_residual (F : List (Fin n × Fin n × Fin n)) (R : List (Pair n))
    (h : decideX F = some R) : extract R = none :=
  run_irreducible _ _ _ le_rfl h

theorem encode_length (F : List (Fin n × Fin n × Fin n)) : (encode F).length = 4 * F.length := by
  induction F with
  | nil => simp [encode]
  | cons cl F ih => simp only [encode, List.flatMap_cons, List.length_append] at ih ⊢; simp [clausePairs, ih]; ring

theorem decideX_cost (F : List (Fin n × Fin n × Fin n)) :
    cost (encode F).length (encode F) ≤ 4 * F.length * B n (4 * F.length) := by
  rw [← encode_length]; exact cost_bound _ _ _ le_rfl

end PNP001.T276

-- Executable checks: (a) one clause leaves an irreducible residual of 3 pairs (some 3);
-- (b) [(0,0,1),(1,1,0)] forces x0=0,x1=1 and x1=0: decided UNSAT symbolically (false).
open PNP001.T276 in
#eval ((decideX (n := 3) [(0, 1, 2)]).map List.length,
       (decideX (n := 2) [(0, 0, 1), (1, 1, 0)]).isSome)

#print axioms PNP001.T276.decideX_exact
#print axioms PNP001.T276.decideX_residual
#print axioms PNP001.T276.decideX_cost
