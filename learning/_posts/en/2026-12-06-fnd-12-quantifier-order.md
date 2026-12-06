---
layout: post
published: true
date: 2026-12-06
title: "Which choices come before the limit?"
description: "Fix a word, choose a tolerance, then find one threshold that controls every later cutoff. Track which choices that threshold may depend on."
lang: en
topic_id: FND-12
translation_key: fnd-12
edition: rewritten
permalink: /fnd-12-quantifier-order/
order: 120
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: fixed-length block-frequency condition read in Bugeaud Theorem 4.5; threshold unpacking, finite-family argument and abstract diagonal control derived here."
prerequisites: [FND-11]
math: true
illustration: quantifier-order
theme: mint
caption: "Choose k and w, then a tolerance, then a threshold N₀. That chosen threshold must work for every N ≥ N₀."
sections:
  - id: background
    title: A different word may need a different threshold
  - id: central-idea
    title: Read the definition in order
  - id: worked-example
    title: Turn a bound into a threshold
  - id: finite-family
    title: Handle a finite family together
  - id: diagonal
    title: Changing the length needs its own justification
  - id: scope
    title: Keep the promise attached to its inputs
question: "Suppose a proved error bound is e_w(N) ≤ 2ᵏ/N for every positive N, where w has fixed length k. For k = 3 and tolerance 0.01, give a sufficient threshold. If two other chosen words have thresholds 120 and 600, give one threshold for all three words."
answer: "For k = 3 the bound is 8/N. Choose N₀ = 801, since N ≥ 801 gives 8/N ≤ 8/801 < 0.01. The maximum of 801, 120 and 600 is 801, so that same threshold works for this finite family. It does not give a rate for arbitrarily growing lengths."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100). Existing full local text read on 6 December 2026: each fixed positive block length and word precedes the N→∞ frequency limit. The quantified explanation and examples here are elementary derivations."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## A different word may need a different threshold {#background}

Suppose a proof says that the frequency of `0` is eventually close to
its target. Does the same starting length automatically work for
`000000`? The [normality definition]({{ '/fnd-11-normality/' | relative_url }})
requires both limits, but their thresholds need not be supplied by the
same estimate. To use the definition correctly, we must read its
choices in order.

This is a question about the logical form of the condition, before
any particular number's normality has been proved.

## Read the definition in order {#central-idea}

Fix an integer base $$b\ge2$$ and the digit stream being studied.
For a word $$w$$ of length $$k\ge1$$, let $$C_w(N)$$ count its
overlapping matches at the first $$N$$ starting positions. Define
its nonnegative frequency error by

$$
e_w(N)=\left|\frac{C_w(N)}N-b^{-k}\right|,
\qquad N\ge1.
$$

Normality says, in order:

1. Choose any positive integer length $$k$$.
2. Choose any word $$w$$ of that length in the fixed base.
3. Choose any tolerance $$\varepsilon>0$$.
4. Find a positive integer $$N_0$$.
5. Verify $$e_w(N)<\varepsilon$$ for **every** integer $$N\ge N_0$$.

The threshold may depend on $$b$$, the stream, $$k$$, $$w$$ and
$$\varepsilon$$. It must not be chosen again for each later cutoff.
We often leave these dependencies out of the notation, but they remain
part of the statement. The base and word do not grow while their
particular limit is being taken.

The word “every” in the last step matters. A proof that works only
at selected cutoffs has not yet supplied this condition; it must also
control the intervening lengths.

## Turn a bound into a threshold {#worked-example}

Suppose an independent counting argument has proved

$$
e_w(N)\le\frac{K_w}{\sqrt N}
\qquad\text{for every }N\ge M_w,
$$

where $$K_w>0$$ and positive integer $$M_w$$ are fixed once the
word and other data are fixed. This is a **conditional example of
using a bound**, not a claim that the bound holds for all streams.

Given $$\varepsilon>0$$, choose an integer $$N_0$$ with

$$
N_0\ge M_w,\qquad N_0>(K_w/\varepsilon)^2.
$$

For every $$N\ge N_0$$, the bound is available and its right-hand
side is smaller than $$\varepsilon$$. If $$K_w=3$$, $$M_w=100$$
and $$\varepsilon=0.1$$, then $$N_0=901$$ suffices. A different
word with a larger constant may require a larger threshold.

## Handle a finite family together {#finite-family}

Suppose a proof provides thresholds for three chosen words at the
same tolerance. Taking the largest of their three thresholds makes
all three guarantees hold simultaneously: any later cutoff lies
beyond each individual threshold.

More generally, a fixed length $$k$$ has only $$b^k$$ words. If each
word's convergence is known, the maximum of those finitely many
thresholds works for all words of that length. Likewise one can
combine all words of lengths at most any fixed bound $$K$$. This
is a finite-maximum argument; it does not give a quantitative formula
for the maximum unless the individual bounds do.

## Changing the length needs its own justification {#diagonal}

A general lesson about limits can be seen without digit counts.
For positive integers $$k,N$$, define an **abstract error array**

$$
u_k(N)=
\begin{cases}
1,&N<2^k,\\
0,&N\ge2^k.
\end{cases}
$$

For each fixed $$k$$, the value becomes zero permanently after
threshold $$2^k$$, so $$u_k(N)\to0$$. But if we change the index to
$$k=N$$, then $$N<2^N$$ at every positive integer $$N$$ and
$$u_N(N)=1$$ forever. Separate fixed-index limits have not supplied
this diagonal limit.

This array is a logical control, **not a construction of word counts
in a digit stream**. Counts of different words have extra relationships.
The example does not show that every stronger uniform formulation
of normality is false. It shows why a growing-length conclusion cannot
be obtained merely by substituting $$k=k(N)$$ into an arbitrary
collection of fixed-length limits.

Even the scale of an error matters. For a word of length $$k$$,
the target is $$b^{-k}$$. A small absolute frequency error need not
be small relative to that shrinking target. Any claim about growing
lengths should state its error scale, rate and hypotheses explicitly.

## Keep the promise attached to its inputs {#scope}

The definition promises a limit for every fixed word in one fixed
base, with a threshold that may depend on the chosen data. A finite
family can be synchronized by a maximum. Changing the word length
with the cutoff needs a justified estimate or an argument using the
structure of the counts.

The fixed-word formulation is **source-checked** in Bugeaud's
Theorem 4.5. The threshold calculations, finite-maximum argument and
abstract control are **verified here**. None proves normality for a
new stream; they explain exactly what a proposed proof must deliver.
