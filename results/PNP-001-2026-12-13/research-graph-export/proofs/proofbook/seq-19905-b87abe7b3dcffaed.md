# Proofbook seq 19905 — CONNECTION

- key: `b87abe7b3dcffaed`
- at: 1795929986.8307126
- mission: director/mechanism-extraction
- hash: `8f4fe9b13ab02f625612e93e3125b90d15143faad7a9c90774da561a7396ba55` (prev `7c0f1db2ab49cdd97d2b9f82d5b868383a8cb29a841dca25891b63625ea84c3d`)
- graph nodes: PB:8f4fe9b13ab02f625612e93e3125b90d15143faad7a9c90774da561a7396ba55
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)



## Full row (verbatim JSON)

```json
{
 "seq": 19905,
 "at": 1795929986.8307126,
 "problem": "p_vs_np",
 "mission": "director/mechanism-extraction",
 "key": "b87abe7b3dcffaed",
 "kind": "CONNECTION",
 "about": [
  "mech:x19900-claimed-claude-family"
 ],
 "bingo": {
  "record": "MECHANISM",
  "id": "mech:x19900-claimed-claude-family",
  "name": "x19900 CLAIMED, Claude family;",
  "preconditions": "CORRECTIONS to T98 ADDENDUM 1: (a) 'with the roles of c0/c1 swapped it is 1-b' is WRONG: the clause is symmetric in c0,c1; x_k=1-b_k only if the ids are swapped (id(x_k)=2k+1, id(xbar_k)=2k).; (b) 'c0,c1 ids larger than all input ids' is SUFFICIENT, not necessary: for sorted triples the position of the changing entry is the same for b=0,1 whenever c0,c1 are not between 2k and 2k+1, automatic for integer ids since the two ids are consecutive (tested with ids interleaved between different inputs' pairs).; Script: n=2: 135 vars, 111 clauses, every one of the 2n^2=8 input bits occurs in exactly ONE clause; unique extension (complete search) and correct output on ALL 2^8 inputs; n=3: 425 vars, 347 clauses, 18 input bits each in exactly one clause; unique extension verified on 3000 random inputs plus ALL 3072 pairs (X, permutation Y) - NOT all 2^18 inputs; sum_Y f_n(X,Y) = per(X) for all 2^4 resp. 2^9 matrices X (n=3 via the structured pairs, which suffice since f_n(X,Y)=0 for non-permutation Y).; Consequence (unchanged scope): P1/P2 (per_n = 2^{n^2} f^_n(X,1/2), Raz); CORRECTIONS to T98 ADDENDUM 1: (a) 'with the roles of c0/c1 swapped it is 1-b' is WRONG: the clause is symmetric in c0,c1; x_k=1-b_k only if the ids are swapped (id(x_k)=2k+1, id(xbar_k)=2k).; Consequence (unchanged scope): P1/P2 (per_n = 2^{n^2} f^_n(X,1/2), Raz) then give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound.",
  "effect": "So 'T52 => one occurrence' is FALSE. - It holds for the ENTRY-GADGET compile: input x_k enters only through the clause (e_k, c0, x_k) [x_k + e_k + c0 = 1, c0 = 0, so e_k = NOT x_k]; the wire pair is (w0,e_k) with the complement clause (w0,e_k,c0).; Then every external input occurs in exactly 1 clause, constants gadget (t,a,b),(t,a,c),(t,b,c) forces t=1,a=b=c=0, and the full adder (55 vars, 45 clauses) has a UNIQUE extension with correct sum/carry on all 8 inputs (complete enumeration).; Fixing clause k (ordered triple, entry positions fixed): (2k+b_k, c0, c1), meaning var(2k+b_k)+c0+c1=1, hence var(2k+b_k)=0.; P3: f_n(X,Y)=[Y permutation matrix and Y<=X] as an exact variable-injective restriction Compile f_n (rows/columns exactly-one via XOR and AND-not-all, Y_ij<=X_ij via NOT Y OR X, big AND) with entry gadgets.; So in the T52 (RHS) format f_n is exactly the selector restricted to the sign/RHS bits of the 2n^2 entry clauses with all other clause data constant, an injective map of input bits to parameters, auxiliaries uniquely determined.; give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound.",
  "limitations": "NOT independently verified; staging; literature = local paper read, not verified by PI; complete file text follows. theory/T101. # T101 - L4: one-occurrence / Exact-One property of the full T52 encoding; convention fix for T98;; L4 verdict (T52 format: instance = sum of internal vars + external x = 1 per clause, x on the right-hand side) - The one-occurrence property is NOT a property of the T52 encoding as such (T52 allows any positive 1-in-3 formula phi(x,y) with external inputs).; COUNTEREXAMPLE (script, DIRECT compile of AND(x0,x1), AND(NOT x0,x1) with the external x0 used wherever the input is needed): x0 occurs in 3 clauses, x1 in 1.; So 'T52 => one occurrence' is FALSE. - It holds for the ENTRY-GADGET compile: input x_k enters only through the clause (e_k, c0, x_k) [x_k + e_k + c0 = 1, c0 = 0, so e_k = NOT x_k]; the wire pair is (w0,e_k) with the complement clause (w0,e_k,c0).; Convention (explicit; supersedes the notes in T98 ADDENDUM 1 and the owner text) Variable ids: x_k = 2k, xbar_k = 2k+1 (k=0..K-1); c0, c1 are further variables with ids NOT in {0..2K-1}; the constants gadget forces c0=0, c1=1.; CORRECTIONS to T98 ADDENDUM 1: (a) 'with the roles of c0/c1 swapped it is 1-b' is WRONG: the clause is symmetric in c0,c1; x_k=1-b_k only if the ids are swapped (id(x_k)=2k+1, id(xbar_k)=2k).; (b) 'c0,c1 ids larger than all input ids' is SUFFICIENT, not necessary: for sorted triples the position of the changing entry is the same for b=0,1 whenever c0,c1 are not between 2k and 2k+1, automatic for integer ids since the two ids are consecutive (tested with ids interleaved between different inputs' pairs).; P3: f_n(X,Y)=[Y permutation matrix and Y<=X] as an exact variable-injective restriction Compile f_n (rows/columns exactly-one via XOR and AND-not-all, Y_ij<=X_ij via NOT Y OR X, big AND) with entry gadgets.; Script: n=2: 135 vars, 111 clauses, every one of the 2n^2=8 input bits occurs in exactly ONE clause; unique extension (complete search) and correct output on ALL 2^8 inputs; n=3: 425 vars, 347 clauses, 18 input bits each in exactly one clause; unique extension verified on 3000 random inputs plus ALL 3072 pairs (X, permutation Y) - NOT all 2^18 inputs; sum_Y f_n(X,Y) = per(X) for all 2^4 resp. 2^9 matrices X (n=3 via the structured pairs, which suffice since f_n(X,Y)=0 for non-permutation Y).; So in the T52 (RHS) format f_n is exactly the selector restricted to the sign/RHS bits of the 2n^2 entry clauses with all other clause data constant, an injective map of input bits to parameters, auxiliaries uniquely determined.; The selector (index-bit) format uses the same system with each entry clause (e_k,c0,x_k) replaced by the fixing clause of section 2 plus the forced variable; that parametrisation change is verified at gadget level (exact_one.py) but NOT re-run for the full f_n in index-bit format.; Label: VERIFIED in T52 format (n=2 exhaustive, n=3 partial); index-bit format CONDITIONAL on the unchanged gadget argument.; Consequence (unchanged scope): P1/P2 (per_n = 2^{n^2} f^_n(X,1/2), Raz) then give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound.",
  "correctness": "source status UNVERIFIED_STEP; PROOF_STEP seq 19900 (extraction preserves, never upgrades the status)",
  "representations": "restriction, matrix, symmetric, sign, circuit, formula, gate",
  "interfaces": "restriction, matrix, symmetric, sign, circuit, formula, gate, bound:exactly 1 clause, bound:exactly the lowest bit of entry 1 of c, bound:Y<=X",
  "provenance": "PROOF_STEP seq 19900 key d42ea6c7fb3d9d22 mission director/pi-t76; source completeness FULL_STATEMENT",
  "basis": "EXTRACTED",
  "verification": "UNVERIFIED_STEP",
  "operations": [
   "restriction",
   "matrix",
   "symmetric",
   "sign",
   "circuit",
   "formula",
   "gate"
  ],
  "invariants": [
   "Flipping x_k flips exactly the lowest bit of entry 1 of clause k; clauses j!=k are unchanged (one index bit per input).",
   "Label: VERIFIED in T52 format (n=2 exhaustive, n=3 partial); index-bit format CONDITIONAL on the unchanged gadget argument.",
   "Consequence (unchanged scope): P1/P2 (per_n = 2^{n^2} f^_n(X,1/2), Raz) then give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound."
  ],
  "guarantees": [
   "So 'T52 => one occurrence' is FALSE. - It holds for the ENTRY-GADGET compile: input x_k enters only through the clause (e_k, c0, x_k) [x_k + e_k + c0 = 1, c0 = 0, so e_k = NOT x_k]; the wire pair is (w0,e_k) with the complement clause (w0,e_k,c0).",
   "Then every external input occurs in exactly 1 clause, constants gadget (t,a,b),(t,a,c),(t,b,c) forces t=1,a=b=c=0, and the full adder (55 vars, 45 clauses) has a UNIQUE extension with correct sum/carry on all 8 inputs (complete enumeration).",
   "Fixing clause k (ordered triple, entry positions fixed): (2k+b_k, c0, c1), meaning var(2k+b_k)+c0+c1=1, hence var(2k+b_k)=0.",
   "P3: f_n(X,Y)=[Y permutation matrix and Y<=X] as an exact variable-injective restriction Compile f_n (rows/columns exactly-one via XOR and AND-not-all, Y_ij<=X_ij via NOT Y OR X, big AND) with entry gadgets.",
   "So in the T52 (RHS) format f_n is exactly the selector restricted to the sign/RHS bits of the 2n^2 entry clauses with all other clause data constant, an injective map of input bits to parameters, auxiliaries uniquely determined.",
   "give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound."
  ],
  "bounds": [
   "exactly 1 clause",
   "exactly the lowest bit of entry 1 of c",
   "Y<=X",
   "Y_ij<=X_ij",
   "exactly ONE clause",
   "exactly one clause",
   "exactly the selector restricted to the",
   "n^2}",
   "f^_n"
  ],
  "compatibility": [
   "CORRECTIONS to T98 ADDENDUM 1: (a) 'with the roles of c0/c1 swapped it is 1-b' is WRONG: the clause is symmetric in c0,c1; x_k=1-b_k only if the ids are swapped (id(x_k)=2k+1, id(xbar_k)=2k).",
   "Consequence (unchanged scope): P1/P2 (per_n = 2^{n^2} f^_n(X,1/2), Raz) then give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound."
  ],
  "assumptions": [
   "CORRECTIONS to T98 ADDENDUM 1: (a) 'with the roles of c0/c1 swapped it is 1-b' is WRONG: the clause is symmetric in c0,c1; x_k=1-b_k only if the ids are swapped (id(x_k)=2k+1, id(xbar_k)=2k).",
   "(b) 'c0,c1 ids larger than all input ids' is SUFFICIENT, not necessary: for sorted triples the position of the changing entry is the same for b=0,1 whenever c0,c1 are not between 2k and 2k+1, automatic for integer ids since the two ids are consecutive (tested with ids interleaved between different inputs' pairs).",
   "Script: n=2: 135 vars, 111 clauses, every one of the 2n^2=8 input bits occurs in exactly ONE clause; unique extension (complete search) and correct output on ALL 2^8 inputs; n=3: 425 vars, 347 clauses, 18 input bits each in exactly one clause; unique extension verified on 3000 random inputs plus ALL 3072 pairs (X, permutation Y) - NOT all 2^18 inputs; sum_Y f_n(X,Y) = per(X) for all 2^4 resp. 2^9 matrices X (n=3 via the structured pairs, which suffice since f_n(X,Y)=0 for non-permutation Y).",
   "Consequence (unchanged scope): P1/P2 (per_n = 2^{n^2} f^_n(X,1/2), Raz)"
  ]
 },
 "connection": "MECHANISM mech:x19900-claimed-claude-family: So 'T52 => one occurrence' is FALSE. - It holds for the ENTRY-GADGET compile: input x_k enters only through the clause (e_k, c0, x_k) [x_k + e_k + c0 = 1, c0 = 0, so e_k = NOT x_k]; the wire pair is (w0,e_k) with the complement clause (w0,e_k,c0).; Then every external input occurs in exactly 1 clause, constants gadget (t,a,b),(t,a,c),(t,b,c) forces t=1,a=b=c=0, and the full adder (55 vars, 45 clauses) has a UNIQUE extension with correct sum/carry on all 8 inputs (complete enumeration).; Fixing clause k (ordered triple, entry positions fixed): (2k+b_k, c0, c1), meaning var(2k+b_k)+c0+c1=1, hence var(2k+b_k)=0.; P3: f_n(X,Y)=[Y permutation matrix and Y<=X] as an exact variable-injective restriction Compile f_n (rows/columns exactly-one via XOR and AND-not-all, Y_ij<=X_ij via NOT Y OR X, big AND) with entry gadgets.; So in the T52 (RHS) format f_n is exactly the selector restricted to the sign/RHS bits of the 2n^2 entry clauses with all other clause data constant, an injective map of input bits to parameters, auxiliaries uniquely determined.; give a multilinear-FORMULA bound for the selector restriction only if (i) Raz as cited, (ii) the formula model is syntactically multilinear and constants substituted for index/sign variables keep it so - a bound in a restricted arithmetic model, not a Boolean bound.",
 "origin": "director",
 "prev": "7c0f1db2ab49cdd97d2b9f82d5b868383a8cb29a841dca25891b63625ea84c3d",
 "hash": "8f4fe9b13ab02f625612e93e3125b90d15143faad7a9c90774da561a7396ba55"
}
```
