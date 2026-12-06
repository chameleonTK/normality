# Proof/source record — FND-13 absolute normality

- **Date/status:** 6 December 2026; definition **source-checked**, rational examples and logical scope **verified here**. No existence/construction theorem, metric transfer or novelty claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-13-absolute-normality.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-13-absolute-normality.md), independently authored in separate recorded passes. Prerequisite FND-11 complete.
- **Definition:** a fixed real $x$ is absolutely normal if, for every integer $b\ge2$, its canonical fractional digits are normal in that base. Equivalently use the all-starts word limits $C_{b,w,x}(N)/N\to b^{-k}$ for every fixed $b,k,w$. Thresholds may depend on these fixed parameters, $x$ and tolerance; no uniform all-base rate is included.

## Sources read and limits

1. **Émile Borel (1909), “Les probabilités dénombrables et leurs applications arithmétiques,” §13, printed p. 261 / PDF p. 15**, R04: [local complete scan](../../library/Borel%20%281909%29.pdf) · [DOI](https://doi.org/10.1007/BF03019651). Relevant page extracted, rendered and visually read on 6 December 2026. It names all-base normality. Its nearby probability-one assertion and comments about effective constructions in 1909 are not adopted as proved/current statements in these introductory articles.
2. **Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_, Definition 5.1, printed p. 102 / PDF p. 120**, R02: [existing full local text](../../library/Bugeaud%20%282012%29.pdf) · [public exact page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=120). Read the relevant passage: it explicitly restricts bases to integers at least two. No later construction or cross-base result is imported.

Consulted local Borel/RQ-01 context and FA-03/FA-05 safeguards. No new reference/download, inaccessible needed source, external report or Lean result was needed. The source definition is established; this task does not update any theorem-ledger status.

## Exact examples

English uses one third. Its binary expansion has ones at positive even positions, since the first $M$ weighted terms sum to $(1-4^{-M})/3$ and hence tend to $1/3$. The stream is the already proved simply normal alternating control but has no `00`, so fails full binary normality. In base three the canonical expansion is `0.1000…`; zeros number $N-1$ at every $N\ge1$, giving zero proportion tending to one rather than $1/3$. The alternative `0.0222…₃` is correctly excluded by the convention.

Thai uses one half. Its canonical binary expansion `0.1000…` fails simple normality by the same zero-tail count. The first $M$ terms of the ternary all-one expansion sum to $(1-3^{-M})/2$ and tend to $1/2$. This expansion is canonical because one is not the maximal ternary digit two. Its one proportion is always one, not $1/3$.

Both examples show separate expansions/targets of the same value. **Neither** is claimed as a number fully normal in one base and nonnormal in another. Failure in any one base suffices to exclude absolute normality by elementary universal-quantifier logic.

## Checkpoints and controls

- English: proving selected base cases does not by itself fill the remaining obligations; a separately justified transfer or general argument may do so. Bases 2–100 are 99 bases, not all integer bases. No assertion that every finite base list is mathematically incapable of any implication under further theorems is made.
- Thai: a **proved limiting** frequency zero for base-five `00` contradicts target $5^{-2}=1/25$, excluding normality there and thus absolute normality. Finite absence alone is explicitly insufficient.
- Exact Fraction controls passed for both geometric identities at $M=1,\ldots,100$, zero-tail proportions and missing-word checks through 1,000 cutoffs, base-dependent targets and checkpoint arithmetic. The written formulas/logic supply the general conclusions.
- Constructing a base-dependent $x_b$ for each base is distinguished from producing one $x$ that works in every base. No illicit exchange of the number's existence and base quantifiers.
- Sparse-zero, Champernowne or Stoneham examples would require their own established base-specific theorems; none is silently used. No normality claim for π or other specified constant follows from this definition.

## Review and artifacts

- [x] Same real across all integer bases, separate canonical expansions and alphabets.
- [x] Fixed base/word before each cutoff limit; no uniform rate assumed.
- [x] Geometric partial sums justified; exact endpoint/canonical controls included.
- [x] No full-normality separation, existence or metric claim inferred from the examples.
- [x] Separate languages have equivalent definition/scope with independent worked values/checkpoints.
- Separate findings: [continuation review](LEARN-foundations-next-review.md), a review aid rather than expert scrutiny or formal verification.

Unpublished drafts passed date/math/XML and byte-identical bilingual SVG checks. The shared `absolute-normality` base-row diagram and distinct pose were rasterized/visually inspected at 1280×640. The diagram lists targets rather than observed data. This is illustration-only QA; browser/mobile/MathJax visual acceptance remains unverified under the existing host limitation. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) when the pair passes its gate. No research or Lean status changed.
