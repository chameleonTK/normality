---
layout: "post"
published: true
title: "Deleting a finite prefix preserves normality"
description: "Compare equal numbers of starts before and after a fixed shift; only the ends of the start intervals differ."
lang: "en"
topic_id: "STR-02"
translation_key: "str-02"
edition: "rewritten"
permalink: "/str-02-delete-finite-prefix/"
order: 590
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: fixed-shift count identity and two-way frequency transfer, using local T50 / RQ-15.06. Source context checked in Szüsz–Volkmann (1994), §0.9 p. 401; no fresh formal build."
prerequisites: ["STR-01"]
math: true
illustration: "delete-finite-prefix"
theme: "mint"
caption: "Deleting the first three digits moves original start 4 to new start 1. Compare the two equally long intervals of starts, rather than same-index digits."
sections:
  - id: background
    title: "Start reading a little later"
  - id: setup
    title: "Count windows by their starts"
  - id: identity
    title: "Split one long interval in two ways"
  - id: transfer
    title: "The same limits survive the shift"
  - id: scope
    title: "A fixed shift is the hypothesis"
question: "After deleting 12 initial digits, what is the largest difference allowed by this proof between the frequencies of a given seven-digit word among N starts?"
answer: "At most 12/N. The shift bound depends on the number of deleted digits, not the word length, because whole start intervals are compared. Actual count differences may be smaller."
sources:
  - title: "Szüsz & Volkmann (1994), §0.9, p. 401; broader edit-invariance context; the fixed-shift proof is reconstructed here"
    url: "https://doi.org/10.1515/form.1994.6.399"
---

## Start reading a little later {#background}

Take an infinite digit stream and erase its first three digits. The old fourth digit becomes the new first digit, and every later digit shifts three places to the left. If the original stream was normal, should the remaining tail still be normal?

This is not a finite substitution. Comparing the two streams at the same index can produce differences forever. For instance, deleting one digit from $$010101\ldots$$ gives $$101010\ldots$$, which differs at every coordinate.

The useful comparison is between **intervals of starts** in the original stream. A word beginning at new position $$i$$ is exactly the word beginning at old position $$i+3$$.

## Count windows by their starts {#setup}

Fix a base $$b\ge2$$ and an infinite stream $$x_1x_2\ldots$$. Fix an integer $$d\ge0$$ and define the tail by $$y_i=x_{i+d}$$.

Choose a word $$w$$ of fixed length $$k\ge1$$. Let $$I_i$$ be one if $$w$$ occurs in $$x$$ at start $$i$$, and zero otherwise. Then
$$
C_x(w,N)=\sum_{i=1}^{N} I_i,\qquad
C_y(w,N)=\sum_{i=d+1}^{d+N} I_i.
$$
As before, we count the first $$N$$ starts; a window may extend beyond digit $$N$$. The original stream is infinite, so every window in these sums is defined.

## Split one long interval in two ways {#identity}

The starts from $$1$$ to $$N+d$$ can be divided after $$d$$ or after $$N$$. Therefore
$$
C_x(w,N+d)=C_x(w,d)+C_y(w,N)
=C_x(w,N)+T,
$$
where $$T=\sum_{i=N+1}^{N+d}I_i$$ counts the last $$d$$ starts.

Rearranging,
$$
C_y(w,N)-C_x(w,N)=T-C_x(w,d).
$$
Both terms on the right lie between $$0$$ and $$d$$. Hence
$$
|C_y(w,N)-C_x(w,N)|\le d.
$$
The bound is $$d$$, rather than $$2d$$, because it is a difference of two numbers in the same interval.

This identity holds even when $$N<d$$. It compares two partitions of the same long interval; it does not require the first and last pieces to be disjoint from each other across the two partitions.

## The same limits survive the shift {#transfer}

For every $$N\ge1$$,
$$
\left|\frac{C_y(w,N)}N-\frac{C_x(w,N)}N\right|\le\frac dN\longrightarrow0.
$$
The number $$d$$ is fixed. Thus either frequency converges to a value $$p$$ exactly when the other does, and their limits agree.

Applying this to each fixed word with $$p=b^{-k}$$ proves that $$x$$ is normal in base $$b$$ if and only if its tail $$y$$ is normal in base $$b$$. We never assume that same-index disagreements have density zero.

For $$d=3$$ and $$N=8$$, the original count uses starts $$1,\ldots,8$$ and the tail count uses old starts $$4,\ldots,11$$. The middle starts cancel, leaving a difference between counts over $$1,2,3$$ and $$9,10,11$$, whose magnitude is at most three.

## A fixed shift is the hypothesis {#scope}

For a normal real number with canonical base-$$b$$ digits, deleting $$d$$ initial digits produces the canonical expansion of $$\{b^d x\}$$. The normal tail is not eventually zero or eventually $$b-1$$, so the ambiguous terminating-expansion case does not occur.

The theorem neither samples every second digit nor allows the number of deleted digits to grow with the observation length. Those operations require their own hypotheses. Here one fixed initial segment is removed, and all later digits remain in order.

The exact identity, all-prefix bound and two-way transfer are **verified here**. They are the fixed-shift mechanism recorded under local T50, not a new normality result for any particular constant.
