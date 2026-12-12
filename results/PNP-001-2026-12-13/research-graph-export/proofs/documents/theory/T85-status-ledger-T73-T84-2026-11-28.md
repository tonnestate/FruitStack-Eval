# T85 — Status ledger T73–T84 (owner taxonomy, 2026-11-28)
Taxonomy: **VERIFIED** = fully independent verification by a capable other-family reviewer (none yet: nothing below carries it); **CONDITIONAL** = depends on a stated unproved hypothesis/premise; **INCOMPLETE** = derivation gap, NOT a counterexample (not refuted); **REFUTED** = counterexample or contradiction exhibited. "Author-checked" (own re-derivation/own scripts, same family) is NOT VERIFIED. Numerical checks are listed in the last column separately and carry no status weight.
Codex audit order requested by owner: 1 T76, 2 T84, 3 T81–T82, 4 T83, 5 T80, 6 T73/T75/T77 re-check.

| File / section | Statement | Status | Numerical check (script, exit 0 recorded) |
|---|---|---|---|
| T73 L20, Prop 2.1 (L26), L56 | exact rounding d'=2^{⌈(n−k)/h⌉}, d'^h=N/b | REFUTED (as stated); repaired by nonuniform arities, repair CONDITIONAL | verify-T73/architecture.py, direct_block.py, register.py |
| T73 bottom-level mux elimination (L63) | success bits ≡1 on blocks ≤ b | CONDITIONAL (author-checked) | direct_block.py |
| T75 L23, L46 | reachable-relative criterion | sufficient only: CONDITIONAL | verify-T75/ofa_literature.py |
| T76 §3/§6, line 23/91 | rank ≥ Nerode count | one-hot only: CONDITIONAL; general ⌈log_q K⌉; K lower bound sketched: INCOMPLETE | verify-T76/chain.py |
| T76 App. A (unitriangular, C_d recurrence) | F_d(m) ≤ C_d m²λ^{2(d−1)} | CONDITIONAL (author-checked full derivation, not independently verified) | verify-T76 scripts, explicit formulas r=3,4,5 |
| T76 §11/§11b, table (polylog 4(r−2)) | triangular-with-diagonals polylog | INCOMPLETE (not refuted) | verify-T76/multiway.py, multiway_k.py, nested_bound.py (recurrence only), bary_bound.py (cruder accounting → m^{2+o(1)}) |
| T77 line 50, §13 synthesis | coupling rank vs Nerode; "no fragment decomposition" | CONDITIONAL / INCOMPLETE (no impossibility claimed) | verify-T77 scripts |
| T78 §10b(a) | exact local MCSP deficit | CONDITIONAL (on CJW20 statement as read) | verify-T78/weights.py |
| T78 §10b(b) | Gap-MCSP window scaling | CONDITIONAL (Gap lower bound not stated in CJW20) | weights.py |
| T78 §11 table | exponents | upper bounds of the specific unfolding; CONDITIONAL on construction | weights.py |
| T79 L19, T80 L30 | L_D(w) ≈ (4w)^D, F2 cost | asymptotic only; CONDITIONAL; F2/F4 OPEN | verify-T79/f2mux.py (small instances only) |
| T80 §§1–6 | compat-rank joint F2/F4 | CONDITIONAL / OPEN | f2mux.py |
| T81–T82 | fingerprint/collision target, relativisation table | CONDITIONAL (author-checked); linear-kernel and parity-check inequalities author-checked; "log2 K=(1+o(1))s log2 s" lower side from memory: INCOMPLETE | verify-T78/graphmap.py etc. |
| T82 §9.2/§9.4 | prefix route; s^c retraction | persistent-state reading only (T84 §10): CONDITIONAL | — |
| T83 | graph map generation, SLP random access P1 | CONDITIONAL (author-checked); A_OBDD injective exhaustive n=4 (numeric) | graphmap.py |
| T84 §1–2, Thm 1, Cor 2 | totality, isolation, Z_i lower bound | CONDITIONAL on MMW19 as read (own re-read) — author-checked | verify-T78/totality.py (toy) |
| T84 §9.2 | Z_i attained by MMW algorithm | block boundaries only (corrected): CONDITIONAL | — |
| T84 §9.3 (rewritten) | R1 C^total ⇒ ¬(hyp. Thm 1.3) ⇒ P≠NP; R2 isolation-LB ⇒ C^total; converses not shown | CONDITIONAL (logical relations, author-checked) | — |
| T84 §10 | persistent vs workspace | author-checked definitional | — |
| T84 §11 | E′ counterexample to extension-predicate target | author-checked (elementary): treat as CONDITIONAL until independently read | — |
| T84 §12 | decomposition + MT statement | MT: OPEN target (not a result) | — |
| T84 §13 | fail-fast/no-go; law not located | author-checked negative statements | — |

## Update 2026-11-29 (owner T76 repair)
| T76 §11b "N_k ≤ B^k" | REFUTED (d=5, k=2: N_2=2B(B−1)>B²) | correct N_k ≤ c_{d,k}B^k, c=C(d−1,k−1)/k! |
| T76 §11b explicit recurrence constants (c_1=3,c_2≈84,…) | INCOMPLETE/INVALID (derived with N_k≤B^k) | — |
| T76 exact prefactor-free inequality log_B(A_d/S) ≤ 4(d−1) | REFUTED | nested_bound.py: 5.0, 4.6, 4.4, 4.3 (d=2) |
| T76 asymptotic bound F_r(L)=O_r(S L²(log L)^{4(r−2)}) with repaired Cauchy–Schwarz recurrence | owner-supplied repaired derivation (full text now T76 Appendix C), same-family re-check of flagged points passed; formally INCOMPLETE until the Codex check; not VERIFIED | nested_bound_repaired.py (recurrence arithmetic), bary_bound.py |
