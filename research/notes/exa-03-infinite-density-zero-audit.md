# EXA-03 · Infinitely many occurrences can have density zero · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-03-infinite-density-zero.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-03-infinite-density-zero.md) were independently drafted and reviewed together.

**Sources.** The construction illustrates [RQ-08 §2](RQ-08-simple-normality.md#2-controls-separating-the-levels) using power-of-two and triangular positions. The fixed-digit normality target was checked in Bugeaud, Theorem 4.5, printed p. 82/PDF p. 100.

**Verified here.** At fixed base two, the English count at every positive cutoff between $2^m$ and $2^{m+1}$ (exclusive at the upper endpoint) is $m+1$. Its upper bound shrinks by a factor at most $3/4$ for $m\\ge1$. The Thai count is the number of finished groups and is bounded in proportion by $2/(m+1)$, including cutoffs before the next group's last digit. Both counts diverge while their proportions vanish. Integer arithmetic checked the formulas and bounds through 100,000 positions and both checkpoints.

Root and /normality builds passed with 42 pages and 1204 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
