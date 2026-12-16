-- T42-crt-subset-sum-separate-joint-exact-idempotents-2026-11-18.md, Z. 16-21/38, 25-31: "Thm I: SEP ⇔ ∃x∈E^n: Σx_i w_i ≡ t (mod M), E=Idempotente; JOINT ⇔ x∈{0,1}^n" / "Gegenbeispiel w=(1,4), t=2, Primzahlen {2,3}, M=6>Σw=5: SEP gilt, JOINT und EXACT nicht"
/-
SEP: für jede Primzahl p_j gibt es b^{(j)} ∈ {0,1}^n mit Σ b_i w_i ≡ t (mod p_j); JOINT: ein b ∈ {0,1}^n mit Σ b_i w_i ≡ t (mod M);
EXACT: Σ b_i w_i = t. Gegenbeispiel vollständig; Thm I nur beschränkt geprüft (M ∈ {6,10,15,30}, n ≤ 3 bzw. n ≤ 2 für M=30,
Gewichte < 8, alle t < M), allgemeiner Satz NICHT formalisiert.
-/
import Mathlib.Data.Nat.Basic

namespace C_T042

def vecs (vals : List ℕ) : ℕ → List (List ℕ)
  | 0 => [[]]
  | n+1 => (vecs vals n).flatMap fun v => vals.map (· :: v)
def dot (x w : List ℕ) : ℕ := ((x.zip w).map fun p => p.1 * p.2).sum
def SEP (ps : List ℕ) (w : List ℕ) (t : ℕ) : Bool := ps.all fun p => (vecs [0,1] w.length).any fun b => dot b w % p == t % p
def JOINT (M : ℕ) (w : List ℕ) (t : ℕ) : Bool := (vecs [0,1] w.length).any fun b => dot b w % M == t % M
def EXACT (w : List ℕ) (t : ℕ) : Bool := (vecs [0,1] w.length).any fun b => dot b w == t
def idem (M : ℕ) : List ℕ := (List.range M).filter fun e => e * e % M == e
def IDEM (M : ℕ) (w : List ℕ) (t : ℕ) : Bool := (vecs (idem M) w.length).any fun x => dot x w % M == t % M

theorem counterexample : SEP [2,3] [1,4] 2 = true ∧ JOINT 6 [1,4] 2 = false ∧ EXACT [1,4] 2 = false ∧ 6 > 1 + 4 := by decide
theorem idempotents_mod6 : idem 6 = [0, 1, 3, 4] := by decide
theorem witness : (4 * 1 + 1 * 4) % 6 = 2 := by decide

def thmI (ps : List ℕ) (n : ℕ) : Bool :=
  let M := ps.prod
  (vecs (List.range 8) n).all fun w => (List.range M).all fun t => SEP ps w t == IDEM M w t
-- thmI (beschränkte Prüfung von Thm I): in C_T042b.lean, je Instanz ein Satz (Speicher)
/-- JOINT ⇔ dieselbe Bedingung mit x ∈ {0,1}^n (definitorisch, da 0,1 die trivialen Idempotente sind) -/
theorem trivial_idem : ∀ M ∈ [6, 10, 15, 30], [0, 1] ⊆ idem M := by decide

end C_T042

#print axioms C_T042.counterexample
#print axioms C_T042.idempotents_mod6
#print axioms C_T042.witness
#print axioms C_T042.trivial_idem
