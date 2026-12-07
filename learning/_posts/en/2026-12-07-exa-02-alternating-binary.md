---
layout: "post"
title: "An alternating binary sequence balances digits and misses pairs"
description: "Compute the frequencies of single digits and pairs in the same sequence, including at odd cutoffs."
lang: "en"
topic_id: "EXA-02"
translation_key: "exa-02"
edition: "rewritten"
permalink: "/exa-02-alternating-binary/"
order: 180
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Reconstructed the alternating example from RQ-08 §2 and checked exact counts at every cutoff."
prerequisites: ["FND-10","FND-11"]
math: true
illustration: "alternating-binary"
theme: "mint"
caption: "Every start in the alternating sequence sees either 01 or 10. The first digit of the pair determines the second."
sections:
  - id: background
    title: "Half zeros, half ones"
  - id: central-idea
    title: "Count a single digit at every cutoff"
  - id: worked-example
    title: "Count pairs using each possible start"
  - id: scope
    title: "One missing pair decides the question"
question: "If you count only the pairs contained in the first seven digits, how often does 01 appear? What about 10?"
answer: "There are six complete pair starts. The odd starts 1, 3 and 5 give 01, and the even starts 2, 4 and 6 give 10. Each appears three times, so each has frequency 3/6 among the complete pairs."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100), checked for the full normality criterion. The example and its counts are derived here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## Half zeros, half ones {#background}

Start with the binary digits `010101…`. A count of the zeros and ones gives almost exactly half of each, however far you read. Would a count of pairs show the same balance? A zero is always followed by a one, so the answer is already visible in the rule that generates the sequence.

## Count a single digit at every cutoff {#central-idea}

Number positions from 1. Every odd position contains 0 and every even position contains 1. Among the first $$N\ge1$$ digits there are $$\lceil N/2\rceil$$ zeros and $$\lfloor N/2\rfloor$$ ones. The ceiling rounds up to an integer, and the floor rounds down.

Dividing either count by $$N$$ gives a proportion within $$1/(2N)$$ of $$1/2$$, including for odd $$N$$. Both proportions tend to $$1/2$$, so the expansion is [simply normal in base two]({{ '/fnd-10-simple-normality/' | relative_url }}).

## Count pairs using each possible start {#worked-example}

Now count each start from 1 through $$N$$ in the infinite expansion. Odd starts give `01` and even starts give `10`. The two counts are again $$\lceil N/2\rceil$$ and $$\lfloor N/2\rfloor$$, so the pair frequencies tend to $$1/2$$ each. The other pairs, `00` and `11`, always have count zero.

For $$N=5$$ the five pairs are `01`, `10`, `01`, `10`, `01`. The fifth pair uses the sixth digit. Counting only within the first five digits would omit that pair. This changes at most one count and gives the same limits as $$N$$ grows.

## One missing pair decides the question {#scope}

[Full normality in base two]({{ '/fnd-11-normality/' | relative_url }}) requires every pair to have limiting frequency $$2^{-2}=1/4$$. The fixed pair `00` has limiting frequency zero, so the same expansion that passes both single-digit tests fails the pair test. Knowing the marginal frequency of each digit leaves open how the digits are arranged next to one another.

Bugeaud’s criterion is **source-checked**. The all-cutoff counts for this example are **verified here**.
