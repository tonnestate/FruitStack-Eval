/-
PNP-001 — Density transfer: kernel-checked components (2026-12-06). No `sorry`.

Class-level statements (P, NP, E, NE, EXP, NEXP, QP) are NOT formalised (no machine model with
time classes in Mathlib). What is certified here are the combinatorial and arithmetic cores used
in the paper proofs (theory/consolidation/PADDING-DOWNWARD-AUDIT-2026-12-06.md §3) of
  (C1) E = NE   ⇔ NP ∩ SPARSE ⊆ P     (Hartmanis–Immerman–Sewelson 1985, Thm 1; their "EXPTIME" = E)
  (C2) EXP = NEXP ⇔ NP ∩ SPARSE ⊆ QP   (QP = ⋃_c DTIME(2^{(log n)^c}); proof in the audit document)

  §1  Census-position principle (the HIS census step): for a finite linearly ordered set S and any x,
      #{y∈S | y<x} + #{y∈S | x<y} + [x∈S] = |S|; hence with |S| known, x ∈ S is decided by two
      counts. Also: a subset of S with the census cardinality is S itself.
  §2  Scaling arithmetic, E vs EXP:
      (⇐ of C1) 2^{cn} ≤ N^c for N = n+1+2^n, and N ≤ 2^{2n+1}.
      (⇐ of C2) log₂ N ≤ n^k+n+1 for N = n+1+2^{n^k}.
      (⇒ of C1) 2^{c·(a·log₂ n + b)} ≤ 2^{cb}·n^{ca}   (n ≥ 1): E-time on O(log n)-size queries is poly(n).
      (⇒ of C2) n^d · 2^{C(L+1)^c} ≤ 2^{(C+d)(L+1)^{c+1}}, L = log₂ n: poly·QP ⊆ QP.
  §3  Witness-preserving representations (restricted scope, see docstring): if the solution set is a
      function of the representation alone, #distinct solution sets ≤ #representations.
  §5  Amortisation: exact telescoping Σw ≤ Q(u_0−u_t)+Ψ_0−Ψ_t; census-cost instance.
  §4  Semantic density lower bound: k variable-disjoint Exact-One clauses realise 2^k distinct
      solution sets (one per clause subset).
-/
import Mathlib

namespace PNPDensity

open Finset

/-! ## §1 Census-position principle -/

theorem census_position {α : Type*} [LinearOrder α] (S : Finset α) (x : α) :
    (S.filter (· < x)).card + (S.filter (x < ·)).card + (if x ∈ S then 1 else 0) = S.card := by
  have h1 := Finset.card_filter_add_card_filter_not (s := S) (fun y => y < x)
  have h2 := Finset.card_filter_add_card_filter_not (s := S.filter (fun y => ¬ y < x))
    (fun y => x < y)
  rw [Finset.filter_filter, Finset.filter_filter] at h2
  have e1 : S.filter (fun y => ¬ y < x ∧ x < y) = S.filter (x < ·) := by
    ext y; simp only [Finset.mem_filter]; constructor
    · rintro ⟨h, -, h'⟩; exact ⟨h, h'⟩
    · rintro ⟨h, h'⟩; exact ⟨h, not_lt.2 h'.le, h'⟩
  have e2 : S.filter (fun y => ¬ y < x ∧ ¬ x < y) = S.filter (· = x) := by
    ext y; simp only [Finset.mem_filter]; constructor
    · rintro ⟨h, h1, h2⟩; exact ⟨h, le_antisymm (not_lt.1 h2) (not_lt.1 h1)⟩
    · rintro ⟨h, rfl⟩; exact ⟨h, lt_irrefl _, lt_irrefl _⟩
  have e3 : (S.filter (· = x)).card = if x ∈ S then 1 else 0 := by
    split_ifs with hx
    · rw [Finset.filter_eq' S x, if_pos hx]; rfl
    · rw [Finset.filter_eq' S x, if_neg hx]; rfl
  rw [e1, e2, e3] at h2
  omega

/-- Membership from the census and the two position counts. -/
theorem mem_iff_census {α : Type*} [LinearOrder α] (S : Finset α) (x : α) :
    x ∈ S ↔ (S.filter (· < x)).card + (S.filter (x < ·)).card + 1 = S.card := by
  have := census_position S x
  split_ifs at this with hx <;> simp [hx] <;> omega

/-- A subset with the census cardinality is the whole slice (uniqueness of the guessed list). -/
theorem eq_of_census {α : Type*} [DecidableEq α] {S T : Finset α} (h : T ⊆ S)
    (hc : S.card ≤ T.card) : T = S :=
  Finset.eq_of_subset_of_card_le h hc

/-! ## §2 Scaling arithmetic -/

/-- (⇐ of C1): NE-time 2^{cn} is polynomial in the padded length N = n+1+2^n. -/
theorem e_time_le_padded (c n : ℕ) : 2 ^ (c * n) ≤ (n + 1 + 2 ^ n) ^ c := by
  calc 2 ^ (c * n) = (2 ^ n) ^ c := by rw [← pow_mul, mul_comm]
    _ ≤ (n + 1 + 2 ^ n) ^ c := Nat.pow_le_pow_left (by omega) c

/-- (⇐ of C1): the padded length is 2^{O(n)}, so poly(N) time is E-time in n. -/
theorem padded_le_e (n : ℕ) : n + 1 + 2 ^ n ≤ 2 ^ (2 * n + 1) := by
  have h1 : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self
  have : 2 ^ (2 * n + 1) = 2 ^ n * 2 ^ n * 2 := by rw [pow_succ, two_mul, pow_add]
  rw [this]; nlinarith [Nat.one_le_two_pow (n := n)]

/-- (⇐ of C2): log₂ of the padded length N = n+1+2^{n^k} is at most n^k+n+1, so QP time
2^{(log N)^d} on the padded input is at most 2^{(n^k+n+1)^d}, i.e. EXP time in n. -/
theorem log_padded_le (n k : ℕ) : Nat.log 2 (n + 1 + 2 ^ (n ^ k)) ≤ n ^ k + n + 1 := by
  have h1 : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self
  have hN : n + 1 + 2 ^ (n ^ k) < 2 ^ (n ^ k + n + 1 + 1) := by
    have : 2 ^ (n ^ k + n + 1 + 1) = 2 ^ (n ^ k) * 2 ^ n * 4 := by
      rw [show n ^ k + n + 1 + 1 = n ^ k + n + 2 by ring, pow_add, pow_add]; norm_num
    rw [this]; nlinarith [Nat.one_le_two_pow (n := n ^ k)]
  have := Nat.log_lt_of_lt_pow' (b := 2) (by omega) hN
  omega

theorem qp_time_padded (n k d : ℕ) :
    2 ^ ((Nat.log 2 (n + 1 + 2 ^ (n ^ k))) ^ d) ≤ 2 ^ ((n ^ k + n + 1) ^ d) :=
  Nat.pow_le_pow_right (by norm_num) (Nat.pow_le_pow_left (log_padded_le n k) d)

/-- (⇒ of C1): E-time 2^{c·ℓ} on queries of length ℓ ≤ a·log₂ n + b is polynomial in n. -/
theorem e_time_on_log_queries (a b c n : ℕ) (hn : 1 ≤ n) :
    2 ^ (c * (a * Nat.log 2 n + b)) ≤ 2 ^ (c * b) * n ^ (c * a) := by
  have hL : 2 ^ Nat.log 2 n ≤ n := Nat.pow_log_le_self 2 (by omega)
  calc 2 ^ (c * (a * Nat.log 2 n + b)) = 2 ^ (c * b) * (2 ^ Nat.log 2 n) ^ (c * a) := by
        rw [← pow_mul, ← pow_add]; ring_nf
    _ ≤ 2 ^ (c * b) * n ^ (c * a) := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hL _)

/-- (⇒ of C2): polynomially many QP-time steps stay in QP (with L = log₂ n). -/
theorem poly_mul_qp (C c d n : ℕ) :
    n ^ d * 2 ^ (C * (Nat.log 2 n + 1) ^ c) ≤ 2 ^ ((C + d) * (Nat.log 2 n + 1) ^ (c + 1)) := by
  set L := Nat.log 2 n
  have hn' : n < 2 ^ (L + 1) := Nat.lt_pow_succ_log_self (by norm_num) n
  have hA : n ^ d ≤ 2 ^ (d * (L + 1)) := by
    rw [mul_comm, pow_mul]; exact Nat.pow_le_pow_left hn'.le d
  have hp : (L + 1) ^ c ≤ (L + 1) ^ (c + 1) := Nat.pow_le_pow_right (by omega) (by omega)
  have hq : L + 1 ≤ (L + 1) ^ (c + 1) := by
    calc L + 1 = (L + 1) ^ 1 := (pow_one _).symm
      _ ≤ (L + 1) ^ (c + 1) := Nat.pow_le_pow_right (by omega) (by omega)
  calc n ^ d * 2 ^ (C * (L + 1) ^ c) ≤ 2 ^ (d * (L + 1)) * 2 ^ (C * (L + 1) ^ c) :=
        Nat.mul_le_mul_right _ hA
    _ = 2 ^ (d * (L + 1) + C * (L + 1) ^ c) := by rw [pow_add]
    _ ≤ 2 ^ ((C + d) * (L + 1) ^ (c + 1)) := by
        apply Nat.pow_le_pow_right (by norm_num)
        have := Nat.mul_le_mul_left d hq
        have := Nat.mul_le_mul_left C hp
        nlinarith

/-! ## §3 Witness-preserving representations (restricted scope)

Scope: a *many-one representation* `f` whose image alone determines the solution set
(`Sol = R ∘ f`). This does NOT cover Turing-style reconstruction (HIS census, self-reduction),
where the decoder also reads the original input; no claim is made about those. -/

theorem witness_preserving_card {I T W : Type*} [DecidableEq T] [DecidableEq W]
    (inst : Finset I) (f : I → T) (R : T → W) (Sol : I → W) (h : ∀ F, Sol F = R (f F)) :
    (inst.image Sol).card ≤ (inst.image f).card := by
  have : inst.image Sol = (inst.image f).image R := by
    rw [Finset.image_image]; congr 1; funext F; exact h F
  rw [this]; exact Finset.card_image_le

/-! ## §4 Semantic density: disjoint Exact-One clauses -/

def eo (a b c : Bool) : Bool := (a && !b && !c) || (!a && b && !c) || (!a && !b && c)

/-- Solutions of the instance consisting of the clauses `i ∈ A` on variables (i,0),(i,1),(i,2). -/
def sol {k : ℕ} (A : Finset (Fin k)) : Set (Fin k → Fin 3 → Bool) :=
  {σ | ∀ i ∈ A, eo (σ i 0) (σ i 1) (σ i 2) = true}

theorem sol_injective {k : ℕ} : Function.Injective (sol (k := k)) := by
  intro A B h
  by_contra hAB
  -- some clause lies in exactly one of A, B
  obtain ⟨i, hi⟩ : ∃ i, ¬ (i ∈ A ↔ i ∈ B) := by
    by_contra hall; push Not at hall; exact hAB (Finset.ext hall)
  -- σ violates clause i and satisfies every other clause
  let σ : Fin k → Fin 3 → Bool := fun j t => if j = i then false else decide (t = 0)
  have hσ : ∀ j, j ≠ i → eo (σ j 0) (σ j 1) (σ j 2) = true := by
    intro j hj; simp [σ, hj, eo]
  have hσi : eo (σ i 0) (σ i 1) (σ i 2) = false := by simp [σ, eo]
  have memA : σ ∈ sol A ↔ i ∉ A := by
    simp only [sol, Set.mem_ofPred_eq]; constructor
    · intro hs hiA; have := hs i hiA; rw [hσi] at this; exact Bool.false_ne_true this
    · intro hiA j hj; exact hσ j (fun e => hiA (e ▸ hj))
  have memB : σ ∈ sol B ↔ i ∉ B := by
    simp only [sol, Set.mem_ofPred_eq]; constructor
    · intro hs hiB; have := hs i hiB; rw [hσi] at this; exact Bool.false_ne_true this
    · intro hiB j hj; exact hσ j (fun e => hiB (e ▸ hj))
  have := memA.symm.trans ((Set.ext_iff.1 h σ).trans memB)
  exact hi (by tauto)

/-- 2^k distinct solution sets from k disjoint clauses (3k variables). -/
theorem semantic_density (k : ℕ) :
    Set.ncard (Set.range (sol (k := k))) = 2 ^ k := by
  rw [Set.ncard_range_of_injective sol_injective, Nat.card_eq_fintype_card,
    Fintype.card_finset, Fintype.card_fin]

/-! ## §5 Amortisation, exact telescoping form (V17 Thm 11.5 as stated there)

The Lean file PNP_ReconstructionCostBridge.lean proves the weaker Σ w ≤ Ψ_0 + Q·u_0. Here the
exact form with Ψ_t and u_t, no sign hypotheses. -/

theorem telescope_exact (t : ℕ) (w Ψ u : ℕ → ℤ) (Q : ℤ)
    (h : ∀ i < t, w i + Ψ (i+1) - Ψ i ≤ Q * (u i - u (i+1))) :
    ∑ i ∈ range t, w i ≤ Q * (u 0 - u t) + Ψ 0 - Ψ t := by
  induction t with
  | zero => simp
  | succ t ih =>
    have := ih (fun i hi => h i (by omega))
    have ht := h t (by omega)
    rw [sum_range_succ]
    nlinarith

/-- Instance: the census reconstruction of one oracle query. With u = number of remaining
sub-queries and Ψ = 0, each sub-query costing ≤ Q gives total ≤ Q·u_0. -/
theorem census_cost (t : ℕ) (w : ℕ → ℤ) (Q : ℤ) (hw : ∀ i < t, w i ≤ Q) :
    ∑ i ∈ range t, w i ≤ Q * t := by
  have := telescope_exact t w (fun _ => 0) (fun i => (t : ℤ) - i) Q
    (fun i hi => by have := hw i hi; simp; linarith)
  simpa using this

end PNPDensity

#print axioms PNPDensity.census_position
#print axioms PNPDensity.mem_iff_census
#print axioms PNPDensity.eq_of_census
#print axioms PNPDensity.e_time_le_padded
#print axioms PNPDensity.padded_le_e
#print axioms PNPDensity.qp_time_padded
#print axioms PNPDensity.e_time_on_log_queries
#print axioms PNPDensity.poly_mul_qp
#print axioms PNPDensity.witness_preserving_card
#print axioms PNPDensity.semantic_density
#print axioms PNPDensity.telescope_exact
#print axioms PNPDensity.census_cost
