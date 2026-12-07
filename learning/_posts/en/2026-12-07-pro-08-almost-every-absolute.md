---
layout: "post"
published: true
title: "How one countable union gives almost-everywhere absolute normality"
description: "Put the one-base exceptional sets into a single probability-zero set while keeping the same chosen real number."
lang: "en"
topic_id: "PRO-08"
translation_key: "pro-08"
edition: "rewritten"
permalink: "/pro-08-almost-every-absolute/"
order: 320
stage: "foundations"
track: "PRO"
knowledge_status: "source-checked — 7 December 2026. Read Borel (1909), p. 261, and reconstructed the countable-base argument from the fixed-base theorem."
prerequisites: ["PRO-07","FND-13"]
math: true
illustration: "almost-every-absolute"
theme: "mint"
caption: "Each integer base has an exceptional set of measure zero. The countable union over b = 2, 3, 4, … also has measure zero."
sections:
  - id: background
    title: "Keep the same number as the base changes"
  - id: exceptional
    title: "Name the exceptional set for each base"
  - id: proof
    title: "Take the union over integer bases"
  - id: scope
    title: "The same point has separate fixed-base limits"
question: "Do we need the events of being normal in base two and base ten to be independent in order to conclude that both occur with probability one?"
answer: "No. Each failure event has probability zero. Their union has probability at most zero plus zero, so outside it both normality properties hold. The same argument extends to a countable collection of bases."
sources:
  - title: "Émile Borel (1909), Les probabilités dénombrables et leurs applications arithmétiques, printed p. 261/PDF p. 15, full local scan read for the absolute-normality probability-one statement. The countable-union proof is reconstructed here."
    url: "https://doi.org/10.1007/BF03019651"
---

## Keep the same number as the base changes {#background}

Choose one number $$X$$ uniformly from $$[0,1)$$. The [fixed-base theorem]({{ '/pro-07-borel-fixed-base/' | relative_url }}) says that its chance of being nonnormal in base two is zero. The chance of being nonnormal in base three is also zero.

To obtain [absolute normality]({{ '/fnd-13-absolute-normality/' | relative_url }}), we need one outcome that succeeds in every integer base at once. We keep $$X$$ unchanged throughout this argument. Only its digit representation changes.

## Name the exceptional set for each base {#exceptional}

For each integer $$b\ge2$$ let $$E_b$$ consist of the points of $$[0,1)$$ that are nonnormal in base $$b$$. The one-base theorem gives $$\lambda(E_b)=0$$, where $$\lambda$$ is Lebesgue measure, the uniform-point probability on this interval.

For precision, these are measurable sets. At a fixed word and cutoff its count is determined by finitely many canonical digits, so each count condition is a finite union of digit intervals. Writing convergence with countably many tolerances and cutoffs uses only countable unions and intersections of such conditions. This makes the normality and failure sets measurable.

## Take the union over integer bases {#proof}

The integer bases form the countable list $$2,3,4,\ldots$$. A point fails absolute normality precisely when it belongs to at least one of their exceptional sets. Thus the entire failure set is

$$
E=\bigcup_{b=2}^{\infty}E_b,
\qquad
\lambda(E)\le\sum_{b=2}^{\infty}\lambda(E_b)=0.
$$

Every point outside $$E$$ is normal in every integer base. The complement has measure one. This proves that almost every real number in $$[0,1)$$ is absolutely normal. Taking fractional parts extends the measure-zero exceptional conclusion to the real line by countably many integer translates.

## The same point has separate fixed-base limits {#scope}

On a point outside $$E$$, choose any base, any positive length and any word in that base. Its frequency limit holds with that base and word fixed. The cutoff can depend on all these choices and on the point. Absolute normality introduces an additional countable family of requirements without supplying a uniform rate across that family.

The probability-one assertion is **source-checked** in Borel. The countable-union argument and the measurable-set explanation are **verified here**. Independence between bases is unnecessary for this proof.
