---
layout: "post"
published: true
title: "Which sets of normal bases can a real number have?"
description: "Explain dependence closure as the exact restriction on a prescribed set of normal bases, using the Schmidt and Becher–Slaman existence theorems."
lang: "en"
topic_id: "BAS-06"
translation_key: "bas-06"
edition: "rewritten"
permalink: "/bas-06-prescribed-base-sets/"
order: 530
stage: "foundations"
track: "BAS"
knowledge_status: "source-checked — 7 December 2026. Read Schmidt’s 1962 Satz p. 299 and Becher–Slaman Theorem 5 p. 4 of the local 22 March 2013 author draft, published in 2014. Local necessity and examples are derived here."
prerequisites: ["BAS-05"]
math: true
illustration: "prescribed-base-sets"
theme: "mint"
caption: "Choose whole multiplicative-dependence classes. A prescription can include the power-of-two and power-of-three classes while leaving the base-six class outside."
sections:
  - id: background
    title: "A wish list must keep dependent bases together"
  - id: closure
    title: "State the required closure"
  - id: theorem
    title: "The existence theorem gives sufficiency"
  - id: example
    title: "Choose two classes and leave a mixed base out"
  - id: effectivity
    title: "Interpret the computational qualification precisely"
  - id: scope
    title: "What was proved locally"
question: "Can one number be normal in bases 2 and 3 but fail even simple normality in base 6?"
answer: "Yes, by the source theorem. Let R be the union of the dependence classes of 2 and 3. Base 6 is in neither class, since its prime support has both 2 and 3. The theorem gives normality at every base in R and failure of simple normality at every base outside R, including 6."
sources:
  - title: "Wolfgang M. Schmidt (1962), Über die Normalität von Zahlen zu verschiedenen Basen, Satz, printed p. 299 (right page of PDF p. 1). Full local scan visually read. States prescription of normal and nonnormal classes under dependence closure."
    url: "https://doi.org/10.4064/aa-7-3-299-309"
  - title: "Verónica Becher and Theodore A. Slaman (2014), On the normality of numbers to different bases, Theorem 5, p. 4 of the local author draft dated 22 March 2013. Statement checked in full text for failure of even simple normality outside R and computation relative to R. The construction proof is outside this post’s scope."
    url: "https://doi.org/10.1112/jlms/jdu035"
---

## A wish list must keep dependent bases together {#background}

Suppose we want a number normal in base 4 but nonnormal in base 8. The [common-power theorem]({{ '/bas-04-common-power-bases/' | relative_url }}) rules this out, because $$4^3=8^2$$.

A more ambitious question is whether this is the only obstruction. Can we specify entire classes of bases to be normal and make all other classes fail?

## State the required closure {#closure}

Let $$R$$ be a set of integer bases at least two. Say it is **closed under multiplicative dependence** when $$r\in R$$ and $$r^m=s^n$$ for positive integers $$m,n$$ imply $$s\in R$$.

For a real number $$x$$, its set of normal bases must have this property. If it contains $$r$$, the common-power theorem forces every dependent $$s$$ to have the same normality status. Thus any realizable prescription is a union of whole dependence classes.

## The existence theorem gives sufficiency {#theorem}

Schmidt proved that every dependence-closed choice can be realized by a real number normal exactly at the chosen bases. Becher and Slaman strengthened the conclusion:

For every dependence-closed set $$R$$, there exists a real number $$x$$ normal in every base in $$R$$ and **not even simply normal** in any integer base outside $$R$$.

These are **source-checked** existence theorems. Their full constructions are not reconstructed here. Together with the elementary necessity above, the statement identifies the exact set-level restriction on normal-base prescriptions.

## Choose two classes and leave a mixed base out {#example}

The class of 2 consists of $$2,4,8,16,\ldots$$; the class of 3 consists of $$3,9,27,\ldots$$. Their union is closed under dependence. Base 6 lies in neither because positive powers of 6 contain both prime factors.

The theorem therefore realizes normality throughout both chosen classes and failure of simple normality at base 6. At the extremes, the empty set is realized by zero, while the set of all bases asks for absolute normality.

## Interpret the computational qualification precisely {#effectivity}

Theorem 5 says the number can be obtained computably from $$R$$. This allows the construction to ask whether a base belongs to $$R$$. If those membership questions can themselves be answered by an algorithm, the resulting real is computable. An arbitrary chosen set has no such automatic membership algorithm.

This qualification concerns the access provided to the construction. The existence statement itself allows any dependence-closed set.

## What was proved locally {#scope}

Dependence closure as a necessary condition, the arithmetic of the examples and the deductions from the stated theorem are **verified here**. Sufficiency and its strengthened failure condition retain their **source-checked** status. Prescribing a set in an existence theorem does not identify the normal-base set of a previously specified constant.
