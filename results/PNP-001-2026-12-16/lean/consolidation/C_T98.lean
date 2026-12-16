-- theory/T98-witness-selector-proof-search-2026-11-29.md Z.26-28: "Constants: variables (t,a,b,c), clauses (t,a,b),(t,a,c),(t,b,c): brute force over all 16 assignments gives exactly (1,0,0,0)." "AND gadget (p00,p01,u),(p10,p11,ubar),(p01,p11,vbar) with complement wires: for every input pair a unique solution with p11=u AND v, and the complement wire from (p11,pbar11,c0). ... AND 13 vars/9 clauses, NOT 6/4, OR 13/9, XOR 23/17, FULL ADDER 55 vars/42 clauses ... every case has EXACTLY ONE solution".
-- Formalisiert: Konstanten-Gadget, AND (13 Variablen/9 Klauseln: Konstanten + Komplementdrähte (u,ū,c0),(v,v̄,c0) + AND + (p11,p̄11,c0)),
-- NOT (6/4). NICHT formalisiert: OR/XOR/Volladdierer (Komposition im Bericht nicht wörtlich festgelegt).
namespace C_T98

def ex1 (v : Nat) (c : List Nat) : Bool := (c.map (fun i => if v.testBit i then 1 else 0)).sum == 1
def sols (nv : Nat) (cs : List (List Nat)) : List Nat := (List.range (2 ^ nv)).filter (fun v => cs.all (ex1 v))

/-- Konstanten: t=0,a=1,b=2,c=3. Einzige Lösung t=1, a=b=c=0 (Bitmaske 1). -/
theorem constants : sols 4 [[0,1,2], [0,1,3], [0,2,3]] = [1] := by decide

/-- AND: t0 a1 b2 c3 | u4 ub5 v6 vb7 | p00=8 p01=9 p10=10 p11=11 pb11=12; c0 = a. 13 Variablen, 9 Klauseln. -/
def andCls : List (List Nat) :=
  [[0,1,2], [0,1,3], [0,2,3], [4,5,1], [6,7,1], [8,9,4], [10,11,5], [9,11,7], [11,12,1]]

set_option maxRecDepth 1000000 in
theorem and_gadget : andCls.length = 9 ∧
    ∀ u ∈ [false, true], ∀ v ∈ [false, true],
      ((sols 13 andCls).filter (fun s => s.testBit 4 == u && s.testBit 6 == v)).length = 1 ∧
      ((sols 13 andCls).filter (fun s => s.testBit 4 == u && s.testBit 6 == v)).all
        (fun s => s.testBit 11 == (u && v) && s.testBit 12 == !(u && v)) := by decide +kernel

/-- NOT: Konstanten + Drahtpaar (x,x̄,c0); 6 Variablen, 4 Klauseln; NOT = Vertauschen des Drahtpaars. -/
theorem not_gadget : ∀ x ∈ [false, true],
    ((sols 6 [[0,1,2], [0,1,3], [0,2,3], [4,5,1]]).filter (fun s => s.testBit 4 == x)).map
      (fun s => s.testBit 5) = [!x] := by decide

end C_T98

#print axioms C_T98.constants
#print axioms C_T98.and_gadget
#print axioms C_T98.not_gadget
