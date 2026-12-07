# BAS-01 · Grouping digits into a power base · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-bas-01-power-base-grouping.md) · [Thai](../../learning/_posts/th/2026-12-07-bas-01-power-base-grouping.md).

## Sources and mathematical review

**Source-checked.** Bugeaud (2012), §4.1, printed pp. 78–79/PDF pp. 96–97, for the positional series, canonical convention and power-base context. Consulted the R48 bibliography locator and the grouping identity in the local Long/base-power proof record. **Verified here.** The explicit canonical grouping formula is proved by equality of every finite grouped partial sum with the corresponding mJ original digits.

For fixed integer base b≥2 and group size m≥1, each grouped value is in [0,b^m−1]. If grouped digits were eventually b^m−1, all original digits would eventually b−1, contradicting canonicity. Terminating and all-zero expansions are included. The aligned start formula (j−1)m+1 is explicit; no normality transfer is inferred solely from positional equality.

Exact rational enumeration checked 21,546 finite two-group expansions in bases 2–5 and sizes 1–3, their digit ranges and grouped/original values. Recomputed the binary-to-eight and ternary-to-nine checkpoints.

## Editorial review

English begins with binary pairs becoming base-four digits and uses a three-bit checkpoint. Thai independently begins with decimal pairs as base-100 digits and develops a ternary-to-nine example. Both introduce group values before summation, preserve leading zeros and explicitly leave the phase-frequency problem for BAS-02. One positional-identity subject per article.

## Verification

Both local builds passed 100 pages and 3,035 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
