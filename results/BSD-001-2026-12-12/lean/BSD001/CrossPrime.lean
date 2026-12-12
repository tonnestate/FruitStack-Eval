import Mathlib

/-! INF-9 (Evolutionary coloured hypergraph): cross-prime coupling dichotomy.
* `int_budget`: a nonzero integer divisible by every prime of a finite set P has
  `∏ P ≤ |x|` (archimedean coupling: the only cross-prime budget of an integral node).
* `torsion_pattern`: in `ZMod g`, every pattern of vanishing over the primes dividing g
  is realised by the explicit element `∏ P` (a torsion-valued node carries no budget).
* `reduction_local`: any polynomial operator commutes with reduction mod p, so its
  output mod p depends only on the input mod p (per-prime locality of ring operators). -/

namespace BSD001

theorem int_budget (P : Finset ℕ) (hP : ∀ p ∈ P, p.Prime) (x : ℤ) (hx : x ≠ 0)
    (hd : ∀ p ∈ P, (p : ℤ) ∣ x) : (∏ p ∈ P, p : ℕ) ≤ x.natAbs := by
  have hdiv : (∏ p ∈ P, p : ℕ) ∣ x.natAbs :=
    Finset.prod_primes_dvd _ (fun p hp => (hP p hp).prime)
      (fun p hp => Int.natCast_dvd.mp (hd p hp))
  exact Nat.le_of_dvd (Int.natAbs_pos.mpr hx) hdiv

theorem torsion_pattern (g : ℕ) (P : Finset ℕ) (hP : ∀ p ∈ P, p.Prime)
    (q : ℕ) (hq : q.Prime) (_hqg : q ∣ g) :
    ((∏ p ∈ P, p : ℕ) : ZMod q) = 0 ↔ q ∈ P := by
  rw [ZMod.natCast_eq_zero_iff]
  constructor
  · intro h
    obtain ⟨p, hp, hqp⟩ := (Prime.dvd_finsetProd_iff hq.prime _).mp h
    rwa [(Nat.prime_dvd_prime_iff_eq hq (hP p hp)).mp hqp]
  · intro h
    exact Finset.dvd_prod_of_mem _ h

theorem reduction_local (p : ℕ) (f : Polynomial ℤ) (x y : ℤ)
    (h : (x : ZMod p) = y) : ((f.eval x : ℤ) : ZMod p) = (f.eval y : ℤ) := by
  rw [ZMod.intCast_eq_intCast_iff_dvd_sub] at h ⊢
  exact dvd_trans h (by simpa using Polynomial.sub_dvd_eval_sub y x f)

end BSD001
