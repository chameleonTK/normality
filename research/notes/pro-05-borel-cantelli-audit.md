# PRO-05 · The first Borel–Cantelli lemma · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-05-borel-cantelli.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-05-borel-cantelli.md).

## Sources and proof review

**Source-checked.** Bugeaud (2012), Appendix C.1, Lemma C.1, printed pp. 234–235/PDF pp. 252–253, full local text. The first lemma is stated for general measurable sets and requires summability without independence.

**Verified here.** Both articles define infinite occurrence as intersection of the tail unions, bound the probability by each tail sum, and use the convergence of nonnegative tails. The countable union bound is explained through increasing finite unions. The result has a probability-zero exception and an outcome-dependent last failure. Divergence of the probability series gives no conclusion from this lemma.

Checked telescoping finite tails for M=1–99 and several endpoints, the geometric tail in the Thai checkpoint, and the square-series comparison through index 999. The English checkpoint gives 1/M. The square-cutoff illustration uses fixed positive tolerance and explicitly leaves interpolation to another argument.

## Editorial review

English motivates with geometric inspection probabilities. Thai develops a telescoping example first, then defines the infinite-occurrence event in natural Thai. Both carry the reader from a concrete tail bound to one lemma and its proof. Each has its own solved checkpoint. The illustration depicts the tail after M and its probability sum.

## Verification

Both local builds passed 62 pages and 1,810 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
