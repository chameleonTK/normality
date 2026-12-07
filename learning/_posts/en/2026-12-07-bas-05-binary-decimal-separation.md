---
layout: "post"
published: true
title: "Why binary normality alone cannot establish decimal normality"
description: "Check multiplicative independence of 2 and 10, then use Schmidt’s separation theorem to identify the missing base-transfer implication."
lang: "en"
topic_id: "BAS-05"
translation_key: "bas-05"
edition: "rewritten"
permalink: "/bas-05-binary-decimal-separation/"
order: 520
stage: "foundations"
track: "BAS"
knowledge_status: "source-checked — 7 December 2026. Read Schmidt (1960), Theorem 1(B), p. 661, for separation of independent bases. Arithmetic and its consequences are derived here."
prerequisites: ["BAS-04"]
math: true
illustration: "binary-decimal-separation"
theme: "mint"
caption: "Powers of 2 stay in one dependence class. Base 10 has a positive prime-5 exponent and cannot share a positive power with base 2."
sections:
  - id: background
    title: "The power-of-two transfers stop short of ten"
  - id: arithmetic
    title: "Two and ten have no positive common power"
  - id: theorem
    title: "Use the theorem that supplies an actual separation"
  - id: consequences
    title: "Read the direction of the implication carefully"
  - id: scope
    title: "Separate the source theorem from the arithmetic deductions"
question: "A number is normal in every base 2ᵐ for positive m. Does that assumption force decimal normality?"
answer: "No. Schmidt’s theorem supplies a binary-normal number that is not even simply normal in base ten. The power-base theorem makes that same number normal in every base 2ᵐ. Thus even the entire power-of-two family does not give the universal decimal implication."
sources:
  - title: "Wolfgang M. Schmidt (1960), On normal numbers, Theorem 1(A–B), printed p. 661, with the proof program introduced on p. 662. Full local paper available; theorem statement checked for normality in r and failure of even simple normality in independent s. Its deep existence proof is used as a source theorem in this post."
    url: "https://doi.org/10.2140/pjm.1960.10.661"
---

## The power-of-two transfers stop short of ten {#background}

A binary-normal number is normal in bases 4, 8, 16 and every other positive integer power of 2. The [common-power argument]({{ '/bas-04-common-power-bases/' | relative_url }}) explains those transfers.

Base ten also has a factor 2, so it is tempting to add it to the same list. We must first check the actual common-power condition, then ask what is known when that condition fails.

## Two and ten have no positive common power {#arithmetic}

If $$2^m=10^n$$ for positive integers $$m,n$$, the right side has prime-5 exponent $$n$$ and the left side has exponent zero. Unique prime factorization would force $$n=0$$, contradicting positivity. Thus the bases are multiplicatively independent.

Sharing all prime factors would still be insufficient. For example, $$6^m=12^n$$ would require both $$m=2n$$ and $$m=n$$. Dependence needs proportional prime-exponent vectors.

## Use the theorem that supplies an actual separation {#theorem}

Absence of a common power only tells us that the previous transfer proof is unavailable. The stronger mathematical statement comes from **Schmidt's separation theorem**.

For multiplicatively independent integer bases $$r,s\ge2$$, Schmidt proves that there exist numbers normal in base $$r$$ that are not even simply normal in base $$s$$. In particular, taking $$r=2,s=10$$ gives a counterexample to any universal implication from binary normality to decimal normality.

This is a **source-checked** existence theorem. Its full construction and estimates are beyond this post's proof scope. The local reasoning here applies its exact hypotheses and conclusion.

## Read the direction of the implication carefully {#consequences}

The theorem does not say that binary-normal numbers must fail decimal normality. Some numbers are normal in both, as follows from the already proved almost-everywhere absolute-normality result. It says the binary condition by itself cannot force the decimal one.

For a prescribed number, a binary proof would settle its power-of-two bases. A decimal proof would still require additional information at base ten. Reversing $$r$$ and $$s$$ in the same theorem also supplies decimal-normal numbers failing simple binary normality.

## Separate the source theorem from the arithmetic deductions {#scope}

The independence check and the deductions about a universal implication are **verified here**. Schmidt's theorem is used at its checked statement scope. No particular famous constant is assigned either property by this argument.
