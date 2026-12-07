---
layout: "post"
title: "An irrational number with almost all digits zero"
description: "Use factorial positions to prove both irrationality and that the fraction of zero digits tends to one."
lang: "en"
topic_id: "EXA-05"
translation_key: "exa-05"
edition: "rewritten"
permalink: "/exa-05-sparse-irrational/"
order: 210
stage: "foundations"
track: "EXA"
knowledge_status: "verified here — 7 December 2026. Reconstructed the factorial-position control from RQ-08 §2 and checked both claims at fixed base."
prerequisites: ["EXA-01","FND-08"]
math: true
illustration: "sparse-irrational"
theme: "mint"
caption: "The first ones are at positions 1, 2, 6 and 24. The drawing shows the increasing gaps schematically."
sections:
  - id: background
    title: "Build a digit sequence from factorials"
  - id: central-idea
    title: "Write the construction in a fixed base"
  - id: proof
    title: "A repeating tail would bound the gaps"
  - id: worked-example
    title: "Bound the fraction of ones at any cutoff"
  - id: scope
    title: "Irrationality can coexist with strong digit bias"
question: "How many nonzero digits of this expansion are among the first 100, and where does the next one occur?"
answer: "Four, at 1, 2, 6 and 24. The next factorial is 5! = 120, so the next 1 occurs at position 120."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.17 and its proof, printed p. 91 (PDF p. 109), for the eventual periodicity of rational expansions. The factorial estimate is worked out here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=109"
---

## Build a digit sequence from factorials {#background}

An irrational expansion keeps changing forever, but how often must its nonzero digits appear? Consider placing a 1 at positions 1, 2, 6, 24 and 120 after the point, with zeros everywhere else. There are only four ones among the first hundred digits. Later ones become even farther apart.

These positions are factorials. The notation $$j!$$ means the product $$1\cdot2\cdots j$$, so $$3!=6$$ and $$4!=24$$. We will use the growing gaps to build one irrational number whose fraction of zero digits tends to one.

## Write the construction in a fixed base {#central-idea}

Fix an integer base $$b\ge2$$. A 1 at position $$j!$$ contributes $$b^{-j!}$$ to the value. Adding these contributions gives

$$
x_b=\sum_{j=1}^{\infty}b^{-j!}.
$$

These are distinct positions, so each term supplies just one digit. The finite partial sums are bounded by the convergent geometric series over all digit positions, which establishes convergence. There are infinitely many zeros, including when $$b=2$$, so these digits give the canonical expansion. To establish the claimed example, we need to check both the absence of a repeating tail and the limiting fraction of zeros.

## A repeating tail would bound the gaps {#proof}

Every [rational expansion]({{ '/exa-01-rational-nonnormality/' | relative_url }}) eventually repeats. If the repeating tail contains any 1, a 1 at the same place in the cycle returns after each fixed period. In particular, there can be no arbitrarily long string of zeros in that tail. A cycle containing only zeros would give no ones sufficiently far out.

Our construction has infinitely many ones. The gap in positions between successive ones is $$(j+1)!-j!=j\,j!$$, which grows without bound, so the number of intervening zeros grows without bound too. Neither kind of repeating tail fits. Hence $$x_b$$ is irrational.

## Bound the fraction of ones at any cutoff {#worked-example}

For a positive cutoff $$N$$, let $$m$$ be the largest integer with $$m!\le N$$. Exactly $$m$$ of the first $$N$$ digits are ones. Since every factor of $$m!$$ after the first is at least 2, $$m!\ge 2^{m-1}$$, so

$$
0\le\frac{m}{N}\le\frac{m}{m!}\le\frac{m}{2^{m-1}}\longrightarrow 0.
$$

The final bound tends to zero since successive terms have ratio $$(m+1)/(2m)\le3/4$$ for $$m\ge2$$. Also $$m$$ tends to infinity as $$N$$ does. This bounds cutoffs between factorials as well as at factorials.

## Irrationality can coexist with strong digit bias {#scope}

The zero digits have [natural density]({{ '/fnd-08-natural-density/' | relative_url }}) one and the ones have density zero. The normality target for zero in the chosen base is $$1/b$$, so the number is not even simply normal in that base. The rational periodicity fact is **source-checked**, and both conclusions for this series are **verified here**.
