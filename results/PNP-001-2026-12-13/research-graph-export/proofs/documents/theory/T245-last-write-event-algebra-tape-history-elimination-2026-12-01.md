# T245 — Last-write event algebra: elimination of the tape history (2026-12-01)

**Source.** Owner message 2026-12-01 (analytic, no owner script). Owner direction: no further cellular-automaton experiments and no block-matrix bases; work only on this event algebra for D_U.

**Worked by** Claude (Opus 5.5). Check: `checks/T245/lastwrite.py` → `lastwrite.out` (300 random 3-state TMs, 40 steps; 12 000 single-read corruptions).

## 1. Owner claims

| Claim | Status |
|---|---|
| Run as event sequence J(t) = (p_t, q_t, a_t, b_t, d_t); c(t,p) = b_{u(t,p)} with u = last visit before t, else c(0,p) | PROVED (a TM writes at every step, so visit = write) |
| Law A (no prior write ⇒ a_t = c(0,p_t)) + Law B (differing earlier write ⇒ later overwrite) are necessary and sufficient for read consistency | PROVED (owner's argument via the last write u*). Check: 300/300 true runs pass, 12 000/12 000 corrupted reads detected |
| Together with δ(q_t,a_t) = (q_{t+1},b_t,d_t), p_{t+1} = p_t + d_t, start and accept conditions the run is determined | PROVED (all ∀t, local) |
| Time addresses need O(n²) bits | PROVED (T = n·2^{n²}) |
| Consistency check of a size-s circuit J is ∀t,u ∃v, i.e. Π₂ in s + n² | PROVED; see precision below |
| Under P=NP: C_{D_U} = poly(s(n)+n²); s(n) = 2^{o(n²)} unconditionally ⇒ contradiction | PROVED (∃J ∀∃ is Σ₃; collapses under P=NP) |
| Under P=NP event representation ≡ compact tableau up to poly | PROVED: J → c(t,p) needs the max over visits (NP search); c → J needs the head search over p. Both poly under P=NP |

## 2. Precisions (PROVED)

- **Π₁ with a pointer circuit.** Add a circuit L(t) = last visit time. Then the check is ∀t,v: [p_{L(t)} = p_t, L(t) < t, b_{L(t)} = a_t, and L(t) < v < t ⇒ p_v ≠ p_t] (plus Law A for L(t) = ⊥). This is Π₁, and the search ∃J,L ∀t,v is Σ₂ — exactly the (B) form with k = 2, as in T238's ∃R ∀(t,p,window). Check `pointer()`: same 300/300 and 12 000/12 000.
- **Event count is not compressed.** There are exactly T events. Only the generating rule must be small, as the owner says. That is the T241/T238 quantity s(n), now one-dimensional (time only).
- **Unconditionally the two representations need not be equivalent.** Without P=NP, J → tableau costs an NP search per cell; an event circuit can in principle be much smaller than any tableau circuit. This is the only place where the event algebra could gain over T238 — but the gain is only usable with a search oracle, i.e. under P=NP, where both coincide.
- **Prior art (from memory, NOT REVIEWED).** Last-write / memory-consistency checking is standard: offline memory checking (Blum–Evans–Gemmell–Kannan–Naor 1991), Gurevich–Shelah 1989 and Robson 1991 (nearly-linear NTIME reductions via sorted (address, time) lists), Ben-Sasson–Chiesa–Genkin–Tromer 2013 (RAM → succinct CSP). Not claimed as new; new is only its use as the D_U representation in this programme.

## 3. Classification (PROVED)

- s(n) = 2^{o(n²)} for all accepting D_U runs is again (B): unconditionally it gives D_U's accepting side in Σ₂TIME(2^{o(n²)}) (via the pointer form), i.e. DTIME ⊆ Σ_k-time (T171). Under P=NP it is false infinitely often (T183.65). Unconditionally OPEN.
- The elimination of the tape removes the spatial dimension of the witness (T × T tableau → T events). It does not change the open quantity: the circuit size of t ↦ J(t) for a universal exponential-time computation. That is the scaled analogue of "EXP has small history circuits" (cf. EXP ⊆ P/poly ⇒ EXP = MA, Babai–Fortnow–Nisan–Wigderson / IKW, from memory).
- The method relativizes (simulation + oracle search), so alone it cannot give the unconditional bound (Cor 190.3).

## 4. Verdict

- Laws A/B CONFIRMED (proof + 12 000 corruption checks). Precision: with a pointer circuit the check is Π₁ and the search Σ₂.
- Known technique (memory checking); new only as the D_U representation.
- s(n) = 2^{o(n²)} is (B). P ≠ NP not claimed.
