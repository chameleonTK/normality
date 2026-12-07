---
layout: "post"
published: true
title: "Why probability one leaves a prescribed number to be checked"
description: "Prove that a singleton has measure zero and see why an almost-everywhere theorem cannot identify the status of a named point."
lang: "en"
topic_id: "PRO-09"
translation_key: "pro-09"
edition: "rewritten"
permalink: "/pro-09-prescribed-point/"
order: 330
stage: "foundations"
track: "PRO"
knowledge_status: "verified here — 7 December 2026. Reconstructed the singleton counterexample to a pointwise inference, using the source-checked Borel theorem from PRO-07."
prerequisites: ["PRO-07"]
math: true
illustration: "prescribed-point"
theme: "mint"
caption: "A point can be covered by intervals of arbitrarily small length. Removing that one point leaves a set of measure one."
sections:
  - id: background
    title: "A probability-one theorem still allows some failures"
  - id: singleton
    title: "One point has measure zero"
  - id: counterexample
    title: "Build a full-measure set missing the chosen point"
  - id: normality
    title: "Identify the missing pointwise input"
  - id: scope
    title: "What the argument settles"
question: "A set G has measure one in [0,1). Does this force 1/3 to belong to G? Construct a measure-one set that excludes it."
answer: "No. Take G = [0,1) minus {1/3}. A singleton has measure zero, so this complement has measure one and excludes 1/3. To prove that a specified point has a particular property requires information about that property at the point."
sources:
  - title: "Émile Borel (1909), Les probabilités dénombrables et leurs applications arithmétiques, printed pp. 260–261/PDF pp. 14–15. Full local source checked for probability-one normality. The singleton argument below is an elementary local derivation."
    url: "https://doi.org/10.1007/BF03019651"
---

## A probability-one theorem still allows some failures {#background}

[Borel's theorem]({{ '/pro-07-borel-fixed-base/' | relative_url }}) gives a set of measure one whose points are normal in a fixed base. Yet the number zero is outside that set: its canonical expansion contains only zeros and never contains the digit 1.

Thus the probability-one statement can coexist with an explicitly identified failure. To understand what this permits for a general named point, we first measure a one-point set.

## One point has measure zero {#singleton}

Fix $$\alpha\in[0,1)$$. For any $$\delta>0$$, cover $$\alpha$$ by the interval $$(\alpha-\delta,\alpha+\delta)$$, restricted to $$[0,1)$$ if necessary. This interval has length at most $$2\delta$$.

Lebesgue measure $$\lambda$$ is nonnegative and monotone, so $$0\le\lambda(\{\alpha\})\le2\delta$$ for every positive $$\delta$$. It follows that $$\lambda(\{\alpha\})=0$$. The set contains a point even though its measure is zero.

## Build a full-measure set missing the chosen point {#counterexample}

Let $$G_\alpha=[0,1)\setminus\{\alpha\}$$. Removing the zero-measure singleton leaves $$\lambda(G_\alpha)=1$$, but $$\alpha\notin G_\alpha$$. This works for any prescribed $$\alpha$$.

The construction shows why the logical form “almost every point has a property” cannot by itself prove that property for the particular point. It also cannot by itself prove the point is an exception. The theorem's measure statement leaves its membership to be determined.

## Identify the missing pointwise input {#normality}

For a specified number $$x$$ in base $$b$$, normality requires its actual counts to satisfy $$C_w(N)/N\to b^{-k}$$ for every fixed word $$w$$ of length $$k$$. An independent estimate such as

$$
|C_w(N)-Nb^{-k}|\le K_w N^{1-\eta_w}
$$

for all sufficiently large $$N$$, with finite $$K_w$$ and $$\eta_w>0$$ for every fixed word, would establish those limits. Dividing by $$N$$ makes the error tend to zero. The estimate would need to be proved for that $$x$$; the measure-one theorem supplies no such bound at the chosen point.

## What the argument settles {#scope}

The singleton and complement calculations are **verified here**. The probability-one normality result is **source-checked** in Borel. We have identified the gap between a statement about the measure of a set and a claim of membership. Deciding normality for a specified number still requires evidence about that number's own infinite expansion.
