---
layout: post
published: true
date: 2026-12-06
title: "Can two copies of 11 share a digit?"
description: "Treat a digit word as an ordered string and slide a window one place at a time to count every occurrence."
lang: en
topic_id: FND-05
translation_key: fnd-05
edition: rewritten
permalink: /fnd-05-overlapping-words/
order: 50
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: contained-window block counting checked in Bugeaud (2012), printed p. 78; finite examples and indexing verified here."
prerequisites: [FND-01]
math: true
illustration: overlapping-words
theme: mint
caption: "In 11101, the word 11 starts at positions one and two. The two windows share the digit in position two."
sections:
  - id: background
    title: Does a digit get used up?
  - id: central-idea
    title: A word is an ordered list of digits
  - id: worked-example
    title: Slide one place at a time
  - id: notation
    title: Define the finite count
  - id: scope
    title: Count what is present
question: "Find every occurrence of the word 101 in the finite string 10101. How many starting positions can be checked, and which positions give a match?"
answer: "The string has length 5 and the word length 3, so there are 5−3+1 = 3 eligible starts. The windows at starts 1, 2 and 3 are 101, 010 and 101. There are two matches, at starts 1 and 3. They share the digit in position 3; neither match is discarded."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, chapter 4 opening, block-count definition immediately after equation (4.1), printed p. 78 (PDF p. 96). Existing full local PDF read on 6 December 2026; its zero-based starts 0 through N−k correspond to the contained one-based starts 1 through L−k+1 used here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## Does a digit get used up? {#background}

Look for `11` in the string `11101`. The first two digits make one copy.
The second and third digits make another. Should we count both, even
though they share a digit?

For the counting convention used here, yes. We count **starting positions**.
Finding a match does not use up its digits. To keep this idea precise,
we will work with a finite string and examine only windows completely
contained in it. Every digit we inspect is already visible.

The [place-value article]({{ '/fnd-01-place-value/' | relative_url }})
explained which digits belong to a base. We now care about their order
within a string, before making any statement about infinite expansions.

## A word is an ordered list of digits {#central-idea}

Fix an integer base $$b\ge2$$. Its **alphabet**, meaning its set of allowed
digits, is $$A_b=\{0,1,\ldots,b-1\}$$. A **word of length $$k$$** is an
ordered list of $$k$$ such digits, where $$k\ge1$$ is an integer.
For example, in binary, `11` is a word of length two and `010` is a
word of length three.

A word records positions. `01` and `1` are different words, even though
the integer numerals $$(01)_2$$ and $$(1)_2$$ have the same numerical
value. The first word asks for a zero followed by a one; the second asks
only for a one. Likewise `01` and `10` have the same digits in different
orders and therefore ask different questions.

There are $$b^k$$ words of length $$k$$, because each of the $$k$$ places
has $$b$$ choices. For binary words of length two, the complete list is
`00`, `01`, `10`, `11`. This counts possibilities; it does not say that
each must occur, or assign probabilities to them.

## Slide one place at a time {#worked-example}

Number the digits of `11101` starting at one. To find `11`, take a
two-digit window, compare it with `11`, then move its starting position
one place to the right.

| Starting position | Positions in the window | Word seen | Match with 11? |
|---|---|---|---|
| 1 | 1, 2 | 11 | Yes |
| 2 | 2, 3 | 11 | Yes |
| 3 | 3, 4 | 10 | No |
| 4 | 4, 5 | 01 | No |

There are two matches. Starting at position five would require a sixth
digit, so it is not eligible in this finite string. Advancing by the
word length instead would inspect only starts one and three. That would
answer a different question and miss the match at start two.

Overlap is not restricted to repeated digits. In `01010`, the word `010`
starts at one and three. Those windows share their boundary digit at
position three. We still count both.

## Define the finite count {#notation}

Let $$s=s_1s_2\cdots s_L$$ be a finite string of length $$L\ge0$$ over
the alphabet $$A_b$$. Write the chosen word as $$w=(w_1,\ldots,w_k)$$,
where $$k\ge1$$. A match starting at position $$j$$ means all $$k$$
digits agree in order:

$$
(s_j,s_{j+1},\ldots,s_{j+k-1})=(w_1,\ldots,w_k).
$$

The window fits precisely when $$1\le j\le L-k+1$$. Define its
contained-window count by

$$
\begin{aligned}
C_w(s)=\#\{j:\;&1\le j\le L-k+1,\\
&(s_j,\ldots,s_{j+k-1})=w\}.
\end{aligned}
$$

The symbol $$\#$$ means the number of elements of the set. Thus the
formula counts starts, not digits consumed by a match. If $$L<k$$,
there are no eligible starts and the count is zero. This includes an
empty input string. We exclude an empty word by requiring $$k\ge1$$.

The number of eligible starts is $$\max(0,L-k+1)$$, where $$\max$$
chooses the larger of its arguments. Each start contributes at most
one match for the chosen word. Consequently

$$
0\le C_w(s)\le\max(0,L-k+1).
$$

For `11` in `11101`, the upper bound is four while the count is two.
For `00` in `0000`, every eligible start matches, so the count is three.

## Count what is present {#scope}

We have a precise finite procedure: fix the base and nonempty word,
inspect every contained window, move one place each time and count
its matching starts. Leading zeros and overlaps are part of the question.

The convention is **source-checked** against Bugeaud's block-count
definition; the examples and finite-start bound are **verified here**.
These are established counting ideas, with no novelty claim. This post
does not normalize the count or assert a limiting frequency. Nor does
a finite sample determine what an infinite continuation will do. Those
questions require their own definitions and arguments.
