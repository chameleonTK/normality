# FND-16 · A cylinder interval for a digit word · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-fnd-16-cylinder-interval.md) and [Thai article](../../learning/_posts/th/2026-12-07-fnd-16-cylinder-interval.md) were independently drafted and reviewed together.

**Source-checked.** Bugeaud (2012), Theorem 4.14 proof, printed p. 89/PDF p. 107, defines adjacent endpoints for a fixed digit block. Compared the scope with T43–T44 and [RQ-14 F1](RQ-14-radix-word-counts.md). The lesson uses the prefix statement only and does not depend on the orbit visit limit.

**Verified here.** Both versions use integer base $b\\ge2$, positive fixed length $k$, and canonical digits of $x\\in[0,1)$. The tail stays strictly below one because it cannot consist entirely of maximal digits. Multiplication by $b^k$ and taking the floor give both directions with a unique padded word. The first cell includes zero and the last excludes one. Exact rational digit extraction checked the left edge, midpoint and every in-domain right edge for 2,824 cylinders across bases 2–6 and lengths 1–4. Checked both checkpoints, including binary $1/4$ and ternary $1/3$.

Root and /normality builds passed with 36 pages and 1024 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
