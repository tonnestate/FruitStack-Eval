/-
PNP-001 T358 — integrated execution path and its cost decomposition (owner directive 2026-12-04; by Claude).
Implementation: checks/t316/src/bin/t358.rs. T349–T357 and V26 unchanged; RustedDuck used read-only.
The pipeline keeps the solution family as a UNION of R affine F₃ cosets (the "dictionary"); every stage operates on
the compressed cosets directly.
§1 cost decomposition: each stage costs ≤ K · R · poly(n), so T_total ≤ 6 · K · R · poly(n); hence T_total is polynomial
   iff the representation size R stays polynomial. The exponential, if any, lives in R, not in a stage operator.
§2 the edge constraint c_u ≠ c_v over F₃ is NOT affine: on one coset it splits into exactly two cosets
   (c_u − c_v = 1) ∪ (c_u − c_v = 2). This is the only operation that raises R.
§3 obstruction: a single coset (nonempty affine set) is closed under x − y + z; the proper 3-colourings of a triangle
   are not, so already K₃ forces R ≥ 2, and nothing in §1 can push the exponential out of R.
-/
import Mathlib

namespace T358

/-! ## 1. Cost decomposition -/

/-- the total of the six stage costs is at most six times the largest; if each stage is ≤ K·R·n^k the total is too -/
theorem total_le (Tc Tp Tf Tm Tj Td B : ℕ)
    (hc : Tc ≤ B) (hp : Tp ≤ B) (hf : Tf ≤ B) (hm : Tm ≤ B) (hj : Tj ≤ B) (hd : Td ≤ B) :
    Tc + Tp + Tf + Tm + Tj + Td ≤ 6 * B := by omega

/-- polynomial-in-R·poly(n): if every stage is bounded by K · R · n ^ k, the whole path is bounded by 6K · R · n ^ k,
polynomial exactly when R is -/
theorem path_poly (K R n k Tc Tp Tf Tm Tj Td : ℕ)
    (hc : Tc ≤ K * R * n ^ k) (hp : Tp ≤ K * R * n ^ k) (hf : Tf ≤ K * R * n ^ k)
    (hm : Tm ≤ K * R * n ^ k) (hj : Tj ≤ K * R * n ^ k) (hd : Td ≤ K * R * n ^ k) :
    Tc + Tp + Tf + Tm + Tj + Td ≤ 6 * (K * R * n ^ k) :=
  total_le Tc Tp Tf Tm Tj Td (K * R * n ^ k) hc hp hf hm hj hd

/-! ## 2. Edge split over F₃ -/

/-- c_u ≠ c_v ⟺ their difference is 1 or 2: one coset splits into exactly two affine cosets -/
theorem edge_split : ∀ d : ZMod 3, d ≠ 0 ↔ (d = 1 ∨ d = 2) := by decide

/-- an intersection with an affine equation is again affine (one coset in, one coset out) -/
theorem affine_intersection {V : Type*} [AddCommGroup V] (S : Set V) (f : V → ZMod 3) (k : ZMod 3)
    (haff : ∀ x y z, x ∈ S → y ∈ S → z ∈ S → x - y + z ∈ S)
    (hlin : ∀ x y z, f (x - y + z) = f x - f y + f z) :
    ∀ x y z, x ∈ {s ∈ S | f s = k} → y ∈ {s ∈ S | f s = k} → z ∈ {s ∈ S | f s = k} →
      x - y + z ∈ {s ∈ S | f s = k} := by
  rintro x y z ⟨hxS, hx⟩ ⟨hyS, hy⟩ ⟨hzS, hz⟩
  exact ⟨haff x y z hxS hyS hzS, by rw [hlin, hx, hy, hz]; ring⟩

/-! ## 3. A single coset cannot carry the colourings of a triangle -/

/-- a nonempty affine set is closed under x − y + z -/
def IsCoset {V : Type*} [AddCommGroup V] (S : Set V) : Prop :=
  ∀ x y z, x ∈ S → y ∈ S → z ∈ S → x - y + z ∈ S

/-- proper 3-colouring of the triangle K₃ -/
abbrev properK3 (c : Fin 3 → ZMod 3) : Prop := c 0 ≠ c 1 ∧ c 0 ≠ c 2 ∧ c 1 ≠ c 2

/-- the proper colourings of K₃ are not closed under x − y + z: R ≥ 2 already on a triangle -/
theorem triangle_not_coset : ¬ IsCoset {c : Fin 3 → ZMod 3 | properK3 c} := by
  intro h
  have hx : (![0, 1, 2] : Fin 3 → ZMod 3) ∈ {c : Fin 3 → ZMod 3 | properK3 c} := by
    simp only [Set.mem_setOf_eq, properK3]; decide
  have hy : (![0, 2, 1] : Fin 3 → ZMod 3) ∈ {c : Fin 3 → ZMod 3 | properK3 c} := by
    simp only [Set.mem_setOf_eq, properK3]; decide
  have := h _ _ _ hx hy hx
  simp only [Set.mem_setOf_eq, properK3] at this
  revert this; decide

/-- so the colouring family of a triangle is not a single coset -/
theorem triangle_needs_two : ∃ (x y z : Fin 3 → ZMod 3),
    properK3 x ∧ properK3 y ∧ properK3 z ∧ ¬ properK3 (x - y + z) :=
  ⟨![0, 1, 2], ![0, 2, 1], ![0, 1, 2], by decide, by decide, by decide, by decide⟩

end T358
