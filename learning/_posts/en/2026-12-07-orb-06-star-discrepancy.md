---
layout: "post"
published: true
title: "Star discrepancy measures the largest anchored-interval error"
description: "Take the supremum of finite visit-frequency errors and keep normalized and unnormalized versions distinct."
lang: "en"
topic_id: "ORB-06"
translation_key: "orb-06"
edition: "rewritten"
permalink: "/orb-06-star-discrepancy/"
order: 420
stage: "foundations"
track: "ORB"
knowledge_status: "source-checked — 7 December 2026. Read the local discrepancy definitions in Bugeaud §1.3 and Aistleitner et al. (2017), and reconstructed the anchored version and normalization checks."
prerequisites: ["ORB-02","FND-09"]
math: true
illustration: "star-discrepancy"
theme: "mint"
caption: "F_N(t) is a step function of the interval endpoint. Star discrepancy is the supremum of its vertical distance from the uniform target t."
sections:
  - id: background
    title: "Look at all intervals starting from zero"
  - id: definition
    title: "Take the least upper bound of the errors"
  - id: normalization
    title: "A count error is N times a frequency error"
  - id: limits
    title: "Relate the finite quantity to uniform distribution"
  - id: example
    title: "Notice the strict endpoint convention"
question: "Four points lie at 1/8, 3/8, 5/8 and 7/8. What are their normalized star discrepancy and the corresponding count discrepancy?"
answer: "The frequency staircase differs from t by at most 1/8 and reaches that magnitude at a left side of a jump. Thus D* = 1/8. Multiplying by N = 4 gives count discrepancy E* = 1/2."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, §1.3, printed p. 10/PDF p. 28, Definition 1.11 and its uniform-distribution criterion. Full interval discrepancy is normalized there. The anchored specialization and comparisons are derived here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=28"
  - title: "Aistleitner, Becher, Scheerer and Slaman (2017), On the construction of absolutely normal numbers, preliminaries, normalized interval discrepancy definition in the local full text. Used as a convention check."
    url: "https://arxiv.org/abs/1707.02628"
---

## Look at all intervals starting from zero {#background}

Place two points at $$1/4$$ and $$3/4$$. For an interval $$[0,t)$$ let $$F_N(t)$$ be the fraction of points it contains. With these two points, that fraction is 0 up to the first point, then $$1/2$$, then 1.

Uniformly spread points would give a target share $$t$$. Comparing the staircase $$F_N(t)$$ with the line $$t$$ measures how far this finite sample is from that target. The largest possible error here is $$1/4$$.

## Take the least upper bound of the errors {#definition}

For points $$y_1,\ldots,y_N\in[0,1)$$ with $$N\ge1$$, define

$$
F_N(t)=\frac1N\#\{1\le n\le N:y_n<t\},\qquad 0\le t\le1.
$$

The **normalized star discrepancy** is

$$
D_N^*=\sup_{0\le t\le1}|F_N(t)-t|.
$$

The supremum is the least upper bound. It can be approached without being attained, because $$F_N$$ jumps immediately after a sample point. The star indicates that intervals are anchored at zero.

## A count error is N times a frequency error {#normalization}

The corresponding unnormalized quantity is

$$
E_N^*=\sup_{0\le t\le1}
\left|\#\{n\le N:y_n<t\}-Nt\right|=ND_N^*.
$$

Thus $$D_N^*\to0$$ is the same as $$E_N^*=o(N)$$, using the [relative-error notation]({{ '/fnd-09-counting-errors/' | relative_url }}). A formula naming a discrepancy must state which convention it uses.

For a general interval $$[u,v)$$ its count is $$N(F_N(v)-F_N(u))$$. The triangle inequality bounds its normalized error by $$2D_N^*$$. If $$D_N$$ is the supremum over all such intervals, then $$D_N^*\le D_N\le2D_N^*$$.

## Relate the finite quantity to uniform distribution {#limits}

If $$D_N^*\to0$$, the two-endpoint bound gives the right limit for every fixed interval, hence [uniform distribution]({{ '/orb-02-uniform-distribution/' | relative_url }}).

For the converse, suppose all fixed intervals have their frequency limits. Choose an integer grid size $$m$$ and use the endpoints $$j/m$$ for $$j=0,\ldots,m$$. At these finitely many endpoints $$F_N(j/m)\to j/m$$. Monotonicity sandwiches $$F_N(t)$$ between the values at the adjacent grid endpoints. Consequently

$$
D_N^*\le\max_{0\le j\le m}|F_N(j/m)-j/m|+\frac1m.
$$

First choose $$m$$ for the desired tolerance and then take $$N$$ large. This proves $$D_N^*\to0$$. Pointwise endpoint convergence became a uniform bound through the fixed grid.

## Notice the strict endpoint convention {#example}

With points 0 and $$1/2$$, the value at $$t=0$$ is zero. At a small positive $$t$$ the fraction is $$1/2$$, so the error approaches $$1/2$$ as $$t$$ decreases to zero. The star discrepancy is $$1/2$$ even though that extreme is not attained at $$t=0$$.

The source definitions are **source-checked**. The anchored comparisons, examples and fixed-grid proof are **verified here**. A finite discrepancy value describes a sample; an asymptotic proof needs its behavior as $$N$$ grows.
