import Mathlib

/-!
# PNP-001 · T290 — Functional Positive Exact-One gadgets (Claude, 2026-12-04, owner directive
"Immediate Mathematical Priority")

Provenance
* Baseline: B. Tonn, V26 (https://zenodo.org/records/24747741), unchanged; generator 0x16 = Positive
  Exact-One (V26 Prop. 2.1). XOR/carry encoding of a clause (a,b,c): `L = 1+a+b+c`, `q = ab+ac+bc`
  (ALG-BIT-001, proofbook seq 3686).
* Recovered degree hierarchy in that encoding over GF(2) (proofbook seq 3686, 3726, 3774, 3778, 3849):
  all minimal GF(3)-blind cores on ≤ 9 variables have NS degree 2; G10 (10 variables) NS 3 / PC 2;
  every core on ≤ 10 variables PC ≤ 2; F16 (16 variables) PC = NS = 3 (82-summand degree-3 certificate).

Content (kernel-checked). Every auxiliary variable introduced below is a FUNCTION of the original
variables on all solutions. This is the property needed to transfer refutation degree between
encodings by substitution:
* 290.1 `eo_iff_xorcarry`: a Boolean triple is exactly-one iff `L = 0` and `q = 0` over GF(2).
* 290.2 `const_gadget`: three positive clauses with the unique solution p = 1, q = r = s = 0, giving
  positive access to the constants 0 and 1.
* 290.3 `split_iff`, `split_functional`: an exactly-one constraint of width w + 2 equals width-3
  clauses plus a width-(w+1) clause. The two new variables are determined (y = count of the rest,
  t = 1 - y).
* 290.4 `relation_iff`, `relation_functional`: any finite relation R ⊆ (Fin k → Fin 3) is defined by
  positive exactly-one constraints over one-hot variables a e v and selector variables s c (c ∈ R).
  The selectors are determined: s c = [a encodes c].
No claim about P vs NP. The degree consequences are in theory/T290 (paper proof plus cited theorem,
not kernel-checked).
-/

namespace PNP001.T290

/-- exactly-one of three Boolean values -/
def eo3 (a b c : Bool) : Prop := a.toNat + b.toNat + c.toNat = 1

instance (a b c : Bool) : Decidable (eo3 a b c) := by unfold eo3; infer_instance

/-! ## 290.1 XOR/carry encoding -/
theorem eo_iff_xorcarry (a b c : Bool) :
    eo3 a b c ↔ ((1 + (a.toNat : ZMod 2) + b.toNat + c.toNat = 0) ∧
      ((a.toNat : ZMod 2) * b.toNat + a.toNat * c.toNat + b.toNat * c.toNat = 0)) := by
  cases a <;> cases b <;> cases c <;> decide

/-! ## 290.2 Positive constants -/
theorem const_gadget (p q r s : Bool) :
    (eo3 p q r ∧ eo3 p q s ∧ eo3 p r s) ↔ (p = true ∧ q = false ∧ r = false ∧ s = false) := by
  cases p <;> cases q <;> cases r <;> cases s <;> decide

/-! ## 290.3 Width reduction with functional auxiliaries.
`n` is the number of true literals among the remaining variables of the clause. -/
theorem split_iff (a b : Bool) (n : ℕ) :
    a.toNat + b.toNat + n = 1 ↔
      ∃ y t : Bool, eo3 a b y ∧ eo3 y t false ∧ t.toNat + n = 1 := by
  constructor
  · intro h
    refine ⟨decide (n = 1), decide (n ≠ 1), ?_, ?_, ?_⟩ <;>
      cases a <;> cases b <;> by_cases hn : n = 1 <;> simp_all [eo3] <;> omega
  · rintro ⟨y, t, h1, h2, h3⟩
    cases a <;> cases b <;> cases y <;> cases t <;> simp_all [eo3]

theorem split_functional (a b y t : Bool) (n : ℕ) (h1 : eo3 a b y) (h2 : eo3 y t false)
    (h3 : t.toNat + n = 1) : y.toNat = n ∧ t.toNat = 1 - n := by
  cases a <;> cases b <;> cases y <;> cases t <;> simp_all [eo3]

/-! ## 290.4 Arbitrary finite relations over Fin 3 via one-hot and selector variables. -/
section Relation
variable {k : ℕ} (R : Finset (Fin k → Fin 3))

/-- the positive exactly-one system: one selector is chosen, and for every coordinate e and value v,
`a e v` together with the selectors of tuples whose e-th entry differs from v is exactly-one. -/
def System (a : Fin k → Fin 3 → Bool) (s : (Fin k → Fin 3) → Bool) : Prop :=
  (R.filter (fun c => s c = true)).card = 1 ∧
  ∀ e v, (a e v).toNat + (R.filter (fun c => c e ≠ v ∧ s c = true)).card = 1

/-- `a` is the one-hot encoding of `c` -/
def Encodes (a : Fin k → Fin 3 → Bool) (c : Fin k → Fin 3) : Prop := ∀ e v, a e v = decide (c e = v)

lemma filter_single (s : (Fin k → Fin 3) → Bool) (c : Fin k → Fin 3)
    (hc : R.filter (fun c' => s c' = true) = {c}) (P : (Fin k → Fin 3) → Prop) [DecidablePred P] :
    (R.filter (fun c' => P c' ∧ s c' = true)).card = if P c then 1 else 0 := by
  have : R.filter (fun c' => P c' ∧ s c' = true) = ({c} : Finset _).filter P := by
    rw [← hc]; ext x; simp [Finset.mem_filter]; tauto
  rw [this]; split_ifs with h <;> simp [Finset.filter_singleton, h]

theorem relation_iff (a : Fin k → Fin 3 → Bool) :
    (∃ s, System R a s) ↔ ∃ c ∈ R, Encodes a c := by
  constructor
  · rintro ⟨s, h1, h2⟩
    obtain ⟨c, hc⟩ := Finset.card_eq_one.mp h1
    have hcR : c ∈ R := by
      have : c ∈ R.filter (fun c => s c = true) := by rw [hc]; exact Finset.mem_singleton_self c
      exact (Finset.mem_filter.mp this).1
    refine ⟨c, hcR, fun e v => ?_⟩
    have h := h2 e v
    rw [filter_single R s c hc (fun c' => c' e ≠ v)] at h
    by_cases hv : c e = v <;> cases hav : a e v <;> simp_all
  · rintro ⟨c, hcR, hc⟩
    refine ⟨fun c' => decide (c' = c), ?_, fun e v => ?_⟩
    · have : R.filter (fun c' => decide (c' = c) = true) = {c} := by
        ext x; simp only [Finset.mem_filter, decide_eq_true_eq, Finset.mem_singleton]
        constructor
        · exact fun h => h.2
        · rintro rfl; exact ⟨hcR, rfl⟩
      rw [this]; rfl
    · have hs : R.filter (fun c' => decide (c' = c) = true) = {c} := by
        ext x; simp only [Finset.mem_filter, decide_eq_true_eq, Finset.mem_singleton]
        constructor
        · exact fun h => h.2
        · rintro rfl; exact ⟨hcR, rfl⟩
      rw [filter_single R _ c hs (fun c' => c' e ≠ v), hc e v]
      by_cases hv : c e = v <;> simp [hv]

/-- the selectors are determined by `a`: every solution selects exactly the encoded tuple -/
theorem relation_functional (a : Fin k → Fin 3 → Bool) (s : (Fin k → Fin 3) → Bool)
    (h : System R a s) (c : Fin k → Fin 3) (hcR : c ∈ R) (hc : Encodes a c) :
    ∀ c' ∈ R, s c' = decide (c' = c) := by
  obtain ⟨h1, h2⟩ := h
  obtain ⟨d, hd⟩ := Finset.card_eq_one.mp h1
  have hdR : d ∈ R ∧ s d = true := by
    have : d ∈ R.filter (fun c => s c = true) := by rw [hd]; exact Finset.mem_singleton_self d
    exact Finset.mem_filter.mp this
  have hdc : d = c := by
    funext e
    have h := h2 e (c e)
    rw [filter_single R s d hd (fun c' => c' e ≠ c e), hc e (c e)] at h
    by_contra hne; simp [hne] at h
  intro c' hc'
  by_cases hcc : c' = c
  · subst hcc; rw [← hdc]; simp [hdR.2]
  · have : s c' ≠ true := by
      intro hs
      have : c' ∈ R.filter (fun c => s c = true) := Finset.mem_filter.mpr ⟨hc', hs⟩
      rw [hd, Finset.mem_singleton] at this
      exact hcc (this.trans hdc)
    simp [hcc]; simpa using this
end Relation

#print axioms eo_iff_xorcarry
#print axioms const_gadget
#print axioms split_iff
#print axioms split_functional
#print axioms relation_iff
#print axioms relation_functional

end PNP001.T290
