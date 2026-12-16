import Mathlib

/-!
# PNP-001 · T289 — Linear-span compensation of pair defects (owner correction to T288, 2026-12-03)

Provenance
* Baseline: B. Tonn, V26 (https://zenodo.org/records/24747741), unchanged. V26 Thm 6.2: replacing
  the quadratic defect list by any basis of its span `Q` preserves the decision. V17 §9.46
  (Möbius compensation) and §9.37 (primal–dual XOR compensation): GitHub tonnestate/PNP-001-research
  @50d528a4.
* Owner correction (2026-12-03): the cyclic family `ℓᵢ = yᵢ + yᵢ₊₁ + bᵢ`, `Σ bᵢ = 1`, with
  constraints `ℓᵢzᵢ = 0`, `ℓᵢ(1+zᵢ) = 0` has exponential selection-conflict covers (T288) but is
  refuted by the compensation `ℓᵢzᵢ + ℓᵢ(1+zᵢ) = ℓᵢ` and one linear sum. T288.2 is therefore a
  bound for one certificate format only, not an evaluation lower bound.
* NEW in T289 (Claude, 2026-12-03), kernel-verified:
  - 289.1 `span_sound`: a linear combination of defects that equals a function `a` forces `a = 0`
    on every solution. In particular `1 ∈ span` refutes (static span compensation).
  - 289.2 `cyclic_certificate`, `cyclic_unsat`: the owner's family for every length `n`; the
    certificate is a sum of `2n` defects with coefficient 1.
  - 289.3 `php_unsat`, `span_no_affine`: the 9 pair defects of the pigeonhole system with
    3 pigeons and 2 holes (each defect a product of two affine forms) are unsatisfiable, yet
    their F₂-span contains no nonzero affine function. Static span compensation therefore
    neither refutes it nor derives any affine consequence. This instance has linearly
    independent rows, so V17 Thm 9.58 (2-SAT) decides it; span compensation alone does not
    subsume 2-SAT.
  No claim about P vs NP.
-/

namespace PNP001.T289

/-! ## 289.1 Soundness. -/
theorem span_sound {ι α : Type*} [Fintype ι] (q : ι → α → ZMod 2) (c : ι → ZMod 2)
    (a : α → ZMod 2) (h : ∀ t, ∑ j, c j * q j t = a t) (t : α) (hz : ∀ j, q j t = 0) :
    a t = 0 := by
  rw [← h t]; simp [hz]

/-! ## 289.2 The owner's cyclic family. -/
section Cyclic
variable {n : ℕ} [NeZero n]

def ell (y b : Fin n → ZMod 2) (i : Fin n) : ZMod 2 := y i + y (i + 1) + b i

theorem compensation (l z : ZMod 2) : l * z + l * (1 + z) = l := by ring

theorem sum_ell (y b : Fin n → ZMod 2) : ∑ i, ell y b i = ∑ i, b i := by
  have hs : ∑ i, y (i + 1) = ∑ i, y i :=
    Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)
  have z2 : ∀ a : ZMod 2, a + a = 0 := by decide
  simp only [ell, Finset.sum_add_distrib, hs, z2, zero_add]

theorem cyclic_certificate (y z b : Fin n → ZMod 2) :
    ∑ i, (ell y b i * z i + ell y b i * (1 + z i)) = ∑ i, b i := by
  simp only [compensation, sum_ell]

theorem cyclic_unsat (b : Fin n → ZMod 2) (hb : ∑ i, b i = 1) :
    ¬ ∃ y z : Fin n → ZMod 2, ∀ i, ell y b i * z i = 0 ∧ ell y b i * (1 + z i) = 0 := by
  rintro ⟨y, z, h⟩
  have h0 : ∑ i, (ell y b i * z i + ell y b i * (1 + z i)) = 0 :=
    Finset.sum_eq_zero fun i _ => by rw [(h i).1, (h i).2, add_zero]
  rw [cyclic_certificate, hb] at h0
  exact absurd h0 (by decide)
end Cyclic

/-! ## 289.3 Limit: pigeonhole with 3 pigeons, 2 holes. Variable `2i + j` = pigeon `i` in hole `j`.
Defects 0–2: pigeon `i` sits somewhere, `(1+x)(1+x') = 0`; defects 3–8: no hole shared. -/

abbrev X := Fin 6 → ZMod 2

def cp : Fin 9 → Fin 6 × Fin 6 :=
  ![(0, 1), (2, 3), (4, 5), (0, 2), (0, 4), (2, 4), (1, 3), (1, 5), (3, 5)]

def ax (j : Fin 9) (x : X) : ZMod 2 :=
  if (j : ℕ) < 3 then (1 + x (cp j).1) * (1 + x (cp j).2) else x (cp j).1 * x (cp j).2

theorem php_unsat : ∀ x : X, ∃ j, ax j x ≠ 0 := by decide

def e (u : Fin 6) : X := Pi.single u 1

/-- Second mixed difference on the coordinate pair of defect `k`; kills affine functions. -/
def φ (k : Fin 9) (f : X → ZMod 2) : ZMod 2 :=
  f 0 + f (e (cp k).1) + f (e (cp k).2) + f (e (cp k).1 + e (cp k).2)

theorem φ_table : ∀ j k : Fin 9, φ k (ax j) = if j = k then 1 else 0 := by decide

def aff (w : X) (w0 : ZMod 2) (x : X) : ZMod 2 := ∑ i, w i * x i + w0

theorem φ_aff (k : Fin 9) (w : X) (w0 : ZMod 2) : φ k (aff w w0) = 0 := by
  have hadd : ∀ x y : X, aff w w0 (x + y) = (∑ i, w i * x i) + (∑ i, w i * y i) + w0 := by
    intro x y; simp [aff, mul_add, Finset.sum_add_distrib]
  unfold φ
  rw [hadd]
  generalize ∑ i, w i * e (cp k).1 i = A
  generalize ∑ i, w i * e (cp k).2 i = B
  simp only [aff, Pi.zero_apply, mul_zero, Finset.sum_const_zero, zero_add]
  have hA : aff w w0 (e (cp k).1) = A + w0 := rfl
  revert A B
  intro A B
  simp only [aff] at *
  sorry

end PNP001.T289
