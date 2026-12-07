# RQ-14 · Parallel Lean tasks

[Research routes and sources](RQ-14-pi-normality-roadmap.md) · [Backlog](../AGENT-TODO.md) · [Lean coverage](LEAN-COVERAGE.md)

## How to read the tasks

One checkbox is one proof obligation. The dependency in parentheses names the input theorem or earlier task. **Ready** tasks can start independently with the current repository. Other checkboxes become ready when their listed dependencies are checked. The open mathematical questions below each group describe the missing links to π. A conditional implication can be completed while its hypothesis remains open.

Use Lean 4.35.0 and Mathlib v4.35.0. Record the exact theorem statement and declaration, its source or local argument, the root `lake build` result, and the output of `#print axioms`. Each accepted theorem has a complete Lean proof and only the standard permitted foundational dependencies. A source annotation, experiment or checked definition records progress at that scope. Use disjoint proof modules for independent tracks where practical and integrate root imports after the component builds.

- [x] **T43.** Canonical real digits, shift and prefix floor.
- [x] **T44.** Word-to-index bijection and exact grid-cell visit counts.
- [x] **T26.** Exact tail and transfer of weak empirical convergence under decaying forcing.
- [x] **T20 and T08.** Single-orbit limit invariance and zero-density substitution transfer.

## WAL and FOU · Distribution criteria

- [x] **WAL-01.** Partition the visits to $[0,a/b^k)$ into cells indexed by $j<a$, including the empty and full grids. See `belowCount_radixOrbit_eq_sum`.
- [x] **WAL-02.** Pass the finite sum to its limit $a/b^k$ at fixed $k$. See `tendsto_belowFrequency_radixGrid`.
- [x] **WAL-03.** Squeeze the frequency of $[0,t)$ between adjacent grid endpoints, with the prefix limit taken at a fixed level. See `tendsto_belowFrequency_radixOrbit`.
- [x] **WAL-04.** Subtract the initial-interval limits and prove Wall's equivalence. See [T03](LEAN-03-wall-rational.md).
- [x] **FOU-01.** Lean proves fractional-part invariance and the character multiplication rule in [`FourierCharacters.lean`](../../lean/Normality/FourierCharacters.lean).
- [x] **FOU-02.** Reuse and audit Mathlib's character separation and conjugation, and its dense Fourier span.
- [x] **FOU-03.** Extend convergence on characters to all continuous tests. See `tendsto_probabilityMeasure_iff_fourier`.
- [x] **FOU-04.** For bounded real or complex sequences, normalized means at increasing sampled cutoffs with successive ratios tending to one extend to all prefixes. [Proof and checks](LEAN-03-long-and-prefix-interpolation.md#fou-04--arbitrary-prefixes).
- [x] **FOU-05.** T53 verifies the weights $1-r/H$, the actual lag overlaps, and the radix lag phase. [Proof and controls](RQ-14-FOU-05-weighted-differencing.md).
- [x] **FOU-06.** Apply Portmanteau to arcs with Haar-null frontier and derive Weyl's sufficient direction.
- [x] **FOU-07.** Approximate continuous circle tests by step functions on a fixed grid and derive Weyl's necessary direction. See [T04](RQ-14-bbp-weyl-reduction.md).

**Open for π.** Supply an independent cancellation bound for each fixed $h\ne0$ at π, or independent correlation estimates strong enough for FOU-05. Changing the frequency by taking a fixed lag does not supply cancellation.

## BBP and REC · BBP residues and the specific forced orbit

- [x] **BBP-01.** Combine the four BBP terms with positive denominators. See `bbpCoefficient_eq_ratPoly`.
- [x] **BBP-02.** Integrate the geometric series with a summable majorant, uniformly for all nonnegative integer exponents. See `hasSum_bbpIntegral`.
- [x] **BBP-06.** Verify the canceled quartic and its partial fractions on $[0,1]$. See `bbp_integrand_eq_quartic` and `bbp_integrand_eq_partialFractions`.
- [x] **BBP-07.** Evaluate the exact logarithm and arctangent endpoints. See `bbp_integral_eq_pi`.
- [x] **BBP-03.** Combine the four integrated series. See `hasSum_bbp_pi` and the [proof record](RQ-14-bbp-fourier-foundations.md).
- [x] **BBP-04.** Verify the exact signed split below at each cutoff and $|T_n|\le1/[15(n+1)^2]$.
- [x] **BBP-05.** Bound the normalized Fourier difference by the mean of $2\pi|h||T_n|$ and prove the residue criterion for base-16 normality. T58–T59 verify the finite endpoint certificate for the interval route. An asymptotic estimate of the candidate endpoint count remains open. See [T48](RQ-14-bbp-weyl-reduction.md).
- [x] **REC-01.** Prove that every periodic circle point has a rational representative. See `exists_ratCast_of_circleMul_periodic`.
- [x] **REC-02.** T55 proves exact tail membership for a radix orbit approaching a finite set, rationality of the encoded point after T26 transfer, and exclusion for the BBP recurrence. [Proof and controls](RQ-14-REC-02-finite-attractors.md).
- [x] **REC-03.** Verify the shifted BBP coefficient, its quadratic decay and the exact encoded point. T26 yields the [circle equidistribution transfer](../../lean/Normality/BBPOrbit.lean).
- [x] **REC-04.** T56 verifies base-16 normality of π conditional on the explicit strong dichotomy for its BBP recurrence. The premise remains open. [Proof](RQ-14-REC-02-finite-attractors.md#forced-orbits-and-the-conditional-bbp-conclusion).
- [x] **REC-05.** T57 proves that a dense circle radix orbit hits every word’s cell by taking its nonempty open interior. [Proof](RQ-14-REC-02-finite-attractors.md#dense-orbits-and-word-occurrence).

For BBP-04, put $(r,c_r)\in\{(1,4),(4,-2),(5,-1),(6,-1)\}$. The exact targets are

$$R_n=\sum_{j=0}^{n}\sum_r c_r\frac{16^{n-j}\bmod(8j+r)}{8j+r},\qquad T_n=\sum_{j>n}16^{n-j}\sum_r\frac{c_r}{8j+r},\qquad \{16^n\pi\}=\{R_n+T_n\}.$$

**Open for π.** Prove cancellation for $R_n$, or prove a direct count or a strong dichotomy for the forced orbit. Proving the weak dichotomy or the exact-digit identity is a distinct intermediate result.

## BEL and ALT · Alternative formulas

- [x] **BEL-01.** For absolutely summable $(-1)^n f(n)/B^n$, $B>1$, prove the paired sum with coefficient $f(2j)-f(2j+1)/B$ and base $B^2$. (Adjacent finite sums and subsequence convergence.) [Verified proof](LEAN-prefix-and-radix.md).
- [x] **BEL-02.** Apply BEL-01 to Bellard's $B=2^{10}$ formula and produce the rational coefficient and denominator factors for base $2^{20}$. (BEL-01, R77 equation (1).) [Verified proof](LEAN-prefix-and-radix.md).
- [ ] **BEL-03.** Reconstruct the identity with π from the logarithm/Machin calculation and prove its exact residue/tail formula. Compare the denominators and endpoint error budgets with BBP-04. (BEL-02, R77.)
- [ ] **ALT-01 · Ready.** Encode the precise rational-linear Machin-type arctangent family. Check the primitive-base hypotheses for 3 and 10 and pin down the excluded ansatz as an explicit theorem target. (R78, Definition 1 and Theorem 7.)
- [ ] **ALT-02.** For one exact arctangent or factorial series for π, prove a truncation error bound and derive a sufficient interval certificate for a block in base 3 or in base 10. Then list exactly what denominator/tail estimate would hold at all cutoffs. (Selected identity plus T43–T44.)

**Open for π.** Extract a useful asymptotic estimate from Bellard or a representation in an independent base. R78's exclusion limits one search family. An identity for π² or π times an irrational factor needs its own normality transfer to π.

## HOT · Hot spots and local visit bounds

- [x] **HOT-01.** T58 bounds the full finite circle count error by the union of the closed endpoint neighborhoods at each start, including wraparound. [Proof and controls](RQ-14-HOT-01-endpoint-visits.md).
- [x] **HOT-02.** The all-zero word has frequency 1 and ratio $b^k$. The stream obeys the length-dependent bound for every word and is nonnormal. [Lean proof](../../lean/Normality/HotSpotControls.lean).
- [x] **HOT-03.** The same domination factor applies to every fixed radix-grid union. The invariant-limit argument gives the Piatetski–Shapiro implication (T09/T31). [Proof and checks](LEAN-03-normality-core.md#t09t31--uniform-cylinder-domination).
- [ ] **HOT-04.** Formalize the strong criterion with $\liminf_{k\to\infty}\limsup_{N\to\infty}$ along each infinite stream's nested cylinders. Verify it first on the source's Stoneham example before specializing a π criterion. (R37 Theorem 3.5 and §4.)
- [x] **HOT-05.** T59 completes the finite gate with an exact integer certificate for the candidate endpoint count at fixed hexadecimal length. A sublinear count for each fixed cell or a common hot-spot constant remains an independent estimate. [Proof and controls](RQ-14-HOT-01-endpoint-visits.md).
- [ ] **HOT-05 quantitative follow-up.** Use the [PaperLib closed-arc estimate](RQ-15-paperlib-frontier.md#hot-05--a-fourier-bound-for-the-existing-endpoint-certificate) on the scaled residue phase. Port the estimate or reproduce its proof and bound the frequency-weighted aggregate independently of T48's cancellation hypothesis.

**Open for π.** Prove the true visit bound at all required intervals or all relevant shrinking chains. A bound for one fixed length can be retained as a smaller result.

## DEN · Rational orbits and incomplete modular sums

- [x] **DEN-01.** For $m\ge2$, show that $b^j/(b^m-1)<1/b$ for $0\le j<m-1$. Hence the first $m-1$ digits are zero and the absolute digit-1 discrepancy divided by $m-1$ is $1/b$. (T43 or rational digit arithmetic, RQ-05.) [Verified proof](LEAN-prefix-and-radix.md).
- [x] **DEN-02.** Prove the exact residue representation, modular step and grid-interval cross-product test for $a/q$. See [`RationalOrbits.lean`](../../lean/Normality/RationalOrbits.lean).
- [ ] **DEN-03.** Separate base-prime factors from the reduced denominator. Prove the known complete-cycle estimate in one prime or prime-power family using the multiplicative order. (DEN-02, RQ-05.)
- [ ] **DEN-06.** Use the residue recurrence to verify that the period for $1/(b^m-1)$ is exactly $m$, with no earlier repeated start. (DEN-02.)
- [ ] **DEN-04.** Verify a partial-cycle exponential-sum lemma for one fixed-prime-support family, including its dependence on the cutoff, modulus and frequency. Reproduce one Stoneham proof input before attempting a wider family. (DEN-03, R11 or R76.)
- The [prime-modulus completion benchmark](RQ-15-paperlib-frontier.md#den-0305--prime-modulus-benchmark-and-the-cost-of-completing-a-partial-orbit) makes the needed twisted sums explicit and gives the range in which a square-root bound yields a saving. The varying-modulus BBP phase still requires its own estimate.
- [ ] **DEN-05.** Split the relevant BBP/alternative denominator set into the family covered by the lemma and its complement. Derive the exact error term contributed by the complement and preserve partial orbit endpoints. (DEN-04, BBP-04 or BEL-03.)

**Open for π.** Control the full varying-modulus phase or construct a new truncation family with a negligible complement. An Artin-prime support theorem for a different number is a control with an additional missing transfer.

## GFN, RIG and FRC · Special functions and ergodic transfer

- [x] **GFN-01.** Prove the coefficient recurrence for $1/(8n+r)$ and the formal power-series identity $(1-z)(8zD+r)f(z)=1$ for $r>0$. The same module identifies the full rational BBP generating function and proves evaluation at $1/16$ gives π. [Lean](../../lean/Normality/BBPGeneratingFunction.lean) · [PaperLib comparison](RQ-15-paperlib-frontier.md#backlog-and-related-approaches).
- [ ] **GFN-02.** Establish an exact π special value and check one stated G-function criterion for its series, with hypotheses and denominators recorded. (GFN-01, BBP-03, R56 Theorem 5.2.)
- [ ] **GFN-03.** Formulate a candidate arithmetic consequence of that differential equation on a finite block of coefficients or residues. Check whether it yields an all-prefix estimate for the evaluated number. (GFN-02.)
- [x] **RIG-01.** For the average over $0\le m<M$, $0\le n<N$ of $f(T_a^mT_b^n x)$, prove that shifting the $m$ index changes the mean by at most $2\|f\|_\infty/M$. Derive the symmetric $n$ bound. (Finite telescoping and commutation.) [Verified proof](LEAN-prefix-and-radix.md).
- [x] **RIG-02.** T54 proves joint invariance for a given weak rectangular limit with both sides diverging. [Proof and controls](RQ-14-RIG-02-rectangle-limits.md) state the separate compactness and joint ergodicity hypotheses.
- [ ] **RIG-03.** Formalize a discrepancy inequality that would transfer rectangular convergence to the required axis average under a named sampling hypothesis. Check explicitly that the axes have negligible weight in the rectangles. (RIG-01.)
- [ ] **RIG-04.** Choose an exact rigidity theorem and state its measure, action, ergodicity and entropy hypotheses. Test the hypotheses against a rational orbit before trying to verify them for π. (RIG-02–03, R70–R73.)
- [ ] **FRC-01 · Ready.** State the relevant typical-point theorem and isolate the quantifier expressing membership of the particular point in its good set. Check the logical implication by a counterexample using a named singleton of measure zero. (R19 or R67, basic measure theory.)
- [ ] **FRC-02.** Pick one explicit measure with a known qualifying property and verify a hypothesis of the chosen theorem on that control. Keep a separate π membership condition. (FRC-01, chosen source.)

**Open for π.** Prove a dynamical or coefficient property at the actual point, such as axis transfer and the required entropy for its limits, or a qualifying pointwise scenery property. A second BBP identity or a dense mixed orbit by itself does not supply single-base frequencies.

## DIO and ZET · Diophantine bounds and zeta moments

- [x] **DIO-01.** Assuming $L$ zeros after the first $n$ digits, prove $0\le x-\lfloor b^n x\rfloor/b^n<b^{-(n+L)}$ for the canonical fractional expansion, with $x$ understood modulo an integer or with its integer part included in the numerator. (T43–T44.) [Verified proof](LEAN-prefix-and-radix.md).
- [ ] **DIO-02.** From an eventual approximation lower bound $q^{-M}$ with $M>1$, derive the linear-in-$n$ upper bound for runs of zero and $b-1$. Include the conditional specialization $L<(1+\varepsilon)n$ if π has exponent 2. Keep the approximation bound explicit as a hypothesis until it is formalized. (DIO-01, R79, [R81 source note](RQ-14-irrationality-exponent-of-pi.md).)
- [x] **DIO-03.** T60 identifies the exact denominator, numerator congruence class and approximation error. Transferring a BBP candidate hit to the true orbit doubles the radius. The all-prefix cardinality estimate remains open. [Proof and controls](RQ-14-HOT-01-endpoint-visits.md).
- [ ] **ZET-01 · Ready.** Prove that subtracting $t(P(1)-P(0))$ from a polynomial $P(t)$ matches its endpoints. Bound the approximation error when the target continuous function already matches its endpoints. (Polynomial algebra and a sup bound.)
- [ ] **ZET-02.** Prove the Bernoulli basis endpoint identities and show that an endpoint-matched polynomial has zero coefficient on $B_1$. (Bernoulli polynomial identities.)
- [ ] **ZET-04.** Build the circle test-function criterion from moments of degrees at least two. Use endpoint matching after polynomial approximation and then transfer to intervals. (ZET-01–02, the interval argument of FOU-06.)
- [ ] **ZET-03.** Specialize Kanado–Saito Theorem 2.2 with $d=1/\log b$ and $\theta=\log\pi/\log b$. Verify the higher-moment constants and cutoffs, then formulate a conditional π theorem. If using the first moment instead, state the missing estimate on the endpoint term in Theorem 2.1 explicitly. (ZET-04, R41 Theorems 2.1–2.3.)

**Open for π.** Prove $o(\log N)$ for the specialized zeta means, or turn approximation bounds into an independent endpoint-visit density estimate. The published proof of the first-moment bound uses algebraicity through Ridout. The higher-moment adaptation has its own unverified proof tasks.

## ENT, CMP and MET · Information, constructions and exceptional sets

- [ ] **ENT-01 · Ready.** Express entropy of a finite distribution on length-$k$ words relative to the uniform distribution, with a defined value at zero mass. Prove equality of the entropy deficit and relative entropy with the chosen logarithm normalization. (Finite sums.)
- [ ] **ENT-02.** Formalize the needed direction of the block-entropy or finite-state incompressibility characterization. Use a specified lossless model and a periodic compressor control. (ENT-01, R14/R21/R46.)
- [ ] **ENT-03.** For one word length or one specified finite-state model, translate its empirical statistic into a sum of π word counts and isolate an external estimate that would bound its bias. (T44, ENT-02.)
- [ ] **CMP-01 · Ready.** For a concrete concatenated stream, cap the starts affected by joins and the unfinished last block. Verify the denominator is total prefix length, including the partial final block. (T33, RQ-02.)
- [ ] **CMP-02.** Complete a reference construction such as Champernowne in the chosen base, and state a conditional real-digit comparison lemma with zero-density disagreements. (CMP-01, T08, T43.)
- [ ] **CMP-03.** For one proposed transform of a normal reference, verify the exact equality and the transformation's preservation hypotheses. For a nonlinear transform, isolate the missing digit/carry argument as its own theorem. (CMP-02 or R68 and the chosen transform.)
- [ ] **MET-01 · Ready.** State the countable bad-event family with fixed word and rational tolerance, and formalize the equivalence between eventual absence of each type of event and normality. (T44, real limits.)
- [ ] **MET-02.** Verify a measure bound in a model case using independent digit blocks, then formalize the Borel–Cantelli conclusion. Keep the pointwise predicate separate from the measure-one assertion. (MET-01, R04/R31.)
- [ ] **MET-03.** Specify a deterministic bound that would exclude π from one of the limsup sets. Prove how a verified system of such certificates would imply normality. (MET-01.)

**Open for π.** Prove an independent entropy bound, a specific transfer to a known normal stream, or deterministic exclusion from the bad set. These methods give distinct candidate inputs even though they lead to the same normality predicate.

## EMP · Finite evidence and a disproof criterion

- [ ] **EMP-01 · Ready.** Given exact rational bounds for $x$, prove a finite certificate for $\lfloor b^k\{b^n x\}\rfloor$ when the reduced enclosure stays in one half-open cell. (T43–T44.)
- [ ] **EMP-02.** Verify a small block and its prefix count at exact arithmetic precision by two independent formulas. Exercise the certificate on a deliberately boundary-crossing enclosure as a failure case. (EMP-01, BBP-03 and BEL-03, or two other proved identities.)
- [ ] **EMP-03 · Ready.** Formalize that a fixed word, tolerance $\varepsilon>0$ and arbitrarily large prefixes with absolute frequency error at least $\varepsilon$ imply failure of normality. (Limit definition.)

**Open for π.** Obtain a theorem generating infinitely many violating prefixes for one base and word, or an eventually valid positive error bound. Finite data can test candidate estimates and suggest which infinite bounds to attempt.

## BAS · Base powers and absolute normality

- [x] **BAS-01.** Show that taking a positive integer power multiplies each prime exponent by that power. (Prime factorization API.) [Verified proof](LEAN-prefix-and-radix.md).
- [ ] **BAS-02.** Take the gcd of the nonzero prime exponents to construct the primitive base. Prove its uniqueness and equality of primitive bases when $r^m=s^n$ with $m,n>0$. Check $2,16$, $3,9$, $6$ and $10$. (BAS-01.)
- [x] **BAS-03.** The complete count at a whole-group cutoff is exactly the sum over the residue phases, including boundary-crossing starts. [Finite count proof](../../lean/Normality/GroupedDigits.lean).
- [x] **BAS-04.** Base-power normality transfers to the original base for all starts, including cross-boundary windows. T35 independently gives the all-start implication from simple normality in unbounded powers. [Proofs](LEAN-03-long-and-prefix-interpolation.md#t35--simple-normality-in-powers-of-one-base).
- [x] **BAS-06.** Base normality implies full normality in every positive power. The exact aligned-digit identity identifies the required counts with those power-base digits. [Base-power proof](../../lean/Normality/BasePowers.lean) · [Alignment](../../lean/Normality/GroupedDigits.lean).
- [x] **BAS-07.** T35 verifies Long’s characterization with loss of at most `k-1` starts per group and gives a periodic counterexample for any finite set of exponents. [Proofs and checks](LEAN-03-long-and-prefix-interpolation.md#t35--simple-normality-in-powers-of-one-base).
- [ ] **BAS-05.** Combine the power equivalence and the factorization lemma into an equivalence between absolute normality and normality in every primitive integer base. Instantiate the power-of-2 transfer conditionally on a base-16 π result, and leave 3, 10 and other classes explicit. (BAS-02, BAS-04, BAS-06.)

**Open for π.** Supply a complete proof for every primitive base, or a single arbitrary-base theorem that covers the same domain. The bases 3 and 10 can be investigated now through ALT, DIO, ZET, HOT and RIG. They have no dependency on a base-16 normality theorem.
