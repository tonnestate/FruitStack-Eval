/-
PNP-001 T301 — exact winding domains, five-cycle Exact-One compensation, overlap relations,
nowhere-zero Z₃-tension ⇔ proper 3-colouring with constructive reconstruction over a spanning tree
(Claude, 2026-12-04; relations derived by the owner in "Global Winding Hypergraph Compensation").
Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) and T273–T300 unchanged.
-/
import Mathlib

namespace PNP001.T301

/-! ## 1. Exact winding domains -/

/-- 301.1 For ±1 steps along a cycle of length L with sum 3w: |3w| ≤ L and w ≡ L (mod 2). -/
theorem winding_domain {L : ℕ} (δ : Fin L → ℤ) (hδ : ∀ i, δ i = 1 ∨ δ i = -1) (w : ℤ)
    (hs : ∑ i, δ i = 3 * w) : |3 * w| ≤ L ∧ w % 2 = (L : ℤ) % 2 := by
  have hb : ∑ i, δ i + 2 * ∑ i, (if δ i = 1 then 0 else 1 : ℤ) = L := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    have h1 : ∀ i, δ i + 2 * (if δ i = 1 then 0 else 1 : ℤ) = 1 := fun i => by
      rcases hδ i with h | h <;> simp [h]
    rw [Finset.sum_congr rfl (fun i _ => h1 i)]; simp
  have habs : |∑ i, δ i| ≤ L := by
    calc |∑ i, δ i| ≤ ∑ i, |δ i| := Finset.abs_sum_le_sum_abs _ _
      _ = L := by
        have h1 : ∀ i, |δ i| = 1 := fun i => by rcases hδ i with h | h <;> simp [h]
        rw [Finset.sum_congr rfl (fun i _ => h1 i)]; simp
  refine ⟨hs ▸ habs, ?_⟩
  omega

theorem winding4 (δ : Fin 4 → ℤ) (hδ : ∀ i, δ i = 1 ∨ δ i = -1) (w : ℤ) (hs : ∑ i, δ i = 3 * w) :
    w = 0 := by
  obtain ⟨h1, h2⟩ := winding_domain δ hδ w hs; rw [abs_le] at h1; push_cast at h1 h2; omega

theorem winding5 (δ : Fin 5 → ℤ) (hδ : ∀ i, δ i = 1 ∨ δ i = -1) (w : ℤ) (hs : ∑ i, δ i = 3 * w) :
    w = 1 ∨ w = -1 := by
  obtain ⟨h1, h2⟩ := winding_domain δ hδ w hs; rw [abs_le] at h1; push_cast at h1 h2; omega

/-- length 6: three states, not a single Boolean -/
theorem winding6 (δ : Fin 6 → ℤ) (hδ : ∀ i, δ i = 1 ∨ δ i = -1) (w : ℤ) (hs : ∑ i, δ i = 3 * w) :
    w = -2 ∨ w = 0 ∨ w = 2 := by
  obtain ⟨h1, h2⟩ := winding_domain δ hδ w hs; rw [abs_le] at h1; push_cast at h1 h2; omega

theorem winding7 (δ : Fin 7 → ℤ) (hδ : ∀ i, δ i = 1 ∨ δ i = -1) (w : ℤ) (hs : ∑ i, δ i = 3 * w) :
    w = 1 ∨ w = -1 := by
  obtain ⟨h1, h2⟩ := winding_domain δ hδ w hs; rw [abs_le] at h1; push_cast at h1 h2; omega

/-! ## 2. Five-cycle Exact-One compensation (Bool: true = +1) -/

def val (b : Bool) : ℤ := if b then 1 else -1

/-- 301.2 Sum ≡ 0 (mod 3) on a 5-cycle ⇔ majority sign s and a unique minority position p, i.e.
δ_e = s(1 − 2 m_e) with m_e = [e = p], Σ m = 1. -/
theorem five_EO : ∀ δ : Fin 5 → Bool,
    (val (δ 0) + val (δ 1) + val (δ 2) + val (δ 3) + val (δ 4)) % 3 = 0 ↔
      ∃ s : Bool, ∃ p : Fin 5, ∀ i, δ i = (if i = p then !s else s) := by decide

/-- step of a five-cycle with majority s and minority position p -/
def dC (s : Bool) (p i : Fin 5) : Bool := if i = p then !s else s

/-- 301.3 Two five-cycles sharing the path at positions 0,1 (same orientation along it). -/
theorem overlap2 : ∀ sC sD : Bool, ∀ pC pD : Fin 5,
    dC sC pC 0 = dC sD pD 0 → dC sC pC 1 = dC sD pD 1 →
    (sC = sD → ((pC = 0 ↔ pD = 0) ∧ (pC = 1 ↔ pD = 1))) ∧
    (sC ≠ sD → pC.val < 2 ∧ pD.val < 2 ∧ pC ≠ pD) := by decide

/-- 301.4 Pointwise rule with relative orientation ρ (true = same direction) of a shared edge:
δ_C = s_C ⊕ m_C, δ_D = s_D ⊕ m_D, δ_C = δ_D or its negation. -/
theorem overlap_point : ∀ sC sD mC mD ρ : Bool,
    xor sC mC = xor (xor sD mD) (!ρ) →
    (sC = xor sD (!ρ) → mC = mD) ∧ (sC ≠ xor sD (!ρ) → mC = !mD) := by decide

/-- 301.5 General shared edge set S: complementary minorities on S force |S| ≤ 2; for |S| = 2
both minorities lie in S and every other minority indicator vanishes. -/
theorem overlap_general {ι : Type*} [DecidableEq ι] (A B S : Finset ι) (hA : S ⊆ A) (hB : S ⊆ B)
    (mC mD : ι → ℤ) (hC01 : ∀ e, mC e = 0 ∨ mC e = 1) (hD01 : ∀ e, mD e = 0 ∨ mD e = 1)
    (hC : ∑ e ∈ A, mC e = 1) (hD : ∑ e ∈ B, mD e = 1) (hopp : ∀ e ∈ S, mC e + mD e = 1) :
    S.card ≤ 2 ∧ (S.card = 2 → ∑ e ∈ S, mC e = 1 ∧ ∑ e ∈ S, mD e = 1 ∧
      (∀ e ∈ A \ S, mC e = 0) ∧ (∀ e ∈ B \ S, mD e = 0)) := by
  have nC : ∀ e, 0 ≤ mC e := fun e => by rcases hC01 e with h | h <;> omega
  have nD : ∀ e, 0 ≤ mD e := fun e => by rcases hD01 e with h | h <;> omega
  have sC := Finset.sum_sdiff hA (f := mC)
  have sD := Finset.sum_sdiff hB (f := mD)
  have rC : 0 ≤ ∑ e ∈ A \ S, mC e := Finset.sum_nonneg (fun e _ => nC e)
  have rD : 0 ≤ ∑ e ∈ B \ S, mD e := Finset.sum_nonneg (fun e _ => nD e)
  have tot : ∑ e ∈ S, (mC e + mD e) = S.card := by
    rw [Finset.sum_congr rfl hopp]; simp
  rw [Finset.sum_add_distrib] at tot
  refine ⟨by omega, fun h2 => ⟨by omega, by omega, ?_, ?_⟩⟩
  · have z : ∑ e ∈ A \ S, mC e = 0 := by omega
    intro e he; exact (Finset.sum_eq_zero_iff_of_nonneg (fun e _ => nC e)).mp z e he
  · have z : ∑ e ∈ B \ S, mD e = 0 := by omega
    intro e he; exact (Finset.sum_eq_zero_iff_of_nonneg (fun e _ => nD e)).mp z e he

/-! ## 3. Nowhere-zero Z₃-tension ⇔ proper 3-colouring, reconstruction over a spanning tree -/

/-- colour reconstructed along tree paths from the root -/
def pot {V : Type*} [DecidableEq V] (r : V) (par : V → V) (depth : V → ℕ)
    (hpar : ∀ v, v ≠ r → depth (par v) < depth v) (t : V → V → ZMod 3) (v : V) : ZMod 3 :=
  if _h : v = r then 0 else pot r par depth hpar t (par v) + t (par v) v
termination_by depth v
decreasing_by exact hpar v _h

section tension
variable {V : Type*} (r : V) (par : V → V) (depth : V → ℕ)
  (hpar : ∀ v, v ≠ r → depth (par v) < depth v) (t : V → V → ZMod 3) [DecidableEq V]

theorem pot_root : pot r par depth hpar t r = 0 := by rw [pot]; simp

theorem pot_step {v : V} (h : v ≠ r) :
    pot r par depth hpar t v = pot r par depth hpar t (par v) + t (par v) v := by
  rw [pot]; simp [h]

/-- 301.6 Constructive reconstruction: a nowhere-zero tension whose fundamental-cycle condition
holds (pot v − pot u = t u v on every edge) yields the proper colouring `pot`. -/
theorem reconstruct (adj : V → V → Prop) (hnz : ∀ u v, adj u v → t u v ≠ 0)
    (hfund : ∀ u v, adj u v → pot r par depth hpar t v - pot r par depth hpar t u = t u v) :
    ∀ u v, adj u v → pot r par depth hpar t u ≠ pot r par depth hpar t v :=
  fun u v h he => hnz u v h (by rw [← hfund u v h, he, sub_self])

/-- 301.7 Converse: the tension of a colouring reconstructs the colouring (up to the root colour). -/
theorem pot_of_colouring (c : V → ZMod 3) :
    ∀ v, pot r par depth hpar (fun u v => c v - c u) v = c v - c r := by
  intro v
  induction hn : depth v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases h : v = r
    · subst h; rw [pot_root]; simp
    · rw [pot_step r par depth hpar _ h, ih (depth (par v)) (hn ▸ hpar v h) (par v) rfl]; ring

theorem tension_of_colouring (adj : V → V → Prop) (c : V → ZMod 3)
    (hc : ∀ u v, adj u v → c u ≠ c v) :
    (∀ u v, adj u v → (fun u v => c v - c u) u v ≠ 0) ∧
    (∀ u v, adj u v → pot r par depth hpar (fun u v => c v - c u) v
      - pot r par depth hpar (fun u v => c v - c u) u = c v - c u) := by
  refine ⟨fun u v h => sub_ne_zero.mpr (Ne.symm (hc u v h)), fun u v _ => ?_⟩
  rw [pot_of_colouring, pot_of_colouring]; ring

/-- sum of the tension along the first k parent steps from v -/
def upSum (k : ℕ) (v : V) : ZMod 3 := ∑ i ∈ Finset.range k, t (par^[i] v) (par^[i + 1] v)

/-- 301.8 Telescoping along the tree (antisymmetric t, root fixed by par). -/
theorem upSum_eq (hroot : par r = r) (hanti : ∀ u v, t v u = - t u v) :
    ∀ k v, upSum par t k v = pot r par depth hpar t (par^[k] v) - pot r par depth hpar t v := by
  intro k v
  induction k with
  | zero => simp [upSum]
  | succ k ih =>
    rw [upSum, Finset.sum_range_succ, ← upSum, ih, Function.iterate_succ_apply']
    by_cases hw : par^[k] v = r
    · rw [hw, hroot]
      have key : ∀ x : ZMod 3, x = -x → x = 0 := by decide
      rw [key _ (hanti r r)]; ring
    · rw [pot_step r par depth hpar t hw, hanti (par (par^[k] v)) (par^[k] v)]; ring

/-- 301.9 Fundamental cycle of a non-tree edge uv with common ancestor a = par^[i] v = par^[j] u:
its tension sum is zero ⇔ the reconstruction condition holds on uv. -/
theorem fund_cycle (hroot : par r = r) (hanti : ∀ u v, t v u = - t u v) (u v : V) (i j : ℕ)
    (hlca : par^[i] v = par^[j] u) :
    t u v + upSum par t i v - upSum par t j u = 0 ↔
      pot r par depth hpar t v - pot r par depth hpar t u = t u v := by
  rw [upSum_eq r par depth hpar t hroot hanti, upSum_eq r par depth hpar t hroot hanti, hlca]
  constructor <;> intro h <;> linear_combination -1 * h

end tension
end PNP001.T301

#print axioms PNP001.T301.winding_domain
#print axioms PNP001.T301.winding6
#print axioms PNP001.T301.five_EO
#print axioms PNP001.T301.overlap2
#print axioms PNP001.T301.overlap_point
#print axioms PNP001.T301.overlap_general
#print axioms PNP001.T301.reconstruct
#print axioms PNP001.T301.tension_of_colouring
#print axioms PNP001.T301.fund_cycle
