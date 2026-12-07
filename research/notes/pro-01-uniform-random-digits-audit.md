# PRO-01 · Uniform random digits as a probability model · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-pro-01-uniform-random-digits.md) and [Thai article](../../learning/_posts/th/2026-12-07-pro-01-uniform-random-digits.md) were independently drafted and reviewed together.

**Source-checked.** Borel (1909), printed pp. 260–261/PDF pp. 14–15, gives the historical setting. Bugeaud (2012), proof of Theorem 4.14, printed p. 89/PDF p. 107, gives the canonical half-open prefix intervals. Compared with the modern reconstruction in [RQ-01 §1](RQ-01-proof-reconstructions.md#1-borels-normal-number-theorem).

**Verified here.** For fixed integer base and any finite selection of distinct positions, requiring $r$ specific values with maximum position $m$ leaves $b^{m-r}$ disjoint cylinders of length $b^{-m}$. Both posts derive $b^{-r}$, permitting gaps between the positions. Neither assumes independence of overlapping word events or transfers the random-point model to a prescribed number. The calculation was enumerated exactly for 104 base, length and position-set combinations, including both checkpoints.

Root and /normality builds passed with 54 pages and 1558 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
