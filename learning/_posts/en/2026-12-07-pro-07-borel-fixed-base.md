---
layout: "post"
published: true
title: "Why almost every number is normal in one fixed base"
description: "Combine the independent lists for one word, then handle the countably many words required by normality."
lang: "en"
topic_id: "PRO-07"
translation_key: "pro-07"
edition: "rewritten"
permalink: "/pro-07-borel-fixed-base/"
order: 310
stage: "foundations"
track: "PRO"
knowledge_status: "source-checked — 7 December 2026. Read Borel (1909), pp. 260–261, and reconstructed the modern disjoint-window proof using PRO-03–06."
prerequisites: ["PRO-05","PRO-06","FND-12"]
math: true
illustration: "borel-fixed-base"
theme: "mint"
caption: "For one length-two word, combine the odd-start and even-start counts. Their weights tend to 1/2, giving the same word frequency after recombination."
sections:
  - id: background
    title: "One successful law still leaves infinitely many tests"
  - id: statement
    title: "State the probability-one conclusion"
  - id: one-word
    title: "Recombine the lists for a fixed word"
  - id: all-words
    title: "Put all word requirements on one set of outcomes"
  - id: example
    title: "Check the two weights for a pair"
  - id: scope
    title: "The exceptional set has measure zero"
question: "In base two, each of the four length-two words has the right limiting frequency with probability one. Does that statement alone establish normality?"
answer: "It establishes the length-two conditions simultaneously, since a finite union of zero-probability failure sets still has probability zero. Normality also requires every positive length. Repeating the proof for the countable collection of all words and taking their common probability-one set completes that step."
sources:
  - title: "Émile Borel (1909), Les probabilités dénombrables et leurs applications arithmétiques, printed pp. 260–261 (PDF pp. 14–15), full local scan checked for the historical definitions and probability-one conclusions. The proof here is a modern reconstruction using independent word windows."
    url: "https://doi.org/10.1007/BF03019651"
---

## One successful law still leaves infinitely many tests {#background}

For a binary pair such as `01`, odd starts and even starts each give a list of independent tests. The [strong law for a list]({{ '/pro-06-disjoint-window-law/' | relative_url }}) makes the match fraction in each list tend to $$1/4$$ with probability one.

Normality asks for more. It counts every start and requires the right frequency for every word, including words longer than two digits. We will bridge both gaps while keeping the base fixed.

## State the probability-one conclusion {#statement}

Fix an integer base $$b\ge2$$ and choose $$X$$ uniformly from $$[0,1)$$. For intervals this assigns probability equal to length, and its extension to measurable sets is Lebesgue measure. Read canonical base-$$b$$ digits of $$X$$. The theorem states that with probability one, for every positive length $$k$$ and every length-$$k$$ word $$w$$,

$$
\frac{C_w(N)}{N}\longrightarrow b^{-k}.
$$

Here $$C_w(N)$$ counts all starts 1 through $$N$$ in the infinite expansion, including overlapping windows. This is [normality in the fixed base]({{ '/fnd-11-normality/' | relative_url }}). The word and length stay fixed during each limit.

## Recombine the lists for a fixed word {#one-word}

Fix $$k$$ and $$w$$. For each $$r=1,\ldots,k$$ use starts $$r,r+k,r+2k,\ldots$$. Each list has the strong-law limit $$p=b^{-k}$$. There are finitely many lists, so their probability-zero failure sets have a probability-zero union. On the remaining outcomes all $$k$$ list limits hold.

Let $$J_r(N)$$ be the number of starts from list $$r$$ among 1 through $$N$$, and let $$S_r(J)$$ count successes in its first $$J$$ tests. The number $$J_r(N)$$ differs from $$N/k$$ by at most one, so $$J_r(N)/N\to1/k$$ and $$J_r(N)\to\infty$$. For $$N\ge k$$ all these counts are positive and

$$
\frac{C_w(N)}N
=\sum_{r=1}^{k}\frac{J_r(N)}N
 \frac{S_r(J_r(N))}{J_r(N)}
\longrightarrow\sum_{r=1}^{k}\frac1k\,p=p.
$$

We took a finite sum with $$k$$ fixed. Independence between different lists is unnecessary for this recombination.

## Put all word requirements on one set of outcomes {#all-words}

At length $$k$$ there are exactly $$b^k$$ words, a finite number. Listing the words at length 1, then length 2, then length 3, and so on gives a countable list of all required words.

Each fixed word has a probability-zero failure set from the preceding argument. By the countable union bound, the union of all these sets has probability zero. Every outcome outside that union has the correct limit for every fixed word. This proves the theorem.

The cutoff in a particular limit may depend on the word, tolerance and outcome. We have not required one cutoff that works for all lengths at once.

## Check the two weights for a pair {#example}

For binary `01`, among seven starts four are odd and three are even. If their success counts are $$S_1(4)$$ and $$S_2(3)$$, the full fraction is

$$
\frac47\frac{S_1(4)}4+\frac37\frac{S_2(3)}3.
$$

As the number of starts grows, each list's share of starts tends to $$1/2$$ and each match fraction tends to $$1/4$$ on the common good set. Their combined limit is $$1/4$$.

## The exceptional set has measure zero {#scope}

The result is **source-checked** as Borel's theorem. The modern proof assembled here is **verified here**, following RQ-01. It applies to a uniformly selected number in one fixed integer base. A prescribed constant needs its own argument placing it outside the exceptional set. The extra step over all bases is left for the next topic.
