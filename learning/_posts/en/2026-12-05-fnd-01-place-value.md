---
layout: post
published: true
date: 2026-12-05
title: "How can 13 and 1101 mean the same number?"
description: "Read a numeral by its place values, then write the same quantity in decimal and binary."
lang: en
topic_id: FND-01
translation_key: fnd-01
edition: rewritten
permalink: /fnd-01-place-value/
order: 10
stage: foundations
track: FND
knowledge_status: "source-checked — 5 December 2026: fixed-base digit conventions checked in Bugeaud (2012), equation (4.1); worked arithmetic derived here."
prerequisites: []
math: true
illustration: place-value
theme: mint
caption: "The same quantity, five eighths, written using two different sets of place values."
sections:
  - id: background
    title: One quantity, two ways to write it
  - id: central-idea
    title: The base sets the place values
  - id: worked-example
    title: Places smaller than one
  - id: notation
    title: A compact rule for any finite numeral
  - id: scope
    title: What we have established
question: "Read 101.01₂ as a decimal number. Then write 6.5₁₀ in binary. Explain what the zero immediately after the point does."
answer: "101.01₂ = 1×4 + 0×2 + 1×1 + 0×(1/2) + 1×(1/4) = 5.25₁₀. Also 6.5 = 4 + 2 + 1/2, so 6.5₁₀ = 110.1₂. In 101.01₂ the zero keeps the half-place empty; deleting it gives 101.1₂ = 5.5₁₀, a different value."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, chapter 4 opening, equation (4.1), printed p. 78 (PDF p. 96). Full local PDF consulted on 5 December 2026 for integer bases, the digit alphabet and fractional place values; examples and finite-sum explanation derived here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## One quantity, two ways to write it {#background}

Thirteen objects stay thirteen objects however we label them. Yet a computer
can write that quantity as `1101`, where we would usually write `13`.
What makes these two strings stand for the same number?

Start with something familiar. In decimal, the `1` in `13` means one ten,
and the `3` means three ones:

$$
13 = 1\times 10 + 3\times 1.
$$

The digit tells us how many units of a given size we have. Its **position**
tells us the size of those units. That is the idea of positional notation.
We need only addition, multiplication and fractions to follow it.

## The base sets the place values {#central-idea}

Decimal uses **base ten**. Moving one place to the left multiplies the place
value by ten: ones, tens, hundreds, and so on. Base two, also called
**binary**, follows the same rule with two in place of ten: ones, twos,
fours, eights.

| Position, reading from the right | Decimal place value | Binary place value |
|---|---|---|
| First | 1 | 1 |
| Second | 10 | 2 |
| Third | 100 | 4 |
| Fourth | 1000 | 8 |

So the binary string `1101` means one eight, one four, no twos, and one one:

$$
(1101)_2 = 8+4+0+1 = 13.
$$

The small subscript names the base. We can write the equality more explicitly
as $$(1101)_2=(13)_{10}$$. A numeral without a base label in this article is
decimal. The subscript is a label, not a multiplier.

To describe other bases, let $$b$$ be a **fixed integer with $$b\ge2$$**.
Its digit values are the integers from $$0$$ through $$b-1$$. Base two
therefore permits only `0` and `1`; base five permits `0`, `1`, `2`, `3`,
and `4`. The string `102` is not a valid binary numeral because `2` is not
a binary digit.

Why stop at $$b-1$$? Once a place contains $$b$$ units, they make one unit
of the next place. In binary, two ones are written $$(10)_2$$: one two
and zero ones. In base five, five ones are written $$(10)_5$$. Thus `10`
always means one base-sized group, whose size depends on the base.

We keep the base fixed while reading any one numeral. Comparing two labelled
numerals does not change the value of the quantity they represent.

## Places smaller than one {#worked-example}

The point separates whole units from fractions of a unit. In base ten,
moving right across the point gives tenths, hundredths, thousandths.
In base two it gives halves, quarters, eighths. Each step right divides
the place value by the base.

For instance, five eighths has a familiar decimal form:

$$
\begin{aligned}
(0.625)_{10}
&=\frac6{10}+\frac2{100}+\frac5{1000}\\
&=\frac{625}{1000}=\frac58.
\end{aligned}
$$

In binary, use the places $$1/2$$, $$1/4$$, $$1/8$$. Five eighths is
four eighths plus one eighth, so we fill the half-place and the eighth-place:

$$
(0.101)_2=\frac12+\frac0{4}+\frac18=\frac58.
$$

This proves $$(0.625)_{10}=(0.101)_2$$ by evaluating both strings. It does
not rely on the two strings looking alike.

The zero in the middle matters. Without it, $$(0.11)_2$$ would mean
$$1/2+1/4=3/4$$. A zero contributes nothing to the sum, but keeps other
digits in their intended places. Appending a zero at the right-hand end
of the fractional part does preserve the value: $$(0.1010)_2=(0.101)_2$$.

Whole and fractional places also fit together:

$$
(1101.101)_2=13+\frac58=13.625.
$$

## A compact rule for any finite numeral {#notation}

Powers let us name the place values without listing them all. The notation
$$b^i$$ means $$i$$ factors of $$b$$ when $$i$$ is a positive integer,
and $$b^0=1$$. Negative powers mean reciprocals: $$b^{-j}=1/b^j$$.

Give the whole-number digits names $$a_m,\ldots,a_0$$, with $$a_0$$ in
the ones-place. Name the fractional digits $$d_1,\ldots,d_r$$, starting
immediately after the point. Here $$m\ge0$$ and $$r\ge1$$ are integers,
and every digit is between $$0$$ and $$b-1$$. The value $$x$$ of the numeral

$$
(a_m\cdots a_0.d_1\cdots d_r)_b
$$

is given by

$$
x=\sum_{i=0}^{m}a_i b^i+\sum_{j=1}^{r}\frac{d_j}{b^j}.
$$

The symbol $$\sum$$ means “add the indicated terms.” The first sum adds
the whole-number contributions; the second adds the fractional ones.
For an integer with no fractional part, omit the point and the second sum.
For a number smaller than one, the whole-number part can be the single
digit zero.

This rule is just the place-value calculation we already used. For `1101.101`
in base two, $$m=3$$ and $$r=3$$. It assigns the weights
$$8,4,2,1$$ before the point and $$1/2,1/4,1/8$$ after it.

## What we have established {#scope}

We can now read a valid finite numeral in any specified integer base:
multiply each digit by its place value and add. Two such numerals represent
the same number exactly when these sums agree.

The fixed-base conventions are standard and were **source-checked** in
Bugeaud's equation (4.1). The worked equalities above were **verified here**
by exact fraction arithmetic; they are elementary explanations, with no
novelty claim. This post handles nonnegative values written with finitely
many fractional digits. Finding digits systematically, treating infinite
expansions, and resolving two different expansions in one base need further
work. They have their own topics in this series.

For now, keep the distinction between a quantity and its digit string in
view. Any later question about digits must specify the base in which those
digits are read.
