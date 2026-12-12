# BSD-001 — Stand 2026-12-12

Forschungsprogramm Birch–Swinnerton-Dyer, Fokuskurve 389a1 (Rang 2). Kanonische Quelle: /root/BSD-001 (lokal).

- `beweisbuch/EXPERIMENTS.md` — Ledger: Hypothesen, Urteile, Refuter-Korrekturen (durchgestrichen, datiert), DO-NOT-RE-ATTACK.
- `wissensgraph/` — Forschungsgraph (core-nodes.csv: id,label,source,status; core-edges.csv; load.sh/queries.sql für DuckDB).
- `lean/` — Lean-4-Formalisierung (Lean 4.35.0 + Mathlib), ohne sorry; Build: `lake build` im Lean-Projekt.
- `literatur/` — Literaturnotizen mit ZITAT/EXTERN-Kennzeichnung.
- `rechnung/` — Rust-Kurihara-Kern kur4.rs und x86-64-Assembler eval389.S (Reproduce-Blöcke im Ledger, ACC-1).
- `CROSS-PROJECT-LEAN-INDEX.md` — Index der Lean-Dateien BSD/YM/PNP und aller Ausschlussresultate.

Status: Ш(E)[p]=0 für unendlich viele p ist für 389a1 nicht bewiesen; offenes Kernlemma L* (siehe Ledger).
