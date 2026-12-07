---
layout: "post"
title: "What does it mean to choose digits uniformly at random?"
description: "Define independent uniform digits and see why choosing a uniform point in the unit interval produces the same finite probabilities."
lang: "en"
topic_id: "PRO-01"
translation_key: "pro-01"
edition: "rewritten"
permalink: "/pro-01-uniform-random-digits/"
order: 250
stage: "foundations"
track: "PRO"
knowledge_status: "source-checked — 7 December 2026. Read Borel’s historical setting and Bugeaud’s interval formula. Verified the modern finite probability calculation here."
prerequisites: ["FND-05"]
math: true
illustration: "uniform-random-digits"
theme: "mint"
caption: "Two independent binary choices give four equally likely two-digit words."
sections:
  - id: background
    title: "Start with repeated fair choices"
  - id: central-idea
    title: "Specify uniform and independent"
  - id: worked-example
    title: "Read the digits of a uniformly chosen point"
  - id: scope
    title: "The probability is over the choice of the point"
question: "In base three, what is the probability that digit 1 is 2 and digit 4 is 0, with digits 2 and 3 unrestricted?"
answer: "The two specified positions are independent, so the probability is (1/3)² = 1/9. Counting four-digit prefixes also works. Nine of the 81 prefixes have the required first and fourth digits."
sources:
  - title: "Émile Borel (1909), Les probabilités dénombrables et leurs applications arithmétiques, printed pp. 260–261 (PDF pp. 14–15), checked in the local primary scan for the historical setting."
    url: "https://doi.org/10.1007/BF03019651"
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, proof of Theorem 4.14, printed p. 89 (PDF p. 107), for the half-open prefix intervals."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=107"
---

## Start with repeated fair choices {#background}

Imagine tossing a fair coin once for each binary position. Use 0 for one face and 1 for the other. Each position has a uniform choice among the two digits, and learning one outcome does not change the probabilities for other tosses. In any integer base $$b\ge2$$ the analogous model chooses among the digits $$0,\ldots,b-1$$.

## Specify uniform and independent {#central-idea}

Two coin tosses give the four words `00`, `01`, `10` and `11`, each with probability $$1/4$$. If we care only about the first digit, the two words starting with 0 have total probability $$1/2$$. Specifying both digits requires multiplying two factors of $$1/2$$. The same rule applies when we select positions farther apart.

Fix the base $$b$$ and use $$D_i$$ for the digit chosen at position $$i$$. Uniformity means each value of $$D_i$$ has probability $$1/b$$. Independence means that for any finite selection of distinct positions, the probability of specified digit values at all those positions is the product of the individual probabilities. Thus prescribing $$r$$ digit values at distinct positions has probability $$b^{-r}$$.

In particular, a specific [word]({{ '/fnd-05-overlapping-words/' | relative_url }}) of length $$k$$ at the beginning has probability $$b^{-k}$$. The result multiplies probabilities of digits at distinct positions, which is different from multiplying probabilities of two word events that share positions.

## Read the digits of a uniformly chosen point {#worked-example}

Choose a point $$X$$ uniformly in $$[0,1)$$, so the probability of a half-open interval is its length. The [cylinder interval]({{ '/fnd-16-cylinder-interval/' | relative_url }}) for any canonical prefix of length $$m$$ has length $$b^{-m}$$. To prescribe values at $$r$$ distinct positions, let $$m$$ be the largest position mentioned. The other $$m-r$$ positions are free, so $$b^{m-r}$$ prefixes satisfy the prescription. Their intervals are disjoint. The probability is

$$
b^{m-r}\,b^{-m}=b^{-r}.
$$

This produces uniform individual digits and the independence rule for every finite choice of positions.

## The probability is over the choice of the point {#scope}

The digit randomness comes from the choice of $$X$$. Once a particular number is specified, its digits are fixed. The finite probability calculation alone also leaves open what happens to frequencies along an infinite sample. Those limits need a separate argument.

The historical setting and interval formula are **source-checked**. The finite joint-probability calculation is **verified here**.
