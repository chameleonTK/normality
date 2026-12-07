# ORB-04 · Approximating intervals by radix grids · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-04-radix-grid-approximation.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-04-radix-grid-approximation.md).

## Source and mathematical review

**Source-checked.** Bugeaud (2012), proof of Theorem 4.14, printed p. 90/PDF p. 108, read as text and rendered visually, and RQ-01 §2. **Verified here.** The inner union uses cells wholly inside the target and the outer union uses cells meeting it. Only at most two partial boundary cells differ. Both unions are finite and their lengths bracket the target within 2b^{-m}.

**Source correction.** The displayed count sandwich on the supplied Bugeaud p. 90 reverses its inner and outer interval comparisons relative to the preceding endpoint order u1≤u≤u2<v2≤v≤v1. The visually inspected page confirms the reversal is in the printed display. Correct inclusion gives count([u2,v2))≤count([u,v))≤count([u1,v1)). The posts reconstruct the comparison from set inclusion and do not carry this reversal into the proof.

For each chosen positive tolerance, first choose a fixed grid with 2b^{-m}<ε/2, then take the prefix cutoff large enough for the two finite unions to have errors below ε/2. This proves arbitrary-interval convergence conditional on independent cell-frequency limits. No changing-grid assumption or joint limit is used. Empty inner unions, endpoints at zero and one, aligned boundaries, and both cuts in one cell are covered.

Enumerated 2,520 exact grid/target combinations across bases 2–5, levels 1–3 and target endpoints in twentieths. Checked set inclusions against a finer point grid, the at-most-two-cell count and all length inequalities. Recomputed the English one-cell decimal checkpoint and Thai two-cell dyadic checkpoint.

## Editorial review

English starts with decimal [0.23,0.67). Thai independently starts with the dyadic eighth approximation to [0.2,0.7). Both develop boundary-cell geometry before the fixed-grid convergence argument, keep one central approximation lemma and have distinct solved checkpoints.

## Verification

Both local builds passed 84 pages and 2,521 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
