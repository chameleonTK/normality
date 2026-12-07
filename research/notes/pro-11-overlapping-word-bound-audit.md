# PRO-11 · Concentration for an overlapping fixed word · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-11-overlapping-word-bound.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-11-overlapping-word-bound.md).

## Source and mathematical review

**Source-checked.** Reused Hoeffding Theorem 2, printed p. 16/PDF p. 5, and the fixed-word concentration argument in RQ-01 §6. **Verified here.** The all-start count is partitioned into k classes with sizes q_r≤ceil(N/k). A total absolute centered deviation at least t forces a class deviation at least t/k. The proof uses only a union bound between the classes.

Applying Hoeffding within nonempty classes yields 2k exp[−2t²/(k² ceil(N/k))]. Empty classes cannot violate a positive threshold. With t=εN and ceil(N/k)≤N this implies the simpler all-N bound 2k exp(−2ε²N/k²). Both versions cap uninformative bounds at one and convert to contained-word counts using M=max(0,L−k+1), handling M=0 separately.

Exact enumeration checked 795 small overlapping-count tails in bases 2 and 3, word lengths 1–3 and up to five starts, at three thresholds. The deterministic total-to-class implication was enumerated over integer deviation vectors with up to seven components. Binary checkpoint gives 4 exp(−10); ternary checkpoint gives 6 exp(−6).

## Editorial review

English motivates with two binary classes before the abstract threshold. Thai independently starts with three ternary classes and proves the deterministic idea numerically before introducing the class sizes. Both have one bound as their central result, gradual notation and distinct solved checkpoints.

## Verification

Both local builds passed 74 pages and 2,199 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
