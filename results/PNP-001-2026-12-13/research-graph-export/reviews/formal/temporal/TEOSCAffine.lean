import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Module.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-! PNP-001 T130 (TEOSC), Lean items 6-10, 13, 14 (owner sec. 22).
Straight-line programs over F_2 = ZMod 2 with ops input / constant / add (XOR, NOT = add const 1) / mul (AND).
* item 6  `nf_exact`, `nf_affine`: exact affine normal form (each wire affine in inputs and AND-outputs);
* item 7  `nf_local`: the normal form reads AND-output variables only at AND positions (count = `nmul`);
* item 8  `restrict_one`: one affine equation (codim <= 1) makes an affine-on-coset function constant;
* item 9  `dim_bound`: an affine coset through x of dimension >= m - k on which every wire is affine;
* item 10 `fibre_bound`: dimension >= m - k - r on which all r outputs are constant (= f(x));
* item 13 `interval_bound_prog`: Q_I + S >= l for a correct search streamer whose interval map is computed by a program;
* item 14 `global_bound`: the case a = 0, l = N.
Modelling hypothesis (explicit, not proved here): the state after the interval is determined by the program outputs (`hprog`). -/

namespace PNP001.TEOSCAffine
open Module

abbrev F := ZMod 2

/-- g is affine on the coset x + K. -/
def Aff {V : Type} [AddCommGroup V] [Module F V] (K : Submodule F V) (x : V) (g : V → F) : Prop :=
  ∀ u ∈ K, ∀ v ∈ K, g (x + u + v) + g x = g (x + u) + g (x + v)

theorem Aff.mono {V : Type} [AddCommGroup V] [Module F V] {K K' : Submodule F V} {x : V} {g : V → F}
    (h : Aff K x g) (hK : K' ≤ K) : Aff K' x g := fun u hu v hv => h u (hK hu) v (hK hv)

/-- Item 8: restricting one affine function to its value at x costs at most one dimension. -/
theorem restrict_one {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]
    (K : Submodule F V) (x : V) (a : V → F) (ha : Aff K x a) :
    ∃ K' : Submodule F V, K' ≤ K ∧ finrank F K ≤ finrank F K' + 1 ∧ ∀ u ∈ K', a (x + u) = a x := by
  let f : K →+ F := AddMonoidHom.mk' (fun u => a (x + (u : V)) - a x) (by
    intro u v
    have := ha u u.2 v v.2
    simp only [Submodule.coe_add, ← add_assoc]
    linear_combination this)
  let L : K →ₗ[F] F := f.toZModLinearMap 2
  refine ⟨(LinearMap.ker L).map K.subtype, Submodule.map_subtype_le _ _, ?_, ?_⟩
  · have h1 := LinearMap.finrank_range_add_finrank_ker L
    have h2 : finrank F (LinearMap.range L) ≤ 1 := by
      have := Submodule.finrank_le (LinearMap.range L); simpa using this
    have h3 : finrank F ((LinearMap.ker L).map K.subtype) = finrank F (LinearMap.ker L) :=
      (Submodule.equivMapOfInjective _ K.injective_subtype _).finrank_eq.symm
    omega
  · rintro u ⟨w, hw, rfl⟩
    have : L w = 0 := hw
    have h : a (x + (w : V)) - a x = 0 := this
    simpa [sub_eq_zero] using h

/-! Programs. Wire values are functions ℕ → F; the program is stored most-recent-op first. -/
inductive Op
  | inp (i : ℕ)
  | const (c : F)
  | add (i j : ℕ)
  | mul (i j : ℕ)

variable {m : ℕ}

def step (o : Op) (vs : ℕ → F) (y : Fin m → F) : F :=
  match o with
  | .inp i => if h : i < m then y ⟨i, h⟩ else 0
  | .const c => c
  | .add i j => vs i + vs j
  | .mul i j => vs i * vs j

def vals : List Op → (Fin m → F) → ℕ → F
  | [], _ => fun _ => 0
  | o :: P, y => fun i => if i = P.length then step o (vals P y) y else vals P y i

def nmul : List Op → ℕ
  | [] => 0
  | .mul _ _ :: P => nmul P + 1
  | _ :: P => nmul P

/-- Item 9: an affine coset through x of dimension >= m - nmul P on which every wire is affine. -/
theorem dim_bound (P : List Op) (x : Fin m → F) :
    ∃ K : Submodule F (Fin m → F), m ≤ finrank F K + nmul P ∧ ∀ i, Aff K x (fun y => vals P y i) := by
  induction P with
  | nil =>
    refine ⟨⊤, by simp, fun i u _ v _ => by simp [vals]⟩
  | cons o P ih =>
    obtain ⟨K, hK, hA⟩ := ih
    have old : ∀ K' ≤ K, ∀ i, i ≠ P.length → Aff K' x (fun y => vals (o :: P) y i) := by
      intro K' hK' i hi u hu v hv
      simp only [vals, hi, ite_false]
      exact hA i u (hK' hu) v (hK' hv)
    cases o with
    | inp j =>
      refine ⟨K, by simp only [nmul]; omega, fun i => ?_⟩
      by_cases hi : i = P.length
      · intro u _ v _; simp only [vals, hi, ite_true, step]
        split_ifs
        · simp [Pi.add_apply]; ring
        · simp
      · exact old K le_rfl i hi
    | const c =>
      refine ⟨K, by simp only [nmul]; omega, fun i => ?_⟩
      by_cases hi : i = P.length
      · intro u _ v _; simp only [vals, hi, ite_true, step]
      · exact old K le_rfl i hi
    | add j l =>
      refine ⟨K, by simp only [nmul]; omega, fun i => ?_⟩
      by_cases hi : i = P.length
      · intro u hu v hv; simp only [vals, hi, ite_true, step]
        linear_combination hA j u hu v hv + hA l u hu v hv
      · exact old K le_rfl i hi
    | mul j l =>
      obtain ⟨K', hK'K, hdim, hconst⟩ := restrict_one K x (fun y => vals P y j) (hA j)
      refine ⟨K', by simp only [nmul]; omega, fun i => ?_⟩
      by_cases hi : i = P.length
      · intro u hu v hv; simp only [vals, hi, ite_true, step]
        have huv : u + v ∈ K' := K'.add_mem hu hv
        have e1 := hconst _ huv; have e2 := hconst u hu; have e3 := hconst v hv
        have hb := hA l u (hK'K hu) v (hK'K hv)
        simp only [← add_assoc] at e1
        rw [e1, e2, e3]
        linear_combination (vals P x j) * hb
      · exact old K' hK'K i hi

/-- Item 10: dimension >= m - nmul P - |outs| on which every output wire equals its value at x. -/
theorem fibre_bound (P : List Op) (outs : List ℕ) (x : Fin m → F) :
    ∃ K : Submodule F (Fin m → F), m ≤ finrank F K + nmul P + outs.length ∧
      ∀ u ∈ K, ∀ o ∈ outs, vals P (x + u) o = vals P x o := by
  obtain ⟨K0, hK0, hA0⟩ := dim_bound P x
  suffices H : ∀ (outs : List ℕ) (K : Submodule F (Fin m → F)), (∀ i, Aff K x (fun y => vals P y i)) →
      ∃ K' : Submodule F (Fin m → F), K' ≤ K ∧ finrank F K ≤ finrank F K' + outs.length ∧
        ∀ u ∈ K', ∀ o ∈ outs, vals P (x + u) o = vals P x o by
    obtain ⟨K', -, hd, hc⟩ := H outs K0 hA0
    exact ⟨K', by omega, hc⟩
  intro outs
  induction outs with
  | nil => intro K _; exact ⟨K, le_rfl, by simp, by simp⟩
  | cons o outs ih =>
    intro K hA
    obtain ⟨K1, hK1, hd1, hc1⟩ := restrict_one K x (fun y => vals P y o) (hA o)
    obtain ⟨K2, hK2, hd2, hc2⟩ := ih K1 (fun i => (hA i).mono hK1)
    refine ⟨K2, hK2.trans hK1, by simp only [List.length_cons]; omega, ?_⟩
    intro u hu p hp
    rcases List.mem_cons.1 hp with rfl | hp
    · exact hc1 u (hK2 hu)
    · exact hc2 u hu p hp

/-! Items 6/7: normal form. `valsNF` replaces every AND output by a free variable z at its position. -/
def stepNF (o : Op) (pos : ℕ) (vs : ℕ → F) (y : Fin m → F) (z : ℕ → F) : F :=
  match o with
  | .mul _ _ => z pos
  | o => step o vs y

def valsNF : List Op → (Fin m → F) → (ℕ → F) → ℕ → F
  | [], _, _ => fun _ => 0
  | o :: P, y, z => fun i => if i = P.length then stepNF o P.length (valsNF P y z) y z else valsNF P y z i

/-- Item 7 (support): the normal form reads z only below the program length. -/
theorem nf_local (P : List Op) (y : Fin m → F) (z z' : ℕ → F) (h : ∀ j < P.length, z j = z' j) :
    valsNF P y z = valsNF P y z' := by
  induction P with
  | nil => rfl
  | cons o P ih =>
    have ih' := ih (fun j hj => h j (by simp; omega))
    funext i; simp only [valsNF, ih']
    split_ifs with hi
    · cases o <;> simp [stepNF, h P.length (by simp)]
    · rfl

/-- Item 6 (exactness): with z := the true wire values, the normal form reproduces the program. -/
theorem nf_exact (P : List Op) (y : Fin m → F) : valsNF P y (vals P y) = vals P y := by
  induction P with
  | nil => rfl
  | cons o P ih =>
    have hz : valsNF P y (vals (o :: P) y) = vals P y := by
      rw [nf_local P y (vals (o :: P) y) (vals P y) (fun j hj => by simp [vals, Nat.ne_of_lt hj])]; exact ih
    funext i; simp only [valsNF, hz]
    split_ifs with hi
    · subst hi; cases o <;> simp [stepNF, vals]
    · simp [vals, hi]

/-- Item 6 (affinity): every normal-form wire is jointly affine in (y, z) on the whole space. -/
theorem nf_affine (P : List Op) (p : (Fin m → F) × (ℕ → F)) (i : ℕ) :
    Aff ⊤ p (fun q => valsNF P q.1 q.2 i) := by
  induction P generalizing i with
  | nil => intro u _ v _; simp [valsNF]
  | cons o P ih =>
    intro u hu v hv
    simp only [valsNF]
    split_ifs with hi
    · cases o with
      | inp j =>
        simp only [stepNF, step]; split_ifs
        · simp only [Prod.fst_add, Pi.add_apply]; ring
        · simp
      | const c => simp only [stepNF, step]
      | add j l => simp only [stepNF, step]; linear_combination ih j u hu v hv + ih l u hu v hv
      | mul j l => simp only [stepNF]; simp [Prod.snd_add, Pi.add_apply]; ring
    · exact ih i u hu v hv

/-! Items 13/14: interval and global bound for an abstract one-pass streamer. -/
variable {σ : Type}

def run (U : ℕ → σ → F → σ) (q0 : σ) (T : ℕ → F) : ℕ → σ
  | 0 => q0
  | t + 1 => U t (run U q0 T t) (T t)

theorem continuation (U : ℕ → σ → F → σ) (q0 : σ) (T T' : ℕ → F) (a : ℕ)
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

/-- Replace the interval [a, a+l) of T by y. -/
def splice (T : ℕ → F) (a l : ℕ) (y : Fin l → F) : ℕ → F :=
  fun i => if h : a ≤ i ∧ i < a + l then y ⟨i - a, by omega⟩ else T i

/-- Item 13: Q_I + S >= l. The interval map (interval bits -> state at a+l, all other bits fixed to T) is computed by
program P with Q_I = nmul P AND gates and S = |outs| output bits (`hprog`). If T is a YES instance answered by a
circuit for T, and the streamer is correct on every input, then l <= nmul P + |outs|. -/
theorem interval_bound_prog {Circ : Type} (U : ℕ → σ → F → σ) (q0 : σ) (D : σ → Option Circ)
    (tt : Circ → ℕ → F) (N a l : ℕ) (hN : a + l ≤ N) (T : ℕ → F) (P : List Op) (outs : List ℕ)
    (hprog : ∀ y y' : Fin l → F, (∀ o ∈ outs, vals P y o = vals P y' o) →
      run U q0 (splice T a l y) (a + l) = run U q0 (splice T a l y') (a + l))
    (hyes : ∃ c, D (run U q0 T N) = some c ∧ ∀ i < N, tt c i = T i)
    (hcorrect : ∀ T' : ℕ → F, ∀ c, D (run U q0 T' N) = some c → ∀ i < N, tt c i = T' i) :
    l ≤ nmul P + outs.length := by
  by_contra hlt; push Not at hlt
  let x0 : Fin l → F := fun j => T (a + j)
  have hx0 : splice T a l x0 = T := by
    funext i; simp only [splice, x0]; split_ifs with h
    · congr 1; omega
    · rfl
  obtain ⟨K, hK, hc⟩ := fibre_bound (m := l) P outs x0
  have hpos : 0 < finrank F K := by omega
  have hne : K ≠ ⊥ := fun h => by rw [h, finrank_bot] at hpos; omega
  obtain ⟨u, huK, hu0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  obtain ⟨j, hj⟩ : ∃ j, u j ≠ 0 := by
    by_contra h; push Not at h; exact hu0 (funext h)
  let T' := splice T a l (x0 + u)
  have hst : run U q0 T (a + l) = run U q0 T' (a + l) := by
    have := hprog x0 (x0 + u) (fun o ho => (hc u huK o ho).symm)
    rwa [hx0] at this
  have hout : ∀ i, a + l ≤ i → T i = T' i := by
    intro i hi; simp only [T', splice]; rw [dite_eq_right (by omega)]
  have hfin := continuation U q0 T T' (a + l) hst hout N hN
  obtain ⟨c, hcD, hct⟩ := hyes
  have hc' := hcorrect T' c (hfin ▸ hcD) (a + j) (by omega)
  have : T (a + j) = T' (a + j) := (hct (a + j) (by omega)).symm.trans hc'
  have hT' : T' (a + j) = T (a + j) + u j := by
    simp only [T', splice, Pi.add_apply, x0]; rw [dite_eq_left (by omega)]; congr 2 <;> simp
  rw [hT'] at this
  exact hj (by linear_combination -this)

/-- Item 14: the global case a = 0, l = N. -/
theorem global_bound {Circ : Type} (U : ℕ → σ → F → σ) (q0 : σ) (D : σ → Option Circ)
    (tt : Circ → ℕ → F) (N : ℕ) (T : ℕ → F) (P : List Op) (outs : List ℕ)
    (hprog : ∀ y y' : Fin N → F, (∀ o ∈ outs, vals P y o = vals P y' o) →
      run U q0 (splice T 0 N y) (0 + N) = run U q0 (splice T 0 N y') (0 + N))
    (hyes : ∃ c, D (run U q0 T N) = some c ∧ ∀ i < N, tt c i = T i)
    (hcorrect : ∀ T' : ℕ → F, ∀ c, D (run U q0 T' N) = some c → ∀ i < N, tt c i = T' i) :
    N ≤ nmul P + outs.length :=
  interval_bound_prog U q0 D tt N 0 N (by omega) T P outs hprog hyes hcorrect

end PNP001.TEOSCAffine

#print axioms PNP001.TEOSCAffine.restrict_one
#print axioms PNP001.TEOSCAffine.dim_bound
#print axioms PNP001.TEOSCAffine.fibre_bound
#print axioms PNP001.TEOSCAffine.nf_local
#print axioms PNP001.TEOSCAffine.nf_exact
#print axioms PNP001.TEOSCAffine.nf_affine
#print axioms PNP001.TEOSCAffine.interval_bound_prog
#print axioms PNP001.TEOSCAffine.global_bound
