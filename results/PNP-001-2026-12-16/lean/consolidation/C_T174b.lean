-- theory/T174-F3-delta-contraction-three-faces-2026-11-30.md Z.26-28: "Lemma 174.1 (partial contraction). Let T be a set of gates none of whose outputs is used outside T. Then Σ_{c_T} ∏_{g∈T} δ(c_g, a_g b_g) = 1, whatever the values outside T. Proof: sum the gates of T in reverse topological order; each Σ_c δ(c, ·) = 1."
-- Formalisiert allgemein (Beweis des Berichts, Induktion über die Gatterzahl, letztes Gatter zuerst summiert):
-- Gatter von T als Fin n in topologischer Ordnung; Gatter g liest nur c_h mit h < g (Werte außerhalb T stecken als feste
-- Parameter in inp g); Werte c_g in einem beliebigen endlichen nichtleeren Typ V (im Bericht F_3), δ in einem kommutativen
-- Semiring R. Die Gatterfunktion a_g b_g wird zur beliebigen Funktion inp g verallgemeinert (Spezialfall). Offene Annahmen: keine.
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi

namespace C_T174b

open Finset

variable {V R : Type*} [Fintype V] [DecidableEq V] [Inhabited V] [CommSemiring R]

def δ (c v : V) : R := if c = v then 1 else 0

omit [Inhabited V] in
theorem sum_delta (v : V) : ∑ c : V, (δ c v : R) = 1 := by
  simp [δ]

theorem lemma_174_1 : ∀ (n : ℕ) (inp : Fin n → (Fin n → V) → V),
    (∀ g c c', (∀ h, h < g → c h = c' h) → inp g c = inp g c') →
    ∑ c : Fin n → V, ∏ g, (δ (c g) (inp g c) : R) = 1
  | 0, inp, _ => by simp
  | n + 1, inp, hdep => by
    -- Restgatter, unabhängig vom letzten Wert
    let inp' : Fin n → (Fin n → V) → V := fun i r => inp i.castSucc (Fin.snoc r default)
    have hcast : ∀ (x : V) (r : Fin n → V) (i : Fin n),
        inp i.castSucc (Fin.snoc r x) = inp' i r := by
      intro x r i
      apply hdep
      intro h hh
      have : h ≠ Fin.last n := ne_of_lt (lt_of_lt_of_le hh (Fin.le_last _))
      obtain ⟨j, rfl⟩ := Fin.exists_castSucc_eq.mpr this
      simp
    have hlast : ∀ (x : V) (r : Fin n → V),
        inp (Fin.last n) (Fin.snoc r x) = inp (Fin.last n) (Fin.snoc r default) := by
      intro x r
      apply hdep
      intro h hh
      obtain ⟨j, rfl⟩ := Fin.exists_castSucc_eq.mpr (ne_of_lt hh)
      simp
    have hdep' : ∀ g c c', (∀ h, h < g → c h = c' h) → inp' g c = inp' g c' := by
      intro g c c' hc
      apply hdep
      intro h hh
      have : h ≠ Fin.last n := ne_of_lt (lt_of_lt_of_le hh (Fin.le_last _))
      obtain ⟨j, rfl⟩ := Fin.exists_castSucc_eq.mpr this
      simp only [Fin.snoc_castSucc]
      exact hc j (Fin.castSucc_lt_castSucc_iff.mp hh)
    have ih := lemma_174_1 n inp' hdep'
    calc ∑ c : Fin (n + 1) → V, ∏ g, (δ (c g) (inp g c) : R)
        = ∑ r : Fin n → V, ∑ x : V, ∏ g, (δ (Fin.snoc (α := fun _ => V) r x g)
            (inp g (Fin.snoc (α := fun _ => V) r x)) : R) := by
          rw [← (Fin.snocEquiv (fun _ : Fin (n + 1) => V)).sum_comp, Fintype.sum_prod_type,
            Finset.sum_comm]
          rfl
      _ = ∑ r : Fin n → V, ∑ x : V, (∏ i, (δ (r i) (inp' i r) : R)) *
            δ x (inp (Fin.last n) (Fin.snoc (α := fun _ => V) r default)) := by
          refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun x _ => ?_
          rw [Fin.prod_univ_castSucc]
          simp only [Fin.snoc_castSucc, Fin.snoc_last, hcast, hlast]
      _ = ∑ r : Fin n → V, ∏ i, (δ (r i) (inp' i r) : R) := by
          simp_rw [← Finset.mul_sum, sum_delta, mul_one]
      _ = 1 := ih

end C_T174b

#print axioms C_T174b.lemma_174_1
