# EXA-09 · Balanced endpoints can hide biased prefixes · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-09-balanced-endpoints.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-09-balanced-endpoints.md) were independently drafted and reviewed together.

**Sources.** Checked [RQ-08 §2](RQ-08-simple-normality.md#2-controls-separating-the-levels), FA-10 in the [failed-approach registry](../FAILED-APPROACHES.md), and Bugeaud, Theorem 4.5, printed p. 82/PDF p. 100. The English construction doubles runs as in RQ-08 and the Thai construction triples them.

**Verified here.** Both works fix base two and the digit one, and both endpoint subsequences tend to infinity. Full stages give exactly $1/2$, while prefixes just after the next zero run tend to $1/3$ with doubling and $1/4$ with tripling. The formulas include stage zero with an empty preceding segment. Verified exact formulas across the first 100 stages of both constructions and recomputed both checkpoints.

Root and /normality builds passed with 50 pages and 1436 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
