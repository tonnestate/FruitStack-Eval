import T294_ProductLiftCertificates
import T296_PositivityChecker

/-!
# PNP-001 · T297 — Lattice–positivity feedback: attainable values of linear forms, lattice-strengthened
rounding, odd wheels (Claude, 2026-12-04, owner directive "Constructive Lattice–Positivity Feedback")

Provenance:
* The mechanism (r + gℤ, strengthened bounds) and the odd-wheel family are the owner's.
* Correction to the directive: the inequality k·z + Σ x_i ≤ k does not give a contradiction. Summed over the
  colours it reads 2k ≤ 3k. The valid rank-2 cut is m·z + Σ x_i ≤ m for k = 2m + 1, which gives
  m + k ≤ 3m, i.e. 1 ≤ 0.
* T293/T294/T296 imported unchanged. Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged.

Kernel-checked:
* 297.1 `form_attainable`: if z0 + B t (t ∈ ℤ^k) are exactly the integer solutions, then
  `{cᵀz} = r + gℤ` with r = cᵀz0 and g = gcd_j (cᵀB)_j.
* 297.2 `round_up`, `round_down`: rational bounds α ≤ L ≤ β with L ∈ r + gℤ, g > 0, give
  r + g⌈(α−r)/g⌉ ≤ L ≤ r + g⌊(β−r)/g⌋. If g = 0 then L = r.
* 297.3 `run3`, `run3_sound`, `unsat_of_run3`: the checker extended by
  - `cut`: den·L ≤ p·b + Σ u_k β_k by Farkas over equalities and stored inequalities (y ≥ 0), then
    rounding inside the certified class v + gℤ; the strengthened inequality is stored;
  - `contra`: nonnegative combination with negative right-hand side.
* 297.4 Odd wheel W_k (k = 2m + 1), 3-colouring as Positive Exact-One:
  - `wheel_unsat` (abstract form, all m);
  - `wheel_lp_feasible`: the level-0 rational relaxation is feasible (all values 1/3);
  - `wheel_int_coord`: every coordinate attains both 0 and 1 among the integer solutions, so lattice
    coordinate forcing fixes nothing;
  - `wheelCert`: explicit certificate with 3k + 4 steps of total size O(k);
    `wheel_cert_ok_*` checked by the kernel for k = 3, 5, 7, 9.
No claim about P vs NP.
-/

namespace PNP001.T297
open PNP001.T294 PNP001.T296 Finset Matrix

/-! ## 297.1 attainable values of a linear form -/
section Form
variable {m n k : ℕ} (A : Matrix (Fin m) (Fin n) ℤ) (b : Fin m → ℤ) (z0 : Fin n → ℤ) (B : Matrix (Fin n) (Fin k) ℤ)

def Param : Prop := ∀ z : Fin n → ℤ, A *ᵥ z = b ↔ ∃ t : Fin k → ℤ, z = z0 + B *ᵥ t
def gform (c : Fin n → ℤ) : ℤ := (univ : Finset (Fin k)).gcd (fun j => (vecMul c B) j)

theorem form_attainable (hP : Param A b z0 B) (c : Fin n → ℤ) (v : ℤ) :
    (∃ z, A *ᵥ z = b ∧ c ⬝ᵥ z = v) ↔ gform B c ∣ v - c ⬝ᵥ z0 := by
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨t, rfl⟩ := (hP z).mp hz
    rw [dotProduct_add, add_sub_cancel_left, dotProduct_mulVec]
    simp only [dotProduct]
    exact Finset.dvd_sum (fun j _ => Dvd.dvd.mul_right (Finset.gcd_dvd (mem_univ j)) _)
  · rintro ⟨q, hq⟩
    obtain ⟨w, hw⟩ := Finset.gcd_eq_sum_mul (univ : Finset (Fin k)) (fun j => (vecMul c B) j)
    refine ⟨z0 + B *ᵥ (q • w), (hP _).mpr ⟨_, rfl⟩, ?_⟩
    rw [dotProduct_add, dotProduct_mulVec]
    have : vecMul c B ⬝ᵥ (q • w) = gform B c * q := by
      simp only [dotProduct, Pi.smul_apply, smul_eq_mul, gform, hw, Finset.sum_mul]
      exact Finset.sum_congr rfl (fun j _ => by ring)
    rw [this]; linarith
end Form

/-! ## 297.2 lattice-strengthened rounding -/
theorem round_down (L r g : ℤ) (β : ℚ) (hg : 0 < g) (hL : ∃ t : ℤ, L = r + g * t) (hb : (L : ℚ) ≤ β) :
    L ≤ r + g * ⌊(β - r) / g⌋ := by
  obtain ⟨t, rfl⟩ := hL
  have hgq : (0 : ℚ) < g := by exact_mod_cast hg
  have : (t : ℚ) ≤ (β - r) / g := by rw [le_div_iff₀ hgq]; push_cast at hb; linarith
  have ht : t ≤ ⌊(β - r) / g⌋ := Int.le_floor.mpr this
  nlinarith

theorem round_up (L r g : ℤ) (α : ℚ) (hg : 0 < g) (hL : ∃ t : ℤ, L = r + g * t) (ha : α ≤ (L : ℚ)) :
    r + g * ⌈(α - r) / g⌉ ≤ L := by
  obtain ⟨t, rfl⟩ := hL
  have hgq : (0 : ℚ) < g := by exact_mod_cast hg
  have : (α - r) / g ≤ (t : ℚ) := by rw [div_le_iff₀ hgq]; push_cast at ha; linarith
  have ht : ⌈(α - r) / g⌉ ≤ t := Int.ceil_le.mpr this
  nlinarith

theorem round_exact (L r : ℤ) (hL : ∃ t : ℤ, L = r + 0 * t) : L = r := by obtain ⟨t, rfl⟩ := hL; ring

/-! ## 297.3 checker with stored inequalities and rounding -/
inductive Step3
  | cut (c : LF) (p : List (RowRef × ℤ)) (u : List (ℕ × ℤ)) (den : ℤ) (q : List (RowRef × ℤ)) (D g : ℤ) (w : LF)
  | contra (p : List (RowRef × ℤ)) (u : List (ℕ × ℤ))

/-- nonnegative combination of stored inequalities `(form, bound)` meaning `ev ≤ bound` -/
def combIneq (I : List (LF × ℤ)) : List (ℕ × ℤ) → Option (LF × ℤ)
  | [] => some ([], 0)
  | (k, a) :: t => match I[k]?, combIneq I t with
    | some (f, β), some (G, C) => if 0 ≤ a then some (scale a f ++ G, a * β + C) else none
    | _, _ => none

def run3 (cl : List (List ℕ)) : List (LF × ℤ) → List Step3 → Bool
  | _, [] => false
  | I, .cut c p u den q D g w :: rest =>
    match combine cl [] p, combIneq I u, combine cl [] q with
    | some (F, B), some (G, C), some (Q, Bq) =>
      decide (0 < den) && isNonneg (F ++ G ++ scale (-den) c) &&
      D != 0 && decide (0 < g) && isZero (Q ++ scale (-D) c ++ scale (D * g) w) && Bq % D == 0 &&
      run3 cl (I ++ [(c, Bq / D + g * ((B + C - den * (Bq / D)) / (den * g)))]) rest
    | _, _, _ => false
  | I, .contra p u :: _ =>
    match combine cl [] p, combIneq I u with
    | some (F, B), some (G, C) => isNonneg (F ++ G) && decide (B + C < 0)
    | _, _ => false

section Sound
variable (x : ℕ → ℤ) (cl : List (List ℕ))

lemma combIneq_sound (I : List (LF × ℤ)) (hI : ∀ q ∈ I, ev x q.1 ≤ q.2) :
    ∀ (u : List (ℕ × ℤ)) (G : LF) (C : ℤ), combIneq I u = some (G, C) → ev x G ≤ C := by
  intro u
  induction u with
  | nil => intro G C h; simp only [combIneq, Option.some.injEq, Prod.mk.injEq] at h; obtain ⟨rfl, rfl⟩ := h; simp [ev]
  | cons hd t ih =>
    intro G C h
    obtain ⟨k, a⟩ := hd
    simp only [combIneq] at h
    split at h
    · rename_i f β G' C' h1 h2
      split_ifs at h with ha
      simp only [Option.some.injEq, Prod.mk.injEq] at h; obtain ⟨rfl, rfl⟩ := h
      have hk := hI (f, β) (List.mem_of_getElem? h1)
      rw [ev_append, ev_scale]
      have := ih G' C' h2
      nlinarith
    · simp at h

theorem run3_sound (hb : Bool01 x) (hs : Sol x cl) (hnd : ∀ c ∈ cl, c.Nodup) :
    ∀ (steps : List Step3) (I : List (LF × ℤ)), (∀ q ∈ I, ev x q.1 ≤ q.2) → run3 cl I steps = true → False := by
  have henv : ∀ q ∈ ([] : List (List ℕ × ℤ)), y x q.1 = q.2 := by simp
  intro steps
  induction steps with
  | nil => intro I _ h; simp [run3] at h
  | cons st rest ih =>
    intro I hI h
    cases st with
    | cut c p u den q D g w =>
      simp only [run3] at h
      split at h
      · rename_i F B G C Q Bq h1 h2 h3
        simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, beq_iff_eq] at h
        obtain ⟨⟨⟨⟨⟨⟨hden, hnn⟩, hD⟩, hg⟩, hz⟩, hBq⟩, hrest⟩ := h
        have hF := combine_sound x cl hb hs hnd [] henv p F B h1
        have hG := combIneq_sound x I hI u G C h2
        have hQ := combine_sound x cl hb hs hnd [] henv q Q Bq h3
        -- den·L ≤ B + C
        have h0 := ev_nonneg x hb _ hnn
        rw [ev_append, ev_append, ev_scale, hF] at h0
        -- L = v + g·t
        have hz0 := ev_isZero x _ hz
        rw [ev_append, ev_append, ev_scale, ev_scale, hQ] at hz0
        obtain ⟨v, hv⟩ : D ∣ Bq := Int.dvd_of_emod_eq_zero hBq
        have hvd : Bq / D = v := by rw [hv]; exact Int.mul_ediv_cancel_left v hD
        have hL : ev x c = v + g * ev x w := by
          have : D * (ev x c - v - g * ev x w) = 0 := by rw [hv] at hz0; linear_combination -hz0
          rcases mul_eq_zero.mp this with h | h
          · exact absurd h hD
          · linear_combination h
        apply ih _ _ hrest
        intro r hr
        rcases List.mem_append.mp hr with hr | hr
        · exact hI r hr
        · simp only [List.mem_singleton] at hr; subst hr
          simp only [hvd]
          have hdg : 0 < den * g := mul_pos hden hg
          have hle : den * g * ev x w ≤ B + C - den * v := by nlinarith
          have := (Int.le_ediv_iff_mul_le hdg).mpr (by linarith [hle] : ev x w * (den * g) ≤ B + C - den * v)
          rw [hL]; nlinarith
      · simp at h
    | contra p u =>
      simp only [run3] at h
      split at h
      · rename_i F B G C h1 h2
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        have hF := combine_sound x cl hb hs hnd [] henv p F B h1
        have hG := combIneq_sound x I hI u G C h2
        have := ev_nonneg x hb _ h.1
        rw [ev_append, hF] at this
        omega
      · simp at h
end Sound

theorem unsat_of_run3 (cl : List (List ℕ)) (cert : List Step3) (hnd : cl.all (fun c => c.Nodup) = true)
    (h : run3 cl [] cert = true) : ¬ ∃ x : ℕ → ℤ, Bool01 x ∧ Sol x cl := by
  rintro ⟨x, hb, hs⟩
  have hnd' : ∀ c ∈ cl, c.Nodup := by simpa using hnd
  exact run3_sound x cl hb hs hnd' cert [] (by simp) h

/-! ## 297.4 odd wheels -/
/-- variables: v(u,a) = 3u + a (u = 0 hub, u = 1..k rim); s(e,a) = 3(k+1) + 3e + a.
edges e < k: hub–rim(e+1); e = k + i: rim(i+1)–rim(i+2 mod k). Clause order: k+1 vertex clauses, then
edge clauses (k+1) + 3e + a. -/
def wv (u a : ℕ) : ℕ := 3 * u + a
def wnext (k i : ℕ) : ℕ := (i + 1) % k
def wedge (k e : ℕ) : ℕ × ℕ := if e < k then (0, e + 1) else (e - k + 1, wnext k (e - k) + 1)
def wheelClauses (k : ℕ) : List (List ℕ) :=
  (List.range (k + 1)).map (fun u => [wv u 0, wv u 1, wv u 2]) ++
  ((List.range (2 * k)).flatMap fun e => (List.range 3).map fun a =>
    [wv (wedge k e).1 a, wv (wedge k e).2 a, 3 * (k + 1) + 3 * e + a])

def erow (k e a : ℕ) : RowRef := .lift [] ((k + 1) + 3 * e + a)
def one (i : ℕ) : List ℕ × ℤ := ([i], 1)
def triCut (k a i : ℕ) : Step3 :=
  .cut [one (wv 0 a), one (wv (i + 1) a), one (wv (wnext k i + 1) a)]
    [(erow k i a, 1), (erow k (wnext k i) a, 1), (erow k (k + i) a, 1)] [] 2 [] 1 1
    [one (wv 0 a), one (wv (i + 1) a), one (wv (wnext k i + 1) a)]
def wheelCut (k a : ℕ) : Step3 :=
  let c : LF := ([wv 0 a], ((k / 2 : ℕ) : ℤ)) :: (List.range k).map (fun i => one (wv (i + 1) a))
  .cut c [] ((List.range k).map (fun i => (a * k + i, 1))) 2 [] 1 1 c
def wheelCert (k : ℕ) : List Step3 :=
  ((List.range 3).flatMap fun a => (List.range k).map (triCut k a)) ++ (List.range 3).map (wheelCut k) ++
  [.contra ((.lift [] 0, -((k / 2 : ℕ) : ℤ)) :: (List.range k).map (fun i => (.lift [] (i + 1), -1)))
    ((List.range 3).map (fun a => (3 * k + a, 1)))]

theorem wheelCert_length (k : ℕ) : (wheelCert k).length = 3 * k + 4 := by
  simp [wheelCert, List.length_flatMap]; ring

theorem wheel_cert_ok_3 : run3 (wheelClauses 3) [] (wheelCert 3) = true := by decide +kernel
theorem wheel_cert_ok_5 : run3 (wheelClauses 5) [] (wheelCert 5) = true := by decide +kernel
theorem wheel_cert_ok_7 : run3 (wheelClauses 7) [] (wheelCert 7) = true := by decide +kernel
theorem wheel_cert_ok_9 : run3 (wheelClauses 9) [] (wheelCert 9) = true := by decide +kernel
theorem wheel9_unsat : ¬ ∃ x : ℕ → ℤ, Bool01 x ∧ Sol x (wheelClauses 9) :=
  unsat_of_run3 _ _ (by decide +kernel) wheel_cert_ok_9

/-! Abstract form of the family, for all m: hub colours z, rim colours x i, edge slacks. -/
section Abstract
variable {m : ℕ} (z : Fin 3 → ℤ) (x : Fin (2 * m + 1) → Fin 3 → ℤ)

def rot (i : Fin (2 * m + 1)) : Fin (2 * m + 1) := finRotate _ i

/-- the exact-one system without slacks: each vertex one colour, each edge at most one end per colour
(the edge clause EO(u_a, w_a, s) with Boolean s is exactly u_a + w_a ≤ 1) -/
structure WheelSol : Prop where
  bz : ∀ a, z a = 0 ∨ z a = 1
  bx : ∀ i a, x i a = 0 ∨ x i a = 1
  hub : ∑ a, z a = 1
  rim : ∀ i, ∑ a, x i a = 1
  spoke : ∀ i a, z a + x i a ≤ 1
  cyc : ∀ i a, x i a + x (rot i) a ≤ 1

theorem wheel_class (h : WheelSol z x) (a : Fin 3) : (m : ℤ) * z a + ∑ i, x i a ≤ m := by
  rcases h.bz a with hz | hz
  · have hsum : ∑ i, (x i a + x (rot i) a) ≤ ∑ _i : Fin (2 * m + 1), (1 : ℤ) :=
      Finset.sum_le_sum (fun i _ => h.cyc i a)
    have hr : ∑ i, x (rot i) a = ∑ i, x i a := Equiv.sum_comp (finRotate _) (fun i => x i a)
    rw [Finset.sum_add_distrib, hr] at hsum
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one] at hsum
    rw [hz]; push_cast at hsum ⊢; omega
  · have : ∀ i, x i a = 0 := fun i => by have := h.spoke i a; rcases h.bx i a with h' | h' <;> omega
    simp [hz, this]

theorem wheel_unsat (h : WheelSol z x) : False := by
  have hs := Finset.sum_le_sum (fun a (_ : a ∈ (univ : Finset (Fin 3))) => wheel_class z x h a)
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, h.hub, Finset.sum_comm] at hs
  simp only [h.rim, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one] at hs
  push_cast at hs; omega

/-- level-0 rational relaxation: every variable 1/3 satisfies every exact-one clause of width 3 -/
theorem wheel_lp_feasible (k : ℕ) : ∀ c ∈ wheelClauses k, (c.map (fun _ => (1 / 3 : ℚ))).sum = 1 := by
  intro c hc
  simp only [wheelClauses, List.mem_append, List.mem_map, List.mem_range, List.mem_flatMap] at hc
  rcases hc with ⟨u, _, rfl⟩ | ⟨e, _, a, _, rfl⟩ <;> norm_num

/-- integer solutions realise every value pattern of a colouring col : vertex → colour (not proper):
v(u,a) = [col u = a], s(e,a) = 1 − v(u,a) − v(w,a). So every v-coordinate attains 0 and 1, and every
s-coordinate attains 1 (all endpoints ≠ a) and 0 (exactly one endpoint = a). -/
def colourSol (k : ℕ) (col : ℕ → ℕ) (i : ℕ) : ℤ :=
  if i < 3 * (k + 1) then (if col (i / 3) = i % 3 then 1 else 0)
  else let e := (i - 3 * (k + 1)) / 3; let a := (i - 3 * (k + 1)) % 3
    1 - (if col (wedge k e).1 = a then 1 else 0) - (if col (wedge k e).2 = a then 1 else 0)

theorem colourSol_solves (k : ℕ) (col : ℕ → ℕ) (hcol : ∀ u, col u < 3) :
    ∀ c ∈ wheelClauses k, (c.map (colourSol k col)).sum = 1 := by
  intro c hc
  simp only [wheelClauses, List.mem_append, List.mem_map, List.mem_range, List.mem_flatMap] at hc
  rcases hc with ⟨u, hu, rfl⟩ | ⟨e, he, a, ha, rfl⟩
  · have := hcol u
    simp only [colourSol, wv, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have h1 : 3 * u + 0 < 3 * (k + 1) := by omega
    have h2 : 3 * u + 1 < 3 * (k + 1) := by omega
    have h3 : 3 * u + 2 < 3 * (k + 1) := by omega
    simp only [h1, h2, h3, ite_true]
    have e0 : (3 * u + 0) / 3 = u := by omega
    have e1 : (3 * u + 1) / 3 = u := by omega
    have e2 : (3 * u + 2) / 3 = u := by omega
    rw [e0, e1, e2]
    interval_cases (col u) <;> simp
  · have hw1 : (wedge k e).1 ≤ k := by unfold wedge wnext; split_ifs <;> omega
    have hw2 : (wedge k e).2 ≤ k := by
      unfold wedge wnext; split_ifs
      · omega
      · have := Nat.mod_lt (e - k + 1) (by omega : 0 < k); omega
    simp only [colourSol, wv, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have h1 : 3 * (wedge k e).1 + a < 3 * (k + 1) := by omega
    have h2 : 3 * (wedge k e).2 + a < 3 * (k + 1) := by omega
    have h3 : ¬ 3 * (k + 1) + 3 * e + a < 3 * (k + 1) := by omega
    simp only [h1, h2, h3, ite_true, ite_false]
    have q1 : (3 * (wedge k e).1 + a) / 3 = (wedge k e).1 := by omega
    have q2 : (3 * (wedge k e).2 + a) / 3 = (wedge k e).2 := by omega
    have r1 : (3 * (wedge k e).1 + a) % 3 = a := by omega
    have r2 : (3 * (wedge k e).2 + a) % 3 = a := by omega
    have q3 : (3 * (k + 1) + 3 * e + a - 3 * (k + 1)) / 3 = e := by omega
    have r3 : (3 * (k + 1) + 3 * e + a - 3 * (k + 1)) % 3 = a := by omega
    rw [q1, q2, r1, r2, q3, r3]; ring

/-- lattice coordinate forcing alone fixes nothing on W_k: every vertex coordinate attains 0 and 1 -/
theorem wheel_int_coord (k u a : ℕ) (hu : u ≤ k) (ha : a < 3) (val : ℤ) (hval : val = 0 ∨ val = 1) :
    ∃ z : ℕ → ℤ, (∀ c ∈ wheelClauses k, (c.map z).sum = 1) ∧ z (wv u a) = val := by
  have hlt : 3 * u + a < 3 * (k + 1) := by omega
  have hd : (3 * u + a) / 3 = u := by omega
  have h1 : (3 * u + a) % 3 = a := by omega
  have hne : (a + 1) % 3 ≠ a := by omega
  rcases hval with rfl | rfl
  · exact ⟨colourSol k (fun _ => (a + 1) % 3), colourSol_solves k _ (fun _ => Nat.mod_lt _ (by norm_num)),
      by simp [colourSol, wv, hlt, h1, hne]⟩
  · exact ⟨colourSol k (fun _ => a), colourSol_solves k _ (fun _ => ha), by simp [colourSol, wv, hlt, h1]⟩

/-- ... and every edge-slack coordinate attains 1 (no endpoint coloured a) and 0 (exactly one is) -/
theorem wheel_int_slack (k e a : ℕ) (hk : 2 ≤ k) (_he : e < 2 * k) (ha : a < 3) (val : ℤ) (hval : val = 0 ∨ val = 1) :
    ∃ z : ℕ → ℤ, (∀ c ∈ wheelClauses k, (c.map z).sum = 1) ∧ z (3 * (k + 1) + 3 * e + a) = val := by
  have hne : (wedge k e).1 ≠ (wedge k e).2 := by
    unfold wedge wnext; split_ifs
    · omega
    · intro h; have := Nat.mod_lt (e - k + 1) (by omega : 0 < k)
      have hmod : (e - k + 1) % k ≠ e - k := by
        rcases Nat.lt_or_ge (e - k + 1) k with h' | h'
        · rw [Nat.mod_eq_of_lt h']; omega
        · have : e - k + 1 = k := by omega
          rw [this, Nat.mod_self]; omega
      omega
  have h3 : ¬ 3 * (k + 1) + 3 * e + a < 3 * (k + 1) := by omega
  have q3 : (3 * (k + 1) + 3 * e + a - 3 * (k + 1)) / 3 = e := by omega
  have r3 : (3 * (k + 1) + 3 * e + a - 3 * (k + 1)) % 3 = a := by omega
  rcases hval with rfl | rfl
  · let col : ℕ → ℕ := fun u => if u = (wedge k e).1 then a else (a + 1) % 3
    refine ⟨colourSol k col, colourSol_solves k _ (fun u => by simp only [col]; split_ifs <;> omega), ?_⟩
    simp only [colourSol, h3, q3, r3, col, Ne.symm hne, ↓reduceIte]
    have : (a + 1) % 3 ≠ a := by omega
    simp [this]
  · refine ⟨colourSol k (fun _ => (a + 1) % 3), colourSol_solves k _ (fun _ => Nat.mod_lt _ (by norm_num)), ?_⟩
    simp only [colourSol, h3, q3, r3]
    have : (a + 1) % 3 ≠ a := by omega
    simp [this]
end Abstract

end PNP001.T297

#print axioms PNP001.T297.form_attainable
#print axioms PNP001.T297.round_down
#print axioms PNP001.T297.round_up
#print axioms PNP001.T297.run3_sound
#print axioms PNP001.T297.unsat_of_run3
#print axioms PNP001.T297.wheelCert_length
#print axioms PNP001.T297.wheel_cert_ok_9
#print axioms PNP001.T297.wheel9_unsat
#print axioms PNP001.T297.wheel_unsat
#print axioms PNP001.T297.wheel_lp_feasible
#print axioms PNP001.T297.colourSol_solves
#print axioms PNP001.T297.wheel_int_coord
#print axioms PNP001.T297.wheel_int_slack
