/-
PNP-001 T362 — the selection vector is the exact missing piece of Cook certificate reconstruction
(owner directive 2026-12-04, "Universal Constructive Certificate Reconstruction"; formalised by Claude).
Implementation: checks/t316/src/bin/t362.rs.

Cook: reconstruct y with R(w,y)=1 from w alone. The residual is ∀j, ℓ_j(t)·k_j(t)=0 over F₂, both
factors affine (T344/T360). The owner's selection-variable encoding:

    (1 − s_j)·ℓ_j(t) + s_j·k_j(t) = 0,   s_j ∈ {0,1}

so s_j = 0 commits "ℓ_j vanishes", s_j = 1 commits "k_j vanishes". For a FIXED s the system is LINEAR,
A(s)·t = b(s), solved by Gaussian elimination (T360 forcing_complete / Lemma 6.5a = the D(w,s) part).
Decompose the certificate as y = (A(w), D(w, A(w))): once a consistent side-vector s = A(w) is known,
D(w,s) is one poly linear solve. The open piece is A(w): determine a GLOBALLY consistent s from w alone.

This file proves that reduction exact, and proves — on the owner's own counterexample — that local
per-clause side-consistency does NOT determine a reconstructable certificate: global consistency of s
is required. That residual global-consistency problem is the P=NP-equivalent step; T362 does not solve it.

§1 model + the selection encoding.
§2 exactness: t ∈ Sol ⟺ ∃ s, t satisfies the side-system for s  (`mem_iff`).
§3 owner's instance: unique certificate (0,1) (`owner_sat`, `owner_only`).
§4 the obstruction: a selection whose every clause-hyperplane is individually nonempty, yet the
   conjunction is empty (`local_not_global`); and the correct s gives a unique poly solve (`global_consistent`).
-/
import Mathlib

namespace T362

abbrev Pt (n : ℕ) := Fin n → ZMod 2

structure Aff (n : ℕ) where
  a : Fin n → ZMod 2
  c : ZMod 2

def Aff.eval {n : ℕ} (f : Aff n) (t : Pt n) : ZMod 2 := (∑ i, f.a i * t i) + f.c

/-- residual solution set: ∀ clause j, ℓ_j·k_j = 0 -/
def Sol {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) : Set (Pt n) :=
  {t | ∀ j, (ℓ j).eval t * (k j).eval t = 0}

/-! ## 1–2. Selection vector and the exact reduction -/

/-- for side-vector s, t satisfies the (linear, for fixed s) side-system A(s)t=b(s):
each clause's chosen factor vanishes. s j = 0 ↦ ℓ_j = 0, s j = 1 ↦ k_j = 0. -/
def sel {n : ℕ} {ι : Type*} (s : ι → ZMod 2) (ℓ k : ι → Aff n) (t : Pt n) : Prop :=
  ∀ j, (if s j = 0 then (ℓ j).eval t else (k j).eval t) = 0

/-- any side-vector solution is a residual solution (sound: a vanishing factor zeroes the product) -/
theorem sel_sound {n : ℕ} {ι : Type*} (s : ι → ZMod 2) (ℓ k : ι → Aff n) (t : Pt n)
    (h : sel s ℓ k t) : t ∈ Sol ℓ k := by
  intro j
  have hj := h j
  by_cases hs : s j = 0
  · rw [if_pos hs] at hj; rw [hj]; ring
  · rw [if_neg hs] at hj; rw [hj]; ring

/-- every residual solution arises from some side-vector (complete: each clause picks a vanishing side) -/
theorem sel_complete {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (t : Pt n)
    (h : t ∈ Sol ℓ k) : ∃ s : ι → ZMod 2, sel s ℓ k t := by
  refine ⟨fun j => if (ℓ j).eval t = 0 then 0 else 1, ?_⟩
  intro j
  by_cases hl : (ℓ j).eval t = 0
  · simp [hl]
  · have hk : (k j).eval t = 0 := (mul_eq_zero.mp (h j)).resolve_left hl
    simp [hl, hk]

/-- EXACT reduction: certificate reconstruction = find a side-vector s whose linear side-system is solvable -/
theorem mem_iff {n : ℕ} {ι : Type*} (ℓ k : ι → Aff n) (t : Pt n) :
    t ∈ Sol ℓ k ↔ ∃ s : ι → ZMod 2, sel s ℓ k t :=
  ⟨sel_complete ℓ k t, fun ⟨s, hs⟩ => sel_sound s ℓ k t hs⟩

/-! ## 3–4. The owner's counterexample: xy=0, (1+x)(1+y)=0, x(1+y)=0 ; unique solution (0,1) -/

def xF : Aff 2 := ⟨fun i => if i = 0 then 1 else 0, 0⟩   -- x
def yF : Aff 2 := ⟨fun i => if i = 1 then 1 else 0, 0⟩   -- y
def x1F : Aff 2 := ⟨fun i => if i = 0 then 1 else 0, 1⟩  -- 1 + x
def y1F : Aff 2 := ⟨fun i => if i = 1 then 1 else 0, 1⟩  -- 1 + y

def ellC : Fin 3 → Aff 2 := ![xF, x1F, xF]
def kC : Fin 3 → Aff 2 := ![yF, y1F, y1F]

/-- (0,1) is a certificate -/
theorem owner_sat : (![0, 1] : Pt 2) ∈ Sol ellC kC := by
  simp only [Sol, Set.mem_setOf_eq]; decide

/-- it is the ONLY certificate: the global solution is unique here -/
theorem owner_only : ∀ t : Pt 2, t ∈ Sol ellC kC → t = ![0, 1] := by
  simp only [Sol, Set.mem_setOf_eq]; decide

/-- THE OBSTRUCTION. The side-vector s = (1,0,0) picks, per clause, the hyperplanes {y=0}, {1+x=0},
{x=0}. Each is individually nonempty (locally admissible), yet their conjunction is empty: no t.
So a selection procedure that commits sides clause-locally can choose a globally inconsistent s even
though a consistent one (and a certificate) exists. Local side-consistency ⊬ reconstructable certificate. -/
theorem local_not_global :
    (∃ t : Pt 2, yF.eval t = 0) ∧ (∃ t : Pt 2, x1F.eval t = 0) ∧ (∃ t : Pt 2, xF.eval t = 0) ∧
      (¬ ∃ t : Pt 2, yF.eval t = 0 ∧ x1F.eval t = 0 ∧ xF.eval t = 0) := by
  refine ⟨⟨![0, 0], by decide⟩, ⟨![1, 0], by decide⟩, ⟨![0, 0], by decide⟩, ?_⟩
  decide

/-- the correct (global) side-vector s = (0,1,0) gives a consistent system with a UNIQUE solution,
reconstructed by one Gaussian elimination = the D(w,s) part (T360 forcing / Lemma 6.5a). -/
theorem global_consistent :
    (∃ t : Pt 2, xF.eval t = 0 ∧ y1F.eval t = 0 ∧ xF.eval t = 0) ∧
      (∀ t : Pt 2, (xF.eval t = 0 ∧ y1F.eval t = 0) → t = ![0, 1]) := by
  refine ⟨⟨![0, 1], by decide⟩, ?_⟩
  decide

end T362
