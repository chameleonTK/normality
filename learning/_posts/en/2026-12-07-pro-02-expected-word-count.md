---
layout: post
published: true
title: "How many copies of a word should a random prefix contain?"
description: "Compute the expected number of overlapping occurrences by giving each possible start a zero-or-one score."
lang: en
topic_id: PRO-02
translation_key: pro-02
edition: rewritten
permalink: /pro-02-expected-word-count/
order: 260
stage: foundations
track: PRO
knowledge_status: "verified here — 7 December 2026. Derived the finite expectation identity from the uniform-digit model and checked both counting endpoints. Source context checked in Hoeffding, p. 13, and Bugeaud, p. 89."
prerequisites: [PRO-01, FND-05]
math: true
illustration: expected-word-count
theme: mint
caption: "In 000 the word 00 has two overlapping starts. Each start contributes one to the count."
sections:
  - id: background
    title: Average the counts across eight outcomes
  - id: indicators
    title: Give each start a score
  - id: proof
    title: Add the averages of the scores
  - id: endpoints
    title: Decide which starts are being counted
  - id: scope
    title: An average over random outcomes
question: "For independent fair binary digits, what is the expected count of 101 among the first ten starts? What if only copies contained in the first ten digits are counted?"
answer: "At each start the chance of 101 is 1/8. Ten starts give expectation 10/8 = 5/4 and require digits through position 12. Only eight starts fit within ten digits, so the contained-window count has expectation 8/8 = 1."
sources:
  - title: "Wassily Hoeffding (1963), Probability Inequalities for Sums of Bounded Random Variables, §1, printed p. 13 (PDF p. 2), equations (1.1)–(1.2). Local full scan inspected for sum and mean notation. Its concentration bounds have additional independence hypotheses. The finite additivity proof here is elementary and includes dependent indicators."
    url: "https://doi.org/10.1080/01621459.1963.10500830"
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, proof of Theorem 4.14, printed p. 89 (PDF p. 107). Prefix interval formula underlying the uniform word probability, as developed in PRO-01."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=107"
---

## Average the counts across eight outcomes {#background}

Toss a fair coin three times, writing a binary digit for each result. Look for the word `00` at both possible starts. In `000` it appears twice, using positions 1–2 and 2–3. In `001` and `100` it appears once. In the other five possible strings it never appears.

The eight strings have equal probability. Their counts add up to four, so the average count is $$4/8=1/2$$. This is the **expected count**, written using the expectation symbol $$\mathbb E$$. Individual counts are integers, while their average can be a fraction.

For a longer prefix, listing every outcome quickly becomes impractical. We can get the same average by inspecting one starting position at a time.

## Give each start a score {#indicators}

Use the [independent uniform digit model]({{ '/pro-01-uniform-random-digits/' | relative_url }}). Fix an integer base $$b\ge2$$ and a [word]({{ '/fnd-05-overlapping-words/' | relative_url }}) $$w$$ of length $$k\ge1$$. At start $$i$$ define a random score $$I_i$$. It equals 1 when the digits at positions $$i,\ldots,i+k-1$$ spell $$w$$, and equals 0 otherwise. Such a score is called an **indicator**.

The prescribed digits occupy $$k$$ distinct positions, so the probability of a match is $$b^{-k}$$. Averaging the two possible scores gives

$$
\mathbb E[I_i]=1\cdot b^{-k}+0\cdot(1-b^{-k})=b^{-k}.
$$

Let $$C_w(N)$$ count matches at starts 1 through $$N$$, where $$N\ge1$$. In each outcome its value is exactly $$I_1+\cdots+I_N$$. The last score can use digits through position $$N+k-1$$.

## Add the averages of the scores {#proof}

Here is why averaging this sum works even when windows overlap. Put $$L=N+k-1$$. All $$b^L$$ strings of length $$L$$ have the same probability. In the expression below, $$\omega$$ denotes one such string and $$I_i(\omega)$$ is its score at start $$i$$.

$$
\begin{aligned}
\mathbb E[C_w(N)]
&=\frac1{b^L}\sum_{\omega}\sum_{i=1}^{N}I_i(\omega)\\
&=\sum_{i=1}^{N}\frac1{b^L}\sum_{\omega}I_i(\omega)\\
&=\sum_{i=1}^{N}\mathbb E[I_i]
=N b^{-k}.
\end{aligned}
$$

The middle step exchanges two finite sums. Counting the scores across outcomes first or across starts first gives the same total. This is the finite form of **linearity of expectation**. It uses the mean of each indicator without requiring the indicators themselves to be independent.

In the three-digit example there are two starts, each with mean $$1/4$$. Adding them gives $$1/2$$, agreeing with the direct enumeration. The shared middle digit is accounted for in the same finite average.

## Decide which starts are being counted {#endpoints}

If the available data consist of just the first $$N$$ digits, a length-$$k$$ word has $$M=\max(0,N-k+1)$$ complete starts. Let $$A_w(N)$$ count only those copies. Applying the same argument to those $$M$$ starts gives

$$
\mathbb E[A_w(N)]=\max(0,N-k+1)b^{-k}.
$$

For binary `00`, three starts in the infinite sequence have expectation $$3/4$$ and use four digits. Copies contained in three digits have expectation $$2/4$$. For $$N<k$$ the contained count is always zero. At $$N=0$$ both conventions count zero starts.

## An average over random outcomes {#scope}

The formula $$\mathbb E[C_w(N)]/N=b^{-k}$$ holds at every positive cutoff in this probability model. A particular outcome can have a different count, such as the two matches in `000`. Establishing limiting frequencies along an infinite digit sequence requires further estimates on those differences.

The count identity, the finite-sum proof and both endpoint formulas are **verified here**. The sources provide the checked mean/sum context and the prefix interval formula. The calculation keeps the base and word fixed and establishes a finite expectation.
