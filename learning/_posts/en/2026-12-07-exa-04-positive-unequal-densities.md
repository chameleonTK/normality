---
layout: "post"
title: "Every digit can have positive frequency without equal shares"
description: "Count a periodic ternary expansion at arbitrary cutoffs to see how a positive share can differ from the uniform target."
lang: "en"
topic_id: "EXA-04"
translation_key: "exa-04"
edition: "rewritten"
permalink: "/exa-04-positive-unequal-densities/"
order: 200
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Exact periodic example strengthening the comparison in RQ-08 §§1–2."
prerequisites: ["FND-10"]
math: true
illustration: "positive-unequal-densities"
theme: "mint"
caption: "One period of 0012 contains two zeros and one copy each of 1 and 2."
sections:
  - id: background
    title: "Give every digit a place"
  - id: central-idea
    title: "Separate complete periods from the leftover digits"
  - id: worked-example
    title: "Read the three limiting shares"
  - id: scope
    title: "Positive shares can be too large or too small"
question: "In base three, the period 01212 repeats forever. What single-digit frequencies does it give?"
answer: "In each period of five digits there is one 0, two 1s and two 2s, so the frequencies are 1/5, 2/5 and 2/5. A partial period changes the proportions by quantities tending to zero, so all shares are positive and the expansion fails simple normality."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, §4.1, Theorem 4.5, printed p. 82 (PDF p. 100), for the uniform digit target. The periodic counterexample is calculated here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## Give every digit a place {#background}

Repeat the word `0012` in base three. All three digits keep appearing and there are never more than a few positions between successive appearances of any one digit. However, each repeat supplies more zeros than ones or twos. We can turn that observation into three limiting frequencies.

## Separate complete periods from the leftover digits {#central-idea}

Fix a digit $$d\in\{0,1,2\}$$ and let $$c_d$$ count it in one period. For a positive cutoff $$N$$, write $$N=4q+r$$ with $$0\le r<4$$. The $$q$$ complete periods contribute $$q c_d$$. Let $$e_d$$ count digit $$d$$ in the remaining $$r$$ digits, so $$0\le e_d\le r$$. The difference between the observed share and the share in a single period is

$$
\frac{q c_d+e_d}{N}-\frac{c_d}{4}
=\frac{e_d-r c_d/4}{N}.
$$

Both $$e_d$$ and $$r c_d/4$$ lie between 0 and $$r$$, so the difference in absolute value is at most $$3/N$$. This applies to every cutoff, and the observed share tends to $$c_d/4$$.

## Read the three limiting shares {#worked-example}

The counts for 0, 1 and 2 are 2, 1 and 1, giving limiting frequencies $$1/2,1/4,1/4$$. For example, after ten digits the last two digits are `00` of an unfinished third period. The counts are 6, 2 and 2, so the observed shares are $$6/10,2/10,2/10$$. The extra two zeros affect this cutoff and the bound shows their effect vanishes as the cutoff increases.

## Positive shares can be too large or too small {#scope}

The [simple normality test]({{ '/fnd-10-simple-normality/' | relative_url }}) in base three requires all three limiting frequencies to be $$1/3$$. Here all are positive, with zero above the target and the other two digits below it. The count gives a counterexample using only single digits.

The uniform target is **source-checked** in Bugeaud. The counts and the all-cutoff bound are **verified here**.
