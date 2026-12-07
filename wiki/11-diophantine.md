# 11 · Diophantine approximation and arithmetic complexity

[Home](../README.md) · [Wiki guide](README.md) · [Examples](02-examples.md)

**Established results; elementary link derived below.**

The irrationality exponent of irrational x is the supremum of μ for which $|x-p/q|<q^{-\mu}$ holds for infinitely many rational approximants with growing positive denominators q. Almost every real has exponent 2; Liouville numbers have exponent infinity.

If a base-b expansion has L consecutive zeros after position n, then truncation gives

$$0<x-\frac{\lfloor b^nx\rfloor}{b^n}<b^{-n-L}$$

for irrational x. Setting q=b^n connects long zero runs to unusually accurate rational approximation. However, bounds on this one type of approximation do not control all word frequencies. Normality is compatible even with Liouville behavior (R17), so a finite irrationality exponent is neither necessary nor sufficient for normality.

Roth's theorem, Ridout's p-adic extension, and Schmidt's subspace theorem constrain rational approximation and certain repetitive digit structures. They do not by themselves establish normality for algebraic irrationals.

The quantitative scope matters: a radix-aligned approximation $p/b^N$ can force a specific zero run, but this is not a bound on all digit frequencies. The irrationality exponent alone does not classify normality: sparse nonnormal Liouville numbers and absolutely normal Liouville numbers both have exponent infinity. The checked algebraic complexity theorem gives $p_x(k)/k\to\infty$ for each irrational algebraic $x$, not frequencies for any particular digit or word. See [RQ-08](../research/notes/RQ-08-simple-normality.md) for the all-prefix distinctions and controls.

## Factor complexity

Let p_x(k) be the number of different length-k words appearing in a digit expansion. Normality implies $p_x(k)=b^k$. Morse–Hedlund: a non-eventually-periodic one-sided infinite word has $p_x(k)\ge k+1$. [T23](../research/notes/T23-source-map.md) verifies Adamczewski–Bugeaud’s theorem that for irrational algebraic x, $p_x(k)/k\to\infty$ in each fixed integer base. This excludes very low complexity but falls far short of maximal complexity; even maximal complexity gives only disjunctivity.

## Endpoint counts and the irrationality exponent of π

The local library contains the published Zeilberger–Zudilin bound $\mu(\pi)\le7.103205334137\ldots$ (R79), and a separate September 2026 OpenAI manuscript claiming $\mu(\pi)=2$ (R81). The latter is **source-checked** for its statement and proof outline; its full proof audit and formalization remain open. It is not adopted here as a verified theorem.

Conditional on R81's claimed bound, for each fixed $b\ge2$ and $\varepsilon>0$, eventually $\|b^n\pi\|\ge b^{-(1+\varepsilon)n}$. A zero run immediately after the first $n$ fractional digits then has length $L<(1+\varepsilon)n$; the analogous statement holds for runs of $b-1$. This is a restriction on individual approximations, not a frequency estimate. [Conditional calculation and proof dependencies](../research/notes/RQ-14-irrationality-exponent-of-pi.md)

T60 independently verifies that proximity of $b^n x$ to $a/b^k$ on the circle is equivalent to a rational approximant with displayed denominator $b^{n+k}$ and numerator congruent to $a$ modulo $b^k$. The BBP route needs a count of such starts at specified radii. An irrationality exponent bound alone supplies no $o(N)$ count. [Endpoint approximation proof](../research/notes/RQ-14-HOT-01-endpoint-visits.md#relation-to-radix-rational-approximants)

## Borel's algebraic normality conjecture

Every irrational algebraic number is conjectured absolutely normal. π is transcendental, so this conjecture would not directly establish π's normality. Transcendence of π was proved by Lindemann; it is a separate property.

Sources: [R02, R03, R17–R18, R41, R65, R79, R81](../library/REFERENCES.md).

A run of $L$ zeros beginning at canonical digit index $n$ implies $0\le x-\lfloor b^n x\rfloor/b^n<b^{-(n+L)}$. The integer floor includes the integer part of $x$. [T51 proof](../research/notes/LEAN-prefix-and-radix.md#dio-01--rational-approximation-from-a-zero-run)
