# T12 · Polynomial concatenation

The ledger target is normality in base ten for the concatenation of
positive integer values of a nonconstant polynomial. The reduction below
works in any fixed integer base. The printed sources and their
respective arithmetic inputs are identified in
[RQ-03](RQ-03-arithmetic-concatenation.md).

## Focused Lean checks

- [QuadraticConcatenation](../../lean/Normality/QuadraticConcatenation.lean)
  proves normality of the concatenations of (n^2) and (n^2+n) in
  every construction base by applying T37 and the aggregate transfer.
  Legal internal starts differ from total digit length by at most a
  fixed word-length factor times the number of terms.
- [PolynomialNumeralGrowth](../../lean/Normality/PolynomialNumeralGrowth.lean)
  proves positivity of the leading coefficient from positivity on
  positive integer inputs. It then derives eventual strict increase
  and an eventual polynomial upper bound.
- [PolynomialConcatenationTail](../../lean/Normality/PolynomialConcatenationTail.lean)
  removes the finitely many terms preceding that increasing tail.
  The same removal preserves convergence of the aggregate frequency
  ratios. Restoring the finite digit prefix preserves symbolic
  normality and yields normality of the original real.

[Focused build](../checks/T12-focused-build.txt)

## Full statement checked in a focused build

[PolynomialDigitCounts](../../lean/Normality/PolynomialDigitCounts.lean)
proves `isNormalReal_concatenatePolynomial`. Its hypotheses say that
the polynomial is nonconstant and its values at (1,2,ldots) are
positive integers. It works in every fixed integer base (bge2).

[PolynomialDifferences](../../lean/Normality/PolynomialDifferences.lean)
checks the degree drop and new leading coefficient of a forward
difference. [PolynomialWeyl](../../lean/Normality/PolynomialWeyl.lean)
iterates the finite van der Corput inequality with lag scale
(H=b^{lfloor m/D
floor}) for modulus (b^m) and polynomial degree
(D). It discards lags below a fixed proportion of (H), then uses
geometric cancellation for the affine phase. For each fixed tolerance
and frequency, the bound is uniform on all prefixes up to (N) when
(H) is sufficiently large and (H/N) is sufficiently small.

[FourierIntervalTests](../../lean/Normality/FourierIntervalTests.lean)
reduces a fixed half-open interval test to finitely many Fourier
coefficients. [PolynomialRadixIntervals](../../lean/Normality/PolynomialRadixIntervals.lean)
then bounds the centered counts uniformly at the selected radix
scales. For each digit position, the legal inputs form a suffix of the
input prefix, so its count is a difference of two prefix counts.
Leading zero digits in a word are included.

For each tolerance, only a bounded number of legal columns lie outside
the selected scales. The remaining columns have arbitrarily small
normalized error. The expected count uses legal internal window starts,
whose difference from total digit mass is at most (kN). The
concatenation transfer takes the limit through every digit cutoff.

[General focused build](../checks/T12-general-focused-build.txt)

## Scope

The fixed-base, fixed-word aggregate convergence suffices for T12. R08
also proves concentration on individual numerals, and R52 gives a
quantitative aggregate discrepancy estimate. Those stronger inputs
are outside this formalization's statement.

A separate AI-assisted scope review checked the polynomial hypotheses,
Weyl scale, prefix and suffix endpoints, digit-window normalization,
and the sum over columns. An independent finite control compared the
direct and residue-based counts in 720 configurations, including
initially nonmonotone and rational-coefficient integer-valued
polynomials. The integrated build and axiom checks remain deferred.

## Integrated verification · 7 December 2026

T12 and T37 are integrated through `Normality.PolynomialDigitCounts`
and `Normality.QuadraticConcatenation` in the workspace root.
A separate AI-assisted scope review confirmed T12's polynomial and
positive-value hypotheses, restoration of the initial digits and
normality at every prefix. It also confirmed T37's inclusive cutoff,
both quadratic sequences, leading zeros, empty word and linear error.
The proofs are independent of one another.

Lean 4.35.0 and Mathlib v4.35.0
(`56a005855ea17e0b0958f73ec801ae140b0a1679`) passed the focused
`lake build Normality.PolynomialDigitCounts Normality.QuadraticConcatenation`
with 9,081 jobs. For the integrated check, the eight unbuilt T22/T15
draft imports were excluded in a temporary copy of `Normality.lean`.
`lake build` on the imported targets passed 9,273 jobs, and
`lake env lean` compiled the temporary root. The workspace root
retains the draft imports. The integrated log includes existing
Agafonov warnings.

`lake env lean ../research/checks/T12-T37-axioms.lean` checked 89
public theorems. Every dependency list is a subset of
`propext`, `Classical.choice`, and `Quot.sound`.
[Focused build](../checks/T12-T37-focused-build.txt) ·
[Scoped root check](../checks/T12-T37-root-build.txt) ·
[Axiom probe](../checks/T12-T37-axioms.lean) ·
[Axiom output](../checks/T12-T37-axioms.txt)
