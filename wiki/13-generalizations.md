# 13 · Measure, topology and generalized normality

[Home](../README.md) · [Wiki guide](README.md) · [Borel](03-borel.md)

**Established statements; proofs are sketches.**

Normal numbers have full Lebesgue measure but form a meagre set in the Baire-category sense. For any finite prefix and any desired length threshold, a sufficiently long zero extension forces a prefix with zero frequency close to 1; an analogous extension with another symbol makes it close to 0. Intersect the corresponding open dense sets (working first in the digit shift and ignoring ambiguous radix endpoints) to obtain generic topological nonconvergence. The non-normal set is dense, comeagre and has Hausdorff dimension 1. Absolutely normal numbers are also dense and have Hausdorff dimension 1 because they have full Lebesgue measure.

For binary sequences with limiting 1-frequency p, the Hausdorff dimension is $-p\log_2p-(1-p)\log_2(1-p)$. Taking p arbitrarily near 1/2 but unequal shows the full dimension of the non-normal set. This is a standard dimension formula, not reconstructed here.

The absolutely normal set is $\boldsymbol\Pi^0_3$-complete (Becher–Heiber–Slaman, 2014): its logical description has a countable ∀∃∀ convergence pattern, and the completeness result shows this complexity cannot be lowered in the Borel hierarchy. The completeness direction is nontrivial.

## Sparse Cantor sets: a source-checked base distinction

Becher–Lew Deveali's 2026 preprint (R42, Theorems 1–3) studies binary expansions supported on a density-zero set of positions satisfying an additional local growth condition. Under those hypotheses it gives uncountably many points normal simultaneously in every odd integer base, although their binary digit-1 density is zero. Density zero alone is not the full hypothesis. The exact condition, algorithmic qualifications and finite-even-base nonnormality result are transcribed in the [RQ-00 source audit](../research/notes/RQ-00-literature-audit.md). This source-checked result is not a local formalization, and its positive base conclusion must not be broadened to every base multiplicatively independent of 2.

[T25](../research/notes/T25-source-map.md) verifies joint absolute and continued-fraction normality. [T21](../research/notes/T21-source-map.md) verifies that almost every point of the fair middle-thirds Cantor measure is normal simultaneously in all integer bases multiplicatively independent of three. T24 (Borel hierarchy) retains an outstanding hardness proof. The [ledger](../research/THEOREM-LEDGER.md) separates those source statements from the verified finite combinatorics and integer-base criteria.

## Generalizations

| Variant | Description |
|---|---|
| Continued-fraction normality | Block frequencies given by Gauss measure rather than uniform digits |
| β-normality | Normality for noninteger β-expansions, typically with the relevant invariant measure |
| Cantor-series normality | Expansions with changing integer radices q_n; ratio and distribution normality can differ |
| Strong normality | Adds fluctuation conditions such as laws of the iterated logarithm |
| Joint normality | Digit tuples satisfy appropriate product-frequency conditions |
| Relative normality | Distribution properties conditional on another sequence; definition depends on framework |

For continued fractions $x=[0;a_1,a_2,\ldots]$, the typical single-coefficient frequency for positive integer k is $\log_2((k+1)^2/[k(k+2)])$. Full continued-fraction normality requires all finite coefficient blocks with the Gauss measure, not products of independent one-digit probabilities. A simultaneous absolutely normal and continued-fraction normal construction exists (R20).

Sources: [R02, R13, R19–R20, R42, R67](../library/REFERENCES.md). Generalizations beyond these sources require a dedicated literature pass before exact theorem claims are added.
