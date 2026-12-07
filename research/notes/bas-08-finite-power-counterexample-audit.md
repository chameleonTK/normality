# BAS-08 · Why finitely many simple-normality power tests fail · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-bas-08-finite-power-counterexample.md) · [Thai](../../learning/_posts/th/2026-12-07-bas-08-finite-power-counterexample.md).

## Sources and mathematical review

**Source-checked.** Calvin T. Long (1957), Theorem 2 and proof, p. 1165. **Verified here.** For a fixed nonempty finite tested exponent set, choose its least common multiple L and repeat all b^L length-L words in order. The canonical expansion has period P=L b^L and rational value A/(b^P−1).

For every tested m dividing L, each of the L/m fixed slots receives a chosen m-word in b^{L−m} long words. Thus every grouped digit has frequency b^{-m} within the grouped period. The ordinary period length is divisible by m, so alignment repeats across periods. An arbitrary grouped prefix contributes an error bounded by Q/N for fixed grouped period Q.

Full base-b normality fails because at most P distinct words occur at any length while b^k eventually exceeds P. The empty tested set is handled separately by zero. The posts do not infer one periodic example passing an unbounded exponent family.

Exact enumeration checked divisor-power counts for bases 2–4, group lengths 1–6 and all divisors. Verified that 111 is absent from the binary 00011011 cycle, including wraparound, and recomputed the Thai 384-bit period and 48/16 counts.

## Editorial review

English motivates with adding finite tests and uses a small binary checkpoint. Thai independently opens with base-four/eight tests and uses an exponent-2/3 counting checkpoint. Both develop the alignment before limits and retain one finite-set counterexample theorem.

## Verification

Both local builds passed 114 pages and 3,484 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
