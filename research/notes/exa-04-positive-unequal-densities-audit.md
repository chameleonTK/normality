# EXA-04 · Positive digit densities can be unequal · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-04-positive-unequal-densities.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-04-positive-unequal-densities.md) were independently drafted and reviewed together.

**Sources.** Compared the distinction between positive density and simple normality in [RQ-08 §§1–2](RQ-08-simple-normality.md#2-controls-separating-the-levels) and checked Bugeaud's normality criterion in Theorem 4.5, printed p. 82/PDF p. 100. Both counterexamples give strictly positive limits for every digit in the base.

**Verified here.** The English example uses the ternary period 0012 and a signed residual formula yielding a $3/N$ bound. The Thai period 01222 uses the squeeze with remainder at most four. All cutoffs are covered in both versions. The examples and the two checkpoint periods were checked at 10,000 cutoffs each, including the exact cutoff counts displayed in the articles.

Root and /normality builds passed with 44 pages and 1260 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
