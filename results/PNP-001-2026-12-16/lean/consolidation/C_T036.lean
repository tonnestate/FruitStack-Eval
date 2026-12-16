-- T36-information-transfer-falsification-test-2026-11-17.md, Z. 73-75, 78-80: "Grok C(S): Θ(2^{m/2}) behauptet; tatsächlich C(S)=2^{m+1}−1 exakt" / "N_b ≤ N ≤ N_b·2^{O(b)}: Gegenbeispiel L_m={uu1:|u|=2m}, b=2: N_b=1, N ≥ 2^{2m}"
/-
(1) W_m = (1,2,…,2^{m−1},1,2,…,2^{m−1}); C(S) = min über Reihenfolgen π von max_i |erreichbare Teilsummen nach i Gewichten|.
    Per decide für m = 1, 2, 3 (alle Reihenfolgen); allgemeines m NICHT formalisiert.
(2) L_m = {u·u·1 : |u| = 2m} über {0,1}: alle Wörter haben ungerade Länge (Blocksprache für b = 2 leer, N_b = 1),
    und je zwei verschiedene Präfixe u ≠ u' der Länge 2m sind Nerode-inäquivalent (Suffix u·1), allgemein für alle m;
    Anzahl solcher Präfixe = 2^{2m}.
-/
import Mathlib.Data.Vector.Basic
import Mathlib.Data.Fintype.BigOperators

namespace C_T036
/-- Permutationen per struktureller Rekursion (kernel-reduzierbar; List.permutations ist es nicht) -/
def insAll {α : Type} (a : α) : List α → List (List α)
  | [] => [[a]]
  | b :: l => (a :: b :: l) :: (insAll a l).map (b :: ·)
def perms {α : Type} : List α → List (List α)
  | [] => [[]]
  | a :: l => (perms l).flatMap (insAll a)

def Wm (m : ℕ) : List ℕ := (List.range m).map (2 ^ ·) ++ (List.range m).map (2 ^ ·)
/-- Teilsummenmenge als Bitmaske -/
def addW (S w : ℕ) : ℕ := S ||| (S <<< w)
def popc : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k+1, x => x % 2 + popc k (x / 2)
def stages (ws : List ℕ) : List ℕ := (ws.scanl addW 1)
def cost (ws : List ℕ) : ℕ := ((stages ws).map (popc 64)).foldr max 0
def CS (m : ℕ) : ℕ := ((perms (Wm m)).map cost).foldr min (2 ^ 64)

theorem CS_1 : CS 1 = 2 ^ 2 - 1 := by decide +kernel
theorem CS_2 : CS 2 = 2 ^ 3 - 1 := by decide +kernel
theorem CS_3 : CS 3 = 2 ^ 4 - 1 := by decide +kernel

def L (m : ℕ) : Set (List Bool) := {w | ∃ u : List Bool, u.length = 2 * m ∧ w = u ++ u ++ [true]}

theorem L_odd (m : ℕ) : ∀ w ∈ L m, ¬ 2 ∣ w.length := by
  rintro w ⟨u, hu, rfl⟩
  simp only [List.length_append, List.length_singleton, hu]
  omega

theorem nerode_distinct (m : ℕ) (u u' : List Bool) (hu : u.length = 2 * m) (hu' : u'.length = 2 * m)
    (hne : u ≠ u') : (u ++ (u ++ [true]) ∈ L m) ∧ (u' ++ (u ++ [true]) ∉ L m) := by
  refine ⟨⟨u, hu, by simp⟩, ?_⟩
  rintro ⟨v, hv, h⟩
  rw [List.append_assoc] at h
  obtain ⟨h1, h2⟩ := List.append_inj h (by rw [hu', hv])
  obtain ⟨h3, -⟩ := List.append_inj h2 (by rw [hu, hv])
  exact hne (h3.trans h1.symm)

theorem num_prefixes (m : ℕ) : Fintype.card (List.Vector Bool (2 * m)) = 2 ^ (2 * m) := by
  simp [card_vector]

end C_T036

#print axioms C_T036.CS_1
#print axioms C_T036.CS_2
#print axioms C_T036.CS_3
#print axioms C_T036.L_odd
#print axioms C_T036.nerode_distinct
#print axioms C_T036.num_prefixes
