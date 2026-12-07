---
layout: "post"
published: true
title: "Normality is equivalent in a base and each positive integer power"
description: "Prove the base-power theorem while keeping the aligned phases and full orbit recombination explicit."
lang: "en"
topic_id: "BAS-03"
translation_key: "bas-03"
edition: "rewritten"
permalink: "/bas-03-power-base-normality/"
order: 500
stage: "foundations"
track: "BAS"
knowledge_status: "source-checked — 7 December 2026. Read Schmidt Theorem 1(A) and the related Maxfield criteria, and reconstructed the fixed-power equivalence from the completed phase and orbit lemmas."
prerequisites: ["BAS-02","ORB-05"]
math: true
illustration: "power-base-normality"
theme: "mint"
caption: "The full base-b orbit splits into m phases. In the reverse direction each phase comes from the base-bᵐ orbit by an integer multiplication modulo one."
sections:
  - id: background
    title: "Grouping digits leaves a frequency question"
  - id: forward
    title: "Translate a grouped word into a longer ordinary word"
  - id: reverse-setup
    title: "Start the reverse direction from the radix orbit"
  - id: preimages
    title: "Compute the interval preimage"
  - id: recombine
    title: "Put every ordinary orbit index back"
  - id: scope
    title: "Keep the exponent fixed during every limit"
question: "If a number is normal in base 8, which direction of the theorem proves binary normality? What is the relevant power?"
answer: "Write 8 = 2³ and use the direction from normality in bᵐ to normality in b, with b = 2 and m = 3. Its three binary orbit phases are obtained from the base-eight orbit by multiplication by 1, 2 and 4 modulo one."
sources:
  - title: "John E. Maxfield (1953), Normal k-tuples, Corollary 2 and Theorem 3, printed p. 190/PDF p. 2. The corollary gives downward power-base transfer; Theorem 3 gives the all-powers simple-normality criterion. The fixed-power equivalence is checked in Schmidt Theorem 1(A)."
    url: "https://doi.org/10.2140/pjm.1953.3.189"
  - title: "Wolfgang M. Schmidt (1960), On normal numbers, Theorem 1(A), printed pp. 661–662. Full local paper read for the common-power normality statement. The proof here follows the completed alignment and orbit tools."
    url: "https://doi.org/10.2140/pjm.1960.10.661"
---

## Grouping digits leaves a frequency question {#background}

Binary groups of three digits are single digits in base eight. Their values describe the same number, but grouped words use only selected binary starts. The [phase theorem]({{ '/bas-02-aligned-phases/' | relative_url }}) now gives the missing information at those starts.

We will show that for every integer $$b\ge2$$ and fixed integer $$m\ge1$$, a number is normal in base $$b$$ exactly when it is normal in base $$B=b^m$$.

## Translate a grouped word into a longer ordinary word {#forward}

Assume $$x$$ is normal in base $$b$$. A word $$W$$ of length $$\ell\ge1$$ in base $$B$$ expands into one base-$$b$$ word $$w$$ of length $$L=m\ell$$. The grouping identity preserves its leading zeros.

The first $$N$$ grouped starts correspond to ordinary starts $$1,m+1,2m+1,\ldots,(N-1)m+1$$. These starts are not all the starts for $$w$$. Split them according to their residue modulo $$L$$. There are exactly $$\ell$$ such phases, with offsets $$0,m,\ldots,(\ell-1)m$$ in zero-based indexing.

The phase theorem gives frequency $$b^{-L}=B^{-\ell}$$ within each of those lists. Among the first $$N$$ grouped starts each list has $$N/\ell+O(1)$$ members. Their finite weighted average therefore has the same limit $$B^{-\ell}$$. This is the required frequency for $$W$$. Every fixed grouped word satisfies it, proving base-$$B$$ normality. Here $$O(1)$$ means a bounded rounding error; each list's size differs from $$N/\ell$$ by at most one.

## Start the reverse direction from the radix orbit {#reverse-setup}

Assume instead that $$x$$ is normal in base $$B$$. By [Wall's theorem]({{ '/orb-05-wall-characterization/' | relative_url }}), the sequence $$y_j=\{B^jx\}$$, $$j\ge0$$, is uniformly distributed.

For each $$r=0,\ldots,m-1$$ the corresponding base-$$b$$ orbit phase is $$\{b^r y_j\}=\{b^{mj+r}x\}$$. We need to show that multiplying a uniformly distributed sequence by the positive integer $$q=b^r$$ modulo one preserves uniform distribution.

## Compute the interval preimage {#preimages}

For a fixed interval $$I=[u,v)\subseteq[0,1)$$, the points $$y$$ with $$\{qy\}\in I$$ are precisely the disjoint union

$$
\bigcup_{a=0}^{q-1}\left[\frac{a+u}{q},\frac{a+v}{q}\right).
$$

Each piece has length $$(v-u)/q$$. The total length is $$v-u$$. Uniform distribution of $$y_j$$ and addition of these finitely many interval frequencies prove uniform distribution of $$\{qy_j\}$$. Thus all $$m$$ base-$$b$$ phases have the right interval limits.

## Put every ordinary orbit index back {#recombine}

Among the first $$N$$ nonnegative orbit indices, each residue modulo $$m$$ has $$N/m+O(1)$$ indices. Recombine their interval counts with weights equal to these sizes divided by $$N$$. Each weight tends to $$1/m$$ and each phase frequency tends to the interval length. The full orbit is uniformly distributed.

Wall's theorem now gives base-$$b$$ normality. The case $$m=1$$ simply leaves the base unchanged.

## Keep the exponent fixed during every limit {#scope}

The theorem concerns one fixed positive power and the same real number. It does not supply a convergence rate uniform over growing exponents or word lengths. Both directions use finite lists after their parameters have been chosen.

The equivalence is **source-checked** in Maxfield and Schmidt. The explicit aligned-phase proof and interval-preimage reconstruction are **verified here**.
