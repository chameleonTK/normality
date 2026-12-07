# EXA-10 · Every word can occur without the right frequency · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-10-universal-words-zero-density.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-10-universal-words-zero-density.md) were independently drafted and reviewed together.

**Sources.** Compared the construction with [RQ-14 REC-05](RQ-14-REC-02-finite-attractors.md#dense-orbits-and-word-occurrence) and T57. Bugeaud's Theorem 4.5 and Definition 4.19, printed pp. 82 and 92/PDF pp. 100 and 110, give the frequency criterion and the definition of richness. The lesson uses direct word insertion.

**Verified here.** The fixed-base binary enumeration includes every finite nonempty word as a contiguous distinguished copy. The English proof bounds padding by the previous-stage fraction and the word segment by the new-stage denominator. The Thai proof uses the whole previous zero run and bounds the cumulative word lengths by $j(j+1)/2$. Both bounds apply to every sufficiently large cutoff and the share of ones tends to zero. Exact checks covered the initial 126 words, all transition and insertion bounds over those stages, and both checkpoints.

Root and /normality builds passed with 52 pages and 1500 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
