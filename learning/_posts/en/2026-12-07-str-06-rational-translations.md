---
layout: "post"
published: true
title: "Adding a rational number preserves normality"
description: "A rational addend has an eventually periodic radix orbit; each periodic phase is a rotated equidistributed sequence."
lang: "en"
topic_id: "STR-06"
translation_key: "str-06"
edition: "rewritten"
permalink: "/str-06-rational-translations/"
order: 630
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: rational-translation reconstruction and periodic-phase examples. Source-checked: Aistleitner (2011), Theorem 1, author version p. 3, includes rational addends. Bailey–Crandall Theorem 2.4 concerns scaling, not this addition statement."
prerequisites: ["ORB-05","BAS-03"]
math: true
illustration: "rational-translations"
theme: "mint"
caption: "In base two, the orbit of 1/3 alternates between 1/3 and 2/3. Treat the two rotated phases separately, then recombine them."
sections:
  - id: background
    title: "Addition is not a finite digit repair"
  - id: rational
    title: "Find the periodic part of the addend"
  - id: phases
    title: "Why the original orbit is uniform in each phase"
  - id: rotation
    title: "Rotate, then put the phases back together"
  - id: example
    title: "A genuinely two-phase example"
question: "In base ten, what happens to the fractional parts of 10ⁿ/6? Does the proof require the denominator to be coprime to ten?"
answer: "The value is 1/6 at n=0 and 2/3 for every n≥1. There is a one-term transient followed by a constant phase. Coprimality is unnecessary because eventual periodicity, rather than periodicity from the first term, suffices."
sources:
  - title: "Aistleitner (2011), On modifying normal numbers, Theorem 1, author version p. 3; rational special case"
    url: "https://www.math.tugraz.at/~aistleitner/Publications/Modified_normal_numbers_revised_2.pdf"
---

## Addition is not a finite digit repair {#background}

Adding $$1/3$$ in decimal does not merely change three digits. Carries can propagate, and infinitely many output digits may differ from the input. The substitution theorems therefore do not prove preservation of normality under this operation.

Instead, use the radix orbit. By Wall's theorem, a real $$x$$ is normal in fixed integer base $$b\ge2$$ exactly when $$\{b^n x\}$$ is equidistributed in $$[0,1)$$.

For the sum, the relevant orbit is
$$
\{b^n(x+q)\}=\{b^n x+b^n q\}.
$$
When $$q$$ is rational, the second term has a finite periodic structure. We will exploit that structure, rather than compare digits through carries.

## Find the periodic part of the addend {#rational}

Write the fixed rational as $$q=a/d$$ with integers $$a$$ and $$d\ge1$$. The residues
$$
r_n\equiv a b^n\pmod d,\qquad 0\le r_n<d,
$$
obey $$r_{n+1}\equiv b r_n\pmod d$$. There are only $$d$$ possible residues, and each determines the next one. Once a residue repeats, the subsequent path repeats.

Consequently there are integers $$u\ge0,t\ge1$$ such that $$\{b^n q\}$$ has period $$t$$ for $$n\ge u$$. This includes negative $$a$$ by the same nonnegative residue convention. It does not require $$b$$ to be invertible modulo $$d$$.

For each $$r=0,\ldots,t-1$$, let $$c_r=\{b^{u+r}q\}$$. Then the addend's orbit is constant along the phase $$n=u+r+tj$$.

## Why the original orbit is uniform in each phase {#phases}

Assume $$x$$ is normal in base $$b$$. Set $$B=b^t$$. The power-base theorem gives normality in base $$B$$, so Wall's theorem gives equidistribution of $$\{B^j x\}$$.

For phase $$r$$,
$$
b^{u+r+tj}x=b^{u+r}B^j x.
$$
Multiplying an equidistributed sequence modulo one by a positive integer $$m$$ preserves equidistribution. Indeed, the preimage of $$[\alpha,\beta)$$ under $$z\mapsto\{mz\}$$ is the disjoint union
$$
\bigcup_{\ell=0}^{m-1}
\left[\frac{\ell+\alpha}{m},\frac{\ell+\beta}{m}\right),
$$
whose total length is $$\beta-\alpha$$. Apply this with $$m=b^{u+r}$$.

Thus the original orbit is equidistributed within every phase used here. We have justified this step using full normality and power-base equivalence; equidistribution of an arbitrary sequence alone would not guarantee equidistribution of its subsequences.

## Rotate, then put the phases back together {#rotation}

On phase $$r$$, the orbit of $$x+q$$ is obtained by adding the constant $$c_r$$ modulo one to the phase orbit of $$x$$. A fixed rotation preserves equidistribution: the preimage of an interval is one interval or two intervals crossing zero, with the same total length.

Therefore every phase of $$\{b^n(x+q)\}$$ has the correct interval frequencies. Among the first $$N$$ indices, each phase contributes $$N/t+O(1)$$ terms; the discarded initial segment has at most $$u$$ terms. Summing the finitely many phase counts and dividing by $$N$$ gives the correct frequency for every interval over all prefixes.

Wall's theorem now proves normality of $$x+q$$ in base $$b$$. Apply the same argument to the rational $$-q$$ for the reverse implication:
$$
x\text{ normal in base }b
\quad\Longleftrightarrow\quad
x+q\text{ normal in base }b.
$$

## A genuinely two-phase example {#example}

In base two with $$q=1/3$$, the residues alternate between $$1$$ and $$2$$ modulo three. The even phase adds $$1/3$$ and the odd phase adds $$2/3$$. Each phase is equidistributed by the base-four argument; rotating either phase keeps it equidistributed, and their equal asymptotic weights recover the full orbit.

If $$q$$ is an integer, its fractional orbit is zero and no rotation is needed. If the denominator shares factors with the base, only the possible transient changes, as in the checkpoint.

The rational-addend theorem is **source-checked** as a special case of Aistleitner's stronger result; the periodic-phase proof is **verified here**. It makes no claim for arbitrary irrational addends. For example, choosing the addend $$-x$$ would produce zero. Normality is transferred from a known input, not inferred from finite digit data.
