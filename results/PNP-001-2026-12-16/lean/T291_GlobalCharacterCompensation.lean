import Mathlib

/-!
# PNP-001 · T291 — Constructive global character compensation (Claude, 2026-12-04, owner directive
"Constructive Global Field Compensation")

Provenance
* Mechanism (owner, 2026-12-04): over 𝔽₄ = 𝔽₂[ω], encode an edge state as `R_e = ω^{s_e}`, set
  `P_v = ∏_{e∈E⁺(v)} R_e ∏_{e∈E⁻(v)} R_e²`, multiply globally (`∏_v P_v = ∏_e R_e³ = 1`) and
  telescope `∏A − ∏B = Σ_i (A_i − B_i) ∏_{j<i} A_j ∏_{j>i} B_j` with shared prefix/suffix products.
* Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged. T290 gadgets:
  `lean/T290_FunctionalExactOneGadgets.lean`.

Kernel-checked here:
* 291.1 `tel_spec`, `tel_ops`, `mults_spec` (`mcert`): telescoping as a straight-line recursion with shared
  suffix products (5 ring operations per factor), and the explicit multipliers in Nullstellensatz form.
* 291.2 `prod_P`, `P_incident`, `incidence_count`: the global identity `∏_v P_v = ∏_e R_e³`; each P_v
  is a product over its incident edges only, and the incidences total 2m.
* 291.3 `tseitin_certificate`, `tseitin_unsat`: `ω^{Σb} − 1 = C_edges − C_vertices`, with both terms
  telescoping certificates. Over a field with `ω³ = 1`, `ω ≠ 1` and `Σ b ≢ 0 (mod 3)` the system is
  unsatisfiable, and `1 = (ω^{Σb} − 1)⁻¹ (C_edges − C_vertices)`.
* 291.4 `f4_mul`: 𝔽₄ multiplication in the basis (1, ω) over 𝔽₂ costs 4 multiplications and 3
  additions in characteristic 2.
* 291.5 `edge_local`: the local identity linking the T290 one-hot gadget to the character variable:
  `R³ − 1 = L + q + Σ_k B_k (a_k² − a_k)` with `R = a₀ + ω a₁ + ω² a₂`, `L = 1 + a₀ + a₁ + a₂`,
  `q = a₀a₁ + a₀a₂ + a₁a₂` (the XOR/carry pair of ALG-BIT-001).
* 291.6 `character_relaxation_sat`, `G10_integer_witness`, `F16_integer_witness`: the limit of the
  mechanism on arbitrary Exact-One instances. If `A x = 1` has an integer solution, then every abelian
  character assignment `R_i = ζ^{x_i}` satisfies all clause-character axioms `∏_{i∈c} R_i = ζ`, so
  no certificate from them exists. G10 and F16 (proofbook seq 3726, 3778) have integer solutions.
No claim about P vs NP.
-/

namespace PNP001.T291

/-! ## 291.1 Telescoping with shared suffix products -/
section Tele
variable {K : Type*} [CommRing K]

/-- returns (certificate value, ∏ A, ∏ B, number of ring operations) -/
def tel : List (K × K) → K × K × K × ℕ
  | [] => (0, 1, 1, 0)
  | (a, b) :: r =>
    let x := tel r
    ((a - b) * x.2.2.1 + a * x.1, a * x.2.1, b * x.2.2.1, x.2.2.2 + 5)

theorem tel_spec (l : List (K × K)) :
    (tel l).1 = (l.map Prod.fst).prod - (l.map Prod.snd).prod ∧
    (tel l).2.1 = (l.map Prod.fst).prod ∧ (tel l).2.2.1 = (l.map Prod.snd).prod := by
  induction l with
  | nil => simp [tel]
  | cons p r ih =>
    obtain ⟨a, b⟩ := p
    obtain ⟨h1, h2, h3⟩ := ih
    simp only [tel, List.map_cons, List.prod_cons, h1, h2, h3]
    exact ⟨by ring, trivial, trivial⟩

theorem tel_ops (l : List (K × K)) : (tel l).2.2.2 = 5 * l.length := by
  induction l with
  | nil => simp [tel]
  | cons p r ih => obtain ⟨a, b⟩ := p; simp [tel, ih]; ring

/-- Nullstellensatz form Σ_i m_i (A_i − B_i), m_i = (∏_{j<i} A_j)(∏_{j>i} B_j) -/
def mcert : List (K × K) → K
  | [] => 0
  | (a, b) :: r => (r.map Prod.snd).prod * (a - b) + a * mcert r

theorem mults_spec (l : List (K × K)) :
    mcert l = (l.map Prod.fst).prod - (l.map Prod.snd).prod := by
  induction l with
  | nil => simp [mcert]
  | cons p r ih => obtain ⟨a, b⟩ := p; simp only [mcert, ih, List.map_cons, List.prod_cons]; ring
end Tele

/-! ## 291.2 The global product over a directed multigraph (vertices Fin n, edges Fin m) -/
section Graph
variable {K : Type*} [CommRing K] {n m : ℕ} (h t : Fin m → Fin n)

/-- `P_v`: edges with head `v` enter with `R_e`, edges with tail `v` with `R_e²` -/
def P (R : Fin m → K) (v : Fin n) : K :=
  ∏ e, (if h e = v then R e else 1) * (if t e = v then R e ^ 2 else 1)

theorem prod_P (R : Fin m → K) : ∏ v, P h t R v = ∏ e, R e ^ 3 := by
  unfold P
  rw [Finset.prod_comm]
  refine Finset.prod_congr rfl fun e _ => ?_
  rw [Finset.prod_mul_distrib, Finset.prod_ite_eq, Finset.prod_ite_eq]
  simp only [Finset.mem_univ, ite_true]; ring

theorem P_incident (R : Fin m → K) (v : Fin n) :
    P h t R v = (∏ e ∈ Finset.univ.filter (fun e => h e = v), R e) *
      ∏ e ∈ Finset.univ.filter (fun e => t e = v), R e ^ 2 := by
  unfold P; rw [Finset.prod_mul_distrib, Finset.prod_filter, Finset.prod_filter]

/-- computing all P_v from their incident edges uses 2m factors in total -/
theorem incidence_count :
    ∑ v : Fin n, ((Finset.univ.filter (fun e => h e = v)).card +
      (Finset.univ.filter (fun e => t e = v)).card) = 2 * m := by
  rw [Finset.sum_add_distrib]
  have k : ∀ f : Fin m → Fin n, ∑ v : Fin n, (Finset.univ.filter (fun e => f e = v)).card = m := by
    intro f
    rw [← Finset.card_eq_sum_card_fiberwise (fun e _ => Finset.mem_univ (f e))]
    simp
  rw [k h, k t]; ring

/-! ## 291.3 The certificate and unsatisfiability -/
theorem pow_ne_one_of_mod {F : Type*} [Field F] (ω : F) (h3 : ω ^ 3 = 1) (h1 : ω ≠ 1) (k : ℕ)
    (hk : k % 3 ≠ 0) : ω ^ k ≠ 1 := by
  intro hk1
  have hm : ω ^ (k % 3) = 1 := by
    rw [← Nat.mod_add_div k 3, pow_add, pow_mul, h3, one_pow, mul_one] at hk1; exact hk1
  have hω0 : ω ≠ 0 := by rintro rfl; simp at h3
  obtain hr | hr | hr : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega
  · exact hk hr
  · rw [hr, pow_one] at hm; exact h1 hm
  · rw [hr] at hm
    apply h1
    have e : ω = ω ^ 3 * (ω ^ 2)⁻¹ := by field_simp
    rw [e, h3, hm]; simp

theorem tseitin_certificate (R : Fin m → K) (ω : K) (b : Fin n → ℕ) :
    ω ^ (∑ v, b v) - 1 =
      (tel (List.ofFn fun e => (R e ^ 3, (1 : K)))).1 -
      (tel (List.ofFn fun v => (P h t R v, ω ^ b v))).1 := by
  rw [(tel_spec _).1, (tel_spec _).1]
  simp only [List.map_ofFn, Function.comp_def, List.prod_ofFn]
  rw [← prod_P h t R, Finset.prod_pow_eq_pow_sum]
  simp

theorem tseitin_unsat {F : Type*} [Field F] (ω : F) (h3 : ω ^ 3 = 1) (h1 : ω ≠ 1)
    (b : Fin n → ℕ) (hb : (∑ v, b v) % 3 ≠ 0) (hn : 0 < n) :
    ¬ ∃ R : Fin m → F, ∀ v, P h t R v = ω ^ b v ∧ ∀ e, R e ^ 3 = 1 := by
  rintro ⟨R, hR⟩
  apply pow_ne_one_of_mod ω h3 h1 _ hb
  have e1 : ∏ v, P h t R v = ∏ v, ω ^ b v := Finset.prod_congr rfl fun v _ => (hR v).1
  rw [prod_P, Finset.prod_pow_eq_pow_sum] at e1
  rw [← e1]
  exact Finset.prod_eq_one fun e _ => (hR ⟨0, hn⟩).2 e

/-- the Nullstellensatz certificate over a field: 1 = c⁻¹ (C_edges − C_vertices), as a polynomial
identity in the edge variables (instantiate `F`-valued `R` by the variables of `MvPolynomial`) -/
theorem tseitin_one {F : Type*} [Field F] (ω : F) (h3 : ω ^ 3 = 1) (h1 : ω ≠ 1)
    (b : Fin n → ℕ) (hb : (∑ v, b v) % 3 ≠ 0) {A : Type*} [CommRing A] [Algebra F A]
    (R : Fin m → A) :
    (ω ^ (∑ v, b v) - 1) ≠ 0 ∧
    1 = algebraMap F A (ω ^ (∑ v, b v) - 1)⁻¹ *
      ((tel (List.ofFn fun e => (R e ^ 3, (1 : A)))).1 -
       (tel (List.ofFn fun v => (P h t R v, algebraMap F A ω ^ b v))).1) := by
  have hc : ω ^ (∑ v, b v) - 1 ≠ 0 := fun h0 => pow_ne_one_of_mod ω h3 h1 _ hb (sub_eq_zero.mp h0)
  refine ⟨hc, ?_⟩
  rw [← tseitin_certificate h t R (algebraMap F A ω) b, ← map_pow, ← map_one (algebraMap F A),
    ← map_sub, ← map_mul, inv_mul_cancel₀ hc, map_one]
end Graph

/-! ## 291.4 𝔽₄ arithmetic over 𝔽₂ in the basis (1, ω) -/
theorem f4_mul {K : Type*} [CommRing K] (ω : K) (h2 : (2 : K) = 0) (hω : ω ^ 2 + ω + 1 = 0)
    (a0 a1 b0 b1 : K) :
    (a0 + a1 * ω) * (b0 + b1 * ω) = (a0 * b0 + a1 * b1) + (a0 * b1 + a1 * b0 + a1 * b1) * ω := by
  linear_combination (a1 * b1) * hω - (a1 * b1 * (ω + 1)) * h2

/-! ## 291.5 Local edge identity: T290 one-hot gadget ↔ character variable -/
theorem edge_local {K : Type*} [CommRing K] (ω : K) (h2 : (2 : K) = 0) (hω : ω ^ 2 + ω + 1 = 0)
    (a b c : K) :
    (a + ω * b + ω ^ 2 * c) ^ 3 - 1 =
      (1 + a + b + c) + (a * b + a * c + b * c) +
      (a + 1 + ω * b + ω ^ 2 * c) * (a ^ 2 - a) + (b + 1 + ω ^ 2 * a + ω * c) * (b ^ 2 - b) +
      (c + 1 + ω * a + ω ^ 2 * b) * (c ^ 2 - c) := by
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h1 : ω ^ 2 + ω = 1 := by linear_combination hω - h2
  linear_combination (b ^ 3 + (ω ^ 3 + 1) * c ^ 3 + 3 * ω * a * c ^ 2 + 3 * ω * b ^ 2 * c +
      3 * ω ^ 2 * b * c ^ 2 + 6 * a * b * c) * h3 + (a * b + a * c + b * c) * h1 +
    (ω * a ^ 2 * b + ω ^ 2 * a ^ 2 * c + ω ^ 2 * a * b ^ 2 + ω * a * c ^ 2 + ω * b ^ 2 * c +
      ω ^ 2 * b * c ^ 2 + 3 * a * b * c - 1) * h2

/-! ## 291.6 The limit of abelian character compensation on Exact-One instances -/
theorem character_relaxation_sat {G : Type*} [CommGroup G] (ζ : G) {n k : ℕ}
    (cl : Fin k → Finset (Fin n)) (x : Fin n → ℤ) (hx : ∀ j, ∑ i ∈ cl j, x i = 1) :
    ∀ j, ∏ i ∈ cl j, ζ ^ x i = ζ := by
  intro j
  have : ∀ s : Finset (Fin n), ∏ i ∈ s, ζ ^ x i = ζ ^ (∑ i ∈ s, x i) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih => rw [Finset.prod_insert hi, Finset.sum_insert hi, ih, zpow_add]
  rw [this, hx j, zpow_one]

/-- integer witnesses (found by `checks/t291/zlinear.rs`, Smith normal form; checked here) -/
def G10 : List (List ℕ) := [[0,1,2],[0,3,4],[0,7,8],[1,3,5],[1,4,5],[4,6,8],[5,6,9]]
def xG10 : List ℤ := [1, 1, -1, 0, 0, 0, 1, 0, 0, 0]
def F16 : List (List ℕ) := [[0,1,9],[0,4,15],[1,2,7],[2,9,10],[3,6,9],[3,8,11],[4,9,11],[5,6,14],
  [5,7,9],[9,12,15],[10,12,13]]
def xF16 : List ℤ := [1, -1, -1, -4, 0, -3, 4, 3, 5, 1, 1, 0, 0, 0, 0, 0]

theorem G10_integer_witness : G10.all (fun c => (c.map (fun i => xG10.getD i 0)).sum == 1) = true := by
  decide
theorem F16_integer_witness : F16.all (fun c => (c.map (fun i => xF16.getD i 0)).sum == 1) = true := by
  decide

#print axioms tel_spec
#print axioms tel_ops
#print axioms mults_spec
#print axioms prod_P
#print axioms P_incident
#print axioms incidence_count
#print axioms tseitin_certificate
#print axioms tseitin_unsat
#print axioms tseitin_one
#print axioms f4_mul
#print axioms edge_local
#print axioms character_relaxation_sat
#print axioms G10_integer_witness
#print axioms F16_integer_witness

end PNP001.T291
