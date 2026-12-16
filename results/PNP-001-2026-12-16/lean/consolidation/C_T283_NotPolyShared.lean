import T283_SharedDAG

/-!
# PNP-001 · Refutation of `PolyShared` (T283) for the syntactic shared-DAG elimination

`PolyShared` (T283) bounds `Σᵢ (Mᵢ+1)` along `vars F` for `encTree F`. Here: it is FALSE.
Family `Fm m` = m variable-disjoint Exact-One clauses (3j,3j+1,3j+2).
* `mem_sub_elimAll`: every full substitution of the eliminated variables is a node of the final DAG;
* `substP_inj`: distinct assignments give syntactically distinct terms (no constant folding);
* `dist_final_ge`: dist(final) ≥ 2^(3m);  `mcount_ge`: Mcount + 24m + 1 ≥ 2^(3m);
* `not_polyShared`: ¬ PolyShared.
Scope: only the syntactic model of T279/T283 (`Circ.subst` without simplification).
-/

namespace PNP001.T283N
open PNP001.T279 PNP001.T281 PNP001.T283

/-- partial substitution: var j ↦ lit b if q j = some b -/
def substP (q : ℕ → Option Bool) : Circ → Circ
  | .lit a => .lit a
  | .var j => match q j with | some b => .lit b | none => .var j
  | .neg c => .neg (substP q c)
  | .and c d => .and (substP q c) (substP q d)
  | .or c d => .or (substP q c) (substP q d)

def upd' (q : ℕ → Option Bool) (i : ℕ) (o : Option Bool) : ℕ → Option Bool :=
  fun j => if j = i then o else q j

theorem subst_substP (q : ℕ → Option Bool) (i : ℕ) (b : Bool) (hq : q i = none) (c : Circ) :
    (substP q c).subst i b = substP (upd' q i (some b)) c := by
  induction c with
  | lit a => rfl
  | var j =>
    by_cases h : j = i
    · subst h; simp [substP, hq, upd', Circ.subst]
    · cases hqj : q j <;> simp [substP, hqj, upd', h, Circ.subst]
  | neg c ih => simp [substP, Circ.subst, ih]
  | and c d ihc ihd => simp [substP, Circ.subst, ihc, ihd]
  | or c d ihc ihd => simp [substP, Circ.subst, ihc, ihd]

theorem not_mentions_substP (q : ℕ → Option Bool) (i : ℕ) (b : Bool) (hq : q i = some b) (c : Circ) :
    mentions i (substP q c) = false := by
  induction c with
  | lit a => rfl
  | var j =>
    by_cases h : j = i
    · subst h; simp [substP, hq, mentions]
    · cases hqj : q j <;> simp [substP, hqj, mentions, h]
  | neg c ih => simp [substP, mentions, ih]
  | and c d ihc ihd => simp [substP, mentions, ihc, ihd]
  | or c d ihc ihd => simp [substP, mentions, ihc, ihd]

theorem sub_mono_elimC (i : ℕ) (T : Circ) (b : Bool) : sub (T.subst i b) ⊆ sub (elimC i T) := by
  intro t ht; cases b <;> simp [elimC, sub, ht]

theorem mem_sub_self (c : Circ) : c ∈ sub c := by cases c <;> simp [sub]

/-- every substitution defined exactly on the eliminated variables is a DAG node -/
theorem mem_sub_elimAll (c : Circ) : ∀ (vs : List ℕ) (q : ℕ → Option Bool),
    (∀ j, (q j).isSome ↔ j ∈ vs) → substP q c ∈ sub (elimAll dagRep vs c) := by
  intro vs
  induction vs with
  | nil =>
    intro q hq
    have : substP q c = c := by
      have hn : ∀ j, q j = none := fun j => by
        have := hq j; simp at this; exact Option.not_isSome_iff_eq_none.mp (by simpa using this)
      clear hq; induction c with
      | lit a => rfl
      | var j => simp [substP, hn]
      | neg c ih => simp [substP, ih]
      | and c d ihc ihd => simp [substP, ihc, ihd]
      | or c d ihc ihd => simp [substP, ihc, ihd]
    rw [this]; exact mem_sub_self c
  | cons i vs ih =>
    intro q hq
    change substP q c ∈ sub (elimC i (elimAll dagRep vs c))
    obtain ⟨b, hb⟩ : ∃ b, q i = some b := Option.isSome_iff_exists.mp ((hq i).2 (by simp))
    by_cases hi : i ∈ vs
    · have hq' : ∀ j, (q j).isSome ↔ j ∈ vs := fun j => by
        rw [hq j, List.mem_cons]; exact ⟨fun h => h.elim (fun e => e ▸ hi) id, Or.inr⟩
      have h1 := ih q hq'
      have h2 : (substP q c).subst i b = substP q c := subst_of_not _ _ _ (not_mentions_substP q i b hb c)
      apply sub_mono_elimC i _ b
      rw [sub_subst]; exact Finset.mem_image.mpr ⟨_, h1, h2⟩
    · let q' := upd' q i none
      have hq' : ∀ j, (q' j).isSome ↔ j ∈ vs := fun j => by
        by_cases hj : j = i
        · subst hj; simp [q', upd', hi]
        · simp only [q', upd', hj, if_false]; rw [hq j]; simp [hj]
      have h1 := ih q' hq'
      have h2 : (substP q' c).subst i b = substP q c := by
        rw [subst_substP q' i b (by simp [q', upd'])]
        congr 1; funext j; by_cases hj : j = i <;> simp [q', upd', hj, hb]
      apply sub_mono_elimC i _ b
      rw [sub_subst]; exact Finset.mem_image.mpr ⟨_, h1, h2⟩

/-- no constant folding ⇒ distinct values at a mentioned variable give distinct terms -/
theorem substP_ne (q q' : ℕ → Option Bool) (i : ℕ) (hne : q i ≠ q' i)
    (hs : (q i).isSome) (hs' : (q' i).isSome) :
    ∀ c : Circ, mentions i c = true → substP q c ≠ substP q' c := by
  intro c
  induction c with
  | lit a => simp [mentions]
  | var j =>
    intro hm; simp [mentions] at hm; subst hm
    obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp hs
    obtain ⟨b', hb'⟩ := Option.isSome_iff_exists.mp hs'
    rw [hb, hb'] at hne; simp [substP, hb, hb']; intro h; exact hne (by rw [h])
  | neg c ih => intro hm; simp [mentions] at hm; simp [substP]; exact ih hm
  | and c d ihc ihd =>
    intro hm; simp [mentions] at hm; simp only [substP, ne_eq, Circ.and.injEq, not_and]
    rcases hm with h | h
    · exact fun e => absurd e (ihc h)
    · exact fun _ => ihd h
  | or c d ihc ihd =>
    intro hm; simp [mentions] at hm; simp only [substP, ne_eq, Circ.or.injEq, not_and]
    rcases hm with h | h
    · exact fun e => absurd e (ihc h)
    · exact fun _ => ihd h

/-! ## The family -/
def Fm (m : ℕ) : Inst := (List.range m).map fun j => (3*j, 3*j+1, 3*j+2)

theorem mem_vars_Fm (m j : ℕ) : j ∈ vars (Fm m) ↔ j < 3*m := by
  simp only [vars, Fm, List.flatMap_map, List.mem_flatMap, List.mem_range, List.mem_cons,
    List.not_mem_nil, or_false]
  constructor
  · rintro ⟨a, ha, h | h | h⟩ <;> omega
  · intro h; exact ⟨j/3, by omega, by omega⟩

theorem mentions_encTree (F : Inst) (j : ℕ) : mentions j (encTree F) = true ↔ j ∈ vars F := by
  induction F with
  | nil => simp [encTree, mentions, vars]
  | cons cl F ih =>
    change mentions j (Circ.and (clauseC cl) (encTree F)) = true ↔ _
    simp only [mentions, Bool.or_eq_true, ih, clauseC, vars, List.flatMap_cons, List.mem_append,
      List.mem_cons, List.not_mem_nil, or_false, beq_iff_eq] at *
    constructor
    · rintro ((((h|h)|h)|h)|h) <;> simp_all <;> tauto
    · rintro ((h|h|h)|h) <;> subst_vars <;> simp_all

def qOf (m : ℕ) (ρ : Fin (3*m) → Bool) : ℕ → Option Bool :=
  fun j => if h : j < 3*m then some (ρ ⟨j, h⟩) else none

theorem dist_final_ge (m : ℕ) : 2^(3*m) ≤ dist (elimAll dagRep (vars (Fm m)) (encTree (Fm m))) := by
  let f : (Fin (3*m) → Bool) → Circ := fun ρ => substP (qOf m ρ) (encTree (Fm m))
  have hinj : Function.Injective f := by
    intro ρ ρ' h
    by_contra hne
    obtain ⟨⟨j, hj⟩, hjne⟩ := Function.ne_iff.mp hne
    have hm : mentions j (encTree (Fm m)) = true := (mentions_encTree _ j).2 ((mem_vars_Fm m j).2 hj)
    exact substP_ne (qOf m ρ) (qOf m ρ') j (by simp [qOf, hj, hjne]) (by simp [qOf, hj])
      (by simp [qOf, hj]) _ hm h
  have hsub : (Finset.univ.image f) ⊆ sub (elimAll dagRep (vars (Fm m)) (encTree (Fm m))) := by
    intro t ht; obtain ⟨ρ, -, rfl⟩ := Finset.mem_image.mp ht
    apply mem_sub_elimAll
    intro j; rw [mem_vars_Fm]; by_cases hj : j < 3*m <;> simp [qOf, hj]
  have := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ hinj] at this
  simpa [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin, T283.dist] using this

theorem length_Fm (m : ℕ) : (Fm m).length = m := by simp [Fm]

theorem mcount_ge (m : ℕ) : 2^(3*m) ≤ Mcount (vars (Fm m)) (encTree (Fm m)) + 24*m + 1 := by
  have h1 := dist_final_ge m
  have h2 := dist_elimAll_le (vars (Fm m)) (encTree (Fm m))
  have h3 := dist_le_size (encTree (Fm m))
  rw [size_encTree, length_Fm] at h3
  omega

theorem sq_le_two_pow (a : ℕ) (ha : 4 ≤ a) : a^2 ≤ 2^a := by
  induction a, ha using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have h1 : (n+1)^2 ≤ 2 * n^2 := by nlinarith
    calc (n+1)^2 ≤ 2 * n^2 := h1
      _ ≤ 2 * 2^n := by omega
      _ = 2^(n+1) := by ring

theorem not_polyShared : ¬ PolyShared := by
  rintro ⟨C, k, hC⟩
  obtain ⟨s, hs⟩ : ∃ s, s = C + k + 6 := ⟨_, rfl⟩
  obtain ⟨m, hm⟩ : ∃ m, m = 2^s := ⟨_, rfl⟩
  have hbound := hC (Fm m)
  rw [length_Fm] at hbound
  have hlow := mcount_ge m
  have A : 1 ≤ m := hm ▸ Nat.one_le_two_pow
  have B : m + 1 ≤ 2^(s+1) := by rw [pow_succ, ← hm]; omega
  have Cc : 24*m + 1 < 2^(s+5) := by rw [pow_add, ← hm]; norm_num; omega
  have D : s^2 ≤ m := hm ▸ sq_le_two_pow s (by omega)
  have e1 : (m+1)^k ≤ 2^((s+1)*k) := by rw [pow_mul]; exact Nat.pow_le_pow_left B k
  have e2 : C < 2^C := Nat.lt_two_pow_self
  have e4 : C*(m+1)^k ≤ 2^(C + (s+1)*k) := by rw [pow_add]; exact Nat.mul_le_mul (le_of_lt e2) e1
  have hk : k ≤ s := by omega
  have hC' : C ≤ s := by omega
  have e5 : C + (s+1)*k + s + 6 ≤ 3*m - 1 := by
    have h1 : (s+1)*k ≤ (s+1)*s := Nat.mul_le_mul_left _ hk
    have h2 : (s+1)*s = s^2 + s := by ring
    have h3 : s^2 + 3*s + 7 ≤ 3*s^2 := by nlinarith
    omega
  have a1 : 2^(C + (s+1)*k) ≤ 2^(3*m-1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have a2 : 2^(s+5) ≤ 2^(3*m-1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have a3 : 2^(3*m-1) + 2^(3*m-1) = 2^(3*m) := by
    rw [← two_mul, ← pow_succ']; congr 1; omega
  omega

end PNP001.T283N

#print axioms PNP001.T283N.mcount_ge
#print axioms PNP001.T283N.not_polyShared
