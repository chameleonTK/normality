---
layout: "post"
published: true
title: "Why close points can disagree on interval membership"
description: "A shrinking distance does not control a discontinuous indicator unless visits near the interval boundaries are also controlled."
lang: "en"
topic_id: "ORB-08"
translation_key: "orb-08"
edition: "rewritten"
permalink: "/orb-08-boundary-control/"
order: 440
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reconstructed the boundary-strip comparison underlying T58 and RQ-14 HOT-01, with a counterexample and explicit limit order."
prerequisites: ["ORB-01","ORB-03"]
math: true
illustration: "boundary-control"
theme: "mint"
caption: "Two points can be very close while falling on opposite sides of c. Their scores for [0,c) are then 1 and 0."
sections:
  - id: background
    title: "A boundary can separate two nearly identical positions"
  - id: indicator
    title: "The interval score jumps at its boundaries"
  - id: counts
    title: "Count every possible disagreement"
  - id: uniform
    title: "When the boundary term becomes small"
  - id: scope
    title: "The counterexample identifies the missing hypothesis"
question: "If two sequences are eventually within δ in circle distance, and the first has upper limiting visit frequency at most 0.03 near the two interval boundaries, what upper bound follows for their normalized interval-count difference?"
answer: "The finitely many early indices contribute a term tending to zero. Every later disagreement requires the first point to be in the boundary neighborhood, so the upper limit of the absolute frequency difference is at most 0.03."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 1.2 and Theorem 4.14 proofs, printed pp. 1–2 and 89–90. Continuous tests and interval approximation checked locally. The explicit boundary-count inequality is a local derivation following the T58/HOT-01 record."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=19"
---

## A boundary can separate two nearly identical positions {#background}

Consider $$x_n=1/2-1/(n+3)$$ and $$y_n=1/2+1/(n+3)$$ for $$n\ge1$$. Their [circle distance]({{ '/orb-01-fractional-circle/' | relative_url }}) tends to zero.

Yet every $$x_n$$ lies in $$[0,1/2)$$ and every $$y_n$$ lies outside. Their interval visit fractions are always one and zero. These are two explicitly defined sequences of points; no radix-orbit claim is needed for the counterexample.

## The interval score jumps at its boundaries {#indicator}

For a proper half-open arc $$I=[u,v)$$ on the unit circle, let $$1_I(z)$$ be 1 inside and 0 outside. This score is discontinuous at the two boundary points. Approaching a boundary from opposite sides can leave a score difference of one even as the distance vanishes.

Fix a small $$\delta>0$$ and let $$B_\delta$$ be the points at circle distance at most $$\delta$$ from either boundary. If $$d_{\mathbb T}(x_n,y_n)<\delta$$ and $$x_n\notin B_\delta$$, a shortest connecting arc cannot cross a boundary. The two interval scores must agree.

## Count every possible disagreement {#counts}

Suppose $$d_{\mathbb T}(x_n,y_n)\to0$$. For the chosen fixed $$\delta$$, choose $$M$$ so that the distance is below $$\delta$$ for every $$n\ge M$$. Write $$V_I^x(N)$$ and $$V_I^y(N)$$ for the interval counts. Since each disagreement changes the sum by at most one,

$$
|V_I^x(N)-V_I^y(N)|
\le M-1+\#\{1\le n\le N:x_n\in B_\delta\}.
$$

This bound includes the finitely many early indices and all later boundary-strip visits. It holds without an independence assumption.

## When the boundary term becomes small {#uniform}

If the first sequence is uniformly distributed, its frequency of visits to $$B_\delta$$ tends to its length. The neighborhood is a finite union of intervals after splitting at the circle cut. Including its finitely many boundary points leaves the same limit: the visit frequency to a fixed point is bounded by that to arbitrarily short surrounding intervals, and is therefore zero.

The neighborhood length is at most $$4\delta$$. Divide the count inequality by $$N$$ and take the upper limit, with $$\delta$$ fixed. It is at most $$4\delta$$. Then choose $$\delta$$ arbitrarily small. The normalized count difference tends to zero, so the second sequence has the same interval-frequency limits and is uniformly distributed too.

## The counterexample identifies the missing hypothesis {#scope}

In the opening example, every point eventually stays inside any fixed neighborhood of $$1/2$$. Boundary-strip visits have limiting frequency one, so the extra term does not vanish.

The [word-to-cell identity]({{ '/orb-03-word-interval-count/' | relative_url }}) uses just such discontinuous scores. To transfer counts between close orbits, one must control visits near the relevant cell boundaries. The inequality, counterexample and conditional transfer are **verified here**. The continuous and interval formulations used for context are **source-checked**.
