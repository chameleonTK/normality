---
layout: "post"
published: true
title: "How variance bounds the chance of a large error"
description: "Measure the average squared error, then turn it into a probability bound for a random digit count."
lang: "en"
topic_id: "PRO-04"
translation_key: "pro-04"
edition: "rewritten"
permalink: "/pro-04-variance-chebyshev/"
order: 280
stage: "foundations"
track: "PRO"
knowledge_status: "source-checked — 7 December 2026. Checked Hoeffding (1963), p. 13, equation (1.5), and reconstructed Chebyshev’s proof and the digit-count application."
prerequisites: ["PRO-01"]
math: true
illustration: "variance-chebyshev"
theme: "mint"
caption: "A deviation at least t from the mean has squared deviation at least t². This gives the probability bound by comparing averages."
sections:
  - id: background
    title: "The mean leaves room for very different outcomes"
  - id: variance
    title: "Define variance through squared deviation"
  - id: proof
    title: "Large errors must spend some of the squared-error average"
  - id: digits
    title: "Apply it to an independent digit count"
  - id: scope
    title: "A bound at each sample size"
question: "A fair binary sample has 400 digits. What bound does Chebyshev give for the probability that the share of ones differs from 1/2 by at least 0.1?"
answer: "The count has variance 400·(1/2)·(1/2) = 100. A share error of 0.1 means a count error of 40. The bound is 100/40² = 1/16. It is an upper bound, so the actual probability may be smaller."
sources:
  - title: "Wassily Hoeffding (1963), Probability Inequalities for Sums of Bounded Random Variables, §1, printed p. 13/PDF p. 2, equations (1.1)–(1.5), especially the Bienaymé–Chebyshev inequality (1.5). Full local scan inspected. The elementary proof and digit-count calculation are reconstructed here."
    url: "https://doi.org/10.1080/01621459.1963.10500830"
---

## The mean leaves room for very different outcomes {#background}

Toss a fair coin twice and count the ones. The four equally likely outcomes `00`, `01`, `10`, `11` give counts 0, 1, 1, 2. Their mean is 1. The deviations from the mean are −1, 0, 0, 1.

The average deviation is zero because the signs cancel. To measure the size of the errors, square them first. The squared deviations are 1, 0, 0, 1, averaging to $$1/2$$. This quantity will control how often a large error can occur.

## Define variance through squared deviation {#variance}

For a real random variable $$X$$ with finite second moment, write $$\mu=\mathbb E[X]$$ for its mean. The **variance** is

$$
\operatorname{Var}(X)=\mathbb E[(X-\mu)^2].
$$

Expectation is the probability-weighted average. For finitely many equally likely outcomes it is their ordinary arithmetic average. Finite second moment ensures that this squared-error average is finite. Expanding the square gives the useful identity $$\operatorname{Var}(X)=\mathbb E[X^2]-\mu^2$$.

Fix $$t>0$$. The probability we want to control is $$\mathbb P(|X-\mu|\ge t)$$, meaning the chance that the error's magnitude is at least $$t$$.

## Large errors must spend some of the squared-error average {#proof}

Let $$A$$ denote the event $$|X-\mu|\ge t$$. On that event, $$(X-\mu)^2\ge t^2$$. Off that event the square is still nonnegative. Consequently its average is at least $$t^2\mathbb P(A)$$. Dividing by $$t^2$$ gives **Chebyshev's inequality**

$$
\mathbb P(|X-\mu|\ge t)
\le \frac{\operatorname{Var}(X)}{t^2}.
$$

For the two-toss count, taking $$t=1$$ gives the bound $$1/2$$. The probability of count 0 or 2 is exactly $$1/2$$, so equality occurs in this example. A bound larger than one can always be replaced by one.

## Apply it to an independent digit count {#digits}

Use [independent uniform digits]({{ '/pro-01-uniform-random-digits/' | relative_url }}) in a fixed integer base $$b\ge2$$ and select a digit $$d$$. Each indicator $$Y_i$$ of seeing $$d$$ has mean $$p=1/b$$. Since $$Y_i^2=Y_i$$, its variance is $$p-p^2=p(1-p)$$.

For $$S_N=Y_1+\cdots+Y_N$$, expanding the centered square gives individual squared terms and cross terms. Independence makes each cross-term mean $$\mathbb E[(Y_i-p)(Y_j-p)]=0$$ for $$i\ne j$$. Thus $$\mathbb E[S_N]=Np$$ and $$\operatorname{Var}(S_N)=Np(1-p)$$. With $$t=N\varepsilon$$,

$$
\mathbb P\!\left(\left|\frac{S_N}{N}-p\right|\ge\varepsilon\right)
\le\frac{p(1-p)}{N\varepsilon^2},
\qquad N\ge1,\quad\varepsilon>0.
$$

## A bound at each sample size {#scope}

For fixed base, digit and positive tolerance, the bound tends to zero as $$N$$ increases. It estimates a probability separately at each sample size. A statement controlling all sufficiently large sizes along the same outcome requires an additional argument.

The inequality is **source-checked** in Hoeffding. The proof and independent-digit variance calculation are **verified here**. For overlapping word indicators, cross terms require their own analysis, as explained in the [dependence lesson]({{ '/pro-03-overlapping-dependence/' | relative_url }}).
