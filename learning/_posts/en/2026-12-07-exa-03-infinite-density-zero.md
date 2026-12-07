---
layout: "post"
title: "A digit can recur forever and have frequency zero"
description: "Put ones at powers of two and count them at arbitrary cutoffs, including between successive powers."
lang: "en"
topic_id: "EXA-03"
translation_key: "exa-03"
edition: "rewritten"
permalink: "/exa-03-infinite-density-zero/"
order: 190
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Exact all-prefix count for a power-of-two digit sequence, using the distinction in RQ-08 §2."
prerequisites: ["FND-08"]
math: true
illustration: "infinite-density-zero"
theme: "mint"
caption: "The ones occur at positions 1, 2, 4, 8 and 16. The gaps grow as the positions double."
sections:
  - id: background
    title: "Can an endlessly repeated digit disappear from a proportion?"
  - id: central-idea
    title: "Count through an arbitrary position"
  - id: worked-example
    title: "What happens between jumps in the count?"
  - id: scope
    title: "Occurrence and frequency answer different questions"
question: "How many ones appear by position 100, and how many more appear before position 128?"
answer: "Seven ones occur at 1, 2, 4, 8, 16, 32 and 64. There are none at positions 101 through 127. The eighth appears at 128."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100). The target frequency in base two follows from the block criterion. The sparse sequence calculation is local."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## Can an endlessly repeated digit disappear from a proportion? {#background}

Place a 1 at positions 1, 2, 4, 8, 16 and so on, and fill the other positions with zeros. There is another 1 after every finite cutoff. But the extra places between ones are mostly zeros. Which effect determines the long-run fraction of ones?

## Count through an arbitrary position {#central-idea}

Let $$A(N)$$ be the number of ones among positions 1 through the positive integer $$N$$. Choose the unique nonnegative integer $$m$$ such that $$2^m\le N<2^{m+1}$$. Then precisely the powers $$2^0,\ldots,2^m$$ have been reached. Thus $$A(N)=m+1$$, and

$$
0\le\frac{A(N)}{N}\le\frac{m+1}{2^m}.
$$

For $$m\ge1$$, increasing $$m$$ multiplies the upper bound by $$(m+2)/(2m+2)\le 3/4$$. The bound tends to zero, and $$m$$ grows without bound as $$N$$ grows. This proves [natural density zero]({{ '/fnd-08-natural-density/' | relative_url }}) at all cutoffs.

## What happens between jumps in the count? {#worked-example}

At position 16 the count first reaches five. It stays at five through position 31, while the proportion falls from $$5/16$$ to $$5/31$$. At position 32 it jumps to six and the proportion rises to $$6/32$$. The upper bound controls these jumps as well as every position between them.

## Occurrence and frequency answer different questions {#scope}

The count $$A(N)$$ grows without bound, yet its share of all positions tends to zero. In this fixed binary sequence the limiting frequency of zero is therefore one. At length one the binary normality target for each digit is $$1/2$$. The frequency calculation is **verified here**, and the target comes from the **source-checked** block criterion.
