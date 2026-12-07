# 06 · Concatenation constructions

[Home](../README.md) · [Wiki guide](README.md) · [Next: arithmetic series](07-arithmetic-series.md)

**Lean-verified locally:** [T36 concatenation criterion](../research/notes/LEAN-03-concatenation.md) and [T11/T10 Copeland–Erdős and Champernowne](../research/notes/LEAN-03-classical-concatenation.md).

## Champernowne (1933)

Concatenate positive integers in base b: $C_b=0.(1)_b(2)_b(3)_b\cdots$. This is b-normal. For decimal: 0.123456789101112… . Champernowne's Theorem III and proof (1933, pp. 259–260) establish the decimal case. His preceding estimates (Theorem I, pp. 255–258; Theorem II, p. 259) control fixed words in complete and partial blocks, and his insertion argument handles arbitrary digit prefixes. The local Copeland–Erdős proof gives a separate all-base derivation.

## Copeland–Erdős (1946)

For a strictly increasing positive integer sequence $a_1,a_2,\ldots$ with counting function $A(X)$, assume that for each $\theta<1$, $A(X)\ge X^\theta$ for all sufficiently large X. Its concatenation in base b is b-normal. The prime number theorem gives $A(X)\sim X/\log X$ for primes, so their concatenation is normal.

Proof idea: for fixed k, word w, and ε, count m-digit strings with internal frequency deviating by ε. Partition possible starts into k residue classes; within each class windows are disjoint, so Hoeffding's inequality gives at most $2k b^{(1−δ)m}$ exceptional strings for a positive δ depending on the fixed parameters. Choose $1−δ<γ<θ<1$; exceptional selected digit length is negligible relative to total selected digit length. At most k starts per concatenation boundary are affected, and the unfinished last integer contributes $O(\log n)$ digits against a preceding prefix of length at least order $n\log n$. The detailed proof gives all-prefix control in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#6-copelanderd%C5%91s-theorem).

**Limitation control:** one fixed power-counting bound is insufficient. For example, select base-10 words of length m with leading digit 1, about m/2 forced zeroes, and a free suffix. This yields $A(X)\asymp X^{1/2}$ but the concatenation's lower zero frequency is at least 1/2. Shiokawa (1974), Theorem p. 273 and proof pp. 274–275, constructs a nonnormal concatenation for every fixed integer base $g\ge 2$ and each fixed $0<\theta<1$ with $X^\theta<A(X)<g^2X^\theta$ for all sufficiently large $X$.

## Besicovitch and Davenport–Erdős

Concatenated squares are normal; more generally, the decimal concatenation of positive values of a nonconstant integer-valued polynomial on positive integers is normal. Davenport–Erdős (1952), Theorem 1 p. 58 and proof p. 59, use positive degree. A constant positive integer polynomial gives a periodic concatenation. Nakai–Shiokawa (1992), Theorem and Corollary p. 272, give the fixed-integer-base extension with a block-discrepancy estimate for the integer parts of positive nonconstant real polynomials. The original density criterion cannot be applied directly to degree ≥2 polynomials: their counting function has order $X^{1/d}$ when leading coefficient is positive. This necessitates more refined digit-distribution arguments.

For a fixed base $b\ge2$ and fixed word $w$ of length $k$, Nakai–Shiokawa’s theorem yields

$$\sum_{n\le X}I_w(n^2)=2b^{-k}X\log_bX+O_{b,k,w}(X),$$

and the same aggregate estimate for $n^2+n$. Equivalently, after subtracting $b^{-k}$ times the total numeral lengths, the signed internal-count discrepancy is $O_{b,k,w}(X)$, against total digit mass of order $X\log X$. This is an aggregate signed bound and does not by itself bound how many individual squares have atypical block frequency. See the [RQ-03 note](../research/notes/RQ-03-arithmetic-concatenation.md) for the derivation and comparison with Davenport–Erdős and arithmetic-function results.

## Exceptional selected terms

A global counting lower bound is not necessary when selected numerals are individually typical often enough. For a fixed base and fixed word, if the selected sequence has polynomial growth in its index and the indices whose numerals have atypical internal frequency have density zero, then the concatenation is normal. The proof weights bad terms by their $O(\log n)$ digit lengths against total digit length $\gg n\log n$, then controls joins and the unfinished term. This is a local specialization of the Copeland–Erdős/Pollack–Vandehey method, not a novelty claim; the precise statement and proof are in [RQ-02](../research/notes/RQ-02-counting.md).

The verified T36 theorem assumes a strictly increasing sequence of positive integers, an eventual polynomial upper bound in its index, and density-zero atypical indices for every fixed word and every positive tolerance. It controls every digit prefix. T11 then independently proves the required numeral concentration and selected-index density limit; T10 uses consecutive positive integers. The canonical-digit bridge transfers symbolic normality to the encoded real. [T36 scope and evidence](../research/notes/LEAN-03-concatenation.md) · [T11/T10 scope and evidence](../research/notes/LEAN-03-classical-concatenation.md)

These local proofs do not reproduce the Prove2Me proofs. The related pinned R90 archive was source-checked for binary de Bruijn concatenation and concentration, without an external build; its hypotheses differ from T36. Exact external reproduction remains RQ-15.03. [Source comparison](../research/notes/RQ-15-external-audit.md#related-public-source--6-december-2026)

## Arithmetic functions

Further constructions use arithmetic functions, including Euler's totient and sum-of-divisors functions. The exact permitted functions, multiplicities and ordering must be obtained from the respective paper; it is not valid to assume every arithmetic function produces a normal concatenation.

The full fixed-word concentration argument, density comparison, concatenation-boundary estimate, and interpolation inside the final integer are recorded in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#6-copelanderd%C5%91s-theorem). The Champernowne result is derived as the sequence $a_n=n$ case of that theorem; this does not claim to reproduce Champernowne's original proof. The accessible Copeland–Erdős paper itself outlines part of the block-length extension, which the local proof supplies.

**Research transfer:** characterize which counting, concentration and local digit estimates are sufficient for arbitrary prefixes. See RQ-02 and RQ-03 in [agent backlog](../research/AGENT-TODO.md).

Sources: [R02, R06–R08, R25, R38–R39, R52, R54, R90](../library/REFERENCES.md). [T34 verifies the construction](../research/notes/LEAN-03-shiokawa.md) with the inclusive real cutoff and a fixed zero-word obstruction. [T12 verifies polynomial concatenation normality](../research/notes/T12-polynomial-concatenation.md) in every fixed construction base. [T37 verifies the fixed-word logarithmic main term with linear error](../research/notes/T37-quadratic-discrepancy.md) for squares and for \(n^2+n\).
