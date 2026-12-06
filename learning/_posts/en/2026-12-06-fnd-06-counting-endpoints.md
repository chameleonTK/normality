---
layout: post
published: true
date: 2026-12-06
title: "Did we count the first N digits or the first N starts?"
description: "Compare two precise window-counting conventions and bound their difference by the few starts near the boundary."
lang: en
topic_id: FND-06
translation_key: fnd-06
edition: rewritten
permalink: /fnd-06-counting-endpoints/
order: 60
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: Bugeaud's contained-window definition checked on printed p. 78; the comparison with all-starts counts and its fixed-length bound derived here."
prerequisites: [FND-05]
math: true
illustration: counting-endpoints
theme: mint
caption: "For 11 in a stream beginning 111011, the fifth start uses the sixth digit. It is included among five starts but not inside the first five digits."
sections:
  - id: background
    title: Two different questions about five digits
  - id: central-idea
    title: Define both endpoints
  - id: bound
    title: Only boundary starts can differ
  - id: fixed-length
    title: Why fixed word length matters
  - id: scope
    title: Specify the count before comparing results
question: "In the infinite alternating binary stream 010101…, count 010 using N = 4. Find the all-starts count A, the contained-window count B, and their difference."
answer: "The first four starts see 010, 101, 010, 101, so A = 2. Only starts 1 and 2 fit within the first four digits 0101; only start 1 matches, so B = 1. The difference is 1, within min(4,3−1) = 2. With denominator N = 4 the two ratios are 1/2 and 1/4."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, chapter 4 opening, block-count definition after equation (4.1), printed p. 78 (PDF p. 96). Existing full local PDF checked on 6 December 2026 for contained windows. The all-starts convention and finite comparison bound are defined and proved here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## Two different questions about five digits {#background}

The [overlap article]({{ '/fnd-05-overlapping-words/' | relative_url }})
found two copies of `11` inside `11101`. Now suppose these are the first
five digits of an infinite stream, and the sixth digit is also `1`.
Does that make a third occurrence among the first five positions?

It depends on what “among” means. The pair starting at position five is
`11`, but ends at position six. It starts within our cutoff and finishes
outside it. We need to specify which endpoint is being restricted.

## Define both endpoints {#central-idea}

Fix an integer base $$b\ge2$$, an infinite digit stream
$$d_1d_2d_3\ldots$$, and a particular word $$w$$ of fixed length
$$k\ge1$$. All digits belong to $$\{0,\ldots,b-1\}$$.
For a nonnegative integer cutoff $$N$$, define two counts:

- $$A_w(N)$$ counts matches starting at any position $$1,\ldots,N$$.
  A window may end after position $$N$$.
- $$B_w(N)$$ counts matches wholly contained in the first $$N$$ digits.
  Its eligible starts run from one through $$\max(0,N-k+1)$$.

Both count overlapping occurrences. The second is the finite-string
count from the previous article. The difference concerns the right
boundary, not whether a digit may be shared.

For $$N\ge1$$, computing $$A_w(N)$$ may require digits through position
$$N+k-1$$. If all we know is a length-$$N$$ sample, that extra information
is not available. Computing $$B_w(N)$$ needs only the sample itself.
At $$N=0$$ both counts are zero because neither has an eligible start.

For the stream beginning `111011`, word `11` and $$N=5$$:

| Start | Pair | Counted by A? | Counted by B? |
|---|---|---|---|
| 1 | 11 | Yes | Yes |
| 2 | 11 | Yes | Yes |
| 3 | 10 | No | No |
| 4 | 01 | No | No |
| 5 | 11 | Yes | No: ends at 6 |

Thus $$A_w(5)=3$$ and $$B_w(5)=2$$. Each is correct for its stated
question, so recording the definition prevents a false disagreement.

## Only boundary starts can differ {#bound}

Every start allowed by $$B$$ is also allowed by $$A$$, and both inspect
exactly the same word at that start. The only possible extra matches
are at starts excluded by $$B$$. There are

$$
N-\max(0,N-k+1)=\min(N,k-1)
$$

such starts; $$\min$$ chooses the smaller of its two arguments. Each
can contribute at most one match. Therefore, for every $$N\ge0$$,

$$
0\le A_w(N)-B_w(N)\le\min(N,k-1)\le k-1.
$$

This also handles a prefix shorter than the word. Then $$B=0$$,
while $$A$$ may still find matches using digits beyond that prefix.
For a one-digit word, $$k=1$$, there are no boundary-crossing windows
and the two counts are equal at every cutoff.

## Why fixed word length matters {#fixed-length}

For $$N>0$$, divide both counts by the same cutoff $$N$$. Their ratios
differ by at most

$$
\left|\frac{A_w(N)}N-\frac{B_w(N)}N\right|
\le\frac{k-1}{N}.
$$

With $$k$$ and $$w$$ fixed, the right-hand side tends to zero as
$$N$$ grows. Consequently, if either ratio has a limit, the other has
the same limit. The bound applies at every positive cutoff; no special
subsequence or interpolation is needed. This statement compares the two
ratios with denominator $$N$$; it does not identify their finite values.

The fixed-length hypothesis cannot simply be dropped. In the
all-one binary stream, let the word itself change with $$N$$ to be
$$N$$ ones long. Every one of the first $$N$$ starts matches, so $$A=N$$.
Only one such window fits inside the first $$N$$ digits, so $$B=1$$.
The ratios are one and $$1/N$$. They do not approach the same value.
The finite bound still holds, but now $$k=N$$, so its normalized upper
bound no longer tends to zero.

## Specify the count before comparing results {#scope}

We proved a finite boundary bound for two overlapping-count conventions.
It gives equal limiting ratios for any one fixed word if either limit
exists. It does not prove that the limit exists, or determine its value.

The contained-window convention is **source-checked** in Bugeaud;
the comparison and examples are elementary derivations **verified here**.
When reading a future frequency claim or a finite test, check whether
the cutoff restricts starting positions or all digits in each window,
and check the denominator separately. A boundary convention should not
silently become an assumption about the digits themselves.
