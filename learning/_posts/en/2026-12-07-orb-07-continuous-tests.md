---
layout: "post"
published: true
title: "Describe a distribution by averaging continuous test functions"
description: "Introduce empirical measures and weak convergence, then connect continuous averages with uniform interval visits on the circle."
lang: "en"
topic_id: "ORB-07"
translation_key: "orb-07"
edition: "rewritten"
permalink: "/orb-07-continuous-tests/"
order: 430
stage: "foundations"
track: "ORB"
knowledge_status: "source-checked — 7 December 2026. Read Bugeaud Theorem 1.2, pp. 1–2, and reconstructed its continuous-test equivalence for the uniform target."
prerequisites: ["ORB-02"]
math: true
illustration: "continuous-tests"
theme: "mint"
caption: "Give each observed point weight 1/N. Averaging a continuous height f over those points describes the empirical distribution through one test."
sections:
  - id: background
    title: "Replace a yes-or-no interval score by a smooth height"
  - id: measures
    title: "Give each observed point equal weight"
  - id: uniform
    title: "Identify the uniform target"
  - id: intervals-to-tests
    title: "Approximate a continuous profile by fixed cells"
  - id: tests-to-intervals
    title: "Use continuous ramps around the two boundaries"
  - id: scope
    title: "Keep continuous tests separate from arbitrary indicators"
question: "The sequence alternates 0 and 1/2. Its averages of cos(2πy) tend to the uniform integral zero. Does this one test prove a uniform distribution?"
answer: "No. For the continuous periodic test cos(4πy), both point values are 1, so its averages equal 1. Its uniform integral is zero. Weak convergence requires every continuous test, and this second test already fails."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 1.2, printed pp. 1–2/PDF pp. 19–20. Full local text checked for the continuous 1-periodic test formulation. The approximation proof below is reconstructed here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=19"
---

## Replace a yes-or-no interval score by a smooth height {#background}

An interval count gives a point score 1 when it lies inside and 0 otherwise. Another way to inspect a sequence is to assign each position a continuous height $$f(y)$$ and average those heights.

For example, the continuous circle function $$f(y)=\cos(2\pi y)$$ has uniform average zero. If visits favor regions where its height is positive, its observed average can detect that imbalance. One height profile gives one test; a complete distribution law needs all continuous profiles.

## Give each observed point equal weight {#measures}

Let $$y_1,y_2,\ldots$$ be points on the unit circle. The **empirical measure** of the first $$N$$ points places mass $$1/N$$ at each point, including repeated points. Writing $$\delta_y$$ for unit mass at $$y$$,

$$
\mu_N=\frac1N\sum_{n=1}^{N}\delta_{y_n}.
$$

Its average of a test function is $$\int f\,d\mu_N=N^{-1}\sum_{n=1}^{N}f(y_n)$$. The integral means averaging the height with respect to the given mass distribution.

The statement $$\mu_N\Rightarrow\mu$$, called **weak convergence**, means this average tends to $$\int f\,d\mu$$ for every real continuous circle function $$f$$. In coordinates such a function is continuous and 1-periodic, so it agrees across the cut at 0 and 1.

## Identify the uniform target {#uniform}

For uniform circle measure $$\lambda$$, the target average is $$\int_0^1 f(t)\,dt$$, the area under the continuous profile over one period. The continuous-test criterion says

$$
\mu_N\Rightarrow\lambda
\quad\Longleftrightarrow\quad
(y_n)\text{ is uniformly distributed modulo one}.
$$

We prove the two directions using the [interval-frequency definition]({{ '/orb-02-uniform-distribution/' | relative_url }}).

## Approximate a continuous profile by fixed cells {#intervals-to-tests}

A continuous function on the compact circle is uniformly continuous: sufficiently close points have close heights, with one distance threshold working around the whole circle. Choose a fixed equal-cell grid fine enough that the height varies by less than $$\varepsilon$$ on each cell.

Replace the function on each cell by its value at the left endpoint. The resulting step function differs from $$f$$ by less than $$\varepsilon$$ at every point. Its empirical average is a finite weighted sum of cell visit fractions. If interval frequencies converge, that average tends to the corresponding step-function integral. Both the empirical and uniform averages change by at most $$\varepsilon$$ when replacing the step function by $$f$$. Taking a finer fixed grid for each tolerance proves convergence of the continuous averages.

## Use continuous ramps around the two boundaries {#tests-to-intervals}

Conversely suppose all continuous test averages converge to their uniform integrals. Fix a proper half-open arc $$I=[u,v)$$. Choose a small $$\delta>0$$ compared with both its length and its complement's length.

Construct a continuous periodic lower profile that is zero off the arc, rises linearly from zero at the left boundary to one a distance $$\delta$$ inside, and falls to zero near the right boundary. Construct an upper profile equal to one on the arc and its boundary, falling linearly to zero within distance $$\delta$$ outside. Both lie between zero and one and sandwich the interval indicator pointwise. Their disagreement is confined to the two boundary neighborhoods, whose combined length is at most $$4\delta$$.

The two empirical averages converge by assumption. Their uniform integrals squeeze the interval length within $$4\delta$$. Since $$\delta$$ can be chosen arbitrarily small before taking the prefix limit, the interval visit fraction converges to its length. The whole circle is handled by the constant test one.

## Keep continuous tests separate from arbitrary indicators {#scope}

The weak-convergence definition is valid for any probability target $$\mu$$. The interval argument here uses the uniform target, whose boundary points have measure zero. A general target with mass on a boundary needs additional care.

The continuous criterion is **source-checked**. The fixed-grid and ramp reconstruction is **verified here**. Each test is fixed before the prefix limit; one successful test alone does not establish weak convergence.
