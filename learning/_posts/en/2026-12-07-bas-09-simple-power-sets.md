---
layout: "post"
published: true
title: "Which power bases can pass simple normality?"
description: "Divisors must pass together, and infinitely many successful exponents force every exponent to pass."
lang: "en"
topic_id: "BAS-09"
translation_key: "bas-09"
edition: "rewritten"
permalink: "/bas-09-simple-power-sets/"
order: 560
stage: "foundations"
track: "BAS"
knowledge_status: "Source-checked: Becher–Bugeaud–Slaman (2016), Theorem 1, pp. 126–127. Necessity and examples verified here, 2026-12-07; the deep sufficiency construction is not reconstructed."
prerequisites: ["BAS-07"]
math: true
illustration: "simple-power-sets"
theme: "mint"
caption: "A finite allowed exponent set: 1, 2 and 3 pass, while 4 and 6 fail. Divisor closure does not require closure under least common multiples."
sections:
  - id: motivation
    title: "Passing some tests and failing others"
  - id: necessity
    title: "Two restrictions that cannot be avoided"
  - id: theorem
    title: "The restrictions are sufficient, simultaneously"
  - id: examples
    title: "Divisors do not mean common multiples"
  - id: distinction
    title: "Why this is different from full normality"
question: "Can the successful exponents be exactly {1, 2, 3}, although 6 is their common multiple?"
answer: "Yes. This finite set contains every positive divisor of each of its members. The existence theorem realizes it exactly; successful exponents need not contain their least common multiple."
sources:
  - title: "Becher, Bugeaud & Slaman (2016), Theorem 1, pp. 126–127"
    url: "https://doi.org/10.1007/s00208-015-1209-9"
---

## Passing some tests and failing others {#motivation}

A base-four digit packages two binary digits. If every base-four digit has frequency $$1/4$$, the underlying binary digits are balanced too. But balance in base four says much less than binary normality.

The preceding posts showed two contrasting facts. A finite collection of simple-normality tests can miss a periodic counterexample. An unbounded collection of power-base tests forces full normality. Can we describe exactly which tests may succeed for one real number?

Fix an integer $$s\ge2$$, and let
$$
M_x(s)=\{m\ge1:x\text{ is simply normal in base }s^m\}.
$$
For example, $$2\in M_x(2)$$ means that all four base-four digits have limiting frequency $$1/4$$. The exponent set records actual infinite limiting frequencies, not outcomes of finite numerical tests.

## Two restrictions that cannot be avoided {#necessity}

First, the set must be **closed under positive divisors**. Suppose $$m=qd$$ and $$m\in M_x(s)$$. Put $$a=s^d$$. Each base-$$a^q$$ digit expands into $$q$$ base-$$a$$ digits.

Fix a small digit $$c\in\{0,\ldots,a-1\}$$ and one of those $$q$$ positions. Exactly $$a^{q-1}$$ large digits put $$c$$ there. Simple normality in the large base therefore gives frequency $$a^{q-1}/a^q=1/a$$ at that position. Adding the $$q$$ position counts gives frequency $$1/a$$ among the first $$qN$$ small digits. An arbitrary cutoff differs from such a cutoff by fewer than $$q$$ digits, so the same limit holds for every cutoff. Thus $$d\in M_x(s)$$.

Second, if $$M_x(s)$$ is infinite, it must equal all positive integers. An infinite subset of the positive integers is unbounded. By the unbounded-powers criterion, simple normality in those powers forces normality in base $$s$$. The power-base equivalence then gives normality, hence simple normality, in every $$s^m$$.

Consequently the options are: the empty set, a finite divisor-closed set, or all positive integers. This is a necessity argument; it does not yet construct numbers realizing the options.

## The restrictions are sufficient, simultaneously {#theorem}

To state the existence theorem without duplicating bases, use the primitive bases
$$
S=\{2,3,5,6,7,10,11,\ldots\},
$$
the integers at least two that are not perfect powers. Every integer base is uniquely $$s^m$$ with $$s\in S$$.

**Becher–Bugeaud–Slaman (2016).** Assign to every $$s\in S$$ a set $$M(s)$$ of positive integers. Assume:

- every positive divisor of a member of $$M(s)$$ also belongs to $$M(s)$$;
- if $$M(s)$$ is infinite, it is all positive integers.

Then there is a single real number $$x$$ such that, for every $$s\in S$$ and every $$m\ge1$$,
$$
x\text{ is simply normal in base }s^m
\quad\Longleftrightarrow\quad m\in M(s).
$$

The “only if” direction matters: bases outside the prescription must fail simple normality. The assignment may use different admissible sets in different primitive classes, and the theorem realizes them all together.

The source additionally proves full Hausdorff dimension. That stronger size statement is not needed here. We use the source-checked existence theorem; its combinatorial, Cantor-set and Fourier-analytic proof is not reconstructed in this post.

## Divisors do not mean common multiples {#examples}

Take $$M(2)=\{1,2,3\}$$. Every required divisor is present, so this is allowed. The resulting number can be simply normal in bases $$2,4,8$$ and fail simple normality in base $$64=2^6$$. There is no requirement that the least common multiple of successful exponents succeed.

In contrast, $$\{1,6\}$$ is impossible: success at exponent $$6$$ forces success at exponents $$2$$ and $$3$$. The smallest divisor-closed set containing $$6$$ is $$\{1,2,3,6\}$$.

The set $$\{1,2,4,8,\ldots\}$$ is also impossible as an *exact* success set. Its infinitude forces every exponent, including $$3$$, to succeed.

For a simultaneous example, prescribe $$\{1,2,3\}$$ in the primitive class of $$2$$, all positive integers in the class of $$3$$, and the empty set in every other primitive class. The theorem provides one number with precisely that specification. This is an existence assertion, not an explicit decimal expansion.

## Why this is different from full normality {#distinction}

For **full normality**, one successful power base forces the whole primitive class to succeed. For **simple normality**, a finite divisor-closed fragment can succeed on its own.

In particular, the number from the previous example is normal in base $$3$$, because all its powers pass simple normality. It is not normal in base $$2$$, because exponent $$6$$ fails there, even though exponents $$1,2,3$$ pass.

Keep the quantifiers in view: the theorem concerns one infinite expansion and exact limiting frequencies at every prescribed base. It does not certify a finite digit sample, prove normality of a named constant, or turn the existence statement into an unconditional effective construction.
