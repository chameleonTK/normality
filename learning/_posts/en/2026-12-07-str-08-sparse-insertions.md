---
layout: "post"
published: true
title: "Sparse insertions preserve normality under explicit hypotheses"
description: "Match original starts to their shifted positions, count broken windows, and control the change in the frequency denominator."
lang: "en"
topic_id: "STR-08"
translation_key: "str-08"
edition: "rewritten"
permalink: "/str-08-sparse-insertions/"
order: 650
stage: "foundations"
track: "STR"
knowledge_status: "Source-checked — 7 December 2026: Aistleitner (2011), Theorem 2 and Remark 2, author PDF p. 3; proof pp. 5–6 read. Verified here: an all-prefix word-count reconstruction for one inserted digit per sparse original cut, with a bounded-block extension."
prerequisites: ["STR-05"]
math: true
illustration: "sparse-insertions"
theme: "mint"
caption: "An inserted digit shifts later coordinates. Match the old digits to their new positions before comparing word counts; same-index substitution bounds do not apply."
sections:
  - id: background
    title: "Insertion changes the coordinate system"
  - id: coordinates
    title: "Count original digits inside an output prefix"
  - id: windows
    title: "Match the unaffected word windows"
  - id: limit
    title: "Normalize at the correct lengths"
  - id: scope
    title: "The size of the inserted blocks matters"
question: "Inserting one arbitrary digit after each original square position fits the theorem. Does inserting an arbitrarily long block at every such position automatically fit it?"
answer: "No. The theorem gives one digit per sparse cut, and the extension allows a fixed uniform bound K on block lengths. Sparse cut positions alone do not bound the total number of inserted digits when lengths are unrestricted."
sources:
  - title: "Aistleitner (2011), Theorem 2 and Remark 2, author version p. 3; proof pp. 5–6"
    url: "https://www.math.tugraz.at/~aistleitner/Publications/Modified_normal_numbers_revised_2.pdf"
---

## Insertion changes the coordinate system {#background}

Insert a zero after the fourth digit of an infinite stream. Every original digit from position five onward moves one place to the right. If insertions continue, that displacement keeps changing.

This is why the substitution theorem does not apply by comparing equal indices: even a sparse set of insertion cuts may create infinitely many same-index disagreements.

There is nevertheless a preservation theorem. Fix integer base $$b\ge2$$ and a normal stream $$x_1x_2\ldots$$. Let $$S\subseteq\{1,2,\ldots\}$$ have density zero. After each **original** digit $$x_j$$ with $$j\in S$$, insert one arbitrary valid base-$$b$$ digit. Aistleitner's Theorem 2 says the resulting stream $$y$$ is normal in base $$b$$. The cuts refer to the original stream, not a changing output index.

## Count original digits inside an output prefix {#coordinates}

Put $$s(L)=\#(S\cap\{1,\ldots,L\})$$, so $$s(L)/L\to0$$. The original digit $$x_i$$ now occupies position
$$
u(i)=i+s(i-1).
$$
This is a strictly increasing map.

Among the first $$N$$ output digits, let $$M=M(N)$$ be the number of original digits and let $$I=I(N)$$ be the number of inserted digits. Then
$$
N=M+I,\qquad I\le s(M).
$$
The inequality includes a prefix that ends immediately after an inserted digit.

As $$N\to\infty$$, $$M\to\infty$$: at most one inserted digit occurs after each original digit, so $$N\le2M$$. Hence $$I/M\le s(M)/M\to0$$, giving
$$
\frac MN\longrightarrow1,\qquad \frac IN\longrightarrow0.
$$
This denominator comparison is part of the proof; we cannot silently identify the two prefix lengths.

## Match the unaffected word windows {#windows}

Fix a word $$w$$ of length $$k\ge1$$. An original start $$i\le M$$ maps to output start $$u(i)\le N$$. Its length-$$k$$ word is unchanged unless an insertion cut lies between two of its original digits, that is, at some
$$
j\in S\cap\{i,\ldots,i+k-2\}.
$$
For $$k=1$$ this set is empty.

Each cut can break at most $$k-1$$ original windows. If $$B$$ is the number of potentially broken starts among $$1,\ldots,M$$, a safe bound is
$$
B\le(k-1)s(M+k).
$$
The extra $$k$$ allows windows extending past the last counted original start.

At every other matched start, the two occurrence indicators agree. At broken matched starts they differ by at most one. The output also has $$I$$ unmatched starts at inserted digits. Therefore, counting the first indicated number of starts,
$$
|C_y(w,N)-C_x(w,M)|\le I+B.
$$
Both streams are infinite, so windows beginning in a prefix are allowed to continue beyond it.

## Normalize at the correct lengths {#limit}

Since $$C_x(w,M)\le M$$,
$$
\left|\frac{C_y(w,N)}N-\frac{C_x(w,M)}M\right|
\le\frac{I+B}N+\frac IN
=\frac{2I+B}N.
$$
The first discrepancy compares counts; the second accounts for changing the denominator from $$M$$ to $$N$$.

For fixed $$k$$, density zero also gives
$$
\frac{s(M+k)}M
=\frac{s(M+k)}{M+k}\frac{M+k}M\longrightarrow0.
$$
Together with $$M/N\to1$$, this makes the displayed error tend to zero for **every** output cutoff. Normality of $$x$$ supplies $$C_x(w,M)/M\to b^{-k}$$. Thus $$y$$ has the same limit.

Apply this separately to each fixed positive length and word. The output is normal, which also rules out a noncanonical eventually zero or eventually $$b-1$$ tail.

## The size of the inserted blocks matters {#scope}

For $$S=\{1,4,9,16,\ldots\}$$, we have $$s(L)\le\sqrt L$$. One arbitrary digit after each such original position satisfies the theorem, regardless of its value.

Remark 2 allows blocks of at most a fixed number $$K$$ of digits at each cut. The same argument works directly: $$I\le K s(M)$$, while a cut still breaks at most $$k-1$$ original windows. With $$K$$ fixed, the normalized errors vanish.

Do not drop that size restriction merely because the cut set is sparse. For example, take cuts $$2^j$$ and insert zero blocks of lengths $$L_j=2^{2^j}$$, $$j\ge1$$. At the end of block $$j$$, the proportion of zeros is at least
$$
\frac{L_j}{2^j+\sum_{i=1}^j L_i}\longrightarrow1.
$$
The last inserted block dominates everything before it, so the output cannot even be simply normal. This does not contradict the bounded-block theorem.

The source statement is **source-checked**, and the matching/counting proof above is **verified here**. It treats shifted indices explicitly rather than borrowing an aligned-substitution estimate.
