---
layout: post
published: true
date: 2026-12-06
title: "What would actually disprove normality?"
description: "One fixed word and one fixed positive error gap suffice—if violations occur at arbitrarily large cutoffs."
lang: en
topic_id: FND-15
translation_key: fnd-15
edition: rewritten
permalink: /fnd-15-disproving-normality/
order: 150
stage: foundations
track: FND
knowledge_status: "source-checked — 6 December 2026: the normality condition read in Bugeaud Theorem 4.5; its logical negation, witness proof and periodic controls derived here."
prerequisites: [FND-12, FND-14]
math: true
illustration: disproving-normality
theme: mint
caption: "Keep the same word w and gap ε while finding violating cutoffs beyond every proposed threshold. A finite list of cutoffs alone does not establish this."
sections:
  - id: background
    title: A large error once is not enough
  - id: central-idea
    title: Negate the limit with the choices in place
  - id: proof
    title: Why the witness works
  - id: worked-example
    title: A fixed biased digit in a periodic stream
  - id: scope
    title: Check what stays fixed
question: "Compare two proposed failure certificates for one fixed word: (A) its error is at least 0.02 at N = 10ʲ for every positive integer j; (B) its error at those cutoffs is at most 1/j. Which by itself disproves the target limit?"
answer: "A does: the fixed gap 0.02 is witnessed along cutoffs 10ʲ tending to infinity, so no eventual threshold can remove all violations. B does not: its error bound shrinks to zero and supplies no fixed positive gap. B also does not prove the full limit, since it says nothing about the intervening cutoffs."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Theorem 4.5, printed p. 82 (PDF p. 100). Existing full local text read on 6 December 2026 for the fixed-word normality condition. The negation and periodic witness are elementary derivations in this article, not a separate theorem attributed to that passage."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100"
---

## A large error once is not enough {#background}

Suppose a finite digit sample gives an unexpectedly large proportion
of `00`. Does that disprove normality? A limiting condition allows
early errors. Even a very long finite sample is still early relative
to an infinite continuation.

The [quantifier-order article]({{ '/fnd-12-quantifier-order/' | relative_url }})
spelled out what a successful limit must control. We now negate
that exact promise. The result specifies what a rigorous failure
certificate must contain.

## Negate the limit with the choices in place {#central-idea}

Fix an integer base $$b\ge2$$ and the digit stream. For a word
$$w$$ of positive length $$k$$, let $$C_w(N)$$ count matches at
the first $$N$$ starts, including windows extending past position
$$N$$. Define the absolute frequency error

$$
e_w(N)=\left|\frac{C_w(N)}N-b^{-k}\right|,
\qquad N\ge1.
$$

Normality requires, for every such word and every tolerance,
an eventual threshold after which the error is smaller than that
tolerance. Negating it gives the following witness:

- Some **fixed** length $$k\ge1$$ and **fixed** word $$w$$.
- Some **fixed** number $$\varepsilon>0$$.
- For every positive integer threshold $$M$$, a cutoff $$N\ge M$$
  with $$e_w(N)\ge\varepsilon$$.

“For every threshold” means the violating cutoffs are arbitrarily
large. The word and gap must already have been chosen; they cannot
change each time a larger cutoff is requested. The non-strict
inequality $$\ge\varepsilon$$ is the negation of the limit's
strict inequality $$<\varepsilon$$.

## Why the witness works {#proof}

Suppose this witness exists but the stream is normal. Apply its
normality condition to that word and tolerance. It supplies some
threshold $$N_0$$ after which every error is smaller than
$$\varepsilon$$. Now ask the witness for a violating cutoff
with $$M=N_0$$. The resulting error must be both smaller than
and at least $$\varepsilon$$, a contradiction.

Conversely, if normality fails, one of its required fixed-word
limits fails. The definition of that failed limit says precisely
that some positive tolerance has no threshold after which every
error is smaller. For each proposed threshold there is therefore
a violating cutoff, giving the listed witness.

One can present the same certificate as an increasing sequence
$$N_1<N_2<\cdots$$ with $$e_w(N_j)\ge\varepsilon$$ for every
$$j$$. To obtain it, choose the first violation beyond one, then
the next beyond $$N_1+1$$, and continue. Conversely, an increasing
sequence of integer cutoffs eventually passes every threshold.
This is a legitimate use of selected cutoffs to **disprove** a
limit, unlike inferring a full limit from selected successes alone.

## A fixed biased digit in a periodic stream {#worked-example}

In binary `001001…`, choose the one-digit word `1`, whose normality
target is $$1/2$$. At every positive cutoff,

$$
\frac{C_1(N)}N=\frac{\lfloor N/3\rfloor}{N}\le\frac13.
$$

Its error from $$1/2$$ is therefore at least $$1/6$$. Choose,
for instance, the fixed tolerance $$\varepsilon=1/7$$. For every
threshold $$M$$, cutoff $$N=M$$ already has an error exceeding
that tolerance. The stream is not normal in base two.

This certificate uses the infinite periodic rule to justify the
bound at every cutoff. Observing the pattern in a finite prefix
without knowing the continuation would not give that proof.

## Check what stays fixed {#scope}

A finite collection of anomalous cutoffs has a largest one and
can be avoided by a later threshold. Errors that remain positive
but shrink to zero are also compatible with a limit; the abstract
error sequence $$1/N$$ illustrates that distinction. It is not
offered as a constructed digit-frequency error.

Likewise, finding a different bad word at each stage is not yet
this certificate. A further argument might extract a fixed word
or another obstruction, but it must be supplied. Persistent upper
bias from [limsup]({{ '/fnd-14-limsup/' | relative_url }}) is one
way to obtain a fixed-gap obstruction; the absolute-error test
also permits persistent lower deviations.

The normality condition is **source-checked** in Bugeaud. Its
negation, equivalence proof and exact periodic control are
**verified here**. No failure of normality is inferred for an
unknown constant from finite data, statistical surprise or a
changeable collection of tests.
