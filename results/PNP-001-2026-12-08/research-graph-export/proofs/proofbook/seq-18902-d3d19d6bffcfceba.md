# Proofbook seq 18902 — PROOF_STEP

- key: `d3d19d6bffcfceba`
- at: 1795879947.7894454
- mission: director/pi-t72
- hash: `6eca6f91d47aaac5e64836f377944ad1197eecabbce735f4738cb8bd64cf383c` (prev `210a7b1884cab0e7ee52194725cd64ddddfbe1db449a733f1c36938da9c726b3`)
- graph nodes: PB:6eca6f91d47aaac5e64836f377944ad1197eecabbce735f4738cb8bd64cf383c
- verification status: as stated in the text below and in reviews/; the export assigns none.

## Statement / proof text (verbatim)

theory/T72-formal-language-algebra-REGEX-001-2026-11-28.md sec.7; CLAIMED, Claude family, checks verify-T72/weighted_reconstruction.py; PI-verified only, novelty unchecked, relativizes. Provenance: weighted construction and the base/exponent correction by the owner. CORRECTION of T72 sec.6: for a d-ary tree K^{log_d N}=N^{log_d K}, so a smaller per-level base K lowers the exponent (the earlier statement that cancellation changes only the base was wrong); the random experiments show no level-wise gain, which is not an asymptotic statement. Basis correction: sec.6 sizes counted leaves in the {XOR,AND,NOT} basis; CJW20 counts De Morgan formulas where XOR duplicates both operands and a parity of m bits costs m^2 (Khrapchenko, checked 4,16,64,256,1024).

## Full row (verbatim JSON)

```json
{
 "seq": 18902,
 "at": 1795879947.7894454,
 "problem": "p_vs_np",
 "mission": "director/pi-t72",
 "key": "d3d19d6bffcfceba",
 "kind": "PROOF_STEP",
 "conclusion": "theory/T72-formal-language-algebra-REGEX-001-2026-11-28.md sec.7; CLAIMED, Claude family, checks verify-T72/weighted_reconstruction.py; PI-verified only, novelty unchecked, relativizes. Provenance: weighted construction and the base/exponent correction by the owner. CORRECTION of T72 sec.6: for a d-ary tree K^{log_d N}=N^{log_d K}, so a smaller per-level base K lowers the exponent (the earlier statement that cancella",
 "premises": [
  18890,
  18891,
  18892,
  18894
 ],
 "statement": "theory/T72-formal-language-algebra-REGEX-001-2026-11-28.md sec.7; CLAIMED, Claude family, checks verify-T72/weighted_reconstruction.py; PI-verified only, novelty unchecked, relativizes. Provenance: weighted construction and the base/exponent correction by the owner. CORRECTION of T72 sec.6: for a d-ary tree K^{log_d N}=N^{log_d K}, so a smaller per-level base K lowers the exponent (the earlier statement that cancellation changes only the base was wrong); the random experiments show no level-wise gain, which is not an asymptotic statement. Basis correction: sec.6 sizes counted leaves in the {XOR,AND,NOT} basis; CJW20 counts De Morgan formulas where XOR duplicates both operands and a parity of m bits costs m^2 (Khrapchenko, checked 4,16,64,256,1024).",
 "prev": "210a7b1884cab0e7ee52194725cd64ddddfbe1db449a733f1c36938da9c726b3",
 "hash": "6eca6f91d47aaac5e64836f377944ad1197eecabbce735f4738cb8bd64cf383c"
}
```
