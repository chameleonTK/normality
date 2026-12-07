---
layout: "post"
published: true
title: "Any finite prefix can be placed before a normal tail"
description: "A fixed initial word changes only a bounded number of starts and leaves every limiting word frequency intact."
lang: "en"
topic_id: "STR-03"
translation_key: "str-03"
edition: "rewritten"
permalink: "/str-03-prepend-finite-prefix/"
order: 600
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: reverse fixed-shift proof, boundary counts and radix-value formula. Local source record T50 / RQ-15.06; broader edit statement source-checked in Szüsz–Volkmann (1994), §0.9 p. 401."
prerequisites: ["STR-02"]
math: true
illustration: "prepend-finite-prefix"
theme: "mint"
caption: "A finite prefix sits before the unchanged normal tail. Windows crossing the join are included among the finitely many early starts."
sections:
  - id: motivation
    title: "A strange beginning need not spoil a normal tail"
  - id: setup
    title: "Separate the prefix from the tail"
  - id: proof
    title: "All the early starts fit in one finite term"
  - id: limit
    title: "Apply the estimate to each word"
  - id: value
    title: "Translate the stream statement into a real value"
question: "Prepend the three-digit decimal word 007 to a normal tail representing t in [0,1). What number does the resulting expansion represent, and is it normal?"
answer: "It represents (7+t)/1000 and is normal in base ten by the prepend theorem. Leading zeros count toward the prefix length; the theorem assumes the tail is already known to be normal."
sources:
  - title: "Szüsz & Volkmann (1994), §0.9 p. 401; broader edit-invariance statement; the finite-prefix proof is given here"
    url: "https://doi.org/10.1515/form.1994.6.399"
---

## A strange beginning need not spoil a normal tail {#motivation}

Suppose an infinite stream is normal in base ten. Put the word $$99999$$ in front of it. The resulting stream begins with an unusually repetitive stretch, but that stretch has a fixed length. Can the entire stream still be normal?

Yes. Normality concerns the frequencies at arbitrarily long prefixes, not whether every short initial segment looks balanced. The relevant fact is that deleting the newly added prefix recovers the original tail exactly.

We will prove this for any fixed finite word of valid base digits. The hypothesis is a normal tail; we do not obtain that hypothesis from a finite sample.

## Separate the prefix from the tail {#setup}

Fix integer base $$b\ge2$$. Let $$P=p_1\ldots p_d$$ be a finite word, with each $$p_i$$ in $$\{0,\ldots,b-1\}$$. Let $$x_1x_2\ldots$$ be a normal base-$$b$$ stream and form $$y=P x$$.

For a fixed word $$w$$ of length $$k\ge1$$, count occurrences among the first $$N$$ starts using $$C_x(w,N)$$ and $$C_y(w,N)$$. A window beginning at $$d+i$$ in $$y$$ agrees with the window beginning at $$i$$ in $$x$$.

Deleting $$d$$ digits from $$y$$ therefore gives $$x$$. The previous post already proves that these streams have the same limiting frequencies. Here is the direct count, including the join.

## All the early starts fit in one finite term {#proof}

For $$N\ge d$$, split the starts in $$y$$:
$$
C_y(w,N)=A+C_x(w,N-d),
$$
where $$A=C_y(w,d)$$ counts all first $$d$$ starts in the infinite stream $$y$$.

Some of those starts lie inside the prefix and some may produce windows that cross the prefix–tail join. They are all included in $$A$$, so no crossing-window correction is missing. We have $$0\le A\le d$$.

Meanwhile,
$$
C_x(w,N)=C_x(w,N-d)+B,
$$
where $$B$$ counts the final $$d$$ starts in $$x$$ and lies between zero and $$d$$. Subtracting gives
$$
|C_y(w,N)-C_x(w,N)|=|A-B|\le d.
$$
For $$N<d$$ both counts lie in $$[0,N]$$, so their difference is at most $$N\le d$$. Thus the bound holds for every cutoff.

## Apply the estimate to each word {#limit}

After division by $$N\ge1$$,
$$
\left|\frac{C_y(w,N)}N-\frac{C_x(w,N)}N\right|\le\frac dN\longrightarrow0.
$$
Since the tail's frequency tends to $$b^{-k}$$, the prefixed stream has the same limit. The argument works for every fixed positive length and every word, proving normality.

The implication also reverses: if $$P x$$ is normal, deleting $$P$$ leaves a normal tail by STR-02. Prepending a fixed word preserves the normality status in both directions. When $$d=0$$ nothing changes.

## Translate the stream statement into a real value {#value}

If the prefix has integer value
$$
A_P=\sum_{i=1}^{d}p_i b^{d-i}
$$
and the tail represents $$t=\sum_{i\ge1}x_i b^{-i}$$, the new expansion represents
$$
\frac{A_P+t}{b^d}.
$$
The prefix length includes leading zeros: the words $$7$$ and $$007$$ give different values.

A normal tail is not eventually zero or eventually $$b-1$$, so the new stream is canonical as well. The conclusion concerns the chosen fixed base; it does not assert absolute normality.

This explains why an arbitrarily long but finite run of zeros at the beginning can coexist with normality later. Its length must be fixed before taking the frequency limit. The proof and value formula are **verified here**; they do not identify any particular tail as normal without an independent theorem.
