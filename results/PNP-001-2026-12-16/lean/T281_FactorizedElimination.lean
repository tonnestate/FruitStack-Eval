import T279_EliminationFramework

/-!
# PNP-001 · T281 — Factorized (bucket) elimination: exact, closed, size bound by level

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Builds on T279 (`ElimRep`, `elimAll_sat`, `wit_sat`, `exactOne_poly_of`, `Circ`).
* The identity `Qₓ(A ∨ B) = A ∨ Qₓ(B)` for `A` independent of `x` was given in the T281
  owner directive; here it appears in satisfaction form (`∃x (A ∧ B) = A ∧ ∃x B`) and is
  verified as `step_sat`. Standard technique: bucket elimination (Davis–Putnam/Dechter).
* NEW in T281 (Claude, 2026-12-03), kernel-verified:
  - `facRep`: factor-list representation; elimination of `x` restricts ONLY the factors
    mentioning `x` (no global closure, no expansion), instance of T279 `ElimRep`;
    so obligations 1, 2, 5 of T279 hold for it;
  - 281.1 size invariant per factor: `size + 1 ≤ 2^lev · 2w` (`inv_step`), where `lev`
    = nesting depth of eliminations that built the factor and `w` = absorbed weight;
  - 281.2 conservation: total weight grows by exactly 2 per elimination (`W_step`);
  - 281.3 stage cost: `cost ≤ 2^{maxLev} · 2 · (W₀ + 2k)` after `k` eliminations;
  - 281.4 `poly_of_logdepth`: if the factor nesting depth is ≤ c·log₂(|F|+1) on every
    stage (i.e. `2^{maxLev} ≤ (|F|+1)^c`), then T279 `PolyElim` holds and the conditional
    T279 theorem yields a polynomial exact decision with witness.
* NOT established: the depth hypothesis of 281.4 for general Exact-One instances.
-/

namespace PNP001.T281

open PNP001.T279

def mentions (i : ℕ) : Circ → Bool
  | .lit _ => false
  | .var j => j == i
  | .neg c => mentions i c
  | .and c d => mentions i c || mentions i d
  | .or c d => mentions i c || mentions i d

theorem eval_upd_of_not (i : ℕ) (b : Bool) (c : Circ) (x : Asg) (h : mentions i c = false) :
    c.eval (upd x i b) = c.eval x := by
  induction c with
  | lit a => rfl
  | var j =>
    have : j ≠ i := by simpa [mentions] using h
    simp [Circ.eval, upd, Function.update_of_ne this]
  | neg c ih => simp_all [mentions, Circ.eval]
  | and c d ihc ihd => simp_all [mentions, Circ.eval]
  | or c d ihc ihd => simp_all [mentions, Circ.eval]

def andAll : List Circ → Circ
  | [] => .lit true
  | c :: cs => .and c (andAll cs)

theorem eval_andAll (l : List Circ) (x : Asg) : (andAll l).eval x = l.all (·.eval x) := by
  induction l with
  | nil => rfl
  | cons c l ih => simp [andAll, Circ.eval, ih]

theorem size_andAll (l : List Circ) : (andAll l).size = (l.map (·.size + 1)).sum + 1 := by
  induction l with
  | nil => rfl
  | cons c l ih => simp [andAll, Circ.size, ih]; ring

structure Fac where
  c : Circ
  lev : ℕ
  w : ℕ

def maxLev (r : List Fac) : ℕ := (r.map (·.lev)).foldr max 0

def W (r : List Fac) : ℕ := (r.map (·.w)).sum

def sz (r : List Fac) : ℕ := (r.map (·.c.size + 1)).sum

/-- Bucket elimination of variable `i`. -/
def step (i : ℕ) (r : List Fac) : List Fac :=
  let B := r.filter (fun f => mentions i f.c)
  let A := andAll (B.map (·.c))
  r.filter (fun f => !mentions i f.c) ++
    [⟨.or (A.subst i false) (A.subst i true), maxLev B + 1, W B + 2⟩]

def satF (r : List Fac) (x : Asg) : Bool := r.all (·.c.eval x)

theorem all_split {α : Type*} (p g : α → Bool) (r : List α) :
    r.all g = ((r.filter p).all g && (r.filter (fun a => !p a)).all g) := by
  rw [Bool.eq_iff_iff]
  simp only [Bool.and_eq_true, List.all_eq_true, List.mem_filter]
  constructor
  · intro h; exact ⟨fun a ha => h a ha.1, fun a ha => h a ha.1⟩
  · rintro ⟨h1, h2⟩ a ha
    cases hp : p a
    · exact h2 a ⟨ha, by simp [hp]⟩
    · exact h1 a ⟨ha, hp⟩

theorem step_sat (i : ℕ) (r : List Fac) (x : Asg) :
    satF (step i r) x = (satF r (upd x i false) || satF r (upd x i true)) := by
  have hR : ∀ b, (r.filter (fun f => !mentions i f.c)).all (·.c.eval (upd x i b)) =
      (r.filter (fun f => !mentions i f.c)).all (·.c.eval x) := by
    intro b
    rw [Bool.eq_iff_iff]; simp only [List.all_eq_true]
    refine forall₂_congr fun f hf => ?_
    simp only [List.mem_filter, Bool.not_eq_true'] at hf
    rw [eval_upd_of_not i b f.c x hf.2]
  have hB : ∀ b, (r.filter (fun f => mentions i f.c)).all (·.c.eval (upd x i b)) =
      (andAll ((r.filter (fun f => mentions i f.c)).map (·.c))).eval (upd x i b) := by
    intro b; rw [eval_andAll]; simp [List.all_map, Function.comp_def]
  simp only [satF, step, List.all_append, List.all_cons, List.all_nil, Bool.and_true,
    Circ.eval, Circ.eval_subst]
  rw [all_split (fun f => mentions i f.c) _ r, all_split (fun f => mentions i f.c) _ r,
    hR, hR, hB, hB]
  cases (r.filter (fun f => !mentions i f.c)).all (·.c.eval x) <;> simp [Bool.and_comm]

/-- The factor-list representation as a T279 `ElimRep`. -/
abbrev facRep : ElimRep where
  R := List Fac
  sat := satF
  elim := step
  elim_sat r i x := step_sat i r x
  costElim := sz
  costEval := sz

/-! ## 281.1 Size invariant. -/
def Inv (f : Fac) : Prop := f.c.size + 1 ≤ 2 ^ f.lev * (2 * f.w)

theorem le_maxLev {r : List Fac} {f : Fac} (h : f ∈ r) : f.lev ≤ maxLev r := by
  induction r with
  | nil => simp at h
  | cons g r ih =>
    simp only [maxLev, List.map_cons, List.foldr_cons] at ih ⊢
    rcases List.mem_cons.1 h with rfl | h
    · exact le_max_left _ _
    · exact (ih h).trans (le_max_right _ _)

theorem sz_le (r : List Fac) (M : ℕ) (hI : ∀ f ∈ r, Inv f) (hM : ∀ f ∈ r, f.lev ≤ M) :
    sz r ≤ 2 ^ M * (2 * W r) := by
  induction r with
  | nil => simp [sz, W]
  | cons f r ih =>
    have h1 : f.c.size + 1 ≤ 2 ^ M * (2 * f.w) :=
      (hI f (by simp)).trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) (hM f (by simp))))
    have h2 := ih (fun g hg => hI g (by simp [hg])) (fun g hg => hM g (by simp [hg]))
    simp only [sz, W, List.map_cons, List.sum_cons] at h2 ⊢
    nlinarith

theorem inv_step (i : ℕ) (r : List Fac) (hI : ∀ f ∈ r, Inv f) : ∀ f ∈ step i r, Inv f := by
  intro f hf
  simp only [step, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with hf | rfl
  · exact hI f (List.mem_filter.1 hf).1
  · set B := r.filter (fun f => mentions i f.c)
    have hBI : ∀ g ∈ B, Inv g := fun g hg => hI g (List.mem_filter.1 hg).1
    have hs := sz_le B (maxLev B) hBI (fun g hg => le_maxLev hg)
    have hA : (andAll (B.map (·.c))).size = sz B + 1 := by
      rw [size_andAll]; simp [sz, Function.comp_def]
    simp only [Inv, Circ.size, Circ.size_subst, hA, pow_succ]
    have hp : 1 ≤ 2 ^ maxLev B := Nat.one_le_two_pow
    nlinarith

/-! ## 281.2 Weight conservation. -/
theorem W_split (p : Fac → Bool) (r : List Fac) :
    W r = W (r.filter p) + W (r.filter (fun a => !p a)) := by
  induction r with
  | nil => rfl
  | cons a r ih => cases hp : p a <;> simp [W, List.filter_cons, hp] at ih ⊢ <;> omega

theorem W_step (i : ℕ) (r : List Fac) : W (step i r) = W r + 2 := by
  have := W_split (fun f => mentions i f.c) r
  simp only [step, W, List.map_append, List.sum_append, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil] at this ⊢
  omega

/-! ## 281.3 Stage invariants. -/
theorem stage (vs : List ℕ) (r : List Fac) (hI : ∀ f ∈ r, Inv f) :
    (∀ f ∈ (elimAll facRep vs r : List Fac), Inv f) ∧
      W (elimAll facRep vs r : List Fac) = W r + 2 * vs.length := by
  induction vs with
  | nil => exact ⟨hI, by simp [elimAll]⟩
  | cons i vs ih =>
    refine ⟨inv_step i _ ih.1, ?_⟩
    change W (step i _) = _
    rw [W_step, ih.2]; simp; ring

theorem stage_cost (vs : List ℕ) (r : List Fac) (hI : ∀ f ∈ r, Inv f) :
    sz (elimAll facRep vs r : List Fac) ≤
      2 ^ maxLev (elimAll facRep vs r : List Fac) * (2 * (W r + 2 * vs.length)) := by
  have := sz_le _ _ (stage vs r hI).1 (fun f hf => le_maxLev hf)
  rwa [(stage vs r hI).2] at this

/-! ## Exact-One encoding. -/
def encF (F : Inst) : List Fac := F.map fun cl => ⟨clauseC cl, 0, (clauseC cl).size + 1⟩

theorem encF_sat (F : Inst) (x : Asg) : satF (encF F) x = true ↔ ∀ cl ∈ F, clauseOK x cl := by
  simp [satF, encF, ← clause_eval]

theorem encF_inv (F : Inst) : ∀ f ∈ encF F, Inv f := by
  intro f hf
  obtain ⟨cl, -, rfl⟩ := List.mem_map.1 hf
  simp only [Inv]; omega

theorem W_encF (F : Inst) : W (encF F) = 24 * F.length := by
  induction F with
  | nil => rfl
  | cons cl F ih =>
    simp only [W, encF, List.map_map, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]; simp [clauseC, Circ.size]; ring

/-! ## 281.4 Polynomial decision under logarithmic factor depth. -/
theorem poly_of_logdepth
    (hd : ∃ c : ℕ, ∀ F : Inst, ∀ j ≤ (vars F).length,
      2 ^ maxLev (elimAll facRep ((vars F).drop j) (encF F) : List Fac) ≤ (F.length + 1) ^ c) :
    PolyElim facRep encF := by
  obtain ⟨c, hc⟩ := hd
  refine ⟨60, c + 1, fun F j hj => ?_⟩
  have key : sz (elimAll facRep ((vars F).drop j) (encF F) : List Fac) ≤ 60 * (F.length + 1) ^ (c + 1) := by
    refine (stage_cost _ _ (encF_inv F)).trans ?_
    have hl : ((vars F).drop j).length ≤ 3 * F.length := by simp [vars_length]
    rw [W_encF]
    calc 2 ^ maxLev _ * (2 * (24 * F.length + 2 * ((vars F).drop j).length))
        ≤ (F.length + 1) ^ c * (60 * (F.length + 1)) :=
          Nat.mul_le_mul (hc F j hj) (by omega)
      _ = 60 * (F.length + 1) ^ (c + 1) := by ring
  exact ⟨key, key⟩

theorem decision_of_logdepth
    (hd : ∃ c : ℕ, ∀ F : Inst, ∀ j ≤ (vars F).length,
      2 ^ maxLev (elimAll facRep ((vars F).drop j) (encF F) : List Fac) ≤ (F.length + 1) ^ c) :
    ∃ C k : ℕ, ∀ F : Inst,
      (facRep.sat (elimAll facRep (vars F) (encF F)) (fun _ => false) = true ↔ ExactOneSat F) ∧
      (ExactOneSat F → ∀ cl ∈ F, clauseOK (wit facRep (vars F) (encF F) (fun _ => false)) cl) ∧
      runCost facRep (vars F) (encF F) ≤ C * (F.length + 1) ^ k :=
  exactOne_poly_of facRep encF encF_sat (poly_of_logdepth hd)

end PNP001.T281

#print axioms PNP001.T281.step_sat
#print axioms PNP001.T281.inv_step
#print axioms PNP001.T281.stage_cost
#print axioms PNP001.T281.decision_of_logdepth
