---
layout: "post"
published: true
title: "Wall’s theorem connects normal digits with uniform orbit visits"
description: "Prove that normality in a fixed base is equivalent to uniform distribution of the multiplication-by-base orbit."
lang: "en"
topic_id: "ORB-05"
translation_key: "orb-05"
edition: "rewritten"
permalink: "/orb-05-wall-characterization/"
order: 410
stage: "foundations"
track: "ORB"
knowledge_status: "source-checked — 7 December 2026. Read Maxfield (1953), Theorem 5, and Bugeaud (2012), Theorem 4.14. Reconstructed both directions using the completed count and grid lemmas."
prerequisites: ["ORB-03","ORB-04"]
math: true
illustration: "wall-characterization"
theme: "mint"
caption: "Normal word frequencies give radix-cell frequencies. Fixed-grid approximation extends these to all intervals, and testing radix cells gives the converse."
sections:
  - id: background
    title: "Two ways of watching the same expansion"
  - id: statement
    title: "State the equivalence with its base fixed"
  - id: normal-to-orbit
    title: "From normality to interval frequencies"
  - id: orbit-to-normal
    title: "From interval frequencies to normality"
  - id: example
    title: "A periodic control fails on both sides"
  - id: scope
    title: "The theorem translates a proof obligation"
question: "For a fixed base b, suppose every half-open interval receives the correct limiting share of visits from {bⁿx}, n = 0,1,… . What does this imply for a word w of length k?"
answer: "Use the interval I_w = [a/bᵏ,(a+1)/bᵏ) indexed by w. Its length is b^(−k), and its visit count equals the word occurrence count at every cutoff. Therefore C_w(N)/N tends to b^(−k). Applying this to every fixed word proves normality in base b."
sources:
  - title: "John E. Maxfield (1953), Normal k-tuples, Theorem 5 and its one-dimensional attribution to Wall, printed p. 193/PDF p. 5. Full local paper read at the cited statement."
    url: "https://doi.org/10.2140/pjm.1953.3.189"
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.14 and proof, printed pp. 89–90/PDF pp. 107–108. The inner/outer ordering is reconstructed from set inclusion as recorded in ORB-04."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=107"
---

## Two ways of watching the same expansion {#background}

In base ten, seeing the pair `37` at a given start means that the shifted fractional part lies in $$[0.37,0.38)$$. A normal expansion gives that pair limiting frequency $$1/100$$, exactly the interval's length.

This suggests watching the shifted numbers as points moving through the unit interval. The [exact counting identity]({{ '/orb-03-word-interval-count/' | relative_url }}) handles intervals coming from words. The [grid approximation]({{ '/orb-04-radix-grid-approximation/' | relative_url }}) reaches the remaining intervals.

## State the equivalence with its base fixed {#statement}

Fix an integer base $$b\ge2$$ and a real number $$x$$. Use the canonical expansion of its fractional part. Define the radix orbit $$z_n=\{b^n x\}$$ for $$n=0,1,\ldots$$.

**Wall's characterization** says that $$x$$ is normal in base $$b$$ if and only if this orbit is uniformly distributed modulo one. In the orbit statement, every fixed interval $$[u,v)\subseteq[0,1)$$ must receive a limiting fraction $$v-u$$ of the first $$N$$ points $$z_0,\ldots,z_{N-1}$$.

## From normality to interval frequencies {#normal-to-orbit}

Assume $$x$$ is normal in base $$b$$. Fix a length $$k\ge1$$ and one word $$w$$. Its radix interval $$I_w$$ has length $$b^{-k}$$. The exact identity gives

$$
\#\{0\le n<N:z_n\in I_w\}=C_w(N).
$$

Normality therefore gives the correct limiting visit fraction for this interval. At each fixed level every radix cell corresponds to one word, so every cell has the correct limit.

Apply the grid lemma to any fixed target interval. First choose a sufficiently fine level for a desired tolerance, then hold that finite grid fixed while taking the prefix limit. Its inner and outer cell unions squeeze the target visits. Hence every interval has the correct limiting fraction, proving uniform distribution.

## From interval frequencies to normality {#orbit-to-normal}

Now assume the orbit is uniformly distributed. Fix any positive word length $$k$$ and word $$w$$, with integer index $$a$$. Uniform distribution applies to its cell

$$
I_w=[a/b^k,(a+1)/b^k),
$$

so its visit fraction tends to $$b^{-k}$$. The exact finite identity transfers that limit to $$C_w(N)/N$$. Since this works for every fixed word, it gives normality in base $$b$$.

## A periodic control fails on both sides {#example}

For binary $$x=1/3$$, the digits alternate `01` forever and `00` never appears. The orbit alternates $$1/3,2/3$$ and never enters the `00` interval $$[0,1/4)$$. Both tests thus fail by the same missing visits.

Sources often start the orbit at $$n=1$$. Shifting the start from zero to one removes at most one visit and adds at most one. The absolute count difference is at most one, so dividing by $$N$$ leaves the same limit.

## The theorem translates a proof obligation {#scope}

Both directions concern the same fixed base and prescribed number. The equivalence lets a proof use either word counts or orbit visits. One of those limits still needs to be established independently.

The theorem is **source-checked** in Maxfield and Bugeaud. The assembly and convention checks are **verified here**. The original Wall thesis remains outside the full-text source scope of this post.
