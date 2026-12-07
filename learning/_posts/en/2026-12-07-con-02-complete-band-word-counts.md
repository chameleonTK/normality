---
layout: "post"
published: true
title: "Counting words inside a complete band of equal-length numerals"
description: "All nonleading slots have the same count. The leading slot has one explicit correction for the forbidden leading zero."
lang: "en"
topic_id: "CON-02"
translation_key: "con-02"
edition: "rewritten"
permalink: "/con-02-complete-band-word-counts/"
order: 680
stage: "foundations"
track: "CON"
knowledge_status: "Verified here — 7 December 2026: exact ordinary-numeral band counts and leading-slot correction. Read local RQ-01 §5; source context checked in Champernowne (1933), Theorem I's complete word lists, pp. 254–255. This is a component, not the full normality proof."
prerequisites: ["CON-01","FND-05"]
math: true
illustration: "complete-band-word-counts"
theme: "mint"
caption: "A fixed word placed after the first digit leaves the leading digit free but nonzero. Placing it at the first digit instead makes its own leading digit decisive."
sections:
  - id: background
    title: "Why the first digit needs different treatment"
  - id: setup
    title: "Specify the complete band and the slot"
  - id: nonleading
    title: "Every nonleading slot has the same number of completions"
  - id: leading
    title: "The leading slot has one explicit correction"
  - id: normalization
    title: "Compare with the number of digits, not the number of numerals"
  - id: example
    title: "Check the complete decimal example"
question: "Across all two-digit decimal numerals, how often does the word 00 occur internally? How often does 42 occur internally?"
answer: "00 occurs zero times, since it would require a leading zero. 42 occurs once, in the numeral 42. Each numeral has only one length-two internal slot; the leading-slot restriction cannot be ignored."
sources:
  - title: "Champernowne (1933), complete word lists in Theorem I, pp. 254–255; ordinary-band correction derived here"
    url: "https://doi.org/10.1112/jlms/s1-8.4.254"
---

## Why the first digit needs different treatment {#background}

List all three-digit decimal numerals, from $$100$$ through $$999$$. How many times does $$07$$ appear completely inside one numeral? It cannot occupy the first two positions, but it appears in the final two positions of $$107,207,\ldots,907$$: nine times.

The word $$37$$ has those nine final-slot occurrences too, plus the ten numerals $$370,\ldots,379$$. Its internal total is nineteen.

The difference comes entirely from the first digit. We will count this effect exactly in a fixed base, before adding any words that cross joins in a concatenation.

## Specify the complete band and the slot {#setup}

Fix integer base $$b\ge2$$ and a word $$w=w_1\ldots w_k$$ of length $$k\ge1$$. Choose a numeral length $$m\ge k$$.

The ordinary $$m$$-digit numerals represent the integers
$$
b^{m-1},\ldots,b^m-1.
$$
Their number is $$A_m=(b-1)b^{m-1}$$. Each has $$m-k+1$$ internal slots for a length-$$k$$ word.

Call the slot beginning at the first digit the leading slot. The other $$m-k$$ slots begin later. Every count below concerns occurrences inside single numerals; bars between numerals have not been removed.

## Every nonleading slot has the same number of completions {#nonleading}

Suppose $$m>k$$ and fix any one nonleading slot. Requiring $$w$$ there fixes $$k$$ digits. The leading digit is not one of them, so it has $$b-1$$ choices. The other $$m-k-1$$ free digits each have $$b$$ choices.

The number of matching numerals at that slot is therefore
$$
(b-1)b^{m-k-1}=A_m b^{-k}.
$$
There are $$m-k$$ such slots. We may add their counts even if windows overlap, because an occurrence is defined by its start: two matches at different slots are two occurrences.

If $$m=k$$ there are no nonleading slots. Their total contribution is zero.

## The leading slot has one explicit correction {#leading}

At the leading slot, $$w$$ itself supplies the first digit. If $$w_1=0$$, no ordinary numeral matches. If $$w_1\ne0$$, the remaining $$m-k$$ digits are free, giving $$b^{m-k}$$ matches.

Write $$\lambda=1$$ when $$w_1\ne0$$ and $$\lambda=0$$ otherwise. The total number of internal occurrences across the band is exactly
$$
T_m(w)=(m-k)A_m b^{-k}+\lambda b^{m-k}.
$$
This also holds when $$m=k$$: there is just the single leading slot.

If every slot had the uniform count, the expected total would be $$(m-k+1)A_m b^{-k}$$. The exact discrepancy is
$$
T_m(w)-(m-k+1)A_m b^{-k}
=b^{m-k}\left(\lambda-\frac{b-1}{b}\right).
$$
Its magnitude is at most $$b^{m-k}$$. The entire bias is confined to the leading-slot contribution.

## Compare with the number of digits, not the number of numerals {#normalization}

The band contains $$mA_m$$ digits. Since there are $$k-1$$ fewer internal slots per numeral than digits,
$$
\left|\frac{T_m(w)}{mA_m}-b^{-k}\right|
\le\frac{b^{-k}}m\left(k-1+\frac b{b-1}\right).
$$
For fixed $$b,k$$, this tends to zero as $$m$$ grows.

This estimate concerns **internal occurrences divided by all band digits**. It does not yet count words crossing numeral joins. Nor does it handle a prefix stopping partway through a band. Those are separate proof components.

If $$m<k$$, the numeral has no internal slot for this word at all; the formula above was stated only for $$m\ge k$$.

## Check the complete decimal example {#example}

For $$b=10,m=3,k=2$$, there are $$A_m=900$$ numerals and two slots per numeral. Each nonleading slot contributes nine matches. The leading contribution is zero for $$07$$ and ten for $$37$$, yielding totals nine and nineteen.

The uniform eligible-slot target is $$1800/100=18$$. Thus $$07$$ has discrepancy $$-9$$ and $$37$$ has discrepancy $$+1$$, precisely as the formula predicts.

The formulas and examples are **verified here**. The classical source's padded lists include leading zeros; ordinary numeral bands do not, so their counts must be adjusted rather than silently identified.
