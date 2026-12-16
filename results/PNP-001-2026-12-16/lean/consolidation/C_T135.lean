-- theory/T135-urmgl-or-aggregation-overlay-levels-2026-11-29.md Z.12: "OR merge census | 4×3: Δrank {0:17196, −1:7056, −2:108, +1:216}; 4×4: {0:181896, −1:199440, −2:9720, +1:2160}; every +1 had overlapping supports; Δ ≤ 1 always".
-- Modell: alle Booleschen 4×c-Matrizen (c = 3, 4), alle 6 Zeilenpaare {i,j}; Zusammenlegung = Ersetzen der beiden Zeilen
-- durch ihr OR (ergibt 3×c); Δ = rank_F2(neu) − rank_F2(alt).
-- Kodierung 2026-12-05: Zählschleife über Nat.rec statt Ereignisliste (vorige Fassung OOM rc=137). 4×4 nicht formalisiert (16-facher Aufwand,
-- geschätzt > 900 s). Δ ≤ 1 allgemein und „+1 ⇒ überlappende Träger“ (Kontraposition von or_merge_disjoint) liegen bereits in formal/cutrank/CutRank.lean.
namespace C_T135
def red (v b : Nat) : Nat := min v (v ^^^ b)
/-- F2-Rang über XOR-Basis (Minimum-Trick). -/
def insertDesc (v : Nat) : List Nat → List Nat
  | [] => [v]
  | b :: bs => if v > b then v :: b :: bs else b :: insertDesc v bs
def addRow (basis : List Nat) (v : Nat) : List Nat :=
  let r := basis.foldl red v
  if r = 0 then basis else insertDesc r basis
def rank (rows : List Nat) : Nat := (rows.foldl addRow []).length

structure Acc where
  d0 : Nat
  d1 : Nat
  d2 : Nat
  d3 : Nat
  d4 : Nat
  ok : Bool
deriving DecidableEq

def bump (a : Acc) (d : Nat) (ov : Bool) : Acc :=
  match d with
  | 0 => { a with d0 := a.d0 + 1 }
  | 1 => { a with d1 := a.d1 + 1 }
  | 2 => { a with d2 := a.d2 + 1 }
  | 3 => { a with d3 := a.d3 + 1, ok := a.ok && ov }
  | _ => { a with d4 := a.d4 + 1 }

def one (c m : Nat) (a : Acc) : Acc :=
  let q := 2 ^ c
  let r0 := m % q
  let r1 := (m / q) % q
  let r2 := (m / q / q) % q
  let r3 := (m / q / q / q) % q
  let rk := rank [r0, r1, r2, r3]
  let f (x y u v : Nat) (a : Acc) : Acc :=
    bump a (rank [x ||| y, u, v] + 2 - rk) ((x &&& y) != 0)
  f r0 r1 r2 r3 (f r0 r2 r1 r3 (f r0 r3 r1 r2 (f r1 r2 r0 r3 (f r1 r3 r0 r2 (f r2 r3 r0 r1 a)))))

def census (c : Nat) : Acc :=
  Nat.rec (motive := fun _ => Acc) ⟨0,0,0,0,0,true⟩ (fun m a => one c m a) (2 ^ (4 * c))

/-- 4×3: Δ = −2,−1,0,+1,+2 ↦ 108, 7056, 17196, 216, 0; ok = jedes +1 mit überlappenden Trägern. -/
theorem census_4x3 : census 3 = ⟨108, 7056, 17196, 216, 0, true⟩ := by decide +kernel
end C_T135

#print axioms C_T135.census_4x3
