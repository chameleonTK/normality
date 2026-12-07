---
layout: "post"
title: "Why every rational number misses a digit word"
description: "A repeating tail has only finitely many starting patterns, even when the word you are looking for gets longer."
lang: "en"
topic_id: "EXA-01"
translation_key: "exa-01"
edition: "rewritten"
permalink: "/exa-01-rational-nonnormality/"
order: 170
stage: "foundations"
track: "EXA"
knowledge_status: "source-checked — 7 December 2026. Bugeaud’s rational word-count bound was checked and the missing-word proof was reconstructed here."
prerequisites: ["FND-02","FND-11"]
math: true
illustration: "rational-nonnormality"
theme: "mint"
caption: "Past the first digit of 0.1666…, all starts in the repeating tail read the same digits."
sections:
  - id: background
    title: "How many pairs can 1/6 contain?"
  - id: central-idea
    title: "Long division eventually repeats"
  - id: proof
    title: "Count starting positions by their place in the cycle"
  - id: worked-example
    title: "A word that crosses into the cycle"
  - id: scope
    title: "The proof applies in each integer base"
question: "A decimal expansion has three digits before a cycle of four digits. Is a missing two-digit word guaranteed?"
answer: "Yes. At most three words start before the cycle and at most four distinct words start inside it. There are 100 possible decimal pairs, so at least 93 never appear."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.17, printed p. 91 (PDF p. 109). The rational case bounds the number of distinct words uniformly in their length."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=109"
---

## How many pairs can 1/6 contain? {#background}

In decimal, one sixth is 0.1666…. The first pair is `16` and every later pair is `66`. Even across a million digits, those are the only two possibilities. This is enough to disprove normality in base ten. Can the same idea handle a rational with a very long period?

## Long division eventually repeats {#central-idea}

Fix an integer base $$b\ge2$$ and take the fractional part of a rational number. Write it as $$a/q$$ with $$0\le a<q$$ and $$q>0$$. As in [long division]({{ '/fnd-02-long-division/' | relative_url }}), a remainder $$r$$ produces the next digit and the next remainder by division of $$br$$ by $$q$$.

There are only $$q$$ possible remainders, so some remainder repeats. From that point the same digits repeat as well, because the same remainder always gives the same output. The expansion has an initial segment of some length $$m\ge0$$ followed by a repeating segment of length $$p\ge1$$. If division reaches remainder zero, the repeating segment can be a single zero.

## Count starting positions by their place in the cycle {#proof}

Choose a length $$k\ge1$$. A word may start among the first $$m$$ digits, giving at most $$m$$ distinct words. Each later start has one of $$p$$ positions in the cycle. Two starts at the same place in the cycle have identical infinite digits ahead of them, including when a word spans several repeats. They therefore give the same length-$$k$$ word.

So at most $$m+p$$ distinct words appear, for every $$k$$. There are $$b^k$$ possible words. Choose one length $$k$$ with $$b^k>m+p$$, then fix a word that is missing. For every positive cutoff its frequency is zero. [Normality in base $$b$$]({{ '/fnd-11-normality/' | relative_url }}) would give this same word a limiting frequency of $$b^{-k}>0$$.

## A word that crosses into the cycle {#worked-example}

For 0.1666…, the first digit is outside the cycle. The length-three word `166` starts there, and `666` starts at every other position. The pair `16` and the triple `166` are counted even though they cross the boundary between the initial segment and the cycle. The bound of two distinct words holds at every length.

## The proof applies in each integer base {#scope}

The initial segment and cycle may change with the base. The argument fixes each base in turn, chooses a length suited to that expansion, and uses a single absent word over all cutoffs. It proves that a rational number is nonnormal in every integer base. The uniform bound is **source-checked** in Bugeaud and the digit-count argument is **verified here**.
