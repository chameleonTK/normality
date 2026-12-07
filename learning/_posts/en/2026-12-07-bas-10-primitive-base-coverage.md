---
layout: "post"
published: true
title: "One primitive base for each normality class"
description: "Take the gcd of prime exponents to remove redundant power bases without dropping mixed-prime bases."
lang: "en"
topic_id: "BAS-10"
translation_key: "bas-10"
edition: "rewritten"
permalink: "/bas-10-primitive-base-coverage/"
order: 570
stage: "foundations"
track: "BAS"
knowledge_status: "Verified here, 2026-12-07: elementary primitive-root decomposition and coverage deduction. The normality transfer is source-checked in Schmidt (1960), Theorem 1(A), pp. 661–662, and reconstructed in BAS-03/04. No new formal verification is claimed."
prerequisites: ["BAS-04","FND-13"]
math: true
illustration: "primitive-base-coverage"
theme: "mint"
caption: "Separate power classes start at 2, 3, 6 and 10. Powers stay in their own row; the mixed-prime rows cannot be discarded."
sections:
  - id: background
    title: "Which bases have already been covered?"
  - id: construction
    title: "Strip out the gcd of prime exponents"
  - id: uniqueness
    title: "Why the representative is unique"
  - id: coverage
    title: "The exact reduction for absolute normality"
  - id: limits
    title: "Mixed-prime bases remain real obligations"
question: "The prime exponents of 144 = 2⁴·3² have gcd 2. What is its primitive root, and does a base-two normality result cover base 144?"
answer: "The primitive root is 2²·3 = 12, since 144 = 12² and gcd(2,1) = 1. Its class is the powers of 12, so power-base transfer from base 2 alone does not cover it."
sources:
  - title: "Schmidt (1960), dependence definition and Theorem 1(A), pp. 661–662"
    url: "https://doi.org/10.2140/pjm.1960.10.661"
---

## Which bases have already been covered? {#background}

Suppose a proof establishes normality in base $$16$$. The power-base theorem immediately gives base $$2$$, and then bases $$4,8,32,\ldots$$. Those are many bases, but they occupy just one common-power class.

What systematic list avoids checking all those powers again? Taking only prime bases would be too short: $$6$$ and $$10$$ also begin their own classes. We need one representative for each class of multiplicatively dependent bases.

An integer $$s\ge2$$ is a **primitive base** here when it is not a perfect power: there are no integers $$t\ge2,h\ge2$$ with $$s=t^h$$. Thus $$6$$ is primitive even though it is composite. “Primitive” does not mean “prime.”

## Strip out the gcd of prime exponents {#construction}

Write the unique prime factorization of an integer base $$b\ge2$$ as
$$
b=p_1^{a_1}\cdots p_j^{a_j},
$$
where each $$a_i$$ is positive. Let $$g=\gcd(a_1,\ldots,a_j)$$, and define
$$
s=p_1^{a_1/g}\cdots p_j^{a_j/g}.
$$
Then $$b=s^g$$, and the positive prime exponents of $$s$$ have gcd $$1$$.

This $$s$$ cannot be a perfect power. If $$s=t^h$$ with $$h\ge2$$, all its prime exponents would be divisible by $$h$$, contradicting their gcd being $$1$$.

For example, $$72=2^3 3^2$$ is already primitive because $$\gcd(3,2)=1$$. By contrast, $$216=2^3 3^3=6^3$$ has primitive root $$6$$. An exponent need not equal $$1$$ for the base to be primitive; the gcd is the relevant test.

## Why the representative is unique {#uniqueness}

Suppose also $$b=t^h$$, where $$t$$ is primitive and $$h\ge1$$. The positive prime exponents of $$t$$ must have gcd $$1$$; otherwise dividing them by a common divisor would exhibit $$t$$ as a perfect power.

Taking gcds of the prime exponents in $$b=t^h$$ therefore gives $$g=h$$. Dividing the exponent vector of $$b$$ by $$g$$ then forces $$t=s$$. This proves both uniqueness of the primitive root and uniqueness of its exponent.

Now write $$r=u^a$$ and $$b=v^c$$ using their primitive roots. If $$r^m=b^n$$ for positive integers $$m,n$$, the prime exponent vectors satisfy
$$
am\,\mathbf e_u=cn\,\mathbf e_v.
$$
Their gcds are respectively $$am$$ and $$cn$$, so those numbers are equal. Dividing shows $$\mathbf e_u=\mathbf e_v$$, hence $$u=v$$. Conversely, a shared primitive root gives $$r^c=b^a$$.

Thus common-power classes are **exactly** the sets of positive powers of a single primitive base.

## The exact reduction for absolute normality {#coverage}

The following two statements about a fixed real number $$x$$ are equivalent:

1. $$x$$ is normal in every integer base at least two.
2. $$x$$ is normal in every primitive integer base.

The first implies the second by restriction. For the reverse, take an arbitrary integer base $$b\ge2$$, decompose it as $$b=s^g$$, and apply normality in primitive base $$s$$. The power-base theorem gives normality in $$b$$. Since $$b$$ was arbitrary, this is absolute normality.

This proof selects a fixed base and a fixed power at each application. It does not require one error bound uniform over all bases. For each base and each fixed word length, the prefix length tends to infinity in the usual order.

The reduction eliminates duplicate obligations, but still leaves infinitely many primitive bases. Their list begins $$2,3,5,6,7,10,11,12,\ldots$$.

## Mixed-prime bases remain real obligations {#limits}

A result for base $$2$$ reaches $$16$$; a result for base $$3$$ reaches $$9$$. Neither power class contains $$6$$ or $$10$$. Even $$6$$ and $$12$$, which share their prime factors, have different primitive roots.

Checking prime bases therefore does not complete this coverage argument. One needs a result for each remaining primitive class or a separate theorem that covers them together. A theorem proved for an arbitrary fixed integer base is one way to cover all classes.

This is a deduction from established base-transfer results and elementary prime factorization, not a new normality theorem for any named constant. The local research roadmap separately tracks formal primitive-root and coverage obligations; this exposition does not mark those formal tasks complete or assert a new Lean build.
