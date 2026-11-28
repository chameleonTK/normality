# 14 · Computational experiments

[Home](../README.md) · [Agent tasks](../research/AGENT-TODO.md)

**Methodology proposal; no experiments executed in this release.**

A computational laboratory should reproduce known behavior before exploring unknown constants. Use digits from exact integer arithmetic or certified arbitrary-precision intervals. Iterating a base map using floating-point numbers is not a faithful long-orbit computation: rounding errors grow exponentially, and binary floats eventually map to zero under T_2.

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

Sources: [R05, R14, R29](../library/REFERENCES.md).
