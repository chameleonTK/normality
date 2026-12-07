---
layout: "post"
published: true
title: "How square cutoffs can control every prefix"
description: "Use summable variance bounds at squares, then bound what a count can do between successive squares."
lang: "en"
topic_id: "PRO-12"
translation_key: "pro-12"
edition: "rewritten"
permalink: "/pro-12-square-interpolation/"
order: 360
stage: "foundations"
track: "PRO"
knowledge_status: "verified here — 7 December 2026. Reconstructed the square-schedule and all-prefix interpolation argument from RQ-01 §1 and RQ-06 §2."
prerequisites: ["PRO-04","PRO-05","FND-09"]
math: true
illustration: "square-interpolation"
theme: "mint"
caption: "Between j² and (j+1)² there are only 2j+1 positions. A count increasing by at most one per position can change by at most that amount."
sections:
  - id: background
    title: "Choose checkpoints whose gaps are relatively small"
  - id: probability
    title: "Obtain square-cutoff convergence"
  - id: deterministic
    title: "State the transfer rule for a count"
  - id: proof
    title: "Bound the extra centered count"
  - id: scope
    title: "Check the movement of the quantity being interpolated"
question: "Suppose a count A satisfies |A(j²)−pj²| ≤ 3j for every j ≥ 1, with 0 ≤ p ≤ 1 and increments between zero and one. Give a bound proving A(N)/N tends to p."
answer: "For j² ≤ N < (j+1)² the centered error is at most 3j + (N−j²) ≤ 5j+1. After dividing by N ≥ j², the frequency error is at most (5j+1)/j², which tends to zero."
sources:
  - title: "Wassily Hoeffding (1963), Probability Inequalities for Sums of Bounded Random Variables, §1, printed p. 13/PDF p. 2, equation (1.5), for the Chebyshev step."
    url: "https://doi.org/10.1080/01621459.1963.10500830"
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Appendix C.1, Lemma C.1, printed pp. 234–235/PDF pp. 252–253, for the summable-failure step. The schedule and interpolation bounds are reconstructed here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=252"
---

## Choose checkpoints whose gaps are relatively small {#background}

Suppose a digit count is controlled at prefix lengths 100 and 121. What can happen between them? At length 114, at most fourteen additional digits have been read since 100, so the count can have increased by at most fourteen.

The square schedule $$1,4,9,16,\ldots$$ balances two needs. Bounds proportional to $$1/N$$ become summable at these checkpoints. Meanwhile, the gap $$(j+1)^2-j^2=2j+1$$ is small compared with $$j^2$$, allowing control between checkpoints.

## Obtain square-cutoff convergence {#probability}

For a fixed independent digit indicator with success probability $$p$$, let $$S_N$$ be its count through $$N$$. Fix a tolerance $$\varepsilon>0$$. [Chebyshev]({{ '/pro-04-variance-chebyshev/' | relative_url }}) gives a bound $$p(1-p)/(N\varepsilon^2)$$. At $$N=j^2$$ the sum over $$j$$ converges, so [Borel–Cantelli]({{ '/pro-05-borel-cantelli/' | relative_url }}) makes tolerance failures finite with probability one.

To obtain convergence, apply this to $$\varepsilon=1/m$$ for each positive integer $$m$$ and remove the union of their probability-zero exception sets. This yields one probability-one set on which $$S_{j^2}/j^2\to p$$. The tolerance is fixed before summing over checkpoints.

## State the transfer rule for a count {#deterministic}

The remaining step is deterministic. Let $$A(N)$$ be a count with $$0\le A(N+1)-A(N)\le1$$, and fix $$0\le p\le1$$. Suppose

$$
e_j=\frac{|A(j^2)-pj^2|}{j^2}\longrightarrow0.
$$

This is the [small relative-error condition]({{ '/fnd-09-counting-errors/' | relative_url }}) $$A(j^2)-pj^2=o(j^2)$$ along the squares. We will prove $$A(N)-pN=o(N)$$ at every prefix.

## Bound the extra centered count {#proof}

Given $$j^2\le N<(j+1)^2$$, put $$\Delta=N-j^2$$. The added count $$A(N)-A(j^2)$$ lies in $$[0,\Delta]$$, as does $$p\Delta$$. Their difference has magnitude at most $$\Delta$$. Thus

$$
\begin{aligned}
|A(N)-pN|
&\le |A(j^2)-pj^2|+\Delta,\\\\
\frac{|A(N)-pN|}{N}
&\le e_j+\frac{2j+1}{j^2}.
\end{aligned}
$$

Both terms on the final right side tend to zero. This proves the all-prefix conclusion, with an explicit bound filling every gap.

## Check the movement of the quantity being interpolated {#scope}

The transfer rule applies to digit counts and to all-start counts for a fixed word, since adding one starting position contributes zero or one match. The probability argument above supplies its square premise for an independent digit count. Applying that probability argument to a different count requires its own variance estimate.

Knowing selected endpoints converge is useful when accompanied by a bound controlling the gaps. The square schedule has such a bound because $$(2j+1)/j^2\to0$$. The source tools are **source-checked** and the transfer inequality is **verified here**.
