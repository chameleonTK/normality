# BAS-02 · Aligned and overlapping block frequencies · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-bas-02-aligned-phases.md) · [Thai](../../learning/_posts/th/2026-12-07-bas-02-aligned-phases.md).

## Sources and mathematical review

**Source-checked.** Niven–Zuckerman (1951), §§1–3, pp. 103–109, especially conditions (2) and (5). Read the local base-power reconstruction. **Verified here.** The posts give a modern finite-window mean-square proof rather than claim to reproduce the source's exact algebra.

For a normal stream, every fixed function of Hk consecutive digits has its limiting all-start average given by the uniform finite word list. The H disjoint k-word indicators in that list have variance p(1−p)/H. Phase smoothing by H tests changes the phase average by at most (H−1)/N. Squared phase averages are bounded by the sum of nonnegative squared window errors over all starts below kN+r. With H fixed, its limit bound is kp(1−p)/H. Only after the N limit is taken is H made arbitrarily large. This proves each phase limit without assuming phase frequencies or pointwise randomness.

Exact enumeration verified auxiliary uniform-word second moments for bases 2 and 3, lengths and window sizes 1–3. All ten-bit binary periodic controls were also used to check the finite smoothing inequality and nonnegative-sum domination for small phases, sample lengths and windows. Recomputed both periodic examples where the total pair frequency is correct but one phase is biased. Such examples fail the full normality hypothesis.

## Editorial review

English opens with 0011 and word 00, then teaches the all-window mean square first. Thai independently starts with 0110 and word 11 and teaches finite smoothing first. Both introduce the phase question from positional grouping and retain one central alignment result. PRO-04 is now an explicit prerequisite because its variance computation is used.

## Verification

Both local builds passed 102 pages and 3,103 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
