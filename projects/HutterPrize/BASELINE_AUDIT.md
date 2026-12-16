# Hutter Prize — Baseline audit
Date: 2026-12-16. Companion to TARGET_CONDITIONS.md. Public-source research only; no proprietary implementations or model weights disclosed.

## 1. Reference hierarchy
- Official awarded record: fx2-cmix-T, 100,424,672 B.
- Pending cmix-neif 1.0: 95,914,051 B; cmix-neif-beehive: 94,705,591 B; cmix-neif 2.0: 93,388,956 B. Benchmark records passing tests, not awards.
- Pending Brainfreeze, submitted Dec 8: 92,377,889 B = 88,866,386 B archive + 3,511,503 B compressor. Author reports bit-exact roundtrip, 51.84 h compression / 52.28 h decompression, 9.69 GiB peak RSS, Geekbench 5 single core 1292. Limit = 70000/1292 = 54.1796 h. Jury acceptance remains pending; GB/GiB convention should be confirmed.
- Eternal-sunshine 1.0, submitted Dec 13, 87,959,096 B: explicitly ineligible (GPU, RAM and time). Do not use as a prize reference. Its reported runtime and memory exceed the rules; full end-to-end decode timing not measured.
- Minimum 1% improvement for a prize; 2% for EUR 10,000. EUR 250,000 corresponds to halving the recognized record, not a mandatory target.

## 2. Quantitative budget
Let L=92,377,889 be the conditional future record. For prize p, S_max=floor(L*(1-p/500000)).
- EUR 5,000: 91,454,110 B.
- EUR 10,000: 90,530,331 B.
- EUR 50,000: 83,140,100 B.
- EUR 250,000: 46,188,944 B.
The 10k target requires 1,847,558 B saved against Brainfreeze, or 0.014780464 bits per original input byte, including code. At exactly 50 h the throughput requirement for each full pass is 5,555.56 input bytes/s. Actual resource bound is machine-dependent.

## 3. What the strongest pending baseline already does
Public Brainfreeze repository documents: reversible Wikipedia preprocessing; PPMd and classical bit-context models; small quantized transformer; semantic retrieval caches; adaptive prediction mixer and range coding; compressed weight representation and machine-code packer. Its 100M teacher and training pipeline used GPUs, unlike its competition runtime. Do not equate offline training with the one-core runtime or assume a GPU-trained baseline can be retrained locally.

Brainfreeze vs neif 2.0: total saving 1,011,067 B; compressor saving 531,061 B; archive saving 480,006 B. Packed weights decreased from 3,744,629 to 3,223,848 B. The weights appear in both executables in this packaging. Reducing one copy by 520,781 B accounts for 1,041,562 B of gross score saving; other changes net +30,495 B. The model container is a substantial cost, not negligible overhead.

## 4. Measurement framework (no new proprietary method)
For a deterministic predictor q_t(x_t | x_<t), ideal data cost in bits is H_q=-sum_t log2(q_t(x_t | x_<t)); the actual integer range-coded stream plus headers is the relevant measured quantity. Let A be archive size, C compressor size and O counted options. A candidate is better iff delta S=delta A+delta C+delta O<0, subject to all resource and losslessness gates. For a weight payload W embedded in both executables, delta S=2 delta W+delta R, where R is all remaining scored bytes. At unchanged R, the EUR 10k target would require W<=2,300,069 B (saving 923,779 B per copy, approximately 28.65%). This is a conditional calculation, not an achievable result claim. Separate changes in model prediction, payload bytes and executable size; do not infer savings from parameter count alone.

## 5. Execution and stop criteria
1. Freeze public reference revisions, license notices, hashes, compiler/build settings, reference data and hardware. Reproduce the baseline independently before claiming a competitive gain. The original implementation is an external reference only; new project implementation in Rust.
2. Use a short deterministic sample solely for correctness and initial cost screening. Measure exact stream bytes, code/model cost, encoding/decoding throughput, peak memory and roundtrip. No sample extrapolation as record evidence.
3. Isolate components: reversible transform, predictor, entropy coder, model packaging and runtime. Compare one change at a time with the same input and build settings. Reject changes with no net score benefit or without an identified resource-budget path.
4. Escalate only candidates with measured net benefit to larger samples and then full enwik9. Final pass: byte-exact decode, independent resource and isolation measurements, exact score and license review.
5. No paid cloud, no CI, no subagents. Do not publish private research code in public FruitStack-Eval without explicit authorization. Rust source-zip eligibility must be clarified if that scoring option is needed.

## 6. Open status
No baseline reproduction, full corpus download, private implementation transfer, or own compression measurement has been completed in this audit. No record or payout claimed. The repository currently documents research conditions only.

Sources checked 2026-12-16:
- https://www.hutter1.net/prize/
- https://www.hutter1.net/prize/hrules.htm
- https://mattmahoney.net/dc/text.html
- https://github.com/RileyLeff/cmix-neif-brainfreeze
- https://github.com/marwoelk/cmix-neif-2.0
