# 03 · Borel's theorem and probability

[Home](../README.md) · [Wiki guide](README.md) · [Next: equivalent formulations](04-characterizations.md)

**Established theorem (Borel, 1909).** The absolutely normal numbers have Lebesgue measure 1 in [0,1). Equivalently, the non-absolutely-normal set has measure zero.

## Modern proof via the strong law of large numbers

Choose X uniformly on [0,1). Prescribing the first m digits identifies a half-open interval of length $b^{-m}$. Thus the digits are independent and uniformly distributed under this probability measure. For a fixed word w of length k, group its starting positions by their residue modulo k. Within each residue class, the blocks are disjoint, so the indicators are i.i.d. Bernoulli with mean $b^{-k}$.

The strong law gives the limiting mean $b^{-k}$ almost surely in each of the k classes. Combining the classes establishes $C_w(N)/N\to b^{-k}$ almost surely. There are countably many words and integer bases, so the intersection of all these probability-one events still has probability one. This is a modern proof, not a transcription of Borel's original argument.

The full reconstructed proof, including the residue-class indicators, countable intersection, assumptions, and proof audit, is in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#1-borels-normal-number-theorem). The supplied complete 1909 scan was checked at printed pp. 260–262: it states simple, full, and absolute normality and the corresponding measure-one conclusions, and then gives an explicit normal-number construction. The proof above remains a modern strong-law argument, not a transcription of Borel's historical proof.

Lean verifies the mean-square Fourier proof and the Lebesgue-almost-everywhere conclusion on the whole real line. [Formal proof and scope](../research/notes/LEAN-03-normality-core.md#t02--borels-theorem)

## An elementary alternative and prefix interpolation

For each residue class, Chebyshev's inequality bounds the probability of a deviation greater than ε by $O(1/N)$. Apply it along square sample sizes $N=j^2$, use the first Borel–Cantelli lemma, then interpolate between consecutive squares (whose ratio tends to 1). Intersect over rational ε>0, words and bases. This yields the same result without invoking the strong law as a black box.

The mean-square Fourier reconstruction and Davenport–Erdős–LeVeque metric criterion are recorded in [RQ-06](../research/notes/RQ-06-lacunary.md). Lean separately verifies all-prefix interpolation for monotone counts and bounded real or complex means when sampled cutoffs tend to infinity and their successive ratios tend to one. Arbitrary sparse cutoffs do not suffice. [Interpolation proof and controls](../research/notes/LEAN-03-long-and-prefix-interpolation.md#fou-04--arbitrary-prefixes)

## Limitation

A measure-one set need not contain a prescribed real number. The countable set of named constants has measure zero. The theorem does not establish normality of π, e, or any other specific classical constant.

**Learning checkpoint:** explain in your own words why independent blocks are obtained by splitting starting positions into residue classes, and why a countable intersection is permitted.

Sources: [R02, R03, R04](../library/REFERENCES.md). See also [09](09-fourier.md) for a Fourier proof route.
