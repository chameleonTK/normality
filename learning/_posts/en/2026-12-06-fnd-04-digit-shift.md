---
layout: post
published: true
date: 2026-12-06
title: "What happens when we multiply by the base?"
description: "Multiplication moves a digit across the point. Taking the fractional part removes it, leaving the canonical tail."
lang: en
topic_id: FND-04
translation_key: fnd-04
edition: rewritten
permalink: /fnd-04-digit-shift/
order: 40
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: fixed-base canonical conventions checked in Bugeaud (2012), equation (4.1); the exact shift identities reconstructed here."
prerequisites: [FND-03]
math: true
illustration: digit-shift
theme: mint
caption: "In base ten, multiplying 0.625 by ten gives 6.25; keeping only the fractional part leaves 0.25."
sections:
  - id: background
    title: Move a digit across the point
  - id: central-idea
    title: Multiply, then keep the fractional part
  - id: worked-example
    title: Follow a binary fraction
  - id: iterate
    title: Reach any later digit
  - id: scope
    title: An exact shift, with no frequency conclusion
question: "Let u = 0.12000…₃. Find T₃(u), T₃²(u), and the first two ternary digits using the floor rule."
answer: "u = 1/3 + 2/9 = 5/9. Then 3u = 1 + 2/3, so T₃(u) = 2/3 = 0.2000…₃. A second step gives T₃²(u) = {2} = 0. The floor rule gives d₁ = floor(5/3) = 1 and d₂ = floor(3×2/3) = 2, as required."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, chapter 4 opening, equation (4.1), printed p. 78 (PDF p. 96). Existing local full text checked on 6 December 2026 for base-b place values and the non-eventually-maximal convention. The shift proof is written out in this article."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## Move a digit across the point {#background}

Multiplying `0.625` by ten gives `6.25`. Its first fractional digit has
crossed to the other side of the point. If we discard the whole part, we
are left with `0.25`: the original string after removing its first digit.
Can we make this familiar observation precise for an infinite expansion?

We use the [canonical choice]({{ '/fnd-03-expansion-choice/' | relative_url }}):
in a fixed integer base $$b\ge2$$, choose the expansion that is not
eventually all $$b-1$$. That convention matters at terminating values.

## Multiply, then keep the fractional part {#central-idea}

For a real number $$y$$, its **fractional part** is

$$
\{y\}=y-\lfloor y\rfloor.
$$

The floor $$\lfloor y\rfloor$$ is the greatest integer at most $$y$$;
therefore $$0\le\{y\}<1$$. For example, $$\{6.25\}=0.25$$ and
$$\{6\}=0$$. Curly braces here mean fractional part, not a set.

For $$u\in[0,1)$$ define

$$
T_b(u)=\{bu\}.
$$

The subscript names the base. The function takes a fractional value,
multiplies it by $$b$$ and removes the integer part. Its output is again
in $$[0,1)$$, so we can apply it repeatedly.

Write the canonical expansion as
$$u=(0.d_1d_2d_3\ldots)_b$$. Multiplying its place-value sum by $$b$$ gives

$$
bu=d_1+v,\qquad
v=\sum_{j=1}^{\infty}\frac{d_{j+1}}{b^j}.
$$

The remaining digits still are not eventually all $$b-1$$. Their value
$$v$$ is nonnegative and at most one, by the geometric-tail bound. In fact
it is strictly less than one: achieving one would require every digit
in this tail to equal $$b-1$$. Thus $$\lfloor bu\rfloor=d_1$$ and
$$\{bu\}=v$$. Canonical uniqueness identifies the digits of $$v$$ as
exactly the remaining string:

$$
T_b(u)=(0.d_2d_3\ldots)_b.
$$

The infinite-sum step is justified by multiplying each finite truncation
by the fixed number $$b$$ and then taking its limit. No rearrangement or
change of base is involved.

## Follow a binary fraction {#worked-example}

Use $$b=2$$ and $$u=5/8=(0.101000\ldots)_2$$. Each multiplication by two
releases one digit as the integer part.

| Step | Current value | Multiply by 2 | Keep the fractional part |
|---|---|---|---|
| 1 | 5/8 | 5/4 = 1 + 1/4 | 1/4 = 0.01000…₂ |
| 2 | 1/4 | 1/2 = 0 + 1/2 | 1/2 = 0.10000…₂ |
| 3 | 1/2 | 1 = 1 + 0 | 0 = 0.00000…₂ |

The integer parts are `1`, `0`, `1`, the original fractional digits.
The zero in the second step is a real output digit. Once we reach zero,
all subsequent iterates remain zero.

Now check why canonical digits were needed. In decimal, `0.1` also has
the representation `0.0999…`. Multiplying the value by ten and taking
the fractional part gives zero. But deleting the first digit of that
alternative string leaves `0.999…`, whose value is one, outside the
range of $$T_{10}$$. Using `0.1000…` instead makes the shift identity
valid at this boundary as well.

## Reach any later digit {#iterate}

Let $$T_b^n$$ mean applying $$T_b$$ exactly $$n$$ times; $$T_b^0$$ means
doing nothing. Repeatedly using the one-step result removes exactly
$$n$$ digits, leaving the tail starting at $$d_{n+1}$$.

There is also a direct numerical expression:

$$
T_b^n(u)=\{b^n u\}\qquad(n\ge0).
$$

To prove it, observe that for any real $$y$$,
$$b\{y\}=by-b\lfloor y\rfloor$$ differs from $$by$$ by an integer.
Their fractional parts are equal. Starting at $$n=0$$, this observation
proves each next step of the formula by induction.

For any real number $$x$$, begin with $$u=\{x\}$$. The difference between
$$b^n x$$ and $$b^n u$$ is the integer $$b^n\lfloor x\rfloor$$, so
their fractional parts also agree. The original digit in position
$$n+1$$ can therefore be recovered as

$$
d_{n+1}=\left\lfloor b\{b^n x\}\right\rfloor.
$$

For our binary example, position three uses $$n=2$$:
$$\{2^2\times5/8\}=1/2$$, so its first digit is
$$\lfloor2\times1/2\rfloor=1$$.

## An exact shift, with no frequency conclusion {#scope}

We proved an identity for each nonnegative integer $$n$$, in one fixed
base: multiply by a base power, take the fractional part, and read the
remaining canonical digits. The floor expression extracts the next one.
Terminating endpoints, including the value zero, obey the same rule.

The convention is **source-checked** in Bugeaud's equation (4.1); the
shift proof is an elementary reconstruction **verified here**. This
identity tells us where to look for a digit. It does not tell us how often
any digit or word occurs. Our rational example merely reaches zero;
no claim of uniform distribution or normality follows from having a map
that shifts digits.
