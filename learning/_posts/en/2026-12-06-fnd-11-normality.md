---
layout: post
published: true
date: 2026-12-06
title: "What does normality require beyond single digits?"
description: "In a fixed base, every fixed finite word must have its specified limiting share among overlapping starting positions."
lang: en
topic_id: FND-11
translation_key: fnd-11
edition: rewritten
permalink: /fnd-11-normality/
order: 110
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: standard block-frequency characterization read in Bugeaud Theorem 4.5, p. 82, and Niven–Zuckerman equation (2), p. 103; finite counts and counterexample verified here."
prerequisites: [FND-05, FND-07, FND-10]
math: true
illustration: normality
theme: mint
caption: "In base two, each two-digit word has target frequency one quarter. Normality also requires every other positive word length."
sections:
  - id: background
    title: A balanced stream can omit a pair
  - id: central-idea
    title: State the word-frequency condition
  - id: worked-example
    title: Compute one finite count
  - id: limits
    title: What the limit requires
  - id: scope
    title: A definition, not a finite certificate
question: "For a stream beginning 001101, count the word 10 among the first five starts. Compare its finite ratio with the base-two normality target. Does their difference at this cutoff disprove normality?"
answer: "The five windows are 00, 01, 11, 10, 01. Only start 4 matches 10, so C₁₀(5) = 1 and its ratio is 1/5. The length-two target is 1/4. A difference at one finite cutoff does not disprove a limiting condition; a failure of convergence needs information at arbitrarily large cutoffs. The unspecified continuation is not certified normal either."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100), and block-count definition p. 78. Existing local full text read on 6 December 2026 for the standard characterization. Its equivalence with historical definitions is source-checked, not reproved here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
  - title: "Ivan Niven and H. S. Zuckerman (1951), On the definition of normal numbers, §1, equation (2), printed p. 103 (local PDF p. 2). Existing full local text read for the block-frequency formulation; no alignment theorem is reconstructed in this post."
    url: "https://doi.org/10.2140/pjm.1951.1.103"
---

## A balanced stream can omit a pair {#background}

The binary stream `010101…` has limiting zero and one frequencies of
one half, as proved in [simple normality]({{ '/fnd-10-simple-normality/' | relative_url }}).
Yet it never contains `00`. Equal single-digit shares have left an
obvious pattern in neighboring digits.

Normality asks a stronger question. Instead of checking only single
digits, it checks the limiting frequency of every finite word, with
overlapping occurrences included.

## State the word-frequency condition {#central-idea}

Fix an integer base $$b\ge2$$ and its alphabet $$A_b=\{0,\ldots,b-1\}$$.
Take a particular nonempty word $$w=(w_1,\ldots,w_k)$$ of length
$$k\ge1$$. In a specified infinite digit stream $$d_1d_2\ldots$$,
let $$C_w(N)$$ count matches beginning in positions one through $$N$$.
The final window may use digits after position $$N$$. Explicitly,

$$
\begin{aligned}
C_w(N)=\#\{j:\;&1\le j\le N,\\
&(d_j,\ldots,d_{j+k-1})=w\}.
\end{aligned}
$$

The count uses the [overlapping-window rule]({{ '/fnd-05-overlapping-words/' | relative_url }}).
For positive integer $$N$$, its ratio to the number of starts is
$$C_w(N)/N$$. A stream is **normal in base $$b$$** when

$$
\frac{C_w(N)}N\longrightarrow b^{-k}
$$

for every positive integer $$k$$ and every length-$$k$$ word $$w$$.
Choose the length and word first, then let $$N$$ tend to infinity.
For a real number, apply the condition to its canonical fractional
digits in that base, choosing a zero tail at terminating ambiguities.

There are $$b^k$$ words of length $$k$$. The prescribed target $$b^{-k}$$
is their equal share. This specifies the required limits; it does not
assume a random mechanism that already gives those limits.

## Compute one finite count {#worked-example}

Suppose a stream begins `001101`. With $$N=5$$ and $$k=2$$ we need
six digits, because the fifth window ends at position six.

| Start | Word seen |
|---|---|
| 1 | 00 |
| 2 | 01 |
| 3 | 11 |
| 4 | 10 |
| 5 | 01 |

For the word `01`, the count is two and the finite ratio is $$2/5$$.
For each of `00`, `10`, `11`, the count is one and the ratio is $$1/5$$.
These four ratios add to one, since every start produces exactly one
two-digit word. They need not equal their normality target $$1/4$$
at this finite cutoff. No assumption was made about the rest of this
stream, so these counts establish no infinite-frequency claim.

The same target rule applies in every fixed base. In decimal the
words `7`, `37` and `007` have respective targets $$1/10$$, $$1/100$$
and $$1/1000$$. Leading zeros belong to a word and contribute to its
length; `007` is not a one-digit test for `7`.

## What the limit requires {#limits}

For each fixed $$k,w$$ and every tolerance $$\varepsilon>0$$,
there must be a threshold after which every prefix count obeys

$$
\left|\frac{C_w(N)}N-b^{-k}\right|<\varepsilon.
$$

The threshold may depend on the chosen word and tolerance. Checking
one length does not check all lengths. Taking $$k=1$$ recovers the
simple-normality condition, so normality implies simple normality.

The alternating binary stream shows why the reverse implication
fails. For `00`, its count is zero at every cutoff. Its limiting ratio
is zero, not the required $$1/4$$. Thus that stream is not normal in
base two, even though its single-digit condition holds.

Our all-starts convention differs from counting only windows contained
in the first $$N$$ digits by at most $$k-1$$. For fixed $$k$$, dividing
by $$N$$ makes that difference tend to zero, as proved in
[counting endpoints]({{ '/fnd-06-counting-endpoints/' | relative_url }}).
The source's contained-window formulation therefore specifies the same
limits; the finite counts themselves need not agree.

## A definition, not a finite certificate {#scope}

We have stated the fixed-base word-frequency definition, interpreted
its targets and worked a finite count. The missing-pair control proves
that single-digit balance is insufficient. It does not provide a new
normal construction or settle any classical constant's digits.

The standard characterization is **source-checked** in Bugeaud and
Niven–Zuckerman. The elementary counts and missing-word argument are
**verified here**. A finite table can test the digits it contains;
normality requires the limits for every fixed word and all sufficiently
large cutoffs. A separate argument must establish those limits.
