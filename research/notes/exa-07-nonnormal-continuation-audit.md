# EXA-07 · Every finite prefix has a nonnormal continuation · editorial self-audit

7 December 2026. The [English article](../../learning/_posts/en/2026-12-07-exa-07-nonnormal-continuation.md) and [Thai article](../../learning/_posts/th/2026-12-07-exa-07-nonnormal-continuation.md) were independently drafted and reviewed together.

**Sources.** The construction comes from FA-01 in the [failed-approach registry](../FAILED-APPROACHES.md), with rational nonnormality from EXA-01 and the frequency target checked in Bugeaud, Theorem 4.5, printed p. 82/PDF p. 100.

**Verified here.** In a fixed base, every allowed finite prefix yields a number in $[0,1)$ with exactly that canonical prefix, including leading zeros and maximal digits, and a zero tail. The limiting zero frequency is one. Identical finite input implies identical test outcomes. The proof concerns certification of normality from digits alone. Exact arithmetic checked 2,824 prefixes across bases 2–6 and lengths 1–4, then both worked examples and checkpoints.

Root and /normality builds passed with 48 pages and 1376 internal links each. The four digit-lab tests passed. HTML checks confirmed both dates, math markup and matching well-formed SVG. Browser rendering remains unverified.
