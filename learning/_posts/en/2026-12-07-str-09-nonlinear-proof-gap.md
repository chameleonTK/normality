---
layout: "post"
published: true
title: "Why squaring a normal number needs a new proof"
description: "Rational-affine transfer does not cover x², and squaring fractional parts is not the radix orbit of the squared number."
lang: "en"
topic_id: "STR-09"
translation_key: "str-09"
edition: "rewritten"
permalink: "/str-09-nonlinear-proof-gap/"
order: 660
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: scope analysis, exact fractional-part identity and rational controls. Source-checked: Bailey–Crandall (2001), Theorem 2.4 for rational scaling only. No universal preservation or counterexample theorem for squaring is asserted."
prerequisites: ["STR-07"]
math: true
illustration: "nonlinear-proof-gap"
theme: "mint"
caption: "Squaring points in [0,1) sends half of a uniform population into [0,1/4). This illustrates a distribution change, not the radix orbit of x²."
sections:
  - id: motivation
    title: "A familiar operation can leave the proved class"
  - id: orbit
    title: "Write the orbit actually required by Wall's theorem"
  - id: identity
    title: "Even the squared orbit has an extra term"
  - id: distribution
    title: "Continuous maps need not preserve uniformity"
  - id: obligation
    title: "What a valid transfer argument would have to add"
question: "If zₙ is equidistributed in [0,1), what proportion of zₙ² lies in [0,1/4)? Does that proportion decide whether a normal x has a normal square?"
answer: "The proportion tends to 1/2, because zₙ²<1/4 exactly when zₙ<1/2. It does not decide the square's normality: {bⁿx²} is not generally equal to ({bⁿx})²."
sources:
  - title: "Bailey & Crandall (2001), Theorem 2.4, local PDF p. 6; the stated transfer concerns nonzero rational multiples"
    url: "https://doi.org/10.1080/10586458.2001.10504441"
---

## A familiar operation can leave the proved class {#motivation}

We have proved that a known normal number stays normal after multiplication by a nonzero rational and addition of a rational. It is tempting to replace the linear expression $$ax+c$$ by the polynomial $$x^2$$.

That substitution changes the theorem. Rational-affine transfer requires fixed rational coefficients. Writing $$x^2=x\cdot x$$ does not help: the multiplier is now the input itself, not a fixed nonzero rational.

This post isolates the missing proof obligation. It neither proves that squaring always preserves normality nor presents a normal number whose square fails normality.

## Write the orbit actually required by Wall's theorem {#orbit}

Fix integer base $$b\ge2$$ and a real $$x$$. Normality of $$x$$ means that $$\{b^n x\}$$ is equidistributed. Normality of $$x^2$$ instead asks for equidistribution of
$$
\{b^n x^2\}.
$$
These are two different sequences.

For each $$n$$ write
$$
b^n x=A_n+u_n,\qquad A_n=\lfloor b^n x\rfloor,\quad u_n=\{b^n x\}.
$$
Then the target orbit is
$$
\{b^n x^2\}=\{A_nx+xu_n\}.
$$
Although $$A_n$$ is an integer, $$A_nx$$ generally is not. Dropping that term is unjustified. Uniform frequencies of $$u_n$$ alone do not estimate how this additional term interacts with it.

## Even the squared orbit has an extra term {#identity}

Another tempting expression is $$u_n^2$$. But squaring the entire value gives
$$
\{b^{2n}x^2\}=\{2A_nu_n+u_n^2\},
$$
because only $$A_n^2$$ is an integer that can be discarded. The cross term $$2A_nu_n$$ remains. Also, the exponent here is $$2n$$ rather than $$n$$.

An exact control shows the false identity fails without any asymptotics. Take $$b=10,x=1/7,n=1$$. Then $$A_n=1,u_n=3/7$$, so
$$
\{100x^2\}=\frac2{49},
\qquad u_n^2=\frac9{49}.
$$
This rational example tests the algebra only. It is not a counterexample involving a normal input.

## Continuous maps need not preserve uniformity {#distribution}

For an arbitrary equidistributed sequence $$z_n\in[0,1)$$, the mapped sequence $$z_n^2$$ has, for $$0\le t\le1$$,
$$
\frac1N\#\{n<N:z_n^2<t\}\longrightarrow\sqrt t.
$$
Indeed, the condition is exactly $$z_n<\sqrt t$$. The limiting proportion differs from $$t$$, so pointwise squaring does not preserve uniform distribution.

This explains why smoothness or continuity alone cannot replace a distribution argument. But it is not a disproof about the square of a normal number: the preceding section shows that the radix orbit is not pointwise squaring of the original fractional orbit. The illustration must not be used to identify those two sequences.

## What a valid transfer argument would have to add {#obligation}

To prove normality of a particular $$x^2$$ via Wall, one can try to establish, independently, that for every fixed half-open interval $$J\subseteq[0,1)$$,
$$
\frac1N\#\{0\le n<N:\{b^n x^2\}\in J\}\longrightarrow |J|.
$$
Writing this statement is a restatement of the target, not a proof of it.

Alternatively, a proposed digit comparison with a known normal reference must verify its own hypotheses: actual differing-coordinate density for substitutions, or a valid index map and insertion bounds when positions shift. Neither differentiability nor the ability to compute a finite prefix supplies those hypotheses.

The exact identities and the uniform-distribution calculation above are **verified here**. The cited rational-scaling theorem is **source-checked within its stated domain**. The conclusion of this post is the precise gap in an attempted inference, not a survey of all nonlinear normality results and not a claim that a valid transfer theorem is impossible.
