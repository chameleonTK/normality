---
layout: post
published: true
date: 2026-12-06
title: "Can one quarter be both 0.25 and 0.24999…?"
description: "Sum the infinite tail, locate exactly when digit expansions can coincide, and choose one representation consistently."
lang: en
topic_id: FND-03
translation_key: fnd-03
edition: rewritten
permalink: /fnd-03-expansion-choice/
order: 30
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: Bugeaud's non-eventually-maximal-digit convention checked in equation (4.1); tail, ambiguity and canonical-choice arguments reconstructed here."
prerequisites: [FND-01]
math: true
illustration: expansion-choice
theme: mint
caption: "In base two, 0.1000… and 0.0111… are two representations of one half; the canonical choice uses the zero tail."
sections:
  - id: background
    title: An equality with infinitely many digits
  - id: central-idea
    title: How a tail replaces one unit
  - id: ambiguity
    title: The first place where two strings differ
  - id: canonical
    title: Choose the expansion without a maximal tail
  - id: scope
    title: What this choice settles
question: "In base three, evaluate 0.12222… and give its canonical expansion. Is the finite numeral 0.1222₃ equal to that value?"
answer: "The infinite value is 1/3 + Σⱼ≥₂ 2/3ʲ = 1/3 + 1/3 = 2/3, so its canonical expansion is 0.2000…₃. The finite numeral 0.1222₃ is smaller: it equals 2/3 − 1/3⁴ = 53/81. Its missing infinite tail is exactly 1/81."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, chapter 4 opening, equation (4.1), printed p. 78 (PDF p. 96). Full local PDF rechecked on 6 December 2026: base b ≥ 2 and infinitely many digits different from b−1. The ambiguity classification and floor construction are explained here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## An equality with infinitely many digits {#background}

Suppose one page writes one quarter as `0.25`, while another writes
`0.24999…`, with nines continuing forever. Is the second page making a small
error, or can both strings represent exactly the same number?

The distinction between a finite string and an infinite expansion matters.
The finite decimal `0.24999` is smaller than `0.25`. An infinite expansion
means the **limit of its finite truncations**: keep one digit, then two,
then three, and ask which value those numbers approach. The dots mean that
there is no final nine.

We will use the [place-value rule]({{ '/fnd-01-place-value/' | relative_url }})
in one fixed integer base $$b\ge2$$. Every digit is an integer from
$$0$$ to $$b-1$$. A fractional digit in position $$j$$ has weight $$b^{-j}$$.

## How a tail replaces one unit {#central-idea}

In decimal, filling the places after the hundredths-place with nines gives

$$
\frac9{10^3}+\frac9{10^4}+\frac9{10^5}+\cdots=\frac1{100}.
$$

To justify the infinite sum, first stop at position $$N\ge3$$. Since
$$9/10^j=1/10^{j-1}-1/10^j$$, adjacent terms cancel, leaving

$$
\sum_{j=3}^{N}\frac9{10^j}=\frac1{100}-\frac1{10^N}.
$$

Letting $$N$$ increase makes the last term tend to zero. Therefore
$$0.24999\ldots=0.24+0.01=0.25$$. With only $$N$$ digits after the point,
where $$N\ge2$$, the truncation of that expansion remains exactly
$$10^{-N}$$ below `0.25`. Every finite truncation is smaller, while its limit
is equal.

The same cancellation works in any fixed base. For a nonnegative integer
$$m$$ and an integer $$N>m$$,

$$
\sum_{j=m+1}^{N}\frac{b-1}{b^j}=b^{-m}-b^{-N}.
$$

The infinite tail consequently equals $$b^{-m}$$: one unit in position
$$m$$. Thus we can decrease a nonzero terminating digit by one and replace
the subsequent zero tail by maximal digits. In binary, the maximal digit
is `1`, so

$$
(0.1000\ldots)_2=(0.0111\ldots)_2=\frac12.
$$

At the integer boundary the same rule gives $$0.9999\ldots=1$$ in decimal.
Here the one unit replaced is the ones-place, corresponding to $$m=0$$.

## The first place where two strings differ {#ambiguity}

Could two expansions agree in some completely different way? Take two
fractional digit strings with the same value, and suppose their first
difference occurs at position $$m\ge1$$. Call their digits $$a_j$$ and
$$c_j$$, and label the strings so that $$a_m<c_m$$. Earlier digits cancel.
The increase at position $$m$$ is at least $$b^{-m}$$.

To offset it, the first string must make up that amount in its later
digits. But its greatest possible advantage is

$$
\sum_{j>m}\frac{a_j-c_j}{b^j}
\le\sum_{j>m}\frac{b-1}{b^j}=b^{-m}.
$$

Equality of the two values therefore forces $$c_m=a_m+1$$, and forces
every later difference to be as large as possible. That means
$$a_j=b-1$$ and $$c_j=0$$ for every $$j>m$$. If even one later difference
were smaller, its positive deficit could not be recovered elsewhere.

So the only possible ambiguity is exactly the one we found: a string
with a terminating zero tail and a second string that borrows one unit
and continues with maximal digits. This argument compares expansions with
the same integer part and fractional value in $$[0,1)$$. The separate
integer-boundary equality above explains why the integer part must also be
fixed when we choose a representation.

## Choose the expansion without a maximal tail {#canonical}

For a real number $$x$$, use its whole part $$\lfloor x\rfloor$$ and its
fractional part $$u=x-\lfloor x\rfloor$$, so $$0\le u<1$$. The floor
$$\lfloor t\rfloor$$ means the greatest integer at most $$t$$.
Then choose fractional digits that are **not eventually all $$b-1$$**.
For a terminating expansion, this chooses the zero tail. In decimal, use
`0.25000…`; for the integer one, use whole part `1` and fractional part
`0.000…`.

The first-difference argument proves that at most one expansion satisfies
this rule. To see that the rule really supplies one for each $$u$$,
define integers

$$
F_n=\lfloor b^n u\rfloor\quad(n\ge0),
\qquad d_n=F_n-bF_{n-1}\quad(n\ge1).
$$

Here $$F_0=0$$. The inequality
$$bF_{n-1}\le b^n u<bF_{n-1}+b$$ shows that $$d_n$$ is a digit between
zero and $$b-1$$. Summing its weighted contributions cancels intermediate
terms and gives

$$
\sum_{j=1}^{n}\frac{d_j}{b^j}=\frac{F_n}{b^n},
\qquad 0\le u-\frac{F_n}{b^n}<b^{-n}.
$$

At fixed base these truncations converge to $$u$$. They cannot eventually
have only maximal digits: if every digit after position $$m$$ were $$b-1$$,
the missing tail would equal $$b^{-m}$$, contradicting the strict error
bound at that position. For $$m=0$$, it would instead force $$u=1$$,
contradicting $$u<1$$.

This proves existence as well as uniqueness of the chosen fractional
expansion. The word **canonical** means that we have made a fixed,
unambiguous choice; it does not make the alternative infinite sum unequal.

## What this choice settles {#scope}

An infinite maximal tail can replace one unit in a preceding place. We
proved its value by finite sums followed by a justified limit, classified
the possible collisions by the first differing digit, and constructed
the unique canonical expansion using floors.

The convention is **source-checked** in Bugeaud's equation (4.1); the
proofs and examples here are elementary reconstructions **verified here**.
No new theorem or normality result is claimed. Canonical digits let later
articles refer to “the digits” of a specified number without silently
switching between a zero tail and a maximal tail.
