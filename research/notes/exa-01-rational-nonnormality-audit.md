# EXA-01 · Why every rational number is nonnormal · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-01-rational-nonnormality.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-01-rational-nonnormality.md) were independently drafted and reviewed together.

**Source-checked.** Bugeaud (2012), Theorem 4.17, printed p. 91/PDF p. 109, gives the uniform bound on the number of different words of a rational. Compared the conclusion with T01 and its [rational-orbit proof](LEAN-03-wall-rational.md#rational-orbits). The lesson reconstructs the separate periodic-digit proof.

**Verified here.** The remainder recurrence includes zero, so integers and terminating fractions have an all-zero cycle. Words can cross into the periodic part or span several cycles. At most $m+p$ words occur at each fixed length, so choosing $b^k>m+p$ gives one absent word for all cutoffs. Taking fractional parts covers negative rationals. Exact digit generation tested 9,576 base/numerator/denominator combinations, with bases 2–8 and denominators 1–36. Checked the English preperiod example, the Thai terminating example, and both checkpoint bounds.

Root and /normality builds passed with 38 pages and 1088 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
