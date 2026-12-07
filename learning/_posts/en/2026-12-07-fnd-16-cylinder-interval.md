---
layout: "post"
title: "Which numbers begin with a given digit word?"
description: "Turn a fixed string of digits into a half-open interval, including the cases where an endpoint has two expansions."
lang: "en"
topic_id: "FND-16"
translation_key: "fnd-16"
edition: "rewritten"
permalink: "/fnd-16-cylinder-interval/"
order: 160
stage: "foundations"
track: "FND"
knowledge_status: "source-checked — 7 December 2026. Checked the interval in Bugeaud’s proof and reconstructed the prefix equivalence and endpoint calculation here."
prerequisites: ["FND-03","FND-05"]
math: true
illustration: "cylinder-interval"
theme: "mint"
caption: "The decimal prefix 37 begins at 0.37 and stops just before 0.38. A filled dot includes an endpoint, and an open dot excludes it."
sections:
  - id: background
    title: "What fits between 0.37 and 0.38?"
  - id: central-idea
    title: "Give the word an integer index"
  - id: proof
    title: "Why the right boundary is open"
  - id: worked-example
    title: "The endpoint belongs to the next word"
  - id: scope
    title: "A prefix fixes a location"
question: "In base two, what interval corresponds to 001? Which three-digit word begins at its right endpoint?"
answer: "The word 001 has integer value 1 at length three. Its interval is [1/8, 2/8). The endpoint 2/8 = 1/4 has canonical binary expansion 0.01000…, so its word is 010."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.14 proof, printed p. 89 (PDF p. 107). Full text checked for the interval endpoints."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=107"
---

## What fits between 0.37 and 0.38? {#background}

The numbers 0.3702 and 0.3798 both begin with the decimal word `37`. The lower endpoint 0.37 also begins with it when written as 0.37000…. At 0.38 the word changes. This suggests that a digit prefix describes a whole interval. How can we tell precisely which points belong to it?

## Give the word an integer index {#central-idea}

Fix an integer base $$b\ge 2$$ and a [word]({{ '/fnd-05-overlapping-words/' | relative_url }}) $$w=d_1\cdots d_k$$ of length $$k\ge1$$. Read the same digits as an integer to obtain the index

$$
a=d_1b^{k-1}+d_2b^{k-2}+\cdots+d_k .
$$

The length stays fixed. In decimal, the word `037` has index 37 and length three. Its left endpoint is $$37/1000$$.

For $$0\le x<1$$, the first $$k$$ canonical fractional digits are $$w$$ exactly when

$$
x\in I_w=\left[\frac{a}{b^k},\frac{a+1}{b^k}\right).
$$

The notation $$[u,v)$$ means $$u\le x<v$$. The interval $$I_w$$ is called a **cylinder interval** and its length is $$b^{-k}$$.

## Why the right boundary is open {#proof}

Multiply $$x$$ by $$b^k$$. The first $$k$$ digits make an integer $$A$$, and the remaining digits contribute a tail $$t$$. The tail satisfies $$0\le t<1$$: the geometric sum of an all-$$b-1$$ tail equals 1, and the [canonical expansion]({{ '/fnd-03-expansion-choice/' | relative_url }}) rules out that tail. Any smaller digit makes the inequality strict.

It follows that $$A=\lfloor b^k x\rfloor$$, where the floor is the greatest integer at most its argument. The condition $$\lfloor b^k x\rfloor=a$$ says precisely $$a\le b^k x<a+1$$. Since each index has a unique base-$$b$$ word of length $$k$$ after padding with leading zeros, the index equality also recovers the word.

## The endpoint belongs to the next word {#worked-example}

For decimal `37`, the interval is $$[37/100,38/100)$$. At $$x=38/100$$ the scaled number is exactly 38. Its canonical expansion is 0.38000…, so the prefix is `38`. The alternate expansion 0.37999… would assign it to the previous word. The canonical convention gives each point a single assignment.

For the last word of length two, `99`, the interval is $$[99/100,1)$$. This fits the domain $$[0,1)$$: the first word begins at 0 and the final cell stops at 1.

## A prefix fixes a location {#scope}

At fixed $$b$$ and $$k$$ the $$b^k$$ cylinders divide $$[0,1)$$ into adjacent intervals of equal length. This calculation describes the initial word of a single number. Moving to an arbitrary starting position requires applying the [digit shift]({{ '/fnd-04-digit-shift/' | relative_url }}). Studying the frequency of a word then requires estimates on how often the shifted numbers enter its interval.

The interval formula is **source-checked** in Bugeaud. The prefix proof and endpoint examples above are **verified here**.
