-- theory/T151-cross-characteristic-self-completion-2026-11-30.md Z.10-11: "Klauselsumme s∈{0,1,2,3}: s≡1 (mod 3) nur für s=1 ⇒ Ax≡1 (mod 3) ∧ x²=x ⇔ Positive 1-in-3-SAT" und Z.36-38 (§10): "Core: Σ_P − Σ_N = 3(z₁+…+z_t) + 2x_u − 2x_w = t. Block: Σ_B = x_u + 2·(block variables) = k, so x_u is odd, i.e. x_u = 1. For t = 4: 3S = 2 + 2x_w ∈ {2, 4}, which is not a multiple of 3."
-- Auch Referenz für T160 §0 (Z.26) und T173 §1 (Z.15).
-- §10: nur der arithmetische Schluss aus den beiden Identitäten (die Identitäten selbst hängen an CNT_t(p), nicht formalisiert).
import Mathlib.Data.ZMod.Basic

namespace C_T151

theorem clause_sum : ∀ s : Fin 4, ((s.val : ZMod 3) = 1 ↔ s.val = 1) := by decide

theorem bool_iff : ∀ x : ZMod 3, x ^ 2 = x ↔ (x = 0 ∨ x = 1) := by decide

/-- Pro Klausel: für Boolesche x,y,w ∈ F3 gilt x+y+w = 1 genau dann, wenn genau eine 1 ist. -/
theorem clause_local : ∀ x y w : ZMod 3, x ^ 2 = x → y ^ 2 = y → w ^ 2 = w →
    (x + y + w = 1 ↔ ([x, y, w].count 1 = 1 ∧ [x, y, w].count 0 = 2)) := by decide

/-- Global: Ax ≡ 1 (mod 3) ∧ x² = x  ⇔  x ist 0/1-Belegung mit genau einer 1 je Klausel. -/
theorem f3_equiv {n : ℕ} (cls : List (Fin n × Fin n × Fin n)) (x : Fin n → ZMod 3) :
    ((∀ i, x i ^ 2 = x i) ∧ ∀ c ∈ cls, x c.1 + x c.2.1 + x c.2.2 = 1) ↔
    ((∀ i, x i = 0 ∨ x i = 1) ∧ ∀ c ∈ cls,
      [x c.1, x c.2.1, x c.2.2].count 1 = 1 ∧ [x c.1, x c.2.1, x c.2.2].count 0 = 2) := by
  constructor
  · rintro ⟨hb, hc⟩
    exact ⟨fun i => (bool_iff _).1 (hb i), fun c hc' => (clause_local _ _ _ (hb _) (hb _) (hb _)).1 (hc c hc')⟩
  · rintro ⟨hb, hc⟩
    have hb' : ∀ i, x i ^ 2 = x i := fun i => (bool_iff _).2 (hb i)
    exact ⟨hb', fun c hc' => (clause_local _ _ _ (hb' _) (hb' _) (hb' _)).2 (hc c hc')⟩

/-- §10, t = 4: aus 3S + 2x_u − 2x_w = 4 und x_u + 2B = k (k ungerade), x_u, x_w ∈ {0,1} folgt ein Widerspruch. -/
theorem uw4_unsat (S B k xu xw : ℤ) (hu : xu = 0 ∨ xu = 1) (hw : xw = 0 ∨ xw = 1) (hk : k % 2 = 1)
    (hcore : 3 * S + 2 * xu - 2 * xw = 4) (hblock : xu + 2 * B = k) : False := by
  rcases hu with rfl | rfl <;> rcases hw with rfl | rfl <;> omega

end C_T151

#print axioms C_T151.clause_sum
#print axioms C_T151.bool_iff
#print axioms C_T151.clause_local
#print axioms C_T151.f3_equiv
#print axioms C_T151.uw4_unsat
