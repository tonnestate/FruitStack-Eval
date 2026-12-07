# Constructive reconstruction supersedes forced-extraction (2026-12-05, owner correction)

CONCEPTUAL FIX (owner): distinguish NEIGHBOURHOOD EQUIVALENCE from FORCED COLOUR EQUALITY. False twins
do NOT necessarily have identical colours in every valid certificate — the diamond's all-18-certs-agree
was special, not a general law. The twins.rs "forced_equal" framing is retracted as a general operator.
The correct object is a CONSTRUCTIVE lifting operator, not forced-information extraction.

Two reversible reduction operators, each with an explicit backward lift (reduce.rs, verified vs Cook's R):
- (DOM) domination fold: nonadjacent u,v with N(u) ⊆ N(v) ⇒ remove u; lift c(u):=c(v). Valid because
  c(v) already avoids N(v) ⊇ N(u) and u≁v. Covers diamond, book. (NOT "u,v forced equal" — we CHOOSE
  c(u)=c(v); it is always a valid completion.)
- (LOW) degree-≤(k−1)=2 elimination + backward list-colouring lift: remove a degree-≤2 vertex, colour the
  rest, assign it a colour free among its ≤2 neighbours (≥1 of 3 always free). Covers C5, C7, C9 — the
  exact instances the forced-extraction closure STALLED on. This is the existing degree-two elimination +
  backward reconstruction, as directed.

RESULT (reduce.rs): diamond, book, C5, C7, C9 all → VALID_CERT=true: proper colouring AND A_E z = 1 mod 3
AND ≤2-value, i.e. satisfying COOK'S ORIGINAL relation (not merely the modular image), with no enumeration,
no prior certificate, no extendability oracle. D(w) is an explicit poly decoder on the reducible class.

BOUNDARY (honest, sound — no false claim): Petersen (3-regular, min-deg 3, no DOM pair) and K4 STALL. The
reducible class = graphs reducing to empty under {DOM fold, degree-≤2 removal} ⊇ 2-degenerate graphs. Since
3-colouring is NP-complete, no FIXED finite reduction set reduces every graph unless P=NP — so the open
question (per Cook) is which recursive contractions / algebraic operators on the Positive 1-in-3 HYPERGRAPH
extend the reducible class, and whether the universal 1-in-3 architecture yields a complete operator. That
is the generalization delegated to Luna/PhysalisMe. Extendability stays a lab reference, never a decoder oracle.

## Delegation + model integrity (2026-12-05)

Delegated a FALSIFY task (break the DOM/LOW decoder soundness claim) via PlumMe plum_execute.
MODEL-INTEGRITY FINDING: PlumMe routed it to `groq:allam-2-7b` (a 7B free model) — NOT Luna
(`codex-headless:...:gpt-6-luna`, authorized) nor the demonstrated-capable `groq:openai/gpt-oss-120b`
(both have 27 recent successes). The 7B model returned a FABRICATED counterexample (ill-formed graph,
incoherent "DOM step violated" reasoning) with a false VERDICT: COUNTEREXAMPLE.

Director verification (independent, by hand): the claim is SOUND.
- DOM lift c(u):=c(v): any original edge (u,w) has w∈N(u)⊆N(v) ⇒ c(w)≠c(v)=c(u); and u≁v. Proper.
- LOW lift: u's removal-time neighbours are coloured before u is lifted (they are removed later, so
  earlier in the reverse order); c(u) is chosen to avoid them. Proper.
So the decoder soundness stands; the delegated worker's output is rejected.

OPERATIONAL ROOT CAUSE (to fix, isolated-copy first): PlumMe worker-selection assigns rigorous
math/FALSIFY tasks to a 7B free model instead of a capability-ranked route (Luna / gpt-oss-120b). This
is the same class as the WP1 null result. Fix = capability-gated selection for REASONING/FALSIFY/SCIENCE
roles on math task-class; pin or rank by demonstrated competence, not free-capacity availability.
plum_run_neuron pin attempt errored (schema unknown) — do not hand-pin per call; fix the policy.

## Synthesis: constructive decoder ∩ Quantum Morphing (T357) ∩ self-reducibility (T359), 2026-12-05

Reuse, not restart. Placing reduce.rs against the existing Lean-proved results:

T359 (proved): reconstruction ≡ decision (self-reducible); T_R(n)=n·T_oracle(n)+n·T_verify(n); all
hardness is in the prefix-feasibility oracle O(v,i)="∃ valid cert agreeing with the first i committed
coords". Open obligation: a representation class that is (a) solution-family-complete, (b) poly-checkable,
(c) supports poly O(v,i). Affine cosets fail (c) (T358). Only unrefuted candidate: quadratic 𝔽₃ varieties.

CLAIM (new, precise): reduce.rs IS a poly prefix-feasibility oracle O(v,i) on the REDUCIBLE CLASS
(graphs emptied by {DOM fold, degree-≤2 elimination} = 2-degenerate + domination closure). It satisfies
(a) the reduction sequence constructively certifies 3-colourability; (b) proper-colouring check is poly;
(c) each DOM/LOW lift is a poly LOCAL decision (a free colour provably exists), so O(v,i) is poly there.
This is the FIRST concrete poly O(v,i) in the programme — T359's (a,b,c) instantiated for a strict subclass,
NOT a view-change: it genuinely avoids the enumerating oracle ON that class. Consistent with T359 (no
asymptotic miracle) because the class is a strict subset; T359's wall is untouched for general instances.

Quantum Morphing composition (T357): the morphing q:=0 is a reversible exact operator that removes the
defect half of the RGB blow-up; it is COMPATIBLE with DOM/LOW (both are reversible reductions with explicit
lifts) but, per T357 §2, removes only redundancy and leaves the |V| colour registers. So {morphing, DOM,
LOW} still STALLS on min-degree-3 cores (Petersen) — morphing does not extend the reducible class. DQI
(T356) is girth-capped and diagonal (classical), so it does not extend it either. Quantum Morphing is thus
confirmed as the owner frames it (§7): a prioritized HYPOTHESIS, and the existing evidence says it removes
redundancy, not global colour dependency.

### Mandatory complexity register — constructive decoder D(w) (reduce.rs), directive §4
- Input size / information: graph G (n=|V|, m=|E|); 𝔽₃ encoding n'=3n+3m variables. No certificate, no oracle, no secret.
- Transformation: recursive {DOM: N(u)⊆N(v)→remove u; LOW: deg≤2→remove u} to empty, then reverse-order lift.
- Reconstruction requirement: G alone (deterministic). Quantum-inspired operators (morphing/DQI) are optional, classical, add nothing here.
- Correctness: SOUND — lift never creates a monochromatic edge (DOM: w∈N(u)⊆N(v)⇒c(w)≠c(v)=c(u); LOW: ≤2 removal-time nbrs coloured first, free colour chosen). Verified vs Cook's R (A_E z=1 mod 3, ≤2-value) on 5 instances.
- Completeness: INCOMPLETE — decides exactly the reducible class; STALLS on min-degree-3 cores (honest, no false claim).
- Approximation error: none (exact when it succeeds).
- Compression/memory: reduction stack O(n) records; no blow-up. (Morphing would remove 3n→... defect half, redundancy only.)
- Actual operations: ≤ n reductions; each scan O(n²) DOM-containment + O(n) LOW; lift O(n+m).
- Proven asymptotics: O(n³) decode + O(n·m) verify; POLY. Measured vs proven: measured runs trivial on n≤10; asymptotic is the bound above, not an extrapolation from runs.

Open (unchanged, T359 §6 in this frame): extend the reducible class to min-degree-3 cores ⇔ a poly O(v,i)
via quadratic 𝔽₃ varieties (T355 §7). That — not morphing/DQI — is where P=NP would be decided. No P=NP claim.

## O1 verified: cell-level hypergraph decoder (hyper.rs, Codex, director-verified 2026-12-05)

CONSTRUCT-GEN-001 O1 done and INDEPENDENTLY VERIFIED (director re-ran; integrity grep clean — no enumeration,
oracle, extendability, or reduce.rs call). The DOM/LOW operators are lifted from graph vertices to the
EXACTLY-ONE CELLS of a positive-1-in-3 instance (incidence-only):
- Cell DOM: nonadjacent cells u,v with linkNeighbourhood(u) ⊆ linkNeighbourhood(v) → fold u; lift value(u):=value(v).
- Cell LOW: cell of link-degree ≤2 → remove; lift to a one-hot member unused by its ≤2 removal-time neighbours;
  slack variables solved from their original link clauses.
Result (hyper-2026-12-05.out): diamond/book/C5/C7/C9 PASS (one-hot cert, every clause sum ≡1 mod 3, ≤2-value,
colourings identical to reduce.rs); K4, Petersen → sound STALL. Lesson from the rejected first attempt (per-
variable reduction): the reduction unit must be the one-hot CELL; reducing raw F3 variables destroys the ≤2-value
property. So the "1-in-3 hypergraph generalization" is a CATEGORICAL (one-hot cell) reduction, not a linear-variable one.

Complexity register — hyper.rs cell decoder (cells=|V|, links≈|E| for the colouring encoding):
- Input: clause list of a positive-1-in-3 instance partitioned into one-hot cells + link clauses. No oracle/cert.
- Transformation: ≤ |cells| recursive {cell-DOM O(cells²·deg), cell-LOW O(cells)} steps; backward lift O(cells + |slack|).
- Correctness: SOUND (one-hot lift preserves ≤2-value and A z=1 mod 3; verified). Completeness: exactly the cell-reducible class; sound STALL otherwise.
- Asymptotics: O(|V|²·|E|) decode + O(|V|+|E|) lift; POLY. Same class as reduce.rs; measured identical certs on 5 instances.
Scope caveat (Codex, honest): cell/link detection assumes the one-hot/link structure of the §3 encoding; not tested on arbitrary incidence patterns.

Next math (both directions, serving Cook): O2 — characterise the cell-reducible class + reducible-fraction per
certificate family (2-degenerate → expect 100%; random 3-regular → low); O3 — the next reversible operator for
min-degree-3 cores (Petersen), the T359/T362 open crux (poly O(v,i) / consistent selection vector s). Quantum
Morphing (T357) composes as a reversible pre-step but removes only defect redundancy, not the core. No P=NP claim.

## O3: Brooks/Lovász operator completes the decoder on max-degree ≤3 (owner input 2026-12-05)

Owner correction: Petersen is NOT a reconstruction barrier. Brooks' theorem + Lovász's constructive proof
(arXiv:1401.8023) give LINEAR-TIME 3-colouring for every connected graph of max-degree ≤3 except K4. Integrate
the established mechanism; do not rediscover.

NEW OPERATOR — BROOKS (categorical/cell form), applied when DOM/LOW closure leaves a connected residual H:
- Applicability: H connected, Δ(H) ≤ 3, H ≠ K4. (After DOM/LOW, every live cell has link-degree ≥3, so H is
  3-regular; 3-regular connected ≠ K4 is exactly Brooks' non-exceptional case.) If H = K4 → sound STALL (K4 is
  genuinely not 3-colourable, so this is correct refusal, not weakness). If Δ(H) ≥ 4 → operator does NOT apply.
- Construction (Lovász): choose a cell v and two NON-ADJACENT neighbours a,b of v with H−{a,b} connected (exists
  for connected non-complete Δ-regular H, Δ≥3). Lift value(a)=value(b)=colour 1 (valid: a≁b). Order V(H)∖{a,b}
  by BFS from v with v LAST; greedily lift each cell to a one-hot member free among its already-coloured
  neighbours. Every cell except v has ≤Δ−1=2 earlier-coloured neighbours (its BFS successor toward v is later) ⇒
  ≥1 free colour; v sees a,b both colour 1 ⇒ ≤2 distinct ⇒ ≥1 free. This is one reversible BLOCK appended to the
  DOM/LOW backward-lift stack.
- Correctness: produces a proper 3-colouring of H ⇒ one-hot cert with A_E z=1 mod 3, ≤2-value (Cook's R). Sound.
- Limitations: ONLY Δ≤3 connected ≠K4. Does NOT touch Δ≥4 cores (there Brooks yields Δ-colouring, not 3).
- Landau: find anchor pair + connectivity check O(V+E); BFS order O(V+E); greedy O(V+E). TOTAL LINEAR O(V+E).

Consequence: the decoder {DOM, LOW, BROOKS} is COMPLETE and poly (linear on the Brooks block) on EVERY instance
whose DOM/LOW residual has max-degree ≤3 — Petersen now decodes. The reducible class jumps from "2-degenerate +
domination" to "reduces to a max-degree-≤3 core".

BEYOND BROOKS (the owner's generalization target; the honest wall, now correctly located): the open class is
instances with a max-degree ≥4 core after categorical reductions. 3-COL is NP-complete even for max-degree-4
(planar) graphs, so {DOM,LOW,BROOKS} cannot extend to all graphs unless P=NP. The O3+ research question: which
categorical reductions / recursive contractions lower a Δ≥4 core into the Brooks-tractable Δ≤3 regime, and where
that provably fails — this is T359's poly O(v,i) / T362's consistent selection vector s, now sharply at Δ≥4 cores
(NOT Petersen). Quantum Morphing (T357) still composes only as a defect-removing reversible pre-step. No P=NP claim.

Next delegation (queued after the GF(p) RustedDuck task, to serialize the Codex runtime): Codex implements the
BROOKS cell operator in hyper.rs, verifies Petersen/other 3-regular instances now PASS Cook's R and K4 still STALLs,
confirms linear time. Then O-beyond: build Δ≥4 synthetic cores and measure which reductions lower them to Δ≤3.

## O3 VERIFIED (2026-12-05, director-reproduced + independent cert check)

BROOKS/Lovász block implemented in `checks/t316/src/bin/hyper.rs` as `brooks_block()` (Step::Brooks),
on top of DOM+LOW. Director re-ran (deterministic) and re-checked Petersen's certificate with an
INDEPENDENT python checker (not hyper.rs's verify): proper 3-col, A_E z ≡ 1 (mod 3), z∈{0,1} (≤2-value) — PASS.
reduce.rs UNMODIFIED; integrity grep clean (no enumeration/oracle/extendability).

Per-instance: diamond/book/C5/C7/C9 PASS (DOM/LOW), Petersen PASS, cube Q3 PASS (both via Brooks), K4 STALL (correct — not 3-colourable).

Complexity register (operator BROOKS, as actually coded):
- Applicability: a 3-regular residual (after DOM/LOW empty the ≤2-degenerate part), connected, Δ≤3, ≠K4.
- Correctness: Lovász witness — anchor two NON-adjacent neighbours a,b of some v with H−{a,b} connected, set
  c(a)=c(b)=1, colour the rest then v last; greedy never forced (3rd colour always free at v since its two
  anchors share colour 1). SOUND regardless: output gated against Cook's original relation by verify, never 𝒜_E.
- Limitation (honest): the greedy walks FORWARD BFS order from v, not the textbook reverse (furthest-first)
  order, so per-anchor completeness is not guaranteed by the ordering; the code RETRIES over all (v,a,b) anchor
  pairs and returns the first that fully colours. Empirically completes Petersen+cube; a universal Δ≤3≠K4
  completeness claim needs the reverse-BFS order (or the exhaustive anchor retry as implemented).
- Landau (as coded): per Brooks block O(V·(V+E)) — outer v (×V) × anchor pairs (≤3) × [connectivity BFS + greedy
  O(V+E)]. NOT the textbook O(V+E) linear bound, because of the anchor search. Reverse-BFS order would drop the
  retry and reach linear. Decoder total = (#DOM+#LOW steps, each poly) + one Brooks block → polynomial in |w|.

Wall relocation stands: DOM+LOW+BROOKS ⇒ complete on connected Δ≤3 (≠K4). Open P-vs-NP thread = max-degree ≥4
cores (3-COL NP-complete), i.e. T359 poly O(v,i) / T362 consistent-s crux. Next: which recursive contractions
lower a Δ≥4 core into the Δ≤3 Brooks-tractable regime, and where that provably fails.

## O2 VERIFIED (2026-12-05, director-reproduced, exit 0 = all verify_cook gates passed)

`checks/t316/src/bin/o2_sweep.rs` — REDUCIBLE(H) = {DOM,LOW,BROOKS} closure empties the A_E z=1 constraint
hypergraph; every REDUCIBLE case asserted through verify_cook (A_E z≡1 mod3 ∧ ≤2-value ∧ proper) at line 272,
so the whole table printing without panic IS the acceptance proof. reduce.rs/hyper.rs unmodified, local only.

Reducible-fraction (N=200/family, fixed |V|=48, seeded):
  2-degenerate ............ 1.000 (mean 48 steps)
  random 3-regular ........ 1.000 (mean 2.65 — DOM/LOW then ONE Brooks block clears the residual)
  random 4-regular ........ 0.000 (mean 0 — stalls immediately: no DOM pair, no deg≤2, Δ>3 blocks Brooks)
  planar triangulations ... 1.000 (48)
  series-parallel ......... 1.000 (48)
  treewidth ≤3 ............ 1.000 (43)

READING: the operator set's reach is EXACTLY the connected-Δ≤3 (≠K4) + 2-degenerate boundary. The Δ≥4 wall is
empirically sharp here: 0/200 random 4-regular reduce. This is NOT "4-regular is unreducible in principle"
(some are 3-colourable) — it is "THIS {DOM,LOW,BROOKS} set reduces none", i.e. the frontier where new operators
(or the T359 prefix-feasibility oracle O(v,i)) must act.
Landau REDUCIBLE(H): ≤|V| decode iterations × [DOM scan O(V²·deg) + LOW O(V) + ≤one Brooks block O(V·(V+E))] →
polynomial in |w|. LIMITATION: single fixed |V|=48, no size-scaling sweep — fractions are per-family at one size.

NEXT (beyond Brooks, the open P-vs-NP thread): which recursive/reversible contractions map a Δ≥4 core into the
Δ≤3 Brooks-tractable regime with an explicit 𝔽₃ un-contraction lift — and the precise structural point where no
poly reversible contraction can (that point = T359 poly O(v,i) / T362 consistent-s, and may NOT be assumed either way).

## CORRECTION + GENERAL LAW (2026-12-05, owner correction — degree is NOT the invariant)

REFUTED my own "Δ≥4 wall". Verified with the EXISTING DOM/LOW decoder:
  K2,2,2 (octahedron, 4-REGULAR, 3-chromatic): reduces via 3×DOM + 3×LOW.  [N(u)=N(v) within each part ⇒ DOM]
  K4,4 (bipartite, 4-REGULAR): reduces via DOM+LOW.
So O2's "random 4-regular = 0.000" measured WITNESS DENSITY in RANDOM graphs, not a degree barrier. Structured
4-regular graphs carrying a dependency witness (twins/domination/bipartiteness) DO reduce. Degree alone is the
wrong classifier; this was exactly the "restricted graph-family classification" to avoid.

GENERAL CONSTRUCTIVE RECONSTRUCTION LAW (the unifying frame to pursue, per Cook; not a graph classification):
Certificate z∈𝔽₃^n, one-hot per cell, A_E z ≡ 1 (mod 3). A cell-set S is CONSTRUCTIVELY ELIMINABLE iff there is
a poly backward map g_S : value(support T ⊆ residual cells) → value(S) such that setting value(S)=g_S(value(T))
preserves A_E z=1 on every constraint incident to S, for ANY valid residual assignment. The eliminability witness
is an ALGEBRAIC/STRUCTURAL DEPENDENCY (value(S) is a function of value(T) on the solution variety) — NOT a degree.
Known operators are all instances of this ONE law:
  DOM     S={u}, T={v}, g=copy        ; witness N(u)⊆N(v)                 ; O(V²·deg)
  LOW     S={u}, T=live nbrs (≤2)     ; witness deg≤2 ⇒ a free one-hot    ; O(V)
  BROOKS  S=connected Δ≤3 block, T=anchor pair, g=anchor-greedy; witness Lovász connectivity; poly (see O3)
  BIP*    S=bipartite residual, T=1 seed/component, g=BFS 2-colour; witness no odd cycle; O(V+E), ARBITRARY degree  [TO BUILD]
  MODULE* S=a module (identical external nbhd), g=internal reconstruct; witness modular decomposition            [TO BUILD]
QUANTUM-MORPHING LINK (T357): g_S is exactly an explicit 𝔽₃ BIJECTION quotienting out an ALGEBRAICALLY DEPENDENT
coordinate (removing redundancy, not information — T357 removes the "defect half" of the RGB blow-up). So the law =
recursively morph away dependent coordinates to a FREE core, then lift back. Reducible ⟺ the dependency structure
(the matroid of A_E, the operators detect fragments of it) quotients to a free core.
HONEST BOUNDARY (neither P=NP nor P≠NP assumed): the open obligation is to characterise which A_E-dependency
structures admit a poly chain of backward maps to a free core. This IS T359's prefix-feasibility oracle O(v,i)
(= g_S) and T362's consistent-s. The research target is this GENERAL law + its representation class, not more graph families.

## OPERATOR INVENTORY for the general law (2026-12-05, from Haiku reuse map + C5 variety calc)

Reuse map: `theory/REUSE-MAP-operators-2026-12-05.md`. The general law's backward map g_S is assembled from
EXISTING verified operators, in three branches, applied recursively to a free core:

(a) QUOTIENT (remove algebraically-dependent coordinates) — T357 morphEquiv: explicit invertible 𝔽₃² bijection
    (inverse b=q+c(c−1)/2, a=c−2b). Confirmed role: eliminates DEFECT/redundant registers (set q:=0), NOT a
    colour-cell reconstructor. This IS the "Quantum Morphing removes redundancy not information" step.
(b) ALGEBRAIC backward maps (when value(S) is 𝔽₃-affine in value(T)) — REUSABLE: T344 (recompute β from α by
    Gaussian elimination, reversible), T350 (stored inverse rows, back-substitution), T306 (explicit Lean
    bijection colouring_of_data / data_of_colouring). These are the linear/affine g_S.
(c) COMBINATORIAL choice operators on the ONE-HOT VARIETY — DOM, LOW, BROOKS, +BIP/MODULE (building). These are
    NOT 𝔽₃-linear: they exploit the one-hot variety {e0,e1,e2}^cells ∩ {A_E z=1}.

WHY THREE BRANCHES (grounded on C5, 30 proper 3-colourings): on the one-hot VARIETY, each vertex's colour as a
function of its two neighbours is FORCED on 6/9 support-patterns (neighbours differ) and a free CHOICE on 3/9
(neighbours agree). So g_S is a PARTIAL CHOICE function on the variety, not a forced function — which is PRECISELY
why the 𝔽₃-linear branch (b) alone stalls on odd cycles (linear algebra derives only FORCED equalities), and why
the combinatorial branch (c) is needed (it CHOOSES a valid free value). This is the owner's forced≠constructive
distinction made quantitative. (Script: C5 variety functional-dependency enumeration, 2026-12-05.)

CONDITIONAL maps (fire only under a side condition) — T360 (exact preimage iff β=0), T361 (descent iff
φ_root>0 ⇔ Σ2^{-c_j}<1), T362 (D(w,s) given selection vector s). The OPEN CRUX = determining that side
condition poly-time (T362's consistent s / T360's β=0) = T359's prefix-feasibility oracle O(v,i). NOT reusable:
T352 (Lean only; needs N≥k+2e consistent observations = the search itself), T359 (no-speedup wrapper), T151
(coupling, not a value map). GAP: no Rust for T352; Landau unstated for T151/T352/T357/T362.

DIRECTION A hook (reconstruction across algorithm FAMILIES, not graphs): branches (a)+(b) are family-agnostic
(pure 𝔽₃ linear algebra + bijection), so the next off-graph test is a linear-code / syndrome instance where g_S
= T344/T350 back-substitution — testing whether the law transfers off colouring. Mine to carry next.

## WHERE THE CRUX SITS (2026-12-05, director synthesis — organizing map, NOT a bound)

The general law's tractable reach via branches (a)+(b) (morph-quotient + 𝔽₃-affine back-substitution T344/T350/T306)
is exactly the AFFINE constraint class. Positive 1-in-3-SAT is NOT affine — it is the combinatorial one-hot
variety, and 1-in-3-SAT is NP-complete (Schaefer). So:
- Branch (a)+(b) reconstructs every AFFINE/linear certificate family in poly time (off-graph too: syndrome
  decoding, XOR systems) — this is the "easy end", and it is the clean DIRECTION-A transfer test (expected poly).
- Branch (c) (DOM/LOW/BROOKS/BIP/MODULE) is the ONLY branch that touches the non-affine one-hot structure. It
  reconstructs exactly those 1-in-3 instances whose dependency structure quotients (via a+c) to affine-or-free.
HONEST CRUX (no P=NP/P≠NP assumed): the reducible class = instances reaching an affine-or-free core under a poly
chain of {T357 quotient, affine back-sub, one-hot choice operators}. A UNIVERSAL poly chain for all 1-in-3 would
decide an NP-complete problem — so it cannot exist unless P=NP, and we assume nothing. The research question is
therefore sharp and admissible: characterise the STRUCTURAL/ALGEBRAIC dependency invariant that governs which
1-in-3 instances admit the chain (degree is NOT it — K2,2,2 witnesses that). That invariant, if poly-decidable,
is T359's O(v,i); the open obligation is its representation class (per Cook, unrefuted candidate = quadratic 𝔽₃
varieties). This is the generalization target — one law + its dependency invariant, not a family catalogue.

## BIP + MODULE operators VERIFIED (2026-12-05, director independently re-ran, debug gate active)

Codex built bip.rs, module.rs, dep_sweep.rs (checks/t316). Director verification: integrity clean, verify_cook
faithful (A_E z≡1 mod3 ∧ ≤2-value ∧ proper on original relation), reduce.rs/hyper.rs unmodified, re-run
DETERMINISTIC in debug after a director fix (u64 mixer multiply → wrapping_mul at 4 RNG sites; results were
already sound in release, bipartite/twin construction is RNG-value-independent).

BIP (dependency witness = bipartite residual, no odd cycle): g_S = BFS 2-colouring, one seed/component, explicit
𝔽₃ one-hot lift using only colours {0,1}. ARBITRARY DEGREE. Landau O(V+E). Verified: K4,4, K5,5, seeded random
bipartite V=8..48 (max-degree up to 24) → ALL valid Cook certs (32/32 per size).
MODULE (witness = independent false-twin class, identical external nbhd, no internal edge): g_S copies the
representative's colour to the folded twins; LOW finishes. Landau O(V^4 + V+E). Verified: K2,2,2 DECODED (3 folds).
K2,2,2,2 correctly STALLS (contains K4 ⇒ χ≥4, no 3-colouring exists — soundness, not a reduction gap).

DEPENDENCY-WITNESS SWEEP (replaces the degree framing; N=200 random families):
  complete tripartite K2,2,2 .... 1.000 (MODULE=3, LOW=3)        [4-regular, REDUCES]
  complete tripartite K3,3,3 .... 1.000 (MODULE=6, LOW=3)
  random bipartite hi-deg V=48 .. 1.000 (DOM=324, BIP=200, MODULE=1)  [max-deg up to 24, REDUCES]
  random 4-regular .............. 0.000 (no witness fired)       [witness DENSITY, NOT a wall/uncolourability]
  random 3-regular .............. 1.000 (BROOKS=196, DOM=95, LOW=91, MODULE=6)
CONFIRMED (verified): degree is NOT the reducibility invariant — the dependency WITNESS is. Operator set is now
{DOM, LOW, BROOKS, BIP, MODULE}, all instances of the single law g_S. The 0.000 on random 4-regular is this
witness set's density on that family, not a barrier; structured 4-regular (K2,2,2) reduces.

## DIRECTION-A PREDICTION (pre-registered 2026-12-05, BEFORE Codex result — for honest verification)
Analytic prediction for recon_offgraph.rs, so the returning table is checked against a prior, not rationalised:
- A1 (pure 𝔽₃ linear code, g_S = Gaussian back-substitution): solve fraction ≈ 1.000 at every n. A full-rank H
  with a planted y always admits a solution; RREF reconstructs it, O(n^3). (Confirms branches a+b handle the
  affine family off-graph.)
- A2 (add one-hot-per-triple overlay): pure-affine g_S success fraction should FALL SHARPLY with n — a Gaussian
  solution to Hy=s generically violates exactly-one; the chance a free-variable choice lands one-hot shrinks as
  the solution space grows. Predict: high at tiny n, → near 0 by n=32/48. THIS DROP is the signal that the
  combinatorial branch (choice operators) is necessary — the Schaefer affine↔1-in-3 boundary, off-graph.
- A3 (T357 morph quotient pre-step): should NOT raise the affine-solvable fraction — T357 only removes defect
  registers, it does not resolve the one-hot combinatorial obligation. Predict ≈ unchanged vs A2.
If the returned table contradicts these, investigate the implementation before accepting the science.

## DIRECTION-A VERIFIED (2026-12-05, director re-ran; matches pre-registered prediction)
recon_offgraph.rs (𝔽₃ linear code, R((H,s),y)=1 iff Hy=s; planted y; N=200/size). Director verification:
integrity clean (no enumeration/oracle/nullspace), solver (rref/solve) vs independent check (mat_vec) are
DISTINCT paths, protected bins (reduce/hyper/bip/module) unmodified, deterministic re-run, planted y is one-hot
(so A2 instances ARE satisfiable — failures are sampler misses, not unsat).
RESULT (= prediction):
  A1 pure-affine g_S (Gaussian back-sub, T344/T350): 1.000 at n=8,16,32,48. O(n^3). Branches (a+b) reconstruct
     the AFFINE certificate family off-graph, 100%.
  A2 + one-hot overlay (positive-1-in-3): particular affine solution one-hot only 30/200 (n=8) → 0/200 (n≥16);
     best-of-32 free-var sampling 199→82→2→0/200. Affine reconstruction COLLAPSES as n grows.
  A3 (T357 morph quotient): not run (optional); prediction was "no change", untested.
READING: the general law transfers off graph-colouring. Branches (a+b) = the affine tractable reach (Schaefer
affine class), problem-family-independent; the one-hot/1-in-3 combinatorial overlay defeats affine-alone, so
branch (c) (choice operators) is NECESSARY regardless of presentation. NOT a P=NP claim.
HONEST CAVEAT: A2's combinatorial attempt was only random free-variable sampling, NOT the witness operators
{DOM,LOW,BROOKS,BIP,MODULE} applied to the code's one-hot constraint structure. So A2 proves "affine + naive
sampling insufficient"; it does NOT test whether the witness operators reduce these 𝔽₃-code instances. Next
step if pursued: map the code's one-hot constraint hypergraph and run the witness operators on it.

## WITNESS-ON-CODE PREDICTION (pre-registered 2026-12-05, before Codex result)
witness_on_code.rs tests {DOM,LOW,BROOKS,BIP,MODULE} on CODE-derived (not graph) 1-in-3 instances.
Predict FAMILY-INDEPENDENCE: reducible-fraction tracks the constraint-hypergraph's WITNESS DENSITY, not its
origin. So low constraint-density (sparse → low link-degree, twin/module structure) → high reducible fraction;
high density (dense random → witness-sparse, like random 4-regular graphs at 0/200) → low fraction. If instead
code-derived instances behave categorically differently from graph-derived at matched hypergraph structure, the
law is graph-specific — investigate the implementation before accepting that.

## Correction: binary Exact-One elimination and A2 verifier (Codex, 2026-12-05)

Earlier LOW/cell and completeness claims above apply only where a genuine three-colour cell and its graph constraints have been established. They do not establish completeness for arbitrary binary Exact-One instances. The code-derived sweep requires reassessment: deleting incident clauses without retaining the constraints below can cause backward lifting to stall on an extendable instance. A stall is not a rejection proof.

Let u be Boolean and its incident clauses be u + a_i + b_i = 1, i=1,...,d, with all other clauses collected in F. Eliminate u by retaining F and the relation C: s_i = a_i+b_i is in {0,1} for every i and s_i=s_1 for every i>1 (integer sums). For d=0 omit C and lift u=0. For d>0 lift uniquely by u=1-s_1. This also handles overlaps between residual variables, provided each original clause contains u once and the other positions refer to Boolean variables. Forward direction: each original clause gives s_i=1-u. Backward direction: C makes u Boolean and every removed equation true. Thus projection and lifting are inverse on satisfying assignments, including in the presence of all untouched constraints. Building C and lifting take O(d) time and space, assuming constant-size variable references. The residual is a general Boolean constraint system; preserving its relations does not prove a polynomial-time solver, nor closure under repeated elimination without representation growth.

For actual categorical variables c_u in {0,1,2}, eliminating u from any finite relation means preserving its exact existential projection onto its boundary; lifting chooses a value satisfying all removed constraints. In the special case of a 3-colouring vertex with at most two distinct already-coloured neighbours, projection is tautological and a missing colour is found by scanning three values. This special graph property is not the binary clause rule above.

A2 evidence correction: recon_offgraph.rs one_hot counts coordinates equal to 1 but does not require the other coordinates to equal 0. For example (1,2,2) passes. Therefore its reported A2 rates concern a weaker F3 predicate and cannot be reported as rates for Boolean one-hot certificates. The H y=s relation is independently checked, but that does not repair this overlay. Rerun with an exact Boolean predicate before drawing quantitative conclusions.

T357 source check: lean/T357_RGBMorphing.lean gives an explicit bijection (a,b) <-> (c,q), with q=0 equivalent to the three valid encoded colours; this is a restriction to valid states followed by a bijection, not an invertible operation on arbitrary states that discards q. The supplied t357.rs was compiled with /root/.cargo/bin/rustc and run on cycle:5; its nine-state inverse and validity checks reported true. This is not the requested A3 comparison. A3 and independent verification of its transformed constraints remain outstanding.

## A2 corrected and A3 morph-coordinate experiment (2026-12-05)

Reproduce without external dependencies: `/root/.cargo/bin/rustc --edition 2021 -O checks/t316/src/bin/recon_offgraph.rs -o /tmp/pnp_recon_a3 && /tmp/pnp_recon_a3` from the research root. Each n uses 200 identical planted instances for A2 and A3, with separate deterministic pseudorandom candidate streams and 32 candidates per instance. Original H y=s is checked by matrix-vector multiplication; each triple must contain only 0 and 1 and sum to 1. Up to two leftover coordinates are unconstrained F3 coordinates. These are synthetic linear-code instances with one-hot overlays, not arbitrary Positive 1-in-3-SAT instances.

| n | A2 zero-free | A2 32 affine samples | A3 32 morph-colour samples |
|---|---:|---:|---:|
| 8 | 15/200 | 105/200 | 106/200 |
| 16 | 0/200 | 3/200 | 23/200 |
| 32 | 0/200 | 0/200 | 0/200 |
| 48 | 0/200 | 0/200 | 0/200 |

A3 uses T357 inverse at q=0 to map each colour into one of three Boolean one-hot triples; it samples residual colours and leftover coordinates directly and tests H y=s. This is a fixed-budget stochastic search in the transformed coordinates, not Gaussian elimination of transformed constraints and not an implementation of a complete nonlinear solver. The proposed unchanged-fraction prediction is not supported at n=16: 23/200 versus 3/200. These samplers have different distributions and random streams, so neither the result nor the small sample establishes an inherent advantage of morphing; it does establish that expecting identical hit rates for these two sampling procedures is unjustified. The transformed H constraints are generally nonlinear in colours. No coordinate carrying independent information is removed. Fixed 32-sample testing costs O(n²) per instance after generation, plus O(n³) elimination/generation per attempt; rejection sampling has no deterministic worst-case iteration bound.

Independent finite check: `/root/.cargo/bin/rustc --edition 2021 -O checks/t316/src/bin/low_morph_check.rs -o /tmp/pnp_low_morph_check && /tmp/pnp_low_morph_check` verifies 576 two-clause overlapping-boundary cases against the original integer relation, and all nine F3 states for T357 against the original Boolean triple predicate. These finite checks complement, not replace, the projection proof above.

Paired control: for every A2 particular and sampled candidate, the experiment also tests the same triple via T357: its F3 sum must equal 1 and its defect q must equal 0. This agrees with the exact Boolean one-hot predicate for all candidates; it therefore preserves A2 outcomes exactly when the candidate distribution is held fixed. The different A3 results above arise under a different candidate generator.

## T357 affine-row subclass: constructive theorem (2026-12-05)

For each one-hot triple (a,b,d), set c=a+2b over F3. On valid triples T357 gives a=2c-c², b=2c²+c, d=1-c². For a linear row, the contribution h0 a+h1 b+h2 d equals h2+(2h0+h1)c-(h0+h1+h2)c². Hence the transformed row is affine in c exactly when h0+h1+h2=0 in F3 for that triple; c² is not affine as a function on F3. This condition is necessary and sufficient for all quadratic coefficients to vanish in the unique reduced polynomial representation on the independent colour coordinates.

If every row has zero coefficient sum on every one-hot triple, transform all rows to an affine F3 system in t colours and r=n-3t unrestricted leftover coordinates. Solve by Gaussian elimination; inconsistent means no original solution. Otherwise lift each colour by the above formulas and retain the leftover values. The coordinate map is a bijection from F3^t to the product of Boolean one-hot triples, and every row is preserved, proving soundness and completeness for this subclass, including rejection. Dense construction takes O(mn), elimination O(mv min(m,v)), and storage O(mv+n), where v=t+r. This is a sufficient structural subclass, not a proof of universal reconstruction; a nonzero quadratic coefficient does not imply the instance is hard.

The experiment generates 200 planted instances at each n=8,16,32,48 satisfying the row criterion and reconstructs and checks 200/200 original certificates per size. It also checks an inconsistent affine system. The separate low_morph_check.rs now exhausts all 81 combinations of one row triple and colour to verify the polynomial identity against the original dot product. The planted tests do not by themselves validate the general rejection proof.

## Bounded nonlinear-colour reconstruction (2026-12-05)

For disjoint one-hot triples, define Q_ij=-(h_i,3j+h_i,3j+1+h_i,3j+2) in F3 and let S be the set of its nonzero columns, k=|S|. For each of the 3^k assignments of colours in S, substitute their exact T357 lifts. Every remaining colour now has zero quadratic coefficient in every row, so solve the remaining affine system by Gaussian elimination and lift its solution; reject only if every affine system is inconsistent. This is a deterministic complete decision and certificate procedure for the stated system. Its dense bound is O(3^k (mn + mv min(m,v)) + mn) field operations, v=t-k+(n-3t), and O(mn) storage apart from input/output; m=0 and v=0 require the usual constant-size bookkeeping. It is polynomial on any family with k <= C log_3(N), N=max(2,m+n), for fixed C, and exponential in k in general. It enumerates colour assignments, not a universal polynomial decoder.

Reproducibility: `/root/.cargo/bin/rustc --edition 2021 --test checks/t316/src/bin/recon_offgraph.rs -o /tmp/pnp_recon_tests && /tmp/pnp_recon_tests --nocapture` from the research root. The tests compare the returned certificate or rejection to direct enumeration of original Boolean triples, not transformed equations: 500 general cases and 600 mixed affine/nonlinear cases with one unrestricted F3 coordinate; the latter comprise 387 satisfiable and 213 unsatisfiable examples. The total is finite evidence, not the proof.

Row-operation limitation: if P is an invertible row operation, Q becomes P Q; its zero columns and hence k are unchanged. Linear combinations can expose affine consequences from the left nullspace of Q, which might force some colours and enable substitution, but merely changing the row basis cannot shrink S. Low rank alone does not bound k: a single nonzero row of Q can have arbitrarily many nonzero columns. Whether affine consequences force enough colours on a useful broader family remains open.

## Affine consequences reduce the branching parameter (2026-12-05)

Write the transformed system as Lx+Q(c_1²,...,c_t²)^T=b, where x contains all colours and unrestricted leftover coordinates, and b has the triple constants subtracted. Compute a basis of the left nullspace of Q. Multiplying the equations by every basis vector yields an affine system Ax=d that every original solution satisfies. Gaussian elimination either proves these necessary conditions inconsistent, or determines any colour c_j whose value is identical in every solution of Ax=d. For an active column j, substitute any such forced value into the original transformed equations before branching. The affine consequences alone need not be sufficient for the nonlinear system; they are used only for sound rejection or forced substitutions.

Correctness: any original solution satisfies Ax=d and therefore has each reported fixed colour. Conversely, after fixing only these values, enumerating all remaining active colours covers every possible original solution. For each enumeration, exact substitution and affine elimination decide the residual system; the T357 inverse reconstructs the original one-hot variables. Thus returned certificates and rejection remain complete for this input relation. For example, the original equations a=1 and b=0 on one one-hot triple have individually nonzero quadratic coefficients, but their difference eliminates the quadratic term and forces c=1.

Let k' be the number of active colours not forced by these affine consequences and N=max(2,m+n). The dense implementation uses at most O(N^4 + 3^k' N^3) field operations and O(N²) storage; thus it is polynomial when k'=O(log N), while no general bound on k' is known. Gaussian preprocessing does not change the set of nonzero columns of Q; the improvement comes from logically justified substitution. Iterated propagation and broader structural classes are not established here.

The same Rust test command above now exercises this preprocessing and the combined decoder. The four tests pass, including the 1,100 exhaustive comparisons, all 6,561 two-row systems on one triple, a nontrivial cancelling row combination, inconsistent affine consequences, an empty system, and an inconsistent zero-variable system. These are finite checks; the completeness argument is the proof for this restricted representation, not a proof of P versus NP.

## All-ones kernel and the component-shift decoder (director, 2026-12-05)

Bin: `checks/t316/src/bin/kprime.rs` (`/root/.cargo/bin/cargo build --release --bin kprime`). Every certificate is checked by `cook_r`: y∈{0,1}ⁿ, every clause has INTEGER sum 1. F3 is never used for acceptance.

**Lemma 1 (the shift symmetry behind the verifier defect).** For positive 1-in-3, every row of H has weight 3, so H·𝟏 = 3 ≡ 0 over F3. Hence 𝟏 ∈ ker_F3(H), and more precisely 𝟏_C ∈ ker for each connected component C of the clause hypergraph. Consequences:
(a) No unit vector lies in rowspace(H), because e_j·𝟏 = 1 ≠ 0. Affine consequences therefore never fix a variable, so k′ = n on every instance; measured: mean k′ = n in all 4,800 runs. For the L = 0 subclass, Codex's transformed system Q·e = 1 with Boolean e IS positive 1-in-3-SAT, because a sum of three Booleans is ≡ 1 mod 3 exactly when it equals 1. So bounding k′ in general is equivalent to the crux; it is not an auxiliary question.
(b) The F3 relation "row sum ≡ 1, at most 2 values" is invariant under y ↦ y + t·𝟏. The mutants accepted by `verify_original`, 1+y and 2−2y, are exactly y+𝟏 and y+2·𝟏. Cook's R breaks this symmetry; the F3 check does not. This is the precise mathematical reason the earlier verifier could not detect such errors. `cook_recheck.rs` confirms that the decoded outputs reported earlier all satisfy R directly: 133 code instances, 2,947 graph instances.

**Theorem 2 (component-shift decoder, complete on its class).** Let H be a positive 1-in-3 instance with components C_1..C_p, and suppose rank_F3(H) + p = n. This is equivalent to ker = span{𝟏_C} and can be checked in polynomial time. Then the F3 solution set is x + Σ t_C·𝟏_C. Every Cook certificate is Boolean with integer clause sums 1, so it is such a point. Choosing t_C ∈ F3 independently per component, such that the shifted component is Boolean with integer exact-one, therefore finds a certificate iff one exists. If no shift works for some C, the instance is unsatisfiable.
Proof sketch: F3 solutions = particular solution + kernel. Clauses lie inside components, so the conditions decouple. ∎
Landau: dense RREF over F3 O(m·n·min(m,n)); union-find O(m·α(n)); shift selection O(3(n+m)). Time O(m·n²), space O(m·n).
Applicability (measured, 200 planted instances per cell, all decoded outputs R-verified, 0 false):

| m/n | n=24 | n=48 | n=96 |
|---|---:|---:|---:|
| 0.75 | 1 | 0 | 0 |
| 1.00 | 132 | 113 | 76 |
| 1.25 | 191 | 181 | 170 |
| 1.50 | 197 | 194 | 188 |
| ≥2.0 | 200 | 200 | 200 |

Limitation: these are planted instances above density 1. In this region linear algebra is known to be effective, so this is not a hardness-region result. Coverage at m/n = 1.0 falls with n. The open object is the EXCESS kernel K_ex = ker / span{𝟏_C}, of dimension n − rank − p. It is large for m/n ≤ 1, near the random 1-in-3 threshold of about 0.62. A certificate there is a Boolean point of x + span{𝟏_C} + K_ex. This is branch (c), the combinatorial choice on the one-hot variety, now with an exact dimension measure dim K_ex. The next obligation is to characterise the Boolean points of the coset x + K_ex constructively, rather than by search over 3^{dim K_ex}.

## Iterated affine and conditional propagation (2026-12-05)

The preceding decoder now substitutes forced colours and recomputes the left nullspace until stable. Substitution removes fixed quadratic columns and may expose additional affine consequences. An explicit two-step example has rows `(1,0,0 | 1,2,0)`, `(0,1,0 | 1,0,0)`, `(0,0,0 | 0,1,0)` with right side `(0,0,1)`: the initial affine consequences force the first colour to 1, and its substitution then forces the second to 2.

Moreover, for every still-unfixed colour, the implementation tentatively substitutes each of its three possible values and constructs the affine consequences of that residual system. An inconsistent affine consequence excludes that value. If all three are excluded, reject; if two are excluded, the remaining colour is forced and propagation restarts. Every valid solution survives each exclusion because it must satisfy the residual affine consequences after its actual value is substituted. When propagation stops, the preceding exhaustive branching covers every remaining active colour and exact lifting validates H y=s. This improves the branching parameter without asserting that all colours will be determined.

Example of strict gain: the one-hot row `(1,1,2)` with right side 2 has a nonzero quadratic coefficient and no unconditional affine consequence, but substituting the three colours excludes 1 and 2, forcing colour 0. For N=max(2,m+n) and k'' active colours still unfixed after propagation, the implementation takes at most O(N^6 + 3^k'' N^3) field operations and O(N²) storage; at most t colours can be newly fixed, with at most 3t conditional affine checks per round. It remains exponential when k'' grows linearly. The four tests in the reproduction command above pass with this stronger propagation, including all 6,561 systems of two rows and one triple and 1,100 further independently checked instances.

## Cross-characteristic propagation + probing (director, 2026-12-05)

Bin: `checks/t316/src/bin/xchar.rs`. The propagation uses only consequences that hold for EVERY Cook certificate:
- integer exact-one unit propagation;
- RREF over F2 and over F3 of the substituted system;
- Boolean enumeration of each RREF row with support ≤ 4.

Soundness, empirical: 0 false contradictions on 4,800 satisfiable planted instances. Soundness, argued: every rule is implied by H·y = 1 over ℤ with y Boolean. Probing sets the first free variable to 0, then to 1 on contradiction, with no backtracking. Polynomial: ≤ n probes × ≤ n rounds × O(m·n²) RREF = O(m·n⁴). Every output is checked by cook_r.

Stall rate (out of 200; all non-stalls R-verified):

| m/n | n=24 | n=48 | n=96 |
|---|---:|---:|---:|
| 0.25–0.375 | 0 | 0 | 0 |
| 0.500 | 0 | 5 | 11 |
| 0.625 | 1 | 13 | 65 |
| 0.750 | 1 | 7 | 57 |
| 0.875 | 0 | 0 | 2 |
| ≥1.0 | 0 | 0 | 0 |

The stalls form a band around m/n ≈ 0.5–0.8, which contains the known random positive 1-in-3 threshold (≈0.62), and the band grows with n. Interpretation, held as a hypothesis: outside the band, linear consequences in both characteristics plus one-literal lookahead are sufficient. Inside it, a locally consistent literal choice is globally wrong. This matches the known phase-transition picture and is NOT evidence for P=NP. It localises the open obligation precisely: in-band, construct the certificate's position inside the excess-kernel coset (Theorem 2) without search. A stalled run's first wrong literal is the concrete object to analyse; it is a dependency witness spanning distance > 1 in the clause graph.

## Kernel-checked two-clause elimination and SAT bridge (2026-12-05)

PhysalisMe Lean 4.35.0 checked the following exact two-clause projection theorem (run `34813c1a-9cb3-4f59-9ddb-7114b6e34f62`, artifact SHA-256 `84710efac7861219c9536e04fe3c180186041eca6df9ad9581b90aeef6c9d7d8`; standard axioms only). The theorem quantifies over arbitrary integer boundary values, so it remains valid when boundary positions overlap. Its formal content is exactly:

```lean
theorem low_project (a b c d : Int) :
  (Exists fun u : Int => (u = 0 ∨ u = 1) ∧ u + a + b = 1 ∧ u + c + d = 1) ↔
  (a + b = c + d ∧ (a + b = 0 ∨ a + b = 1)) := by
  constructor
  · intro h
    rcases h with ⟨u, hu, h1, h2⟩
    rcases hu with hu | hu <;> omega
  · intro h
    rcases h with ⟨heq, hs⟩
    refine ⟨1 - a - b, ?_, ?_, ?_⟩
    · rcases hs with hs | hs <;> omega
    · omega
    · omega
```

This kernel check covers the stated two-clause integer projection; the general d-clause proof is the separate argument above. PhysalisMe's required `proposition` field was `0 <= 1` as a syntactic placeholder; the checked claim is the named Lean theorem shown here, not that placeholder. The unsuccessful initial attempt to prove the existential equivalence using `omega` alone returned `INCONCLUSIVE`; the explicit witness and case split above were kernel accepted.

For arbitrary positive 1-in-3 SAT, make one one-hot copy triple per clause and impose F3 equality between each occurrence of a variable and its first occurrence. This is equivalent to the original Boolean relation; reconstruct each occurring original variable from its anchor and assign unused variables arbitrarily. Construction is O(m+n) sparse, although the existing dense matrix decoder can require O(m²) storage. Thus the representation includes arbitrary instances, but no universal bound on its residual branching parameter follows. A separate exact forest-structured decoder and independently checked complexity analysis are in `theory/PNP-clause-copy-forest-2026-12-05.md`.

PhysalisMe's generic `MATHEMATICAL_PROOF` claim gate returned `BLOCKED_STALE_DATASET` for this dataset-free Lean run and reports a statistical-evidence limitation; it did not assess the Lean statement or its kernel artifact. Therefore the gate is not presented as corroboration. The separate `math_verify` response reports kernel acceptance with the displayed source and artifact hash, subject to its stated trust assumptions.

## Research continuation checkpoint (2026-12-05)

The active scientific question is whether structural separators can be combined with morph-coordinate propagation to solve useful coupled instances with a provable bound, while preserving the original Exact-One relation. The forest and supplied-feedback-set implementation, tests, and exact complexity are in `checks/t316/src/bin/pnp_clause_tree.rs` and `theory/PNP-clause-copy-forest-2026-12-05.md`. The path family in that note shows that even conditional affine forcing can leave every colour free while forest reconstruction succeeds. Next: analyze block and separator decompositions and their exact conditional lifting before attempting generalization; do not infer a universal bound.

Operational observation: PlumMe reported 579 host-policy-admitted routes, but zero executable in the inspected client context; the screened sample reported client-scope, health, rate, paywall and authentication restrictions. This is not evidence of a global routing defect. Compare a legitimate mission worker's context and actual trace before any repair; no authorization or quarantine was changed. Generic PhysalisMe claim-gate limitations for dataset-free proofs are recorded above. CMP-001 remains frozen.

## Explicit exponential search family for the current decoder (2026-12-05)

For t>=2 one-hot triples (a_i,b_i,d_i), impose a_(i+1)=d_i and b_(i+1)=a_i for i=1,...,t-1. These are allowed original F3 equality rows. Under the T357 convention, these equations are equivalent to c_(i+1)=c_i+1 mod 3. Thus there are exactly three solutions and each c_i takes all three values across them. Sound affine and conditional propagation cannot fix any c_i, and every quadratic column is active. The current decoder then enumerates colours with c_1 as the least significant ternary digit and does not propagate between branches. In any solution either c_t is nonzero, giving branch index at least 3^(t-1), or c_t=0 and c_(t-1)=2, giving index at least 2·3^(t-2). Therefore this specific implementation examines at least 2·3^(t-2) complete assignments before finding its first certificate on this family. This lower bound does not apply to other algorithms: the relation is a simple colour-permutation chain and can be solved in linear time.

The Rust test `linked_colour_chain_has_exponential_fixed_order_search_prefix` independently checks the original equality relation and unforced colours at t=8; the first satisfying zero-based branch is 1766. The proof covers all t>=2; this finite test checks the implementation-specific ordering and one sample of the construction.

RustedDuck reuse check: `/root/RustedDuck/src/lib.rs` already defines sparse factors, Boolean semiring operations, joins, variable elimination and evaluation. `/root/RustedDuck/src/affine.rs` instead operates on exact rationals with bounded work, not F3. Boolean factors can represent the colour-equality constraints, but existential elimination alone does not provide a lifted witness or the separator-width bound; those obligations must be supplied and verified before substituting this infrastructure. No RustedDuck files or Git state were changed.

Implementation scope: `decode_bounded_nonlinear` and its propagation helpers are currently exercised by the Rust test binary; the existing A1/A2/A3 executable's `main` remains a separate experiment and does not invoke that decoder. They are research prototypes, not an integrated general-purpose solver.
RustedDuck inspection used working tree at commit `eae42d8`; `Cargo.lock` and `target/` were already untracked and were not altered by this research.

## Continuation: blockwise reconstruction (2026-12-05)

The next structural step is now implemented and independently rerun: `solve_blocks` in `checks/t316/src/bin/pnp_clause_tree.rs` uses the clause-copy colour graph, iterative block-cut decomposition, locally constructed feedback sets, exact three-colour boundary messages and certificate lifting. Its proof, input assumptions, reproducible tests and complexity are in `theory/PNP-clause-copy-forest-2026-12-05.md`. Eight Rust tests passed, including 20,440 exhaustive small formulas and 2,000 additional formulas checked against direct Boolean enumeration; path and star examples have 5,000 clauses each. The complete procedure has time O(n+m log(m+2)+sum_B 3^mu_B (|V_B|+|E_B|)) and space O(n+m). A logarithmic maximum block cycle rank gives a polynomial subclass, not a bound for arbitrary SAT. The implementation is a standalone research prototype, not integrated into A3 or a universal polynomial-time decoder.

Next mathematical action: analyze whether useful equality and affine consequences reduce the *local* block parameters while retaining exact boundary messages and backward lifting; compare any proposed reduction against the original clause relation, including unsatisfiable examples. Do not equate observed small blocks with a universal width bound.

## Targeted consistency check: parameter names and morphing (2026-12-05)

The symbol k′ is used for two different quantities above. In “Affine consequences” it counts active T357 colour coordinates remaining after affine-consequence forcing; in “All-ones kernel” and `checks/t316/src/bin/kprime.rs` it counts original variables not fixed by Hx=1. Call these k_morph and k_H respectively. For consistent Hx=1 with positive exact-one clause rows, H·1=0 indeed implies k_H=n. The 4,800 experiments measure k_H, not k_morph, and do not establish k_morph=n or a general relation between the two. The example a=1, b=0 on a one-hot triple above has k_morph=0 after forcing, although its rows are general linear rows, so it is not itself a counterexample restricted to positive 3-clause matrices. The asserted transfer needs a separate proof with the representation and input class specified.

In `lean/T357_RGBMorphing.lean` the comments “valid RGB subspace” and linear direct-sum reading of the colour/defect coordinates are misleading: the valid set {(0,0),(1,0),(0,1)} is not closed under addition, and morph is nonlinear. The checked result is a set bijection of F3² carrying the valid subset to q=0. This observation does not invalidate the displayed Lean bijection or its valid-state equivalence; it rules out applying linear-subspace arguments to that subset without an additional proof.

Graph-derived lead: the exported full identifier `Q-30b52367b6:S0010` (`theory/reconstruction/out/register-nodes.json`) calls LEMMA-DIR an exact counting dynamic program for Boolean threshold functions with D integer directions and B-bounded coefficients, with state space at most (2Bn+1)^D. The register describes it as an affine repair lemma; the export itself does not provide an F3 repair or lifting operator. The precise bridge must be supplied, and the recorded review does not quote the statement. A different node, `Q-e575463471:S0010`, is explicitly refuted in `theory/reconstruction/RECONSTRUCTION-SLICE-1.md`; the short label S0010 alone is ambiguous.

Working hypothesis, not a result: conditional versions of the counting DP, followed by bitwise self-reduction, might construct witnesses inside blocks that admit a representation with few directions. Check the encoding, conditional counts, boundary messages, bit complexity and actual D before claiming an improvement; the stated state bound is exponential when D grows, and the original source does not establish a general SAT algorithm. The local research-graph snapshot is reported stale as of 2026-12-02; later source documents must be checked independently.

Two further qualifications of the exported LEMMA-DIR statement: its claimed O(n+log(mB))-bit arithmetic omits the encoding lengths of unrestricted gate weights and threshold, needed to evaluate their weighted sum. Also its shorthand subexponential condition for B=poly(n) needs a constant depending on the polynomial degree: B=n^10 and D≈n/(2 log2 n) make (2Bn+1)^D approximately 2^(5.5n), not sub-2^n. The explicit condition D log2(2Bn+1)≤(1−δ)n is unaffected. Neither issue refutes the counting recurrence itself.

## SAC decoder: worst-case audit against Cook's requirement (director, 2026-12-05)

Cook/Clay requires deterministic polynomial time on EVERY instance. On a satisfiable instance the output must be a certificate checked by R. On an unsatisfiable one the output must be a correct refutation. Planted or random success rates do not meet this criterion.

Decoder: `checks/t316/src/bin/sac.rs`. It combines:
- the sound propagation from xchar (integer exact-one, Gauss over F2 and F3, rows of support ≤4);
- singleton arc consistency (a literal whose propagation fails fixes its complement);
- one-literal probing with SAC, without backtracking.

Cost: every primitive is polynomial. SAC is ≤ n·2 propagations per round and ≤ n rounds, each propagation O(n·m·n²), so the total is O(n⁶·m) in the worst case. No proven tighter bound.

Audit (`cook_search.rs`), unplanted arbitrary instances. Ground truth is independent of the decoder's machinery:
- n ≤ 14: brute force over all 2ⁿ assignments, checked with cook_r.
- n = 20–40: plain integer DPLL.

Results:
- n=5..14, all m ≤ 2n: 6,880 instances (2,490 SAT, 4,390 UNSAT). All decided correctly, 0 stalls, 0 invalid certificates.
- n=20,30,40, m/n=0.5–0.8 (through the threshold): 1,200 instances. All decided correctly; every UNSAT instance was refuted.
- Planted n=48: all 200 decoded at m/n=0.5, 0.625, 0.75 and 0.875. Planted n=96: all 200 decoded at m/n=0.5; the other densities are still running.

Status vs Cook: this is NOT a proof. Completeness of "SAC + Gauss over F2 and F3" on all 1-in-3 instances would imply P=NP. Incompleteness is therefore expected and must be settled by an EXPLICIT family. Candidates are Tseitin/CFI-type systems over Z5 or Z4 (rings the F2/F3 elimination does not see), on expanders, encoded into positive 1-in-3. Open obligations:
(1) construct that family and test it;
(2) if the decoder survives it, attempt a completeness proof, which would need an invariant that defeats rank-logic lower bounds;
(3) prove the Landau bound tightly.

### Update: SAC complete on all planted cells; ℤ stage; adversarial family (2026-12-05)

**SAC on planted instances.** n=96: all 200 decoded at each of m/n = 0.5, 0.625, 0.75, 0.875. Every n=48 and n=96 cell is 200/200, and all outputs were checked against R.

**ℤ stage (`zlin.rs`).** Echelon form over ℤ via gcd row operations, followed by bound propagation on the Boolean cube for each derived row Σaᵢyᵢ = b. Soundness: every certificate satisfies every ℤ-combination of the clause equations.
- Observation: H·𝟏 = 3·𝟏 ≠ 0 over ℤ, so the F3 shift symmetry is absent over ℤ.
- Limitation: with one-literal probing and no SAC, the ℤ stage lowers stalls only modestly. At n=96 they drop from 65 to 57 (m/n 0.625) and from 57 to 44 (m/n 0.75). The decisive mechanism in the band is SAC; the ℤ stage is the candidate answer to ring-type (CFI over Z_{2^k}) obstructions.

**Literature.** Recalled from memory by the retrieval agent; links still need verification.
- Barto–Kozik: 1-in-3 has no bounded width, so no fixed k-consistency decides it.
- Lichter (LICS 2021, JACM 2023): CFI over Z_{2^i} defeats rank over all primes at once.
- No paper found that bounds "SAC + Gauss over F2 and F3" on 1-in-3 specifically.
- Lower bounds for ℤ-linear reasoning, such as Res(lin_ℤ), are largely open. Inference: ℤ-lattice + SAC is not refuted by any known theorem, but this is not evidence of completeness.

**Next obligation, mathematical rather than brute force.** Codex is building an exact Z4-Tseitin → positive 1-in-3 reduction, with gadgets verified exhaustively. Then decide ALGEBRAICALLY, per constant-size gadget, whether the Z4 linear form Σk·x_k of each vertex lies in the ℤ-span of the gadget's clause rows plus 4ℤ.
- If it does: the global charge contradiction Σc_v ≢ 0 (mod 4) is derivable by the ℤ stage, and the family is defeated by our method for every graph size.
- If it does not: we have an explicit candidate obstruction, and SAC must be analysed on it.

### Z4-Tseitin adversarial family: first results (2026-12-05)

Codex wrote `z4gadget.rs`. The gadget projections were checked exhaustively: 16/64 for each of 4 charges × 8 sign patterns. K4 and Petersen were DPLL-checked for charge sums 0, 1 and 2; both SAT certificates pass cook_r. Codex also found that my original unsigned specification gives only a mod-2 invariant; the oriented version is the correct Z4 test.

**Algebra (`zspan.rs`, exact HNF membership).** On every K4 instance, including both UNSAT ones, the contradiction 0≡1 is NOT in span_ℤ(rows)+mℤ for m = 2, 4 or 1000003. The linear relaxation is consistent. So no Gauss or ℤ stage can refute this family at the root; refutation must use Booleanity.

**SAC.**
- Integer unit propagation only (`sacfile.rs`): K4-unsigned UNSAT stalls. This is the first explicit failure of a SAC variant.
- Full SAC with F2 and F3 inside each propagation (`sacfull.rs`, root only), all REFUTED at the root:
  - unsigned family: K4 in 0.04 s, Petersen in 0.2 s, random-20 in 1.1 s;
  - oriented K4: charge 1 in 0.03 s and charge 2 in 5.2 s. Charge 2 is invisible mod 2.
- Interpretation, held as a hypothesis: the singleton split is what makes the linear stages effective; the root alone has no linear refutation. K4 has small treewidth, so the decisive test is the scaling on expanders. Running now: oriented charge-2 on Petersen, random-12 and random-20.

## Algebraic STRUCTURE RECOVERY from a 1-in-3 encoding (director, 2026-12-05)

### Facts established
- **Lean.** `lean/SAC_Soundness.lean` is kernel-checked (Lean 4.35, no sorry or axioms). It proves (1) ℤ-combinations of clause equations, (2) both exact-one unit rules, (3) SAC refutation, and (4) Boolean row resolution mod p are all sound for Cook's R. Hence the decoder never outputs a false certificate or a false refutation.
- **Z5-Tseitin** (`zpgadget.rs`, gadgets checked exhaustively: 25/125 per sign and charge). K4 charge 1 and charge 2: 0≡1 is not in span_ℤ+5ℤ, yet the full SAC decoder refutes both at the root (54 s and 50 s). K4 has treewidth 3; Petersen and the expander runs are pending.
- **Atserias–Ochremiak** (arXiv 1711.07320, HTML read):
  - pp-interpretations, homomorphic equivalence and adding constants preserve proof complexity for PC, SA and SOS. Degree changes linearly; size grows polynomially in 2^k.
  - Thm 1: a constraint language either has bounded width, or it has neither sublinear-degree SOS/PC over the REALS nor subexponential bounded-depth Frege.
  - PC over F_p is deliberately excluded from Thm 1, because it refutes Z_p-linear systems. Going beyond bounded width requires solving linear systems over finite abelian groups.
  - Not yet verified: (a) that existential quantification is covered for PC; (b) the exact BGIP statement (source not obtained, HTTP 403).

### The general mechanism (not an F5 solver)
An encoded instance hides a template Γ (domains plus relations) whose polymorphisms decide tractability (Bulatov–Zhuk). Recovery = reconstruct Γ, then apply the algorithm that Γ's polymorphisms license. All steps are polynomial for constant domain size d and constant gadget size g:

| Step | What | Cost |
|---|---|---|
| R1 Domains | Recover one-hot blocks: sets B with pairwise exclusion (propagate y_i=1 ⇒ y_j=0) and covering (propagation refutes y_B=0) | O(n) propagations to build the exclusion graph; local clique search in O(n·deg^d) |
| R2 Relations | For each gadget neighbourhood of blocks, the relation table = block-value tuples that survive propagation/SAC on the gadget | d^k tuples × poly(g) |
| R3 Algebra | Test the template's polymorphisms. Here: a Mal'tsev operation, i.e. a labelling σ: D → abelian group G under which every relation is a coset | ≤ d!·(number of groups of order d) labellings × table size |
| R4 Solve | Mal'tsev ⇒ Bulatov–Dalmau generic algorithm; for an abelian group, linear algebra over ℤ (HNF/SNF) on the recovered variables | polynomial |

**Morphing link.** T357 is exactly R3 for d=3: the reversible coordinate change (one-hot triple ↔ F3 colour) in which the relation becomes affine. The general operator is a "morph to the coordinates in which the recovered relations are cosets". Its existence is the Mal'tsev test, and the conservation invariant (Σ charges) is the row-sum consequence in those coordinates.

### Honest boundary
Recovery extends the decoder from 1-in-3 propagation to every pp-encoded tractable template, such as disguised group/affine CSPs (Tseitin over any Z_m) and bounded width. It does not decide 1-in-3 itself: Pol(1-in-3) consists of projections only, so the "recovered template" of a generic instance is 1-in-3 with no licence. Recovery therefore moves the frontier; it is not a P=NP argument. Exception to examine: an instance-specific Γ obtained by GROUPING variables into blocks, beyond the gadget structure. Whether every unsatisfiable instance has a poly-recoverable grouping with a tractable template is equivalent to the crux.

### Next obligations
1. Implement R1–R4 on zp5/z4o files: recover blocks, relations and the group from the clauses alone, then solve over ℤ. Compare with the ground truth (Codex knows the encoding; the recovery must not use it).
2. Establish the decoder's PC-degree simulation: SAC + Gauss over F2/F3 with bounded row-resolution is simulated by PC of constant degree over F2 or F3 for each derivation step, with literals shared between the two fields. Then apply BGIP (once obtained) to decide whether the decoder must fail on Z5-Tseitin over expanders.
3. Measure actual cost on Petersen and the expanders (running now).

## BGIP applied to the combined decoder (director, 2026-12-05, source read locally)

Source: Buss–Grigoriev–Impagliazzo–Pitassi, JCSS 62(2):267–289 (2001), author PDF https://mathweb.ucsd.edu/~sbuss/ResearchWeb/lineargaps/journalfinal.pdf (text extracted with pdftotext).
- **Theorem 13 (verbatim):** "Let F be a field of characteristic q containing a primitive p-th root of unity, and let G_n be an r-regular graph with expansion ε. Then, for all d < εn/8, there is no degree d PC refutation of TS_n(p) over F."
- **Encoding:** Fourier/multiplicative (y_e^p = 1, vertex product = ω^charge, y_⟨i,j⟩·y_⟨j,i⟩ = 1).
- **Transfer tool:** Lemma 1, (d1,d2)-reducibility gives degree max(d2, d3·d1).

### Transfer to our decoder
Proof sketch; G1–G3 must be closed.
- **Fields.** F2 ⊂ F16 and F3 ⊂ F81, and both contain a primitive 5th root of unity, because 5 | 15 and 5 | 80. A PC refutation over F2 or F3 is also one over F16 or F81, so Theorem 13 applies to both of our characteristics.
- **(G1) Gadget reducibility.** TS_n(5) is (d1,d2)-reducible to our 1-in-3 encoding E with constant d1, d2:
  - x_{e,k} = 1_{y_e = ω^k} is a polynomial of degree 4 in y_e;
  - each auxiliary variable must be a FUNCTION of the local edge values. For Z4 this holds: 16 full models for 16 tuples. For Z5 it is still to be checked;
  - the clauses then vanish on the local variety and are derivable at constant degree.
- **(G2) No literal.** The decoder at the root needs a LITERAL, not only a refutation. Claim: for d < εn/8 − O(1), the degree-d closure contains no literal polynomial x − b. The BGIP binomial/Laurent characterisation separates the classes of y_e^j, so an indicator cannot lie in the span. This extension must be proved.
- **(G3) Bounded degree per step.** Every step of `sacfull` is a constant-degree PC derivation over F2 or over F3 from the axioms plus already derived literals:
  - integer unit propagation needs degree 2;
  - Gauss rows are linear combinations;
  - row resolution on support ≤ 4 needs degree ≤ 4;
  - SAC adds +1.
  The ℤ bound stage of `zlin` is NOT included; `sacfull` does not use it.
  Literals move between the two fields. But if neither field derives the FIRST literal (G2), the fixpoint never starts.
- **Conclusion (conditional on G1–G3).** On Z5-Tseitin over a family of expanders, the combined decoder fails at the root for all n ≥ C/ε, for a constant C. Our K4/Petersen successes are compatible with this, because εn/8 is tiny there. Finite experiments at feasible sizes CANNOT show the failure; only the proof decides. This confirms the owner's direction: proof, not brute force.

### Consequence for structure recovery
R1–R4 escape this bound legitimately: after recovering blocks and the group Z5, the solver does linear algebra over Z5, which is PC over F5 (char = p, constant degree). Structure recovery = ADAPTIVE CHANGE OF THE CHARACTERISTIC of the proof system, dictated by the recovered template.

General limit: an instance whose recovered template has only projections as polymorphisms (generic 1-in-3) offers no characteristic or algebra to switch to. The decoder is then a bounded-degree PC hybrid. The open obligation is the analogous lower bound (or its failure) for 1-in-3 instances with no hidden tractable template, e.g. random 1-in-3 on expanders, in the spirit of Ben-Sasson–Impagliazzo: to be retrieved and checked.

## Local affine hull over chain rings (lhull) — results (director, 2026-12-05)

**Code** (Rust, all under `checks/t316/`):
- `src/bin/lhull.rs`, with the chain-ring code in `src/chain_inc.rs`.
- Self-test: `lhull --selftest`.
- Independent checker: `src/bin/lhcheck.rs`. It shares no code with lhull and has its own exact-one model enumerator.
- Self-test, the K4 runs, the four expander certificates and the random-instance certificates were checked on 2026-12-05.

**Method:**
1. For every BFS region of ≤ K clauses (K = 12), enumerate all exact-one models, with a cap of 4000.
2. Compute the integer kernel of [X | −1] over Z_{p^k} via the Smith form (O(r·w²)).
3. Run a global Howell-style echelon over each CRT component Z_8, Z_9, Z_5, Z_7, i.e. Z_2520.
4. Report a contradiction 0 ≡ t ≠ 0, together with provenance multipliers that form a certificate.

**Pre-registered predictions** were made for the K4 runs and the random-instance runs; their outcomes and the deviations are recorded below.

### Tseitin over Z_4 and Z_5 (oriented gadgets)

**Sweep:** `lhull-chain-sweep-2026-12-05.out`, 63 files.

| Instance group | Result |
|---|---|
| All sum = 0 instances (negative controls) | consistent |
| Every unsatisfiable instance that finished | refuted; Z4 over Z_8 with the order equal to the order of the charge (2 or 4), Z5 over Z_5 |

**Times against SAC+F2/F3:**

| Instance | lhull | sacfull (SAC+F2/F3) |
|---|---|---|
| z4o-petersen-sum2 | 5.5 s | timeout at 600 s |
| z4o-random-12-sum2 | 7.6 s | timeout at 600 s |
| z4o-random-20-sum2 | 16.7 s | timeout at 600 s |
| zp5-random-20-sum2 | 42 s | — |

**Certificates:** 130–1103 forms, growing roughly linearly with the instance (≈ 0.44 forms per region). All passed lhcheck (rc = 0). Tampered multipliers are rejected.

**Prediction deviation:** I predicted order 4 for z4o-k4-sum2 and got order 2. My prediction was wrong: charge 2 has order 2 in Z_4.

**Status:**
- Each refutation is **BEWIESEN** per instance (exact certificate, independently checked).
- That the gadget family is ALWAYS refuted by K = 12 regions is a **Vermutung**. It is supported empirically on 63 files with no counterexample.

**Consistency with BGIP Thm 13:** this is adaptive characteristic change. The proof system is PC over F_p with p equal to the group order, which BGIP excludes.

### Random positive 1-in-3 (no planted group), m/n = 0.9, K = 12

**Instance generator:** `src/bin/rand13.rs`.

**Data:**
- n = 60–150: 20 instances each, all UNSAT by DPLL.
- n = 300, 600, 1200: 20 instances each, unlabelled; refutations are certificates.

**Refutation rate:**

| n | refuted / 20 |
|---|---|
| 60 | 19 |
| 90 | 17 |
| 120 | 16 |
| 150 | 13 |
| 300 | 7 |
| 600 | 4 |
| 1200 | 2 |

- No satisfiable instance was ever refuted: 0 of 31 SAT controls, including m/n = 0.5.
- A sample of 4 refutations was certified with lhcheck (rc = 0).

**Prediction (b), "falls toward 0 from n ≈ 60": partly wrong.** The decay is slower than predicted, but monotone over 7 sizes.

**Generator bug found and fixed:** `seed | 1` duplicated seed pairs, and the first n = 30–90 counts were inflated by it. Only the data generated after the fix is used above.

**Interpretation (Hypothese, H0 = rate bounded away from 0):** fixed-K local hull plus Z_q linear algebra is a bounded-width + linear-algebra proof system, and on random instances with no affine template it does not refute in the limit. Expected from Atserias–Ochremiak / bounded-width theory (EXTERN, not re-read for this case).

- **Confidence ~0.7** that the rate tends to 0. Derivation: 7 points, monotone decrease, a consistent mechanism. The residual is the unknown dependence on K.
- **Next probe:** n = 1200 with K = 20, and 40 instances per size.

**P = NP is not established.**

## Mechanism of local algebraic hulls (owner directive "Algebraic Reconstruction and Universal Completeness", 2026-12-05)

### M1. The exact object: the regional lattice (BEWIESEN, elementary)

For a region R with exact-one model set M_R ⊆ {0,1}^{V_R}, define L_R := span_ℤ{(x,1) : x ∈ M_R} ⊆ ℤ^{V_R+1}.
- A form (c, r) is valid mod q on R ⇔ c·x ≡ r (mod q) for all x ∈ M_R ⇔ (c, −r)/q ∈ L_R^* (dual lattice).
- So lhull over all moduli decides exactly whether ∃ y ∈ ℤ^n with (y|_R, 1) ∈ L_R for every region R. This is the **affine integer relaxation (AIP) of the CSP whose constraints are the regions.**
- Moduli are *not* chosen. By the Smith normal form, a contradiction exists over ℤ_q iff q is a multiple of the order of the obstruction class in coker(A), where A is the global system. By the local–global principle for linear Diophantine systems (SNF: d_i | (Ub)_i), the integer system is solvable iff it is solvable over ℚ and modulo N for any N divisible by the largest invariant factor d_r.
- d_r divides any nonzero r×r minor Δ (Bareiss: poly bit length). So **N = Δ·lcm(local invariant factors) is computable from the instance.** Composite N needs Howell form over ℤ_N (Storjohann; no factoring). The implemented chain-ring CRT variant uses a fixed prime-power list, a ponytail simplification; the upgrade path is N from Δ.
- Z₄/Z₅/Z₈/Z₉ "appear" as the p-primary torsion of coker. On Tseitin gadgets this is the group order (z4o sum1 → order 4, sum2 → order 2 = the order of the charge in Z₄). On random instances: see M3.

### M2. Tree lemma (BEWIESEN by the proof below; Lean pending)

**Lemma T.** If the clause hypergraph of R is Berge-acyclic (every clause has 3 distinct variables), then L_R = {(y,t) ∈ ℤ^{V_R+1} : H_R y = t·𝟏}. So it is saturated and torsion-free, and every form valid mod any q is a ℤ_q-combination of the clause equations.

*Proof.* Induction on the number of clauses.
1. **Auxiliary fact:** in a Berge-acyclic exact-one system, every variable v and every value b admit a model with x_v = b. Proof: by the same leaf induction, since a leaf clause has two private variables.
2. **Base, one clause {a,b,c}:** (y,t) = y_a(e_a,1) + y_b(e_b,1) + y_c(e_c,1) whenever y_a + y_b + y_c = t.
3. **Step:** R = R' ∪ {C}, with C = {v,a,b} sharing at most the variable v with R'. A disjoint leaf gives a direct sum and is trivial.
   - Let (y,t) satisfy the equations. By induction, (y',t) = Σλ_x (x',1) with integer λ.
   - Extend every term with x'_v = 0 by e_a, and every term with x'_v = 1 by 0. This gives y_a = Σ_{x'_v=0} λ = t − y_v and y_b = 0.
   - By the auxiliary fact, some x'_0 ∈ M_{R'} has x'_{0,v} = 0. Then (x'_0, e_b, 1) − (x'_0, e_a, 1) = (0, e_b − e_a, 0) ∈ L_R. Adding y_b times this vector yields the required (y_a, y_b) with y_a + y_b = t − y_v. ∎

**Corollary T (structural obstruction).** If every region used by lhull_K is Berge-acyclic, then lhull_K refutes I ⇔ the clause system H y ≡ 𝟏 is inconsistent over some tested ℤ_q ⇔ lhull_1 refutes I. Equivalently, if the Berge girth of I exceeds the region diameter, the hull carries no Boolean information at all: y ∈ {0,1} enters only through cyclic regions.

**Corollary (indistinguishable pairs).** Two instances, one SAT and one UNSAT, both with girth larger than the regions and H y = 𝟏 solvable over ℤ, receive the same verdict ("no contradiction") from every lhull_K. So the missing information is the Boolean (non-affine) structure carried by cycles longer than the region.

**Lean T360 (2026-12-05).** `lean/T360_TreeLattice.lean`, sha256 `aaad5c1a…afca77`. The file was written by a subagent; Claude independently recompiled it: rc = 0, 0 errors, only two unused-simp lints.

Proved, with no `sorry` and standard axioms only:
- `base_case` — the clause lattice on Fin 3;
- `leaf_step` and `leaf_step_iff` — the exact inductive leaf step, L(S⁺) = {(y,t) ∈ L(S)} × {y_v + y_a + y_b = t};
- `leaf_sound` and `proj_mem`.

Not formalised:
- the induction over Berge-acyclic hypergraphs;
- the existence of a model with x_v = 0 (taken as a hypothesis).

Status of Lemma T: the leaf step is BEWIESEN in Lean; the full lemma is BEWIESEN on paper.

### M3. Random positive 1-in-3: what actually refutes (empirical evidence, n = 150, 20 DPLL-labelled UNSAT, m/n = 0.9)

| Decoder | Refuted |
|---|---|
| SAC+F2/F3 (`sacfast`) | 20/20 |
| lhull K=12 over ℤ_{8,9,5,7} | 13/20 |
| lhull K=1 (pure clause equations; Corollary T regime) | 7/20, all over Z₉. Instance 10: F₃ consistent, ℤ₉ inconsistent ⇒ invariant factor 9 of H |
| prime-only F₂/F₃ K=12 | 12/20; the Z₈ refutations are F₂ forms of cyclic regions |

**So, on random instances lhull is WEAKER than SAC.** The "Z₈/Z₉ contradictions" are linear 2-core effects of H y = 𝟏 (mod 3, mod 9) plus F₂ forms from short cycles. They are not hidden group structure.

**Threshold test (pre-registered).** Prediction: at m/n = 1.0, above the 2-core/XOR threshold ≈ 0.918, K=1 refutes almost all instances independent of n.
- Result: **20/20 at n = 150 and 20/20 at n = 600 (CONFIRMED, confidence ~0.85**; derived from 40/40 at two sizes against the H0 rate ≤ 0.5. Residual: the threshold value itself is EXTERN, not re-derived).
- This explains the decay at m/n = 0.9 (just below the threshold): the finite-size probability of an inconsistent core vanishes with n.

**SAC at m/n = 0.9:** 20/20 refuted at n = 300 and 600. My prediction "SAC decays" is **FALSIFIED** at these sizes.
- **Hypothesis:** a probe y = 1 zeroes about 6 variables and pushes the reduced XOR system over the core threshold, after which F₃ Gauss refutes.
- **Prediction:** SAC degrades near the SAT threshold (m/n 0.65–0.75). Being measured (`scratchpad/r13e/sac-threshold.out`).

**Result of the SAC-threshold test (2026-12-05).** 20 instances per cell, generated by `rand13 … nolabel` with the fixed seeds. Every instance was labelled independently by `lab13`, a new Rust DPLL in `checks/t316/src/bin/lab13.rs` that re-checks each SAT witness clause by clause. No labelling timed out (limit 30 s at n ≤ 300, 20 s at n = 600).

| n | m/n | DPLL UNSAT | SAC refuted | SAC failures (UNSAT, not refuted) |
|---|---|---|---|---|
| 150 | 0.65 / 0.70 / 0.75 | 10 / 18 / 20 | 10 / 18 / 20 | 0 / 0 / 0 |
| 300 | 0.65 / 0.70 / 0.75 | 16 / 18 / 20 | 14 / 17 / 20 | 2 / 1 / 0 |
| 600 | 0.65 / 0.70 / 0.75 | 15 / 20 / 20 | 2 / 9 / 13 | 13 / 11 / 7 |

Soundness: none of the 17 SAT instances at n ≤ 300 was refuted.
- SAC failure rate on UNSAT: 0/48 at n = 150, 3/54 at n = 300, 31/55 at n = 600.
- **The prediction is CONFIRMED** (confidence about 0.9: 31/55 failures at n = 600 against 0/48 at n = 150, with independent labels). Root SAC-1 + F₂/F₃ is **not complete** on random positive 1-in-3 near the SAT threshold, and its failure rate grows with n.
- This is WIDERLEGT for root SAC as a candidate complete decoder. DO-NOT-RE-ATTACK: "SAC-1 at the root decides random 1-in-3".

**Obstruction of the three n = 300 failures** (`r13-n300-m195-13`, `-m195-16`, `-m210-16`):
- `lhull` K=1 and K=12 over ℤ_{8,9,5,7} find no contradiction.
- The ranks at K=12 equal those at K=1: 195/195, Z₈ 197, and 210/211 respectively.
- So the regions of size 12 contribute nothing beyond the clause equations, as Corollary T predicts for Berge-acyclic regions. The integer system H y = t𝟏 is consistent modulo 8, 9, 5 and 7.

Status:
- **Observed:** the contradiction is invisible to (i) every bounded-radius algebraic hull, which equals the clause lattice when the radius is below the girth, and (ii) a single probe plus F₂/F₃.
- **Inferred, not yet checked:** that the regions are Berge-acyclic. The next check is a girth measurement around each variable of these three instances.
- **Not established:** plain DPLL refuted every one of these instances, but that is tree-like search and says nothing about polynomial time.
- **Consequence for the completeness question (M5):** random near-threshold UNSAT instances are a *natural* counterfamily for "SAC-1 + bounded-radius hulls", besides the Lichter–Pago template. Any complete mechanism must see contradictions of length Θ(log n) or more (the girth scale) through a non-local, non-linear-over-ℤ_N argument.


### M4. Counterfamily from the literature and the combined decoder

**Lichter–Pago** (ICALP 2025, arXiv 2407.09097; abstract, Section 1 and Section 3 read through a fetch agent; Section 5.1 not read verbatim; status EXTERN):
- ℤ-affine k-consistency, BLP+AIP, BA^k and CLAP fail for k ∈ o(n) on OR_T[ℤ₂-Tseitin, ℤ₃-Tseitin], a tractable Maltsev template. The width-k relaxation has a mod-2 solution and a mod-3 solution, hence an integral one.
- Universe A₁ ∪ A₂ ∪ {c₁,c₂}; S = A₁×{c₂} ∪ {c₁}×A₂.

**Reproduced on our encoding** (`checks/t316/src/bin/ortseit.rs`: a generic exact CSP → positive 1-in-3 encoder; 3-regular graphs, N=8; 583 variables and 525 clauses):
- Controls:
  - pure Z₂-Tseitin (odd charge): refuted, Z₈ order 2;
  - pure Z₃-Tseitin: refuted, Z₉ order 3;
  - even/zero charges: not refuted.
- OR_T(UNSAT, UNSAT): **not refuted by lhull_12**. The prediction was confirmed, consistent with Lichter–Pago.
- **Combined decoder, one probe:** FIX the c₁-indicator of one B₁ edge variable.
  - x = 1 (B₁ off): refuted over Z₉. x = 0: refuted over Z₈. So UNSAT is refuted.
  - SAT variants (one side satisfiable): exactly the satisfiable branch survives.
- **Mechanism:** a single literal collapses the OR (Lemma 3.1 structure). Probing + lhull is not simulated by any fixed AIP level, which answers whether structure recovery is genuinely stronger: **yes, strictly stronger than AIP_k for k ∈ o(n), on this family (BEWIESEN per instance by the runs; the general claim for OR_T follows from the collapse argument in the paper's Lemma 3.1 plus the Tseitin refutations).** **[Correction 2026-12-05, M8.2: not novel — Lichter–Pago Thm 5.8 already shows cohomological consistency (Singleton-AIP) solves OR_T.]**
- **Known families that remain hard (EXTERN, to read):**
  - Lichter–Pago Theorem 1.2: a non-Abelian coset-CSP over S₁₈ defeats all four algorithms for sublinear k. Abelian ℤ_q hulls see only the abelianisation; probing does not obviously collapse it.
  - Theorem 1.3: an NP-complete template defeats cohomological k-consistency for k ∈ o(n).
  - Ciardo–Živný: no constant level of the AIP/BA/SDA hierarchies solves c vs ℓ colouring.
  - These are the next falsification targets for the combined mechanism (non-Abelian Tseitin/coset encodings via `ortseit`'s generic encoder).

### M5. Completeness consequence (BEDINGT)

- lhull_K is a fixed AIP level. By Corollary T and the literature it is incomplete for every constant K.
- Every region with K clauses and c^K models costs 2^{Θ(K)}. So "K large enough" means K = Θ(n) on expanders, i.e. exponential (BEDINGT on degree/level lower bounds, EXTERN).
- The power of the combined decoder comes from **adaptive branching (probing) composed with lattice consistency**, not from region size. The open mechanism question is therefore whether a bounded number of probes plus lattice reconstruction (over abelian ℤ_N, and non-abelian coset structure) suffices. Probe depth d costs n^d, which is polynomial for constant d.

**P = NP is not established.**

### M6. BGIP gaps G1–G3 resolved

**G1 — BEWIESEN (exhaustive finite computation, reproducible).**
- Source: `checks/t316/src/bin/gcount.rs` (the gadget is copied verbatim from `zpgadget.rs`; the model enumerator is copied from lhull).
- Every Z₅ vertex gadget (8 sign patterns × 5 charges), including its constant gadget, has **exactly 1** full model per allowed edge triple: histogram {1: 1000}.
- So the auxiliaries are functions of the edge one-hot values, i.e. polynomials of bounded degree in at most 15 edge variables. The (d₁,d₂)-reducibility in BGIP Lemma 1 therefore holds with constant degrees.

**G3 — BEWIESEN (step accounting).** Each step of `sacfull` is a PC derivation over F₂ or F₃ of degree ≤ 4, from the axioms plus degree-1 literals:

| Step | Degree |
|---|---|
| integer unit propagation | 2 |
| RREF | linear combinations of the linear rows x+y+z−1 |
| row resolution on support ≤ 4 | ≤ 4 |

**SAC:** from a degree-d refutation of A ∪ {x−1} one obtains x = Σ x·q_i a_i modulo x²−x, a degree-(d+1) derivation of x. Derived literals are degree-1 axioms, so composition takes the *max* of degrees, not the sum. Hence the whole fixpoint stays at degree ≤ 5 **within each characteristic**.

**G2 — BEDINGT.** "No literal in the degree-d closure for d < εn/8" needs BGIP's characterisation of the degree-d closure of the Tseitin binomial ideal (Section 5 of the paper), which I have not read verbatim. The missing step is named: read BGIP Section 5; show that the closure is generated by constraints of sub-linear closed edge sets, and that a single edge value is unconstrained by those.

**Consequence of G1–G3** (conditional only on G2): the F₂/F₃-only decoder fails on Z₅-Tseitin expanders.
- Measured: sacfull timed out on z4o/zp5 Petersen and random expanders.
- The **combined decoder escapes**, because lhull adds characteristic 5 (PC over F₅, degree ≤ 3K+3). This is consistent with BGIP Theorem 13, which needs char ≠ p.
- **Mixed characteristics:** the single-characteristic simulation of SAC+lhull is invalid as a lower-bound transfer. Probe literals derived in one characteristic seed derivations in another. Concrete witness: OR_T(Z₂-Tseitin, Z₃-Tseitin), refuted with one probe (M4), although no fixed AIP level refutes it (Lichter–Pago).

### M7. Exact complexity of the combined decoder (BEWIESEN by accounting, as implemented; not formalised)

**Parameters:**

| Symbol | Meaning |
|---|---|
| n | variables |
| m | clauses |
| Δ | maximum occurrences of a variable |
| K | clauses per region |
| C | model cap |
| w ≤ 3K+1 | width of a region (variables + 1) |
| q | modulus |
| k | exponent with q = p^k |
| F ≤ m·w | number of forms |

**Cost per step:**

| Step | Cost |
|---|---|
| Region construction (BFS) | O(K·Δ) per region, O(m·K·Δ) total |
| Model enumeration (DPLL all-solutions with propagation) | ≤ 2^{3K} nodes per region. Constant for fixed K; **this is exponential in K** |
| Hull: Smith form over ℤ_q | O(C·w²) ring operations on O(log q)-bit numbers |
| Global Howell/chain-ring echelon | ≤ n pivots, each reduction O(n). Annihilator re-insertions ≤ k per pivot. Total O(F·n²·k) = O(m·K·n²·log q) |
| Provenance (certificate) | worst case O(F) per operation, so O(F²·n) = O(m²K²n) time and O(n·F) space |
| Certificate check (lhcheck) | O(F_cert · 2^{3K}) |
| Probing: SAC-1 fixpoint over lhull | ≤ 2n probes per round, ≤ n rounds, so O(n² · m·K·n²·log q) = **O(m·n⁴·K·log q) + n²·m·2^{O(K)}** |
| Probe depth d | multiplies by n^{d−1} |

**Bit lengths:**
- Fixed prime-power q: all arithmetic is in O(log q) bits; there is no coefficient growth, because every reduction is mod q.
- The unified modulus N = Δ_minor · lcm(local invariant factors) has O(r·log(r·‖A‖)) bits by Hadamard/Bareiss. Arithmetic is then polynomial: M(b) per operation.

**Total:** for fixed K, fixed probe depth d and fixed q, time is polynomial, O(m·n^{3+d}·K·log q + n^d·m·2^{O(K)}), and space is O(n² + n·F).

**The exponential dependence sits exactly in:** (i) K, through regional model enumeration; (ii) probe depth d (n^d). By M2 and M5, completeness on high-girth / expanding instances needs K = Θ(n) or unbounded d. That is the whole gap.

**Measured, not proven:** certificate size ≈ 0.44 forms per region (linear). This says nothing about generation time; the bound above is the proven one.

**P = NP is not established.**

## M8. Supplementary directive 2026-12-05: SAC counterexamples, OR_NPC, Random-CSP-II, link to B21

### M8.1 The three SAC counterexamples (empirical evidence plus certified UNSAT)

**Instances:** n=300 m/n=0.65 seeds 13 and 16; n=300 m/n=0.70 seed 16. All are in `scratchpad/r13e/`.

**Pipeline, all in Rust under `checks/t316/src/bin/`:** lab13 (independent DPLL), core13 (deletion MUS plus a pre-order refutation tree), treecheck (independent tree replay), sacd (nested SAC_d), las1 (Lasserre-1 by alternating projections). The sha256 prefixes are listed in the log line below this section.

**UNSAT certified.** treecheck reports "UNSAT CERTIFIED" for all 3 cores, and each core is a subset of its instance. DPLL tree depths are 8, 12 and 14.

**Common structure of the cores:**
- small minimal unsatisfiable subsets (MUS);
- H·y = 1 has full rank and is consistent over F₃ and ℚ, so there is no linear or modular contradiction;
- many degree-1 variables; Berge girth 2;
- SAC₁ fixes 0 variables, but SAC₂ refutes every core (under 0.2 s).
- Lasserre-1 is numerically feasible on core 1: dist(affine, PSD) = 6.6e-13.

**Pre-registered predictions against results:**

| Prediction (prior) | Result |
|---|---|
| SAC₂ refutes the 3 full n=300 instances (0.85) | CONFIRMED, 3/3 |
| SAC₂ refutes most of the 31 n=600 SAC₁ failures (0.5) | CONFIRMED and stronger than predicted: 31/31 |

Output: `scratchpad/r13e/sacd-full.out`. All 34 runs say "SAC_2 REFUTES", each in 0.0–0.2 s.

**Verdict (CONFIRMED, confidence 0.85):** the common obstruction is **probe depth**. It is not PSD-expressibility (Lasserre-1 is feasible), and it is not modular information (the linear system is consistent).
- Lasserre-1 on core 2: also FEASIBLE (dist 1.2e-12, λmin −2.2e-15). Core 3 is still running.
- Next probe: `las1 <core> 1500` (output in `cores/las1-23.out`).

**Item 4 answer:** these instances do NOT share the global obstruction of B21. B21 is consistent at every tested modulus and local PSD, and is refuted only by global (Fourier-mode) PSD. The SAC failures are refuted by depth-2 branching, with no positivity needed.

**What does NOT follow:** none of this shows that SAC_d with constant d decides random 1-in-3. Chan–Ng (ECCC TR25-026, Thm 6.24; EXTERN, read via the notes in `literature/LP-RCSP2-notes-2026-12-05.md`) prove Ω(n)-level k-consistency lower bounds for null-constraining random CSPs, and positive 1-in-3 is null-constraining.
- Vermutung (not proven here): SAC_d is simulated by O(d)-consistency plus branching.
- Hypothesis H-SACd: at fixed d, the share of DPLL-UNSAT random instances that SAC_d fails on grows with n near threshold, as it did for d=1 (failure counts 0/48, 3/54, 31/55).
- H0: for each fixed d it stays bounded.
- Next probe: SAC₂ at n = 1200 and 2400, m/n ∈ {0.65, 0.70}, with lab13 labels.

DO-NOT-RE-ATTACK: "SAC-1 at the root decides random 1-in-3" (WIDERLEGT, M3). Constant-depth SAC is only a candidate; it is not a decider.

### M8.2 Lichter–Pago Theorem 5.9 (OR_NPC): source versus our contribution

**ZITAT** (arXiv 2407.09097 v3, §3.2, §5.4, Thm 5.9; text read first-hand). Ó Conghaile's cohomological k-consistency maintains H(X) and runs k-consistency. In step 2(b) it removes f ∈ H(X) when L^{k,A}_{ℤ-aff}(B,H) has **no solution with x_{X,f}=1 and x_{X,f'}=0** for the other f' ∈ H(X).

The Theorem 5.9 instance is B = OR[C^{λ}_{ℤ₂}, C^{λ}_{ℤ₃}], a Tseitin system on a c-closed 3-regular expander with S^B complete. Its stable family is the robustly consistent maps into A₁ and A₂ only, never into c₁ or c₂. Witness solutions come from Lemma 3.17 plus Corollary 4.13:
- a 2-solution in which B₁ is genuine and B₂ is wildcarded into c₂;
- a 3-solution in which the roles are reversed;
- an integral solution obtained as the Bézout combination of the two.

**Resolution of our earlier tension (BEWIESEN, elementary, from the definitions above).** Step 2(b) fixes f only *inside the affine system*. That means x_{b₁,c₁}=1 and x_{b₁,a}=0, but x_{b₁,a} = Σ_y x_{(a,y)} still allows x_{(a,c₂)}=1 and x_{(a,a₂)}=−1. The exclusion "(c₁,c₂) is forbidden" therefore does **not** propagate to the B₂ marginals. A domain restriction, as in SAC (set H({b₁}) = {c₁} and then run k-consistency), does propagate it.

**Proposition P-NPC (BEDINGT on Lichter–Pago Thm 1.2(1), EXTERN: ℤ-affine k-consistency with k ≥ 3 solves abelian coset-CSPs).** Define singleton-restricted cohomological consistency as follows:
- for each b ∈ B and a ∈ A, restrict H({b}) := {a};
- run k-consistency followed by ℤ-affine k-consistency;
- remove a from b's domain if the result is infeasible;
- iterate to a fixpoint.

This procedure rejects the Theorem 5.9 family for every size n, in polynomially many calls.

*Proof.*
1. Restrict b₁ ∈ B₁ to c₁. Because S^B ⊇ {b₁}×B₂ and (c₁,c₂) ∉ S^A, arc consistency removes c₂ from every b₂ ∈ B₂.
2. B₂ is then an instance of CSP(ℤ₃^{[3]}). Its relations R^{A₂} ∪ {c₂}^{ar} ∪ … lose every tuple containing c₂, which leaves the UNSAT ℤ₃-Tseitin system.
3. Any ℤ-affine solution for B restricts to one for B₂ (restriction to subsets X ⊆ B₂, as in Lemma 3.13). By Thm 1.2(1) none exists, so c₁ is removed from b₁.
4. After |B₁| probes, no B₁ vertex can take c₁, and B₁ is the UNSAT ℤ₂-Tseitin system. The same argument then rejects it.

Cost: |B₁|·|A| restrictions, each a polynomial ℤ-affine solve. ∎

**Scope (important):**
1. Our probe+lhull success on OR_T is NOT novel; it is Lichter–Pago Theorem 5.8 (M4 is corrected accordingly).
2. P-NPC holds for the Theorem 5.9 instance family, i.e. the entire asymptotic family used there. It says nothing about the template OR_NPC[ℤ₂,ℤ₃], which is NP-complete (Lichter–Pago Lemmas 3.18 and 3.19). A polynomial algorithm for every OR_NPC instance would imply P = NP, which is neither assumed nor claimed.
3. Novelty: provenance partition = *ungesucht*. The phrase "Singleton-AIP" is cited as [35] in Lichter–Pago, and domain-restricted variants may be known. No novelty claim is made.

**Hypothesis H-NPC-depth.** Nesting gives a family that needs restriction depth d: OR_NPC[OR_NPC[…],OR_NPC[…]] at depth d, using Tseitin instances over pairwise coprime moduli. For one fixed template, gadget composition through the NP-completeness reduction should yield instances of OR_NPC[ℤ₂,ℤ₃] that need unbounded depth.
- H0: some constant depth suffices for every instance of the fixed template.
- Next probe: build depth-2 nesting with ortseit's generic encoder, then measure the minimal SAC_d.

**Common structural obstruction (items 1 and 2 jointly; Vermutung):** depth of case distinction. One level of domain restriction collapses one OR, and d nested ORs need n^d. The SAC counterexamples (depth 2) and OR_NPC (depth 1, nesting d) are both instances of this. The B21 obstruction is orthogonal to it: global archimedean positivity at probe depth 0.

### M8.3 Chan–Ng, "How Random CSPs Fool Hierarchies II" (ECCC TR25-026; EXTERN via the notes file) against our operators

| Our operator | Closest hierarchy in Chan–Ng | Lower bound applicable to positive 1-in-3? |
|---|---|---|
| SAC_d / k-consistency | k-consistency, Thm 6.24 (null-constraining) | **Yes**: Ω(n) levels with uniformly positive probability. So constant-depth probing cannot be complete on random instances *if* SAC_d ⊆ O(d)-consistency (Vermutung, see M8.1). |
| lhull over ℤ_q (AIP-like) | AIP, Thm 7.18 (null-constraining **and lax**) | Not directly: positive 1-in-3 is not lax. Open. |
| Cohomological / probe+AIP | Cor 8.7 | Needs the hypotheses of Cor 8.7; check whether they hold for 1-in-3 (OFFEN). |
| BLP+AIP combined | Thm 8.8 (pairwise uniform and lax) | No: 1-in-3 is not pairwise uniform. |
| PSD / Lasserre (B21 operator) | none in Chan–Ng | No statement. Other SOS lower bounds (Grigoriev, Schoenebeck: linear-degree SOS for random 3-XOR) are EXTERN and would need a check for 1-in-3. |

Per the directive, we do NOT infer that combining incomplete operators gives a complete algorithm. The table only records which known lower bounds already exclude which components at constant level.

### M8.4 Explicit operator preserving identities and global compatibility (definition plus status)

**Operator Ω_d.** Fixpoint of three steps over the instance's lifted moment variables, degree 2 on Lmax-bags:
- (i) equalities over every tested ℤ_q, kept as Howell forms with witnesses (identities);
- (ii) the global PSD condition, decomposed by Fourier mode where a symmetry group acts (archimedean compatibility, G3′);
- (iii) domain restriction to depth d.

**Correctness (soundness):** BEWIESEN by composition. Every step is valid on every model.

**Status by obstruction class:**
- **Refutes:** B21 (step ii); the SAC counterexamples (step iii, d = 2); the Theorem 5.9 family (steps i + iii, d = 1).
- **Completeness:** NOT established.
- **Complexity:** n^{d}·SDP. SDP feasibility is not known to be in P exactly (EXTERN, Ramana).

H-NPC-depth and Chan–Ng Thm 6.24 are the named threats to any constant d.

**Reconstruction direction (item 6):**
- Steps (i) and (iii) yield SAT certificates by self-reduction: fix a literal, re-run, keep it if not refuted. This is polynomial overhead n·T(Ω_d).
- It is correct only if Ω_d never fails to refute an UNSAT restriction, which is exactly the completeness gap. So reconstruction inherits the same open obligation.
- Step (ii)'s PSD witness gives no assignment (rounding is open).
- Source sha256 prefixes (2026-12-05): lab13.rs f264945a6cb982e8, core13.rs ae0674491936fe31, treecheck.rs 4a46c97d6720513f, las1.rs e73adb497979abba, sacd.rs c98f620783c8a67e.

### M8.5 Empirical check of P-NPC on our encoding (in progress; numbers are evidence only)

**Instance:** npc6 = `ortseit 6 7 1 1 npc` (4815 variables, 4122 clauses). The probe is var 7, the c₁-indicator of b₁[0]. Pre-registered predictions: FIX 7=1 → refuted (0.75); FIX 7=0 → not refuted (0.8). Soundness control npc6-ctrl2 (`ortseit 6 7 1 0 npc`, where the x₇=1 branch is SAT) → must not be refuted.

**Run outcomes:**
1. lhull₁₂, stride 7, F-primes only: all branches "no contradiction". **Protocol error, not a test:** the ℤ₈/ℤ₉ rings were not passed.
2. Same with rings 8,9: still "no contradiction". FIX only filters regions that contain the probed variable, so the B₂ hulls keep the c₂ wildcard models. This is the encoding-level twin of the affine cancellation in M8.2.
3. Added `FIXPROP=1` to `checks/t316/src/bin/lhull.rs` (global exact-one unit propagation of the fixed literals; sound on the branch). x₇=1 propagates to 1198 literals and is still not refuted at stride 7.
   - **Control:** pure ℤ₃-Tseitin (`ortseit 6 7 1 1 z3`) is NOT refuted at stride 7, but IS refuted at stride 1 (ℤ₉, order 3; also at N=8).
   - So runs 1–3 had insufficient region coverage and are **void**.
4. Stride-1 runs (npc6 x₇=1, npc6 x₇=0, the control, no-fix baseline) were **killed by the host memory-pressure reaper** before they produced output. The host had 23 of 29 GB in use, mostly by other processes.

**Status:** P-NPC remains BEDINGT (the hand proof in M8.2). Its encoding-level confirmation is OFFEN. Next probe, to run when memory allows:

`FIXPROP=1 FIX=7=1 lhull npc6.cnf 12 1 8,9`, plus the 7=0 and ctrl2 counterparts.

Lesson: use region stride 1 whenever a Tseitin hull must be complete. Stride 7 is a sampling setting.
