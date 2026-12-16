# Hutter Prize — Zielbedingungen V1.0

Stand: 2026-12-16. Status: Spezifikation, keine eigene Messung, keine Einreichung.

## 1. Benchmark und Identität

Eingabe X = enwik9, exakt N = 1 000 000 000 Bytes (dezimal). UTF-8/XML-Wikipedia-Auszug, einschließlich aller Metadaten, Formatierungen und Sonderzeichen; keine Normalisierung ohne vollständige Umkehrbarkeit.
Offizieller Download: https://mattmahoney.net/dc/enwik9.zip
Referenzprüfsummen des entpackten enwik9:
- MD5: e206c3450ac99950df65bf70ef61a12d
- SHA-1: 2996e86fb978f93cca8f566cc56998923e7fe581
Quelle: https://mattmahoney.net/dc/textdata.html
Die Datei wurde hier nicht heruntergeladen oder lokal verifiziert.

## 2. Exaktes Optimierungsproblem

C(X) = A; D(A) = X. Für die selbstextrahierende Form ist A selbst das ausführbare Dekompressionsprogramm einschließlich Nutzlast. Byteweiser Vergleich muss für alle N Bytes Gleichheit ergeben; Hashes dienen zusätzlich zur Reproduzierbarkeit.

Minimiere S in Bytes:
- Selbstextrahierend: S = |C| + |A| + O.
- Getrennt: S = |C| + 2|D| + |B| + O.
- Identisches Programm für beide Richtungen: S = |C| + |B| + O, entsprechend der offiziellen Sonderregel (C=D).
B bezeichnet das getrennte Archiv; O bezeichnet die zu zählenden erforderlichen Kommandozeilenoptionen für Ausführung bzw. Kompilierung. Die akzeptierte Verpackung kann ausführbarer Code oder genehmigter Source-ZIP sein.
Alle erforderlichen Modelle, Gewichte, Wörterbücher, Tabellen und Rekonstruktionsdaten müssen in den gezählten Artefakten enthalten oder deterministisch daraus erzeugbar sein. Kein nicht gezählter Datenkanal.
Preisgeld P = 500000 EUR * (L-S)/L bei anerkannter Einreichung mit mindestens 1% Verbesserung. Für ein Wunschpreisgeld p gilt S <= floor(L*(1-p/500000)).
Zusätzlich messen: b = 8*S/N Bits je Eingabebyte, inklusive aller gezählten Artefakte. Keine Verwechslung mit reiner Archivgröße oder Perplexity.

## 3. Referenzen und bewegliche Zielgrenze

Offiziell prämiert: fx2-cmix-T, Einreichung 2026-07-24, L=100424672 Bytes; 2026-09-30 prämiert laut Benchmark.
Öffentliche Einreichungen (nicht als neue offiziell prämierte Rekorde behandeln):
| Verfahren | Datum | S in Bytes |
|---|---|---:|
| zmix | 2026-09-14 | 99312424 |
| cmix-lex-transformer lexth11c | 2026-09-27 | 99313750 |
| cmix-neif 1.0 | 2026-10-05 | 95914051 |
| cmix-neif-beehive | 2026-10-23 | 94705591 |
| cmix-neif 2.0 | 2026-10-30 | 93388956 |
| cmix-neif-brainfreeze | 2026-12-08 | 92377889 |

Quelle: https://mattmahoney.net/dc/text.html (Einreichungs- und Teststatus getrennt beachten; für cmix-neif 2.0 zusätzlich 93388972 Bytes im Prüflauf).
| Preisgeld | Max. S bei offiziellem L | Max. S bei hypothetischem L=92377889 |
|---:|---:|---:|
| 5000 EUR | 99420425 | 91454110 |
| 10000 EUR | 98416178 | 90530331 |
| 50000 EUR | 90382204 | 83140100 |

Projektziel (vorläufig, nicht Wettbewerbsregel): S <= 90530331 Bytes (0.724242648 bits/Eingabebyte), unter der Annahme der Anerkennung von Brainfreeze als Referenz. Vor jedem Einreichungsentscheid offizielle Rekordseite und ausstehende Einreichungen aktualisieren. Reihenfolge der Einreichungen kann das tatsächliche Preisgeld ändern. Nicht regelkonforme Ergebnisse sind keine Preisreferenz.

## 4. Zulassungsbedingungen

- Linux oder Windows auf x86 (32/64 Bit); Entwicklungsziel Linux x86-64, Rust. Keine zusätzlichen Runtime-Installationen. Standard-Systembibliotheken erlaubt.
- Ein CPU-Kern; keine GPU bei beiden Wettbewerbsoperationen. Offline-Training ist laut FAQ nicht grundsätzlich ausgeschlossen; unsere Entwicklungsstrategie bleibt CPU-lokal ohne bezahlte Cloud.
- Pro Programm maximal 10 GB RAM und 100 GB temporärer Speicher laut Detailregeln; Hauptseite formuliert strikt darunter. Konservative interne Prüfung: peak RSS und temporärer Speicher jeweils unter 10^10 bzw. 10^11 Bytes; tatsächliche Messkonvention der Jury vor Abgabe klären.
- Je Programm Laufzeit < 70000/T Stunden, T = Geekbench 5 Single-Core-Score. Beispiele aus Detailregeln: T=1427 => 49.054 h; T=1310 => 53.435 h. Testhardware kann wechseln. Ältere FAQ nennen abweichende Werte; aktuelle Detailregeln und Hauptseite sind maßgeblich, bei Unklarheit Jury kontaktieren.
- Beide Operationen ohne Netzwerk und ohne fremde Dateien, Wörterbücher oder externe Modelle; nur definierte Eingabe, eingereichte Artefakte und zulässige Standardumgebung.
- Spezifische Optimierung für enwik9 ist zulässig. Keine Umgehung des Wettbewerbs durch versteckte Informationsquellen.
- Rust-Binaries sind durch die plattformbezogene Regel grundsätzlich möglich; Rust-Source-ZIP als Alternative zur Binärgröße ist nicht ausdrücklich aufgeführt und muss vor Verwendung als Wertungsgrundlage bestätigt werden.

## 5. Interne Abnahme (alle Bedingungen gemeinsam)

G1 Eingabedatei: Größe und Referenzhashes stimmen.
G2 Roundtrip: vollständiger byteweiser Vergleich erfolgreich, Ausgabegröße exakt N.
G3 Score: tatsächliche Dateilängen inklusive Code, Modell, Optionen und sämtlicher erforderlicher Daten gemessen, S unter gültiger Zielgrenze.
G4 Ressourcen: separate vollständige Encode-/Decode-Läufe mit einem CPU-Kern, dokumentierten Wall- und CPU-Zeiten, Peak-RSS, temporärem Disk-Peak und Geekbench-5-Score.
G5 Isolation: saubere Offline-Umgebung; kein Zugriff auf Originaldatei während Decode, keine nicht eingereichten Abhängigkeiten.
G6 Reproduzierbarkeit: Quellrevision, Build-Flags, Toolchain, Version, Eingabe- und Artefakt-Hashes, genaue Ausführungsanweisungen und Messprotokoll; Wiederholung auf unabhängiger Umgebung vor Preisbehauptung.
G7 Einreichbarkeit: Lizenz/Attribution aller Komponenten geklärt; vollständige Dokumentation. Vor Veröffentlichung eigener proprietärer Implementierungen Freigabe einholen.

Kleinere enwik8/Teilstichproben dienen nur der Forschung, nicht dem Nachweis eines Rekords. Keine Extrapolation als Beweis. Keine CI/CD oder Subagenten in diesem Initialisierungsschritt.

## 6. Einreichung und Auszahlung

Der Wettbewerb ist offen für Nicht-Jurymitglieder. Die Einreichung erfolgt per E-Mail an die drei in den offiziellen Regeln angegebenen Ansprechpartner und umfasst Downloadlinks der Artefakte, kurze Ausführungsanweisung, Programmversionen und Optionen, Größen, Laufzeiten, Speicherverbrauch, Hardware/OS/Geekbench-5, dokumentierten Quellcode unter OSI-Lizenz, algorithmische Erläuterung sowie Build-Anleitung. Bei mehreren Autoren gemeinsame Vereinbarung der Preisgeldverteilung. Öffentliche Prüfung mindestens 30 Tage; kein einklagbarer Zahlungsanspruch, finale Entscheidung durch Marcus Hutter. Keine Preisgeldgarantie. Das öffentliche FruitStack-Eval enthält hier nur die Zieldefinition, nicht den Wettbewerbsquellcode.

## 7. Primärquellen

- Offizieller Rekord und Hauptbedingungen: https://www.hutter1.net/prize/
- Detaillierte Regeln: https://www.hutter1.net/prize/hrules.htm
- FAQ: https://www.hutter1.net/prize/hfaq.htm
- Datensatz: https://mattmahoney.net/dc/textdata.html
- Einreichungen und Benchmark: https://mattmahoney.net/dc/text.html

Alle Quellen geprüft am 2026-12-16. Regeln und Referenzwerte können sich ändern.
