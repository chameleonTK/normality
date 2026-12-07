---
layout: "post"
published: true
title: "Why overlapping normality gives the correct frequency in each phase"
description: "Resolve the aligned-start problem using finite-window averages and a mean-square estimate, with the averaging length fixed before the prefix limit."
lang: "en"
topic_id: "BAS-02"
translation_key: "bas-02"
edition: "rewritten"
permalink: "/bas-02-aligned-phases/"
order: 490
stage: "foundations"
track: "BAS"
knowledge_status: "verified here — 7 December 2026. Reconstructed the Niven–Zuckerman phase equivalence by a finite-window mean-square argument. Source statement checked in the local 1951 paper."
prerequisites: ["BAS-01","PRO-04"]
math: true
illustration: "aligned-phases"
theme: "mint"
caption: "For a length-two word, odd and even starts are different phases. The total frequency alone need not determine either phase. Full normality supplies longer-window information."
sections:
  - id: background
    title: "One average can hide two unequal phases"
  - id: statement
    title: "Fix the word and its phase"
  - id: windows
    title: "Use the information carried by longer words"
  - id: phase-bound
    title: "Bound a phase by the full nonnegative average"
  - id: unsmoothing
    title: "Remove the finite averaging window"
  - id: scope
    title: "The order of limits resolves the alignment gap"
question: "In the repeated binary pattern 0011, how often does 00 occur among all starts, among odd starts and among even starts? Does this contradict the phase theorem?"
answer: "The respective frequencies are 1/4, 1/2 and zero. It does not contradict the theorem because the stream is not fully normal. For example, 000 never occurs. Having the correct frequency for one word, or even all pairs, does not satisfy the theorem’s all-length hypothesis."
sources:
  - title: "Ivan Niven and H. S. Zuckerman (1951), On the definition of normal numbers, §§1–3, printed pp. 103–109, especially overlapping condition (2) and phase-difference conclusion (5). Full local text read. The finite-window proof below is a modern reconstruction of the phase conclusion."
    url: "https://doi.org/10.2140/pjm.1951.1.103"
---

## One average can hide two unequal phases {#background}

Repeat the binary digits `0011` forever. Among all starts, the pair `00` appears once every four positions, matching its target $$1/4$$. But among odd starts it appears half the time, and among even starts it never appears.

The [grouping identity]({{ '/bas-01-power-base-grouping/' | relative_url }}) selects aligned starts. To transfer normality to grouped digits we therefore need more than the arithmetic identity. We must prove that **full normality**, including all longer words, controls each phase separately.

## Fix the word and its phase {#statement}

Fix integer base $$b\ge2$$ and a normal digit stream. Fix a word $$w$$ of length $$k\ge1$$ and put $$p=b^{-k}$$. Let $$I_t$$ indicate a match at position $$t+1$$, where $$t=0,1,\ldots$$.

For every fixed $$r\in\{0,\ldots,k-1\}$$ the phase statement is

$$
\frac1N\sum_{i=0}^{N-1}I_{r+ik}\longrightarrow p.
$$

The denominator counts tested starts in that phase. We will derive this limit without assuming phase frequencies exist.

## Use the information carried by longer words {#windows}

Fix a positive integer $$H$$. For each start $$t$$ average $$H$$ disjoint word tests:

$$
F_H(t)=\frac1H\sum_{j=0}^{H-1}I_{t+jk}.
$$

It is a function of the next $$Hk$$ digits. Normality says every one of the $$b^{Hk}$$ possible words of that length has limiting frequency $$b^{-Hk}$$ among all starts. Therefore the long-run average of any fixed function of these words equals its average over the finite uniform list.

Under that finite uniform average, the $$H$$ tested blocks are independent with match probability $$p$$. The [variance calculation]({{ '/pro-04-variance-chebyshev/' | relative_url }}) gives

$$
\frac1T\sum_{t=0}^{T-1}(F_H(t)-p)^2
\longrightarrow\frac{p(1-p)}H.
$$

This is a deterministic consequence of the assumed word frequencies. The uniform finite list is an auxiliary calculation.

## Bound a phase by the full nonnegative average {#phase-bound}

At starts $$r,r+k,\ldots,r+(N-1)k$$, the square of the average error is at most the average squared error. This follows by expanding the nonnegative sum of squared differences from the average. Since the squared terms are nonnegative, including all starts below $$T=kN+r$$ only increases their sum. Consequently

$$
\left|\frac1N\sum_{i=0}^{N-1}F_H(r+ik)-p\right|^2
\le\frac1N\sum_{t=0}^{kN+r-1}(F_H(t)-p)^2.
$$

For fixed $$H$$ the right side tends to $$k\,p(1-p)/H$$ as $$N$$ grows.

## Remove the finite averaging window {#unsmoothing}

Write $$A_r(N)=N^{-1}\sum_{i=0}^{N-1}I_{r+ik}$$. Averaging these indicators after a shift of $$j$$ tests replaces at most $$2j$$ boundary terms. Averaging the shifts $$j=0,\ldots,H-1$$ therefore gives

$$
\left|\frac1N\sum_{i=0}^{N-1}F_H(r+ik)-A_r(N)\right|
\le\frac{H-1}{N}.
$$

First hold $$H$$ fixed and let $$N$$ grow. The preceding bound implies the upper limiting error of $$A_r(N)$$ is at most $$\sqrt{kp(1-p)/H}$$. Then choose $$H$$ arbitrarily large. This forces $$A_r(N)\to p$$, proving the phase statement.

## The order of limits resolves the alignment gap {#scope}

The proof fixes the base, word and phase. Each finite $$H$$ uses normality only for the fixed longer length $$Hk$$; $$N$$ tends to infinity before $$H$$ is enlarged. The opening periodic stream fails that all-length hypothesis.

The phase result is **source-checked** in Niven–Zuckerman. This mean-square reconstruction is **verified here**. It supplies the missing aligned-frequency step that positional grouping alone could not provide.
