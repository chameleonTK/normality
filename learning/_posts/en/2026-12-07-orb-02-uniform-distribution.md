---
layout: "post"
published: true
title: "Uniform distribution means the right share of visits to every interval"
description: "Define uniform distribution modulo one through fixed half-open intervals and all-prefix visit frequencies."
lang: "en"
topic_id: "ORB-02"
translation_key: "orb-02"
edition: "rewritten"
permalink: "/orb-02-uniform-distribution/"
order: 380
stage: "foundations"
track: "ORB"
knowledge_status: "source-checked — 7 December 2026. Read Bugeaud, Definition 1.1, p. 1, and reconstructed the interval-count examples."
prerequisites: ["ORB-01","FND-07"]
math: true
illustration: "uniform-distribution"
theme: "mint"
caption: "Uniform distribution requires the share of visits to [u,v) to tend to its length v−u. The left boundary is included and the right boundary is excluded."
sections:
  - id: background
    title: "A balanced half can conceal an empty smaller interval"
  - id: count
    title: "Count membership in one fixed interval"
  - id: definition
    title: "Require its limit to equal interval length"
  - id: example
    title: "Check the missing visits at all cutoffs"
  - id: scope
    title: "A sequence of points has no automatic randomness assumption"
question: "A sequence repeats 1/8, 3/8, 5/8, 7/8 forever. Every quarter interval gets the right limiting share. Is the sequence uniformly distributed?"
answer: "No. The fixed interval [0,1/10) receives no visits, so its limiting visit share is zero rather than 1/10. The four quarter tests cover only finitely many of the required intervals."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Definition 1.1, printed p. 1/PDF p. 19. Full local text read for the half-open interval frequency definition."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=19"
---

## A balanced half can conceal an empty smaller interval {#background}

Repeat the two positions $$1/4,3/4,1/4,3/4,\ldots$$ on the unit interval. Half the positions lie in $$[0,1/2)$$ and half in $$[1/2,1)$$, matching the lengths of those intervals.

But $$[0,1/8)$$ receives no visits. Its length is positive. To describe uniform spreading along an infinite sequence, we need a requirement for every interval, including the smaller ones.

## Count membership in one fixed interval {#count}

Let $$x_1,x_2,\ldots$$ be any real sequence and put $$y_n=\{x_n\}$$ using its [fractional parts]({{ '/orb-01-fractional-circle/' | relative_url }}). Choose $$0\le u<v\le1$$ and define

$$
V_{u,v}(N)=\#\{1\le n\le N:u\le y_n<v\}.
$$

The symbol $$\#$$ means the number of elements in the finite set. The ratio $$V_{u,v}(N)/N$$ is the [visit frequency through cutoff $$N$$]({{ '/fnd-07-limiting-frequency/' | relative_url }}). The interval includes $$u$$ and excludes $$v$$. A visit exactly at a grid boundary is therefore assigned to one side.

## Require its limit to equal interval length {#definition}

The sequence is **uniformly distributed modulo one** when for every fixed interval $$[u,v)$$,

$$
\frac{V_{u,v}(N)}{N}\longrightarrow v-u
\qquad\text{as }N\to\infty.
$$

More explicitly, for every choice of $$u,v$$ and positive tolerance $$\varepsilon$$, some cutoff $$N_0$$ makes the error less than $$\varepsilon$$ for every $$N\ge N_0$$. The cutoff may depend on the interval and tolerance. This definition takes the limit after choosing the interval; it does not ask for a single cutoff valid at every interval size simultaneously.

The target $$v-u$$ is its length because it occupies that fraction of the unit interval.

## Check the missing visits at all cutoffs {#example}

For the opening two-position sequence, the count in $$[0,1/2)$$ is $$\lceil N/2\rceil$$, whose normalized value tends to $$1/2$$. In $$[0,1/8)$$ the count is zero for every positive $$N$$. This one fixed interval disproves uniform distribution.

The whole interval $$[0,1)$$ always receives $$N$$ visits and has the correct frequency one for every sequence. That condition alone imposes no restriction on how visits are arranged inside it.

## A sequence of points has no automatic randomness assumption {#scope}

The definition applies to prescribed deterministic sequences as well as sequences chosen by a probability model. Proving it requires interval frequencies over the infinite sequence. Finite samples may illustrate those frequencies, while a proof must control all sufficiently large cutoffs for each test interval.

The definition is **source-checked** in Bugeaud. The periodic counterexamples and their exact all-prefix counts are **verified here**.
