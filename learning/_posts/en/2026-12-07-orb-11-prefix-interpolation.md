---
layout: "post"
published: true
title: "A cutoff-gap bound that fills every prefix"
description: "Quantify how endpoint errors and relative gaps together control a counting frequency at all intermediate lengths."
lang: "en"
topic_id: "ORB-11"
translation_key: "orb-11"
edition: "rewritten"
permalink: "/orb-11-prefix-interpolation/"
order: 470
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reconstructed the deterministic cutoff-gap estimate used in the local long/prefix interpolation record and RQ-06 §2."
prerequisites: ["FND-09","EXA-09"]
math: true
illustration: "prefix-interpolation"
theme: "mint"
caption: "A count can change by at most N−Mⱼ after cutoff Mⱼ. Dividing by Mⱼ bounds the intermediate error by the endpoint error plus the relative gap."
sections:
  - id: background
    title: "A small endpoint error leaves a gap to fill"
  - id: statement
    title: "Keep the count and target fixed"
  - id: proof
    title: "Compare the added count with its target"
  - id: limits
    title: "Turn the finite bound into a limit"
  - id: scope
    title: "A sufficient gap condition keeps the inference honest"
question: "Suppose cutoffs are M_j = j³ and the normalized endpoint error is at most 2/j. Give a bound for intermediate frequency errors that tends to zero."
answer: "The gap is (j+1)³−j³ = 3j²+3j+1. Divide by j³ and add 2/j to get 5/j + 3/j² + 1/j³. This controls every N from j³ through just before (j+1)³ and tends to zero."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, §4.1 and proof of Theorem 4.14, printed pp. 82 and 90, for fixed-word count and interval-visit conventions. The cutoff-gap lemma is a local deterministic derivation used in RQ-06 §2 and the long/prefix interpolation note."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## A small endpoint error leaves a gap to fill {#background}

Suppose a count has almost the right proportion at lengths 1000 and 1100. At an intermediate length, its value cannot change faster than one count per new position. The gap of 100 is therefore useful information.

By contrast, [balanced endpoints can conceal a large bias]({{ '/exa-09-balanced-endpoints/' | relative_url }}) when a new block is comparable with everything read before. We want one inequality that shows what the gap must contribute to an all-prefix argument.

## Keep the count and target fixed {#statement}

Let $$A(N)$$ be a count satisfying $$0\le A(N+1)-A(N)\le1$$ and fix $$p\in[0,1]$$. Choose strictly increasing positive integer cutoffs $$M_1<M_2<\cdots$$ tending to infinity. Define the endpoint error

$$
e_j=\frac{|A(M_j)-pM_j|}{M_j}
$$

and the gap $$G_j=M_{j+1}-M_j$$. For every $$M_j\le N<M_{j+1}$$ we will prove

$$
\left|\frac{A(N)}N-p\right|
\le e_j+\frac{G_j}{M_j}.
$$

This is a finite bound for every intermediate length, before making any limiting assumption.

## Compare the added count with its target {#proof}

Put $$\Delta=N-M_j$$. The increment $$A(N)-A(M_j)$$ lies between zero and $$\Delta$$. Its target increment $$p\Delta$$ lies in the same interval. Their difference has magnitude at most $$\Delta$$.

Consequently $$|A(N)-pN|\le|A(M_j)-pM_j|+\Delta$$. Divide by $$N\ge M_j$$ and use $$\Delta<G_j$$ to obtain the displayed bound. This proof uses only bounded count increments, so it applies to digit counts and to all-start counts for any one fixed word.

## Turn the finite bound into a limit {#limits}

If $$e_j\to0$$ and $$G_j/M_j\to0$$, the bound tends to zero for every intermediate prefix. The covering index $$j$$ also grows as $$N$$ does, so $$A(N)/N\to p$$ over all lengths.

The gap condition can be written $$M_{j+1}/M_j\to1$$. It supplies the [small relative-error scale]({{ '/fnd-09-counting-errors/' | relative_url }}) needed to fill the unchecked lengths. For squares, $$G_j/M_j=(2j+1)/j^2\to0$$. Cubes work too, as the checkpoint shows.

## A sufficient gap condition keeps the inference honest {#scope}

For doubled cutoffs the relative gap stays one. The bound then gives no vanishing intermediate error, and the growing-block example shows how a conclusion can fail. This does not say that every sequence checked at doubled cutoffs fails; it identifies the extra control this lemma needs.

The fixed-count conventions are **source-checked**. The finite inequality, its limit consequence and the polynomial schedules are **verified here**. Base and word parameters remain fixed when this lemma is applied to word frequencies.
