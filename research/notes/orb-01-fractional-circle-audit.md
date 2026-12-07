# ORB-01 · Fractional parts and the circle · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-01-fractional-circle.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-01-fractional-circle.md).

## Source and mathematical review

**Source-checked.** Bugeaud (2012), notation table (fractional part, nearest-integer distance and torus) and Chapter 1, Definition 1.1, p. 1/PDF p. 19. Consulted the circle-distance convention in the local perturbed-orbit record. **Verified here.** Elementary fractional-part and shorter-arc formulas, including negative inputs.

Floor uses downward rounding. Fractional parts lie in [0,1), integers have zero fractional part, and integer shifts preserve the representative. Addition modulo one follows by subtracting integer parts. For normalized representatives the nearest integer to their difference is among −1,0,1, giving min(d,1−d), independent of arbitrary real representatives. Distance is in [0,1/2] and zero exactly modulo an integer.

Exact rational controls used a grid from −4 to 4 in twentieths, testing wrapped addition and equality of the shorter-arc formula with the minimum integer-shift distance. Recomputed English −7/4 and Thai −0.7 checkpoints.

## Editorial review

English starts with a small forward move crossing the cut. Thai independently starts with walking backward from zero. Both introduce floor before fractional parts and then derive the circle-distance formula. The single central subject is representing and measuring positions modulo one. A distinct pose and paired figure show the shared cut.

## Verification

Both local builds passed 78 pages and 2,325 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
