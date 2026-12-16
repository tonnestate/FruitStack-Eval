import Mathlib

/-!
# PNP-001 · T293 — Constructive Boolean lattice compensation (Claude, 2026-12-04, owner directive
"Constructive Boolean Lattice Compensation")

Provenance: the mechanism, i.e. the integer kernel basis, the coordinate gcds g_i, the row-sum rule and the
forcing loop, is the owner's. T290–T292 are preserved. Baseline V26 (B. Tonn,
https://zenodo.org/records/24747741) is unchanged. Computations: `checks/t293/lattice.rs` (Rust).

Kernel-checked:
* 293.1 `attainable`: if `z0 + K t` (t ∈ ℤ^k) are exactly the integer solutions, then
  `{z_i : z integer solution} = z0_i + g_i ℤ` with `g_i = gcd_j K_ij` (Mathlib `Finset.gcd`, Bézout).
* 293.2 `rowsum_kernel`, `g_dvd_rowsum`: if `A 1 = 3·1` and `A z0 = 1`, then `A(3 z0 − 1) = 0`
  and `g_i ∣ 3 z0_i − 1`.
* 293.3 `rule_g_two`, `rule_g_ge_three`, `rule_g_one`: for a Boolean solution, g_i = 2 forces x_i = 1
  and g_i ≥ 3 is impossible. For g_i = 1 both values are attainable, but only coordinate-wise.
* 293.4 `bool_in_class`: every Boolean solution satisfies `g_i ∣ x_i − z0_i`. This is the soundness of
  the general coordinate-intersection criterion after fixing variables.
* 293.5 `loop`, `loop_unsat_sound`, `loop_survive_preserves`, `loop_no_fuel_out`: the full
  deterministic forcing loop. It is parameterised by a coordinate-attainability procedure `att` with its
  exact specification. 293.1 gives `att` from one integer normal form per round.
  - Soundness: UNSAT implies no Boolean solution.
  - SURVIVE preserves the Boolean solution set.
  - Every recursive round fixes at least one previously unfixed variable, so fuel n + 1 always suffices.

NOT proved here:
* An executable integer normal form inside Lean, together with its correctness (the `hatt` hypothesis).
* Its polynomial bit complexity.
* Coordinate consistency does NOT imply a simultaneous Boolean solution. G10 and F16 are counterexamples
  (theory/T293).
No claim about P vs NP.
-/

namespace PNP001.T293

open Finset Matrix

variable {m n k : ℕ}

/-! ## 293.1 attainable coordinate set -/
section Attain
variable (A : Matrix (Fin m) (Fin n) ℤ) (b : Fin m → ℤ) (z0 : Fin n → ℤ) (K : Matrix (Fin n) (Fin k) ℤ)

/-- coordinate gcd of the kernel basis -/
def g (i : Fin n) : ℤ := (univ : Finset (Fin k)).gcd (fun j => K i j)

/-- `K` together with `z0` parametrises the integer solutions exactly -/
def Param : Prop := ∀ z : Fin n → ℤ, A *ᵥ z = b ↔ ∃ t : Fin k → ℤ, z = z0 + K *ᵥ t

theorem g_dvd_entry (i : Fin n) (t : Fin k → ℤ) : g K i ∣ (K *ᵥ t) i := by
  simp only [mulVec, dotProduct]
  exact Finset.dvd_sum (fun j _ => Dvd.dvd.mul_right (Finset.gcd_dvd (mem_univ j)) _)

theorem attainable (hP : Param A b z0 K) (i : Fin n) (c : ℤ) :
    (∃ z, A *ᵥ z = b ∧ z i = c) ↔ g K i ∣ c - z0 i := by
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨t, rfl⟩ := (hP z).mp hz
    simpa using g_dvd_entry K i t
  · rintro ⟨q, hq⟩
    obtain ⟨w, hw⟩ := Finset.gcd_eq_sum_mul (univ : Finset (Fin k)) (fun j => K i j)
    refine ⟨z0 + K *ᵥ (q • w), (hP _).mpr ⟨_, rfl⟩, ?_⟩
    have : (K *ᵥ (q • w)) i = g K i * q := by
      simp only [mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, g, hw, Finset.sum_mul]
      exact Finset.sum_congr rfl (fun j _ => by ring)
    simp only [Pi.add_apply, this]; linarith
end Attain

/-! ## 293.2 row-sum compensation identity (original Positive Exact-One matrix) -/
theorem rowsum_kernel (A : Matrix (Fin m) (Fin n) ℤ) (z0 : Fin n → ℤ) (hrow : A *ᵥ (fun _ => 1) = fun _ => 3)
    (h0 : A *ᵥ z0 = fun _ => 1) : A *ᵥ (3 • z0 - fun _ => 1) = 0 := by
  rw [mulVec_sub, mulVec_smul, h0, hrow]; funext r; simp

theorem g_dvd_rowsum (A : Matrix (Fin m) (Fin n) ℤ) (z0 : Fin n → ℤ) (K : Matrix (Fin n) (Fin k) ℤ)
    (hP : Param A (fun _ => 1) z0 K) (hrow : A *ᵥ (fun _ => 1) = fun _ => 3) (i : Fin n) :
    g K i ∣ 3 * z0 i - 1 := by
  have h0 : A *ᵥ z0 = fun _ => 1 := (hP z0).mpr ⟨0, by simp⟩
  have hz : A *ᵥ (z0 + (3 • z0 - fun _ => 1)) = fun _ => 1 := by
    rw [mulVec_add, h0, rowsum_kernel A z0 hrow h0, add_zero]
  have := (attainable A _ z0 K hP i _).mp ⟨_, hz, rfl⟩
  simpa using this

/-! ## 293.3 / 293.4 forcing rules -/
/-- soundness of the general coordinate criterion: Boolean solutions lie in the attainable class -/
theorem bool_in_class (A : Matrix (Fin m) (Fin n) ℤ) (b : Fin m → ℤ) (z0 : Fin n → ℤ)
    (K : Matrix (Fin n) (Fin k) ℤ) (hP : Param A b z0 K) (x : Fin n → ℤ) (hx : A *ᵥ x = b) (i : Fin n) :
    g K i ∣ x i - z0 i := (attainable A b z0 K hP i (x i)).mp ⟨x, hx, rfl⟩

section Rules
variable (A : Matrix (Fin m) (Fin n) ℤ) (z0 : Fin n → ℤ) (K : Matrix (Fin n) (Fin k) ℤ)
  (hP : Param A (fun _ => 1) z0 K) (hrow : A *ᵥ (fun _ => 1) = fun _ => 3)
  (x : Fin n → ℤ) (hx : A *ᵥ x = fun _ => 1) (hb : ∀ i, x i = 0 ∨ x i = 1)
include hP hrow hx hb

omit hb in
/-- for a Boolean solution, `g_i ∣ 3 x_i − 1` -/
lemma g_dvd_bool (i : Fin n) : g K i ∣ 3 * x i - 1 := by
  have h1 := g_dvd_rowsum A z0 K hP hrow i
  have h2 := bool_in_class A _ z0 K hP x hx i
  have : 3 * x i - 1 = (3 * z0 i - 1) + 3 * (x i - z0 i) := by ring
  rw [this]; exact dvd_add h1 (Dvd.dvd.mul_left h2 3)

theorem rule_g_two (i : Fin n) (h : g K i = 2) : x i = 1 := by
  have := g_dvd_bool A z0 K hP hrow x hx i
  rw [h] at this
  rcases hb i with h0 | h0
  · rw [h0] at this; norm_num at this
  · exact h0

theorem rule_g_ge_three (i : Fin n) (h : 3 ≤ g K i) : False := by
  have hd := g_dvd_bool A z0 K hP hrow x hx i
  rcases hb i with h0 | h0 <;> rw [h0] at hd
  · have h1 : g K i ∣ 1 := by
      have e : (1 : ℤ) = -(3 * 0 - 1) := by norm_num
      rw [e, dvd_neg]; exact hd
    have := Int.le_of_dvd one_pos h1; omega
  · have h2 : g K i ∣ 2 := by
      have e : (2 : ℤ) = 3 * 1 - 1 := by norm_num
      rw [e]; exact hd
    have := Int.le_of_dvd two_pos h2; omega
end Rules

theorem rule_g_one (A : Matrix (Fin m) (Fin n) ℤ) (b : Fin m → ℤ) (z0 : Fin n → ℤ)
    (K : Matrix (Fin n) (Fin k) ℤ) (hP : Param A b z0 K) (i : Fin n) (h : g K i = 1) (c : ℤ) :
    ∃ z, A *ᵥ z = b ∧ z i = c := (attainable A b z0 K hP i c).mpr (by rw [h]; exact one_dvd _)

/-! ## 293.5 the deterministic forcing loop -/
section Loop
/-- a row `(a, β)` means `Σ_j a_j z_j = β` -/
abbrev Row (n : ℕ) := (Fin n → ℤ) × ℤ
def Sat (S : List (Row n)) (z : Fin n → ℤ) : Prop := ∀ r ∈ S, ∑ j, r.1 j * z j = r.2
def IsBool (z : Fin n → ℤ) : Prop := ∀ i, z i = 0 ∨ z i = 1
def unitRow (i : Fin n) (c : ℤ) : Row n := (Pi.single i 1, c)

lemma sat_unit (i : Fin n) (c : ℤ) (z : Fin n → ℤ) : (∑ j, (unitRow i c).1 j * z j = (unitRow i c).2) ↔ z i = c := by
  simp [unitRow, Pi.single_apply]

variable (att : List (Row n) → Fin n → ℤ → Bool)

/-- variables (with value) whose attainable set meets {0,1} in exactly one point, not yet fixed -/
def newly (S : List (Row n)) (F : Finset (Fin n)) : List (Fin n × ℤ) :=
  (List.finRange n).filterMap fun i =>
    if i ∈ F then none else
    match att S i 0, att S i 1 with
    | false, true => some (i, 1)
    | true, false => some (i, 0)
    | _, _ => none

def dead (S : List (Row n)) : Bool := (List.finRange n).any fun i => !att S i 0 && !att S i 1

inductive Result (n : ℕ) | unsat | survive (S : List (Row n)) (F : Finset (Fin n)) | noFuel

def loop : ℕ → List (Row n) → Finset (Fin n) → Result n
  | 0, _, _ => .noFuel
  | fuel + 1, S, F =>
    if dead att S then .unsat else
    let N := newly att S F
    if N = [] then .survive S F else
    loop fuel (S ++ N.map (fun p => unitRow p.1 p.2)) (F ∪ (N.map Prod.fst).toFinset)

variable (hatt : ∀ S i c, att S i c = true ↔ ∃ z, Sat S z ∧ z i = c)
include hatt

lemma newly_sound (S : List (Row n)) (F : Finset (Fin n)) (x : Fin n → ℤ) (hb : IsBool x) (hx : Sat S x) :
    ∀ p ∈ newly att S F, x p.1 = p.2 := by
  intro p hp
  simp only [newly, List.mem_filterMap, List.mem_finRange, true_and] at hp
  obtain ⟨i, hi⟩ := hp
  have h0 : x i = 0 → att S i 0 = true := fun h => (hatt S i 0).mpr ⟨x, hx, h⟩
  have h1 : x i = 1 → att S i 1 = true := fun h => (hatt S i 1).mpr ⟨x, hx, h⟩
  split_ifs at hi
  cases h0c : att S i 0 <;> cases h1c : att S i 1 <;> simp only [h0c, h1c] at hi <;>
    simp only [reduceCtorEq, Option.some.injEq] at hi <;> subst hi
  · rcases hb i with h | h
    · simp_all
    · exact h
  · rcases hb i with h | h
    · exact h
    · simp_all

lemma sat_append (S : List (Row n)) (F : Finset (Fin n)) (x : Fin n → ℤ) (hb : IsBool x) :
    Sat S x ↔ Sat (S ++ (newly att S F).map (fun p => unitRow p.1 p.2)) x := by
  constructor
  · intro hx r hr
    rcases List.mem_append.mp hr with h | h
    · exact hx r h
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp h
      exact (sat_unit p.1 p.2 x).mpr (newly_sound att hatt S F x hb hx p hp)
  · intro hx r hr; exact hx r (List.mem_append_left _ hr)

theorem loop_unsat_sound : ∀ fuel S F, loop att fuel S F = .unsat → ∀ x, IsBool x → ¬ Sat S x := by
  intro fuel
  induction fuel with
  | zero => intro S F h; simp [loop] at h
  | succ fuel ih =>
    intro S F h x hb hx
    simp only [loop] at h
    split_ifs at h with hd hN
    · simp only [dead, List.any_eq_true, List.mem_finRange, true_and, Bool.and_eq_true,
        Bool.not_eq_true'] at hd
      obtain ⟨i, h0, h1⟩ := hd
      rcases hb i with hi | hi
      · have := (hatt S i 0).mpr ⟨x, hx, hi⟩; simp_all
      · have := (hatt S i 1).mpr ⟨x, hx, hi⟩; simp_all
    · exact ih _ _ h x hb ((sat_append att hatt S F x hb).mp hx)

theorem loop_survive_preserves : ∀ fuel S F S' F', loop att fuel S F = .survive S' F' →
    ∀ x, IsBool x → (Sat S x ↔ Sat S' x) := by
  intro fuel
  induction fuel with
  | zero => intro S F S' F' h; simp [loop] at h
  | succ fuel ih =>
    intro S F S' F' h x hb
    simp only [loop] at h
    split_ifs at h with hd hN
    · cases h; rfl
    · rw [sat_append att hatt S F x hb]; exact ih _ _ _ _ h x hb
omit hatt

lemma newly_fresh (S : List (Row n)) (F : Finset (Fin n)) : ∀ p ∈ newly att S F, p.1 ∉ F := by
  intro p hp
  simp only [newly, List.mem_filterMap, List.mem_finRange, true_and] at hp
  obtain ⟨i, hi⟩ := hp
  split_ifs at hi with hF
  revert hi; cases att S i 0 <;> cases att S i 1 <;> simp <;> rintro rfl <;> exact hF

/-- every forcing round fixes a new variable, so fuel `n − |F| + 1` never runs out -/
theorem loop_no_fuel_out : ∀ fuel S F, n - F.card < fuel → loop att fuel S F ≠ .noFuel := by
  intro fuel
  induction fuel with
  | zero => intro S F h; omega
  | succ fuel ih =>
    intro S F hf
    simp only [loop]
    split_ifs with hd hN
    · simp
    · simp
    · apply ih
      obtain ⟨p, hp⟩ := List.exists_mem_of_ne_nil _ hN
      have hpF := newly_fresh att S F p hp
      have hsub : F ⊂ F ∪ ((newly att S F).map Prod.fst).toFinset := by
        refine Finset.ssubset_iff_subset_ne.mpr ⟨Finset.subset_union_left, fun he => hpF ?_⟩
        rw [he]; exact Finset.mem_union_right _ (List.mem_toFinset.mpr (List.mem_map_of_mem hp))
      have h1 := Finset.card_lt_card hsub
      have h2 := Finset.card_le_univ (F ∪ ((newly att S F).map Prod.fst).toFinset)
      simp only [Fintype.card_fin] at h2
      omega
end Loop

/-! ## 293.6 G10 and F16: concrete outcomes (certificates from `checks/t293/lattice.rs`) -/
def G10 : List (List ℕ) := [[0,1,2],[0,3,4],[0,7,8],[1,3,5],[1,4,5],[4,6,8],[5,6,9]]
def F16 : List (List ℕ) := [[0,1,9],[0,4,15],[1,2,7],[2,9,10],[3,6,9],[3,8,11],[4,9,11],[5,6,14],
  [5,7,9],[9,12,15],[10,12,13]]
def solves (C : List (List ℕ)) (z : List ℤ) : Bool := C.all (fun c => (c.map (fun i => z.getD i 0)).sum == 1)

/-- F16 survives round 1. For every coordinate i and every c ∈ {0,1} there is an integer solution with
z_i = c, so g_i = 1 for all i and nothing is forced. Entry i of the list is (solution with z_i = 0,
solution with z_i = 1). -/
def F16cert : List (List ℤ × List ℤ) := [
  ([0,0,-1,-3,1,-2,3,2,5,1,1,-1,0,0,0,0], [1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0]),
  ([0,0,-1,-3,1,-2,3,2,5,1,1,-1,0,0,0,0], [-1,1,-1,-2,2,-1,2,1,5,1,1,-2,0,0,0,0]),
  ([1,-1,0,-3,0,-2,3,2,4,1,0,0,0,1,0,0], [1,-1,1,-2,0,-1,2,1,3,1,-1,0,0,2,0,0]),
  ([-3,3,-1,0,4,1,0,-1,5,1,1,-4,0,0,0,0], [-4,4,-1,1,5,2,-1,-2,5,1,1,-5,0,0,0,0]),
  ([1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0], [0,0,-1,-3,1,-2,3,2,5,1,1,-1,0,0,0,0]),
  ([-2,2,-1,-1,3,0,1,0,5,1,1,-3,0,0,0,0], [-3,3,-1,0,4,1,0,-1,5,1,1,-4,0,0,0,0]),
  ([-3,3,-1,0,4,1,0,-1,5,1,1,-4,0,0,0,0], [-2,2,-1,-1,3,0,1,0,5,1,1,-3,0,0,0,0]),
  ([-2,2,-1,-1,3,0,1,0,5,1,1,-3,0,0,0,0], [-1,1,-1,-2,2,-1,2,1,5,1,1,-2,0,0,0,0]),
  ([1,-1,4,1,0,2,-1,-2,0,1,-4,0,0,5,0,0], [1,-1,3,0,0,1,0,-1,1,1,-3,0,0,4,0,0]),
  ([0,1,1,2,1,2,-1,-1,-1,0,0,0,1,0,0,0], [1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0]),
  ([0,1,1,2,1,2,-1,-1,-1,0,0,0,1,0,0,0], [1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0]),
  ([1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0], [2,-2,-1,-5,-1,-4,5,4,5,1,1,1,0,0,0,0]),
  ([1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0], [0,1,1,2,1,2,-1,-1,-1,0,0,0,1,0,0,0]),
  ([1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0], [1,-1,0,-3,0,-2,3,2,4,1,0,0,0,1,0,0]),
  ([1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0], [1,-1,-1,-3,0,-3,3,3,4,1,1,0,0,0,1,0]),
  ([1,-1,-1,-4,0,-3,4,3,5,1,1,0,0,0,0,0], [-1,2,0,2,1,2,-1,-1,-1,0,1,0,0,0,0,1])]

theorem F16_survives : (List.range 16).all (fun i =>
    let p := F16cert.getD i ([], [])
    solves F16 p.1 && solves F16 p.2 && p.1.getD i 7 == 0 && p.2.getD i 7 == 1) = true := by decide

end PNP001.T293

#print axioms PNP001.T293.attainable
#print axioms PNP001.T293.g_dvd_rowsum
#print axioms PNP001.T293.rule_g_two
#print axioms PNP001.T293.rule_g_ge_three
#print axioms PNP001.T293.rule_g_one
#print axioms PNP001.T293.bool_in_class
#print axioms PNP001.T293.loop_unsat_sound
#print axioms PNP001.T293.loop_survive_preserves
#print axioms PNP001.T293.loop_no_fuel_out
#print axioms PNP001.T293.F16_survives
