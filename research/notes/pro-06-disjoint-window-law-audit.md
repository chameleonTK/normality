# PRO-06 · The strong law for disjoint word windows · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-06-disjoint-window-law.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-06-disjoint-window-law.md).

## Scope and source review

**Source-checked.** Read RQ-01 §1 and reused the inspected Hoeffding p. 13 Chebyshev inequality and Bugeaud Lemma C.1, pp. 234–235. **Verified here.** A complete Bernoulli strong-law reconstruction is included, specialized to a fixed disjoint-window list. No external general strong-law theorem is invoked without a proof.

For each positive integer tolerance denominator m, squared test counts give a summable Chebyshev bound. Borel–Cantelli and the countable union of exception sets yield one probability-one set for all 1/m tolerances. Monotone squeezing in English and the bounded extra centered count in Thai justify all-prefix convergence. Both proofs cover p=0 and p=1. Disjoint-window independence then supplies Bernoulli variables with p=b^{-k}, with fixed base, length, word and residue.

Exact arithmetic checks covered all admissible previous and additional counts between the first eight pairs of square cutoffs, at p=0, 1/9, 1/4, 1/2 and 1. Both checkpoint probabilities were recalculated. This checks interpolation algebra alongside the analytic limit proof.

## Editorial review

English begins with binary 00 and proves interpolation by a squeeze. Thai independently starts with ternary 01 and bounds additional scores. Both introduce the claim before its proof, restrict the subject to one residue list, and explicitly use the number of tests as denominator. The substantial supportive proof uses the completed PRO-04 and PRO-05 tools, now added as explicit prerequisites in both metadata and backlog.

## Verification

Both local builds passed 64 pages and 1,878 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
