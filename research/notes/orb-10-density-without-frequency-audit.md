# ORB-10 · Why density does not imply equidistribution · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-10-density-without-frequency.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-10-density-without-frequency.md).

## Sources and mathematical review

Reused the **source-checked** richness/density context in Bugeaud p. 92 and the REC-05 control, and the **verified here** EXA-10 construction in each language. The full counterexample is **verified here**.

Both constructions produce one canonical binary number containing every finite word and having digit-one density zero at all prefixes. English uses j²S_j padding and the two part-of-stage bounds; Thai uses 2^j padding and the j(j+1)/2^j bound, whose ratio is at most 3/4 from j≥4. Density is proved directly: every open arc contains an ordinary open subinterval, which contains a full dyadic cell at width δ<(v−u)/2. The word of that cell occurs, giving an orbit visit. This does not assume the converse of ORB-09 without proof.

Visits to [1/2,1) exactly equal the count of digit ones, so their frequency is zero instead of 1/2. Checkpoint subintervals have zero frequency by inclusion and positive length 1/4. Exact rational checks verified the inner-cell construction for endpoints in twentieths, the exponential rate ratio and checkpoint inclusions.

## Editorial review

English proves density before the wrong-frequency step, using its cumulative-padding construction. Thai independently teaches the wrong-frequency step first and uses its exponential-padding version. Both keep the same number for their two properties, refer to the completed construction prerequisite and focus on one counterexample.

## Verification

Both local builds passed 96 pages and 2,911 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
