# ORB-02 · Uniform distribution modulo one · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-02-uniform-distribution.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-02-uniform-distribution.md).

## Source and mathematical review

**Source-checked.** Bugeaud (2012), Definition 1.1, printed p. 1/PDF p. 19, full local text. **Verified here.** Interval visit examples and their quantifier interpretation.

The sequence may be any real sequence; each point is reduced modulo one. Counts use u≤{x_n}<v for 0≤u<v≤1. Every interval is chosen before N tends to infinity, and thresholds may depend on its endpoints and the tolerance. No joint shrinking-interval limit or uniform threshold across all intervals is asserted. The whole interval always has frequency one.

English alternates 1/4 and 3/4; Thai alternates 0.1 and 0.6. Both have exact half-interval counts and a fixed smaller interval with the wrong frequency. Exact rational checks covered cutoffs 1–100, half-open quarter cells and both four-point checkpoints.

## Editorial review

English motivates with an empty smaller interval. Thai motivates with an over-visited interval of length one fifth. Both define notation after the motivating example, focus on one definition and its testing logic, and include distinct solved checkpoints. No unproved positive infinite-sequence example is used.

## Verification

Both local builds passed 80 pages and 2,389 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
