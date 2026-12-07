# ORB-06 · Star discrepancy · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-06-star-discrepancy.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-06-star-discrepancy.md).

## Sources and conventions

**Source-checked.** Bugeaud (2012), Definition 1.11 and Theorem 1.12, §1.3, p. 10/PDF p. 28, and Aistleitner–Becher–Scheerer–Slaman (2017), opening of §1, p. 2 of the local full text. Both source conventions normalize the full-interval discrepancy. The anchored specialization is explicitly defined in the posts.

**Verified here.** F_N(t) counts strict y_n<t. Normalized D_N* and raw E_N*=ND_N* are distinguished. Arbitrary interval error is a difference of two anchored errors, yielding D_N*≤D_N≤2D_N*. The fixed-grid monotonicity bound proves that endpoint-wise convergence implies the supremum tends to zero, with the grid chosen before N. Empty endpoint t=0 contributes zero and t=1 also has zero error.

Exact rational enumeration checked staircase left values and right limits, the supremum formula, and two-endpoint interval bounds for samples of sizes 1–5 from a four-point grid. Recomputed the midpoint four-sample and thirds two-sample checkpoints. Supremum attainment is distinguished from a maximum, especially at a point at zero.

## Editorial review

English opens with midpoint samples, Thai with samples on left boundaries. Both introduce a concrete staircase before the supremum, develop the normalization carefully and focus on this one quantitative statistic. Thai independently orders the unit conversion before the interval comparison. Distinct solved checkpoints are included.

## Verification

Both local builds passed 88 pages and 2,655 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
