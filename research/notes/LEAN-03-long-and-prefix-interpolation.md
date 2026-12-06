# LEAN-03 · Long’s base-power criterion and prefix interpolation

[Theorem ledger](../THEOREM-LEDGER.md) · [RQ-14 proof tasks](RQ-14-parallel-todos.md) · [Local sources](../../library/REFERENCES.md)

## T35 · Simple normality in powers of one base

Fix an integer base \(b\ge 2\). Long’s Theorems 1–2 (R49) characterize base-\(b\) normality by simple normality in an unbounded collection of positive powers and show that no finite collection suffices.

The canonical base-\(b^m\) digit at index \(n\) is the numerical value of the base-\(b\) word of length \(m\) starting at \(mn\). This follows from the radix-floor identity because the two orbits agree at those aligned starts. At \(mJ\) starts the complete occurrence count is the finite sum over all residue phases and all \(J\) groups. This equality includes starts that cross group boundaries. Every internal phase \(r+k\le m\) partitions its length-\(k\) matches according to their prefix of length \(r\) and suffix of length \(m-r-k\) within the group. There are \(b^{m-k}\) such group extensions. Simple normality in base \(b^m\) gives limiting relative frequency \(b^{-k}\) at each internal phase by summing those finitely many frequencies. [Aligned digits and all phases](../../lean/Normality/GroupedDigits.lean) · [Internal word extensions](../../lean/Normality/LongCriterion.lean)

For arbitrary prefix \(N\), use \(J=\lfloor N/m\rfloor\) complete groups. Then \(J\to\infty\) and \(mJ/N\to1\) because the remainder is bounded by \(m-1\). The first \(mJ\) starts contribute at least the total of the \(m+1-k\) internal phases, giving a lower frequency asymptotically at least \((m+1-k)b^{-k}/m\). The omitted phases contribute at most \(k-1\) starts per group. For a fixed length and word, choose an available \(m\) large enough for this lower bound to be within the requested tolerance of \(b^{-k}\), then take the prefix limit. The finite total-mass identity gives convergence for every word from the one-sided estimates. In the reverse direction, base-\(b\) normality implies full normality in every positive power (T05) and therefore simple normality there. [Limit proof](../../lean/Normality/LongCriterion.lean)

For a finite prescribed set \(S\) of positive exponents, use \(L=\prod_{m\in S}m\), with \(L=1\) when \(S\) is empty, and let \(B=b^L\). In base \(B\) the periodic stream \(0,1,\ldots,B-1,0,1,\ldots\) has each digit exactly once per period. It has zeros infinitely often, so it is the canonical expansion of its encoded real. With \(A\) the integer value of one period, the digit-series decomposition identifies this real with \(q=A/(B^B-1)\). Whole-period counts give the simple-normality frequencies, and the sampled-prefix lemma supplies their all-prefix limits. If \(m\mid L\), simple normality descends from \(B=(b^m)^{L/m}\) to \(b^m\) by the internal-phase argument at length one, where every phase is internal. In base \(b\) the displayed denominator is \(b^{LB}-1\), giving canonical period \(LB\) through the radix orbit. T01 excludes full base-\(b\) normality for this rational. [Finite-set counterexample](../../lean/Normality/LongCounterexample.lean)

## FOU-04 · Arbitrary prefixes

For a nonnegative nondecreasing count \(C\), choose \(j=j(N)\) with \(p_j\le N<p_{j+1}\) at sufficiently large \(N\). The map \(j(N)\) tends to infinity, and
\[
\frac{C(p_j)}{p_{j+1}}\;\le\;\frac{C(N)}{N}\;\le\;\frac{C(p_{j+1})}{p_j}.
\]
Both bounds have the same limit as \(C(p_j)/p_j\) when \(p_{j+1}/p_j\to1\). For bounded real summands, add a constant \(M\) to each term to get nonnegative partial sums, apply the bound, and subtract \(M\) from the means. Bounded complex summands follow by applying the real argument to the real and imaginary parts. The proof treats initial zero cutoffs by working eventually with positive denominators. It applies to T36 after the normalized complete-term counts and successive-cutoff ratio are established. [Prefix interpolation](../../lean/Normality/PrefixInterpolation.lean)

## Scope and controls

- Each base and word length is fixed before the prefix limit. The chosen power may depend on the length and the tolerance. A single bound for the necessary exponents is unnecessary.
- Length one uses every phase, including the last digit of each group. At length \(k=m\) only the phase \(r=0\) is internal. The finite count also holds at an empty prefix. The periodic construction permits repeated prime factors in the prescribed exponents and includes the empty prescribed set.
- Increasing but widely separated samples can miss changes in a bounded sequence. The assumption \(p_{j+1}/p_j\to1\) is used in both count bounds.
- A separate read-only review checked the finite construction, including the positive common multiple and canonical digit convention.

[Grouping and interpolation build](../checks/LEAN-03-grouping-interpolation-root-build.txt) · [Grouping and interpolation axioms](../checks/LEAN-03-grouping-interpolation-axioms.txt)

## Integrated verification

The pinned Lean 4.35.0 / Mathlib v4.35.0 build passed 9,095 jobs with both Long modules and the weighted-count estimate for T36. The ten checked declarations and the preceding seven grouping and interpolation declarations depend only on `propext`, `Classical.choice` and `Quot.sound`. A separate read-only review checked phase alignment, quantifier order, the periodic rational construction, and arbitrary-prefix interpolation.

[Long build](../checks/LEAN-03-long-concatenation-root-build.txt) · [Axiom script](../checks/LEAN-03-long-concatenation-axioms.lean) · [Axiom output](../checks/LEAN-03-long-concatenation-axioms.txt)
