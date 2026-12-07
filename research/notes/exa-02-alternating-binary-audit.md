# EXA-02 · The alternating binary sequence · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-02-alternating-binary.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-02-alternating-binary.md) were independently drafted and reviewed together.

**Source-checked.** The fixed-word criterion was checked against Bugeaud (2012), Theorem 4.5, printed p. 82/PDF p. 100. The example follows [RQ-08 §2](RQ-08-simple-normality.md#2-controls-separating-the-levels) and FA-04 in the [failed-approach registry](../FAILED-APPROACHES.md).

**Verified here.** Both posts use base two and the same alternating stream. Single-digit proportions are within $1/(2N)$ of $1/2$ at all positive cutoffs. The error is zero for even cutoffs and nonzero for odd ones. Here this replaces the zero-error wording in the comparison at the end of RQ-08 §5. At length two the absent pairs have limiting frequency zero, and both alternating pairs have limit $1/2$. The two counting endpoints differ by at most one start. Explicit enumeration tested the formulas at all 1,000 cutoffs from 1 to 1,000 and checked the two checkpoint counts.

Root and /normality builds passed with 40 pages and 1148 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
