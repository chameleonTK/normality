# 14 · Computational experiments

[Home](../README.md) · [Wiki guide](README.md) · [Agent tasks](../research/AGENT-TODO.md)

**Reproducible finite-control suite available.** The 512-digit experiment and exact-arithmetic code are described in [RQ-11](../research/notes/RQ-11-experiments.md). The results are finite diagnostics, not limiting evidence.

A computational laboratory should reproduce known behavior before exploring unknown constants. Use digits from exact integer arithmetic or certified arbitrary-precision intervals. Iterating a base map using floating-point numbers is not a faithful long-orbit computation: rounding errors grow exponentially, and binary floats eventually map to zero under T_2.

## Existing local run

The [standard-library generator](../research/experiments/rq11_exact.py) and [saved 512-digit results](../research/experiments/rq11-results-512.json) cover seven controls: the first six known examples in the table below, with Stoneham tested in both bases. From the repository root, reproduce into a separate local file with:

```sh
python3 research/experiments/rq11_exact.py --digits 512 --output /tmp/normality-rq11-results-512.json
```

The saved suite reports overlapping counts for $k=1,2,3$, total variation, block entropy per symbol, a prefix-quantized orbit star discrepancy, initial digits and full-prefix SHA-256 values. It uses exact rational intervals to certify the Liouville and Stoneham digit prefixes. Floating point is used for metrics after digit generation. It does not compute every metric proposed below or test $\pi$, $e$ or $\sqrt2$.

Its word counts use only complete windows inside the available digits, so their denominator is $D-k+1$ for a digit prefix of length $D\ge k$. The wiki's theoretical $C_w(N)$ instead counts $N$ starts of an infinite stream. Compare the two only with the explicit boundary convention; for fixed $k$ the difference is bounded. The reported orbit discrepancy belongs to quantized finite points, not the exact infinite orbit. [Certification, checksums and limitations](../research/notes/RQ-11-experiments.md)

## Controls

| Sequence | Expected mathematical status |
|---|---|
| Rational 1/3 | Non-normal |
| 0.0123456789 repeating | Simply normal decimal only |
| Liouville constant | Not simply normal decimal |
| Champernowne | Normal in construction base |
| Concatenated primes | Normal in construction base |
| Stoneham α₂,₃ | Binary normal, base-6 non-normal |
| Seeded PRNG | Finite statistical comparison; not a proven infinite normal sequence |
| π, e, √2 | Unknown normality |

## Metrics

Compute overlapping k-word counts, total variation, KL divergence, block entropy, conditional entropy, autocorrelation, number of distinct words, Weyl means and discrepancy. For N starting positions there are $b^k$ possible words, with expected N/$b^k$ observations under uniform i.i.d. digits. This expected count is a rough sample-scale heuristic, not a power calculation. Overlapping indicators are dependent; naive chi-square p-values may be invalid. Use appropriate dependence-aware analysis, pre-specify tests, and report multiple-comparison adjustments where relevant.

For sorted orbit values $u_{(1)}\le\cdots\le u_{(N)}$, star discrepancy is $\max_i\{i/N-u_{(i)},u_{(i)}-(i-1)/N\}$. If using truncated digits to approximate orbit values, bound truncation error and report how it affects discrepancy or Weyl sums.

## Reproducibility

Store base, digit range, exact generation algorithm, precision or certification method, sample size, seed (if relevant), software version, data checksum, metrics, and limitations. Record results for many prefix lengths and several fixed k values. Never select only endpoints where the sequence looks uniform. See [experiment template](../templates/EXPERIMENT.md).

## Published empirical studies and disproof witnesses

R29 tests approximately four trillion hexadecimal digits of $\pi$; R57 reports finite decimal word counts; R58 uses a large finite digit dataset as Monte Carlo input; R59 studies Bayesian evidence accumulation for selected constants. These answer finite statistical questions. Their sample sizes, diagnostics and interpretations are separate from a proof of limiting frequencies. [Source descriptions and access](../library/REFERENCES.md)

A normality disproof needs a fixed word, a fixed positive error and violations at arbitrarily large cutoffs. One biased finite prefix does not suffice. The [FND-15 text audit](../research/notes/FND-15-disproving-normality-audit.md) proves the logical witness; the research formalization obligation EMP-03 remains separate in the [roadmap tasks](../research/notes/RQ-14-parallel-todos.md).

Sources: [R05, R14, R29, R57–R59](../library/REFERENCES.md).
