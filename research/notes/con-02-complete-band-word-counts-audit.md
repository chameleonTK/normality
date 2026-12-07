# CON-02 · counting internal words across a complete digit-length band · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-con-02-complete-band-word-counts.md) · [Thai](../../learning/_posts/th/2026-12-07-con-02-complete-band-word-counts.md).

## Mathematical and editorial self-audit

Read local RQ-01 §5 and the classical complete padded-word construction in Champernowne Theorem I pp.254–255. Derived ordinary m-digit band counts separately. A=(b-1)b^(m-1); each nonleading slot has A/b^k completions, and leading contribution lambda b^(m-k). Total T=(m-k)A/b^k+lambda b^(m-k). Exact eligible-slot discrepancy b^(m-k)(lambda-(b-1)/b); normalized bound b^-k/m [k-1+b/(b-1)]. m=k handled without negative free-digit counts; m<k excluded. Overlap allowed by summing starts; joins and partial bands deliberately not included. English 07/37 decimal example and Thai binary four-digit example/ternary checkpoint independent. Exhaustive counts for every word passed for b=2,3,4,m<=4 and b=10,m<=3, including normalization. These controls illustrate the general proof; no all-prefix normality claim yet.

## Verification

Both local builds passed 140 pages and 4,258 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
