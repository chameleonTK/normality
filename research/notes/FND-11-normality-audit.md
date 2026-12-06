# Proof/source record — FND-11 normality in one fixed base

- **Date/status:** 6 December 2026; standard characterization **source-checked**, finite counts and missing-word controls **verified here**. No normal construction, new theorem or pointwise constant claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-11-normality.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-11-normality.md), independently authored in separate recorded passes. Prerequisites FND-05, FND-07 and FND-10 complete.
- **Definition used:** fix integer $b\ge2$ and the specified digit stream. For every integer $k\ge1$ and word $w\in\{0,\ldots,b-1\}^k$, let $C_w(N)$ count matches at one-based starts $1\le j\le N$. Normality requires $C_w(N)/N\to b^{-k}$ at positive integer cutoffs, with $k,w$ fixed before the limit. For a real number use its canonical fractional expansion.

## Sources and attribution scope

Read **Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_, Theorem 4.5, printed p. 82 / PDF p. 100**, and the block-count definition printed p. 78 / PDF p. 96, R02/R34: [local full text](../../library/Bugeaud%20%282012%29.pdf) · [exact public theorem page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100). The theorem states the fixed-base, all-fixed-block characterization. Its equivalence with Borel's shifted-base historical definition is **source-checked at the statement**, not reconstructed or newly verified in this introductory post. The local complete PDF opens and relevant text was extracted/read on 6 December 2026.

Read **Niven & Zuckerman (1951), “On the definition of normal numbers,” §1, equation (2), printed p. 103 / PDF p. 2**, R48: [existing full local scan](../../library/ON%20THE%20DEFINITION%20OF%20NORMAL%20NUMBERS.pdf) · [DOI](https://doi.org/10.2140/pjm.1951.1.103). This supplies the primary-source block-frequency formulation and its historical-equivalence context. The paper's alignment proof is not reproduced here. No new reference/download or unresolved source-access gap.

Local [RQ-01 conventions](RQ-01-proof-reconstructions.md#conventions), [RQ-08 scope](RQ-08-simple-normality.md), [external audit](RQ-15-external-audit.md) and the entire [failed-approach registry](../FAILED-APPROACHES.md) were read. No platform assertion, proof badge, mutable external source or unbuilt Lean dependency is used. FA-01/03/04/09/10 remain relevant safeguards; no research proof obligation is closed by this editorial definition.

## Counting and endpoint checks

The articles use all starts, allowing a length-$k$ word at start $N$ to end at $N+k-1$. Bugeaud's displayed count uses contained windows. Their count difference lies between zero and $k-1$; divided by $N$ it vanishes for each fixed $k$, as independently proved in FND-06. Thus the standard source criterion gives the same limiting condition under the chosen convention. The finite counts themselves are not equated.

For any fixed $k$, each start produces exactly one of the $b^k$ possible words. Hence all their all-starts counts sum to $N$. The target $b^{-k}$ is the uniform share specified by normality, not an assumed probabilistic model.

- English worked prefix `001101`, $N=5,k=2$: windows `00,01,11,10,01`. Counts are respectively 1, 2, 1, 1 for `00,01,10,11`; ratios sum to one. Checkpoint `10` has count one, ratio $1/5$, differing from target $1/4$ without constituting an infinite-limit failure.
- Thai worked prefix `012012`, $N=5,k=2$: windows `01,12,20,01,12`. Counts 2, 2, 1 for those words; all other length-two ternary words have zero count at this cutoff. This finite prefix alone certifies no infinite property.
- Thai decimal checkpoint `0303`, $N=3,k=2$: windows `03,30,03`, giving count two and ratio $2/3$ for `03`. Its target is $1/100$ while the one-digit word `3` has target $1/10$. One finite deviation does not disprove a limiting condition or certify the unspecified continuation.
- Decimal target checks: lengths 1, 2, 3 give $1/10$, $1/100$, $1/1000$, including leading-zero words.

## Logical controls

Taking $k=1$ in the full condition directly gives simple normality. The converse fails: binary alternating `01` has no `00` at any start, so its `00` ratio is identically zero instead of $1/4$. Likewise ternary periodic `012` has no `00` and fails the required $1/9$ ratio, despite its proved simple normality. These are exact infinite controls based on fully specified streams, not conclusions from finite observations.

Neither article proves a normality statement for a new explicit stream or classical constant. Finite tests, irrationality, complexity or almost-everywhere theorems are not substituted for all fixed-word limits. Sparse-zero streams, Champernowne and Stoneham cases would require their own source-backed proofs; no assertion is transferred here.

Exact controls passed for both worked/checkpoint window lists, missing-word counts at the first 100 cutoffs, word-family sizes across bases 2–6 and lengths 1–4, and exhaustive small binary/ternary all-start partitions. The structural counting arguments, not these tests, establish the general finite identities.

## Review and artifacts

- [x] Fixed base and every positive word length/word explicit, before the prefix limit.
- [x] Correct all-starts endpoints, overlap and source-convention reconciliation.
- [x] Equal targets distinguished from an assumed random mechanism.
- [x] Simple/full and finite/infinite evidence separated by exact controls.
- [x] Source characterization separated from newly proved counts; historical equivalence not claimed re-proved.
- Separate findings: [continuation review](LEARN-foundations-next-review.md), a review aid rather than expert scrutiny or formal verification.

Unpublished drafts passed date/math/XML checks and byte-identical bilingual SVG checks. The new `normality` pose and two-digit target grid were rasterized and visually inspected at 1280×640. This is illustration-only QA, not browser/mobile or MathJax visual acceptance. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) when the pair passes its gate. No research theorem or Lean status changed.
