# ORB-03 · The exact word-to-interval counting identity · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-03-word-interval-count.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-03-word-interval-count.md).

## Sources and mathematical review

**Source-checked.** Bugeaud Theorem 4.14 proof, pp. 89–90/PDF pp. 107–108, and the local T43–T44/RQ-14 F1 record. **Verified here.** Applied the completed digit-shift lemma n times, then the prefix-cell lemma, establishing indicator equality at word start n+1 and orbit index n. Summation gives exact finite count equality over n=0,…,N−1.

Base, word and length are fixed; digits are canonical; both endpoints and leading-zero lengths are preserved. The identity includes terminating expansions and N=0. Converting to words contained in L digits uses M=max(0,L−k+1) on both sides. No orbit law is assumed or proved by this translation alone, and no new Lean build is claimed.

Enumerated 86,310 exact event checks over rational x in [0,1), denominators 1–14, bases 2–4, word lengths 1–3 and orbit indices 0–5. Every word event agreed with membership in its half-open interval. Both rational boundary checkpoints were recomputed.

## Editorial review

English begins with shifting a decimal pair from positions 3–4. Thai independently follows binary 1/4 and its zero tail. Both motivate the correspondence, introduce the index offset carefully and prove one finite identity. Paired art shows the word/cell equivalence.

## Verification

Both local builds passed 82 pages and 2,457 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
