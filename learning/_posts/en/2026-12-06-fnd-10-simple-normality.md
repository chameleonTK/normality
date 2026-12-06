---
layout: post
published: true
date: 2026-12-06
title: "When do the single digits share equally?"
description: "Simple normality asks for the right limiting frequency of every digit in one specified base."
lang: en
topic_id: FND-10
translation_key: fnd-10
edition: rewritten
permalink: /fnd-10-simple-normality/
order: 100
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: simple-normality definitions read in Borel (1909), §11, p. 260, and Niven–Zuckerman (1951), §1, p. 103; periodic examples proved here."
prerequisites: [FND-07]
math: true
illustration: simple-normality
theme: mint
caption: "The binary stream 010101… has limiting single-digit frequencies one half each. The all-prefix proof, rather than the six displayed digits, establishes this."
sections:
  - id: background
    title: Equal counts now, or equal limiting shares?
  - id: central-idea
    title: Define simple normality in one base
  - id: worked-example
    title: A predictable stream that satisfies the definition
  - id: controls
    title: Occurrence is not the same as the right frequency
  - id: scope
    title: A single-digit property
question: "In base two, which periodic streams are simply normal: 00110011… and 00010001…? Justify the answer for every sufficiently long prefix, not only complete periods."
answer: "0011 repeated is simply normal: at N = 4m+r, 0 ≤ r ≤ 3, each digit count is 2m+t with 0 ≤ t ≤ r. Its difference from N/2 is t−r/2, of magnitude at most 3; dividing by N tends to zero. In 0001 repeated, the same full-period/remainder count gives limiting frequencies 3/4 for zero and 1/4 for one. These are not 1/2, so that stream is not simply normal."
sources:
  - title: "Émile Borel (1909), Les probabilités dénombrables et leurs applications arithmétiques, §11, printed p. 260 (local PDF p. 14). Existing complete scan rendered/read on 6 December 2026 for the decimal simple-normality definition. The probability-one proof is not used here."
    url: "https://doi.org/10.1007/BF03019651"
  - title: "Ivan Niven and H. S. Zuckerman (1951), On the definition of normal numbers, §1, printed p. 103 (local PDF p. 2). Existing full local text read for simple normality in a specified scale r. The examples in this post are local counting proofs."
    url: "https://doi.org/10.2140/pjm.1951.1.103"
---

## Equal counts now, or equal limiting shares? {#background}

The finite binary string `0101` has two zeros and two ones. Does that
make its infinite continuation balanced? Not by itself: the next million
digits could all be zeros. An infinite property needs a condition about
all sufficiently long prefixes.

The [frequency article]({{ '/fnd-07-limiting-frequency/' | relative_url }})
defined what it means for one digit's proportion to approach a limit.
Now we ask for one particular limit for **every single digit** in a
chosen base. This property is called simple normality.

## Define simple normality in one base {#central-idea}

Fix an integer base $$b\ge2$$ and an infinite stream of digits from
$$\{0,1,\ldots,b-1\}$$. Let $$D_a(N)$$ count the copies of digit $$a$$
in the first $$N$$ positions, where $$N$$ is a positive integer.
The stream is **simply normal in base $$b$$** if

$$
\frac{D_a(N)}N\longrightarrow\frac1b
\quad\text{for every }a\in\{0,\ldots,b-1\}.
$$

In binary the required share is one half for zero and one half for one.
In decimal it is one tenth for each of the ten digits. Having a limit
for each digit is not enough: the limits must be these specified values.

For each fixed digit and every tolerance $$\varepsilon>0$$, there must
be a threshold after which **every** prefix has its proportion within
$$\varepsilon$$ of $$1/b$$. The base stays fixed. There is no claim here
about the same stream's interpretation in another base.

To apply this terminology to a real number, use the fractional digits
of its expansion in that base. At an ambiguous terminating value,
choose the expansion with the zero tail, rather than an eventual tail
of maximal digits. Our examples below specify their streams completely.

## A predictable stream that satisfies the definition {#worked-example}

Consider binary `010101…`. At an even length $$N=2m$$, both digit
counts equal $$m$$. At an odd length $$N=2m+1$$, there are $$m+1$$
zeros and $$m$$ ones. Consequently, for either digit $$a=0$$ or $$a=1$$,

$$
\left|\frac{D_a(N)}N-\frac12\right|\le\frac1{2N}
\qquad(N\ge1).
$$

The bound tends to zero and controls every prefix. Thus the stream
is simply normal in base two. Odd prefixes need not have equal counts;
their imbalance is small after division by the prefix length.

There is nothing unpredictable about this stream: every next digit
is determined by the alternating rule. Simple normality asks for
limiting counts, not an inability to describe or predict the digits.

## Occurrence is not the same as the right frequency {#controls}

Compare binary `001001…`. Write $$N=3m+r$$ with remainder
$$r\in\{0,1,2\}$$. There are $$m$$ ones, so their proportion tends
to one third. The zero proportion is one minus the one proportion,
and tends to two thirds. Both digits occur infinitely often, and both
limiting frequencies exist, but neither is one half. This stream fails
the simple-normality definition in base two.

At the opposite extreme, the all-zero stream has zero frequency for
one and frequency one for zero; it fails as well. These conclusions
come from the infinite rules and exact counts, not from inspecting a
short sample.

Likewise, no finite balanced sample certifies simple normality of a
number whose remaining digits are unspecified. Appending zeros forever
to that sample gives a continuation with limiting zero frequency one.
The initial balance cannot prevent that outcome.

## A single-digit property {#scope}

We defined simple normality in a fixed base and proved an explicit
example by controlling every prefix for each digit. The definition
checks only single digits. It leaves the frequencies of longer words
to a separate condition, introduced in the next topic.

The definition is **source-checked** in Borel and Niven–Zuckerman;
the examples and checkpoint bounds are **verified here**. No claim
about a specified constant such as π follows from this definition,
from a finite test, or from the existence of an easily described
simply normal stream.
