# T249 — Universal simulator U for the T241 class; scaled easy-witness route; algebrization of T247 (2026-12-01)

**Source.** Owner request 2026-12-01: commission and implement the three KOMBINATIONEN of the previous answer (U simulator, IKW/T245, T247 + algebrization). Implemented directly by Claude (FruitStack supply still broken; repair awaits owner go).

**Worked by** Claude (Opus 5.5). Check: `checks/T249/universal.py` → `universal.out`. Parts B and C are analytic; literature FROM MEMORY, NOT REVIEWED.

## A. Universal simulator U (measured)

- U is a real one-tape TM (24 states, 18 symbols), generated as a transition table. Tape: `#`, four instruction symbols (program of the simulated q = 2 machine), 17 buffer cells, simulated region with a marked head cell. U carries only finite data in its state: (sim state, read bit) to the left end, skips 2s+a instruction cells, carries the instruction right to the marked cell, writes, moves, marks.
- All 1 522 accepting T241 programs are simulated; U accepts each, and the number of simulated steps equals the direct run length (asserted).

| t | runs | U steps | id (scan) | cond | const | other | cell-changing |
|---|---|---|---|---|---|---|---|
| 1 | 1000 | 45 000 | 41 000 | 3 000 | 1 000 | 0 | 0 |
| 2 | 400 | 36 400 | 32 800 | 2 400 | 800 | 400 | 800 |
| 3 | 80 | 10 960 | 9 840 | 720 | 240 | 160 | 320 |
| 4 | 28 | 5 124 | 4 592 | 336 | 112 | 84 | 168 |
| 5 | 4 | 916 | 820 | 60 | 20 | 16 | 32 |
| 6 | 10 | 2 750 | 2 460 | 180 | 60 | 50 | 100 |
| Σ | 1522 | 101 150 | 91 512 | 6 696 | 2 232 | 710 | 1 420 |

(id = partial map of the event is the identity on its domain; cond = domain of size 1; const = constant on ≥ 2 symbols; other = non-injective, non-constant, the MARK step.)

**Findings (measured, PROVED for this U):**
- 90.5 % of U's events are scan identities. They are U's entire simulation overhead.
- **β (T248) does not transfer.** β must carry the read symbol at every non-constant event with ≥ 2 domain symbols; on U these are the 91 512 identities + 710 others = 91.2 % of events (direct runs: 196/2 232 = 8.8 %).
- **G (T247) does transfer.** Identities are the monoid unit and vanish from every interval product. The non-identity events are 9 638 = 9.5 %; ≈ 4.3 per simulated step (2 232 simulated events). U's overhead is absorbed by the composition law, not by the selective bit.
- Consequence for D_U: the right witness for a universal machine is interval-algebraic (G), not selective-bit (β). The open quantity s_G remains; nothing asymptotic is measured (simulated runs ≤ 6 steps).

## B. Scaled easy-witness / BFL route (analytic, literature from memory)

- (B) concerns **history** circuits with O(n²)-bit inputs (t,p). Size 2^{o(n²)} is subtrivial for them; for the language D_U itself (n-bit inputs) circuits of size 2^n/n always exist. So (B) is not "D_U has small circuits".
- Babai–Fortnow–Lund / BFNW pattern: if every computation of DTIME(T) has history circuits of size s, a prover can send the circuit and the verifier checks it by arithmetization + sum-check ⇒ DTIME(T) ⊆ MATIME(poly(s, n)) (scaled form of "EXP ⊆ P/poly ⇒ EXP = MA"; NOT REVIEWED).
- Hence (B) ⇒ DTIME(n·2^{n²}) ⊆ MATIME(2^{o(n²)}). Under P=NP: MATIME ⊆ Σ₂TIME ⊆ DTIME at the same scale ⇒ contradiction, as before. Unconditionally, no time hierarchy for MA is known, so this gives no contradiction. IKW's easy-witness lemma concerns NEXP and nondeterministic witnesses; its scaled version would relate (B) to NTIME vs MATIME, again without a known contradiction.
- **Classification:** the literature route re-expresses (B) as an exponential speed-up of deterministic time by Merlin–Arthur time. Not refuted, not proved; OPEN. No new obligation.

## C. Algebrization of T247 (analytic, literature from memory)

- The 9-element monoid embeds as 4-bit codes; composition is a fixed polynomial map of constant degree over any F_q. The dyadic laws G(j+1,i,p) = G(j,2i+1,p) ∘ G(j,2i,p) become low-degree identities; their low-degree extension in (j,i,p) gives a sum-check / GKR-style verification.
- This is arithmetization in the sense of Aaronson–Wigderson. AW show that arithmetization-based arguments algebrize, and that P ≠ NP (indeed NP ⊄ P relative to some algebraic oracle) cannot be proved by algebrizing techniques. So an arithmetized T247 cannot prove (B) by itself; it can only give upper bounds/collapses of the kind in B.
- **Classification:** T247 + arithmetization passes relativization but hits algebrization. A proof of (B) needs a step that is neither relativizing nor algebrizing. No such step is known (from memory; not reviewed).

## Verdict

- A: U built and verified on all 1 522 programs. New measured fact: U's overhead consists of identity events; G absorbs it, β does not.
- B, C: literature routes re-express (B) (MA speed-up) and locate the barrier (algebrization). Nothing closes (B).
- P ≠ NP not claimed; (B) OPEN.
