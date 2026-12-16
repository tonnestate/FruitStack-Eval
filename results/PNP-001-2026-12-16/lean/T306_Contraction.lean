/-
PNP-001 T306 — constructive contraction to XOR / 2-SAT: exact encoding, generalised odd-cycle law,
soundness of every contraction step, symmetry. (Claude, 2026-12-04; owner directive "Continue T306 …
constructive state contraction … arbitrary odd-cycle lengths … completeness".)
Implementation: checks/t306/contract.rs. V26 and T273–T306(StateContraction) unchanged.
NOT proved here (and not claimed): completeness of the mechanism; see theory note §Completeness.
-/
import Mathlib

open Finset

namespace T306C

/-! ## 1. Exact edge-difference encoding of 3-colourings -/

/-- An edge is properly coloured iff the colour difference is 1 or 2 (= ±1) in ZMod 3. -/
theorem proper_iff_delta (a b : ZMod 3) : a ≠ b ↔ (b - a = 1 ∨ b - a = -1) := by
  revert a b; decide

/-- Telescoping around a closed walk: Σ (c(i+1) − c(i)) = 0. -/
theorem cycle_sum_zero {L : ℕ} [NeZero L] (c : Fin L → ZMod 3) : ∑ i, (c (i + 1) - c i) = 0 := by
  rw [Finset.sum_sub_distrib, sub_eq_zero]
  exact Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)

/-- Encoding soundness: for a proper colouring, the ±1 steps ε_i around any cycle satisfy 3 ∣ Σ ε_i. -/
theorem encode_sound {L : ℕ} [NeZero L] (c : Fin L → ZMod 3) (ε : Fin L → ℤ)
    (hε : ∀ i, ((ε i : ℤ) : ZMod 3) = c (i + 1) - c i) : (3 : ℤ) ∣ ∑ i, ε i := by
  have h : ((∑ i, ε i : ℤ) : ZMod 3) = 0 := by push_cast; simp_rw [hε]; exact cycle_sum_zero c
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp h

/-- Global colour swap 1 ↔ 2 negates every δ and preserves every cycle law (first fix is w.l.o.g.). -/
theorem neg_symmetry {L : ℕ} (σ δ : Fin L → ℤ) :
    (3 : ℤ) ∣ ∑ i, σ i * δ i ↔ (3 : ℤ) ∣ ∑ i, σ i * (-δ i) := by
  simp [mul_neg, Finset.sum_neg_distrib, dvd_neg]

/-! ## 2. Generalised odd-cycle law (all lengths) -/

theorem pm_one_decomp (e : ℤ) (h : e = 1 ∨ e = -1) : e = 1 - 2 * ((1 - e) / 2) := by
  rcases h with h | h <;> subst h <;> norm_num

/-- On a cycle of odd length L every admissible sign vector has Σε = 3w with w odd and |3w| ≤ L. -/
theorem odd_winding (L : ℕ) (ε : Fin L → ℤ) (hε : ∀ i, ε i = 1 ∨ ε i = -1) (hL : Odd L)
    (h3 : (3 : ℤ) ∣ ∑ i, ε i) : ∃ w : ℤ, Odd w ∧ ∑ i, ε i = 3 * w ∧ |3 * w| ≤ L := by
  obtain ⟨w, hw⟩ := h3
  have hsum : ∑ i, ε i = (L : ℤ) - 2 * ∑ i, ((1 - ε i) / 2) := by
    rw [Finset.mul_sum]
    conv_lhs => rw [Finset.sum_congr rfl (fun i _ => pm_one_decomp (ε i) (hε i))]
    rw [Finset.sum_sub_distrib]; simp
  have hodd : Odd (∑ i, ε i) := by
    rw [hsum]; obtain ⟨k, hk⟩ := hL
    have hk2 : (L : ℤ) = 2 * k + 1 := by exact_mod_cast hk
    exact ⟨(k : ℤ) - ∑ i, ((1 - ε i) / 2), by rw [hk2]; ring⟩
  have hbound : |∑ i, ε i| ≤ L := by
    calc |∑ i, ε i| ≤ ∑ i, |ε i| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ _i : Fin L, (1 : ℤ) := Finset.sum_congr rfl (fun i _ => by rcases hε i with h | h <;> simp [h])
      _ = L := by simp
  refine ⟨w, ?_, hw, hw ▸ hbound⟩
  rw [hw] at hodd
  rcases Int.even_or_odd w with ⟨k, hk⟩ | h
  · exfalso; rw [hk] at hodd; exact (Int.not_even_iff_odd.mpr hodd) ⟨3 * k, by ring⟩
  · exact h

/-- Lengths 5 and 7 (more generally L < 9): the winding is forced to ±1, hence the minority count is (L−3)/2. -/
theorem winding_unique_below_nine (w : ℤ) (L : ℕ) (hw : Odd w) (hb : |3 * w| ≤ L) (hL : L < 9) :
    w = 1 ∨ w = -1 := by
  obtain ⟨k, hk⟩ := hw
  have h1 : |3 * w| < 9 := lt_of_le_of_lt hb (by exact_mod_cast hL)
  rw [abs_lt] at h1; subst hk; omega

/-- From length 9 on, the winding is not unique: both Σε = 3 and Σε = 9 occur (no fixed minority count). -/
theorem two_windings_at_nine :
    (∑ _i : Fin 9, (1 : ℤ)) = 9 ∧
      (∑ i : Fin 9, (if (i : ℕ) < 3 then (-1 : ℤ) else 1)) = 3 := by
  constructor <;> decide

/-! ## 3. Soundness of every contraction step -/

/-- Bag step: filtering a bag's states by the current unary domains and binary relations and projecting
never removes the value pattern of a genuine solution (generalised P = sK / incompatible-cell law). -/
theorem bag_step_sound {l : ℕ} (S : Finset (Fin l → Bool)) (dom : Fin l → Finset Bool)
    (rel : Fin l → Fin l → Finset (Bool × Bool)) (x : Fin l → Bool) (hS : x ∈ S)
    (hd : ∀ i, x i ∈ dom i) (hr : ∀ i j, (x i, x j) ∈ rel i j) :
    let T := S.filter (fun s => (∀ i, s i ∈ dom i) ∧ ∀ i j, (s i, s j) ∈ rel i j)
    (∀ i, x i ∈ dom i ∩ T.image (fun s => s i)) ∧
      ∀ i j, (x i, x j) ∈ rel i j ∩ T.image (fun s => (s i, s j)) := by
  intro T
  have hT : x ∈ T := Finset.mem_filter.2 ⟨hS, hd, hr⟩
  exact ⟨fun i => Finset.mem_inter.2 ⟨hd i, Finset.mem_image.2 ⟨x, hT, rfl⟩⟩,
    fun i j => Finset.mem_inter.2 ⟨hr i j, Finset.mem_image.2 ⟨x, hT, rfl⟩⟩⟩

/-- 2-CNF closure: truth propagates along implication paths; hence x ⇒* ¬x forces ¬x (forced literal),
and an SCC containing x and ¬x refutes (no branching). -/
theorem implication_path {Lit : Type*} (imp : Lit → Lit → Prop) (val : Lit → Prop)
    (himp : ∀ a b, imp a b → val a → val b) {a b : Lit} (h : Relation.ReflTransGen imp a b) :
    val a → val b := by
  induction h with
  | refl => exact id
  | tail _ hbc ih => exact fun ha => himp _ _ hbc (ih ha)

theorem forced_literal {Lit : Type*} (imp : Lit → Lit → Prop) (neg : Lit → Lit) (val : Lit → Prop)
    (hneg : ∀ a, val (neg a) ↔ ¬ val a) (himp : ∀ a b, imp a b → val a → val b) (a : Lit)
    (h : Relation.ReflTransGen imp a (neg a)) : ¬ val a := by
  intro ha; exact (hneg a).1 (implication_path imp val himp h ha) ha

theorem scc_refutes {Lit : Type*} (imp : Lit → Lit → Prop) (neg : Lit → Lit) (val : Lit → Prop)
    (hneg : ∀ a, val (neg a) ↔ ¬ val a) (himp : ∀ a b, imp a b → val a → val b) (a : Lit)
    (h1 : Relation.ReflTransGen imp a (neg a)) (h2 : Relation.ReflTransGen imp (neg a) a) : False := by
  have na := forced_literal imp neg val hneg himp a h1
  exact na (implication_path imp val himp h2 ((hneg a).2 na))

/-- Exactness of the 2-SAT step: if every bag is 2-decomposable (its state set is cut out by its binary
projections) then every assignment satisfying all binary relations satisfies every bag. -/
theorem two_decomposable_exact {l : ℕ} (S : Finset (Fin l → Bool))
    (hdec : ∀ s : Fin l → Bool, (∀ i j, (s i, s j) ∈ S.image (fun t => (t i, t j))) → s ∈ S)
    (x : Fin l → Bool) (hx : ∀ i j, (x i, x j) ∈ S.image (fun t => (t i, t j))) : x ∈ S :=
  hdec x hx

/-- XOR contraction: a binary relation with support {(a,a)} or {(a,¬a)} is the GF(2) equation x_e ⊕ x_f = c. -/
theorem xor_relation (R : Finset (Bool × Bool)) (c : Bool)
    (hR : R = {(false, c), (true, !c)}) (x y : Bool) : (x, y) ∈ R ↔ xor x y = c := by
  subst hR; cases x <;> cases y <;> cases c <;> decide

end T306C
