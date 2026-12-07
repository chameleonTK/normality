# T21 · Cantor-measure normality in independent bases

Cassels’s R67 theorem, p. 95, uses the ternary digits zero and one.
It transports Lebesgue measure using the real obtained by reading the
same digits in base two. The dyadic ambiguity is countable. Thus the
digit law is the fair independent product law. Cassels states the
simultaneous conclusion for bases \(b>1\) other than powers of three.
For integer bases, these are exactly the bases multiplicatively
independent of three. The simultaneous single-digit wording in the
introduction also yields full normality by applying the result to
every positive power of the fixed base and using the power criterion.
[Local Cassels scan](../../library/Cassels%20%281959%29.pdf)

The [Lean draft](../../lean/Normality/CantorNormality.lean) models the
fair product law on binary streams and its two pushforwards under the
ternary digit maps. It proves that the map for zero and two is twice
the map for zero and one, and that its pushforward is supported by the
usual Cantor set. It uses measurability of the fixed-base normal set
and T07 to transfer the almost-everywhere fixed-base statement in
either direction. The pinned focused build passed with 9,059 jobs.

The arithmetic input remains the fixed-frequency cancellation theorem
under the fair digit law for a base multiplicatively independent of
three. The transport and countability steps do not establish that
estimate. Keep the base and the nonzero frequency fixed before the
prefix limit. Once all fixed-base conclusions are available, a
countable intersection gives the simultaneous statement.

## 7 December 2026 · Cancellation and simultaneous normality

Fix a base (b) with no common positive power with 3, and a positive
Fourier frequency (h). [CantorFourier](../../lean/Normality/CantorFourier.lean)
restricts the fair product law to finitely many digits, integrates the
independent phase factors, and passes to the infinite cosine bound by
dominated convergence. The first cosine uses denominator 3.

[CantorSecondMoment](../../lean/Normality/CantorSecondMoment.lean)
expands the squared prefix sum and groups off-diagonal terms by the
positive index difference (d). The multiplier at lag (d) is
(h(b^d-1)), which is positive. T06 at cutoff zero bounds the sum
over the remaining index uniformly in that multiplier. The diagonal
contributes at most (N). Summing the lag estimates gives
(O_b(N^{2-arepsilon})) for the integrated square of the unnormalized
prefix sum.

[MetricPowerDecay](../../lean/Normality/MetricPowerDecay.lean) chooses
prefixes ((n+1)^a) with (aarepsilon>1). The normalized second
moments are summable along those prefixes, so their squared averages
are summable almost everywhere. The prefix ratios tend to one, and
the bounded-prefix interpolation theorem recovers every cutoff.
[CantorIndependentBases](../../lean/Normality/CantorIndependentBases.lean)
handles negative frequencies by conjugation and applies Weyl's
criterion after a countable intersection over frequencies. Multiplication
by two transports normality to the zero-two convention, and a second
countable intersection gives one conull event for all admissible bases.

**Controls and scope review.** Base 2 is admissible by unique
factorization. Base 3 and its positive powers are excluded. The
zero-two ternary expansion omits digit 1 except for canonical endpoint
ambiguities, which are rational and nonnormal. A constant bit stream
also gives a rational, consistent with the almost-everywhere
quantifier. Cassels's printed theorem on p. 95 uses the zero-one law
and states simultaneous simple normality. Applying that formulation
to the positive powers of each admissible base gives the full
normality scope. A separate AI-assisted reviewer checked the local
scan, Fourier factorization, lag coverage, prefix interpolation,
and both countable intersections.

### Verification

Pinned Lean 4.35.0 and Mathlib v4.35.0
(`56a005855ea17e0b0958f73ec801ae140b0a1679`) passed the focused
`lake build Normality.CantorIndependentBases` (9,081 jobs) and the
integrated `lake build` (9,297 jobs). Running
`lake env lean ../research/checks/T21-axioms.lean` checked 12 public
theorems. All dependencies are among `propext`, `Classical.choice`,
and `Quot.sound`.
[Focused build](../checks/T21-focused-build.txt) ·
[Root build](../checks/T21-root-build.txt) ·
[Axiom output](../checks/T21-axioms.txt)
