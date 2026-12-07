---
layout: "post"
published: true
title: "One digit edit can affect at most k word windows"
description: "A finite incidence argument controls overlapping windows, even when an edit lies just beyond the observed starts."
lang: "en"
topic_id: "STR-04"
translation_key: "str-04"
edition: "rewritten"
permalink: "/str-04-one-edit-windows/"
order: 610
stage: "foundations"
track: "STR"
knowledge_status: "Verified here — 7 December 2026: finite window-to-edit bound and word-count comparison. Read local T41/T42 and EditBounds.lean; no fresh formal build. Szüsz–Volkmann (1994), §0.9 p. 401 is source-checked context for the later invariance application."
prerequisites: ["FND-05"]
math: true
illustration: "one-edit-windows"
theme: "mint"
caption: "For length-three windows, an edit at position 5 can affect starts 3, 4 and 5. These are potential window changes, not necessarily changes to a particular word count."
sections:
  - id: motivation
    title: "An edit can lie beyond the last counted start"
  - id: one
    title: "Find the exact interval for one edit"
  - id: many
    title: "Give each affected start an edit and an offset"
  - id: counts
    title: "An affected window need not change this word count"
  - id: scope
    title: "A finite lemma to use before taking limits"
question: "If starts 1 through 10 are counted for words of length four, can an edit at position 12 matter? Which counted starts can see it?"
answer: "Yes. Starts 9 and 10 read position 12; starts 11 and 12 are outside the counted range. Counting edits only at positions at most 10 would miss this boundary effect."
sources:
  - title: "Szüsz & Volkmann (1994), §0.9 p. 401: context for edit invariance; this post proves the finite combinatorial lemma locally"
    url: "https://doi.org/10.1515/form.1994.6.399"
---

## An edit can lie beyond the last counted start {#motivation}

Suppose we count three-digit words at starts $$1,\ldots,5$$. The last window reads digits $$5,6,7$$. Editing digit $$7$$ can therefore change the count, even though its position is beyond the last counted start.

To estimate sparse edits later, we need a finite statement that keeps this edge effect visible. No assumption of normality, randomness or small edit density is needed for the statement.

Fix a word length $$k\ge1$$. The question is simply: how many length-$$k$$ windows can see an edited coordinate?

## Find the exact interval for one edit {#one}

Consider two base-$$b$$ streams, $$b\ge2$$, differing at position $$j$$. A window beginning at $$i$$ sees that edit precisely when
$$
i\le j\le i+k-1.
$$
When only starts $$1,\ldots,N$$ are counted, the possible starts form the integer interval
$$
\max(1,j-k+1)\le i\le\min(N,j).
$$
Its size is
$$
\max\!\bigl(0,\min(N,j)-\max(1,j-k+1)+1\bigr),
$$
which is at most $$k$$.

For example, if $$k=3$$ and $$j=5$$, the unrestricted positive starts are $$3,4,5$$. If $$j=1$$, only start $$1$$ is possible: the beginning of the stream truncates the interval. The bound is an upper bound, not a promise of exactly $$k$$ starts.

## Give each affected start an edit and an offset {#many}

Let $$E(L)$$ count coordinates $$1,\ldots,L$$ at which the streams differ. Every length-$$k$$ window starting at most $$N$$ reads only coordinates at most $$N+k-1$$.

Call a start affected if its window contains at least one edit, and let $$A_k(N)$$ be the number of affected starts. Taking a union of the at-most-$$k$$ start sets for the relevant edits gives
$$
A_k(N)\le k\,E(N+k-1)\le k\,E(N+k).
$$
The final form uses a slightly larger convenient cutoff.

There is also an injection proof. For each affected start $$i$$, choose the first edited coordinate $$j$$ in its window and record the pair $$(j,r)$$, where $$r=j-i\in\{0,\ldots,k-1\}$$. From the pair we recover $$i=j-r$$. Thus different starts cannot give the same pair, and there are at most $$k$$ pairs per edited coordinate.

This argument still applies when the total edit set is infinite: only finitely many coordinates up to the displayed cutoff enter the bound.

## An affected window need not change this word count {#counts}

Fix a word $$w$$ of length $$k$$ and count its occurrences at the first $$N$$ starts in each stream, obtaining $$C_x(w,N)$$ and $$C_y(w,N)$$.

At an unaffected start, both windows agree, so both occurrence indicators agree. At an affected start, the indicators differ by at most one in absolute value. Adding these differences gives
$$
|C_x(w,N)-C_y(w,N)|\le A_k(N)\le kE(N+k).
$$

The inequalities may be strict. Changing a binary window from $$000$$ to $$010$$ affects that window, but neither version equals $$111$$, so the count of $$111$$ does not change there.

With $$k=3$$ and edits at positions $$5,6$$, the union of affected positive starts is $$\{3,4,5,6\}$$, only four starts. Summing separate bounds would give six; overlapping effects reduce the true union.

## A finite lemma to use before taking limits {#scope}

The estimate holds for every finite cutoff and arbitrary streams. It bounds potential damage independently of which word we later select. It does not by itself show that the normalized error is small: that requires information about the growth of $$E(N+k)$$.

For the empty word, treated separately, every start matches and no coordinate can affect its window, so the count difference is zero. Ordinary normality uses positive word lengths.

The interval calculation, injection and occurrence comparison are **verified here**, matching the local T41/T42 proof mechanism. Positions in this post start at one; the local formal record starts at zero, which explains its “below $$N+k$$” wording. There is no change of mathematical content in the convenient endpoint bound.
