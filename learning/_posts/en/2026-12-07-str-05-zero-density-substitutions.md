---
layout: "post"
published: true
title: "Zero-density substitutions preserve normality"
description: "Infinitely many edited digits are harmless when their share tends to zero, because each fixed word sees only a vanishing share of affected windows."
lang: "en"
topic_id: "STR-05"
translation_key: "str-05"
edition: "rewritten"
permalink: "/str-05-zero-density-substitutions/"
order: 620
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: aligned-substitution proof including shifted-density limit and examples. Source-checked: Szüsz–Volkmann (1994), §0.9 p. 401, local scan PDF p. 4. Local T08 proof record read; no new formal build."
prerequisites: ["STR-04","FND-08"]
math: true
illustration: "zero-density-substitutions"
theme: "mint"
caption: "Edits at square positions become less frequent. The illustration is a schematic finite segment; the proof uses the bound E(L) ≤ floor(sqrt(L)) for all L."
sections:
  - id: motivation
    title: "Infinitely many edits can still be sparse"
  - id: density
    title: "Measure the actual disagreements"
  - id: shift
    title: "Move the density bound to the window cutoff"
  - id: transfer
    title: "Every fixed word keeps its limiting frequency"
  - id: examples
    title: "What the hypothesis allows and excludes"
question: "If all substituted positions are perfect squares, bound the frequency error for a fixed word of length five among N starts."
answer: "At most 5 floor(sqrt(N+5))/N, which tends to zero. This bounds actual substitutions by the number of allowed square positions, even when some replacements leave the original digit unchanged."
sources:
  - title: "Szüsz & Volkmann (1994), §0.9, printed p. 401 (local PDF p. 4); the proof here covers substitutions at fixed coordinates"
    url: "https://doi.org/10.1515/form.1994.6.399"
---

## Infinitely many edits can still be sparse {#motivation}

Start with a normal binary stream. At positions $$1,4,9,16,\ldots$$, replace the digit by zero. There are infinitely many possible changes, so the finite-edit theorem cannot supply one fixed total number of edits.

But among the first $$L$$ digits there are only $$\lfloor\sqrt L\rfloor$$ square positions. Their proportion tends to zero. Could that be enough to preserve every word frequency?

It is. The finite window bound tells us how to convert the number of edited coordinates into the number of potentially disturbed starts. The remaining step is to show that this error vanishes after normalization.

## Measure the actual disagreements {#density}

Fix base $$b\ge2$$ and two streams $$x,y$$ over its digits. Let
$$
E(L)=\#\{1\le j\le L:x_j\ne y_j\}.
$$
Assume the disagreement positions have **density zero**:
$$
\frac{E(L)}L\longrightarrow0\qquad(L\to\infty).
$$
This is a limit over every sufficiently large cutoff, not merely a selected sequence of cutoffs.

The set may be finite or infinite. The replacement rule need not be random or computable and may depend on the original digits. What matters is that the actual disagreements satisfy the displayed limit. Positions remain aligned: there are no insertions or deletions.

## Move the density bound to the window cutoff {#shift}

Fix a word $$w$$ of positive length $$k$$. By the previous post, counts at the first $$N$$ starts obey
$$
|C_y(w,N)-C_x(w,N)|\le kE(N+k).
$$
We need $$E(N+k)/N\to0$$, whereas the density hypothesis initially divides by its own cutoff.

The identity
$$
\frac{E(N+k)}N
=\frac{E(N+k)}{N+k}\frac{N+k}N
$$
resolves this. With $$k$$ fixed, the first factor tends to zero and the second tends to one.

For an explicit eventual bound, given $$\varepsilon>0$$, density zero gives $$E(L)/L\le\varepsilon/(2k)$$ for every sufficiently large $$L$$. Once $$N$$ is also at least $$k$$,
$$
\frac{kE(N+k)}N
\le \frac{\varepsilon}{2}\frac{N+k}N
\le\varepsilon.
$$
The threshold may depend on the word length and the edit set. No common threshold for growing word lengths has been assumed.

## Every fixed word keeps its limiting frequency {#transfer}

Divide the count bound by $$N\ge1$$. Its right side tends to zero, so the two word frequencies have the same limit whenever either converges.

If $$x$$ is normal, its limit for $$w$$ is $$b^{-k}$$. Thus $$y$$ has that limit too. Applying the argument separately to each fixed length and word proves normality of $$y$$. Since the disagreement set is symmetric, the converse holds as well:
$$
x\text{ is normal in base }b
\quad\Longleftrightarrow\quad
y\text{ is normal in base }b.
$$

The theorem supplies a two-way preservation statement, not an independent normality criterion for an arbitrary input stream.

## What the hypothesis allows and excludes {#examples}

For the square-position example,
$$
E(L)\le\lfloor\sqrt L\rfloor,\qquad
\frac{kE(N+k)}N\le\frac{k\sqrt{N+k}}N\longrightarrow0.
$$
So even adversarial choices of replacement digits at those positions preserve the normality of a known normal input.

In contrast, replace every binary digit equal to one by zero. A normal binary stream has one-density $$1/2$$, so this changes a positive-density set and produces the all-zero stream. The hypothesis fails exactly where the conclusion fails in this example.

Density zero is a sufficient condition, not a necessary one: complementing every digit of a normal binary stream changes every coordinate but still preserves normality, because each output word corresponds to the complementary input word. That is a different proof mechanism.

For a real-number expansion, the normality just proved rules out eventually zero or eventually $$b-1$$ tails. Thus the output stream is canonical and represents a normal real in the fixed base. The source states a broader edit relation; the full proof here concerns only substitutions at unchanged coordinates. Sparse insertions shift positions and require their own theorem.
