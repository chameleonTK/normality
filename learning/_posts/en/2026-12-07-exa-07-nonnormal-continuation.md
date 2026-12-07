---
layout: "post"
title: "Every finite digit prefix has a nonnormal continuation"
description: "Keep the first digits exactly as they are and append zeros to see what finite balance can certify."
lang: "en"
topic_id: "EXA-07"
translation_key: "exa-07"
edition: "rewritten"
permalink: "/exa-07-nonnormal-continuation/"
order: 220
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Reconstructed the zero-tail counterexample in FA-01 for an arbitrary finite word."
prerequisites: ["EXA-01"]
math: true
illustration: "nonnormal-continuation"
theme: "mint"
caption: "The prefix 012 stays in place when a zero tail is attached. The resulting decimal is 0.012000…."
sections:
  - id: background
    title: "Make the same data lead to a biased tail"
  - id: central-idea
    title: "Turn the prefix into an exact fraction"
  - id: worked-example
    title: "All but finitely many digits are zero"
  - id: scope
    title: "A finite prefix cannot certify normality"
question: "Can 111 be the first three fractional digits of a nonnormal number in base two? Which value does the zero-tail construction give?"
answer: "Yes. The canonical expansion 0.111000… in base two gives 1/2 + 1/4 + 1/8 = 7/8. Past position three all digits are zero, giving a limiting zero frequency of one."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100), for the limiting word-frequency criterion. The zero-tail counterexample is an elementary local construction."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## Make the same data lead to a biased tail {#background}

Suppose someone hands you the first million digits of an expansion. They may have passed every finite test you tried. Could the same first million digits also belong to a number whose digits are dramatically biased in the limit? Keep the supplied digits and fill every remaining position with zero.

## Turn the prefix into an exact fraction {#central-idea}

Fix an integer base $$b\ge2$$ and any allowed prefix $$d_1\cdots d_m$$ of length $$m\ge1$$. Let $$a=d_1b^{m-1}+\cdots+d_m$$ be its value as an integer. Then

$$
x=\sum_{i=1}^{m} d_i b^{-i}=\frac{a}{b^m}.
$$

The canonical fractional expansion of $$x$$ begins with exactly the supplied $$m$$ digits, including leading zeros, and continues with zeros. This also works when every supplied digit equals $$b-1$$, since the subsequent zeros keep the expansion canonical.

## All but finitely many digits are zero {#worked-example}

In decimal, the prefix `012` gives $$x=12/1000$$. At every cutoff $$N\ge m$$, at least $$N-m$$ digits of the constructed number are zero, so their proportion lies between $$1-m/N$$ and 1. With the prefix fixed and $$N$$ growing, it tends to one. The frequency required for zero by normality is $$1/b$$, so the constructed number is nonnormal. It also falls under the [rational nonnormality proof]({{ '/exa-01-rational-nonnormality/' | relative_url }}).

## A finite prefix cannot certify normality {#scope}

This construction works for every prefix, whether it came from a normal number, a computation, or a made-up list. Any test whose entire input is that prefix gives the same answer on this constructed continuation. In particular, passing such a test cannot certify the original number's normality. The construction and its limit are **verified here**. The normality criterion is **source-checked** in Bugeaud.
