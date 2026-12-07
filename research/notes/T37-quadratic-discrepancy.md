# T37 · Quadratic numeral word counts

Fix an integer base \(b\ge2\), a word length \(k\), and a word \(w\). Write
\(P(n)=n^2+\delta n\), with \(\delta=0\) or \(1\). The target is the internal
count over \(1\le n\le X\) with main term \(2b^{-k}X\log_b X\) and error
\(O(X)\). The local source is Nakai and Shiokawa, *Discrepancy estimates
for a class of normal numbers* (R52), p. 272 and pp. 276–278.
[Local bibliography](../../library/REFERENCES.md)

## Lean checkpoint

- [NumeralResidueWindows](../../lean/Normality/NumeralResidueWindows.lean)
  proves the exact residue test and reindexes each finite count by the
  number \(s\) of trailing digits. A word with value \(v\) corresponds to
  \([v b^s,(v+1)b^s)\) modulo \(b^{s+k}\). The fixed-length digit encoding
  retains leading zeros.
- [QuadraticNumeralCounts](../../lean/Normality/QuadraticNumeralCounts.lean)
  exchanges the cutoff and position sums for \(k>0\). At fixed \(s\), the
  additional condition is \(P(n)\ge b^{s+k-1}\). It also proves the
  deterministic window-mass estimate and the transfer from an eventual
  linear discrepancy against that mass to the stated main term. At
  \(k=0\), the empty-word count equals the deterministic mass directly.
- [QuadraticCharacterSums](../../lean/Normality/QuadraticCharacterSums.lean)
  proves the complete quadratic sum bound
  \(|S(a,c;q)|^2\le q\gcd(q,2a)\), Fourier completion, zero-mode
  subtraction, periodicity and the geometric interval
  coefficient bound, and the finite nonzero-mode estimate for the
  complete-period discrepancy. A bounded remainder costs at most
  its length.
- [QuadraticInverseCells](../../lean/Normality/QuadraticInverseCells.lean)
  proves existence and uniqueness of nonnegative quadratic preimages.
  For complete equal-width output cells it telescopes inverse-width
  discrepancy and bounds the error from rounding each selected
  preimage interval to integers. It also bounds the discrepancy of a
  clipped cell by its inverse-width bound plus one unit for rounding.

## Full statement checked in a focused build

[QuadraticFrequencyBounds](../../lean/Normality/QuadraticFrequencyBounds.lean)
bounds the complete-period discrepancy by
\(3\sqrt{2q}\sqrt{\sqrt q}(1+\log q)\). It uses the complementary-divisor
pairing and the finite harmonic sum over multiples. Shifting the input
interval preserves the complete-period sum and leaves a remainder of
length less than \(q\). The relative complete-period bound is summable
over the powers of a fixed base. When \(q\le X\), the sum of the remainder
bounds is also linear in \(X\).

The inverse-cell argument partitions every natural input interval by
the output quotient. Complete cells telescope, and at most two
clipped cells contribute. On \([A,B)\) the error is at most
\(P(B)/q+2+3q/(2A+\delta)\). The same-cell case uses one clipped cell.
For a legal position the first input satisfies \(P(A)\ge q/b\), and
\(q\le bP(X)\). Taking \(B=X+1\), the large-modulus bounds sum to a
linear error via the reciprocal and square-root geometric sums.

[QuadraticPositionCounts](../../lean/Normality/QuadraticPositionCounts.lean)
identifies both the word count and its expected mass with these
position sums. Its theorem `quadraticNumeralCount_asymptotic` proves
the full T37 formula over all natural cutoffs for the two quadratics,
with an eventual bound in Lean. The base, length and word are fixed
before taking the limit. The empty word uses the deterministic mass
estimate directly. [Focused build](../checks/T37-positions-focused-build.txt)

## Scope checks

Earlier separate AI-assisted review covered the residue identity,
leading zeros, the gcd factor, the zero mode and the underlying
inverse-width argument. The new complete proof was self-audited by
checking the positive input threshold, the inclusive cutoff \(X\),
the residue interval with upper endpoint equal to the modulus, the
clipped and complete cell bounds and the final normalization. A finite
control compared the direct and clipped-cell counts in 18,104 cases
across bases 2 through 5, cutoffs 0 through 30 and both quadratics.
The integrated build and combined axiom audit remain deferred to the
completed batch.

## Integrated verification · 7 December 2026

T37's `quadraticNumeralCount_asymptotic` and the quadratic normality
corollary are imported through `Normality.QuadraticConcatenation`.
The pinned focused and scoped root checks and the combined 89-theorem
axiom audit passed. A separate AI-assisted scope review confirmed
both quadratic cases, the inclusive input cutoff, the full word
scope and the eventual linear error. [Build scope and evidence](T12-polynomial-concatenation.md#integrated-verification--7-december-2026)
