---
layout: "post"
published: true
title: "A finite list of simple-normal power tests can all pass on a periodic number"
description: "Build one periodic expansion for any finite set of tested exponents and count the aligned groups exactly."
lang: "en"
topic_id: "BAS-08"
translation_key: "bas-08"
edition: "rewritten"
permalink: "/bas-08-finite-power-counterexample/"
order: 550
stage: "foundations"
track: "BAS"
knowledge_status: "source-checked — 7 December 2026. Read Long Theorem 2, p. 1165, and reconstructed its finite-set counterexample with exact aligned counts and a canonical rational expansion."
prerequisites: ["BAS-07","EXA-02"]
math: true
illustration: "finite-power-counterexample"
theme: "mint"
caption: "In base B=bᴸ, repeat the digit cycle 0,1,…,B−1. Expanding each digit into L ordinary digits gives a periodic stream balanced in every tested divisor power."
sections:
  - id: background
    title: "More tests can still leave a periodic escape"
  - id: construction
    title: "Choose one group length divisible by every tested exponent"
  - id: counts
    title: "Count any tested power inside one whole period"
  - id: prefix
    title: "Include cutoffs that stop partway through a period"
  - id: failure
    title: "A periodic stream still misses a sufficiently long word"
  - id: scope
    title: "Finite versus unbounded is the dividing condition here"
question: "For binary tests at exponents 1 and 2, take L = 2. What period does the construction give, and why is it not fully normal?"
answer: "The length-two words are 00,01,10,11, giving period 00011011. Digits 0 and 1 each occupy half the period, and aligned pairs each occur once per four groups. But 111 never appears, including across the period boundary, so full binary normality fails."
sources:
  - title: "Calvin T. Long (1957), Note on normal numbers, Theorem 2 and proof, printed p. 1165. Full local paper read for the least-common-multiple construction and the divisor-power simple-normality calculation."
    url: "https://doi.org/10.2140/pjm.1957.7.1163"
---

## More tests can still leave a periodic escape {#background}

The alternating binary stream passes the single-digit balance test but misses pairs. What if we also check simple normality in base four, base eight, or any fixed finite collection of binary power bases?

Long's finite-set example answers this stronger question. The number can pass every chosen test and still be periodic, so full normality fails.

## Choose one group length divisible by every tested exponent {#construction}

Fix integer base $$b\ge2$$ and a nonempty finite set $$S$$ of positive exponents. Let $$L$$ be their least common multiple and put $$B=b^L$$.

Repeat the base-$$B$$ digit cycle $$0,1,\ldots,B-1$$ forever. In base $$b$$ this is the concatenation of every length-$$L$$ word once in numerical order, with leading zeros retained, repeated periodically. Its period has $$P=LB$$ ordinary digits.

The period includes zeros, so this is a canonical expansion. If $$A$$ is the integer value of the period, the number is $$x=A/(b^P-1)$$ by the geometric-series sum. It is rational.

## Count any tested power inside one whole period {#counts}

Take $$m\in S$$, so $$m$$ divides $$L$$. Each length-$$L$$ word splits into $$L/m$$ aligned slots of length $$m$$. At one fixed slot, each prescribed length-$$m$$ word occurs in exactly $$b^{L-m}$$ of all $$b^L$$ long words.

Therefore each base-$$b^m$$ digit occurs $$(L/m)b^{L-m}$$ times among the $$(L/m)b^L$$ grouped digits in one period. Its relative share is exactly $$b^{-m}$$.

Because $$P$$ is divisible by $$m$$, the grouping aligns again at the next period. These exact full-period counts repeat indefinitely.

## Include cutoffs that stop partway through a period {#prefix}

Let a grouped period have length $$Q$$ and a fixed grouped digit occur $$h$$ times per period. At a cutoff of $$N=qQ+r$$ grouped digits, $$0\le r<Q$$, its count is $$qh+e$$ with $$0\le e\le r$$.

The frequency error from $$h/Q$$ has magnitude $$|e-rh/Q|/N\le Q/N$$. It tends to zero because $$Q$$ is fixed. Thus each selected power really is simply normal over all grouped cutoffs.

## A periodic stream still misses a sufficiently long word {#failure}

Only $$P$$ different starting phases occur in the repeated ordinary period. At any fixed length, at most $$P$$ different words can appear. Choose $$k$$ with $$b^k>P$$. Some length-$$k$$ word is missing, although normality would give it positive frequency $$b^{-k}$$.

This proves failure of full base-$$b$$ normality while retaining all the finite simple-normality tests. An empty list of tests is handled by zero, with no tests to satisfy.

## Finite versus unbounded is the dividing condition here {#scope}

The construction depends on the finite tested set, which is fixed before taking the prefix limits. It cannot supply one periodic number passing an unbounded family of such tests, by the preceding criterion.

The finite-set theorem is **source-checked** in Long. The divisor-slot counts, all-prefix calculation and missing-word argument are **verified here**.
