# T25 · Gauss measure and continued-fraction normality

The ledger target is existence of a point that is both absolutely normal and
continued-fraction normal. Becher and Yuhjtman explain the almost-everywhere
intersection on pp. 1–2 of the local R20 full text. Their Theorem 1 additionally
constructs a point by an algorithm with an operation bound. The existence
target can use the metric argument. [Local source](../../library/Becher%20and%20Yuhjtman%20%282019%29.pdf)

The first draft, [ContinuedFractionMeasure.lean](../../lean/Normality/ContinuedFractionMeasure.lean),
uses the Gauss map $T(x)=\{1/x\}$, the digit $\lfloor 1/x\rfloor$ and the
density $(\log 2)^{-1}(1+x)^{-1}$ on the unit interval. The orbit is defined
through zero to keep the map total. Positive-digit words on irrational points
are the relevant cylinders. Endpoints and the rational termination set have
Lebesgue measure zero. The draft includes cylinder measurability, the
subinterval mass formula and two-way absolute continuity with restricted
Lebesgue measure.

## Measure preservation

[Inverse-branch masses](../../lean/Normality/GaussInvariance.lean) formalizes
the inverse branch \(y\mapsto1/(n+1+y)\) for \(n\ge0\). For \(0\le a\le b\le1\)
its image of \([a,b)\) is the half-open interval
\(((n+1+b)^{-1},(n+1+a)^{-1}]\). On \((0,1]\) the branches partition the
preimage of \([a,b)\) disjointly. The omitted point \(0\) has zero mass.
In units of \((\log 2)^{-1}\) the branch mass is
\[
\log\frac{n+1+b}{n+1+a}-
\log\frac{n+2+b}{n+2+a}.
\]
The finite sum telescopes and the terminal logarithm tends to zero.
[Measure preservation](../../lean/Normality/GaussMeasurePreserving.lean)
clips arbitrary real half-open intervals to \([0,1)\) and extends the
equality of interval masses to equality of finite measures.

## From cylinder limits to existence

[Continued-fraction normality](../../lean/Normality/ContinuedFractionNormality.lean)
proves that irrational orbits have positive digits, identifies each cylinder
visit with the matching block of digits, and identifies the normalized
count with a Birkhoff average of the cylinder indicator. The conditional
existence theorem combines the countably many fixed-word limits with T02.
It uses absolute continuity to remove rational endpoints and preserve
almost-everywhere absolute normality on the Gauss probability space.

The focused pinned build of this chain passed with 9,059 jobs. Separate
AI-assisted scope review checked the overlap convention, endpoints, and
countable probability intersection. The review found a norm mean ergodic
theorem in the pinned Mathlib, along with Birkhoff average identities and
the general ergodicity API. It found no pointwise ergodic theorem or
Gauss-map ergodicity proof for this argument.

## Initial metric proof plan

Ergodicity needs further proof, for example using shrinking continued-fraction
cylinders, distortion estimates for inverse branches and a differentiation
argument for an invariant set. The needed pointwise ergodic theorem also
needs to be formalized or replaced by a direct cylinder-frequency argument.
The ultimately required limit fixes one positive word before taking the
prefix length to infinity. The set of finite positive words is countable.

## Ergodicity and the pointwise limit

[GaussBranchGeometry.lean](../../lean/Normality/GaussBranchGeometry.lean)
writes each length-\(n\) inverse branch as a fractional-linear map
with denominator \(ct+d\), \(0\le c\le d\), \(d\ge n\), and determinant
of absolute value one. On the closed unit interval the branch is
Lipschitz at scale \(r=d^{-2}\). The Jacobian formula gives the lower
image-volume bound \(r/4\) times the original volume.

[GaussErgodicity.lean](../../lean/Normality/GaussErgodicity.lean) applies
these estimates to a measurable invariant set \(A\). If both \(A\) and
its complement have positive Gauss measure, choose an irrational
Lebesgue density point \(x\) of the complement inside the unit interval.
For every positive \(n\), one length-\(n\) branch reaches \(x\) at its own
irrational tail. The branch maps \(A\cap(0,1)\) into
\(A\cap\overline B(x,r)\) by invariance and the Lipschitz bound.
Consequently the proportion occupied by \(A\) in each such ball is at
least \(\operatorname{vol}(A\cap(0,1))/8>0\). The radii tend to zero,
contradicting the density theorem. This proves Gauss-map ergodicity.

[GaussErgodicCriterion.lean](../../lean/Normality/GaussErgodicCriterion.lean)
applies the [pinned R91 Birkhoff proof](../../library/external/fractal-geometry-1741b62/README.md)
to the indicator of one fixed cylinder. Its integral is the cylinder’s
Gauss measure and its Birkhoff average is the overlapping word count
divided by the prefix length. The countable intersection with the
absolutely normal set yields the ledger’s existence statement. The
algorithmic result in R20 has a stronger scope.

A separate AI-assisted scope review checked the determinant recurrence,
the derivative and measure bounds, irrational endpoints, the density
contradiction, and the order of the fixed-word and prefix quantifiers.

Lean 4.35.0 and Mathlib at `56a005855ea17e0b0958f73ec801ae140b0a1679`
were used throughout. From `lean/`, the checks were
`lake build Normality.GaussErgodicity`, `lake build`, and
`lake env lean -j 1 ../research/checks/T25-axioms.lean`.
The pinned focused build passed 9,063 jobs and the integrated root build
passed 9,243 jobs. The audit checked 29 public theorems and the
transitive axiom sets of 108 declarations across the four new modules.
Only Lean’s standard foundational axioms appear.
[Root build](../checks/T25-root-build.txt) · [Axiom output](../checks/T25-axioms.txt) · [Audit source](../checks/T25-axioms.lean)
