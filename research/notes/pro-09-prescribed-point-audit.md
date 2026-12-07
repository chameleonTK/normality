# PRO-09 · Why probability one cannot settle a prescribed constant · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-09-prescribed-point.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-09-prescribed-point.md).

## Sources and logic audit

Reused the **source-checked** Borel probability-one theorem (1909, pp. 260–261), read FA-03 and RQ-01 §1. The singleton-covering and complement examples are **verified here**. For any fixed point in [0,1), arbitrarily short interval covers give singleton measure zero and a complement of measure one missing that point. This establishes the failure of a general inference from measure one to prescribed membership. It gives no evidence that any particular unresolved constant lies in the exceptional set.

English uses zero as a known failure. Thai uses binary 1/3 and its missing 00 word. The all-sufficiently-large-N error estimate is explicitly conditional, with a fixed base, fixed word, finite word-dependent constant and positive word-dependent exponent. Dividing by N proves the claimed conditional limit.

Checked decreasing rational interval widths and the exact alternating periodic control. The continuous measure conclusion follows from the covering proof. Both checkpoints correctly distinguish nonempty null sets from universal success.

## Editorial review

The Thai treatment starts from a directly checkable rational expansion and develops the logical distinction in its own order. English begins with the simplest zero expansion. Both introduce singleton measure before the abstract counterexample, keep one central question and include solved checkpoints.

## Verification

Both local builds passed 70 pages and 2,069 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
