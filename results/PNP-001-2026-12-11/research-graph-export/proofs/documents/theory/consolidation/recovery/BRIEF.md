# PNP-001 Complete Proof Recovery — shared brief for recovery agents (2026-12-05)

Owner order: RESEARCH FREEZE, evidence recovery only. No new proofs, hypotheses, experiments, counterexamples, research branches. Do not run m97-2. Do not modify V26 or any original file. Rust only for any new utility (cargo: ~/.cargo/bin/cargo). Read-only SQL on the scratch graph copy is allowed as `$S/ddb/bin/python -I -c "<one read-only query>"` (no scripts, no writes). No pkill -f / pgrep -f. Bound every output (≤100 lines, ≤200 chars/line); never cat files >300 lines.

S = /tmp/claude-0/-root/5714c268-5024-4035-86e9-ea07eff7a9fa/scratchpad
Project = /root/fruits/research/PNP-001

## Sources
- Proofbook: canonical `/var/backups/pnp001-staging/canonical-2026-12-03/proofbook.jsonl` (21,671 rows; = `/var/lib/pnp001-graph-sync/work/proofbook.jsonl`). GitHub snapshot `$S/pnp-gh/proofbook.jsonl` (9,631 rows, state 2026-11-22). Later rehearsal copy `$S/rehearsal/proofbook.jsonl` (23,668 rows; NOT authoritative, say so if used). Second ledger `/var/lib/cherryme/knowledge/proofs/p_vs_np.jsonl` (653 rows).
- Research graph: read-only copy `$S/rg/rg.duckdb` (original `Project/graph/research_graph.duckdb` — never open the original).
- Theory: `Project/theory/` (393 files), `Project/theory/consolidation/` (today's consolidation: REGISTER-T000-T272, DEPGRAPH-FORMAL, CROSS-LAYER-A/B/C, STRUCTURAL-NOT-NECESSITY-REGISTER, FINAL-PROOF-CHAIN-STATUS, PROOF-SYSTEM-PLACEMENT, REFUTER-LEMMA-U). Reuse them; do not redo.
- Lean: `Project/lean/*.lean` (100 files), hash-bound logs `Project/audits/lean-hashbound-2026-12-03/`, `Project/audits/lean-compile-2026-12-03/`. Also `Project/formal/`.
- Rust checks and logs: `Project/checks/`.
- Manuscripts: `Project/manuscript/` (V16, V17, paper v0.x); V26 text copy `$S/v26.txt` (sha256 d7b845fe…), PDF `/root/.claude/uploads/5714c268-5024-4035-86e9-ea07eff7a9fa/15aea6dd-PNP-001_V26_Paper_EN.pdf`.
- Audits: `Project/audits/RECOVERY-MANIFEST-2026-12-03.md`, `FULL-CORPUS-CHAIN-SEARCH-2026-11-30.md`, `OBL-reconciliation-2026-11-30.md`; ledgers `Project/BOUNDS-LEDGER-2026-12-01.md`, `EXCLUSION-LEDGER-2026-12-01.md`, `Project/ledger/`.
- Session transcript (large JSONL; grep only, bounded): `/root/.claude/projects/-root/5714c268-5024-4035-86e9-ea07eff7a9fa.jsonl`.

## Record per result (one JSON object per line in your .jsonl)
{"id","statement" (exact, with quantifiers, quoted or ≤300 chars faithful),"source" (file:line or proofbook seq),"proof_location","assumptions","model_and_bound","verification" (Lean file+theorem+log / Rust check / paper only / none),"status" (BEWIESEN|BEDINGT|WIDERLEGT|OFFEN|EXTERN|ZITAT|NOT_FOUND),"depends_on" [ids],"corrections" (withdrawals, counterexamples, later fixes),"sat_side_reconstruction" (yes/no/partial + one line),"portfolio_applicability" (one line),"read_primary" (true/false)}
Only `read_primary: true` if you read the original text yourself. Mark every link as "established" (stated in a source) or "proposed" (your reading). Never fill a gap.

## Priorities
Results that avoid global selection, full enumeration, explicit tensor materialization, repeated state construction, unnecessary UNSAT refutation. Search for any already-established complete implication chain to polynomial SAT witness reconstruction (portfolio coverage counts). Finite empirical success, compact representation and poly verification are NOT poly construction.
Do NOT assume R5, MI-21, BRL, OBL-Ω, universal hull-exactness or CSPLIT completeness are necessary.
