---
layout: "post"
published: true
title: "A strong law for one list of disjoint word windows"
description: "Prove that the average match indicator converges to the word probability along a fixed disjoint-window list."
lang: "en"
topic_id: "PRO-06"
translation_key: "pro-06"
edition: "rewritten"
permalink: "/pro-06-disjoint-window-law/"
order: 300
stage: "foundations"
track: "PRO"
knowledge_status: "verified here — 7 December 2026. Reconstructed the Bernoulli strong law from the checked Chebyshev and Borel–Cantelli tools and applied it to one residue list."
prerequisites: ["PRO-03","PRO-04","PRO-05"]
math: true
illustration: "disjoint-window-law"
theme: "mint"
caption: "For a length-two word, starts 1, 3 and 5 read disjoint pairs. Average the match scores within this one list."
sections:
  - id: background
    title: "Keep every other pair test"
  - id: law
    title: "State the Bernoulli strong law"
  - id: squares
    title: "First control square test counts"
  - id: interpolation
    title: "Fill the gaps between squares"
  - id: windows
    title: "Apply the law with one residue fixed"
question: "For the decimal word 37 tested at starts 2, 4, 6, …, what limit does the fraction of successful tests have with probability one?"
answer: "The windows are disjoint, and each test succeeds with probability 10^(−2) = 1/100. The strong law gives the fraction of matches among the first J tests tending to 1/100 as J grows. The denominator is J, the number of tests in this list."
sources:
  - title: "Wassily Hoeffding (1963), Probability Inequalities for Sums of Bounded Random Variables, §1, printed p. 13/PDF p. 2, equation (1.5), for the Chebyshev ingredient. The strong-law argument here is a local reconstruction."
    url: "https://doi.org/10.1080/01621459.1963.10500830"
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Appendix C.1, Lemma C.1, printed pp. 234–235/PDF pp. 252–253, for the summable-event ingredient."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=252"
---

## Keep every other pair test {#background}

Fix the binary word `00` and test it at starts 1, 3, 5, … . Each test reads a new pair of digits. A match has probability $$1/4$$. After $$J$$ tests the expected match count is $$J/4$$. Can we say that the observed fraction of matches tends to $$1/4$$ along almost every infinite outcome?

The [disjoint-window partition]({{ '/pro-03-overlapping-dependence/' | relative_url }}) supplies independent indicators. We now need a statement about their averages over all large test counts.

## State the Bernoulli strong law {#law}

A Bernoulli variable takes value 1 with probability $$p$$ and 0 with probability $$1-p$$, where $$0\le p\le1$$. Let $$Y_1,Y_2,\ldots$$ be independent Bernoulli variables with the same $$p$$, and put $$S_J=Y_1+\cdots+Y_J$$. The **strong law in this setting** says

$$
\frac{S_J}{J}\longrightarrow p
\quad\text{with probability one}.
$$

We will prove this statement. Probability one permits a set of exceptional outcomes of probability zero. The conclusion on every other outcome holds for all sufficiently large test counts at any chosen positive tolerance.

## First control square test counts {#squares}

Fix a positive integer $$m$$ and use the tolerance $$1/m$$. [Chebyshev]({{ '/pro-04-variance-chebyshev/' | relative_url }}) gives

$$
\mathbb P\left(\left|\frac{S_{j^2}}{j^2}-p\right|\ge\frac1m\right)
\le\frac{p(1-p)m^2}{j^2}.
$$

For fixed $$m$$ the sum over $$j$$ converges. [Borel–Cantelli]({{ '/pro-05-borel-cantelli/' | relative_url }}) implies that only finitely many of these failures occur, outside a probability-zero exception set.

Repeat for $$m=1,2,\ldots$$. The union of their exception sets still has probability zero, since a countable union has probability at most the sum, here zero. On every remaining outcome, each tolerance $$1/m$$ eventually holds at the squares. Given any $$\varepsilon>0$$, choose $$m$$ with $$1/m<\varepsilon$$. Thus $$S_{j^2}/j^2\to p$$ on this one probability-one set.

## Fill the gaps between squares {#interpolation}

On such an outcome, take $$j^2\le J<(j+1)^2$$. The count can only increase, so $$S_{j^2}\le S_J\le S_{(j+1)^2}$$. Hence

$$
\frac{S_{j^2}}{(j+1)^2}
\le\frac{S_J}{J}
\le\frac{S_{(j+1)^2}}{j^2}.
$$

The left bound is $$[S_{j^2}/j^2]\,[j^2/(j+1)^2]$$ and tends to $$p$$. The right bound also tends to $$p$$ because $$(j+1)^2/j^2\to1$$. Squeezing proves the limit at all $$J$$. This completes the Bernoulli strong-law proof, including $$p=0$$ and $$p=1$$.

## Apply the law with one residue fixed {#windows}

Fix integer base $$b\ge2$$, word length $$k\ge1$$, word $$w$$, and a list $$r,r+k,r+2k,\ldots$$ with $$1\le r\le k$$. Its indicators are independent Bernoulli variables with $$p=b^{-k}$$. The proved law gives a match fraction tending to $$b^{-k}$$ among the first $$J$$ tests in this list.

The denominator here counts tests in one list. Combining all lists into a full occurrence frequency is a further step. The Chebyshev and Borel–Cantelli ingredients are **source-checked**, and their assembly and this application are **verified here**.
