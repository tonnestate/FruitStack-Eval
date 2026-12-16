-- T40-subset-sum-coverage-correlation-exponent-dichotomy-2026-11-18.md, Z. 39-47, 77-92, 119-123/132: "A1/A2: E q_{k+1} = (E q_k)²+Var q_k; E q_k ≥ (1−1/n)^{2^k}; strikt für n≥3, k≥2" / "Theorem E: (Z/2)^r: P(R_k=G)=Π_{j<r}(1−2^{j−k}); ½(s−s²/2) ≤ E q_k ≤ D-Schranke" / "Lemma G: R_k(S)=⟨S⟩ für jede Folge ⇔ exp(G) ≤ 2"
/-
Endliche Prüfung (keine allgemeinen Beweise): Gruppen als (Ordnung N, Verknüpfung auf 0..N−1):
ZMod n (n = 2..6) und (Z/2)^r (r = 2,3; XOR). R_0={0}, R_{k+1}=R_k ∪ (R_k+g_{k+1}), q_k = 1 − |R_k|/n,
Erwartung = Mittel über alle n^k Folgen (g_i i.i.d. uniform). Alle Ungleichungen ganzzahlig ausmultipliziert.
* Thm A: Σ_g |R ∩ (R+g)| = |R|² für JEDE Teilmenge R (n ≤ 6 bzw. (Z/2)^2, (Z/2)^3).
* A1: E q_{k+1} = E[q_k²] (⇔ (E q_k)² + Var q_k), k ≤ 2.
* A2: E q_k ≥ (1−1/n)^{2^k}, k ≤ 3; strikt für n ≥ 3, 2 ≤ k ≤ 3.
* Thm E: (Z/2)^r, r=2,3, r ≤ k ≤ 4: #{Folgen mit R_k = G} = Π_{j<r}(2^k − 2^j); Schranken ½(s−s²/2) ≤ E q_k ≤ (n−1)²/(n(2^k−1)),
  s = (2^r−1)/2^k, für 1 ≤ k ≤ 4.
* Lemma G: für (Z/2)^2, (Z/2)^3, ZMod 2: R_k(S) = ⟨S⟩ für alle Folgen der Länge ≤ 3; für ZMod 3..6 existiert S=(1) mit R_1 ≠ ⟨S⟩.
-/
import Mathlib.Data.Nat.Bitwise

namespace C_T040

structure Grp where
  N : ℕ
  op : ℕ → ℕ → ℕ
def cyc (n : ℕ) : Grp := ⟨n, fun a b => (a + b) % n⟩
def z2r (r : ℕ) : Grp := ⟨2 ^ r, fun a b => a ^^^ b⟩

def shift (G : Grp) (R : List Bool) (g : ℕ) : List Bool :=
  (List.range G.N).map fun y => (List.range G.N).any (fun x => R.getD x false && G.op x g == y)
def union (R S : List Bool) : List Bool := (R.zip S).map fun p => p.1 || p.2
def inter (R S : List Bool) : List Bool := (R.zip S).map fun p => p.1 && p.2
def card (R : List Bool) : ℕ := (R.filter id).length
def R0 (G : Grp) : List Bool := (List.range G.N).map (· == 0)
def Rk (G : Grp) (gs : List ℕ) : List Bool := gs.foldl (fun R g => union R (shift G R g)) (R0 G)
def tuples (N : ℕ) : ℕ → List (List ℕ)
  | 0 => [[]]
  | k+1 => (tuples N k).flatMap fun t => (List.range N).map fun g => t ++ [g]
def subsets (N : ℕ) : List (List Bool) := (List.range (2 ^ N)).map fun m => (List.range N).map (Nat.testBit m)

/-- Σ_{Folgen} (n − |R_k|)  (= n^{k+1} · E q_k) -/
def Qsum (G : Grp) (k : ℕ) : ℕ := ((tuples G.N k).map fun t => G.N - card (Rk G t)).sum
def Q2sum (G : Grp) (k : ℕ) : ℕ := ((tuples G.N k).map fun t => (G.N - card (Rk G t)) ^ 2).sum

def thmA (G : Grp) : Bool := (subsets G.N).all fun R =>
  ((List.range G.N).map fun g => card (inter R (shift G R g))).sum == card R ^ 2
theorem thmA_holds : thmA (cyc 2) ∧ thmA (cyc 3) ∧ thmA (cyc 4) ∧ thmA (cyc 5) ∧ thmA (cyc 6)
    ∧ thmA (z2r 2) ∧ thmA (z2r 3) := by decide +kernel

/-- A1: E q_{k+1} = E[q_k²]  ⇔  Qsum(k+1) = Q2sum(k)  (beide Seiten · n^{k+2}) -/
def A1 (G : Grp) (k : ℕ) : Bool := Qsum G (k+1) == Q2sum G k
theorem A1_holds : ∀ k ∈ List.range 3, A1 (cyc 3) k ∧ A1 (cyc 4) k ∧ A1 (cyc 5) k ∧ A1 (z2r 2) k ∧ A1 (z2r 3) k := by
  decide +kernel

/-- A2: Qsum/n^{k+1} ≥ ((n−1)/n)^{2^k}  ⇔  Qsum · n^{2^k} ≥ (n−1)^{2^k} · n^{k+1} -/
def A2 (G : Grp) (k : ℕ) : Bool := Qsum G k * G.N ^ (2 ^ k) ≥ (G.N - 1) ^ (2 ^ k) * G.N ^ (k + 1)
def A2strict (G : Grp) (k : ℕ) : Bool := Qsum G k * G.N ^ (2 ^ k) > (G.N - 1) ^ (2 ^ k) * G.N ^ (k + 1)
theorem A2_holds : ∀ k ∈ List.range 4, A2 (cyc 2) k ∧ A2 (cyc 3) k ∧ A2 (cyc 4) k ∧ A2 (cyc 5) k ∧ A2 (cyc 6) k
    ∧ A2 (z2r 2) k ∧ A2 (z2r 3) k := by decide +kernel
theorem A2_strict : ∀ k ∈ [2, 3], A2strict (cyc 3) k ∧ A2strict (cyc 4) k ∧ A2strict (cyc 5) k ∧ A2strict (cyc 6) k
    ∧ A2strict (z2r 2) k ∧ A2strict (z2r 3) k := by decide +kernel

end C_T040

#print axioms C_T040.thmA_holds
#print axioms C_T040.A1_holds
#print axioms C_T040.A2_holds
#print axioms C_T040.A2_strict
