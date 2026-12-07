# ORB-08 · Endpoint control for interval indicators · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-08-boundary-control.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-08-boundary-control.md).

## Sources and mathematical review

Read T58 and RQ-14 HOT-01 and reused the **source-checked** continuous/interval framework in Bugeaud. The finite-strip comparison, counterexamples and conditional uniform-distribution transfer are **verified here**.

For any fixed proper arc and fixed positive δ, all sufficiently late distances are less than δ. Away from the closed δ-neighborhood of the endpoints, a shortest connecting arc cannot cross a boundary, so interval indicators agree. Count disagreement is bounded by the early indices plus the first sequence's boundary-neighborhood visits. This handles the wrap at zero and includes endpoint equality safely.

If the first sequence is uniformly distributed, finite unions of boundary neighborhoods have visit limits equal to length. Endpoint singleton frequency zero is justified using arbitrarily short surrounding intervals. Divide by N with δ fixed, obtain upper limit at most 4δ and only then shrink δ. This proves the conditional transfer and does not claim that mere asymptotic closeness suffices for arbitrary limiting distributions.

Exact rational controls checked opposite-side interior and wrapped examples, the Thai 1/3 checkpoint and the strip implication on finite grids. English checkpoint isolates an upper limiting boundary frequency 0.03.

## Editorial review

English opens with points approaching 1/2 from opposite sides. Thai independently opens with points on opposite sides of the circle cut. Both introduce the discontinuity before the comparison inequality and retain one central issue, endpoint control for count transfer. Examples are explicitly arbitrary point sequences, with no unsupported radix-orbit construction.

## Verification

Both local builds passed 92 pages and 2,783 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
