---
layout: "post"
published: true
title: "When summable failure probabilities give only finitely many failures"
description: "Use a tail-union estimate to prove the first Borel–Cantelli lemma without an independence assumption."
lang: "en"
topic_id: "PRO-05"
translation_key: "pro-05"
edition: "rewritten"
permalink: "/pro-05-borel-cantelli/"
order: 290
stage: "foundations"
track: "PRO"
knowledge_status: "source-checked — 7 December 2026. Read Bugeaud, Lemma C.1, pp. 234–235, and reconstructed its tail-union proof and examples."
prerequisites: ["PRO-04"]
math: true
illustration: "borel-cantelli"
theme: "mint"
caption: "The event of infinitely many failures lies inside the union of failures after every cutoff M. Its probability is bounded by each remaining tail sum."
sections:
  - id: background
    title: "Small failure probabilities over many inspections"
  - id: events
    title: "Say precisely what infinitely many means"
  - id: proof
    title: "Bound every tail of the event list"
  - id: application
    title: "Choose cutoffs with a summable bound"
  - id: scope
    title: "Finitely many has an outcome-dependent cutoff"
question: "Suppose P(A_n) ≤ 1/[n(n+1)] for every n ≥ 1. What bound holds for any failure at an index n ≥ M, and what follows about infinitely many failures?"
answer: "The tail sum telescopes to 1/M, so P(union over n ≥ M of A_n) ≤ 1/M. The event of infinitely many failures lies in every such union and therefore has probability zero. With probability one only finitely many A_n occur."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Appendix C.1, Lemma C.1 and proof, printed pp. 234–235 (PDF pp. 252–253). Full local text read. Gives the summable-measure implication without independence."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=252"
---

## Small failure probabilities over many inspections {#background}

Imagine inspections numbered $$1,2,3,\ldots$$. A failure at inspection $$n$$ is an event $$A_n$$. Suppose its probability is at most $$2^{-n}$$. The events can depend on one another.

There could be a failure at any particular inspection. To ask about the whole infinite sequence, consider the chance of any failure after a late cutoff. The bounds $$2^{-n}$$ have total tail $$2^{1-M}$$ from index $$M$$ onward. This tail becomes arbitrarily small. That observation will rule out infinitely many failures with positive probability.

## Say precisely what infinitely many means {#events}

An event is a collection of outcomes to which the probability model assigns a probability. For a given outcome, infinitely many $$A_n$$ occur exactly when, for every integer $$M\ge1$$, at least one $$A_n$$ with $$n\ge M$$ occurs. Define the tail event $$U_M=\bigcup_{n\ge M}A_n$$. The union means that at least one event in the list occurs.

The event of infinitely many occurrences is therefore $$A_\infty=\bigcap_{M\ge1}U_M$$. The intersection means all the tail requirements hold. The complementary event says that some cutoff has no later failures.

## Bound every tail of the event list {#proof}

The **first Borel–Cantelli lemma** states that if $$\sum_{n=1}^{\infty}\mathbb P(A_n)<\infty$$, then $$\mathbb P(A_\infty)=0$$.

For any finite set of events, the probability of their union is at most the sum of their probabilities, since counting separately can count the same outcome more than once. The same upper bound for a countable union follows by taking increasing finite unions. Thus

$$
\mathbb P(A_\infty)\le\mathbb P(U_M)
\le\sum_{n=M}^{\infty}\mathbb P(A_n).
$$

A convergent series of nonnegative terms has tails tending to zero. The left side is one fixed nonnegative number bounded by all these tails, so it is zero. No independence was used.

## Choose cutoffs with a summable bound {#application}

For a fixed digit in a fixed base, the [Chebyshev bound]({{ '/pro-04-variance-chebyshev/' | relative_url }}) has form $$K/N$$ at a fixed positive tolerance, where $$K$$ is a finite constant. Summing this upper bound over every $$N$$ diverges. That estimate alone cannot supply Borel–Cantelli's hypothesis.

At cutoffs $$N=j^2$$ the bound becomes $$K/j^2$$, whose sum converges. For $$j\ge2$$, $$1/j^2\le1/[j(j-1)]=1/(j-1)-1/j$$, so comparison with a telescoping series proves convergence. Borel–Cantelli then gives only finitely many tolerance failures along those square cutoffs with probability one. Control between squares still needs another step.

## Finitely many has an outcome-dependent cutoff {#scope}

Probability one means that the exceptional set has probability zero. The last failure time can vary with the outcome, and the theorem supplies no fixed cutoff that works for every outcome. In the opening example, the same tail calculation directly gives $$\mathbb P(U_M)\le2^{1-M}$$.

The lemma and its source proof are **source-checked**. The exposition and square-cutoff application are **verified here**. If the series of probabilities diverges, this lemma leaves the infinite-occurrence question open.
