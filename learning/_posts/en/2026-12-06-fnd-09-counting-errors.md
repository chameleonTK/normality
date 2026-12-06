---
layout: post
published: true
date: 2026-12-06
title: "How small must a counting error be?"
description: "Big-O gives a fixed-factor bound. Little-o says the error becomes negligible relative to a chosen scale."
lang: en
topic_id: FND-09
translation_key: fnd-09
edition: rewritten
permalink: /fnd-09-counting-errors/
order: 90
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: Big-O and little-o definitions checked in MIT Lecture 06, Definition 6 and Definition 7/Theorem 3; counting applications derived here."
prerequisites: [FND-07]
math: true
illustration: counting-errors
theme: mint
caption: "Relative errors 1/√N and 1/4 at N = 4, 16, 64. Their finite values illustrate two different bounds; the text supplies the limit arguments."
sections:
  - id: background
    title: Compare the error with the count's scale
  - id: big-o
    title: Big-O fixes one multiplier
  - id: little-o
    title: Little-o works with every positive multiplier
  - id: worked-example
    title: Translate a frequency claim into an error claim
  - id: scope
    title: Keep parameters and proof obligations visible
question: "Which errors E(N) = 3, √N, and N/4 are o(N)? For E(N) = √N give a sufficient threshold making |E(N)|/N < 0.01 for every later N."
answer: "The first two are o(N): their relative sizes are 3/N and 1/√N, tending to zero. N/4 is O(N) but not o(N), since its ratio to N is always 1/4. For √N, N₀ = 10001 is sufficient, because every N ≥ N₀ has 1/√N < 1/100."
sources:
  - title: "Z. Abel, B. Chapman and E. Demaine (2024), MIT Lecture 06: Asymptotics, header revision 24 January 2024. Definition 6, §4.1, p. 7; Definition 7 and Theorem 3, §4.2, p. 9. Complete local PDF downloaded and relevant pages read on 6 December 2026. Counting-error examples and deductions are derived here."
    url: "https://www.ocw.mit.edu/courses/6-1200j-mathematics-for-computer-science-spring-2024/mit6_1200j_s24_lec06.pdf#page=7"
---

## Compare the error with the count's scale {#background}

An error of one hundred occurrences sounds large. But it represents a
different proportion of a thousand positions than of a billion positions.
When a counting argument aims at a limiting frequency, what matters is
the error compared with the number of positions counted.

The [frequency article]({{ '/fnd-07-limiting-frequency/' | relative_url }})
introduced this normalization. We now give two standard names to useful
error bounds. Throughout, $$N$$ is a positive integer tending to infinity;
an error $$E(N)$$ may be positive, zero or negative.

## Big-O fixes one multiplier {#big-o}

Choose a comparison function $$g(N)>0$$. We say $$E$$ belongs to
$$O(g)$$ when there are a constant $$K>0$$ and an integer threshold
$$N_0\ge1$$ such that, for every integer $$N\ge N_0$$,

$$
|E(N)|\le K g(N).
$$

The absolute value measures the magnitude of a signed error. One fixed
multiplier must work at all sufficiently large cutoffs. It need not
handle a finite set of earlier exceptions.

This is **Big-O**. The usual shorthand $$E(N)=O(g(N))$$ means membership
in a class of functions satisfying this bound; it is not a numerical
equality to one specified function.

For example, $$E(N)=7N+2$$ is $$O(N)$$: for $$N\ge1$$,
$$7N+2\le9N$$, so $$K=9$$ works. An error bounded in magnitude by two
is $$O(1)$$. Even $$1+(-1)^N$$ is $$O(1)$$, although it keeps alternating
between zero and two rather than approaching a limit. Big-O alone requires a
bound, not convergence of the ratio.

## Little-o works with every positive multiplier {#little-o}

We say $$E$$ belongs to $$o(g)$$ if its magnitude divided by the
comparison scale tends to zero:

$$
\frac{|E(N)|}{g(N)}\longrightarrow0.
$$

Equivalently, for **every** $$\varepsilon>0$$ there is a threshold
$$N_0$$ such that every $$N\ge N_0$$ satisfies

$$
|E(N)|<\varepsilon g(N).
$$

This is **little-o**, also written $$E(N)=o(g(N))$$. The threshold may
change when the tolerance changes. Unlike Big-O's one fixed multiplier,
the error eventually fits under every positive multiple of the scale.

Consider $$E(N)=\sqrt N$$ and $$g(N)=N$$. The ratio is $$1/\sqrt N$$,
which tends to zero. Thus $$\sqrt N=o(N)$$, although $$\sqrt N$$ itself
grows without bound. Little-o does not mean the absolute error tends
to zero; it means the **relative** error does.

In contrast, $$N/4=O(N)$$ but $$N/4$$ is not $$o(N)$$. Dividing by
$$N$$ leaves the constant $$1/4$$ forever. Every little-o bound gives
a Big-O bound by choosing, for instance, tolerance one. The converse
fails in this example.

## Translate a frequency claim into an error claim {#worked-example}

Fix an integer base $$b\ge2$$, a digit stream and one particular nonempty word $$w$$.
Let $$C_w(N)$$ count its occurrences among the first $$N$$ starting
positions; a window may end beyond position $$N$$. Keep that boundary
convention fixed. Fix a proposed frequency $$q\in[0,1]$$ and define the signed error

$$
E_w(N)=C_w(N)-qN.
$$

Dividing this identity by $$N$$ gives

$$
\frac{C_w(N)}N-q=\frac{E_w(N)}N.
$$

Therefore the frequency tends to $$q$$ exactly when
$$E_w(N)=o(N)$$. An error of size $$O(N)$$ is not enough: its ratio
may remain a positive distance from zero.

For a concrete example, count the digit `1` in binary `001001…` with
target $$q=1/3$$. Write $$N=3m+r$$, where $$r$$ is 0, 1 or 2.
There are $$m$$ ones, so

$$
E_1(N)=m-\frac N3=-\frac r3.
$$

Its magnitude is at most $$2/3$$ for every prefix. Hence $$E_1(N)=O(1)$$,
and $$|E_1(N)|/N\le2/(3N)\to0$$ proves $$E_1(N)=o(N)$$.
This independently computed bound proves that the frequency tends to one third.

## Keep parameters and proof obligations visible {#scope}

If an error depends on base $$b$$, word length $$k$$, word $$w$$ or the
stream, a Big-O constant may depend on that fixed data. A little-o
threshold may depend on it and on the tolerance. None of this promises
one constant or threshold for growing word lengths or every base at once.

The definitions are **source-checked** in the MIT notes. The examples
and counting identity are **verified here**. Writing a desired frequency
claim as $$E_w(N)=o(N)$$ restates the claim; it does not prove it.
The error bound still needs an independent argument about the chosen
stream, such as the exact remainder count above.
