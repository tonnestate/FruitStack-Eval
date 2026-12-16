import Mathlib.Tactic

/-! PNP-001 T130 (TEOSC), Lean items 1-5 and 11-13 (owner sec. 22).
Items 1-5 (Exact-One, NOR identity, completeness identities, relational gadget, unique extension): L5, by finite check.
Items 11-13 (deterministic continuation, search injectivity, interval transfer): abstract streaming model, L5 for the
statements as given. The interval bound Q_I + S >= l is CONDITIONAL here: the affine-restriction (fibre) lemma of sec. 12
enters as the hypothesis `hfibre`; the fibre lemma itself is formalized in TEOSCAffine.lean (`fibre_bound`, L3),
and `interval_bound_prog` there replaces `hfibre` by the program hypothesis `hprog` (see theory/T130). -/

namespace PNP001.TEOSC

/-- Exact-One over the integers, values in {0,1}. -/
def E (a b c : Bool) : Bool := decide (a.toNat + b.toNat + c.toNat = 1)
def G (a b : Bool) : Bool := E a b true

theorem G_eq_nor : ∀ a b, G a b = !(a || b) := by decide
theorem G_anf : ∀ a b, G a b = xor (xor (xor true a) b) (a && b) := by decide
theorem not_via_G : ∀ a, G a a = !a := by decide
theorem or_via_G : ∀ a b, G (G a b) (G a b) = (a || b) := by decide
theorem and_via_G : ∀ a b, G (G a a) (G b b) = (a && b) := by decide
theorem xor_via_G : ∀ a b, G (G a b) (G (G a a) (G b b)) = xor a b := by decide

/-- The relational gadget of sec. 3 (complements written as negations). -/
def gadget (a b p00 p01 p10 p11 h : Bool) : Prop :=
  E p00 p01 h = true ∧ E p10 p11 (!h) = true ∧ E p10 p11 (!a) = true ∧ E p01 p11 (!b) = true

instance (a b p00 p01 p10 p11 h : Bool) : Decidable (gadget a b p00 p01 p10 p11 h) := by
  unfold gadget; infer_instance

/-- Existence, uniqueness and correctness: the unique extension is p_{ab} one-hot, with AND = p11 and NOR = p00. -/
theorem gadget_unique : ∀ a b p00 p01 p10 p11 h,
    gadget a b p00 p01 p10 p11 h ↔
      (p00 = (!a && !b) ∧ p01 = (!a && b) ∧ p10 = (a && !b) ∧ p11 = (a && b) ∧ h = a) := by decide

/-! Abstract one-pass streamer: state type σ, update U t q b, input T : ℕ → Bool. -/
variable {σ : Type}

def run (U : ℕ → σ → Bool → σ) (q0 : σ) (T : ℕ → Bool) : ℕ → σ
  | 0 => q0
  | t + 1 => U t (run U q0 T t) (T t)

/-- Item 11: deterministic continuation. If T and T' agree from position a on and the states at a agree,
then all later states agree. -/
theorem continuation (U : ℕ → σ → Bool → σ) (q0 : σ) (T T' : ℕ → Bool) (a : ℕ)
    (hstate : run U q0 T a = run U q0 T' a) (hagree : ∀ i, a ≤ i → T i = T' i) :
    ∀ t, a ≤ t → run U q0 T t = run U q0 T' t := by
  intro t ht
  induction t with
  | zero => have : a = 0 := by omega
            subst this; exact hstate
  | succ t ih =>
    rcases Nat.lt_or_ge t a with h | h
    · have : a = t + 1 := by omega
      subst this; exact hstate
    · simp only [run]; rw [ih h, hagree t h]

/-- Item 12: search injectivity. Output decoder D; a YES input T must get a circuit c with tt(c) = T on [0,N);
the output for T' must be a circuit for T' or NO. If T, T' differ in [0,N) and reach the same final state,
the streamer is wrong on T'. Circuits are abstract: `tt c i`. -/
theorem search_injective {Circ : Type} (U : ℕ → σ → Bool → σ) (q0 : σ) (D : σ → Option Circ)
    (tt : Circ → ℕ → Bool) (N : ℕ) (T T' : ℕ → Bool)
    (hyes : ∃ c, D (run U q0 T N) = some c ∧ ∀ i < N, tt c i = T i)
    (hcorr' : ∀ c, D (run U q0 T' N) = some c → ∀ i < N, tt c i = T' i)
    (hdiff : ∃ i < N, T i ≠ T' i) (hsame : run U q0 T N = run U q0 T' N) : False := by
  obtain ⟨c, hc, hct⟩ := hyes
  obtain ⟨i, hi, hne⟩ := hdiff
  have := hcorr' c (hsame ▸ hc) i hi
  exact hne ((hct i hi).symm.trans this)

/-- Item 13 (conditional): if the fibre lemma provides, for an interval [a, a+l) with Q_I + S < l, a second input T'
that agrees with T outside the interval, differs inside it, and reaches the same state at a+l, then a correct
search streamer cannot exist. Contrapositive form: correctness forces Q_I + S >= l. -/
theorem interval_bound {Circ : Type} (U : ℕ → σ → Bool → σ) (q0 : σ) (D : σ → Option Circ)
    (tt : Circ → ℕ → Bool) (N a l QI S : ℕ) (hN : a + l ≤ N) (T : ℕ → Bool)
    (hyes : ∃ c, D (run U q0 T N) = some c ∧ ∀ i < N, tt c i = T i)
    (hcorrect : ∀ T' : ℕ → Bool, ∀ c, D (run U q0 T' N) = some c → ∀ i < N, tt c i = T' i)
    (hfibre : QI + S < l → ∃ T' : ℕ → Bool, (∀ i, (i < a ∨ a + l ≤ i) → T i = T' i) ∧
      (∃ i, a ≤ i ∧ i < a + l ∧ T i ≠ T' i) ∧ run U q0 T (a + l) = run U q0 T' (a + l)) :
    l ≤ QI + S := by
  by_contra hlt; push Not at hlt
  obtain ⟨T', hout, ⟨i, hi1, hi2, hne⟩, hst⟩ := hfibre hlt
  have hfin := continuation U q0 T T' (a + l) hst (fun j hj => hout j (Or.inr hj)) N hN
  exact search_injective U q0 D tt N T T' hyes (hcorrect T') ⟨i, by omega, hne⟩ hfin

end PNP001.TEOSC

#print axioms PNP001.TEOSC.G_eq_nor
#print axioms PNP001.TEOSC.xor_via_G
#print axioms PNP001.TEOSC.gadget_unique
#print axioms PNP001.TEOSC.continuation
#print axioms PNP001.TEOSC.search_injective
#print axioms PNP001.TEOSC.interval_bound
