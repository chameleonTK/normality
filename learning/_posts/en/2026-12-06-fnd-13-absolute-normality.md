---
layout: post
published: true
date: 2026-12-06
title: "What does normal in every base mean?"
description: "Absolute normality asks the same real number to satisfy the full word-frequency condition in every integer base."
lang: en
topic_id: FND-13
translation_key: fnd-13
edition: rewritten
permalink: /fnd-13-absolute-normality/
order: 130
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: absolute-normality definition read in Borel (1909), §13, p. 261, and Bugeaud (2012), Definition 5.1, p. 102; rational examples and logical scope verified here."
prerequisites: [FND-11]
math: true
illustration: absolute-normality
theme: mint
caption: "The same value x has a separate expansion in each base. Absolute normality requires the full word-frequency condition in every row, continuing through all integer bases."
sections:
  - id: background
    title: Keep the value, change the base
  - id: central-idea
    title: Add a quantifier over integer bases
  - id: worked-example
    title: One third in bases two and three
  - id: scope
    title: What an all-base claim must establish
question: "Does proving full normality in bases 2, 3 and 10 by itself finish an absolute-normality proof? How many bases are covered by the assertion 'normal in every integer base from 2 through 100'?"
answer: "The three specified bases satisfy three obligations, but the definition requires all integer bases at least 2. A proof needs an argument covering every remaining base as well, perhaps through a separately justified transfer theorem. Bases 2 through 100 comprise 99 bases, still a finite subset of the infinitely many required bases. No claim that such transfer is impossible is being made."
sources:
  - title: "Émile Borel (1909), Les probabilités dénombrables et leurs applications arithmétiques, §13, printed p. 261 (local PDF p. 15). Existing complete local scan rendered/read on 6 December 2026 for the all-base definition; the probability-one statement and historical construction discussion are not used here."
    url: "https://doi.org/10.1007/BF03019651"
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Definition 5.1, printed p. 102 (PDF p. 120). Existing full local text read for the explicit integer-base restriction b ≥ 2."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=120"
---

## Keep the value, change the base {#background}

The fraction one third is `0.3333…` in decimal but `0.010101…` in
binary. Changing the base changes its digit string, while the point
on the number line stays the same. A claim about digit frequencies
must therefore name the base.

The [normality article]({{ '/fnd-11-normality/' | relative_url }})
fixed one base and required the correct limiting frequencies for
every finite word. Absolute normality adds another requirement:
the same real value must pass that condition in every integer base.

## Add a quantifier over integer bases {#central-idea}

A real number $$x$$ is **absolutely normal** if it is normal in
every integer base $$b\ge2$$. For each base, use its own canonical
fractional expansion and its own digit alphabet $$\{0,\ldots,b-1\}$$.
This is not a demand that the digit strings look the same across bases.

Let $$C_{b,w,x}(N)$$ count the overlapping occurrences of word $$w$$
among the first $$N$$ starts in the base-$$b$$ fractional digits of
$$x$$. A length-$$k$$ window may extend beyond position $$N$$.
In full, absolute normality requires

$$
\frac{C_{b,w,x}(N)}N\longrightarrow b^{-k}
$$

for every integer $$b\ge2$$, every positive integer $$k$$ and
every length-$$k$$ word in that base. Choose $$b,k,w$$ first,
then let the positive integer cutoff $$N$$ tend to infinity.
The thresholds may depend on the base, word, value $$x$$ and tolerance.
No single uniform rate over all bases is included in this definition.

For example, the binary word `01` has target $$1/4$$, the ternary
word `01` has target $$1/9$$, and the decimal word `01` has target
$$1/100$$. Each is a different frequency requirement on a different
expansion of the same value.

## One third in bases two and three {#worked-example}

Use $$x=1/3$$ as a control that makes both expansions explicit.
In binary,

$$
(0.010101\ldots)_2
=\sum_{m=1}^{\infty}2^{-2m}
=\frac{1/4}{1-1/4}=\frac13.
$$

For completeness, the first $$M$$ terms sum to
$$\frac13(1-4^{-M})$$, whose limit is $$1/3$$. This justifies
the infinite geometric sum. The binary expansion is simply normal,
but it omits `00` at every start, so it is not normal in base two.

In base three,

$$
\frac13=(0.1000\ldots)_3.
$$

The canonical expansion has just one nonzero digit. Its zero
proportion is $$(N-1)/N$$ for every $$N\ge1$$, tending to one
instead of the required $$1/3$$. It fails even simple normality
in this base. Its alternative expansion `0.02222…₃` has the same
value, but the canonical convention selects the zero tail.

Thus the same value can have different single-digit behavior in
different bases. This example fails full normality in both bases;
it is not a claimed example of a number normal in one base and
nonnormal in another. Failure in base two alone already excludes
absolute normality.

## What an all-base claim must establish {#scope}

Absolute normality implies normality in any chosen base directly
from the definition. Knowing a result in selected bases alone does
not supply the missing cases without a further justified argument.
Transfer theorems can relate some bases, but they have their own
hypotheses and proofs; none is assumed in this introductory post.

Likewise, constructing a different base-$$b$$ value for each choice
of $$b$$ is a different assertion from constructing **one value**
that works in all bases. The object $$x$$ in the definition is fixed
throughout the base choices.

The definition is **source-checked** in Borel and Bugeaud; the
geometric calculation and failure controls are **verified here**.
We have not proved existence, constructed an absolutely normal
number or applied a probability-one theorem to a named constant.
Those require further arguments beyond specifying the property.
