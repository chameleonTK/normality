# 11 · Diophantine approximation and arithmetic complexity

[Home](../README.md) · [Examples](02-examples.md)

**Established results; elementary link derived below.**

The irrationality exponent of irrational x is the supremum of μ for which $|x-p/q|<q^{-\mu}$ holds for infinitely many rational approximants with growing positive denominators q. Almost every real has exponent 2; Liouville numbers have exponent infinity.

If a base-b expansion has L consecutive zeros after position n, then truncation gives

$$0<x-\frac{\lfloor b^nx\rfloor}{b^n}<b^{-n-L}$$

for irrational x. Setting q=b^n connects long zero runs to unusually accurate rational approximation. However, bounds on this one type of approximation do not control all word frequencies. Normality is compatible even with Liouville behavior (R17), so a finite irrationality exponent is neither necessary nor sufficient for normality.

Roth's theorem, Ridout's p-adic extension, and Schmidt's subspace theorem constrain rational approximation and certain repetitive digit structures. They do not by themselves establish normality for algebraic irrationals.

The quantitative scope matters: a radix-aligned approximation $p/b^N$ can force a specific zero run, but this is not a bound on all digit frequencies. The irrationality exponent alone does not classify normality: sparse nonnormal Liouville numbers and absolutely normal Liouville numbers both have exponent infinity. The checked algebraic complexity theorem gives $p_x(k)/k\to\infty$ for each irrational algebraic $x$, not frequencies for any particular digit or word. See [RQ-08](../research/notes/RQ-08-simple-normality.md) for the all-prefix distinctions and controls.

## Factor complexity

Let p_x(k) be the number of different length-k words appearing in a digit expansion. Normality implies $p_x(k)=b^k$. Morse–Hedlund: a non-eventually-periodic one-sided infinite word has $p_x(k)\ge k+1$. Adamczewski–Bugeaud (2007) showed for irrational algebraic x that $p_x(k)/k\to\infty$ in integer bases. This excludes very low complexity but falls far short of maximal complexity; even maximal complexity gives only disjunctivity.

## Borel's algebraic normality conjecture

Every irrational algebraic number is conjectured absolutely normal. π is transcendental, so this conjecture would not directly establish π's normality. Transcendence of π was proved by Lindemann; it is a separate property.

Sources: [R02, R03, R17, R18](../library/REFERENCES.md).
