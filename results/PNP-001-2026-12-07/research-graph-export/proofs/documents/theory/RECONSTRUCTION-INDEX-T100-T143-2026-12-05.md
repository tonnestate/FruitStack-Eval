# Rekonstruktionsindex: angeblich fehlende Theorieberichte (Claude, 2026-12-05)

**Befund.** Die Konsolidierung vom 2026-12-04 hat nur `theory/` durchsucht. Die Inhalte von T100 und T105–T118 liegen als Owner-Mandate mit PI-Herleitung und Status in `/root/contracts/`. Die Prüfskripte liegen in `theory/verify-T1xx-*`. Verloren ist von diesen Berichten nichts; nur der Ablageort war anders.

| ID | Inhalt | Quelle |
|---|---|---|
| T100 | Owner-Mandat + PI-Check (CEL / ML-Identität) | `/root/contracts/T100-OWNER-INTEGRATED-MANDATE-AND-PI-CHECK-2026-11-29.md`, `verify-T100-ml_identity.py` |
| T105 | Blind cores six + Primkopplung | `/root/contracts/T105-BLINDCORE-SIX-AND-PRIME-COUPLING-OWNER-2026-11-29.md`, `verify-T105-blind-cores.py` |
| T106 | Direkte Entscheidungsrestriktion, ML-Schranke | `/root/contracts/T106-...`, `verify-T106-divfree.py` |
| T107 | Minimum Affine Blindness Law | `/root/contracts/T107-...`, `verify-T107-mabl.py` |
| T108 | MABL: exaktes modulares Lösbarkeitskriterium (n = k+2, gcd-Formel, Owner-Formel bestätigt) | `/root/contracts/T108-MABL-CLASSIFICATION-OWNER-2026-11-29.md`, `verify-T108-*.py` |
| T109 | MAOCL Vier-Familien-Klassifikation | `/root/contracts/T109-...`, `verify-T109*/` |
| T110 | Arithmetic Obstruction Spectrum | `/root/contracts/T110-ARITHMETIC-OBSTRUCTION-SPECTRUM-OWNER-2026-11-29.md`, `verify-T110-spectrum.py` |
| T110→T116 | Worker-Bericht MABL/MAOCL universeller Beweis (ID-Kollision, umbenannt) | `theory/T116-maocl-universal-proof-and-mabl-verification-2026-11-29.md` |
| T111 | Primzahlpotenz-sensitiver Minimalkern (n = 8, k = 4, 5 Klauseln; mod-4-Zertifikat) | `/root/contracts/T111-...`, `verify-T111-prime-power-core.py` |
| T112 | Word-RAM-Kalibrierung | `/root/contracts/T112-...`, `theory/T112-instruction-level-calibration-2026-11-29.md` |
| T113 | UMSRL (Satz + Konstruktion, PI geprüft) | `/root/contracts/T113-UMSRL-...`, `verify-T113-umsrl.py` |
| T114 | UMSRL zyklische Kompression | `/root/contracts/T114-...`, `verify-T114*.py` |
| T115 | Minimale Realisierung: k ≥ p^h + p (Z. 8) und die q-Schranke | `/root/contracts/T115-MINIMUM-REALISATION-MODULAR-SPECTRA-OWNER-2026-11-29.md`, `verify-T115-minrealisation.py` |
| T117/T118 | Rangesetz / Minimalität T111; quadratische PIT | `/root/contracts/T117-...`, `/root/contracts/T118-...` |
| T139, T142, T143 | Nur Prüfskripte und Ausgaben (Closure-Stufen, adaptive/deterministische Selbstvervollständigung) | `checks/T139*`, `checks/T142*`, `checks/T143*` |
| T12, T14, T250 | T12 nur im Graph (Hardness Magnification); T14 laut Graph nie angelegt; T250 nirgends referenziert | `CONSOLIDATION-INVENTORY-T001-T272-2026-12-05.md` |

**Globale Kostenschranke.** Sie ist vorhanden: V17 Theorem 11.5, `manuscript/PNP-001-V17-2026-12-02.md:2098` (amortisiert, Fortschrittszähler u ≤ p(N), Potential Ψ). T363 §23.17 ist ein Spezialfall davon (Ψ = 0, u = μ) und wird nicht neu geführt.

**Offen ist nur der Nachweis der Voraussetzungen von Theorem 11.5** (u, Ψ) für eine konkrete vollständige Operatorfolge. Das ist die Coverage-Frage aus §23.17.
