---
layout: "post"
published: true
title: "Champernowne’s constant: normality from counting integers"
description: "Write 1, 2, 3, … in one fixed base and concatenate their ordinary numerals. The resulting number is normal in that base."
lang: "en"
topic_id: "CON-01"
translation_key: "con-01"
edition: "rewritten"
permalink: "/con-01-champernowne-constant/"
order: 670
stage: "foundations"
track: "CON"
knowledge_status: "Source-checked — 7 December 2026: Champernowne (1933), Theorem III, statement p. 255 and proof p. 259; Copeland–Erdős (1946), theorem p. 857 for the all-base generalization. Construction examples verified here; this introduction does not yet reproduce the proof."
prerequisites: ["FND-11"]
math: true
illustration: "champernowne-constant"
theme: "mint"
caption: "Concatenate ordinary numerals without separators or added leading zeros. A word may lie inside one numeral or cross the join between two numerals."
sections:
  - id: background
    title: "A very simple infinite recipe"
  - id: definition
    title: "Define a separate construction in each base"
  - id: theorem
    title: "State the fixed-base normality theorem"
  - id: example
    title: "See a word crossing a join"
  - id: scope
    title: "What this explicit example establishes"
question: "Write the first six positive integers in base three and concatenate them. What digit string results?"
answer: "The numerals are 1, 2, 10, 11, 12, 20. Concatenating gives 1210111220. It is the beginning of the base-three construction, not the base-three expansion of the decimal Champernowne constant."
sources:
  - title: "Champernowne (1933), Theorem III, statement p. 255, proof p. 259; local primary scan checked"
    url: "https://doi.org/10.1112/jlms/s1-8.4.254"
  - title: "Copeland & Erdős (1946), theorem p. 857, integers expressed in a fixed base"
    url: "https://doi.org/10.1090/S0002-9904-1946-08657-7"
---

## A very simple infinite recipe {#background}

Write the positive integers in their usual decimal notation:
$$
1,\ 2,\ 3,\ldots,\ 9,\ 10,\ 11,\ 12,\ldots
$$
Remove the commas and place a decimal point before the string:
$$
C_{10}=0.123456789101112131415\ldots.
$$
This is **Champernowne's constant**. The construction is deterministic: to produce more digits, keep counting.

A simple recipe does not make the digit frequencies obvious. Early digits have a visible pattern, each numeral begins with a nonzero digit, and words can cross numeral boundaries. The remarkable theorem is that all fixed word frequencies nevertheless have the normal limits.

## Define a separate construction in each base {#definition}

Fix an integer base $$b\ge2$$. Let $$(n)_b$$ mean the ordinary base-$$b$$ numeral for the positive integer $$n$$, with no added leading zeros. Define
$$
C_b=0.(1)_b(2)_b(3)_b\cdots
$$
as a base-$$b$$ digit expansion. The parentheses mark numeral boundaries in the definition; they are not digits or separators in the output.

For example, in base two the first numerals are
$$
1,\ 10,\ 11,\ 100,\ 101,\ 110,\ldots,
$$
so the digit stream begins $$11011100101110\ldots$$. Its beginning differs from the decimal construction because the integers are being written in a different alphabet and notation.

The base is chosen before concatenation. Changing the base in the recipe constructs another number; it does not merely re-express a fixed decimal value.

## State the fixed-base normality theorem {#theorem}

**Champernowne construction theorem.** For each fixed integer $$b\ge2$$, the number $$C_b$$ constructed above is normal in base $$b$$. Thus for every fixed positive length $$k$$ and every base-$$b$$ word $$w$$ of that length,
$$
\frac{C_{C_b}(w,N)}N\longrightarrow b^{-k}.
$$
Here the count uses the first $$N$$ starting positions of the infinite digit stream, including windows that cross numeral boundaries or extend past digit $$N$$.

Champernowne's 1933 Theorem III proves the decimal case. The theorem of Copeland and Erdős supplies the same integer-concatenation conclusion in any fixed base, as a special case of its denser-sequence criterion.

These statements are **source-checked**. The full proof is not included in this introductory post: the next components separate internal word counts, the cost of joins and the treatment of an unfinished final numeral.

## See a word crossing a join {#example}

Look at the decimal stretch $$\cdots 8\,|\,9\,|\,10\,|\,11\,|\,12\cdots$$, where bars have been temporarily restored for explanation. The pair $$91$$ crosses from the numeral $$9$$ to $$10$$. It would be lost if we counted only words inside individual numerals.

A different complication comes from leading digits: the decimal numeral $$07$$ never occurs as an ordinary two-digit positive integer, although the word $$07$$ can occur inside longer numerals or across joins.

These features do not refute the theorem. They identify the error terms that its proof must control when the total number of digits grows.

## What this explicit example establishes {#scope}

The recipe can generate any requested finite prefix by counting and writing numerals, so normality can coexist with an explicit computable construction. This does not mean every computable stream is normal: the all-zero stream is an immediate counterexample.

The theorem is tied to the base used in the construction. It does not by itself prove that the decimal value $$C_{10}$$ is normal in base three, or that it is absolutely normal.

The displayed prefixes and boundary examples are **verified here**. They illustrate the construction; finite prefixes do not prove the theorem. Nor does merely concatenating an arbitrary sequence of integers guarantee normality. The order and supply of numerals are mathematical hypotheses, not decorative choices.
