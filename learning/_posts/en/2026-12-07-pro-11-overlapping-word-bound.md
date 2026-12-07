---
layout: "post"
published: true
title: "An exponential bound for overlapping word counts"
description: "Split the starts into independent lists, then combine their deviations with a union bound that tracks the word length."
lang: "en"
topic_id: "PRO-11"
translation_key: "pro-11"
edition: "rewritten"
permalink: "/pro-11-overlapping-word-bound/"
order: 350
stage: "foundations"
track: "PRO"
knowledge_status: "verified here — 7 December 2026. Reconstructed the residue-class concentration argument in RQ-01 §6 using the source-checked Hoeffding inequality."
prerequisites: ["PRO-10"]
math: true
illustration: "overlapping-word-bound"
theme: "mint"
caption: "The whole count is the sum of k class counts. If its centered error is at least t, at least one class has centered error at least t/k."
sections:
  - id: background
    title: "The single-digit bound needs a way around overlap"
  - id: split
    title: "Name the class sizes and their centered counts"
  - id: threshold
    title: "A large sum error forces one large class error"
  - id: bound
    title: "Apply Hoeffding inside each class"
  - id: example
    title: "Check the split in a short binary example"
  - id: scope
    title: "Use the same convention in the mean and the threshold"
question: "For a binary pair at N = 1000 starts, what bound follows for a frequency error at least 0.1 when the class sizes are 500 and 500?"
answer: "Here k = 2, the total count threshold is 100 and each class threshold is 50. Each class has two-sided bound 2 exp(−2·50²/500) = 2 exp(−10). Adding the two bounds gives 4 exp(−10), approximately 0.000182."
sources:
  - title: "Wassily Hoeffding (1963), Probability Inequalities for Sums of Bounded Random Variables, Theorem 2, printed p. 16/PDF p. 5. Applied only within each independent disjoint-window class. The overlapping-word bound is derived here following RQ-01 §6."
    url: "https://doi.org/10.1080/01621459.1963.10500830"
---

## The single-digit bound needs a way around overlap {#background}

For the binary word `00`, neighboring match indicators share a digit. We cannot factor their exponential scores as if all tests were independent. But odd starts read disjoint pairs, as do even starts. This gives two smaller counts to which the [independent bound]({{ '/pro-10-exponential-digit-bound/' | relative_url }}) applies.

The remaining question is how an error in the whole count forces an error in at least one smaller count.

## Name the class sizes and their centered counts {#split}

Fix integer base $$b\ge2$$, word length $$k\ge1$$ and word $$w$$, with match probability $$p=b^{-k}$$. Count the first $$N\ge1$$ starts, using digits through position $$N+k-1$$.

For $$r=1,\ldots,k$$, take starts $$r,r+k,r+2k,\ldots$$ that do not exceed $$N$$. Let $$q_r$$ be their number and $$S_r$$ their match count. Each nonempty class contains independent Bernoulli indicators. We have $$\sum_r q_r=N$$ and

$$
C_w(N)-Np=\sum_{r=1}^{k}(S_r-pq_r).
$$

The largest class size is $$q_{\max}=\lceil N/k\rceil$$, where the ceiling rounds up to an integer.

## A large sum error forces one large class error {#threshold}

Choose $$t>0$$. If every class has $$|S_r-pq_r|<t/k$$, then the triangle inequality gives $$|C_w(N)-Np|<t$$. Taking the contrapositive, a total deviation at least $$t$$ requires some class deviation at least $$t/k$$.

This implication is deterministic. The different classes may be dependent, but their failure events can still be combined by a union bound.

## Apply Hoeffding inside each class {#bound}

For a nonempty class, the frequency tolerance is $$t/(kq_r)$$, so Hoeffding gives

$$
\mathbb P(|S_r-pq_r|\ge t/k)
\le2\exp\left(-\frac{2t^2}{k^2q_r}\right).
$$

An empty class has zero centered count and cannot meet a positive threshold. For nonempty classes $$q_r\le q_{\max}$$. There are at most $$k$$ of them, hence

$$
\mathbb P(|C_w(N)-Np|\ge t)
\le2k\exp\left(-\frac{2t^2}{k^2\lceil N/k\rceil}\right).
$$

Putting $$t=\varepsilon N$$ gives the corresponding frequency bound. Since $$\lceil N/k\rceil\le N$$, the simpler bound $$2k\exp(-2\varepsilon^2N/k^2)$$ is also valid for every $$N\ge1$$. Any bound above one may be capped at one.

## Check the split in a short binary example {#example}

At six starts for `00`, each of the odd and even lists has three tests. If the full centered count has magnitude at least 2, at least one list has centered magnitude at least 1. Their failures need not be independent for the sum of their probability bounds to work.

## Use the same convention in the mean and the threshold {#scope}

For words contained in $$L$$ digits, replace the number of starts by $$M=\max(0,L-k+1)$$ and the mean by $$Mp$$. For $$M\ge1$$ the displayed bound applies with $$N=M$$. At $$M=0$$ the count is deterministically zero and any positive deviation threshold has probability zero.

The independent inequality is **source-checked**. The class thresholds, maximum-size bound and endpoint conversion are **verified here**. With the base, word and positive frequency tolerance fixed, the looser bound already decays exponentially in the number of starts.
