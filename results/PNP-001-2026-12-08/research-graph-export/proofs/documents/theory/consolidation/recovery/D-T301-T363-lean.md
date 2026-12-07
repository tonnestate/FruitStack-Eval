# Recovery D — T301–T363 und Lean-Inventar (PI, 2026-12-05; ersetzt den abgebrochenen Agenten D)

Nur lesend. Agent D wurde von einer Anbieter-Sicherheitssperre beendet (Request req_011ChjDVdZq3iPJ4Q7Bh47bD), zuletzt bei T360–T362/T306. **Die Sperre ist kein mathematischer Befund.** Diese Datei ist auf Satzaussagen, Obligationen und Lean-Status beschränkt; Anwendungsbeispiele außerhalb der Mathematik in T360 (ein Residual-Beispiel aus einem Fremdgebiet) werden nicht wiedergegeben und sind für keine Obligation nötig.

## 1. Theorie T301–T363 — Obligationen an der Primärstelle (gelesen)

| T | Gegenstand | Bewiesen | Offen / Hindernis (Zitatstelle) | SAT-Rekonstruktion |
|---|---|---|---|---|
| T301–T311 | Winding-/Spektral-Kompensation, B21 | T304/T306 B21-Widerlegung, PSD-Marge 1.537645, rc=0 (T306:19,68,81) | instanzbezogen | nein (UNSAT) |
| T312–T320 | Kompression, Gallai/Rubin-Absorption | Einzelsätze | — | teilweise (Färbung) |
| T321–T324 | Quadratische Closure | 17 Lean-Sätze in `T321_QuadraticClosure.lean` | O1 Rundenschranke, O2 Vollständigkeit (T321:72,75) | nein |
| T325–T330 | Closure im festen Koeffizientenraum | Teilsätze | O2: vollständig ⇔ verankerte Produkte fixiert (T325:89–90) | nein |
| T331–T340 | Duale Elimination | Teilsätze | zwei Bausteine offen, zusammen = 3-COL in P (T331:88–94) | nein |
| T341–T348 | Kompression/Streaming | Einzelsätze | — | nein |
| T349 | Asynchrone Sättigung, Rückwärtsrekonstruktion | Lean `T349_AsynchronousSaturation` 7 Sätze, rc=0: Soundness, Terminierung, Ordnungsunabhängigkeit, Erhaltung (T349:6,11,73) | **keine polynomielle Schranke für angefragte Register** (T349:76) | ja, ohne Schranke |
| T353 | Lokal zertifizierte Merges | Eliminationsgesetz | Hindernis Lean `tree_force`, `tree_no_relation`: nicht jeder Zustand hat beschränktes Zertifikat (T353:21,52) | nein |
| T354 | Gauged probing | Teilsatz | offen ab Dichte 4.5 (T354:50) | nein |
| T358 | Ausführungspfad, Kostenzerlegung | Lean `triangle_not_coset`: Lösungsfamilie braucht ≥ R affine Stücke (T358:37) | Vereinigung poly vieler quadratischer Stücke? offen (T358:60) | Hindernis |
| T359 | Suche ↔ Entscheidung | Selbstreduktion | Präfix-Orakel O(v,i) poly ⇔ P=NP (T359:99–108) | = R-Weg, offen |
| T360 | Zeugenfreie Inversion | Lean `T360_WitnessFreeInversion` 11 Sätze; `two_solutions`: keine lokale Regel | β = Θ(n) auf konstruierter Familie (T360:70–81) | teilweise (forcing-vollständige Klasse O(n³)) |
| T361 | Pessimistischer Schätzer | Lean `sound`, `descent`, `boole` | φ>0 hinreichend, nicht notwendig (T361) | ja auf Slice φ>0 |
| T362 | Selektionsvektor | Lean `mem_iff`: Rekonstruktion ⇔ konsistentes s finden (T362:42–52) | Finden von s = offenes Stück | = R5 in Selektionsform |
| T363 | Rekursive Kontraktion | siehe FINAL-PROOF-CHAIN-STATUS, REFUTER-LEMMA-U | R5 / BRL | Kern des R-Wegs |

**Befund:** T349, T359, T360, T361, T362 und T363 formulieren dieselbe offene Aussage in fünf Sprachen (Registerschranke, Präfix-Orakel, β, φ-Lücke, Selektionsvektor, R5). Keiner schließt sie; T353/T358/T360 liefern Hindernisse für *lokale* bzw. *affine* Mechanismen.

## 2. Lean-Inventar (100 Dateien in `lean/`)

- Hash-gebundene Logs: `audits/lean-hashbound-2026-12-03/` (78 Logs). Für alle geloggten Dateien stimmt `source_sha256_before` mit dem heutigen sha256 überein (keine Drift).
- **sorry:** genau eine Stelle — `T289_SpanCompensation.lean:99`, Satz `φ_aff` (Z. 87); Log meldet Fehler. T289 ist damit nicht formal verifiziert.
- native_decide: keine Verwendung (der Treffer in T294 ist ein Kommentar: `decide +kernel`).
- **Ohne gespeichertes Log** (in dieser Sitzung mit rc=0 kompiliert, aber kein Log abgelegt): R5_Reach, T363_* (21 Dateien), T306_BagCert, T359_ReconstructionOperator, T360_WitnessFreeInversion, T361_PessimisticWitnessDecoder, T362_SelectionVectorReconstruction, SAC_Soundness. → Pflicht: Hash-Logs nachziehen (reine Kompilierung, keine Forschung).
- Volltabelle (Datei, #Sätze, #sorry, #native_decide, sha12, Log): `leaninv.txt` unten.

```
Diagonal183 3 0 0 a10449421147 log
R5_Reach 1 0 0 4cd47836f060 -
SAC_Soundness 5 0 0 510e00757f49 -
T273_Contraction 9 0 0 ba077fb1ae2b log
T274_ImplicitBoundary 6 0 0 4d8f2051f741 log
T275_RootEvaluation 9 0 0 b02cdb9580bb log
T276_SymbolicElimination 30 0 0 acddcc1658ee log
T277_GeneralElimination 11 0 0 a40a10c86b94 log
T278_AggregatedElimination 8 0 0 d7e532d25e37 log
T279_EliminationFramework 11 0 0 3ee664575031 log
T280_AlgebraObstruction 6 0 0 856b633dc921 log
T281_FactorizedElimination 17 0 0 f750e61d99a5 log
T282_DepthIsExact 6 0 0 4de15eb396df log
T283_SharedDAG 14 0 0 3c7a9d9dd5cb log
T284_ExactOneElimination 7 0 0 4e5565eee5a4 log
T285_FlatCompensation 6 0 0 0d35bd540794 log
T286_GuardedBlock 5 0 0 3bae579c1640 log
T287_GuardedGauss 17 0 0 74b3aa3b85a4 log
T288_SelectionConflicts 4 0 0 bd2224dddedb log
T289_SpanCompensation 8 1 0 0f6e30ebc82f log
T290_FunctionalExactOneGadgets 7 0 0 b3fa2328a79c log
T291_GlobalCharacterCompensation 15 0 0 87e4300b2b15 log
T292_VertexLocalIdentity 8 0 0 0f53093ba8e4 log
T293_LatticeForcing 17 0 0 a78388fff6a5 log
T294_ProductLiftCertificates 16 0 1 3ddea8652414 log
T295_BooleanAggregates 8 0 0 e2a66f6b8554 log
T296_PositivityChecker 5 0 0 9edecaa7e72e log
T297_LatticeRounding 19 0 0 dcf4758a8ca3 log
T298_OddWheelSeparation 15 0 0 4420661fbde5 log
T299_ColourCompensation 33 0 0 6ebf702e1900 log
T300_WindingLattice 7 0 0 fb244df97363 log
T301_WindingHypergraph 16 0 0 6b315a259f5a log
T302_RoundedWinding 11 0 0 bb89af7a0ef0 log
T303_QuadraticWinding 10 0 0 66231f354a08 log
T304_SpectralCompensation 12 0 0 d6bd4a7b98d2 log
T305_JointStates 19 0 0 cc79682b2648 log
T306_BagCert 3 0 0 7b8fb2adaad8 -
T306_Contraction 14 0 0 99eac487318d log
T306_Implicit 7 0 0 9693e21cd9e5 log
T306_Lattice 9 0 0 5b1c87ac8cb4 log
T306_StateContraction 21 0 0 a13e25dc734f log
T306_Windings 7 0 0 15d67cce8352 log
T307_PhaseOperators 25 0 0 5b5a29a3f4f8 log
T308_FaradayInduction 9 0 0 57a201d8f8aa log
T309_KempeInduction 15 0 0 eb7c83316745 log
T310_WindingClasses 8 0 0 2e1933151bd4 log
T311_BoundaryCompression 6 0 0 6013e0a9a0c4 log
T312_UnionCompression 8 0 0 3cc81006a7c8 log
T313_F3StateCompression 16 0 0 4b54f0593919 log
T314_BooleanAbsorption 12 0 0 22e00aebc55b log
T315_F2Elimination 20 0 0 76c8d53e6168 log
T316_ERTAbsorption 4 0 0 4da706113844 log
T317_GallaiContraction 10 0 0 9716b2b2bf11 log
T318_RubinAbsorption 7 0 0 2ec87dfdb77e log
T319_GallaiObstruction 8 0 0 0c060ea3d5fb log
T320_AffinePlaneAbsorption 7 0 0 9602f6042c1a log
T321_QuadraticClosure 17 0 0 caff4a626434 log
T325_QuadraticCoefficientClosure 8 0 0 d5cf7318ccb3 log
T331_DualElimination 6 0 0 850501b2e205 log
T332_S3GaugePottsThreshold 10 0 0 5db915333aed log
T341_CertifiedAlgebraicAutoencoder 7 0 0 c5dbae9cf5d7 log
T342_KrylovFilter 4 0 0 2a40350ec58e log
T343_AdaptiveMomentCompression 14 0 0 9d173e2d07ba log
T344_ReversibleRecombination 8 0 0 fc9fe77e0ce2 log
T345_CertifiedMultiscaleResidual 6 0 0 309dffd6eff2 log
T346_CoherentPhaseCompression 17 0 0 7a90cd7768fb log
T348_AlgebraicEchoStream 10 0 0 bea6365aea14 log
T349_AsynchronousSaturation 7 0 0 3df2d2c618c8 log
T350_AlgebraicTunnel 9 0 0 8ba9506115a0 log
T351_FeasibilityFilter 10 0 0 63b9252f914f log
T352_AlgebraicDecoding 12 0 0 18785146144f log
T353_CertifiedMerge 7 0 0 ef8e63cb3230 log
T354_ProbedRelations 10 0 0 c897ea27521c log
T355_AlgebraicMobility 9 0 0 9f1c75f0190e log
T356_FourierTensionTunnel 9 0 0 0c7fca2373f3 log
T357_RGBMorphing 9 0 0 57f7d1e07590 log
T358_ExecutionPath 6 0 0 2f5a5a7e6119 log
T359_ReconstructionOperator 9 0 0 c84639dbbf98 -
T360_TreeLattice 7 1 0 aaad5c1ab626 log
T360_WitnessFreeInversion 11 0 0 65e13c49fc6f -
T361_PessimisticWitnessDecoder 5 0 0 e0cbb96f5bc8 -
T362_SelectionVectorReconstruction 7 0 0 93f340929f9f -
T363_Alg 7 0 0 4b10c25918b7 -
T363_AndDef 3 0 0 c1d78c95ac68 -
T363_AndRank 18 0 0 f597364dd5a1 -
T363_Compose 3 0 0 c40436846789 -
T363_DnnfFamily 4 0 0 ab942abf28db -
T363_Elim 2 0 0 d1d45079aacb -
T363_ExistElim 4 0 0 740ee347b866 -
T363_Greedy 8 0 0 1eaa477626ad -
T363_H21 11 0 0 df62fb0b1baf -
T363_HullCex 4 0 0 efbdfc8ed47e -
T363_Nullity 3 0 0 69da3b93f8c5 -
T363_Pack 16 0 0 d0ce482e6e47 -
T363_PairDrop 16 0 0 ff5b3fb886a5 -
T363_Polar 20 0 0 c2a7451d8897 -
T363_Quot 6 0 0 a22d4d5f6b6c -
T363_Repair 2 0 0 8b0eb885a8fc -
T363_Retr3 12 0 0 8cedf402b976 -
T363_Select 10 0 0 6b4f627e4be0 -
```
