# EXA-05 · A sparse irrational with mostly zero digits · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-05-sparse-irrational.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-05-sparse-irrational.md) were independently drafted and reviewed together.

**Sources.** The series is the factorial control from [RQ-08 §2](RQ-08-simple-normality.md#2-controls-separating-the-levels). Bugeaud, Theorem 4.17 and the following paragraph, printed p. 91/PDF p. 109, confirm the rational periodicity connection. Definition A.1, p. 224/PDF p. 242, gives the eventual-periodicity convention.

**Verified here.** Distinct positive factorial positions give digits zero or one and leave infinitely many zeros, including in base two. The gap between successive ones grows unbounded, while choosing a fixed place in a repeating tail containing a one forces bounded gaps. The English proof uses $m!\\ge 2^{m-1}$ and the Thai proof uses $m!\\ge m(m-1)$ for $m\\ge2$ to show the share of ones tends to zero at all cutoffs. Controls checked 100,000 cutoffs and 100,000 proposed period lengths, including both checkpoint answers.

Root and /normality builds passed with 46 pages and 1320 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
