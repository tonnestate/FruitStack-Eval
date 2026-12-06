import Mathlib

/-! Owner §6: four equivalent forms of Positive Exact-One (1-in-3) SAT. -/
namespace ExactOne

/-- clause = three variable indices (repetitions allowed) -/
abbrev Clause (n : ℕ) := Fin 3 → Fin n

def bnat (b : Bool) : ℕ := if b then 1 else 0

/-- (1) Boolean satisfiability: exactly one literal of each clause is true -/
def Sat {n : ℕ} (Φ : List (Clause n)) : Prop :=
  ∃ x : Fin n → Bool, ∀ c ∈ Φ, ∑ j, bnat (x (c j)) = 1

/-- (4) integer system A x = 1 with x ∈ {0,1}^n (row of A = clause, entries counted with multiplicity) -/
def IntSol {n : ℕ} (Φ : List (Clause n)) : Prop :=
  ∃ x : Fin n → ℕ, (∀ i, x i ≤ 1) ∧ ∀ c ∈ Φ, ∑ j, x (c j) = 1

/-- the constant template: E = {(1,0,0),(0,1,0),(0,0,1)} as a ternary relation on Bool -/
def E (t : Fin 3 → Bool) : Prop := ∑ j, bnat (t j) = 1

/-- (2) homomorphism of the instance structure into the template -/
def Hom {n : ℕ} (Φ : List (Clause n)) : Prop :=
  ∃ h : Fin n → Bool, ∀ c ∈ Φ, E (h ∘ c)

/-- the constant RDF graph: 3 assignment objects e, 3 position predicates p, value [e = p];
nine triples (e, p, v). -/
def T (e p : Fin 3) (v : Bool) : Prop := v = decide (e = p)

/-- (3) conjunctive query: one fresh object y_c per clause, atoms T(y_c, j, x_{c j}) -/
def CQ {n : ℕ} (Φ : List (Clause n)) : Prop :=
  ∃ (x : Fin n → Bool) (y : Clause n → Fin 3), ∀ c ∈ Φ, ∀ j, T (y c) j (x (c j))

theorem rdf_nine_triples :
    (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Bool => t.2.2 = decide (t.1 = t.2.1))).card = 9 := by
  decide

/-- local lemma: a Bool triple has exactly one 1 iff it is a row of the template graph -/
theorem local_eq (t : Fin 3 → Bool) : E t ↔ ∃ e : Fin 3, ∀ j, t j = decide (e = j) := by
  constructor
  · intro h
    revert h
    have : ∀ a b c : Bool, bnat a + bnat b + bnat c = 1 →
        ∃ e : Fin 3, ![a, b, c] 0 = decide (e = 0) ∧ ![a, b, c] 1 = decide (e = 1) ∧
          ![a, b, c] 2 = decide (e = 2) := by decide
    intro h
    obtain ⟨e, h0, h1, h2⟩ := this (t 0) (t 1) (t 2) (by simpa [E, Fin.sum_univ_three] using h)
    exact ⟨e, fun j => by fin_cases j <;> simpa using ‹_›⟩
  · rintro ⟨e, he⟩
    simp only [E, Fin.sum_univ_three, he]
    fin_cases e <;> decide

theorem sat_iff_hom {n : ℕ} (Φ : List (Clause n)) : Sat Φ ↔ Hom Φ := Iff.rfl

theorem hom_iff_cq {n : ℕ} (Φ : List (Clause n)) : Hom Φ ↔ CQ Φ := by
  constructor
  · rintro ⟨h, hc⟩
    classical
    refine ⟨h, fun c => if hc' : c ∈ Φ then Classical.choose ((local_eq _).1 (hc c hc')) else 0, ?_⟩
    intro c hcΦ j
    simp only [dif_pos hcΦ, T]
    exact Classical.choose_spec ((local_eq _).1 (hc c hcΦ)) j
  · rintro ⟨x, y, hy⟩
    exact ⟨x, fun c hc => (local_eq _).2 ⟨y c, fun j => hy c hc j⟩⟩

theorem sat_iff_int {n : ℕ} (Φ : List (Clause n)) : Sat Φ ↔ IntSol Φ := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨fun i => bnat (x i), fun i => by show bnat (x i) ≤ 1; unfold bnat; split_ifs <;> omega, hx⟩
  · rintro ⟨x, h01, hx⟩
    refine ⟨fun i => decide (x i = 1), fun c hc => ?_⟩
    have : ∀ i, bnat (decide (x i = 1)) = x i := fun i => by
      have := h01 i; unfold bnat; by_cases h : x i = 1 <;> simp [h] <;> omega
    simpa [this] using hx c hc

/-- §6: all four forms are equivalent -/
theorem four_forms {n : ℕ} (Φ : List (Clause n)) :
    (Sat Φ ↔ Hom Φ) ∧ (Hom Φ ↔ CQ Φ) ∧ (Sat Φ ↔ IntSol Φ) :=
  ⟨sat_iff_hom Φ, hom_iff_cq Φ, sat_iff_int Φ⟩

end ExactOne

#print axioms ExactOne.four_forms
#print axioms ExactOne.rdf_nine_triples
