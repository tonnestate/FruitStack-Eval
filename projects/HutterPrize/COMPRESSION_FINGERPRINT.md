# Compression Fingerprint — V0.1

**Status:** Implemented descriptive metrics and initial selection heuristic; uncalibrated, not experimentally validated. This is a method-selection tool, not a new definition of the research objective.

## Measurements

Let n be the number of bytes, p(b) the empirical marginal distribution and p(a,b) the distribution over adjacent pairs. Compute H0 = -sum p(b) log2 p(b) exactly from byte counts; H1 = H(A,B)-H(A) from the n-1 transitions. The context gain is H(B)-H(B|A), with both terms estimated on the same transition population. These are plug-in estimates, not proven lower bounds for an individual file.

The independent-byte collision reference is c=sum p(b)^2. Measure adjacent equality and longest run exactly. For lag d in {1,2,3,4,8,16,32,64,128,256}, estimate the fraction of equal bytes at distance d. Max positive excess over c for d>1 is a simple periodicity proxy, not a proof of a periodic model. For k=4 and 8 measure 1-distinct_windows/observed_windows using exact packed window keys. For large inputs, windows and lag pairs use evenly spaced deterministic samples of at most 262144 positions per metric. Sampling stride can alias periodic patterns; sample counts are returned. The metrics include no claim of hierarchy detection: repeated k-grams are only a short-range repetition proxy. ASCII and markup-byte fractions are descriptive, not language or XML classifiers.

## Selection

Use dimensionless scores in [0,1] for marginal skew, context gain, excess adjacent matches, lag excess and repeated windows. Equal-weight means for hybrid codecs are initial engineering choices, not learned weights or scientific thresholds. The mapping only orders an explicitly supplied candidate list; no codec is excluded. No assumption is made that every stage must shrink. In particular high entropy is not a proof that further compression is impossible.

## Pair experiment

For first codec A, obtain Y=A(X) and measure its fingerprint, rank the requested second codecs using Y, then execute the user-specified number of candidates. For B compare framed A(X), framed B(X) and framed B(A(X)). Define G=min(S_A,S_B)-S_AB. These sizes count chain framing, not executable or model costs separately. Positive G means the pair beats both singles only in this experimental size convention. Check the existing codec adapters' inverses and report failures, rather than redefining the project's general reconstruction contract. Record fingerprints of X, Y and each resulting payload.

Run:
```sh
cd projects/HutterPrize/chain-lab
cargo run --release -- fingerprint input.bin
cargo run --release -- probe-pairs input.bin lzma zoo-ppmd8,zoo-zpaq,zoo-bsc,zstd,range 5 100000000
```

With a full candidate budget this is an ordered pair experiment for one chosen first codec. With a smaller budget it is a heuristic shortlist, not an exhaustive comparison. To test predictive value, use complete pair matrices on development inputs, then evaluate held-out inputs using top-k hit rate, best-size regret and runtime relative to exhaustive search. Learn thresholds only from development measurements. No measurements or claims of predictive validity have yet been established. Hierarchical grammar metrics and semantic descriptors remain open.
