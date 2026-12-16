import T294_ProductLiftCertificates

/-!
# PNP-001 · T296 — Positivity in the lift checker: lattice forcing + Farkas nonnegativity
(Claude, 2026-12-04, owner directive "Continuous Development: Boolean Hypergraph Contraction")

Extends the T294 checker (imported unchanged) by a positivity step `nonneg p`:
* if `p·A` has a nonnegative coefficient at every monomial key and `p·b < 0`, there is no 0/1 solution,
  because every `y_S = ∏ x_i ≥ 0`.

This is the Farkas form of the T295 certificate. For PHP the multipliers are −1 on pigeon rows and +1 on
hole rows (`PHP5_unsat`, emitted by `checks/t294/plift.rs` with `PLIFT_POS=1`).

Kernel-checked:
* `ev_nonneg`
* `run2_sound`
* `unsat_of_run2`
* `PHP5_unsat`.
No claim about P vs NP.
-/

namespace PNP001.T296
open PNP001.T294

inductive Step2
  | force (S : List ℕ) (c : ℤ) (p : List (RowRef × ℤ)) (D g : ℤ) (w : LF)
  | dead (S : List ℕ) (p : List (RowRef × ℤ)) (D g : ℤ) (w : LF)
  | infeasible (p : List (RowRef × ℤ)) (D : ℤ) (w : LF)
  | nonneg (p : List (RowRef × ℤ))

def isNonneg (R : LF) : Bool := R.all (fun q => decide (0 ≤ keySum R q.1))

def run2 (cl : List (List ℕ)) : List (List ℕ × ℤ) → List Step2 → Bool
  | _, [] => false
  | env, .force S c p D g w :: rest =>
    match combine cl env p with
    | none => false
    | some (F, B) => D != 0 && isZero (F ++ [(S, -D)] ++ scale (D * g) w) && B % D == 0 &&
        (c == 0 || c == 1) && !decide (g ∣ (1 - c) - B / D) && run2 cl ((S, c) :: env) rest
  | env, .dead S p D g w :: _ =>
    match combine cl env p with
    | none => false
    | some (F, B) => D != 0 && isZero (F ++ [(S, -D)] ++ scale (D * g) w) && B % D == 0 &&
        !decide (g ∣ 0 - B / D) && !decide (g ∣ 1 - B / D)
  | env, .infeasible p D w :: _ =>
    match combine cl env p with
    | none => false
    | some (F, B) => isZero (F ++ scale (-D) w) && !decide (D ∣ B)
  | env, .nonneg p :: _ =>
    match combine cl env p with
    | none => false
    | some (F, B) => isNonneg F && decide (B < 0)

section Sound
variable (x : ℕ → ℤ)

lemma y_nonneg (hb : Bool01 x) (S : List ℕ) : 0 ≤ y x S := by
  rcases y01 x hb S with h | h <;> simp [h]

theorem ev_nonneg (hb : Bool01 x) : ∀ (R : LF), isNonneg R = true → 0 ≤ ev x R := by
  intro R
  induction h : R.length using Nat.strong_induction_on generalizing R with
  | _ N ih =>
    intro hz
    match R, h with
    | [], _ => simp [ev]
    | (k, a) :: t, hlen =>
      set R := (k, a) :: t with hR
      have hperm := (List.filter_append_perm (fun q : List ℕ × ℤ => decide (q.1 = k)) R)
      have hsplit : ev x R = ev x (R.filter (fun q => decide (q.1 = k))) +
          ev x (R.filter (fun q => !decide (q.1 = k))) := by
        rw [← ev_append]; simp only [ev]; exact (List.Perm.sum_eq (hperm.map _)).symm
      have hA : ev x (R.filter (fun q => decide (q.1 = k))) = keySum R k * y x k := by
        have hc : ∀ q ∈ R.filter (fun q => decide (q.1 = k)), q.2 * y x q.1 = q.2 * y x k := by
          intro q hq; simp only [List.mem_filter, decide_eq_true_eq] at hq; rw [hq.2]
        simp only [ev, keySum]; rw [List.map_congr_left hc, List.sum_map_mul_right]
      have hk : 0 ≤ keySum R k := by
        simp only [isNonneg, List.all_eq_true, decide_eq_true_eq] at hz; exact hz (k, a) (by simp [hR])
      have hB : 0 ≤ ev x (R.filter (fun q => !decide (q.1 = k))) := by
        apply ih ((R.filter (fun q => !decide (q.1 = k))).length) _ _ rfl
        · simp only [isNonneg, List.all_eq_true, decide_eq_true_eq] at hz ⊢
          intro q hq
          have hq' := List.mem_filter.mp hq
          have hne : q.1 ≠ k := by simpa using hq'.2
          have : keySum (R.filter (fun q => !decide (q.1 = k))) q.1 = keySum R q.1 := by
            simp only [keySum, List.filter_filter]
            congr 2; apply List.filter_congr; intro r _
            by_cases hr : r.1 = q.1 <;> simp [hr, hne]
          rw [this]; exact hz q hq'.1
        · rw [← hlen]
          exact (List.length_filter_lt_length_iff_exists (p := fun q : List ℕ × ℤ => !decide (q.1 = k))
            (l := R)).mpr ⟨(k, a), by rw [hR]; exact List.mem_cons_self .., by simp⟩
      rw [hsplit, hA]; exact add_nonneg (mul_nonneg hk (y_nonneg x hb k)) hB

variable (cl : List (List ℕ))

theorem run2_sound (hb : Bool01 x) (hs : Sol x cl) (hnd : ∀ c ∈ cl, c.Nodup) :
    ∀ (steps : List Step2) (env : List (List ℕ × ℤ)), (∀ q ∈ env, y x q.1 = q.2) → run2 cl env steps = true → False := by
  intro steps
  induction steps with
  | nil => intro env _ h; simp [run2] at h
  | cons st rest ih =>
    intro env henv h
    cases st with
    | force S c p D g w =>
      simp only [run2] at h
      split at h
      · simp at h
      · rename_i F B hc
        simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, beq_iff_eq, Bool.or_eq_true, Bool.not_eq_true',
          decide_eq_false_iff_not] at h
        obtain ⟨⟨⟨⟨⟨hD, hz⟩, hB⟩, hc01⟩, hg⟩, hrest⟩ := h
        have hF := combine_sound x cl hb hs hnd env henv p F B hc
        have hdv := force_value x F S D g B w hF hD (ev_isZero x _ hz) hB
        have hy : y x S = c := by
          rcases y01 x hb S with h0 | h0 <;> rcases hc01 with h1 | h1 <;> subst h1 <;> rw [h0] at hdv ⊢ <;>
            exact absurd (by simpa using hdv) hg
        exact ih ((S, c) :: env) (by
          intro q hq; rcases List.mem_cons.mp hq with rfl | hq
          · exact hy
          · exact henv q hq) hrest
    | dead S p D g w =>
      simp only [run2] at h
      split at h
      · simp at h
      · rename_i F B hc
        simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, beq_iff_eq, Bool.not_eq_true',
          decide_eq_false_iff_not] at h
        obtain ⟨⟨⟨⟨hD, hz⟩, hB⟩, h0⟩, h1⟩ := h
        have hF := combine_sound x cl hb hs hnd env henv p F B hc
        have hdv := force_value x F S D g B w hF hD (ev_isZero x _ hz) hB
        rcases y01 x hb S with hy | hy <;> rw [hy] at hdv
        · exact h0 hdv
        · exact h1 hdv
    | infeasible p D w =>
      simp only [run2] at h
      split at h
      · simp at h
      · rename_i F B hc
        simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not] at h
        obtain ⟨hz, hnd'⟩ := h
        have hF := combine_sound x cl hb hs hnd env henv p F B hc
        have := ev_isZero x _ hz
        rw [ev_append, hF, ev_scale] at this
        exact hnd' ⟨ev x w, by linear_combination this⟩
    | nonneg p =>
      simp only [run2] at h
      split at h
      · simp at h
      · rename_i F B hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        have hF := combine_sound x cl hb hs hnd env henv p F B hc
        have := ev_nonneg x hb F h.1
        omega

end Sound

theorem unsat_of_run2 (cl : List (List ℕ)) (cert : List Step2) (hnd : cl.all (fun c => c.Nodup) = true)
    (h : run2 cl [] cert = true) : ¬ ∃ x : ℕ → ℤ, Bool01 x ∧ Sol x cl := by
  rintro ⟨x, hb, hs⟩
  have hnd' : ∀ c ∈ cl, c.Nodup := by simpa using hnd
  exact run2_sound x cl hb hs hnd' cert [] (by simp) h

def PHP5_clauses : List (List ℕ) := [[0,1,2,3,4], [5,6,7,8,9], [10,11,12,13,14], [15,16,17,18,19], [20,21,22,23,24], [25,26,27,28,29], [0,5,10,15,20,25,30], [1,6,11,16,21,26,31], [2,7,12,17,22,27,32], [3,8,13,18,23,28,33], [4,9,14,19,24,29,34]]
def PHP5_cert : List Step2 := [
  .nonneg [(.lift [] 0, -1), (.lift [] 1, -1), (.lift [] 2, -1), (.lift [] 3, -1), (.lift [] 4, -1), (.lift [] 5, -1), (.lift [] 6, 1), (.lift [] 7, 1), (.lift [] 8, 1), (.lift [] 9, 1), (.lift [] 10, 1)]]

theorem PHP5_unsat : ¬ ∃ x : ℕ → ℤ, Bool01 x ∧ Sol x PHP5_clauses :=
  unsat_of_run2 _ PHP5_cert (by decide +kernel) (by decide +kernel)

end PNP001.T296

#print axioms PNP001.T296.ev_nonneg
#print axioms PNP001.T296.run2_sound
#print axioms PNP001.T296.unsat_of_run2
#print axioms PNP001.T296.PHP5_unsat
