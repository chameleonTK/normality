# PRO-07 · Borel’s theorem in one fixed base · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-07-borel-fixed-base.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-07-borel-fixed-base.md).

## Sources and proof scope

**Source-checked.** Read Borel (1909), printed pp. 260–261/PDF pp. 14–15, in the supplied full scan. Reused the modern proof record in RQ-01 §1. **Verified here.** Reconstructed fixed-word list recombination and the countable-word step from the completed PRO-06 law. This is a modern reconstruction and does not reproduce the historical proof line by line.

Base is fixed. For each fixed word, the finite set of residue lists shares a common probability-one good set. J_r(N) differs from N/k by at most one and tends to infinity. For N≥k there are no zero denominators. The finite weighted sum has limit b^{-k}. A countable union of the fixed-word exceptional sets has measure zero. No common cutoff across all lengths is claimed, and no independence between lists or word events is assumed.

Exact rational checks verified list sizes, weights and recombination for lengths 1–19 and cutoffs k–99. English checkpoint distinguishes pair normality from all-length normality. Thai checkpoint correctly counts 1,110 words of length at most three in base ten.

## Editorial review

English starts with binary 01 and separates the two assembly steps. Thai opens with decimal 37 and places its concrete seven-start weighted calculation before the all-words argument. Both introduce uniform-point measure in elementary terms and retain the one-base scope. Each article focuses on the assembly of this single theorem.

## Verification

Both local builds passed 66 pages and 1,949 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
