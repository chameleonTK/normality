---
layout: "post"
published: true
title: "A dense radix orbit can visit some intervals with frequency zero"
description: "Use every binary word to make the orbit dense, while zero padding forces its visits to a half-interval to have density zero."
lang: "en"
topic_id: "ORB-10"
translation_key: "orb-10"
edition: "rewritten"
permalink: "/orb-10-density-without-frequency/"
order: 460
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reused the verified EXA-10 construction and proved the dense-orbit/nonuniform-frequency counterexample directly."
prerequisites: ["ORB-02","ORB-09","EXA-10"]
math: true
illustration: "density-without-frequency"
theme: "mint"
caption: "An orbit can reach every open arc while spending a proportion tending to one in the zero-digit half. Density alone imposes no uniform visit shares."
sections:
  - id: background
    title: "Reaching a region leaves the waiting time open"
  - id: construction
    title: "Recall the number with every word and few ones"
  - id: density
    title: "Find a cell inside any open region"
  - id: frequency
    title: "A half-interval still receives the wrong share"
  - id: scope
    title: "Qualitative reach and limiting shares differ"
question: "In the constructed orbit, what is the limiting visit fraction to [1/2,3/4), the cell of the word 10?"
answer: "Every visit to that cell is also a visit to [1/2,1). The latter fraction tends to zero, so the former does too. Uniform distribution would require 1/4, the length of [1/2,3/4)."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Definition 4.19 and the following normality/occurrence and orbit-density remarks, printed p. 92/PDF p. 110. The explicit padded counterexample is reconstructed locally in EXA-10 and here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=110"
---

## Reaching a region leaves the waiting time open {#background}

A [dense radix orbit]({{ '/orb-09-dense-word-occurrence/' | relative_url }}) must encounter every finite word. [Uniform distribution]({{ '/orb-02-uniform-distribution/' | relative_url }}) also specifies how often each interval is visited. To separate the two, we need one orbit that reaches all regions while heavily favoring one part of the circle.

The [universal-word construction]({{ '/exa-10-universal-words-zero-density/' | relative_url }}) already gives digits suited to this task.

## Recall the number with every word and few ones {#construction}

List all nonempty binary words in increasing length, breaking ties numerically: `0`, `1`, `00`, `01`, … . Write $$w_j$$ for the $$j$$-th word and $$S_j$$ for the total length of the first $$j$$ words. At stage $$j$$ append $$j^2S_j$$ zeros and then an intact copy of $$w_j$$.

This gives a canonical binary expansion $$x=0.d_1d_2\cdots$$ with infinitely many zeros and every finite word. During a stage's padding the share of ones cannot exceed the preceding endpoint share, at most $$1/(j-1)^2$$ for $$j\ge2$$. During insertion of $$w_j$$ there are at most $$S_j$$ ones and at least $$j^2S_j$$ positions. The share is at most $$1/j^2$$. Therefore the one-digit frequency is zero at all large prefixes.

## Find a cell inside any open region {#density}

Consider $$z_n=\{2^nx\}$$. Choose a nonempty open arc and a smaller ordinary interval $$(u,v)$$ inside it, avoiding the circle cut. Choose a binary grid width $$\delta=2^{-k}$$ with $$2\delta<v-u$$.

Let $$a=\lfloor u/\delta\rfloor+1$$. The cell $$[a\delta,(a+1)\delta)$$ lies strictly inside $$(u,v)$$: its left endpoint exceeds $$u$$ and its right endpoint is at most $$u+2\delta<v$$. Its length-$$k$$ word occurs in the construction. The word/cell identity gives a radix-orbit visit to the cell, and therefore to the original arc. This proves density directly.

## A half-interval still receives the wrong share {#frequency}

The half-interval $$H=[1/2,1)$$ corresponds exactly to first binary digit 1. The word/cell identity gives

$$
\#\{0\le n<N:z_n\in H\}
=\#\{1\le i\le N:d_i=1\}.
$$

The normalized right side tends to zero by the construction. Since $$H$$ has length $$1/2$$, this orbit is not uniformly distributed. It is a genuine radix orbit of the same number used in the density proof.

## Qualitative reach and limiting shares differ {#scope}

Density permits arbitrarily long waits between visits. In this example every word survives, while the padding dominates the accumulated digit mass. A frequency conclusion needs quantitative information beyond the existence of visits.

The density/occurrence setting is **source-checked**. The explicit counterexample and all-prefix estimates are **verified here**, reusing the separately established construction.
