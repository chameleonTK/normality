---
layout: "post"
title: "Perfect balance at selected endpoints can hide biased prefixes"
description: "Use growing runs of zeros and ones to find two sequences of cutoffs with different limits."
lang: "en"
topic_id: "EXA-09"
translation_key: "exa-09"
edition: "rewritten"
permalink: "/exa-09-balanced-endpoints/"
order: 230
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Exact intermediate and end-of-stage counts for the FA-10 example."
prerequisites: ["FND-07","FND-12"]
math: true
illustration: "balanced-endpoints"
theme: "mint"
caption: "After the zero run the share of ones is low. The one run restores the share to 1/2 at the end of the stage."
sections:
  - id: background
    title: "A count that recovers at every checkpoint"
  - id: central-idea
    title: "Track the two cutoffs within each stage"
  - id: worked-example
    title: "The imbalance stays large as the stages grow"
  - id: scope
    title: "The cutoff choice is part of the claim"
question: "At the stage of length-eight runs, what is the share of ones immediately after the zeros?"
answer: "Earlier stages contributed 1 + 2 + 4 = 7 ones and 7 zeros. The stage's eight zeros give 7 ones out of 22 digits, so the share is 7/22."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100), checked for convergence over prefix lengths. The two-cutoff counterexample is derived here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## A count that recovers at every checkpoint {#background}

Begin with one zero then one one. Add two zeros then two ones, then four zeros and four ones. Keep doubling the run lengths. At the end of each stage there are exactly as many zeros as ones. What happens if the inspection takes place just before the following run of ones?

## Track the two cutoffs within each stage {#central-idea}

Stay in base two. In stage $$j\ge0$$ append $$2^j$$ zeros followed by $$2^j$$ ones. Before stage $$j$$, the number of ones is $$1+2+\cdots+2^{j-1}=2^j-1$$, with no ones when $$j=0$$. The number of zeros is the same, so after the new zero run the prefix length is $$3\cdot2^j-2$$. The [frequency]({{ '/fnd-07-limiting-frequency/' | relative_url }}) of ones there is

$$
\frac{2^j-1}{3\cdot2^j-2}\longrightarrow\frac13.
$$

At the end of stage $$j$$ the two counts are equal again. The frequency of ones at those cutoffs is exactly $$1/2$$. Both sequences of cutoffs grow without bound.

## The imbalance stays large as the stages grow {#worked-example}

At stage $$j=2$$ the earlier stages contributed three ones and three zeros. After the next four zeros there are three ones out of ten digits, a share of $$3/10$$. Four ones later the share is $$7/14=1/2$$.

The midpoint proportions approach $$1/3$$ even though the endpoint proportions stay at $$1/2$$. A single limit over all cutoffs would have to agree with both. Thus the limiting frequency of ones over all prefixes does not exist.

## The cutoff choice is part of the claim {#scope}

The [quantifier order]({{ '/fnd-12-quantifier-order/' | relative_url }}) for normality makes the length of the tested word fixed and asks for convergence at every sufficiently large cutoff. This example already fails for the one-digit word `1`. A proof using only selected balanced cutoffs needs another estimate covering the cutoffs in between. Here each new run is comparable to the whole preceding prefix, and the two explicit limits show how much can change between inspected endpoints.

The all-prefix criterion is **source-checked** in Bugeaud. Both cutoff calculations are **verified here**.
