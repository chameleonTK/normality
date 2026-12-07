---
layout: "post"
published: true
title: "Changing finitely many digits preserves normality"
description: "A fixed number of substitutions can change only a bounded number of occurrences of each fixed word."
lang: "en"
topic_id: "STR-01"
translation_key: "str-01"
edition: "rewritten"
permalink: "/str-01-finite-digit-changes/"
order: 580
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: finite-substitution proof and examples. Source-checked: Szüsz–Volkmann (1994), §0.9 p. 401, local scan PDF p. 4; the source states a broader edit relation."
prerequisites: ["FND-05","FND-09"]
math: true
illustration: "finite-digit-changes"
theme: "mint"
caption: "One changed coordinate can affect overlapping words near that coordinate. Beyond the last edit, the original and modified streams agree."
sections:
  - id: background
    title: "Can a typo destroy an infinite frequency?"
  - id: counting
    title: "Fix a word before counting the damage"
  - id: limit
    title: "Divide by the number of starts"
  - id: example
    title: "A bound on starts, not just on changed digits"
  - id: scope
    title: "What happens to the represented real number?"
question: "If five digit positions are changed, what bound does the proof give for the difference between the frequencies of a fixed four-digit word among N starts?"
answer: "At most 20 starts can be affected, so the absolute frequency difference is at most 20/N. The bound may overcount overlapping affected windows, which is harmless."
sources:
  - title: "Szüsz & Volkmann (1994), §0.9, printed p. 401 (local scan PDF p. 4); finite substitutions are a special case"
    url: "https://doi.org/10.1515/form.1994.6.399"
---

## Can a typo destroy an infinite frequency? {#background}

Imagine an infinite base-ten digit stream that is known to be normal. You replace the hundredth digit with zero. Some nearby words disappear and others appear. Could this single change spoil normality?

A length-three word can notice that edit only when its window includes the hundredth digit. Every window far away is unchanged. That local observation is the whole mechanism: finitely many edited coordinates can affect only finitely many starts for each fixed word length.

The edit here is a **substitution**. Positions stay in place; no digits are inserted or removed. We prove preservation of normality for this one operation.

## Fix a word before counting the damage {#counting}

Fix an integer base $$b\ge2$$ and two streams $$x_1x_2\ldots$$ and $$y_1y_2\ldots$$ over digits $$0,\ldots,b-1$$. Let $$E=\{j:x_j\ne y_j\}$$ be finite, with $$M$$ members.

For a fixed word $$w$$ of positive length $$k$$, write $$C_x(w,N)$$ for its count at starts $$1,\ldots,N$$ in $$x$$. Windows may continue past digit $$N$$. Define $$C_y$$ the same way.

If an edit lies at position $$j$$, a window containing it must start in
$$
\max(1,j-k+1),\ldots,j.
$$
This list has at most $$k$$ starts. Taking the union over the $$M$$ edited positions therefore gives at most $$kM$$ affected starts, for every $$N$$.

At every other start the entire word window agrees. Each affected start can change the occurrence count by at most one, so
$$
|C_y(w,N)-C_x(w,N)|\le kM.
$$
Nearby edits may affect the same window. Counting it more than once only enlarges this upper bound.

## Divide by the number of starts {#limit}

For every $$N\ge1$$,
$$
\left|\frac{C_y(w,N)}N-\frac{C_x(w,N)}N\right|
\le\frac{kM}N\longrightarrow0.
$$
Here $$k$$ and the edit set are fixed before $$N$$ tends to infinity.

If $$x$$ is normal in base $$b$$, its frequency for this word tends to $$b^{-k}$$. The displayed bound forces the same limit for $$y$$. Repeating the argument for every fixed positive length and every word proves normality of $$y$$.

The bound is symmetric in the two streams. Thus finite substitutions preserve normality **in both directions**: either both streams are normal in the fixed base or neither is. We have not assumed that the modified stream is normal to prove its frequency limit.

## A bound on starts, not just on changed digits {#example}

For a three-digit word, an edit at position $$10$$ can affect starts $$8,9,10$$. If another edit occurs at position $$11$$, the affected starts lie in $$8,9,10,11$$. There are only four, although the general bound gives $$3\cdot2=6$$.

This also explains why a finite repair cannot turn the alternating binary stream into a normal one. Its limiting frequency of $$00$$ remains zero after any finite number of substitutions. The theorem preserves the failure of normality as well as normality itself.

## What happens to the represented real number? {#scope}

When $$x$$ is the canonical digit expansion of a normal real number, its tail cannot be eventually all zeros or eventually all digits $$b-1$$: either tail would violate normality. Finite substitutions leave that tail property unchanged. The edited stream therefore remains the canonical expansion of the real number represented by its digit series.

The result does not say that finitely many digits can prove the original stream normal. It starts with a normality hypothesis and transfers its infinite limits. Nor is this proof about arbitrary arithmetic changes: adding a number can produce carries through many positions.

The finite estimate and the limit transfer above are **verified here**. The primary source states a broader zero-density edit invariance; only finite substitutions have been proved in this post.
