module

public import Erdos702.Decomposition
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Main Proof of Erdős Problem #702 (`JSP-000572`, Frankl 1977)

Assembles Regime I (near-star stability via missing sets + universal coarse bound)
and Regime II (non-star bound via the matching decomposition and pure natural-number
binomial inequalities) to prove `erdos_702` and `erdos_702.variants.all_n_false`.
-/

@[expose] public section

open Filter Finset

namespace Erdos702

/-! ### Elementary Natural-Number Binomial & Power Helpers -/

lemma factorial_mul_choose_le_pow (a r : ℕ) : r.factorial * a.choose r ≤ a ^ r := by
  rw [← Nat.descFactorial_eq_factorial_mul_choose]
  exact Nat.descFactorial_le_pow a r

lemma sub_pow_le_descFactorial (a r : ℕ) : (a - r) ^ r ≤ a.descFactorial r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.descFactorial_succ, pow_succ']
    have h1 : a - (r + 1) ≤ a - r := by omega
    have h2 : (a - (r + 1)) ^ r ≤ (a - r) ^ r := Nat.pow_le_pow_left h1 r
    exact Nat.mul_le_mul h1 (h2.trans ih)

lemma sub_pow_le_factorial_mul_choose (a r : ℕ) : (a - r) ^ r ≤ r.factorial * a.choose r := by
  rw [← Nat.descFactorial_eq_factorial_mul_choose]
  exact sub_pow_le_descFactorial a r

/-- Pure-`ℕ` Bernoulli lower bound: `a ^ d ≤ (a - b) ^ d + d * b * a ^ (d - 1)` when `b ≤ a`. -/
lemma pow_le_sub_pow_add (a b d : ℕ) (hba : b ≤ a) :
    a ^ d ≤ (a - b) ^ d + d * b * a ^ (d - 1) := by
  induction d with
  | zero => simp
  | succ d ih =>
    cases d with
    | zero =>
      simp only [zero_add, pow_one, Nat.sub_self, pow_zero, one_mul, mul_one]
      exact (Nat.sub_add_cancel hba).symm.le
    | succ d =>
      have hsub_le : (a - b) ^ (d + 1) ≤ a ^ (d + 1) := Nat.pow_le_pow_left (Nat.sub_le a b) _
      have hmul_sub : a * (a - b) ^ (d + 1) = (a - b) ^ (d + 2) + b * (a - b) ^ (d + 1) := by
        conv_lhs => arg 1; rw [← Nat.sub_add_cancel hba]
        rw [add_mul, ← pow_succ']
      calc a ^ (d + 2)
          = a * a ^ (d + 1) := by rw [pow_succ']
        _ ≤ a * ((a - b) ^ (d + 1) + (d + 1) * b * a ^ d) := Nat.mul_le_mul_left a ih
        _ = a * (a - b) ^ (d + 1) + (d + 1) * b * (a * a ^ d) := by ring
        _ = (a - b) ^ (d + 2) + b * (a - b) ^ (d + 1) + (d + 1) * b * a ^ (d + 1) := by
            rw [hmul_sub, ← pow_succ']
        _ ≤ (a - b) ^ (d + 2) + b * a ^ (d + 1) + (d + 1) * b * a ^ (d + 1) :=
            Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_left b hsub_le) _) _
        _ = (a - b) ^ (d + 2) + (d + 2) * b * a ^ (d + 1) := by ring

lemma pow_le_two_mul_sub_pow (a b d : ℕ) (h : 2 * d * b ≤ a) :
    a ^ d ≤ 2 * (a - b) ^ d := by
  cases d with
  | zero => simp
  | succ d =>
    have hba : b ≤ a := by nlinarith
    have h1 := pow_le_sub_pow_add a b (d + 1) hba
    simp only [add_tsub_cancel_right] at h1
    have h2 : 2 * ((d + 1) * b * a ^ d) ≤ a ^ (d + 1) := by
      calc 2 * ((d + 1) * b * a ^ d) = (2 * (d + 1) * b) * a ^ d := by ring
        _ ≤ a * a ^ d := Nat.mul_le_mul_right _ h
        _ = a ^ (d + 1) := (pow_succ' a d).symm
    omega

/-- Binomial gap for Subcase IIa-2: for `d ≥ 2`,
`8 * r ^ d + d * (d - 1) * y ^ 2 * r ^ (d - 2) + 2 * y ^ d ≤ 8 * (r + y) ^ d`. -/
lemma binom_gap_two_or_more (r y d : ℕ) (hd : 2 ≤ d) :
    8 * r ^ d + d * (d - 1) * y ^ 2 * r ^ (d - 2) + 2 * y ^ d ≤ 8 * (r + y) ^ d := by
  by_cases hd2 : d = 2
  · subst hd2
    have h1 : 8 * (r + y) ^ 2 = 8 * r ^ 2 + 16 * r * y + 8 * y ^ 2 := by ring
    simp only [Nat.reduceSub, pow_zero, mul_one, h1]
    omega
  · have hd3 : 3 ≤ d := by omega
    rw [add_pow]
    have h0_mem : 0 ∈ Finset.range (d + 1) := mem_range.mpr (by omega)
    have hdm2_mem : d - 2 ∈ Finset.range (d + 1) := mem_range.mpr (by omega)
    have hd_mem : d ∈ Finset.range (d + 1) := mem_range.mpr (by omega)
    have hsub : ({0, d - 2, d} : Finset ℕ) ⊆ Finset.range (d + 1) := by
      intro j hj
      rcases mem_insert.mp hj with rfl | hj
      · exact h0_mem
      · rcases mem_insert.mp hj with rfl | hj
        · exact hdm2_mem
        · rw [mem_singleton.mp hj]; exact hd_mem
    have hsum := Finset.sum_le_sum_of_subset
      (f := fun m => r ^ m * y ^ (d - m) * d.choose m) hsub
    have hne0m : (0 : ℕ) ∉ ({d - 2, d} : Finset ℕ) := by simp; omega
    have hnemd : (d - 2 : ℕ) ∉ ({d} : Finset ℕ) := by simp; omega
    rw [sum_insert hne0m, sum_insert hnemd, sum_singleton] at hsum
    have hterm_0 : r ^ 0 * y ^ (d - 0) * d.choose 0 = y ^ d := by simp
    have hterm_d : r ^ d * y ^ (d - d) * d.choose d = r ^ d := by simp
    rw [hterm_0, hterm_d] at hsum
    have hch : d.choose (d - 2) = d.choose 2 := Nat.choose_symm (by omega)
    have hch2 : 2 * d.choose 2 = d * (d - 1) := by
      have hdesc := Nat.descFactorial_eq_factorial_mul_choose d 2
      have hval : d.descFactorial 2 = d * (d - 1) := by
        rw [Nat.descFactorial_succ, Nat.descFactorial_one]; ring
      rw [hval, show Nat.factorial 2 = 2 by rfl] at hdesc
      exact hdesc.symm
    have hd_sub : d - (d - 2) = 2 := by omega
    have hmid : 8 * (r ^ (d - 2) * y ^ (d - (d - 2)) * d.choose (d - 2)) =
        4 * (d * (d - 1) * y ^ 2 * r ^ (d - 2)) := by
      rw [hd_sub, hch]
      calc 8 * (r ^ (d - 2) * y ^ 2 * d.choose 2)
          = 4 * ((2 * d.choose 2) * y ^ 2 * r ^ (d - 2)) := by ring
        _ = 4 * (d * (d - 1) * y ^ 2 * r ^ (d - 2)) := by rw [hch2]
    have hmul8 := Nat.mul_le_mul_left 8 hsum
    rw [mul_add, mul_add, hmid] at hmul8
    simp only [Nat.cast_id]
    omega

lemma factorial_split_two (d : ℕ) (hd : 2 ≤ d) :
    d.factorial = d * (d - 1) * (d - 2).factorial := by
  have h1 : d = (d - 1) + 1 := by omega
  have h2 : d - 1 = (d - 2) + 1 := by omega
  conv_lhs => rw [h1, Nat.factorial_succ, h2, Nat.factorial_succ]
  rw [← h2, ← h1]
  ring

/-! ### Regime I: Missing-Sets Double Counting -/

lemma missing_sets_lower_bound {α : Type*} [DecidableEq α] {V E₁ : Finset α}
    {𝓕 𝓕' : Finset (Finset α)} {k : ℕ}
    (hunif : 𝓕.IsUniform k) (hAvoid : AvoidsOne 𝓕) (hV : OnGround 𝓕 V) (hk : 4 ≤ k)
    (hE₁V : E₁ ⊆ V) (hE₁card : E₁.card = 2)
    (h𝓕'sub : 𝓕' ⊆ 𝓕) (h𝓕'disj : ∀ F ∈ 𝓕', Disjoint F E₁) :
    let d := k - 2
    let Missing := (V \ E₁).powersetCard d \ link 𝓕 E₁
    (𝓕'.biUnion id).card * (V.card - 2 - k).choose (d - 1) ≤ d * Missing.card := by
  intro d Missing
  let V' : Finset α := 𝓕'.biUnion id
  let Pairs : Finset (α × Finset α) := (V' ×ˢ Missing).filter (fun p => p.1 ∈ p.2)
  have hupper : Pairs.card ≤ d * Missing.card := by
    have hcov : Pairs ⊆ Missing.biUnion (fun S => S.image (fun x => (x, S))) := by
      intro p hp
      obtain ⟨hp_prod, hxp⟩ := mem_filter.mp hp
      obtain ⟨_, hSM⟩ := mem_product.mp hp_prod
      exact mem_biUnion.mpr ⟨p.2, hSM, mem_image.mpr ⟨p.1, hxp, rfl⟩⟩
    calc Pairs.card
        ≤ (Missing.biUnion (fun S => S.image (fun x => (x, S)))).card := card_le_card hcov
      _ ≤ ∑ S ∈ Missing, (S.image (fun x => (x, S))).card := card_biUnion_le
      _ ≤ ∑ S ∈ Missing, S.card := sum_le_sum (fun _ _ => card_image_le)
      _ = ∑ _S ∈ Missing, d := sum_congr rfl (fun S hS => (mem_powersetCard.mp (mem_sdiff.mp hS).1).2)
      _ = d * Missing.card := by simp [mul_comm]
  have hlower : V'.card * (V.card - 2 - k).choose (d - 1) ≤ Pairs.card := by
    have hperX : ∀ x ∈ V', (V.card - 2 - k).choose (d - 1) ≤
        (Pairs.filter (fun p => p.1 = x)).card := by
      intro x hxV'
      obtain ⟨F, hF', hxF⟩ := mem_biUnion.mp hxV'
      have hF : F ∈ 𝓕 := h𝓕'sub hF'
      have hFE₁ : Disjoint F E₁ := h𝓕'disj F hF'
      have hF_sub : F ⊆ V \ E₁ := by
        intro z hz
        exact mem_sdiff.mpr ⟨hV F hF hz, Finset.disjoint_left.mp hFE₁ hz⟩
      let Tset : Finset (Finset α) := ((V \ E₁) \ F).powersetCard (d - 1)
      let emb : Finset α → α × Finset α := fun T => (x, insert x T)
      have hinj : Set.InjOn emb (Tset : Set (Finset α)) := by
        intro T₁ hT₁ T₂ hT₂ hEq
        have h1 : insert x T₁ = insert x T₂ := congrArg Prod.snd hEq
        have hx₁ : x ∉ T₁ := fun hx => (mem_sdiff.mp ((mem_powersetCard.mp hT₁).1 hx)).2 hxF
        have hx₂ : x ∉ T₂ := fun hx => (mem_sdiff.mp ((mem_powersetCard.mp hT₂).1 hx)).2 hxF
        have := congrArg (fun S => S.erase x) h1
        simpa [erase_insert hx₁, erase_insert hx₂] using this
      have hmaps : Tset.image emb ⊆ Pairs.filter (fun p => p.1 = x) := by
        intro p hp
        obtain ⟨T, hT, rfl⟩ := mem_image.mp hp
        obtain ⟨hT_sub, hT_card⟩ := mem_powersetCard.mp hT
        have hxnotT : x ∉ T := fun hx => (mem_sdiff.mp (hT_sub hx)).2 hxF
        have hS_sub : insert x T ⊆ V \ E₁ :=
          insert_subset (hF_sub hxF) (hT_sub.trans sdiff_subset)
        have hS_card : (insert x T).card = d := by
          rw [card_insert_of_notMem hxnotT, hT_card]; omega
        have hS_not_link : insert x T ∉ link 𝓕 E₁ := by
          intro hlink
          obtain ⟨_, hSE₁⟩ := mem_link.mp hlink
          have hinter : (insert x T ∪ E₁) ∩ F = {x} := by
            ext z
            simp only [mem_inter, mem_union, mem_insert, mem_singleton]
            constructor
            · rintro ⟨(rfl | hzT) | hzE, hzF⟩
              · rfl
              · exact ((mem_sdiff.mp (hT_sub hzT)).2 hzF).elim
              · exact (Finset.disjoint_left.mp hFE₁ hzF hzE).elim
            · rintro rfl
              exact ⟨Or.inl (Or.inl rfl), hxF⟩
          have hbad := hAvoid _ hSE₁ F hF
          rw [hinter, card_singleton] at hbad
          exact hbad rfl
        have hS_miss : insert x T ∈ Missing :=
          mem_sdiff.mpr ⟨mem_powersetCard.mpr ⟨hS_sub, hS_card⟩, hS_not_link⟩
        exact mem_filter.mpr
          ⟨mem_filter.mpr ⟨mem_product.mpr ⟨hxV', hS_miss⟩, mem_insert_self x T⟩, rfl⟩
      have hcard_dom : ((V \ E₁) \ F).card = V.card - 2 - k := by
        rw [card_sdiff_of_subset hF_sub, card_sdiff_of_subset hE₁V, hE₁card, hunif F hF]
      calc (V.card - 2 - k).choose (d - 1)
          = Tset.card := by rw [card_powersetCard, hcard_dom]
        _ = (Tset.image emb).card := (card_image_of_injOn hinj).symm
        _ ≤ (Pairs.filter (fun p => p.1 = x)).card := card_le_card hmaps
    have hdisj_fib : Set.Pairwise (V' : Set α)
        (fun x₁ x₂ => Disjoint (Pairs.filter (fun p => p.1 = x₁)) (Pairs.filter (fun p => p.1 = x₂))) := by
      intro x₁ _ x₂ _ hne
      rw [Finset.disjoint_left]
      intro p hp₁ hp₂
      exact hne ((mem_filter.mp hp₁).2.symm.trans (mem_filter.mp hp₂).2)
    have hsub_tot : V'.biUnion (fun x => Pairs.filter (fun p => p.1 = x)) ⊆ Pairs :=
      biUnion_subset.mpr (fun _ _ => filter_subset _ _)
    calc V'.card * (V.card - 2 - k).choose (d - 1)
        = ∑ _x ∈ V', (V.card - 2 - k).choose (d - 1) := by simp
      _ ≤ ∑ x ∈ V', (Pairs.filter (fun p => p.1 = x)).card := sum_le_sum hperX
      _ = (V'.biUnion (fun x => Pairs.filter (fun p => p.1 = x))).card :=
          (card_biUnion hdisj_fib).symm
      _ ≤ Pairs.card := card_le_card hsub_tot
  exact hlower.trans hupper

/-! ### Pure-`ℕ` Algebraic Closers for Regime II (Opaque Parameters for Fast Checking) -/

/-- Algebraic closer: if `A * d! * F ≤ (A - g) * n^d + A * d! * C * n^(d-1)`,
`n^d ≤ d! * B + d * k * n^(d-1)`, `1 ≤ g`, and `A * d * k + A * d! * C ≤ n`, then `F ≤ B`. -/
lemma close_with_gap {A g d k C n F B : ℕ}
    (hA : 0 < A) (hd : 1 ≤ d) (hg : 1 ≤ g) (hgA : g ≤ A)
    (hF : A * d.factorial * F ≤ (A - g) * n ^ d + A * d.factorial * C * n ^ (d - 1))
    (hB : n ^ d ≤ d.factorial * B + d * k * n ^ (d - 1))
    (hn : A * d * k + A * d.factorial * C ≤ n) : F ≤ B := by
  have hmul : A * d.factorial * F ≤ A * d.factorial * B := by
    have hgap : (A * d * k + A * d.factorial * C) * n ^ (d - 1) ≤ n ^ d := by
      have hd1 : d = (d - 1) + 1 := by omega
      conv_rhs => rw [hd1, pow_succ']
      exact Nat.mul_le_mul_right _ hn
    have h2 : A * n ^ d ≤ A * d.factorial * B + A * d * k * n ^ (d - 1) := by
      have := Nat.mul_le_mul_left A hB
      linarith
    have hsplit : A * n ^ d = (A - g) * n ^ d + g * n ^ d := by
      rw [← add_mul, Nat.sub_add_cancel hgA]
    have hgn : n ^ d ≤ g * n ^ d := Nat.le_mul_of_pos_left _ (by omega)
    nlinarith
  exact Nat.le_of_mul_le_mul_left hmul (Nat.mul_pos hA (Nat.factorial_pos d))

lemma T2_bound_when_m_small {P d m r n T2 : ℕ} (hd : 2 ≤ d) (hP : 0 < P)
    (hd2P : d * (d - 1) ≤ P) (hrn : r ≤ n) (hm_small : P * (2 * m) ≤ n)
    (hT2_raw : 2 * d.factorial * T2 ≤ d * (d - 1) * m ^ 2 * r ^ (d - 2)) :
    8 * P * d.factorial * T2 ≤ n ^ d := by
  have h4P2m2 : 4 * P ^ 2 * m ^ 2 ≤ n ^ 2 := by
    have : (P * (2 * m)) ^ 2 ≤ n ^ 2 := Nat.pow_le_pow_left hm_small 2
    nlinarith
  have hstep : P * (8 * P * d.factorial * T2) ≤ P * n ^ d := by
    calc P * (8 * P * d.factorial * T2)
        = 4 * P ^ 2 * (2 * d.factorial * T2) := by ring
      _ ≤ 4 * P ^ 2 * (d * (d - 1) * m ^ 2 * r ^ (d - 2)) :=
          Nat.mul_le_mul_left _ hT2_raw
      _ = d * (d - 1) * (4 * P ^ 2 * m ^ 2) * r ^ (d - 2) := by ring
      _ ≤ P * n ^ 2 * n ^ (d - 2) :=
          Nat.mul_le_mul (Nat.mul_le_mul hd2P h4P2m2) (Nat.pow_le_pow_left hrn _)
      _ = P * (n ^ 2 * n ^ (d - 2)) := by ring
      _ = P * n ^ d := by rw [← pow_add, show 2 + (d - 2) = d by omega]
  exact Nat.le_of_mul_le_mul_left hstep hP

lemma regime_two_a2_close {P d k C_err n m r T1 T2 F B : ℕ}
    (hd : 2 ≤ d) (hP : 1 ≤ P) (hrm : r + 2 * m = n) (hm_big : n < P * (2 * m))
    (hF : F ≤ T1 + T2 + C_err * n ^ (d - 1))
    (hT1 : d.factorial * T1 ≤ r ^ d)
    (hT2 : 2 * d.factorial * T2 ≤ d * (d - 1) * m ^ 2 * r ^ (d - 2))
    (hB : n ^ d ≤ d.factorial * B + d * k * n ^ (d - 1))
    (hn : 8 * P ^ d * d * k + 8 * P ^ d * d.factorial * C_err ≤ n) : F ≤ B := by
  have hT2_y : 8 * d.factorial * T2 ≤ d * (d - 1) * (2 * m) ^ 2 * r ^ (d - 2) := by
    calc 8 * d.factorial * T2 = 4 * (2 * d.factorial * T2) := by ring
      _ ≤ 4 * (d * (d - 1) * m ^ 2 * r ^ (d - 2)) := Nat.mul_le_mul_left 4 hT2
      _ = d * (d - 1) * (2 * m) ^ 2 * r ^ (d - 2) := by ring
  have hbinom := binom_gap_two_or_more r (2 * m) d hd
  rw [hrm] at hbinom
  have hcomb : 8 * d.factorial * (T1 + T2) + 2 * (2 * m) ^ d ≤ 8 * n ^ d := by
    have : 8 * d.factorial * (T1 + T2) = 8 * (d.factorial * T1) + 8 * d.factorial * T2 := by ring
    omega
  have hnd_le : n ^ d ≤ P ^ d * (2 * m) ^ d := by
    rw [← mul_pow]
    exact Nat.pow_le_pow_left hm_big.le d
  have hPd_pos : 1 ≤ P ^ d := Nat.one_le_pow d P hP
  have h1 : 8 * P ^ d * d.factorial * (T1 + T2) + 2 * n ^ d ≤ 8 * P ^ d * n ^ d := by
    have hm1 := Nat.mul_le_mul_left (P ^ d) hcomb
    have hm2 : 2 * n ^ d ≤ P ^ d * (2 * (2 * m) ^ d) := by
      calc 2 * n ^ d ≤ 2 * (P ^ d * (2 * m) ^ d) := Nat.mul_le_mul_left 2 hnd_le
        _ = P ^ d * (2 * (2 * m) ^ d) := by ring
    calc 8 * P ^ d * d.factorial * (T1 + T2) + 2 * n ^ d
        ≤ P ^ d * (8 * d.factorial * (T1 + T2)) + P ^ d * (2 * (2 * m) ^ d) := by
          have : 8 * P ^ d * d.factorial * (T1 + T2) = P ^ d * (8 * d.factorial * (T1 + T2)) := by ring
          omega
      _ = P ^ d * (8 * d.factorial * (T1 + T2) + 2 * (2 * m) ^ d) := by rw [← mul_add]
      _ ≤ P ^ d * (8 * n ^ d) := hm1
      _ = 8 * P ^ d * n ^ d := by ring
  have hsplit : 8 * P ^ d * n ^ d = (8 * P ^ d - 2) * n ^ d + 2 * n ^ d := by
    have hge2 : 2 ≤ 8 * P ^ d := by omega
    rw [← add_mul, Nat.sub_add_cancel hge2]
  have h2 : 8 * P ^ d * d.factorial * (T1 + T2) ≤ (8 * P ^ d - 2) * n ^ d := by omega
  have hF_bd : 8 * P ^ d * d.factorial * F ≤
      (8 * P ^ d - 2) * n ^ d + 8 * P ^ d * d.factorial * C_err * n ^ (d - 1) := by
    calc 8 * P ^ d * d.factorial * F
        ≤ 8 * P ^ d * d.factorial * (T1 + T2 + C_err * n ^ (d - 1)) := Nat.mul_le_mul_left _ hF
      _ = 8 * P ^ d * d.factorial * (T1 + T2) + 8 * P ^ d * d.factorial * C_err * n ^ (d - 1) := by ring
      _ ≤ (8 * P ^ d - 2) * n ^ d + 8 * P ^ d * d.factorial * C_err * n ^ (d - 1) :=
          Nat.add_le_add_right h2 _
  exact close_with_gap (A := 8 * P ^ d) (g := 2) (by omega) (by omega)
    (by omega) (by omega) hF_bd hB hn

/-! ### Main Theorem (Frankl 1977 / Erdős Problem #702) -/

/-- Exact contrapositive of Erdős Problem #702 for any `k ≥ 4` and sufficiently large `n`:
every `k`-uniform 1-avoiding family on `Fin n` has size at most `(n - 2).choose (k - 2)`. -/
theorem erdos_702_contrapositive (k : ℕ) (hk : 4 ≤ k) :
    ∃ N₀ : ℕ, ∀ n ≥ N₀, ∀ 𝓕 : Finset (Finset (Fin n)),
      𝓕.IsUniform k → AvoidsOne 𝓕 → 𝓕.card ≤ (n - 2).choose (k - 2) := by
  let d : ℕ := k - 2
  have hd : 2 ≤ d := by omega
  obtain ⟨D, hD⟩ := universal_coarse_bound.{0} k hk
  obtain ⟨C_err, hdec⟩ := decomposition_bound.{0} k hk
  let Q : ℕ := 8 * d.factorial * D + 16
  let P : ℕ := 8 * d ^ 2 * Q
  have hQ_ge : 16 ≤ Q := by dsimp [Q]; omega
  have hP_ge : 32 * Q ≤ P := by
    have : 4 ≤ d ^ 2 := by nlinarith
    dsimp [P]; nlinarith
  have hd2_le_P : d * (d - 1) ≤ P := by
    have h1 : d * (d - 1) ≤ d ^ 2 := by
      rw [pow_two]; exact Nat.mul_le_mul_left d (Nat.sub_le d 1)
    dsimp [P]; nlinarith
  let N₀ : ℕ := max (8 * d * k + 10)
    (8 * P ^ d * d * k + 8 * P ^ d * d.factorial * C_err + 10)
  refine ⟨N₀, ?_⟩
  intro n hn 𝓕 hunif hAvoid
  let V : Finset (Fin n) := Finset.univ
  have hVcard : V.card = n := card_fin n
  have hV : OnGround 𝓕 V := fun F _ => subset_univ F
  have hn_pos : 0 < n := by
    have : 10 ≤ N₀ := le_trans (by omega) (le_max_left _ _)
    omega
  have hn_8dk : 8 * d * k ≤ n := by
    have : 8 * d * k ≤ N₀ := le_trans (by omega) (le_max_left _ _)
    omega
  have hn_big : 8 * P ^ d * d * k + 8 * P ^ d * d.factorial * C_err ≤ n := by
    have : 8 * P ^ d * d * k + 8 * P ^ d * d.factorial * C_err ≤ N₀ :=
      le_trans (by omega) (le_max_right _ _)
    omega
  have hchoose_lower : n ^ d ≤ d.factorial * (n - 2).choose d + d * k * n ^ (d - 1) := by
    have h1 : (n - k) ^ d ≤ d.factorial * (n - 2).choose d := by
      have heq : n - 2 - d = n - k := by omega
      rw [← heq]
      exact sub_pow_le_factorial_mul_choose (n - 2) d
    have h2 : n ^ d ≤ (n - k) ^ d + d * k * n ^ (d - 1) :=
      pow_le_sub_pow_add n k d (by nlinarith)
    omega
  have hchoose_upper : d.factorial * (n - 2).choose d ≤ n ^ d := by
    calc d.factorial * (n - 2).choose d
        ≤ (n - 2) ^ d := factorial_mul_choose_le_pow (n - 2) d
      _ ≤ n ^ d := Nat.pow_le_pow_left (Nat.sub_le n 2) d
  let ℋ : Finset (Finset (Fin n)) := kernels 𝓕 V 2 (k + 1)
  by_cases hReg1 : ∃ E₁ ∈ ℋ, (Q - 1) * (n - 2).choose d ≤ Q * (link 𝓕 E₁).card
  · -- =======================================================================
    -- REGIME I: Near-Star Stability
    -- =======================================================================
    obtain ⟨E₁, hE₁ℋ, hE₁_large⟩ := hReg1
    have hE₁V : E₁ ⊆ V := kernels_onGround E₁ hE₁ℋ
    have hE₁card : E₁.card = 2 := kernels_isUniform E₁ hE₁ℋ
    let 𝓕₁ : Finset (Finset (Fin n)) := 𝓕.filter (fun F => E₁ ⊆ F)
    let 𝓕' : Finset (Finset (Fin n)) := 𝓕.filter (fun F => Disjoint F E₁)
    have hsplit : 𝓕.card ≤ (link 𝓕 E₁).card + 𝓕'.card := by
      have hsub : 𝓕 ⊆ 𝓕₁ ∪ 𝓕' := by
        intro F hF
        rcases subset_or_disjoint_of_kernel_two hunif hAvoid hE₁ℋ hF with h | h
        · exact mem_union_left _ (mem_filter.mpr ⟨hF, h⟩)
        · exact mem_union_right _ (mem_filter.mpr ⟨hF, h⟩)
      calc 𝓕.card ≤ (𝓕₁ ∪ 𝓕').card := card_le_card hsub
        _ ≤ 𝓕₁.card + 𝓕'.card := card_union_le _ _
        _ = (link 𝓕 E₁).card + 𝓕'.card := by rw [card_link_eq]
    let Missing : Finset (Finset (Fin n)) := (V \ E₁).powersetCard d \ link 𝓕 E₁
    have hlink_sub : link 𝓕 E₁ ⊆ (V \ E₁).powersetCard d := by
      intro S hS
      refine mem_powersetCard.mpr ⟨link_onGround hV S hS, ?_⟩
      simpa [hE₁card, d] using link_isUniform hunif S hS
    have hmiss_sum : (link 𝓕 E₁).card + Missing.card = (n - 2).choose d := by
      have h1 := card_sdiff_add_card_eq_card hlink_sub
      rw [card_powersetCard, card_sdiff_of_subset hE₁V, hVcard, hE₁card] at h1
      dsimp only [Missing]
      omega
    suffices h𝓕'_le : 𝓕'.card ≤ Missing.card by
      show 𝓕.card ≤ (n - 2).choose d
      omega
    by_cases h𝓕'0 : 𝓕'.card = 0
    · rw [h𝓕'0]; exact Nat.zero_le _
    let V' : Finset (Fin n) := 𝓕'.biUnion id
    let v : ℕ := V'.card
    have hv_le : v ≤ n := by
      rw [← hVcard]; exact card_le_card (subset_univ _)
    have hmiss_lb : v * (n - 2 - k).choose (d - 1) ≤ d * Missing.card := by
      have h := missing_sets_lower_bound hunif hAvoid hV hk hE₁V hE₁card
        (filter_subset _ _) (fun F hF => (mem_filter.mp hF).2)
      simpa [hVcard, V', v, d, Missing] using h
    have hdm1_fac : d * (d - 1).factorial = d.factorial := Nat.mul_factorial_pred (by omega)
    have hnk_pow : n ^ (d - 1) ≤ 2 * (d - 1).factorial * (n - 2 - k).choose (d - 1) := by
      have h1 : (n - 2 - k - (d - 1)) ^ (d - 1) ≤ (d - 1).factorial * (n - 2 - k).choose (d - 1) :=
        sub_pow_le_factorial_mul_choose (n - 2 - k) (d - 1)
      have hsub_eq : n - 2 - k - (d - 1) = n - (2 * k - 1) := by omega
      rw [hsub_eq] at h1
      have h2 : n ^ (d - 1) ≤ 2 * (n - (2 * k - 1)) ^ (d - 1) := by
        apply pow_le_two_mul_sub_pow
        have hle1 : 2 * (d - 1) ≤ 2 * d := Nat.mul_le_mul_left 2 (Nat.sub_le d 1)
        have hle2 : 2 * k - 1 ≤ 2 * k := Nat.sub_le (2 * k) 1
        have hle3 : 2 * (d - 1) * (2 * k - 1) ≤ 2 * d * (2 * k) := Nat.mul_le_mul hle1 hle2
        linarith
      linarith
    have hmiss_pow : v * n ^ (d - 1) ≤ 2 * d.factorial * Missing.card := by
      calc v * n ^ (d - 1)
          ≤ v * (2 * (d - 1).factorial * (n - 2 - k).choose (d - 1)) :=
            Nat.mul_le_mul_left v hnk_pow
        _ = 2 * (d - 1).factorial * (v * (n - 2 - k).choose (d - 1)) := by ring
        _ ≤ 2 * (d - 1).factorial * (d * Missing.card) := Nat.mul_le_mul_left _ hmiss_lb
        _ = 2 * (d * (d - 1).factorial) * Missing.card := by ring
        _ = 2 * d.factorial * Missing.card := by rw [hdm1_fac]
    have hQ_miss : Q * Missing.card ≤ (n - 2).choose d := by
      have h1 : Q * (link 𝓕 E₁).card + Q * Missing.card = Q * (n - 2).choose d := by
        rw [← Nat.mul_add, hmiss_sum]
      have h2 : (Q - 1) * (n - 2).choose d + (n - 2).choose d = Q * (n - 2).choose d := by
        have hq : Q = (Q - 1) + 1 := by omega
        conv_rhs => rw [hq]
        ring
      omega
    have hQv : Q * v ≤ 2 * n := by
      have hstep : (Q * v) * n ^ (d - 1) ≤ (2 * n) * n ^ (d - 1) := by
        calc (Q * v) * n ^ (d - 1)
            = Q * (v * n ^ (d - 1)) := by ring
          _ ≤ Q * (2 * d.factorial * Missing.card) := Nat.mul_le_mul_left Q hmiss_pow
          _ = 2 * d.factorial * (Q * Missing.card) := by ring
          _ ≤ 2 * d.factorial * (n - 2).choose d := Nat.mul_le_mul_left _ hQ_miss
          _ ≤ 2 * n ^ d := by linarith [hchoose_upper]
          _ = (2 * n) * n ^ (d - 1) := by
              have : n ^ d = n * n ^ (d - 1) := by
                have hd1 : d = (d - 1) + 1 := by omega
                conv_lhs => rw [hd1, pow_succ']
              rw [this]; ring
      exact Nat.le_of_mul_le_mul_right hstep (Nat.pow_pos hn_pos)
    have h𝓕'_coarse : 𝓕'.card ≤ D * v ^ d := by
      apply hD V' 𝓕'
        (fun F hF => hunif F (mem_filter.mp hF).1)
        (avoidsOne_subset (filter_subset _ _) hAvoid)
        (fun F hF => subset_biUnion_of_mem id hF)
    have hQ_cmp : Q * 𝓕'.card ≤ Q * Missing.card := by
      have hQvd : Q * v ^ (d - 1) ≤ 2 * n ^ (d - 1) := by
        have hd2_eq : d - 1 = (d - 2) + 1 := by omega
        calc Q * v ^ (d - 1)
            = (Q * v) * v ^ (d - 2) := by rw [hd2_eq, pow_succ']; ring
          _ ≤ (2 * n) * n ^ (d - 2) :=
              Nat.mul_le_mul hQv (Nat.pow_le_pow_left hv_le _)
          _ = 2 * n ^ (d - 1) := by rw [hd2_eq, pow_succ']; ring
      have hvd_eq : v ^ d = v * v ^ (d - 1) := by
        have hd1 : d = (d - 1) + 1 := by omega
        conv_lhs => rw [hd1, pow_succ']
      calc Q * 𝓕'.card
          ≤ Q * (D * v ^ d) := Nat.mul_le_mul_left Q h𝓕'_coarse
        _ = D * v * (Q * v ^ (d - 1)) := by rw [hvd_eq]; ring
        _ ≤ D * v * (2 * n ^ (d - 1)) := Nat.mul_le_mul_left _ hQvd
        _ = 2 * D * (v * n ^ (d - 1)) := by ring
        _ ≤ 2 * D * (2 * d.factorial * Missing.card) := Nat.mul_le_mul_left _ hmiss_pow
        _ = (4 * d.factorial * D) * Missing.card := by ring
        _ ≤ Q * Missing.card := Nat.mul_le_mul_right _ (by
            dsimp [Q]
            calc 4 * d.factorial * D ≤ 8 * d.factorial * D :=
                  Nat.mul_le_mul_right D (Nat.mul_le_mul_right d.factorial (by omega))
              _ ≤ 8 * d.factorial * D + 16 := Nat.le_add_right _ _)
    exact Nat.le_of_mul_le_mul_left hQ_cmp (by omega)
  · -- =======================================================================
    -- REGIME II: Non-Star Regime
    -- =======================================================================
    push Not at hReg1
    obtain ⟨U, hU_sub, hU_pw, hdecomp_bd⟩ := hdec V 𝓕 hunif hAvoid hV
    let VH : Finset (Fin n) := ℋ.biUnion id
    let R : Finset (Fin n) := V \ VH
    let m : ℕ := ℋ.card
    let r : ℕ := R.card
    have hℋ_pw : Set.Pairwise (ℋ : Set (Finset (Fin n))) Disjoint :=
      kernels_two_pairwise_disjoint hunif hAvoid (by omega)
    have hVH_sub : VH ⊆ V := biUnion_subset.mpr (fun E hE => kernels_onGround E hE)
    have hVH_card : VH.card = 2 * m := by
      dsimp only [VH]
      rw [card_biUnion (t := id) (fun E₁ hE₁ E₂ hE₂ hne => hℋ_pw hE₁ hE₂ hne)]
      calc ∑ E ∈ ℋ, E.card = ∑ _E ∈ ℋ, 2 := sum_congr rfl (fun E hE => kernels_isUniform E hE)
        _ = 2 * m := by simp [m, mul_comm]
    have hrm_eq : r + 2 * m = n := by
      have h1 : r = V.card - VH.card := card_sdiff_of_subset hVH_sub
      have h2 : VH.card ≤ V.card := card_le_card hVH_sub
      omega
    have hrn : r ≤ n := by omega
    have hsumU_le : ∑ E ∈ ℋ, (U E).card ≤ r := by
      rw [← card_biUnion hU_pw]
      exact card_le_card (biUnion_subset.mpr hU_sub)
    let T1 : ℕ := ∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose d)
    let T2 : ℕ := m.choose 2 * r.choose (d - 2)
    have h𝓕_bd : 𝓕.card ≤ T1 + T2 + C_err * n ^ (d - 1) := by
      simpa [T1, T2, ℋ, R, m, r, d, hVcard, show k - 4 = d - 2 by omega,
             show k - 3 = d - 1 by omega] using hdecomp_bd
    have hT2_raw : 2 * d.factorial * T2 ≤ d * (d - 1) * m ^ 2 * r ^ (d - 2) := by
      have hm2 : 2 * m.choose 2 ≤ m ^ 2 := by
        simpa [show Nat.factorial 2 = 2 by rfl] using factorial_mul_choose_le_pow m 2
      have hr2 : (d - 2).factorial * r.choose (d - 2) ≤ r ^ (d - 2) :=
        factorial_mul_choose_le_pow r (d - 2)
      calc 2 * d.factorial * T2
          = d * (d - 1) * ((2 * m.choose 2) * ((d - 2).factorial * r.choose (d - 2))) := by
            rw [factorial_split_two d hd]; dsimp [T2]; ring
        _ ≤ d * (d - 1) * (m ^ 2 * r ^ (d - 2)) :=
            Nat.mul_le_mul_left _ (Nat.mul_le_mul hm2 hr2)
        _ = d * (d - 1) * m ^ 2 * r ^ (d - 2) := by ring
    have hP_pos : 0 < P := by omega
    have hP_le_Pd : P ≤ P ^ d := by
      calc P = P ^ 1 := (pow_one P).symm
        _ ≤ P ^ d := Nat.pow_le_pow_right (by omega) (by omega)
    by_cases hIIa : ∀ E ∈ ℋ, P * (U E).card ≤ (P - 1) * n
    · by_cases hm_small : P * (2 * m) ≤ n
      · -- Subcase IIa-1: `∀ E, P * |U E| ≤ (P - 1) * n` AND `P * (2m) ≤ n`
        have hT1_bd : P * d.factorial * T1 ≤ (P - 1) * n ^ d := by
          have hperE : ∀ E ∈ ℋ, P * d.factorial * (U E).card.choose d ≤
              (P - 1) * n ^ (d - 1) * (U E).card := by
            intro E hE
            have hu_le : (U E).card ≤ n := (card_le_card (hU_sub E hE)).trans hrn
            have h1 : d.factorial * (U E).card.choose d ≤ (U E).card ^ d :=
              factorial_mul_choose_le_pow _ _
            have hd2_eq : d = (d - 2) + 2 := by omega
            have hpow_u : P * (U E).card ^ d = (P * (U E).card) * (U E).card ^ (d - 2) * (U E).card := by
              conv_lhs => rw [hd2_eq, pow_add, pow_two]
              ring
            have hpow_n : n * n ^ (d - 2) = n ^ (d - 1) := by
              have hdm1 : d - 1 = (d - 2) + 1 := by omega
              rw [hdm1, pow_succ']
            calc P * d.factorial * (U E).card.choose d
                = P * (d.factorial * (U E).card.choose d) := by ring
              _ ≤ P * (U E).card ^ d := Nat.mul_le_mul_left P h1
              _ = (P * (U E).card) * (U E).card ^ (d - 2) * (U E).card := hpow_u
              _ ≤ ((P - 1) * n) * n ^ (d - 2) * (U E).card :=
                  Nat.mul_le_mul_right _ (Nat.mul_le_mul (hIIa E hE) (Nat.pow_le_pow_left hu_le _))
              _ = (P - 1) * n ^ (d - 1) * (U E).card := by rw [mul_assoc (P - 1), hpow_n]
          calc P * d.factorial * T1
              ≤ P * d.factorial * ∑ E ∈ ℋ, (U E).card.choose d :=
                Nat.mul_le_mul_left _ (sum_le_sum (fun _ _ => min_le_right _ _))
            _ = ∑ E ∈ ℋ, P * d.factorial * (U E).card.choose d := by rw [mul_sum]
            _ ≤ ∑ E ∈ ℋ, (P - 1) * n ^ (d - 1) * (U E).card := sum_le_sum hperE
            _ = (P - 1) * n ^ (d - 1) * ∑ E ∈ ℋ, (U E).card := by rw [← mul_sum]
            _ ≤ (P - 1) * n ^ (d - 1) * n := Nat.mul_le_mul_left _ (hsumU_le.trans hrn)
            _ = (P - 1) * n ^ d := by
                have hd1 : d = (d - 1) + 1 := by omega
                conv_rhs => rw [hd1, pow_succ]
                ring
        have hT2_bd : 8 * P * d.factorial * T2 ≤ n ^ d :=
          T2_bound_when_m_small hd hP_pos hd2_le_P hrn hm_small hT2_raw
        have hF_bd : 8 * P * d.factorial * 𝓕.card ≤
            (8 * P - 7) * n ^ d + 8 * P * d.factorial * C_err * n ^ (d - 1) := by
          have h8T1 : 8 * P * d.factorial * T1 ≤ (8 * P - 8) * n ^ d := by
            have : 8 * (P - 1) = 8 * P - 8 := by omega
            calc 8 * P * d.factorial * T1 = 8 * (P * d.factorial * T1) := by ring
              _ ≤ 8 * ((P - 1) * n ^ d) := Nat.mul_le_mul_left 8 hT1_bd
              _ = (8 * P - 8) * n ^ d := by rw [← mul_assoc, this]
          have hsum8 : (8 * P - 8) * n ^ d + n ^ d = (8 * P - 7) * n ^ d := by
            have : (8 * P - 8) + 1 = 8 * P - 7 := by omega
            rw [← this, add_mul, one_mul]
          calc 8 * P * d.factorial * 𝓕.card
              ≤ 8 * P * d.factorial * (T1 + T2 + C_err * n ^ (d - 1)) :=
                Nat.mul_le_mul_left _ h𝓕_bd
            _ = 8 * P * d.factorial * T1 + 8 * P * d.factorial * T2 +
                8 * P * d.factorial * C_err * n ^ (d - 1) := by ring
            _ ≤ (8 * P - 8) * n ^ d + n ^ d + 8 * P * d.factorial * C_err * n ^ (d - 1) :=
                Nat.add_le_add_right (Nat.add_le_add h8T1 hT2_bd) _
            _ = (8 * P - 7) * n ^ d + 8 * P * d.factorial * C_err * n ^ (d - 1) := by rw [hsum8]
        have hn_sub : 8 * P * d * k + 8 * P * d.factorial * C_err ≤ n := by
          have h1 : 8 * P * d * k ≤ 8 * P ^ d * d * k := by
            have := Nat.mul_le_mul_right (d * k) (Nat.mul_le_mul_left 8 hP_le_Pd)
            linarith
          have h2 : 8 * P * d.factorial * C_err ≤ 8 * P ^ d * d.factorial * C_err := by
            have := Nat.mul_le_mul_right (d.factorial * C_err) (Nat.mul_le_mul_left 8 hP_le_Pd)
            linarith
          omega
        exact close_with_gap (A := 8 * P) (g := 7) (by omega) (by omega) (by omega) (by omega)
          hF_bd hchoose_lower hn_sub
      · -- Subcase IIa-2: `n < P * (2 * m)`
        push Not at hm_small
        have hT1_r : d.factorial * T1 ≤ r ^ d := by
          calc d.factorial * T1
              ≤ d.factorial * ∑ E ∈ ℋ, (U E).card.choose d :=
                Nat.mul_le_mul_left _ (sum_le_sum (fun _ _ => min_le_right _ _))
            _ ≤ d.factorial * (∑ E ∈ ℋ, (U E).card).choose d :=
                Nat.mul_le_mul_left _ (sum_choose_le_choose_sum _ _ (by omega))
            _ ≤ d.factorial * r.choose d :=
                Nat.mul_le_mul_left _ (Nat.choose_le_choose d hsumU_le)
            _ ≤ r ^ d := factorial_mul_choose_le_pow r d
        exact regime_two_a2_close hd hP_pos hrm_eq hm_small h𝓕_bd hT1_r hT2_raw hchoose_lower hn_big
    · -- =======================================================================
      -- Subcase IIb: `∃ E₀ ∈ ℋ, (P - 1) * n < P * (U E₀).card`
      -- =======================================================================
      push Not at hIIa
      obtain ⟨E₀, hE₀ℋ, hU₀_large⟩ := hIIa
      have hE₀_bd : Q * d.factorial * min (link 𝓕 E₀).card ((U E₀).card.choose d) ≤
          (Q - 1) * n ^ d := by
        have hlt := hReg1 E₀ hE₀ℋ
        calc Q * d.factorial * min (link 𝓕 E₀).card ((U E₀).card.choose d)
            ≤ Q * d.factorial * (link 𝓕 E₀).card := Nat.mul_le_mul_left _ (min_le_left _ _)
          _ = d.factorial * (Q * (link 𝓕 E₀).card) := by ring
          _ ≤ d.factorial * ((Q - 1) * (n - 2).choose d) := Nat.mul_le_mul_left _ hlt.le
          _ = (Q - 1) * (d.factorial * (n - 2).choose d) := by ring
          _ ≤ (Q - 1) * n ^ d := Nat.mul_le_mul_left _ hchoose_upper
      have hsum_split : (U E₀).card + ∑ E ∈ ℋ.erase E₀, (U E).card = ∑ E ∈ ℋ, (U E).card :=
        add_sum_erase ℋ (fun E => (U E).card) hE₀ℋ
      let s_rem : ℕ := ∑ E ∈ ℋ.erase E₀, (U E).card
      have hs_rem_le : P * s_rem ≤ n := by
        have h1 : (U E₀).card + s_rem ≤ n := by omega
        have h2 : P * (U E₀).card + P * s_rem ≤ P * n := by
          rw [← Nat.mul_add]; exact Nat.mul_le_mul_left P h1
        have h3 : (P - 1) * n + n = P * n := by
          have : (P - 1) + 1 = P := by omega
          conv_rhs => rw [← this]
          rw [add_mul, one_mul]
        omega
      have hm_small : P * (2 * m) ≤ n := by
        have h1 : (U E₀).card + 2 * m ≤ n := by omega
        have h2 : P * (U E₀).card + P * (2 * m) ≤ P * n := by
          rw [← Nat.mul_add]; exact Nat.mul_le_mul_left P h1
        have h3 : (P - 1) * n + n = P * n := by
          have : (P - 1) + 1 = P := by omega
          conv_rhs => rw [← this]
          rw [add_mul, one_mul]
        omega
      have hT1_rem : 4 * Q * d.factorial *
          (∑ E ∈ ℋ.erase E₀, min (link 𝓕 E).card ((U E).card.choose d)) ≤ n ^ d := by
        have h1 : P ^ d * d.factorial *
            (∑ E ∈ ℋ.erase E₀, min (link 𝓕 E).card ((U E).card.choose d)) ≤ n ^ d := by
          calc P ^ d * d.factorial *
                (∑ E ∈ ℋ.erase E₀, min (link 𝓕 E).card ((U E).card.choose d))
              ≤ P ^ d * (d.factorial * ∑ E ∈ ℋ.erase E₀, (U E).card.choose d) := by
                rw [mul_assoc]
                exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (sum_le_sum (fun _ _ => min_le_right _ _)))
            _ ≤ P ^ d * (d.factorial * s_rem.choose d) :=
                Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (sum_choose_le_choose_sum _ _ (by omega)))
            _ ≤ P ^ d * s_rem ^ d := Nat.mul_le_mul_left _ (factorial_mul_choose_le_pow _ _)
            _ = (P * s_rem) ^ d := (mul_pow _ _ _).symm
            _ ≤ n ^ d := Nat.pow_le_pow_left hs_rem_le d
        have h4Q_le : 4 * Q ≤ P ^ d := by omega
        exact (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h4Q_le)).trans h1
      have hT2_bd : 4 * Q * d.factorial * T2 ≤ n ^ d := by
        have h8P := T2_bound_when_m_small hd hP_pos hd2_le_P hrn hm_small hT2_raw
        exact (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega : 4 * Q ≤ 8 * P))).trans h8P
      have hT1_eq : T1 = min (link 𝓕 E₀).card ((U E₀).card.choose d) +
          ∑ E ∈ ℋ.erase E₀, min (link 𝓕 E).card ((U E).card.choose d) :=
        (add_sum_erase ℋ (fun E => min (link 𝓕 E).card ((U E).card.choose d)) hE₀ℋ).symm
      have hF_bd : 4 * Q * d.factorial * 𝓕.card ≤
          (4 * Q - 2) * n ^ d + 4 * Q * d.factorial * C_err * n ^ (d - 1) := by
        have h4E₀ : 4 * Q * d.factorial * min (link 𝓕 E₀).card ((U E₀).card.choose d) ≤
            (4 * Q - 4) * n ^ d := by
          have : 4 * (Q - 1) = 4 * Q - 4 := by omega
          calc 4 * Q * d.factorial * min (link 𝓕 E₀).card ((U E₀).card.choose d)
              = 4 * (Q * d.factorial * min (link 𝓕 E₀).card ((U E₀).card.choose d)) := by ring
            _ ≤ 4 * ((Q - 1) * n ^ d) := Nat.mul_le_mul_left 4 hE₀_bd
            _ = (4 * Q - 4) * n ^ d := by rw [← mul_assoc, this]
        have hsum4 : (4 * Q - 4) * n ^ d + n ^ d + n ^ d = (4 * Q - 2) * n ^ d := by
          have : (4 * Q - 4) + 1 + 1 = 4 * Q - 2 := by omega
          rw [← this, add_mul, add_mul, one_mul]
        calc 4 * Q * d.factorial * 𝓕.card
            ≤ 4 * Q * d.factorial * (T1 + T2 + C_err * n ^ (d - 1)) :=
              Nat.mul_le_mul_left _ h𝓕_bd
          _ = 4 * Q * d.factorial * min (link 𝓕 E₀).card ((U E₀).card.choose d) +
              4 * Q * d.factorial *
                (∑ E ∈ ℋ.erase E₀, min (link 𝓕 E).card ((U E).card.choose d)) +
              4 * Q * d.factorial * T2 +
              4 * Q * d.factorial * C_err * n ^ (d - 1) := by rw [hT1_eq]; ring
          _ ≤ (4 * Q - 4) * n ^ d + n ^ d + n ^ d +
              4 * Q * d.factorial * C_err * n ^ (d - 1) :=
              Nat.add_le_add_right (Nat.add_le_add (Nat.add_le_add h4E₀ hT1_rem) hT2_bd) _
          _ = (4 * Q - 2) * n ^ d + 4 * Q * d.factorial * C_err * n ^ (d - 1) := by rw [hsum4]
      have hn_sub : 4 * Q * d * k + 4 * Q * d.factorial * C_err ≤ n := by
        have h4Q_le : 4 * Q ≤ 8 * P ^ d := by omega
        have h1 : 4 * Q * d * k ≤ 8 * P ^ d * d * k := by
          have := Nat.mul_le_mul_right (d * k) h4Q_le; linarith
        have h2 : 4 * Q * d.factorial * C_err ≤ 8 * P ^ d * d.factorial * C_err := by
          have := Nat.mul_le_mul_right (d.factorial * C_err) h4Q_le; linarith
        omega
      exact close_with_gap (A := 4 * Q) (g := 2) (by omega) (by omega) (by omega) (by omega)
        hF_bd hchoose_lower hn_sub

/--
Erdős Problem #702 (`JSP-000572`, Erdős–Sós conjecture, proved by Frankl [Fr77]):
Let $k \ge 4$. For all sufficiently large $n$, if $\mathcal{F}$ is a $k$-uniform family of subsets
of $\{1, \ldots, n\}$ with $|\mathcal{F}| > \binom{n - 2}{k - 2}$, then there exist
$A, B \in \mathcal{F}$ such that $|A \cap B| = 1$.
-/
theorem erdos_702 (k : ℕ) (hk : 4 ≤ k) :
    ∀ᶠ n in atTop, ∀ 𝓕 : Finset (Finset (Fin n)), 𝓕.IsUniform k →
      (n - 2).choose (k - 2) < 𝓕.card → ∃ A ∈ 𝓕, ∃ B ∈ 𝓕, (A ∩ B).card = 1 := by
  obtain ⟨N₀, hN₀⟩ := erdos_702_contrapositive k hk
  rw [Filter.eventually_atTop]
  refine ⟨N₀, fun n hn 𝓕 hunif hcard => ?_⟩
  by_contra hno
  push Not at hno
  have hle := hN₀ n hn 𝓕 hunif hno
  omega

/--
The statement does not hold for all $n$. For $k = 4$ and $n = 5$, the family of all $4$-subsets
of $\{1, \ldots, 5\}$ has $5 > \binom{3}{2}$ members, and any two of them meet in at least $3$
elements.
-/
theorem erdos_702.variants.all_n_false :
    ¬ ∀ k : ℕ, 4 ≤ k → ∀ (n : ℕ) (𝓕 : Finset (Finset (Fin n))), 𝓕.IsUniform k →
      (n - 2).choose (k - 2) < 𝓕.card → ∃ A ∈ 𝓕, ∃ B ∈ 𝓕, (A ∩ B).card = 1 := by
  intro h
  let 𝓕 : Finset (Finset (Fin 5)) := (Finset.univ : Finset (Fin 5)).powersetCard 4
  have hunif : 𝓕.IsUniform 4 := fun A hA => (mem_powersetCard.mp hA).2
  have hcard : (5 - 2).choose (4 - 2) < 𝓕.card := by
    rw [card_powersetCard, card_fin]
    norm_num
  obtain ⟨A, hA, B, hB, hAB⟩ := h 4 le_rfl 5 𝓕 hunif hcard
  have hA4 : A.card = 4 := hunif A hA
  have hB4 : B.card = 4 := hunif B hB
  have hU5 : (A ∪ B).card ≤ 5 := (card_le_card (subset_univ _)).trans (by simp)
  have hinc := card_union_add_card_inter A B
  omega

end Erdos702
