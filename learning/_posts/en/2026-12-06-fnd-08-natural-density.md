---
layout: post
published: true
date: 2026-12-06
title: "Can infinitely many positions occupy a proportion of zero?"
description: "Count positions up to N to define natural density, then compare a finite set, the squares and the even positions."
lang: en
topic_id: FND-08
translation_key: fnd-08
edition: rewritten
permalink: /fnd-08-natural-density/
order: 80
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: zero-density terminology inspected in Szüsz–Volkmann (1994), §0.9; the ratio definition and finite, square and even-position examples are explained and proved here."
prerequisites: [FND-07]
math: true
illustration: natural-density
theme: mint
caption: "The marked positive square positions 1, 4, 9 and 16 become a shrinking proportion of the positions inspected; the text proves this for every cutoff."
sections:
  - id: background
    title: A finite list is not the only sparse possibility
  - id: central-idea
    title: Count a fixed set of positions
  - id: worked-example
    title: Infinitely many squares, density zero
  - id: comparison
    title: Even positions have positive density
  - id: scope
    title: Zero proportion does not mean a last position
question: "Among the first 50 positive positions, how many are squares and what proportion do they occupy? Give a sufficient N₀ such that this proportion is below 0.01 for every N ≥ N₀."
answer: "There are seven squares: 1, 4, 9, 16, 25, 36, 49. Their proportion is 7/50. At every positive cutoff the square proportion is at most 1/√N. Choosing N₀ = 10001 makes 1/√N < 1/100 for every N ≥ N₀, so the required strict bound holds."
sources:
  - title: "P. Szüsz and B. Volkmann (1994), A combinatorial method for constructing normal numbers, Forum Mathematicum 6, 399–414, §0.9, printed p. 401 (local PDF p. 4). Existing full scan inspected visually on 6 December 2026 for the use of zero-density index sets. The ratio definition and examples here are supplied explicitly; no digit-edit preservation theorem is used."
    url: "https://doi.org/10.1515/form.1994.6.399"
  - title: "Yann Bugeaud (2012), Definition 4.1, printed p. 78 (PDF p. 96): the count/prefix-length interpretation for digit positions, read in the existing local full text."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## A finite list is not the only sparse possibility {#background}

Mark positions two, five and one thousand on an endless row of positions.
There are only three marks, so their proportion becomes small as we inspect
more of the row. Now mark every positive square: one, four, nine, sixteen,
and so on. There is no last mark. Could their proportion still tend to zero?

The [frequency article]({{ '/fnd-07-limiting-frequency/' | relative_url }})
counted appearances of a digit. We can use the same count-and-divide idea
for any fixed set of positions, whether or not it comes from digits.

## Count a fixed set of positions {#central-idea}

Let $$A$$ be a fixed subset of the positive integers $$\{1,2,3,\ldots\}$$.
For an integer $$N\ge1$$, define

$$
A(N)=\#\bigl(A\cap\{1,\ldots,N\}\bigr).
$$

The intersection keeps positions that belong both to $$A$$ and to the
first $$N$$ positions; $$\#$$ counts them. The **natural density** of
$$A$$ is the limit

$$
\delta(A)=\lim_{N\to\infty}\frac{A(N)}N,
$$

when it exists. The set $$A$$ stays fixed while $$N$$ grows. Density
zero means that for every tolerance $$\varepsilon>0$$, all sufficiently
large positive cutoffs have $$A(N)/N<\varepsilon$$. It does not mean
that the numerator eventually becomes zero.

If $$A$$ has finitely many elements, say $$M$$ of them, then
$$0\le A(N)/N\le M/N$$ for every positive $$N$$. Since $$M$$ is fixed,
the upper bound tends to zero. Thus every finite set has density zero,
including the empty set. The three marked positions from the opening
have density zero regardless of how far apart they lie.

## Infinitely many squares, density zero {#worked-example}

Now take $$A=\{1,4,9,16,\ldots\}$$. A square $$m^2$$ is at most $$N$$
exactly when its positive index $$m$$ is at most $$\sqrt N$$. Therefore

$$
A(N)=\lfloor\sqrt N\rfloor.
$$

Here $$\sqrt N$$ is the nonnegative square root, and floor rounds down
to the greatest integer not exceeding it. At $$N=100$$ we have ten
squares, proportion $$1/10$$; at $$N=10000$$ we have one hundred,
proportion $$1/100$$. These examples suggest the trend. The proof
must include all intervening cutoffs:

$$
0\le\frac{A(N)}N\le\frac{\sqrt N}{N}=\frac1{\sqrt N}.
$$

Given any $$\varepsilon>0$$, choose an integer
$$N_0>1/\varepsilon^2$$. Every $$N\ge N_0$$ then satisfies
$$1/\sqrt N<\varepsilon$$. This proves density zero at all sufficiently
large cutoffs, not only at square cutoffs.

The set is nevertheless infinite: for every positive integer $$m$$,
the larger square $$(m+1)^2$$ is another member. Infinitude concerns
whether the list stops; density concerns its proportion among all
positions up to the cutoff. These are different properties.

## Even positions have positive density {#comparison}

For comparison let $$E=\{2,4,6,8,\ldots\}$$. The number of even
positions up to $$N$$ is $$E(N)=\lfloor N/2\rfloor$$. Consequently

$$
0\le\frac12-\frac{E(N)}N<\frac1N.
$$

The right-hand side tends to zero, proving $$\delta(E)=1/2$$.
Both the squares and the even positions are infinite, but their natural
densities differ. Counting infinitely many selected positions does not
by itself determine a positive share.

## Zero proportion does not mean a last position {#scope}

We defined natural density and proved a one-way implication: finite
sets have density zero. The squares disprove its converse. The even
positions show a simple positive-density control. A density is defined
only when the indicated limit exists; none of this assumes that every
set has one.

The source-checked use of zero-density index sets is recorded in
Szüsz–Volkmann's §0.9. The definitions and elementary counting arguments
are written out and **verified here**. No claim from that paper about
editing digits is needed in this article. An abstract set of positions
has no base parameter; if a set is defined as the positions of a
particular digit, first fix the base and its digit stream. Density
alone is not a normality theorem.
