# T06 · Prescribing the normal bases

Schmidt’s R51 theorem on printed p. 299 partitions the integer bases
\(2,3,\ldots\) into two classes. Each pair of bases related by a rational
power must lie on the same side. The theorem asserts the existence of a
real normal at every base on the first side and nonnormal at every base
on the other. For positive integers greater than one, the rational-power
condition amounts to equality of positive integer powers. [Local source](../../library/Schmidt%20%281962%29.pdf)

[BasePrescription.lean](../../lean/Normality/BasePrescription.lean)
models the eligible bases and proves that the common-power relation is
an equivalence. The normal bases of any real form a union of these classes
by T05. T01 and T02 realize the empty and full prescriptions respectively.
The pinned focused build completed with 9,059 jobs.

The mixed case requires simultaneous construction across inequivalent
bases. A same-base shift or common-power transfer only compares bases
within one class. A measure-one existence argument for absolute normality
cannot also force exceptions in prescribed other bases. The next
formalization input is the cross-base estimate in Schmidt’s preparatory
lemmas in §2 and its use in the interval construction. The positive-base
quantifier in the final theorem ranges over the entire prescribed set.

## Cross-base proof checkpoint

[SchmidtRadix](../../lean/Normality/SchmidtRadix.lean) proves that two
bases have a common positive power exactly when their prime exponent
vectors are proportional. When they have unequal prime supports or
different proportions, two prime exponents witness independence.

[SchmidtDigitAverages](../../lean/Normality/SchmidtDigitAverages.lean)
factors the finite Fourier sum over independent digit choices.
For an even alphabet, pairing consecutive digits bounds each
factor by the corresponding cosine. The mean-square bound applies
this to every pair of frequencies, and the counting lemma converts
a small average into at least half of the extensions meeting the
threshold. It also proves the pointwise exponential bound in the number
of adjacent digit pairs that are neither all zero nor all maximal. The
cosine pairing uses even alphabets, as in R09 §3.3.
[Focused build](../checks/T06-schmidt-focused-build.txt)

The remaining analytic premise is uniform decay of the cosine products
at independent radix powers (R51 Hilfssatz 5, R09 Lemma 3.15).
The mixed-spectrum construction still needs this estimate, its
application with the precision cutoffs in R09 Lemma 3.17, and the
simultaneous limiting construction. The finite identities alone do
not supply the cross-base decay.

The local R51 scan, printed pp. 300–304, reduces the cosine-product
estimate to a count of adjacent digit pairs away from the all-zero
and all-maximal pairs. Its preceding lemmas use a prime-power
multiplicity bound and count exceptional numerals. These are the
next arithmetic steps.

A separate AI-assisted review checked the finite averages against
R09 §3.3. When applying Lemma 3.17, the last digit in the finite
product uses the source base (s)'s precision. The half-count
threshold follows from dividing the full energy bound by the
target scale (J^{2-c/2}). The base-2 case needs separate handling
because its even restricted-digit alphabet would be empty.

## Prime-power and exceptional-pair estimates

- [SchmidtPrimePowers](../../lean/Normality/SchmidtPrimePowers.lean)
  synchronizes prime-to-(p) factors by passing to a common positive
  power modulo (p), or modulo four when (p=2). Lifting the exponent
  gives the congruence-fiber bound
  ((s/p)^k p^{v_p(ell)+v_p(a-c)}) on (0le i<s^k) for integral
  values (u_i c^i=ell a^i), with normalized factors (c<a).
- [SchmidtPairCounts](../../lean/Normality/SchmidtPairCounts.lean)
  bounds the number of residues with few good disjoint pairs using a
  generating function. For fixed (s) there is (J>0) such that at
  most ((15/4)^m) residues modulo (s^{2m}) have at most
  (lfloor m/J
floor) good pairs. Since (15/4<4), this saving
  suffices even for (p=2). The file combines the count and the
  congruence-fiber bound for an integral rational progression.
- [SchmidtNormalization](../../lean/Normality/SchmidtNormalization.lean)
  strips the maximal whole power of (s). At least one prime
  (pmid s) has residual valuation below (v_p(s)). Within a
  fixed index class for that prime, two normalized terms with this
  same witness satisfy the rational progression identity. The module
  also checks the high-quotient identities for zero and maximal-digit
  runs. [Focused build](../checks/T06-prime-pairs-focused-build.txt)

The separate AI-assisted review checked the prime-power and counting
arguments against R51 Hilfssätze 1–2 and identified the remaining
uniformity step. Finite exact arithmetic also checked 3,910 instances
of the normalized progression identity across five ordered base pairs.

To complete R51 Hilfssatz 3, partition the indices by a chosen
minimizing prime and their residue modulo (v_p(s)f_p), where
(f_p) is the common exponent used for the prime-to-(p) factors.
Start each class at its least index. The residual valuation there is
bounded by (v_p(s)), uniformly in the starting multiplier. For Hilfssatz 4, transfer the good-pair bound above the digit
cutoff by finding a long run of zeros or maximal digits. The quotient
identities supply the arithmetic of the carry or borrow. The formal
run-length and adjacent-pair preservation estimates remain open.
Hilfssatz 5 and the simultaneous mixed-spectrum construction still
depend on those estimates.


## 7 December 2026 · Uniform cross-base decay checked

[SchmidtUniform](../../lean/Normality/SchmidtUniform.lean) groups
normalized terms by a minimizing prime and their index remainder.
The smallest index in each class gives the initial multiplier with
bounded valuation. Summing the residue estimate against the
exceptional pair count gives a factor \((15/16)^m\) at radix range
\(s^{2m}\). Taking the least such range above the requested prefix
then gives a power saving with threshold proportional to \(\log N\).
This establishes the quantitative content of R51 Hilfssatz 3.

[SchmidtCutoff](../../lean/Normality/SchmidtCutoff.lean) finds a
constant run of bad pairs by splitting the eligible positions into
disjoint blocks. A zero run permits a direct shift. A maximal run
borrows one unit from the high quotient; decrement can affect at
most two good pairs. [SchmidtCutoffEstimate](../../lean/Normality/SchmidtCutoffEstimate.lean)
chooses blocks of size \(M\) with \(M^3\le N<(M+1)^3\).
After discarding at most \(sM^2\) early indices, the initial
multiplier in each block is at least \(s^{K+M^2}\).
The resulting power saving is uniform in the digit cutoff \(K\)
and in \(\ell\ge s^K\), as required by Hilfssatz 4.

[SchmidtCosineDecay](../../lean/Normality/SchmidtCosineDecay.lean)
uses the product bound per good pair, then sums over exceptional and
nonexceptional indices. For each fixed pair of multiplicatively
independent bases there are \(0<\varepsilon<1/2\) and \(C\ge0\)
such that for every positive \(N\) and every \(\ell\ge s^K\),
the sum of infinite absolute cosine products starting at exponent
\(K+1\) is at most \(CN^{1-\varepsilon}\). This is the decay
estimate needed from R51 Hilfssatz 5 and R09 Lemma 3.15.
The Lean statement uses a base-dependent leading constant and
nonconstructive existence. [Focused build](../checks/T06-decay-focused-build.txt)

The uniform decay addresses the analytic part of T06. The open
construction gate is to choose compatible restricted-digit extensions
through countably many stages and show that their limit has the required
Weyl limits at every prefix and the required digit obstruction in every
excluded common-power class.

## 7 December 2026 · Full spectrum theorem verified

[`exists_normalBaseSpectrum_eq`](../../lean/Normality/SchmidtSpectrum.lean)
proves that every set of bases at least two that is closed under common
positive powers is the exact normal-base spectrum of a real number.
The converse is [`normalBaseSpectrum_saturated`](../../lean/Normality/BasePrescription.lean).
Together they give the existence and necessity statements for the
prescribed spectra. The formal result matches the printed R51 Satz
on p. 299. R09 supplies the finite averaging method. Its stronger
computability and simple-nonnormality conclusions are outside this
ledger row.

### Finite stage and passage to the limit

1. [SchmidtCosineTail](../../lean/Normality/SchmidtCosineTail.lean) bounds the omitted cosine tail below by (1/2) once its first phase coefficient has magnitude at most (1/4). This transfers the infinite decay estimate to the finite digit-choice product at the source radix's precision.
2. [SchmidtWeylEnergy](../../lean/Normality/SchmidtWeylEnergy.lean) expands the restricted-digit Weyl energy, bounds near-diagonal pairs directly, and applies uniform decay along each remaining offset. The normalized energy budget gives a common extension for all tests in a fixed finite family.
3. [SchmidtStageSelection](../../lean/Normality/SchmidtStageSelection.lean) uses the common scale (2^{n^2}), rounding to a radix precision by the ceiling logarithm. Stage lengths tend to infinity, their relative gaps tend to zero, and trimming finitely many test positions handles the precision guards. The geometric phase bound in [SchmidtStages](../../lean/Normality/SchmidtStages.lean) carries a finite estimate to every real in the chosen cell with a bounded added error.
4. [SchmidtSchedule](../../lean/Normality/SchmidtSchedule.lean) waits for each run's finite family of estimates, at least doubles successive run starts, and revisits each excluded source base arbitrarily late. [SchmidtNestedCells](../../lean/Normality/SchmidtNestedCells.lean) admits changes of radix inside the previous cell and gives one real in every half-open cell. Strict decrease of right endpoints preserves the canonical digit interpretation.
5. Each allowed base and positive frequency belongs to all sufficiently late test families. Conjugacy handles negative frequencies. The whole-stage bounds and vanishing relative gaps give Weyl cancellation at every prefix. For each excluded source base, the last digit is absent through the interior stages of its recurring runs. These digit intervals occupy at least a quarter of their ending prefixes eventually, contradicting the single-digit frequency limit. [SchmidtSpectrumObstruction](../../lean/Normality/SchmidtSpectrumObstruction.lean) formalizes the contradiction and transfer through common powers. Checking bases at least three suffices because base two shares a positive power with base four.

### Verification and scope

The pinned Lean 4.35.0 / Mathlib v4.35.0 environment used Mathlib
revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. The focused
`lake build Normality.SchmidtSpectrum` passed 9,084 jobs. [Focused build](../checks/T06-spectrum-focused-build.txt)
After
importing it from `Normality.lean`, `lake build` passed 9,264 jobs
with warnings in previously integrated modules. The command
`lake env lean ../research/checks/T06-axioms.lean` checked 109 public
theorems in the T06 chain. Each uses a subset of `propext`,
`Classical.choice`, and `Quot.sound`. In particular the exact
spectrum theorem uses those three axioms. [Root build](../checks/T06-root-build.txt) ·
[Axiom probe](../checks/T06-axioms.lean) · [Axiom output](../checks/T06-axioms.txt)

Separate AI-assisted reviews checked the uniformity, the digit cutoff,
the exact spectrum statement, both inclusions, and the endpoint and
all-prefix arguments against the local R51 and R09 sources. The final
review compared the statement directly with R51 p. 299. Expert
validation was outside this check. T06 is a formalization of an
established result.
