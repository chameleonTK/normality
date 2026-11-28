# Reading TODO — from non-specialist to normality researcher

[Home](../README.md) · [Bibliography](../library/REFERENCES.md)

**Audience:** technically literate reader without formal mathematical training. Programming, language-model or statistics experience is helpful but not assumed. The order is deliberate: elementary proofs before graduate-level tools. Check a task only after completing its checkpoint; reading passively is not sufficient. No fixed deadline is assumed.

Use [learning notes](../templates/LEARNING-NOTE.md) for each milestone. Read the wiki page before the primary paper. Skip advanced prerequisites only if you can solve the associated checkpoint without assistance.

## Stage 0 — Mathematical literacy (start here)

- [ ] **L00.1 — Number systems.** Read [foundations](../wiki/01-foundations.md) and [OpenStax Precalculus 2e](https://openstax.org/books/precalculus-2e/pages/1-introduction-to-functions) as needed. Learn fractions, real numbers, integer powers, place value, floor and fractional part. **Checkpoint:** convert 13 to binary, 0.101₂ to decimal, and 1/3 to binary; explain why rational expansions repeat.
- [ ] **L00.2 — Logic and proof.** Read Richard Hammack's [Book of Proof](https://richardhammack.github.io/BookOfProof/) (logic, sets, direct proof, contradiction, induction). **Checkpoint:** write the negation of “for every ε>0 there exists N such that for every n≥N…”; prove that the sum of two even integers is even.
- [ ] **L00.3 — Sequences, limits and series.** Use [Khan Academy Precalculus](https://www.khanacademy.org/math/precalculus) (series; limits and continuity), and [OpenStax sequences and series](https://openstax.org/books/precalculus-2e/pages/11-key-concepts). **Checkpoint:** prove $1/n\to0$, sum $\sum_{j\ge1}2^{-j}$, and distinguish a finite prefix from an asymptotic limit.
- [ ] **L00.4 — Counting and probability.** Read probability and combinatorics in the same resources. **Checkpoint:** count 4-bit strings and those starting with `01`; explain expectation, independence and why adjacent overlapping blocks are not independent.
- [ ] **L00.5 — Modular arithmetic.** Learn congruences, gcd, Euclidean algorithm, primes and modular exponentiation (Hammack; use R02 later). **Checkpoint:** calculate $2^n\bmod9$ for n=1,…,6 and identify its period.

**Stage exit:** explain all five terms — sequence, limit, quantifier, probability, modulo — with your own examples.

## Stage 1 — Understand the normality problem

- [ ] **L01.1 — First orientation.** Read [Wikipedia: Normal number](https://en.wikipedia.org/wiki/Normal_number), then [foundations](../wiki/01-foundations.md). **Checkpoint:** state simple, full and absolute normality precisely in your own words.
- [ ] **L01.2 — Examples.** Read [examples](../wiki/02-examples.md). **Checkpoint:** explain why `0123456789` repeated forever is simply normal but not normal, and why every rational fails full normality.
- [ ] **L01.3 — Constructive intuition.** Read [concatenation](../wiki/06-concatenation.md), up to Champernowne. Write a short program or hand-count the first 100 digits. **Checkpoint:** explain why a normal sequence need not be unpredictable.
- [ ] **L01.4 — Finite evidence.** Read the finite-prefix argument in [examples](../wiki/02-examples.md). **Checkpoint:** give normal and non-normal continuations of any fixed prefix.

**Stage exit:** give a five-minute explanation of normality to another non-mathematician, including why π being irrational is not enough.

## Stage 2 — Probability, measure and Borel

- [ ] **L02.1 — Random variables.** Study Bernoulli variables, expectation, variance, Chebyshev's inequality, independent events. Use [MIT 6.041SC](https://ocw.mit.edu/courses/6-041sc-probabilistic-systems-analysis-and-applied-probability-fall-2013/) or an introductory probability text. **Checkpoint:** derive the expectation and variance of a count of a single digit among N independent digits.
- [ ] **L02.2 — Probability-one events.** Study countable unions, null sets, strong law, first Borel–Cantelli lemma; use the same course and [Borel page](../wiki/03-borel.md). **Checkpoint:** explain why probability one does not mean every number.
- [ ] **L02.3 — Borel's proof.** Reconstruct [03](../wiki/03-borel.md) with the strong law, then optionally with Chebyshev and square subsequences. Read R02 chapter 4. **Checkpoint:** write a complete proof for one fixed base and extend it to all bases.

**Stage exit:** identify precisely why the proof cannot establish the normality of π.

## Stage 3 — Classical constructive proofs

- [ ] **L03.1 — Champernowne.** Read [06](../wiki/06-concatenation.md), then R06. **Checkpoint:** derive the count $b^{m-k}$ for a fixed internal word and explain boundary and arbitrary-prefix issues.
- [ ] **L03.2 — Concentration.** Study the binomial distribution and a Hoeffding/Chernoff bound. **Checkpoint:** explain why highly atypical words form exponentially small fractions of long strings.
- [ ] **L03.3 — Copeland–Erdős.** Read R07, with [06](../wiki/06-concatenation.md) as a guide. **Checkpoint:** explain why $X/\log X$ satisfies the density condition but $X^{1/2}$ does not.
- [ ] **L03.4 — Polynomial concatenations.** Read R08 and the corresponding part of R02. Focus first on the theorem and proof structure, not every technical estimate. **Checkpoint:** list the new ingredients needed beyond Copeland–Erdős.

**Stage exit:** produce one proof reconstruction and one paper annotation, using [templates](../templates/PROOF.md).

## Stage 4 — Equidistribution and Fourier analysis

- [ ] **L04.1 — Fractional parts and uniform distribution.** Read [04](../wiki/04-characterizations.md), then R02 chapter 1. **Checkpoint:** show how occurrence of `37` becomes membership in [0.37,0.38).
- [ ] **L04.2 — Wall's equivalence.** Reconstruct the proof by radix intervals and interval approximation. **Checkpoint:** justify why checking all radix intervals implies uniform distribution for arbitrary intervals.
- [ ] **L04.3 — Complex numbers and Fourier basics.** Review complex arithmetic, Euler's formula, geometric series, integrals of sine/cosine, and uniform approximation by trigonometric polynomials. **Checkpoint:** calculate $\int_0^1e^{2\pi iht}dt$ for nonzero integer h.
- [ ] **L04.4 — Weyl's criterion.** Read [09](../wiki/09-fourier.md), R05 and R02 chapter 1. **Checkpoint:** prove equidistribution of $\{n\theta\}$ for irrational θ and explain why the same geometric sum argument fails for $\{b^n\theta\}$.
- [ ] **L04.5 — Discrepancy and lacunary sums.** Reconstruct the mean-square proof in [09](../wiki/09-fourier.md). **Checkpoint:** derive $\int|S_N|^2=N$ and explain why the estimate is not a pointwise bound.

**Stage exit:** translate the normality definition into the Weyl-sum problem, stating all quantifiers.

## Stage 5 — Arithmetic series: the most relevant bridge to constants

- [ ] **L05.1 — Rational periodic expansions.** Revisit modular arithmetic and multiplicative order. **Checkpoint:** prove that a reduced fraction with denominator coprime to b has a periodic base-b expansion of length equal to the order of b.
- [ ] **L05.2 — Stoneham numbers.** Read [07](../wiki/07-arithmetic-series.md), then R11 and R12. **Checkpoint:** derive a tail bound and explain why one must also analyze carries and modular residue distribution.
- [ ] **L05.3 — Base dependence.** Read [05](../wiki/05-structure.md), R02 chapters 4 and 6, and R09. **Checkpoint:** explain why normality in binary and base 4 are equivalent but binary and decimal are not.
- [ ] **L05.4 — Absolute constructions.** Read [08](../wiki/08-absolute-constructions.md), then R15 and R16. **Checkpoint:** explain why controlling one prefix per stage is insufficient without intermediate-length estimates.

**Stage exit:** write a comparison of combinatorial and arithmetic-series proofs, listing the assumptions specific to each.

## Stage 6 — Advanced tracks (parallel options)

These are graduate-level topics. Do not feel obliged to complete every branch before proceeding; the first branch is especially useful for the project.

- [ ] **L06.1 — Measure and ergodic theory.** Learn sigma-algebras, Lebesgue measure, integrable functions, invariant measures and Birkhoff's theorem. Read [10](../wiki/10-dynamics.md), then R23 and R19. **Checkpoint:** show every weak limit of orbit empirical measures is invariant; give a non-Lebesgue invariant measure.
- [ ] **L06.2 — Diophantine approximation.** Read [11](../wiki/11-diophantine.md), R02 chapters 2, 7 and 9, then R18. **Checkpoint:** derive the zero-run approximation bound and explain why even maximal word complexity is insufficient.
- [ ] **L06.3 — Information theory and automata.** Read [12](../wiki/12-information.md), R14 and R21. **Checkpoint:** derive the entropy/KL identity and distinguish finite-state from general-purpose compression.
- [ ] **L06.4 — Topology and generalized expansions.** Read [13](../wiki/13-generalizations.md), R13 and R20. **Checkpoint:** contrast measure-one and comeagre sets; explain why continued-fraction normality does not use uniform single-digit frequencies.
- [ ] **L06.5 — Computational laboratory.** Read [14](../wiki/14-experiments.md). Reproduce counts and discrepancy on controls using exact digit-generation methods. **Checkpoint:** produce a reproducible report with caveats about overlap dependence.

## Stage 7 — Research preparation and π

- [ ] **L07.1 — Synthesize.** Read [proof atlas](../wiki/16-proof-atlas.md), and complete a theorem/assumption comparison. **Checkpoint:** identify three invalid arguments and provide counterexamples.
- [ ] **L07.2 — Read BBP.** Read [15](../wiki/15-pi.md), then R28. **Checkpoint:** distinguish digit extraction from uniform distribution.
- [ ] **L07.3 — Read Bailey–Crandall.** Read R30 closely. **Checkpoint:** derive the recurrence reduction and state Hypothesis A's actual hypotheses and alternatives from the source.
- [ ] **L07.4 — Examine empirical evidence.** Read R29. **Checkpoint:** state what the experiment supports, and what it cannot prove.
- [ ] **L07.5 — Choose a small research question.** Read the [agent backlog](../research/AGENT-TODO.md). **Checkpoint:** formulate one candidate lemma, list its known analogues, and attempt to disprove it before trying to prove it.

**Final exit criterion:** understand at least one complete constructive normality proof, one equidistribution proof, and the reason each method is insufficient by itself for π. That is a meaningful research milestone even without a new theorem.
