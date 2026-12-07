---
layout: "post"
published: true
title: "A common power transfers normality between dependent bases"
description: "Use a shared integer power to compare bases such as 4 and 8, even when neither is an integer power of the other."
lang: "en"
topic_id: "BAS-04"
translation_key: "bas-04"
edition: "rewritten"
permalink: "/bas-04-common-power-bases/"
order: 510
stage: "foundations"
track: "BAS"
knowledge_status: "source-checked — 7 December 2026. Checked Schmidt’s dependence definition and Theorem 1(A); reconstructed the common-power argument and arithmetic tests."
prerequisites: ["BAS-03"]
math: true
illustration: "common-power-bases"
theme: "mint"
caption: "Bases 4 and 8 both reach 64: 4³ = 8². Transfer normality to the common power and back."
sections:
  - id: background
    title: "Neither base needs to be a direct integer power of the other"
  - id: definition
    title: "Define multiplicative dependence"
  - id: proof
    title: "Move through the common power"
  - id: arithmetic
    title: "Check dependence by prime factors"
  - id: classes
    title: "The relation organizes bases into classes"
question: "Are 12 and 18 multiplicatively dependent? Compare their prime exponents."
answer: "No. If 12ᵐ = 18ⁿ with positive m,n, comparing powers of 2 gives 2m=n, while powers of 3 give m=2n. Together they force m=0, contradicting positivity. Sharing the same prime factors is insufficient."
sources:
  - title: "Wolfgang M. Schmidt (1960), On normal numbers, dependence definition and Theorem 1(A), printed pp. 661–662. Full local text checked. Prime-exponent examples are derived here."
    url: "https://doi.org/10.2140/pjm.1960.10.661"
---

## Neither base needs to be a direct integer power of the other {#background}

Base 4 and base 8 both come from powers of 2, but 8 is not an integer power of 4 and 4 is not an integer power of 8. Nevertheless $$4^3=8^2=64$$.

The [base-power theorem]({{ '/bas-03-power-base-normality/' | relative_url }}) lets us move normality through this shared base. This leads to the right relation for grouping bases together.

## Define multiplicative dependence {#definition}

Integers $$r,s\ge2$$ are **multiplicatively dependent** when there exist positive integers $$m,n$$ such that $$r^m=s^n$$. If there are no such positive exponents, they are multiplicatively independent.

Positivity matters: allowing zero exponents would make every pair share the trivial value one. The relation has symmetry, and any base is dependent with itself.

## Move through the common power {#proof}

Let $$B=r^m=s^n$$. If $$x$$ is normal in base $$r$$, the power theorem gives normality in base $$r^m=B$$. Applying the reverse direction to $$B=s^n$$ gives normality in base $$s$$.

Interchanging $$r$$ and $$s$$ proves the converse. Thus two dependent integer bases have exactly the same normal numbers. Each application uses fixed positive exponents, so no uniformity over growing powers is required.

## Check dependence by prime factors {#arithmetic}

Write $$r=\prod_p p^{a_p}$$ and $$s=\prod_p p^{c_p}$$. Unique prime factorization makes $$r^m=s^n$$ equivalent to $$m a_p=n c_p$$ for every prime.

The prime supports must match, and all nonzero exponent ratios must be the same positive rational number. Conversely, if those ratios agree, clear its denominator to obtain positive integers $$m,n$$ satisfying all the equalities. This gives an exact test without approximate logarithms.

For 4 and 8 the exponent vectors for prime 2 are 2 and 3, so $$m=3,n=2$$ works. For 6 and 12 the prime equations give $$m=2n$$ from prime 2 and $$m=n$$ from prime 3, which cannot both hold with positive exponents.

## The relation organizes bases into classes {#classes}

If $$r^a=s^b$$ and $$s^c=t^d$$, then $$r^{ac}=t^{bd}$$. Thus dependence is transitive as well as reflexive and symmetric. Every base in one such class has the same normality status for a given number.

The result is **source-checked** in Schmidt. The common-power deduction, prime-exponent test and examples are **verified here**. A shared prime factor alone is a weaker arithmetic fact than dependence.
