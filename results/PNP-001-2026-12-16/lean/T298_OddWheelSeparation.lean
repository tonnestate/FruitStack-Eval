import Mathlib

/-!
# PNP-001 · T298 — Polynomial odd-wheel separation via the parity double cover
(Claude, 2026-12-04, owner directive "Constructive Polynomial Hypergraph Separation")

Provenance:
* The separation mechanism is the owner's:
  - weights w_uv = 1 − z − x_u − x_v on G[N(z)];
  - violated wheel ⇔ odd closed walk of weight < 1 − z;
  - parity double cover;
  - extraction of a simple odd cycle.
* The odd-wheel inequality m z + Σ_C x ≤ m is T297.
* Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged.

Closed walks are written `s :: (mid ++ [s])`. That walk has `mid.length + 1` edges, and its vertex list is
`s :: mid`. `W` is the edge-weight sum; `Adj H` says that all consecutive pairs are H-edges.

Kernel-checked:
* 298.1 `closed_weight`, `wheel_iff_weight`: for a closed walk with 2m+1 edges, under the owner's weights,
  m z + Σ_{s::mid} x ≤ m ↔ 1 − z ≤ W. Here Σ counts multiplicity; for a simple cycle it is the cycle sum.
* 298.2 `extract_odd`: with nonnegative weights, every odd closed walk contains a **simple** odd closed walk.
  - Its vertices are distinct and its weight is ≤ the original weight.
  - The proof is constructive: split at a repeated vertex, keep the odd part. `checks/t298/sep.rs`
    implements exactly this split.
  - `simple_len_ge_three`: if H is irreflexive, such a cycle has ≥ 3 vertices.
* 298.3 `separation_exact`: a violated odd-wheel inequality on a simple odd cycle of G[N(z)] exists
  ⇔ some odd closed walk in G[N(z)] has weight < 1 − z. This is the double-cover distance criterion; the
  minimum over walks is the definition of dist((v,0),(v,1)).
* 298.4 `potential_bound`, `no_violation_of_potential`: a potential p on the double cover with
  p(b, ¬q) ≤ p(a, q) + w_ab and p(s,1) − p(s,0) ≥ 1 − z certifies that no odd closed walk through s has
  weight < 1 − z. This is an independently checkable "no violated wheel" certificate, so the correctness of the
  Dijkstra run is not trusted.
* 298.5 `bipartite_no_odd`: a 2-colouring of G[N(z)] excludes all odd closed walks, so the hub z has no
  odd wheel at all.
No claim about P vs NP.
-/

namespace PNP001.T298

variable {V : Type*}

/-- edge-weight sum of a walk -/
def W (w : V → V → ℚ) : List V → ℚ
  | a :: b :: t => w a b + W w (b :: t)
  | _ => 0

/-- all consecutive pairs are edges -/
def Adj (H : V → V → Prop) : List V → Prop
  | a :: b :: t => H a b ∧ Adj H (b :: t)
  | _ => True

lemma W_split (w : V → V → ℚ) (x : V) (L2 : List V) :
    ∀ L1 : List V, W w (L1 ++ x :: L2) = W w (L1 ++ [x]) + W w (x :: L2)
  | [] => by simp [W]
  | [a] => by simp [W]
  | a :: b :: L1 => by
    have ih := W_split w x L2 (b :: L1)
    simp only [List.cons_append] at ih ⊢
    simp only [W]; rw [ih]; ring

lemma Adj_split (H : V → V → Prop) (x : V) (L2 : List V) :
    ∀ L1 : List V, Adj H (L1 ++ x :: L2) ↔ Adj H (L1 ++ [x]) ∧ Adj H (x :: L2)
  | [] => by simp [Adj]
  | [a] => by simp [Adj]
  | a :: b :: L1 => by
    have ih := Adj_split H x L2 (b :: L1)
    simp only [List.cons_append] at ih ⊢
    simp only [Adj]; rw [ih]; tauto

lemma W_nonneg (H : V → V → Prop) (w : V → V → ℚ) (hw : ∀ a b, H a b → 0 ≤ w a b) :
    ∀ L : List V, Adj H L → 0 ≤ W w L
  | [] , _ => le_refl _
  | [_], _ => le_refl _
  | a :: b :: t, h => by
    simp only [Adj] at h; simp only [W]
    have := W_nonneg H w hw (b :: t) h.2; have := hw a b h.1; linarith

lemma dup_split : ∀ l : List V, ¬ l.Nodup → ∃ A x B C, l = A ++ x :: (B ++ x :: C)
  | [], h => absurd List.nodup_nil h
  | a :: t, h => by
    by_cases ha : a ∈ t
    · obtain ⟨B, C, hBC⟩ := List.append_of_mem ha
      exact ⟨[], a, B, C, by simp [hBC]⟩
    · have ht : ¬ t.Nodup := fun hn => h (List.nodup_cons.mpr ⟨ha, hn⟩)
      obtain ⟨A, x, B, C, hl⟩ := dup_split t ht
      exact ⟨a :: A, x, B, C, by simp [hl]⟩

/-! ## 298.2 constructive extraction of a simple odd cycle -/
theorem extract_odd (H : V → V → Prop) (w : V → V → ℚ) (hw : ∀ a b, H a b → 0 ≤ w a b) :
    ∀ n (s : V) (mid : List V), mid.length = n → Adj H (s :: (mid ++ [s])) → Odd (mid.length + 1) →
      ∃ s' mid', (s' :: mid').Nodup ∧ Adj H (s' :: (mid' ++ [s'])) ∧ Odd (mid'.length + 1) ∧
        W w (s' :: (mid' ++ [s'])) ≤ W w (s :: (mid ++ [s])) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro s mid hn hadj hodd
  by_cases hnd : (s :: mid).Nodup
  · exact ⟨s, mid, hnd, hadj, hodd, le_refl _⟩
  obtain ⟨A, x, B, C, hd⟩ := dup_split _ hnd
  -- both pieces: inner closed walk at x with middle B; outer closed walk at s with middle `mo`
  have key : ∃ mo : List V, B.length + 1 + (mo.length + 1) = mid.length + 1 ∧
      Adj H (x :: (B ++ [x])) ∧ Adj H (s :: (mo ++ [s])) ∧
      W w (x :: (B ++ [x])) + W w (s :: (mo ++ [s])) = W w (s :: (mid ++ [s])) := by
    rcases A with _ | ⟨a, A'⟩
    · simp only [List.nil_append, List.cons.injEq] at hd
      obtain ⟨rfl, rfl⟩ := hd
      have e : s :: ((B ++ s :: C) ++ [s]) = (s :: B) ++ s :: (C ++ [s]) := by simp
      refine ⟨C, by simp; omega, ?_, ?_, ?_⟩
      · have := (Adj_split H s (C ++ [s]) (s :: B)).mp (e ▸ hadj); simpa using this.1
      · have := (Adj_split H s (C ++ [s]) (s :: B)).mp (e ▸ hadj); simpa using this.2
      · rw [e, W_split w s (C ++ [s]) (s :: B)]; simp
    · simp only [List.cons_append, List.cons.injEq] at hd
      obtain ⟨rfl, rfl⟩ := hd
      have e1 : s :: ((A' ++ x :: (B ++ x :: C)) ++ [s]) = (s :: A') ++ x :: (B ++ x :: (C ++ [s])) := by simp
      have e2 : x :: (B ++ x :: (C ++ [s])) = (x :: B) ++ x :: (C ++ [s]) := by simp
      have e3 : s :: ((A' ++ x :: C) ++ [s]) = (s :: A') ++ x :: (C ++ [s]) := by simp
      have h1 := (Adj_split H x _ (s :: A')).mp (e1 ▸ hadj)
      have h2 := (Adj_split H x (C ++ [s]) (x :: B)).mp (e2 ▸ h1.2)
      refine ⟨A' ++ x :: C, by simp; omega, by simpa using h2.1, ?_, ?_⟩
      · rw [e3]; exact (Adj_split H x _ (s :: A')).mpr ⟨h1.1, h2.2⟩
      · rw [e1, W_split w x _ (s :: A'), e2, W_split w x (C ++ [s]) (x :: B), e3, W_split w x _ (s :: A')]
        simp only [List.cons_append]; ring
  obtain ⟨mo, hlen, hai, hao, hW⟩ := key
  have hBn : B.length < n := by omega
  have hon : mo.length < n := by omega
  have hwi := W_nonneg H w hw _ hai
  have hwo := W_nonneg H w hw _ hao
  rcases Nat.even_or_odd (B.length + 1) with he | ho
  · have hoo : Odd (mo.length + 1) := by
      obtain ⟨k, hk⟩ := hodd; obtain ⟨j, hj⟩ := he; exact ⟨k - j, by omega⟩
    obtain ⟨s', mid', h1, h2, h3, h4⟩ := ih _ hon s mo rfl hao hoo
    exact ⟨s', mid', h1, h2, h3, by linarith⟩
  · obtain ⟨s', mid', h1, h2, h3, h4⟩ := ih _ hBn x B rfl hai ho
    exact ⟨s', mid', h1, h2, h3, by linarith⟩

theorem simple_len_ge_three (H : V → V → Prop) (hirr : ∀ a, ¬ H a a) (s : V) (mid : List V)
    (hadj : Adj H (s :: (mid ++ [s]))) (hodd : Odd (mid.length + 1)) : 3 ≤ mid.length + 1 := by
  rcases mid with _ | ⟨b, _ | ⟨c, t⟩⟩
  · simp [Adj] at hadj; exact absurd hadj (hirr s)
  · simp at hodd; exact absurd hodd (by decide)
  · simp

/-! ## 298.1 the owner's weights: wheel inequality ⇔ weight bound -/
section Wheel
variable (x : V → ℚ) (z : ℚ)

def ow (u v : V) : ℚ := 1 - z - x u - x v

lemma open_weight : ∀ (a : V) (mid : List V) (e : V),
    W (ow x z) (a :: (mid ++ [e])) = (mid.length + 1) * (1 - z) - 2 * ((a :: mid).map x).sum - x e + x a
  | a, [], e => by simp [W, ow]; ring
  | a, b :: mid, e => by
    have ih := open_weight b mid e
    simp only [List.cons_append, W] at ih ⊢
    rw [ih]; simp [ow]; ring

theorem closed_weight (s : V) (mid : List V) :
    W (ow x z) (s :: (mid ++ [s])) = (mid.length + 1) * (1 - z) - 2 * ((s :: mid).map x).sum := by
  rw [open_weight]; ring

theorem wheel_iff_weight (s : V) (mid : List V) (m : ℕ) (hm : mid.length + 1 = 2 * m + 1) :
    (m : ℚ) * z + ((s :: mid).map x).sum ≤ m ↔ 1 - z ≤ W (ow x z) (s :: (mid ++ [s])) := by
  have hl : ((mid.length : ℚ) + 1) = 2 * m + 1 := by exact_mod_cast hm
  have e : W (ow x z) (s :: (mid ++ [s])) - (1 - z) = 2 * (m - ((m : ℚ) * z + ((s :: mid).map x).sum)) := by
    rw [closed_weight, hl]; ring
  constructor <;> intro h <;> linarith
end Wheel

/-! ## 298.3 exact separation criterion (hub z, neighbourhood graph H = G[N(z)]) -/
theorem separation_exact (H : V → V → Prop) (x : V → ℚ) (z : ℚ) (hw : ∀ a b, H a b → 0 ≤ ow x z a b) :
    (∃ s mid, (s :: mid).Nodup ∧ Adj H (s :: (mid ++ [s])) ∧ Odd (mid.length + 1) ∧
        ∀ m : ℕ, mid.length + 1 = 2 * m + 1 → (m : ℚ) < m * z + ((s :: mid).map x).sum) ↔
    (∃ s mid, Adj H (s :: (mid ++ [s])) ∧ Odd (mid.length + 1) ∧ W (ow x z) (s :: (mid ++ [s])) < 1 - z) := by
  constructor
  · rintro ⟨s, mid, -, ha, ho, hv⟩
    obtain ⟨m, hm⟩ := ho
    refine ⟨s, mid, ha, ⟨m, hm⟩, ?_⟩
    have := hv m (by omega)
    by_contra hc; replace hc := not_lt.mp hc
    exact absurd ((wheel_iff_weight x z s mid m (by omega)).mpr hc) (not_le.mpr this)
  · rintro ⟨s, mid, ha, ho, hW⟩
    obtain ⟨s', mid', hnd, ha', ho', hle⟩ := extract_odd H (ow x z) hw _ s mid rfl ha ho
    refine ⟨s', mid', hnd, ha', ho', fun m hm => ?_⟩
    by_contra hc; replace hc := not_lt.mp hc
    have := (wheel_iff_weight x z s' mid' m hm).mp hc
    linarith

/-! ## 298.4 potential certificates on the double cover -/
def par (n : ℕ) (q : Bool) : Bool := if n % 2 = 0 then q else !q

def lastOf : V → List V → V
  | a, [] => a
  | _, b :: t => lastOf b t

lemma lastOf_append (e : V) : ∀ (a : V) (l : List V), lastOf a (l ++ [e]) = e
  | _, [] => rfl
  | _, b :: t => lastOf_append e b t

lemma par_succ (n : ℕ) (q : Bool) : par (n + 1) q = par n (!q) := by
  unfold par; rcases Nat.mod_two_eq_zero_or_one n with h | h
  · have : (n + 1) % 2 = 1 := by omega
    simp [h, this]
  · have : (n + 1) % 2 = 0 := by omega
    simp [h, this]

theorem potential_bound (H : V → V → Prop) (w : V → V → ℚ) (p : V → Bool → ℚ)
    (hp : ∀ a b, H a b → ∀ q, p b (!q) ≤ p a q + w a b) :
    ∀ (t : List V) (a : V) (q : Bool), Adj H (a :: t) → p (lastOf a t) (par t.length q) ≤ p a q + W w (a :: t)
  | [], a, q, _ => by simp [lastOf, par, W]
  | b :: t, a, q, h => by
    simp only [Adj] at h
    have ih := potential_bound H w p hp t b (!q) h.2
    have hab := hp a b h.1 q
    simp only [lastOf, List.length_cons, par_succ, W]
    linarith

theorem no_violation_of_potential (H : V → V → Prop) (x : V → ℚ) (z : ℚ) (p : V → Bool → ℚ) (s : V)
    (hp : ∀ a b, H a b → ∀ q, p b (!q) ≤ p a q + ow x z a b) (hs : 1 - z ≤ p s true - p s false)
    (mid : List V) (ha : Adj H (s :: (mid ++ [s]))) (ho : Odd (mid.length + 1)) :
    1 - z ≤ W (ow x z) (s :: (mid ++ [s])) := by
  have := potential_bound H (ow x z) p hp (mid ++ [s]) s false ha
  rw [lastOf_append] at this
  have hpar : par (mid ++ [s]).length false = true := by
    obtain ⟨k, hk⟩ := ho; simp only [List.length_append, List.length_singleton, par]
    have : (mid.length + 1) % 2 = 1 := by omega
    simp [this]
  rw [hpar] at this; linarith

/-! ## 298.5 bipartite neighbourhood ⇒ no odd closed walk (hub has no odd wheel) -/
theorem bipartite_no_odd (H : V → V → Prop) (c : V → Bool) (hc : ∀ a b, H a b → c b = !c a)
    (s : V) (mid : List V) (ha : Adj H (s :: (mid ++ [s]))) : ¬ Odd (mid.length + 1) := by
  intro ho
  -- the 0/1 potential p v q = if c v = q then 0 else 1 ... realised via `potential_bound` with weight 0
  have key : ∀ (t : List V) (a : V) (q : Bool), Adj H (a :: t) → c (lastOf a t) = par t.length (c a) := by
    intro t; induction t with
    | nil => intro a q _; simp [lastOf, par]
    | cons b t ih =>
      intro a q h; simp only [Adj] at h
      simp only [lastOf, List.length_cons, par_succ]; rw [ih b q h.2, hc a b h.1]
  have := key (mid ++ [s]) s true ha
  rw [lastOf_append] at this
  obtain ⟨k, hk⟩ := ho
  have h1 : (mid ++ [s]).length % 2 = 1 := by simp; omega
  simp [par] at this; omega

end PNP001.T298

#print axioms PNP001.T298.extract_odd
#print axioms PNP001.T298.simple_len_ge_three
#print axioms PNP001.T298.wheel_iff_weight
#print axioms PNP001.T298.separation_exact
#print axioms PNP001.T298.no_violation_of_potential
#print axioms PNP001.T298.bipartite_no_odd
