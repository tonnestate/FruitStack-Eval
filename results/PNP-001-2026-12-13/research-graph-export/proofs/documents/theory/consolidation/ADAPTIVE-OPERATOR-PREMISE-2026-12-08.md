# Adaptive evolutionary operator premise — correction (owner order 2026-12-08)

Architecture (owner, chats 02.12–06.12; V17 l. 346 G_t = (V_t, E_t, H_t, L_t; ι_t), l. 1835 L_{t+1} = L_t ∪ Verified(Evolve(L_t, G_t)), l. 2127 "including evolved compositions"):
H_{t+1} = E_t(H_t), E_{t+1} = Φ(H_t, E_t, S_t, τ_t).
- Uniform framework = fixed meta-algorithm D_Φ := (H_0, E_0, Φ). Operators E_t are generated per input at run time.
- Internal clock τ_t ≠ external time bound T_{D_Φ}(F).

## Arguments depending on an immutable operator / fixed sequence / static representation — scope withdrawn
| Statement | Depends on | Correction |
|---|---|---|
| UNIFIED §11 l. 87 "Pflicht: ∃t*: K_{L_t*} = ∅ (COV(U))" | fixed library after offline evolution | Struck: sufficient (offline) variant only, not the obligation |
| V17 (AA) with fixed D_{t*} | fixed repertoire | Not restrictive if read at meta level: online evolution by Φ is itself D_Φ; (AA) for D_Φ with t* = 0 is MI-21′. Offline AA stays one sufficient route |
| UNIFIED §4: P1 gives 3^{ν₀}, ν₀ can be linear (§E/§F) | fixed portfolio P1–P9 | Upper bound for that portfolio only; no conclusion for D_Φ |
| "Blocked residual" (UNIFIED §2, RECON §3.3) | fixed operator set U1–U6 + P | Blocked is relative to the current E_t; for D_Φ it is not terminal |
| T262.5 lower bound, T261.5 hardness returns | explicit relations, static representation | Hold only for that method class; no bound for representation changes |
| T364 §11 H364 WIDERLEGT, §11.1–11.3 | fixed operator set (CompElim + Terminal₀–₂) | Refutes only the fixed-set hypothesis |
| T232/T234 closure failures on D_U | fixed lattice/profile class | Per-class; frozen diagonal line |

## Unaffected (hold for any fixed meta-algorithm, hence for D_Φ)
V17 Thm 11.5 (UB-4/UB-5, D = meta-implementation); T263.6 (UB-4 ⇔ poly for fixed total D); Lean `premise_of_any_run`; T259.2; T233 hierarchy filter (D_U only).

## Consequences for total work (BEWIESEN, elementary)
- T_{D_Φ}(F) = Σ_t [cost(E_t(H_t)) + cost(Φ(H_t, E_t, S_t, τ_t))]: operator generation is part of the bill.
- Reuse costs zero only for results cached within the run or contained in the fixed initial (H_0, E_0) (offline, constant).
- UB-4 applies with Ψ on the joint state (H_t, E_t, S_t).
- Adaptivity alone does not give polynomiality. MI-21′ OFFEN, not WIDERLEGT.
