---
layout: "post"
published: true
title: "A word occurrence is exactly one radix-interval visit"
description: "Combine the digit shift and prefix interval to obtain an exact finite counting identity with matching endpoints."
lang: "en"
topic_id: "ORB-03"
translation_key: "orb-03"
edition: "rewritten"
permalink: "/orb-03-word-interval-count/"
order: 390
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reconstructed the finite correspondence in T43–T44 and RQ-14 F1, with explicit position and cutoff conventions."
prerequisites: ["FND-04","FND-16"]
math: true
illustration: "word-interval-count"
theme: "mint"
caption: "After n digit shifts, the word at position n+1 is a prefix. Testing that prefix is the same as testing membership in its interval."
sections:
  - id: background
    title: "Shift the desired pair to the front"
  - id: notation
    title: "Fix the word and the orbit convention"
  - id: one-start
    title: "Prove the equivalence at each start"
  - id: counts
    title: "Sum the identical indicators"
  - id: example
    title: "Check a point that lands on a boundary"
  - id: scope
    title: "A finite identity supplies a translation"
question: "For x = 1/2 in base two, how many visits to the 00 interval occur at n = 0,1,2,3,4? Compare with the word count at the first five starts."
answer: "The interval for 00 is [0,1/4). The orbit begins 1/2, 0, 0, 0, 0, so there are four visits. In 0.10000… the word 00 occurs at starts 2, 3, 4 and 5, also four times. The last start reads digit 6."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, proof of Theorem 4.14, printed pp. 89–90/PDF pp. 107–108. Digit-block interval relation. The exact finite-count convention follows the local RQ-14 F1 reconstruction."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=107"
---

## Shift the desired pair to the front {#background}

In decimal, suppose we want to test whether positions 3–4 of a number are `37`. Multiplying by 100 and taking the fractional part removes the first two fractional digits. The pair of interest is now the prefix.

The [prefix interval]({{ '/fnd-16-cylinder-interval/' | relative_url }}) tells us to check whether the shifted value lies in $$[0.37,0.38)$$. Repeating this at successive starts turns word counting into counting visits of a sequence of points.

## Fix the word and the orbit convention {#notation}

Fix integer base $$b\ge2$$ and $$x\in[0,1)$$ with canonical digits $$d_1d_2\cdots$$. Let $$w=w_1\cdots w_k$$ be a fixed word of length $$k\ge1$$. Its integer index is $$a=w_1b^{k-1}+\cdots+w_k$$ and its interval is

$$
I_w=[a/b^k,(a+1)/b^k).
$$

Leading zeros remain part of the word's length. Define $$z_n=\{b^n x\}$$ for $$n=0,1,2,\ldots$$. The orbit begins with $$z_0=x$$.

## Prove the equivalence at each start {#one-start}

Applying the [digit shift]({{ '/fnd-04-digit-shift/' | relative_url }}) $$n$$ times shows that the canonical expansion of $$z_n$$ begins $$d_{n+1}d_{n+2}\cdots$$. The prefix-interval lemma then gives

$$
(d_{n+1},\ldots,d_{n+k})=w
\quad\Longleftrightarrow\quad z_n\in I_w.
$$

Canonical expansions give the same half-open choice at every shifted point. At a boundary the point belongs to the interval on its right. This also handles terminating expansions after a shift.

## Sum the identical indicators {#counts}

Let $$C_w(N)$$ count matches at starts 1 through $$N$$. Summing the equivalence over $$n=0,\ldots,N-1$$ gives the exact identity

$$
C_w(N)=\#\{0\le n<N:z_n\in I_w\}.
$$

It holds for every integer $$N\ge0$$, with both sides zero at $$N=0$$. Both sides test $$N$$ starts, including starts that read beyond the first $$N$$ digits. For copies contained in $$L$$ digits, use only $$M=\max(0,L-k+1)$$ starts on each side.

## Check a point that lands on a boundary {#example}

Take $$x=1/2$$ in base two. Its canonical expansion is 0.10000… . The word `10` has interval $$[1/2,3/4)$$ and is seen at start 1, corresponding to $$z_0=1/2$$. The adjacent `01` interval $$[1/4,1/2)$$ excludes that same point.

All later orbit values are zero, which belongs to the `00` interval. The identity records this exactly, with no endpoint error term.

## A finite identity supplies a translation {#scope}

A word-frequency limit becomes the limit of visits to its one radix interval because the finite numerators agree. Proving those limits or extending them to arbitrary intervals still requires further work.

The source relation is **source-checked**. This position-by-position proof and its finite endpoint checks are **verified here**, matching the scope of T43–T44. No new formal build is claimed by this editorial reconstruction.
