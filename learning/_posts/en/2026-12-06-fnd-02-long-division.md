---
layout: post
published: true
date: 2026-12-06
title: "How does long division choose the next digit?"
description: "Keep track of one remainder to generate a fraction's digits in a fixed base, with an exact error after every step."
lang: en
topic_id: FND-02
translation_key: fnd-02
edition: rewritten
permalink: /fnd-02-long-division/
order: 20
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: base conventions checked in Bugeaud (2012), equation (4.1), with the remainder recurrence rederived here."
prerequisites: [FND-01]
math: true
illustration: long-division
theme: mint
caption: "Binary long division for five eighths: the successive remainders are 5, 2, 4, 0 and the emitted digits are 1, 0, 1."
sections:
  - id: background
    title: What is left after a digit?
  - id: central-idea
    title: One division step
  - id: worked-example
    title: Follow one seventh through six steps
  - id: error
    title: Why the generated digits represent the fraction
  - id: scope
    title: What the algorithm tells us
question: "Use decimal long division to find the first four fractional digits of 5/12. Give the remainder after those four steps and the exact difference between 5/12 and the four-digit truncation."
answer: "Start with r₀ = 5. The divisions are 50 = 12×4 + 2, 20 = 12×1 + 8, 80 = 12×6 + 8, and again 80 = 12×6 + 8. The first four digits are 4166, and r₄ = 8. Thus 5/12 − 0.4166 = 8/(12×10⁴) = 1/15000. The repeated remainder 8 makes all later digits 6."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, chapter 4 opening, equation (4.1), printed p. 78 (PDF p. 96). Existing full local PDF checked on 6 December 2026 for the fixed-base digit conventions. The integer-remainder recurrence and error identity are derived in this article."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## What is left after a digit? {#background}

When a calculator displays $$1/7$$ as `0.142857…`, where does the next digit
come from? We could memorize that string, but long division gives a rule
that chooses every digit in turn.

The [place-value article]({{ '/fnd-01-place-value/' | relative_url }}) explained
what a digit string means. Now we want to produce one. The useful information
to carry from step to step is the **remainder**, the amount not yet accounted
for by the digits already written.

Start in decimal. Dividing one by seven, the first fractional place counts
tenths. We have ten tenths to divide by seven:

$$
10=7\times1+3.
$$

So the first digit is `1`. Three tenths remain before dividing by seven;
for the next step they become thirty hundredths. The next division is
$$30=7\times4+2$$, which supplies digit `4` and remainder `2`.
Changing the units explains the familiar instruction to “bring down a zero.”

## One division step {#central-idea}

Fix an integer base $$b\ge2$$. Take integers $$p,q$$ with $$q\ge1$$ and
$$0\le p<q$$, so that $$p/q$$ lies between zero and one. The fraction need
not be reduced. For a larger nonnegative rational number, first separate its
whole-number part and apply this procedure to the proper fractional part.

Call the starting remainder $$r_0=p$$. A subscript records the step number.
If $$r_n$$ is the remainder after $$n$$ digits, divide $$b r_n$$ by $$q$$:

$$
b r_n=q d_{n+1}+r_{n+1},
\qquad 0\le r_{n+1}<q.
$$

Ordinary integer division determines the quotient $$d_{n+1}$$ and remainder
$$r_{n+1}$$ uniquely. The quotient is the next digit. Since
$$0\le r_n<q$$, we have $$0\le b r_n<bq$$, so that quotient is one of
$$0,1,\ldots,b-1$$: exactly a legal base-$$b$$ digit.

Another way to write the same rule uses the floor symbol. For a real number
$$t$$, $$\lfloor t\rfloor$$ is the greatest integer at most $$t$$. Then

$$
d_{n+1}=\left\lfloor\frac{b r_n}{q}\right\rfloor.
$$

$$
r_{n+1}=b r_n-q d_{n+1}.
$$

Here the denominator $$q$$ and base $$b$$ stay fixed. Only the remainder
changes, and it contains everything needed to choose the next digit.

## Follow one seventh through six steps {#worked-example}

Use $$b=10$$, $$p=1$$ and $$q=7$$. Each row takes its input remainder
from the preceding row's output.

| Step | Input remainder | Divide by 7 | Digit | New remainder |
|---|---|---|---|---|
| 1 | 1 | 10 = 7×1 + 3 | 1 | 3 |
| 2 | 3 | 30 = 7×4 + 2 | 4 | 2 |
| 3 | 2 | 20 = 7×2 + 6 | 2 | 6 |
| 4 | 6 | 60 = 7×8 + 4 | 8 | 4 |
| 5 | 4 | 40 = 7×5 + 5 | 5 | 5 |
| 6 | 5 | 50 = 7×7 + 1 | 7 | 1 |

The digits are `142857`. After step six the remainder is back to `1`,
the starting remainder. The next division is therefore the first row again.
Since the rule is deterministic, the same six digits repeat indefinitely.

Zero has a special role as a remainder. Once $$r_n=0$$, the next division
is $$0=q\times0+0$$. Every later digit is zero. For example, binary long
division of $$3/8$$ gives remainders $$3,6,4,0$$ and digits `011`.
Thus $$3/8=(0.011)_2$$, with zeros after that. Keep the first digit even
though it is zero: it occupies the half-place.

## Why the generated digits represent the fraction {#error}

A procedure that prints digits should come with a reason those digits have
the right value. Rearrange one step of integer division:

$$
\frac{r_n}{q b^n}
=\frac{d_{n+1}}{b^{n+1}}
+\frac{r_{n+1}}{q b^{n+1}}.
$$

Starting from $$r_0=p$$ and substituting this equality repeatedly gives,
after any positive integer $$n$$ steps,

$$
\frac pq=\sum_{j=1}^{n}\frac{d_j}{b^j}
+\frac{r_n}{q b^n}.
$$

The sum is the value of the first $$n$$ fractional digits. The last term
is the exact part still missing. For example, after two decimal digits of
$$1/7$$, we have $$r_2=2$$ and

$$
\frac17=0.14+\frac{2}{7\times100}.
$$

Because $$0\le r_n<q$$, the difference between the fraction and its
$$n$$-digit truncation is nonnegative and strictly less than $$b^{-n}$$.
With the base fixed, this upper bound tends to zero as $$n$$ grows.
Consequently the successive truncations converge to $$p/q$$. This argument
works at every step, including when a remainder becomes zero; it does not
rely on spotting a repeating pattern in a finite display.

## What the algorithm tells us {#scope}

Long division is a repeatable way to obtain the digits of a nonnegative
rational fraction in a specified integer base. The division equation proves
that every output digit is legal, and the remainder identity proves that the
output represents the original fraction, with an explicit error after every
finite number of steps.

The base conventions are **source-checked** in Bugeaud's equation (4.1).
The recurrence and error calculation are elementary derivations **verified
here**. No new theorem is claimed.
We have used only a repeating example, not a general theory of rational
periods. Whether one value can have another digit expansion is a separate
question; this algorithm has specified which digits to generate.
