# LEAN-03 · Core normality theorems

[Ledger](../THEOREM-LEDGER.md) · [Coverage](LEAN-COVERAGE.md) · [Sources](../../library/REFERENCES.md)

**Date and scope.** 4 December 2026. This record covers Borel's metric theorem (T02), base-power invariance (T05), rational-affine invariance (T07), the Piatetski–Shapiro criterion (T09/T31), and the empirical block-entropy characterization (T17). All theorems concern the repository's canonical real expansion or its stated symbolic count with starting indices below the prefix cutoff.

## T02 · Borel's theorem

For a fixed integer base \(b\ge2\) and fixed nonzero integer frequency \(h\), the unit-circle characters with indices \(hb^n\) are pairwise orthogonal. Hence the Haar integral of the squared norm of the normalized sum over \(N>0\) starts is \(1/N\). At the positive square cutoffs \((j+1)^2\), these integrals are summable. Tonelli and finiteness almost everywhere give convergence of the normalized sums to zero along the square cutoffs. For \(q=\lfloor\sqrt N\rfloor\), the gap \(N-q^2\le2q\) and the unit norm of each term give
\[
\left|\frac{S_N}{N}\right|\le \left|\frac{S_{q^2}}{q^2}\right|+\frac{2}{q}
\quad(N\ge1).
\]
This gives convergence along all prefixes. A countable intersection over \(h\), followed by Weyl's criterion, gives the Haar-almost-everywhere conclusion in base \(b\). The quotient map sends Lebesgue measure restricted to each \((j,j+1]\), \(j\in\mathbb Z\), to Haar probability. A countable union of these intervals covers the real line, and another countable intersection over the bases gives absolute normality almost everywhere. This is the modern mean-square proof of the theorem of Borel (R04), as reconstructed in RQ-01. [Lean proof](../../lean/Normality/Borel.lean)

## T09/T31 · Uniform cylinder domination

Fix \(b\ge2\) and assume one finite constant \(C\ge0\) bounds the limiting upper frequencies of every word by \(Cb^{-k}\) at its length \(k>0\). A symbolic stream with an eventually maximal-digit tail would give limiting frequency one to every all-maximal word. Taking \(k\) large contradicts the assumed bound, so the real encoding recovers the stream in the canonical convention.

Each word corresponds to the half-open radix cell of its index. At a fixed level, the cells are disjoint, and a finite union of \(s\) cells has Haar mass \(\#s/b^k\). Summing the upper estimates with a tolerance divided across finitely many terms proves the same \(C\) bound for the union. For a nonnegative continuous test, approximate it by its left-endpoint values on a sufficiently fine fixed grid. The cell estimates then give the upper bound \(C\) times the Haar integral, up to an arbitrarily small error. The approximation precedes the limit in the sample size. This avoids using weak convergence on a half-open cell before establishing a null-frontier property.

Probability measures on the circle are weakly compact. Every weak subsequential limit of the empirical orbit is invariant, by the one-step telescoping argument in T20. The nonnegative test bound implies absolute continuity, using continuous test functions supported inside open neighborhoods of Haar-null compact sets and inner regularity. Haar measure is ergodic for multiplication by \(b\). The Mathlib uniqueness theorem for absolutely continuous invariant probabilities therefore identifies every orbit limit with Haar. Compactness gives the all-prefix convergence. This formalization uses ergodicity and absolute continuity for the block criterion in R34, Theorem 4.6, and its classical interval antecedent in R33, Theorem II, printed p. 52. [Grid bound](../../lean/Normality/GridDomination.lean) · [Invariant limit](../../lean/Normality/OrbitDomination.lean) · [Symbolic criterion](../../lean/Normality/HotSpot.lean)

## T05 and T07 · Changes of base and rational-affine maps

For \(m>0\), a nonnegative test summed over the first \(N+1\) aligned \(b^m\)-starts is bounded by the corresponding full sum over \(m(N+1)\) \(b\)-starts. After normalization, the eventual test domination constant is \(m\). The converse partitions starting indices using quotient and remainder modulo \(m\). Each residue phase of the \(b^m\)-orbit is the image under the Haar-preserving multiplication by \(b^r\), \(0\le r<m\). Summing the upper bounds for all phases gives a common constant for the full \(b\)-orbit. The inequalities cover every prefix. The same argument along a common positive power of two bases gives their equivalence. This is the positive-power result in Schmidt (R50), Theorem 1(A–B), pp. 661–662. [Base-power proof](../../lean/Normality/BasePowers.lean)

For an integer multiplier \(m>0\), its forward implication follows from the Haar-preserving circle map. Conversely, weak limits of the original orbit push forward to Haar under multiplication by \(m\). For a Haar-null compact set \(K\), the full preimage of its image lies inside the union of the \(m\) translates \(K+j/m\). That union is Haar null, so the image is Haar null and the original limit gives \(K\) mass zero. Inner regularity supplies absolute continuity. Invariance and ergodicity then identify the limit with Haar. Reflection handles negative multipliers, and clearing a positive denominator gives the rational scaling equivalence. Under a rational translation with denominator \(m\), the added phases belong to the finite \(m\)-torsion subgroup. Bounding a nonnegative test by the sum over all \(m\) translates gives domination, and the inverse translation gives equivalence. This is the rational-affine result in R68, Theorem 1, p. 51, also recorded in R30, Theorem 2.4, and R10, Theorem 6. [Rational-affine proof](../../lean/Normality/RationalAffine.lean)

## T17 · Empirical block entropy

For each fixed positive length \(k\), the normalized counts for the \(b^k\) words form a probability vector for every \(N>0\). The entropy is the finite sum of the continuous function \(p\mapsto-p\log p\), with its value zero at zero. The entropy of the uniform vector is \(k\log b\). By strict concavity and equality in Jensen's inequality, this value forces a probability vector to be uniform. If the empirical entropies tend to \(k\log b\), compactness of the finite-dimensional probability cube and continuity force every subsequential limit to be uniform. The converse follows from continuity and convergence of every coordinate. This fixed-length characterization is described in R14, §2.1, with related finite-state context in R46. [Block-entropy proof](../../lean/Normality/BlockEntropy.lean)

## Controls and scope review

- T02 fixes \(b\) and \(h\) before the limit. Its countable intersections are measure statements and give no pointwise estimate for \(\pi\). Rational inputs may fail Weyl cancellation, consistently with their being a measure-zero set.
- In T05 the identity power \(m=1\) is permitted, as are common powers between \(2,16\) and \(3,9\). The argument applies to dependent bases and makes no claim of equivalence between independent bases. T07 permits \(q<0\), denominators with prime factors in the base, and \(r=0\). An affine image of a rational is rational and remains nonnormal in both directions. The zero multiplier is excluded.
- An eventually periodic stream may give nonvanishing frequency to words whose expected frequencies decay exponentially. This violates uniform domination and tests the use of a single \(C\). For T17, a balanced alternating binary stream has maximal one-digit entropy but lacks maximal two-digit entropy. Requiring each fixed length is essential. No assumption requires a joint limit in \(k,N\).
- Separate read-only mathematical reviews checked the six ledger statements and the proof scopes. They checked canonical ambiguity, finite-kernel null sets, positive-square interpolation, countable Haar transfers, and the Jensen equality case. Build and declaration-axiom checks are recorded separately.

## Build and axiom verification

The root `lake build` passed all 9,090 jobs using Lean 4.35.0 and Mathlib v4.35.0 at `56a005855ea17e0b0958f73ec801ae140b0a1679`. An earlier integration build exposed a collision between generated names for module-local circle probability instances. Giving those instances distinct names resolved the collision. Running `lake env lean ../research/checks/LEAN-03-normality-core-axioms.lean` from `lean/` reported only `propext`, `Classical.choice` and `Quot.sound` for all 13 declarations.

[Build log](../checks/LEAN-03-normality-core-root-build.txt) · [Axiom script](../checks/LEAN-03-normality-core-axioms.lean) · [Axiom audit](../checks/LEAN-03-normality-core-axioms.txt)
