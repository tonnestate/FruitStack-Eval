-- T52-functional-qe-degree-reduction-2026-11-27.md, Z. 109-111: "(H) nicht durch Rangbedingung ersetzbar: Spalten (0,1),(1,0),(1,1),(1,2) über F3 (k=2): partitionierbar, straff (4=2·2), D_J≡0, Würfel erreicht nur 8 von 9 Bildpunkten, Block NICHT eliminierbar" / §9 Design: "AND … t=2 … e.g. AND: out + w1 + w2 = 1 and a + b + w1 − w2 = 2"
/-
Formalisiert: (i) f(J) = 2·rk(J) − |J| ≥ 0 für alle J ⊆ {1..4} (Partitionierbarkeit nach Edmonds-Kriterium, wie im Bericht), straff: 2·rk = 4 = |J|;
(ii) das Bild des Würfels {0,1}^4 unter z ↦ Σ z_i v_i hat genau 8 der 9 Punkte von F3²;
(iii) das im Bericht genannte AND-Gadget (t = 2): für jede Eingabe (a,b) genau eine Boolesche Erweiterung (out,w1,w2), und out = a ∧ b.
NICHT formalisiert: D_J ≡ 0 (D_J im Bericht nicht explizit definiert), die erschöpfende Gadgetsuche (576/1152, „kein Gadget mit t=1“).
-/
import Mathlib.Data.ZMod.Basic

namespace C_T052

def cols : List (ZMod 3 × ZMod 3) := [(0,1), (1,0), (1,1), (1,2)]
def det2 (u v : ZMod 3 × ZMod 3) : ZMod 3 := u.1 * v.2 - u.2 * v.1
def rk (S : List (ZMod 3 × ZMod 3)) : ℕ :=
  if S.all (· == (0,0)) then 0 else if S.all (fun u => S.all fun v => det2 u v == 0) then 1 else 2
def sub (m : ℕ) : List (ZMod 3 × ZMod 3) := (List.range 4).filter (Nat.testBit m) |>.map (cols.getD · (0,0))
theorem partitionable : ∀ m < 16, 2 * rk (sub m) ≥ (sub m).length := by decide
theorem tight : 2 * rk cols = cols.length := by decide
def image : List (ZMod 3 × ZMod 3) :=
  ((List.range 16).map fun m => ((sub m).foldl (fun s v => (s.1 + v.1, s.2 + v.2)) (0, 0))).dedup
theorem cube_hits_8_of_9 : image.length = 8 := by decide

def b3 (b : Bool) : ZMod 3 := if b then 1 else 0
def andGadget (a b out w1 w2 : Bool) : Bool :=
  (b3 out + b3 w1 + b3 w2 == 1) && (b3 a + b3 b + b3 w1 - b3 w2 == 2)
def exts (a b : Bool) : List (Bool × Bool × Bool) :=
  ([false, true].flatMap fun o => [false, true].flatMap fun w1 => [false, true].map fun w2 => (o, w1, w2)).filter
    fun e => andGadget a b e.1 e.2.1 e.2.2
theorem and_gadget : ∀ a b : Bool, (exts a b).length = 1 ∧ (exts a b).all (fun e => e.1 == (a && b)) := by decide

end C_T052

#print axioms C_T052.partitionable
#print axioms C_T052.tight
#print axioms C_T052.cube_hits_8_of_9
#print axioms C_T052.and_gadget
