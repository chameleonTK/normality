---
layout: "post"
published: true
title: "An exponential probability bound for a random digit count"
description: "Prove the Bernoulli form of Hoeffding’s inequality by assigning an exponential score to a large deviation."
lang: "en"
topic_id: "PRO-10"
translation_key: "pro-10"
edition: "rewritten"
permalink: "/pro-10-exponential-digit-bound/"
order: 340
stage: "foundations"
track: "PRO"
knowledge_status: "source-checked — 7 December 2026. Checked Hoeffding (1963), Theorem 2, p. 16, and reconstructed its Bernoulli specialization with an explicit exponential-mean estimate."
prerequisites: ["PRO-03","PRO-04"]
math: true
illustration: "exponential-digit-bound"
theme: "mint"
caption: "With a fixed positive tolerance ε, the bound is 2 exp(−2Nε²). The exponent decreases linearly as the number of independent digit tests grows."
sections:
  - id: background
    title: "A sharper bound for many fair digit tests"
  - id: statement
    title: "Fix the digit and its success probability"
  - id: exponential-mean
    title: "Bound the exponential score of one centered digit"
  - id: upper-tail
    title: "Compare the score on a large-deviation event"
  - id: two-tails
    title: "Control the lower tail as well"
  - id: scope
    title: "Keep the tolerance and probability model explicit"
question: "For 1,000 independent fair binary digits, what Hoeffding bound controls a share-of-ones error of at least 0.1?"
answer: "Use N = 1000 and ε = 0.1. The two-sided probability is at most 2 exp(−2·1000·0.1²) = 2 exp(−20), about 4.12 × 10^(−9)."
sources:
  - title: "Wassily Hoeffding (1963), Probability Inequalities for Sums of Bounded Random Variables, Theorem 2, printed p. 16/PDF p. 5, equation (2.6). Full local scan inspected for independence, bounded ranges and the exponent constant. The Bernoulli proof below is reconstructed here."
    url: "https://doi.org/10.1080/01621459.1963.10500830"
---

## A sharper bound for many fair digit tests {#background}

Count the ones in 100 independent fair binary digits. The expected count is 50. A share error of at least $$0.2$$ means the count is at least 70 or at most 30. [Chebyshev]({{ '/pro-04-variance-chebyshev/' | relative_url }}) bounds this probability by $$25/20^2=1/16$$.

Independence and the zero-or-one range allow another bound, $$2e^{-8}$$, about $$0.000671$$. We will derive the general formula. The proof uses elementary differentiation twice to bound an exponential average.

## Fix the digit and its success probability {#statement}

In a fixed integer base $$b\ge2$$ select a digit $$d$$. Let $$Y_i$$ indicate its occurrence at position $$i$$ in the independent uniform model, so $$p=1/b$$ and $$S_N=\sum_{i=1}^{N}Y_i$$. The claim is

$$
\mathbb P\left(\left|\frac{S_N}{N}-p\right|\ge\varepsilon\right)
\le2\exp(-2N\varepsilon^2),
\quad N\ge1,\quad\varepsilon>0.
$$

The same proof works for independent identically distributed Bernoulli variables with any $$p\in[0,1]$$. If the bound exceeds one, it may be capped at one.

## Bound the exponential score of one centered digit {#exponential-mean}

For $$t\ge0$$ define $$M(t)=\mathbb E[e^{t(Y-p)}]$$ for one Bernoulli score $$Y$$. Its two possible values give $$M(t)=e^{-tp}(1-p+pe^t)$$. Put $$g(t)=\log M(t)$$, using the natural logarithm.

For $$0<p<1$$, differentiating gives

$$
g(0)=g'(0)=0,\qquad
g''(t)=q(t)(1-q(t))\le\frac14,
\quad q(t)=\frac{pe^t}{1-p+pe^t}.
$$

Here $$0\le q(t)\le1$$, so the last bound follows from $$q(1-q)=1/4-(q-1/2)^2$$. Integrating the bound first gives $$g'(t)\le t/4$$, and integrating again gives $$g(t)\le t^2/8$$. Thus $$M(t)\le e^{t^2/8}$$. For $$p=0$$ or 1 the centered score is zero and this bound holds directly.

## Compare the score on a large-deviation event {#upper-tail}

If $$S_N-Np\ge N\varepsilon$$, then $$e^{t(S_N-Np)}\ge e^{tN\varepsilon}$$ for $$t>0$$. Since the score is nonnegative, averaging gives

$$
\mathbb P(S_N-Np\ge N\varepsilon)
\le e^{-tN\varepsilon}\mathbb E[e^{t(S_N-Np)}].
$$

Independence factors the mean of the product into the product of the means. Using the one-digit estimate,

$$
\mathbb P(S_N-Np\ge N\varepsilon)
\le\exp(-tN\varepsilon+Nt^2/8).
$$

Choose $$t=4\varepsilon$$. Substitution yields $$\exp(-2N\varepsilon^2)$$.

## Control the lower tail as well {#two-tails}

Apply the same upper-tail argument to the independent scores $$1-Y_i$$, whose mean is $$1-p$$. Their upper deviation is exactly the lower deviation of $$S_N$$. Each tail has probability at most $$e^{-2N\varepsilon^2}$$; the union bound adds them to give the claimed two-sided estimate.

The [overlap lesson]({{ '/pro-03-overlapping-dependence/' | relative_url }}) shows why this independence step must be checked before applying the proof to word counts. Here each test uses one distinct digit.

## Keep the tolerance and probability model explicit {#scope}

For fixed positive $$\varepsilon$$, this is an exponential bound at every sample size $$N$$. It concerns randomly chosen digits. Turning such estimates into almost-sure conclusions or using them for overlapping words requires further steps.

The inequality and constant are **source-checked** in Hoeffding. The complete Bernoulli derivation, including the exponential-mean lemma, is **verified here**.
