import T281_FactorizedElimination

/-!
# PNP-001 · T283 — Shared-DAG elimination, compensation, exact node accounting

Provenance
* Baseline: B. Tonn, V26 (2 Dec 2026), https://zenodo.org/records/24747741 (unchanged).
* Builds on T279 (`ElimRep`, `Circ`, `exactOne_poly_of`), T281 (`mentions`), T282.
* Compensation identity `(A∨B)(A∨C) = A∨BC` and the family `fᵢ = (fᵢ₋₁∨aᵢ)(fᵢ₋₁∨bᵢ)`
  are from the T283 owner directive; verified here.
* DAG model (disclosed): a maximally hash-consed DAG has exactly one node per distinct
  subterm, so its node count is `dist c = |sub c|`. Reuse is structural (syntactic
  equality, `DecidableEq Circ`); no semantic-equivalence oracle is used.
* NEW in T283 (Claude, 2026-12-03), kernel-verified:
  - 283.1 compensation identity and `f_k = f_0 ∨ ⋁ aᵢbᵢ` (`family_eval`);
    the uncompensated family already has linear DAG size (`family_dist`);
  - 283.2 exact accounting `S' + D = S + C` (`accounting`), C = created, D = discarded;
  - 283.3 restriction acts on shared nodes: `sub (c|ₓ₌b) = (sub c).image (·|ₓ₌b)`,
    so restriction never increases node count (`dist_subst_le`); x-free nodes are fixed
    (`subst_of_not`), i.e. unaffected subgraphs are preserved;
  - 283.4 elimination growth: `dist (∃x c) ≤ dist c + Mₓ(c) + 1`, `Mₓ(c)` = number of
    distinct nodes mentioning `x` (`dist_elim_le`);
  - 283.5 cumulative: `dist(stage) ≤ dist(c₀) + Σᵢ (Mᵢ + 1)` (`dist_elimAll_le`);
  - 283.6 `dagRep` (instance of T279 `ElimRep`) and `decision_of_polyShared`: if
    `Σᵢ (Mᵢ+1) ≤ C·(|F|+1)^k` for all `F` (`PolyShared`), the exact decision with witness
    has polynomial cost in the node-count model.
* NOT established: `PolyShared`. That bound on the cumulative number of distinct
  x-mentioning nodes is the remaining obligation; it is not assumed anywhere.
-/

namespace PNP001.T283

open PNP001.T279 PNP001.T281

deriving instance DecidableEq for Circ

/-! ## 283.1 Compensation. -/
theorem compensation : ∀ A B C : Bool, ((A || B) && (A || C)) = (A || (B && C)) := by decide

def fam (f₀ : Circ) (a b : ℕ → Circ) : ℕ → Circ
  | 0 => f₀
  | k + 1 => .and (.or (fam f₀ a b k) (a k)) (.or (fam f₀ a b k) (b k))

theorem family_eval (f₀ : Circ) (a b : ℕ → Circ) (x : Asg) (k : ℕ) :
    (fam f₀ a b k).eval x = (f₀.eval x || (List.range k).any fun i => (a i).eval x && (b i).eval x) := by
  induction k with
  | zero => simp [fam]
  | succ k ih =>
    simp only [fam, Circ.eval, compensation, ih, List.range_succ, List.any_append,
      List.any_cons, List.any_nil, Bool.or_false, Bool.or_assoc]

/-! ## Distinct subterms = nodes of the hash-consed DAG. -/
def sub : Circ → Finset Circ
  | .lit b => {.lit b}
  | .var i => {.var i}
  | .neg c => insert (.neg c) (sub c)
  | .and c d => insert (.and c d) (sub c ∪ sub d)
  | .or c d => insert (.or c d) (sub c ∪ sub d)

def dist (c : Circ) : ℕ := (sub c).card

theorem family_dist (f₀ : Circ) (a b : ℕ → Circ) (k : ℕ) :
    dist (fam f₀ a b k) ≤ dist f₀ + ∑ i ∈ Finset.range k, (dist (a i) + dist (b i) + 3) := by
  induction k with
  | zero => simp [fam]
  | succ k ih =>
    rw [Finset.sum_range_succ]
    simp only [dist, fam, sub] at ih ⊢
    have h := Finset.card_insert_le (Circ.and ((fam f₀ a b k).or (a k)) ((fam f₀ a b k).or (b k)))
      (insert ((fam f₀ a b k).or (a k)) (sub (fam f₀ a b k) ∪ sub (a k)) ∪
        insert ((fam f₀ a b k).or (b k)) (sub (fam f₀ a b k) ∪ sub (b k)))
    have h2 : (insert ((fam f₀ a b k).or (a k)) (sub (fam f₀ a b k) ∪ sub (a k)) ∪
        insert ((fam f₀ a b k).or (b k)) (sub (fam f₀ a b k) ∪ sub (b k))) ⊆
        insert ((fam f₀ a b k).or (a k)) (insert ((fam f₀ a b k).or (b k))
          (sub (fam f₀ a b k) ∪ (sub (a k) ∪ sub (b k)))) := by
      intro y; simp only [Finset.mem_union, Finset.mem_insert]; tauto
    have h3 := Finset.card_le_card h2
    have h4 := Finset.card_insert_le ((fam f₀ a b k).or (a k)) (insert ((fam f₀ a b k).or (b k))
          (sub (fam f₀ a b k) ∪ (sub (a k) ∪ sub (b k))))
    have h5 := Finset.card_insert_le ((fam f₀ a b k).or (b k)) (sub (fam f₀ a b k) ∪ (sub (a k) ∪ sub (b k)))
    have h6 := Finset.card_union_le (sub (fam f₀ a b k)) (sub (a k) ∪ sub (b k))
    have h7 := Finset.card_union_le (sub (a k)) (sub (b k))
    omega

/-! ## 283.2 Exact node accounting. -/
theorem accounting (old new : Finset Circ) :
    new.card + (old \ new).card = old.card + (new \ old).card := by
  have h1 := Finset.card_sdiff_add_card_inter new old
  have h2 := Finset.card_sdiff_add_card_inter old new
  rw [Finset.inter_comm] at h2
  omega

/-! ## 283.3 Restriction on shared nodes. -/
theorem sub_subst (i : ℕ) (b : Bool) (c : Circ) :
    sub (c.subst i b) = (sub c).image (Circ.subst i b) := by
  induction c with
  | lit a => rfl
  | var j => by_cases h : j = i <;> simp [Circ.subst, sub, h]
  | neg c ih => simp [Circ.subst, sub, ih, Finset.image_insert]
  | and c d ihc ihd => simp [Circ.subst, sub, ihc, ihd, Finset.image_insert, Finset.image_union]
  | or c d ihc ihd => simp [Circ.subst, sub, ihc, ihd, Finset.image_insert, Finset.image_union]

theorem dist_subst_le (i : ℕ) (b : Bool) (c : Circ) : dist (c.subst i b) ≤ dist c := by
  rw [dist, sub_subst]; exact Finset.card_image_le

theorem subst_of_not (i : ℕ) (b : Bool) (c : Circ) (h : mentions i c = false) :
    c.subst i b = c := by
  induction c with
  | lit a => rfl
  | var j =>
    have : j ≠ i := by simpa [mentions] using h
    simp [Circ.subst, this]
  | neg c ih => simp_all [mentions, Circ.subst]
  | and c d ihc ihd => simp_all [mentions, Circ.subst]
  | or c d ihc ihd => simp_all [mentions, Circ.subst]

/-! ## 283.4 Elimination growth. -/
def elimC (i : ℕ) (c : Circ) : Circ := .or (c.subst i false) (c.subst i true)

def M (i : ℕ) (c : Circ) : ℕ := ((sub c).filter (fun s => mentions i s)).card

theorem dist_elim_le (i : ℕ) (c : Circ) : dist (elimC i c) ≤ dist c + M i c + 1 := by
  set X := (sub c).filter (fun s => !mentions i s)
  set Y := (sub c).filter (fun s => mentions i s)
  have hsplit : sub c = Y ∪ X := by
    ext s; simp only [X, Y, Finset.mem_union, Finset.mem_filter]; cases mentions i s <;> simp
  have himg : ∀ b, (sub c).image (Circ.subst i b) ⊆ X ∪ Y.image (Circ.subst i b) := by
    intro b s hs
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hs
    cases hm : mentions i t
    · have : t ∈ X := Finset.mem_filter.2 ⟨ht, by simp [hm]⟩
      exact Finset.mem_union_left _ (by rw [subst_of_not i b t hm]; exact this)
    · exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨ht, hm⟩))
  have hsub : sub (elimC i c) ⊆ insert (elimC i c)
      (X ∪ (Y.image (Circ.subst i false) ∪ Y.image (Circ.subst i true))) := by
    simp only [elimC, sub, sub_subst]
    intro s hs
    rcases Finset.mem_insert.1 hs with h | h
    · exact Finset.mem_insert.2 (Or.inl h)
    · refine Finset.mem_insert.2 (Or.inr ?_)
      rcases Finset.mem_union.1 h with h | h
      · rcases Finset.mem_union.1 (himg false h) with h' | h'
        · exact Finset.mem_union_left _ h'
        · exact Finset.mem_union_right _ (Finset.mem_union_left _ h')
      · rcases Finset.mem_union.1 (himg true h) with h' | h'
        · exact Finset.mem_union_left _ h'
        · exact Finset.mem_union_right _ (Finset.mem_union_right _ h')
  have hc : (sub c).card = Y.card + X.card := by
    rw [hsplit, Finset.card_union_of_disjoint]
    rw [Finset.disjoint_left]
    intro s hy hx
    simp only [X, Y, Finset.mem_filter] at hy hx
    rw [hy.2] at hx; simp at hx
  have := Finset.card_le_card hsub
  have := Finset.card_insert_le (elimC i c)
    (X ∪ (Y.image (Circ.subst i false) ∪ Y.image (Circ.subst i true)))
  have := Finset.card_union_le X (Y.image (Circ.subst i false) ∪ Y.image (Circ.subst i true))
  have := Finset.card_union_le (Y.image (Circ.subst i false)) (Y.image (Circ.subst i true))
  have := Finset.card_image_le (s := Y) (f := Circ.subst i false)
  have := Finset.card_image_le (s := Y) (f := Circ.subst i true)
  have hY : ((sub c).filter (fun s => mentions i s)).card = Y.card := rfl
  simp only [dist, M]
  omega

/-! ## 283.6 The shared-DAG representation. -/
abbrev dagRep : ElimRep where
  R := Circ
  sat := Circ.eval
  elim := elimC
  elim_sat r i x := by simp [elimC, Circ.eval, Circ.eval_subst]
  costElim := dist
  costEval := dist

/-- Cumulative `Σ (Mᵢ + 1)` along an elimination sequence. -/
def Mcount : List ℕ → Circ → ℕ
  | [], _ => 0
  | i :: vs, c => M i (elimAll dagRep vs c) + 1 + Mcount vs c

/-! ## 283.5 Cumulative growth. -/
theorem dist_elimAll_le (vs : List ℕ) (c : Circ) :
    dist (elimAll dagRep vs c) ≤ dist c + Mcount vs c := by
  induction vs with
  | nil => simp [elimAll, Mcount]
  | cons i vs ih =>
    have := dist_elim_le i (elimAll dagRep vs c)
    change dist (elimC i (elimAll dagRep vs c)) ≤ _
    simp only [Mcount]; omega

theorem Mcount_drop (vs : List ℕ) (c : Circ) (j : ℕ) : Mcount (vs.drop j) c ≤ Mcount vs c := by
  induction vs generalizing j with
  | nil => simp [Mcount]
  | cons i vs ih =>
    cases j with
    | zero => simp
    | succ j => simp only [List.drop_succ_cons, Mcount]; have := ih j; omega

theorem dist_le_size (c : Circ) : dist c ≤ c.size := by
  induction c with
  | lit a => simp [dist, sub, Circ.size]
  | var j => simp [dist, sub, Circ.size]
  | neg c ih =>
    have := Finset.card_insert_le (Circ.neg c) (sub c)
    simp only [dist, Circ.size, sub] at *; omega
  | and c d ihc ihd =>
    have := Finset.card_insert_le (Circ.and c d) (sub c ∪ sub d)
    have := Finset.card_union_le (sub c) (sub d)
    simp only [dist, Circ.size, sub] at *; omega
  | or c d ihc ihd =>
    have := Finset.card_insert_le (Circ.or c d) (sub c ∪ sub d)
    have := Finset.card_union_le (sub c) (sub d)
    simp only [dist, Circ.size, sub] at *; omega

theorem size_encTree (F : Inst) : (encTree F).size = 24 * F.length + 1 := by
  induction F with
  | nil => rfl
  | cons cl F ih =>
    change (Circ.and (clauseC cl) (encTree F)).size = _
    simp only [Circ.size, ih, List.length_cons]
    simp [clauseC, Circ.size]; ring

/-- The remaining obligation, stated explicitly (NOT an axiom). -/
def PolyShared : Prop :=
  ∃ C k : ℕ, ∀ F : Inst, Mcount (vars F) (encTree F) ≤ C * (F.length + 1) ^ k

theorem polyElim_of_polyShared (h : PolyShared) : PolyElim dagRep encTree := by
  obtain ⟨C, k, hC⟩ := h
  refine ⟨C + 25, k + 1, fun F j _ => ?_⟩
  have key : dist (elimAll dagRep ((vars F).drop j) (encTree F)) ≤ (C + 25) * (F.length + 1) ^ (k + 1) := by
    have h1 := dist_elimAll_le ((vars F).drop j) (encTree F)
    have h2 := Mcount_drop (vars F) (encTree F) j
    have h3 := dist_le_size (encTree F)
    rw [size_encTree] at h3
    have h4 := hC F
    have hp : 1 ≤ (F.length + 1) ^ k := Nat.one_le_pow _ _ (by omega)
    have h5 : C * (F.length + 1) ^ k ≤ C * (F.length + 1) ^ (k + 1) :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) (by omega))
    have h6 : 24 * F.length + 1 ≤ 25 * (F.length + 1) ^ (k + 1) := by
      rw [pow_succ]; nlinarith
    nlinarith
  exact ⟨key, key⟩

/-- 283.6 Conditional universal theorem (decision + witness + polynomial cost). -/
theorem decision_of_polyShared (h : PolyShared) :
    ∃ C k : ℕ, ∀ F : Inst,
      (dagRep.sat (elimAll dagRep (vars F) (encTree F)) (fun _ => false) = true ↔ ExactOneSat F) ∧
      (ExactOneSat F → ∀ cl ∈ F, clauseOK (wit dagRep (vars F) (encTree F) (fun _ => false)) cl) ∧
      runCost dagRep (vars F) (encTree F) ≤ C * (F.length + 1) ^ k :=
  exactOne_poly_of dagRep encTree encTree_sat (polyElim_of_polyShared h)

end PNP001.T283

#print axioms PNP001.T283.family_eval
#print axioms PNP001.T283.family_dist
#print axioms PNP001.T283.accounting
#print axioms PNP001.T283.dist_elim_le
#print axioms PNP001.T283.dist_elimAll_le
#print axioms PNP001.T283.decision_of_polyShared
