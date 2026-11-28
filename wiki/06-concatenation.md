# 06 · Concatenation constructions

[Home](../README.md) · [Next: arithmetic series](07-arithmetic-series.md)

**Established theorems; see linked RQ-01 note for a detailed local reconstruction and its audit limits.**

## Champernowne (1933)

Concatenate positive integers in base b: $C_b=0.(1)_b(2)_b(3)_b\cdots$. This is b-normal. For decimal: 0.123456789101112… . Complete sets of words of length m have exactly $b^{m-k}$ occurrences of any fixed k-word at a specified internal position. Actual concatenation omits leading zeros and includes boundaries, which contribute only O(k) problematic positions per integer. A complete proof must also handle arbitrary prefixes ending before the end of an m-digit group; averages only at full-group endpoints are insufficient.

## Copeland–Erdős (1946)

For a strictly increasing positive integer sequence $a_1,a_2,\ldots$ with counting function $A(X)$, assume that for each $\theta<1$, $A(X)\ge X^\theta$ for all sufficiently large X. Its concatenation in base b is b-normal. The prime number theorem gives $A(X)\sim X/\log X$ for primes, so their concatenation is normal.

Proof idea: for fixed k and ε, count m-digit strings with a block frequency deviating by ε. Partition into non-overlapping residues and apply exponential concentration. The exceptional count is at most $O(b^{(1-\delta)m})$ for some δ>0. Choose θ between 1−δ and 1; the exceptional strings form a negligible proportion of the selected integers. Boundary blocks are negligible as mean integer length grows. Handle prefix endpoints and short integers explicitly in a complete proof.

## Besicovitch and Davenport–Erdős

Concatenated squares are normal; more generally, the decimal concatenation of positive values of a nonconstant integer-valued polynomial on positive integers is normal. Check the exact hypotheses and general-base versions in the original paper or Bugeaud. The original density criterion cannot be applied directly to degree ≥2 polynomials: their counting function has order $X^{1/d}$ when leading coefficient is positive. This necessitates more refined digit-distribution arguments.

## Arithmetic functions

Further constructions use arithmetic functions, including Euler's totient and sum-of-divisors functions. The exact permitted functions, multiplicities and ordering must be obtained from the respective paper; it is not valid to assume every arithmetic function produces a normal concatenation.

The full fixed-word concentration argument, density comparison, concatenation-boundary estimate, and interpolation inside the final integer are recorded in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#6-copeland-erd%C5%91s-theorem). The Champernowne result is derived as the sequence $a_n=n$ case of that theorem; this does not claim to reproduce Champernowne's original proof. The accessible Copeland–Erdős paper itself outlines part of the block-length extension, which the local proof supplies.

**Research transfer:** characterize which counting, concentration and local digit estimates are sufficient for arbitrary prefixes. See RQ-02 and RQ-03 in [agent backlog](../research/AGENT-TODO.md).

Sources: [R02, R06, R07, R08, R25](../library/REFERENCES.md).
