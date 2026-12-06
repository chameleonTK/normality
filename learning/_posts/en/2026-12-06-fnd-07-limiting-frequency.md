---
layout: post
published: true
date: 2026-12-06
title: "What does it mean for a digit's frequency to settle down?"
description: "A limiting frequency controls every sufficiently long prefix, even when the observed proportions keep moving up and down."
lang: en
topic_id: FND-07
translation_key: fnd-07
edition: rewritten
permalink: /fnd-07-limiting-frequency/
order: 70
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: limiting single-digit frequency checked in Bugeaud (2012), Definition 4.1; all-prefix examples and finite-evidence controls derived here."
prerequisites: [FND-05]
math: true
illustration: limiting-frequency
theme: mint
caption: "Zero proportions in the alternating stream 010101… fluctuate around one half. These finite points illustrate the formula proved in the text."
sections:
  - id: background
    title: Must a proportion move in only one direction?
  - id: central-idea
    title: Count, divide, then define a limit
  - id: worked-example
    title: Control every prefix of an alternating stream
  - id: evidence
    title: Why a finite prefix cannot certify the limit
  - id: scope
    title: A frequency claim needs an infinite argument
question: "For zeros in 010101…, find the proportion at N = 101 and its distance from 1/2. Give a convenient threshold N₀ after which every proportion differs from 1/2 by less than 0.01."
answer: "There are 51 zeros in the first 101 digits, so f₀(101) = 51/101 and the distance from 1/2 is 1/202. For all N, the distance is at most 1/(2N). Taking N₀ = 51 works, since N ≥ 51 gives 1/(2N) ≤ 1/102 < 1/100 = 0.01. This is a sufficient threshold, not a claim that it is the smallest one."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Definition 4.1, printed p. 78 (PDF p. 96). Existing full local text read on 6 December 2026: the frequency of a digit is the limit of its count divided by prefix length, if that limit exists. Examples and quantitative bounds are derived here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## Must a proportion move in only one direction? {#background}

In the infinite binary stream `010101…`, half the first two digits are
zeros. Among the first three, two thirds are zeros. At four digits the
proportion returns to one half, then rises to three fifths at five.
Can this moving sequence still have a frequency of one half?

Yes. A limit does not require every new value to move closer to its
destination. What matters is that all sufficiently late values stay
within any tolerance we choose. We will make that requirement precise.

## Count, divide, then define a limit {#central-idea}

Fix an integer base $$b\ge2$$, an infinite digit stream and one digit
$$a\in\{0,\ldots,b-1\}$$. Using the [counting idea]({{ '/fnd-05-overlapping-words/' | relative_url }}),
let $$D_a(N)$$ be the number of copies of $$a$$ among the first $$N$$
digits. For each positive integer $$N$$ define its relative frequency
in that prefix:

$$
f_a(N)=\frac{D_a(N)}{N}.
$$

The numerator counts appearances; the denominator counts positions.
Thus $$0\le f_a(N)\le1$$. We do not divide by zero at $$N=0$$.

A number $$\ell$$ is the **limiting frequency** of digit $$a$$ when
the following requirement holds. For every tolerance $$\varepsilon>0$$,
there is a positive integer threshold $$N_0$$ such that **every** integer
$$N\ge N_0$$ satisfies

$$
|f_a(N)-\ell|<\varepsilon.
$$

The bars mean distance on the number line. We write $$f_a(N)\to\ell$$
as $$N\to\infty$$ for this condition. The digit, base, stream and
candidate value $$\ell$$ are fixed before choosing a tolerance. The
threshold may depend on them and on the tolerance, but once chosen it
must work for all later prefixes. Success at infinitely many selected
cutoffs is not by itself the stated condition.

Every finite proportion can be computed from its prefix. A limiting
frequency is defined only when this limit exists.

## Control every prefix of an alternating stream {#worked-example}

For zeros in `010101…`, the first few values are

| N | Number of zeros | Proportion |
|---|---|---|
| 1 | 1 | 1 |
| 2 | 1 | 1/2 |
| 3 | 2 | 2/3 |
| 4 | 2 | 1/2 |
| 5 | 3 | 3/5 |
| 6 | 3 | 1/2 |

The table illustrates the behavior but cannot establish an infinite
claim. To prove the limit, count at an arbitrary cutoff.
If $$N=2m$$ is even, there are $$m$$ zeros, so the proportion is
exactly one half. If $$N=2m+1$$ is odd, there are $$m+1$$ zeros, so

$$
f_0(N)=\frac{m+1}{2m+1}=\frac12+\frac1{2N}.
$$

Combining the two cases gives, for every positive integer $$N$$,

$$
\left|f_0(N)-\frac12\right|\le\frac1{2N}.
$$

Given any $$\varepsilon>0$$, choose a positive integer
$$N_0>1/(2\varepsilon)$$. For every $$N\ge N_0$$ the error is smaller
than $$\varepsilon$$. This proves the limiting zero frequency is one
half, including all odd prefixes between the exactly balanced even ones.

## Why a finite prefix cannot certify the limit {#evidence}

Take any observed prefix of length $$M\ge1$$ containing $$Z$$ zeros.
One continuation appends zeros forever; another appends ones forever.
Both have exactly the same observed digits.

For the zero continuation and every $$N\ge M$$, the zero count is
$$Z+N-M$$. Its proportion is $$1-(M-Z)/N$$, tending to one.
For the one continuation the zero count remains $$Z$$, so its
proportion $$Z/N$$ tends to zero.

Thus the same finite data can be followed by completely different
limiting frequencies. The proof for the alternating stream worked
because its infinite rule determined every future prefix, letting us
derive an all-prefix bound. A long numerical table alone does not
supply that bound for an otherwise unspecified continuation.

## A frequency claim needs an infinite argument {#scope}

We defined a limiting frequency through tolerances and one threshold
that controls all later prefixes. The alternating example proves that
oscillation is compatible with convergence; the continuation example
explains the limitation of finite observations.

The definition is **source-checked** in Bugeaud's Definition 4.1;
the counts, bounds and examples are **verified here**. No probability
model or equal-frequency assumption was used. This post addresses one
digit's frequency, without claiming anything about all longer words
or the normality of a prescribed number.
