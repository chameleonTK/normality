---
layout: "post"
published: true
title: "How much can words crossing concatenation joins change the count?"
description: "Each join can affect at most k−1 starts for a length-k word. An unfinished final block needs its own term."
lang: "en"
topic_id: "CON-03"
translation_key: "con-03"
edition: "rewritten"
permalink: "/con-03-concatenation-boundaries/"
order: 690
stage: "foundations"
track: "CON"
knowledge_status: "Verified here — 7 December 2026: finite join bound, last-boundary convention and partial-block error. Read local RQ-02 §2 and the concatenation proof record; source context: Copeland–Erdős (1946), pp. 857–860. No new formal build."
prerequisites: ["FND-05","FND-09"]
math: true
illustration: "concatenation-boundaries"
theme: "mint"
caption: "A length-three word can cross the join after position j only from starts j−1 and j. Count starts rather than assigning whole words to blocks."
sections:
  - id: background
    title: "Words do not respect the separators we used to build the stream"
  - id: one
    title: "At most k−1 starts can cross a fixed join"
  - id: complete
    title: "Count the join after the final completed block too"
  - id: partial
    title: "A prefix inside the next block adds another error"
  - id: example
    title: "Why integer concatenation has small boundary cost"
question: "A prefix ends exactly after r completed blocks. For a word of length one, what is the difference between the full occurrence count and the sum of within-block counts?"
answer: "It is zero. A one-digit window cannot cross a join, so the bound (k−1)r is zero. No unfinished block is present in this checkpoint."
sources:
  - title: "Copeland & Erdős (1946), pp. 857–860, concatenation proof context; finite boundary estimate derived here"
    url: "https://doi.org/10.1090/S0002-9904-1946-08657-7"
---

## Words do not respect the separators we used to build the stream {#background}

Concatenate the decimal numerals $$19\,|\,20$$. The pair $$92$$ appears across the join, although neither numeral contains it internally. A proof based only on within-numeral counts would miss that occurrence.

For a fixed word length, the missing starts are close to joins. We will bound their number, including the join after the last completed block. The stream continues there, so words beginning near that endpoint can still cross it.

## At most k−1 starts can cross a fixed join {#one}

Fix an integer base $$b\ge2$$ and a word length $$k\ge1$$. Suppose a join lies after digit $$j$$ of an infinite stream. A window beginning at $$i$$ crosses it exactly when
$$
i\le j<i+k-1.
$$
Thus its start must be among
$$
j-k+2,\ldots,j.
$$
There are at most $$k-1$$ positive starts. For $$k=1$$ there are none.

If a window crosses several nearby joins, summing the separate bounds counts it several times. That is harmless for an upper bound. We need no minimum block length.

## Count the join after the final completed block too {#complete}

Let nonempty finite blocks $$B_1,B_2,\ldots$$ form the infinite stream. Write their lengths as $$\ell_j$$ and let $$L_r=\ell_1+\cdots+\ell_r$$.

For a fixed word $$w$$ of length $$k$$, let $$I_r(w)$$ be the sum of occurrences lying entirely within the first $$r$$ blocks. Let $$C(w,L_r)$$ count the first $$L_r$$ starts in the infinite concatenation.

Every internal occurrence is counted globally. Any other match at those starts crosses at least one of the first $$r$$ joins, **including the join after $$B_r$$**. Hence
$$
0\le C(w,L_r)-I_r(w)\le(k-1)r.
$$
There are only $$r-1$$ joins between the first $$r$$ blocks, but using just those would miss windows beginning inside $$B_r$$ and ending in later blocks. The convention counts starts, not only windows wholly inside a finite prefix.

## A prefix inside the next block adds another error {#partial}

If $$L_r\le N<L_{r+1}$$, put $$R=N-L_r$$. There are $$R$$ extra starts after the completed-block prefix. Whatever their windows contain, they add at most $$R$$ occurrences. Therefore
$$
0\le C(w,N)-I_r(w)\le(k-1)r+R.
$$
This is valid for every output cutoff. The $$R$$ term cannot be discarded simply because the incomplete block will eventually be finished.

To make these errors negligible, one needs $$r/N\to0$$ and $$R/N\to0$$, or other estimates that imply the same normalized bound tends to zero. These are statements about digit mass, not merely about having infinitely many blocks.

## Why integer concatenation has small boundary cost {#example}

In the consecutive-integer construction, numeral lengths $$\ell_j$$ tend to infinity. Their average length $$L_r/r$$ therefore tends to infinity, so $$r/L_r\to0$$. To see this directly, for any fixed $$A$$, all but finitely many lengths are at least $$A$$; their average has lower limit at least $$A$$.

The next numeral has length $$O_b(\log(r+1))$$, so
$$
0\le R<\ell_{r+1}=O_b(\log(r+1)),\qquad
\frac RN\le\frac{O_b(\log(r+1))}{r}\longrightarrow0.
$$
Here $$N\ge L_r\ge r$$ for $$r\ge1$$. Thus the boundary and unfinished-numeral costs vanish at each fixed word length.

This does not yet prove normality: the internal counts still need an independent estimate. Conversely, infinitely many one-digit blocks do not give a small boundary ratio—the average length stays one.

The finite bounds and the integer-length comparison are **verified here**. They isolate the boundary contribution so it can later be combined with the separate counting argument.
