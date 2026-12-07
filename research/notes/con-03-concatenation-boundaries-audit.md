# CON-03 · the cost of crossing concatenation boundaries · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-con-03-concatenation-boundaries.md) · [Thai](../../learning/_posts/th/2026-12-07-con-03-concatenation-boundaries.md).

## Mathematical and editorial self-audit

Read RQ-02 §2 and local concatenation proof mechanisms. Finite lemma: a join after j is crossed by starts j-k+2..j, at most k-1; overlapping join effects can be overcounted safely. At L_r, count all first L_r starts in the INFINITE stream, so include the r-th join after the last completed block, rather than just r-1 interior joins. Internal count I_r is a subset, and 0<=C(L_r)-I_r<=(k-1)r even with short blocks/multiple crossed joins. For L_r<=N<L_(r+1), R=N-L_r extra starts give 0<=C(N)-I_r<=(k-1)r+R. For integer concatenation, average numeral length grows and next numeral length O(log(r+1)) implies normalized costs vanish. Boundary estimates alone do not prove normality. Exact controls passed for all length vectors {1,2,3}^4, three binary streams and k=1..3 including partial prefixes. English/Thai distinct examples/checkpoints, base fixed, no fresh formal build.

## Verification

Both local builds passed 142 pages and 4,318 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
