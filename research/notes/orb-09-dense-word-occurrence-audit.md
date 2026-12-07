# ORB-09 · Dense orbits imply occurrence of every word · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-09-dense-word-occurrence.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-09-dense-word-occurrence.md).

## Sources and proof review

**Source-checked.** Bugeaud (2012), Definition 4.19 and the orbit-density remark after Theorem 4.20, p. 92/PDF p. 110; read the local T57/REC-05 proof record. **Verified here.** Each fixed positive-length word has a nonempty open interval inside its half-open cell. Orbit density yields a point there, and the exact word/cell identity yields the corresponding word start n+1. All-zero words, leading zeros and the final cell ending at one are included.

Removing finitely many initial points leaves a dense tail because every nonempty arc contains a smaller open subarc avoiding a finite set. Thus occurrences can be found after any cutoff. This remains qualitative and supplies no lower limiting density.

Exact rational checks covered all cells in bases 2–8 at lengths 1–4, testing strict positive inner subintervals, and recomputed binary 000 and decimal 007 checkpoints. The ternary 02 opening interval was checked against its exact cell.

## Editorial review

English motivates with binary 01 and Thai with ternary 02. Each develops the orbit-density definition before the arbitrary-word proof. Both state exactly the qualitative conclusion and distinguish it from word frequencies, with solved independent checkpoints.

## Verification

Both local builds passed 94 pages and 2,843 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
