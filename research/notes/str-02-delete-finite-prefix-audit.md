# STR-02 · deleting a finite prefix preserves normality · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-str-02-delete-finite-prefix.md) · [Thai](../../learning/_posts/th/2026-12-07-str-02-delete-finite-prefix.md).

## Mathematical and editorial self-audit

Read the T50/RQ-15.06 exact split in LEAN-prefix-and-radix and the primary edit context at Szüsz–Volkmann §0.9 p. 401. For a fixed word, indicators satisfy C_x(N+d)=C_x(d)+C_y(N)=C_x(N)+T. Both removed/end counts are in [0,d], so absolute difference is at most d, even N<d; no word-length factor needed. Normalize at equal N and let N grow with d fixed. Both directions follow without any same-index density hypothesis. Addressed d=0 and the canonical fractional-part shift for normal reals. Exhaustive indicator controls passed for d=0..5 and N=0..6. English uses three-digit illustration; Thai uses four-digit motivation and two-digit checkpoint. No formal status changed or new Lean build claimed.

## Verification

Both local builds passed 122 pages and 3,720 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
