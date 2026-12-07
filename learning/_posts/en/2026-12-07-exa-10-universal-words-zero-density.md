---
layout: "post"
title: "A digit sequence can contain every word and still be biased"
description: "Insert each binary word into a growing zero background, then bound the share of ones at the ends and inside the stages."
lang: "en"
topic_id: "EXA-10"
translation_key: "exa-10"
edition: "rewritten"
permalink: "/exa-10-universal-words-zero-density/"
order: 240
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Reconstructed the universal-word insertion control with explicit bounds at arbitrary cutoffs."
prerequisites: ["FND-08","FND-11"]
math: true
illustration: "universal-words-zero-density"
theme: "mint"
caption: "Each stage places a run of zeros before the next word. The whole word survives even as its share of all digits shrinks."
sections:
  - id: background
    title: "Get every word somewhere"
  - id: central-idea
    title: "Size the padding using all the words seen so far"
  - id: proof
    title: "Control cutoffs midway through a stage"
  - id: worked-example
    title: "A copy remains after the padding"
  - id: scope
    title: "Every word appears, while one digit already fails the frequency test"
question: "Where in the construction is the first guaranteed copy of 11, and why don't the inserted zeros split it?"
answer: "The list begins 0, 1, 00, 01, 10, 11, so stage 6 guarantees an intact copy of 11. The padding goes before that word, with no zeros inserted between its digits."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5 and Definition 4.19, printed pp. 82 and 92 (PDF pp. 100 and 110), for the frequency criterion and the occurrence property discussed under richness. The padded construction is proved here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## Get every word somewhere {#background}

List the binary words by length, breaking ties by numerical order. The list starts `0`, `1`, `00`, `01`, `10`, `11`. If you append the words one at a time without changing them, the resulting infinite sequence contains each listed word. You can also place zeros before the words. Could enough padding force the overall fraction of ones to zero?

## Size the padding using all the words seen so far {#central-idea}

The padding must leave each word intact while keeping its contribution small. For instance, the first four words have lengths 1, 1, 2 and 2, adding up to six digits. If we place 96 zeros before the fourth word, then even all six word digits together occupy at most $$6/96=1/16$$ of the prefix by the end of that stage. Earlier padding only makes this share smaller.

Write $$w_j$$ for word number $$j\ge1$$, and let $$S_j=|w_1|+\cdots+|w_j|$$ be the total length of the first $$j$$ words. In stage $$j$$ append $$j^2 S_j$$ zeros followed by $$w_j$$ in one piece.

At the end of stage $$j$$ there are at most $$S_j$$ ones, since the padding supplies none, and there are at least $$j^2 S_j$$ digits. The share of ones there is at most $$1/j^2$$.

## Control cutoffs midway through a stage {#proof}

During the padding of stage $$j\ge2$$ the number of ones stays fixed and the prefix length grows. The share of ones is therefore at most its value at the end of the previous stage, at most $$1/(j-1)^2$$. During the copy of $$w_j$$ the numerator is still at most $$S_j$$ and the prefix already contains the full new padding. The share is then at most $$1/j^2$$.

These two bounds cover every [prefix]({{ '/fnd-08-natural-density/' | relative_url }}) in stage $$j$$. Each stage is finite, so the stage index tends to infinity with the prefix length, and the share of ones tends to zero.

## A copy remains after the padding {#worked-example}

Stage 3 ends with `00` and stage 4 ends with `01`. At stage 4 the word lengths sum to $$1+1+2+2=6$$, so the padding is 96 zeros. The pair `01` is still present in its two designated positions after that padding.

## Every word appears, while one digit already fails the frequency test {#scope}

Every nonempty binary word appears in its designated stage. Yet for the single-digit word `1` the limiting frequency is zero, whereas [normality in base two]({{ '/fnd-11-normality/' | relative_url }}) demands $$1/2$$. Word occurrence and the required limiting frequencies are different properties. The latter imposes quantitative conditions at arbitrarily large cutoffs.

The source criteria are **source-checked** in Bugeaud. The padding construction and bounds are **verified here**.
