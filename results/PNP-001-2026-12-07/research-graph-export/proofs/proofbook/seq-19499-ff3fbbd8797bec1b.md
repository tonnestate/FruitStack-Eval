# Proofbook seq 19499 — CONNECTION

- key: `ff3fbbd8797bec1b`
- at: 1795922534.6791391
- mission: director/mechanism-refresh-full-content
- hash: `0d22cd0a69c6b13088fce5c32de9596f5ed285fe7389f3152fb3c21fcedd2d6f` (prev `5598e4c7457e66bbfaea30452d186bd73837826671ae2df160d7fecd0430c1be`)
- graph nodes: PB:0d22cd0a69c6b13088fce5c32de9596f5ed285fe7389f3152fb3c21fcedd2d6f
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19499,
 "at": 1795922534.6791391,
 "problem": "p_vs_np",
 "mission": "director/mechanism-refresh-full-content",
 "key": "ff3fbbd8797bec1b",
 "kind": "CONNECTION",
 "about": [
  "mech:x18322-candidate-closures-in-question-family-q-0332cb0a65-re"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x18322-candidate-closures-in-question-family-q-0332cb0a65-re",
  "name": "x18322 CANDIDATE CLOSURES in question family Q-0332cb0a65 (read directly from",
  "preconditions": "With S0112 the shared case is decided: preserved under common witness, false without it.; NOT closed in the graph, closing needs the review gate).; WORDING: G0001 'Auxiliary-variable gadgets are not covered by Lemma B; need a minor argument or a smallest counterexample' (CLOSING_SURVIVED_CLOSURE_UNCONFIRMED);",
  "effect": "S0112 is a POSITIVE sufficient lemma (common witness z0 in every relation => satisfiability of every occurrence subset is preserved).; (c) CORRECTION of 18315 wording: satisfiability preservation is decision-level, not set-level: for an owner set S it holds iff (intersection of P_i over S nonempty => P_12(S) nonempty); the pointwise defect L(S) empty is sufficient, not necessary; the failing subsets are exactly those with P_12(S) empty and L(S)=intersection of the P_i nonempty, i.e. false-consistent subsets of the projected clutter.; (d) G0001 row-level identity (owner derivation, checked): with M the row-level MUS family and own the row->gadget map, the gadget-level MUS family equals the inclusion-minimal elements of {own(M)}: a gadget set T is inconsistent iff some MUS M has M subset rows(T) iff own(M) subset T; it holds with shared auxiliaries (consistency is joint over (x,z)); it does NOT give the matroid/port property at gadget level, and it compares to the joint system, not to the projected-owner clutter of G0002/G0004.",
  "limitations": "NOT closed in the graph, closing needs the review gate).; WORDING: G0001 'Auxiliary-variable gadgets are not covered by Lemma B; need a minor argument or a smallest counterexample' (CLOSING_SURVIVED_CLOSURE_UNCONFIRMED);; G0002 'open for SHARED existential auxiliaries ... find the smallest instance with shared aux where a pushforward of an MUS is not an original MUS, or prove the shared case' (NOTE);; G0004 'owner-set pushforward cannot be repaired by filtering owners.; (a) G0004 test: preservation of satisfiability by shared auxiliaries FAILS in general: SYN-fc446364b44d, E_1={(x,z):x=z}, E_2={(x,z):x=1-z}, shared z, proj_X(E_1)=proj_X(E_2)=X, joint set empty; one counterexample suffices because the refuted statement is universal; the graph's needs_validation note ('illustrated by one example') is unfounded.; (b) the same instance is a candidate answer to G0002: the MUS {1,2} of the gadget system is not an original MUS of the projected family (X,X, consistent); minimality of this instance (|X|=|Z|=2, 2 owners) NOT proved.; (c) CORRECTION of 18315 wording: satisfiability preservation is decision-level, not set-level: for an owner set S it holds iff (intersection of P_i over S nonempty => P_12(S) nonempty); the pointwise defect L(S) empty is sufficient, not necessary; the failing subsets are exactly those with P_12(S) empty and L(S)=intersection of the P_i nonempty, i.e. false-consistent subsets of the projected clutter.; (d) G0001 row-level identity (owner derivation, checked): with M the row-level MUS family and own the row->gadget map, the gadget-level MUS family equals the inclusion-minimal elements of {own(M)}: a gadget set T is inconsistent iff some MUS M has M subset rows(T) iff own(M) subset T; it holds with shared auxiliaries (consistency is joint over (x,z)); it does NOT give the matroid/port property at gadget level, and it compares to the joint system, not to the projected-owner clutter of G0002/G0004.; The exact scope of G0001 (Lemma B) was not read; no closure claimed for G0001.",
  "correctness": "source status PROVED_ON_PAPER_CLAIMED; PROOF_STEP seq 18322 (extraction preserves, never upgrades the status)",
  "representations": "gate",
  "interfaces": "gate, bound:exactly those with P_12(S) empty and L",
  "provenance": "PROOF_STEP seq 18322 key 5dc95dddf78473f6 mission PNP-001-T60-gate-ideal-saturation-2026-11-28; source completeness CONCLUSION_ONLY; refresh of a mechanism extracted under the old content caps (full-content repair 2026-11-29)",
  "basis": "EXTRACTED",
  "verification": "PROVED_ON_PAPER_CLAIMED",
  "operations": [
   "gate"
  ],
  "invariants": [
   "S0112 is a POSITIVE sufficient lemma (common witness z0 in every relation => satisfiability of every occurrence subset is preserved).",
   "With S0112 the shared case is decided: preserved under common witness, false without it.",
   "(d) G0001 row-level identity (owner derivation, checked): with M the row-level MUS family and own the row->gadget map, the gadget-level MUS family equals the inclusion-minimal elements of {own(M)}: a gadget set T is inconsistent iff some MUS M has M subset rows(T) iff own(M) subset T; it holds with shared auxiliaries (consistency is joint over (x,z)); it does NOT give the matroid/port property at gadget level, and it compares to the joint system, not to the projected-owner clutter of G0002/G0004."
  ],
  "guarantees": [
   "S0112 is a POSITIVE sufficient lemma (common witness z0 in every relation => satisfiability of every occurrence subset is preserved).",
   "(c) CORRECTION of 18315 wording: satisfiability preservation is decision-level, not set-level: for an owner set S it holds iff (intersection of P_i over S nonempty => P_12(S) nonempty); the pointwise defect L(S) empty is sufficient, not necessary; the failing subsets are exactly those with P_12(S) empty and L(S)=intersection of the P_i nonempty, i.e. false-consistent subsets of the projected clutter.",
   "(d) G0001 row-level identity (owner derivation, checked): with M the row-level MUS family and own the row->gadget map, the gadget-level MUS family equals the inclusion-minimal elements of {own(M)}: a gadget set T is inconsistent iff some MUS M has M subset rows(T) iff own(M) subset T; it holds with shared auxiliaries (consistency is joint over (x,z)); it does NOT give the matroid/port property at gadget level, and it compares to the joint system, not to the projected-owner clutter of G0002/G0004."
  ],
  "bounds": [
   "exactly those with P_12(S) empty and L"
  ],
  "compatibility": [
   "NOT closed in the graph, closing needs the review gate).",
   "WORDING: G0001 'Auxiliary-variable gadgets are not covered by Lemma B; need a minor argument or a smallest counterexample' (CLOSING_SURVIVED_CLOSURE_UNCONFIRMED);"
  ],
  "assumptions": [
   "With S0112 the shared case is decided: preserved under common witness, false without it."
  ]
 },
 "connection": "MECHANISM mech:x18322-candidate-closures-in-question-family-q-0332cb0a65-re: S0112 is a POSITIVE sufficient lemma (common witness z0 in every relation => satisfiability of every occurrence subset is preserved).; (c) CORRECTION of 18315 wording: satisfiability preservation is decision-level, not set-level: for an owner set S it holds iff (intersection of P_i over S nonempty => P_12(S) nonempty); the pointwise defect L(S) empty is sufficient, not necessary; the failing subsets are exactly those with P_12(S) empty and L(S)=intersection of the P_i nonempty, i.e. false-consistent subsets of the projected clutter.; (d) G0001 row-level identity (owner derivation, checked): with M the row-level MUS family and own the row->gadget map, the gadget-level MUS family equals the inclusion-minimal elements of {own(M)}: a gadget set T is inconsistent iff some MUS M has M subset rows(T) iff own(M) subset T; it holds with shared auxiliaries (consistency is joint over (x,z)); it does NOT give the matroid/port property at gadget level, and it compares to the joint system, not to the projected-owner clutter of G0002/G0004.",
 "origin": "director",
 "prev": "5598e4c7457e66bbfaea30452d186bd73837826671ae2df160d7fecd0430c1be",
 "hash": "0d22cd0a69c6b13088fce5c32de9596f5ed285fe7389f3152fb3c21fcedd2d6f"
}
```
