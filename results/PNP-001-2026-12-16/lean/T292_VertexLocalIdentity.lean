import Mathlib

/-!
# PNP-001 · T292 — Vertex local identity for the T291 certificate on T290 gadgets
(Claude, 2026-12-04, owner directive "Constructive Global Field Compensation", item 4)

Provenance: T290 (`lean/T290_FunctionalExactOneGadgets.lean`, relation gadget `System`),
T291 (`lean/T291_GlobalCharacterCompensation.lean`, `edge_local`, `tseitin_certificate`).
Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged.

Setting: one vertex gadget. The selectors `s c` range over the tuples `c : κ → Fin 3` of the vertex
relation (index type `ι`, tuple map `tup`). Hypotheses are the derived gadget relations
* `hid`  : `s c² = s c` (Boolean axiom),
* `horth`: `s c · s d = 0` for `c ≠ d`,
* `hsum` : `Σ_c s c = 1`,
* `ha`   : `a e v + Σ_{c : c_e ≠ v} s c = 1` (the T290 constraint for coordinate e, value v).
All statements hold in an arbitrary commutative ring, so applied in the quotient
`MvPolynomial / ⟨gadget relations⟩` they are ideal-membership certificates. The proofs are inductions
over the incident edges; the multipliers are explicit (`mul_orth`: |ι|² products per factor).

Kernel-checked:
* 292.1 `mul_orth`, `prod_orth`: products of selector-linear forms collapse coordinate-wise.
* 292.2 `a_eq`: `a e v = Σ_{c_e = v} s c` (linear: uses `ha` and `hsum` only).
* 292.3 `R_eq`: `a e 0 + ω a e 1 + ω² a e 2 = Σ_c ω^{c_e} s c`.
* 292.4 `vertex_local`: if every tuple of the relation satisfies `Σ_e u_e(c) ≡ b (mod 3)`, then
  `∏_e (Σ_c ω^{u_e c} s c) = ω^b`; `sq_form` gives the R_e² factors (u = 2·c_e).
* 292.5 `vertex_P`: `P_v := ∏_{e∈E⁺} R_e · ∏_{e∈E⁻} R_e² = ω^{b_v}` for the Tseitin-mod-3 vertex relation.

Not covered here (stated in theory/T291): deriving `horth`, `hsum`, `ha` from the width-3 split
clauses of T290 (290.3). That derivation is on the constantly many variables of one vertex gadget.
No claim about P vs NP.
-/

namespace PNP001.T292

open Finset

variable {A : Type*} [CommRing A] {ι : Type*} [Fintype ι]
variable (s : ι → A) (hid : ∀ c, s c * s c = s c) (horth : ∀ c d, c ≠ d → s c * s d = 0)
include hid horth

/-! ## 292.1 Orthogonal selector products -/
theorem mul_orth [DecidableEq ι] (x y : ι → A) :
    (∑ c, x c * s c) * (∑ d, y d * s d) = ∑ c, x c * y c * s c := by
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl (fun c _ => ?_)
  rw [Finset.sum_eq_single c]
  · rw [show x c * s c * (y c * s c) = x c * y c * (s c * s c) by ring, hid]
  · intro d _ hdc
    rw [show x c * s c * (y d * s d) = x c * y d * (s c * s d) by ring, horth c d (Ne.symm hdc),
      mul_zero]
  · intro h; exact absurd (Finset.mem_univ c) h

theorem prod_orth [DecidableEq ι] (hsum : ∑ c, s c = 1) {κ : Type*} [DecidableEq κ] (E : Finset κ)
    (f : κ → ι → A) : ∏ e ∈ E, (∑ c, f e c * s c) = ∑ c, (∏ e ∈ E, f e c) * s c := by
  induction E using Finset.induction_on with
  | empty => simp [hsum]
  | insert e E he ih =>
    rw [Finset.prod_insert he, ih, mul_orth s hid horth]
    simp [Finset.prod_insert he, mul_assoc]

/-! ## 292.2 / 292.3 one-hot variables are selector sums -/
omit hid horth in
theorem a_eq {κ : Type*} (hsum : ∑ c, s c = 1) (tup : ι → κ → Fin 3) (a : κ → Fin 3 → A) (e : κ)
    (v : Fin 3) (ha : a e v + ∑ c ∈ univ.filter (fun c => tup c e ≠ v), s c = 1) :
    a e v = ∑ c ∈ univ.filter (fun c => tup c e = v), s c := by
  have h := Finset.sum_filter_add_sum_filter_not univ (fun c => tup c e = v) s
  rw [hsum] at h
  linear_combination ha - h

omit hid horth in
theorem R_eq {κ : Type*} (ω : A) (tup : ι → κ → Fin 3) (a : κ → Fin 3 → A) (e : κ)
    (ha : ∀ v, a e v = ∑ c ∈ univ.filter (fun c => tup c e = v), s c) :
    a e 0 + ω * a e 1 + ω ^ 2 * a e 2 = ∑ c, ω ^ ((tup c e : ℕ)) * s c := by
  have key : ∀ c : ι, ω ^ ((tup c e : ℕ)) * s c =
      ∑ v : Fin 3, if tup c e = v then ω ^ (v : ℕ) * s c else 0 := by
    intro c; rw [Finset.sum_ite_eq]; simp
  rw [Finset.sum_congr rfl (fun c _ => key c), Finset.sum_comm]
  simp only [Fin.sum_univ_three, ← Finset.sum_filter, ha]
  simp [Finset.mul_sum]

/-! ## 292.4 the vertex identity -/
omit hid horth in
theorem pow_mod3 (ω : A) (h3 : ω ^ 3 = 1) (n : ℕ) : ω ^ n = ω ^ (n % 3) := by
  conv_lhs => rw [← Nat.div_add_mod n 3, pow_add, pow_mul, h3, one_pow, one_mul]

theorem vertex_local [DecidableEq ι] (hsum : ∑ c, s c = 1) {κ : Type*} [DecidableEq κ] (E : Finset κ) (ω : A)
    (h3 : ω ^ 3 = 1) (u : κ → ι → ℕ) (b : ℕ) (hrel : ∀ c, (∑ e ∈ E, u e c) % 3 = b % 3) :
    ∏ e ∈ E, (∑ c, ω ^ (u e c) * s c) = ω ^ b := by
  rw [prod_orth s hid horth hsum E (fun e c => ω ^ (u e c))]
  simp_rw [Finset.prod_pow_eq_pow_sum]
  have : ∀ c, ω ^ (∑ e ∈ E, u e c) = ω ^ b := fun c => by
    rw [pow_mod3 ω h3, hrel c, ← pow_mod3 ω h3]
  simp_rw [this, ← Finset.mul_sum, hsum, mul_one]

theorem sq_form [DecidableEq ι] (m : ι → ℕ) (ω : A) :
    (∑ c, ω ^ (m c) * s c) ^ 2 = ∑ c, ω ^ (2 * m c) * s c := by
  rw [sq, mul_orth s hid horth]
  refine Finset.sum_congr rfl (fun c _ => ?_)
  rw [two_mul, pow_add]

/-! ## 292.5 Tseitin-mod-3 vertex: heads contribute R_e, tails R_e² -/
theorem vertex_P [DecidableEq ι] (hsum : ∑ c, s c = 1) {κ : Type*} [DecidableEq κ] (Ein Eout : Finset κ)
    (hdisj : Disjoint Ein Eout) (ω : A) (h3 : ω ^ 3 = 1) (tup : ι → κ → Fin 3) (b : ℕ)
    (hrel : ∀ c, (∑ e ∈ Ein, (tup c e : ℕ) + ∑ e ∈ Eout, 2 * (tup c e : ℕ)) % 3 = b % 3) :
    (∏ e ∈ Ein, (∑ c, ω ^ ((tup c e : ℕ)) * s c)) *
      (∏ e ∈ Eout, (∑ c, ω ^ ((tup c e : ℕ)) * s c) ^ 2) = ω ^ b := by
  simp_rw [sq_form s hid horth]
  let u : κ → ι → ℕ := fun e c => if e ∈ Ein then (tup c e : ℕ) else 2 * (tup c e : ℕ)
  have hin : ∏ e ∈ Ein, (∑ c, ω ^ ((tup c e : ℕ)) * s c) = ∏ e ∈ Ein, (∑ c, ω ^ (u e c) * s c) :=
    Finset.prod_congr rfl (fun e he => by simp [u, he])
  have hout : ∏ e ∈ Eout, (∑ c, ω ^ (2 * (tup c e : ℕ)) * s c) =
      ∏ e ∈ Eout, (∑ c, ω ^ (u e c) * s c) :=
    Finset.prod_congr rfl (fun e he => by simp [u, Finset.disjoint_right.mp hdisj he])
  rw [hin, hout, ← Finset.prod_union hdisj]
  apply vertex_local s hid horth hsum _ ω h3 u b
  intro c
  rw [Finset.sum_union hdisj]
  have h1 : ∑ e ∈ Ein, u e c = ∑ e ∈ Ein, (tup c e : ℕ) :=
    Finset.sum_congr rfl (fun e he => by simp [u, he])
  have h2 : ∑ e ∈ Eout, u e c = ∑ e ∈ Eout, 2 * (tup c e : ℕ) :=
    Finset.sum_congr rfl (fun e he => by simp [u, Finset.disjoint_right.mp hdisj he])
  rw [h1, h2]; exact hrel c

end PNP001.T292

#print axioms PNP001.T292.mul_orth
#print axioms PNP001.T292.prod_orth
#print axioms PNP001.T292.a_eq
#print axioms PNP001.T292.R_eq
#print axioms PNP001.T292.vertex_local
#print axioms PNP001.T292.sq_form
#print axioms PNP001.T292.vertex_P
