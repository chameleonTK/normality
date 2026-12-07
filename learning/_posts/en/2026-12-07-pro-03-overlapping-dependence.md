---
layout: "post"
published: true
title: "Why shared digits can make word tests dependent"
description: "Compare joint match probabilities, then group starting positions so each group reads disjoint digits."
lang: "en"
topic_id: "PRO-03"
translation_key: "pro-03"
edition: "rewritten"
permalink: "/pro-03-overlapping-dependence/"
order: 270
stage: "foundations"
track: "PRO"
knowledge_status: "verified here — 7 December 2026. Reconstructed overlapping-event examples and the disjoint-window partition from RQ-01 §§1 and 6."
prerequisites: ["PRO-02"]
math: true
illustration: "overlapping-dependence"
theme: "mint"
caption: "Starts 1 and 3 read disjoint pairs. Starts 2 and 4 form another disjoint group. The two groups can still share digits."
sections:
  - id: background
    title: "Two tests can ask about the same digit"
  - id: joint-events
    title: "Check the joint probability"
  - id: partition
    title: "Keep one spacing within each group"
  - id: proof
    title: "Why an entire list is independent"
  - id: scope
    title: "Apply the partition with the word fixed"
question: "For the binary word 101, do starts 1 and 3 give independent match events? What is their joint probability?"
answer: "Both matches require the five digits 10101, so the joint probability is 1/32. Each match has probability 1/8, whose product is 1/64. The unequal values prove dependence. Starts spaced by three instead read disjoint triples."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, proof of Theorem 4.14, printed p. 89 (PDF p. 107). Prefix interval formula for the finite digit probabilities. Joint-event and residue-class arguments are reconstructed here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=107"
---

## Two tests can ask about the same digit {#background}

Use [independent fair binary digits]({{ '/pro-01-uniform-random-digits/' | relative_url }}). Test for `00` at position 1 and again at position 2. Each test succeeds with probability $$1/4$$. If they were independent, both would succeed with probability $$1/16$$.

But both succeed precisely on the three-digit prefix `000`, which has probability $$1/8$$. The middle digit belongs to both tests. Learning that the first test passed already tells us something about the second test's digits.

## Check the joint probability {#joint-events}

Two events $$A$$ and $$B$$ are independent when $$\mathbb P(A\cap B)=\mathbb P(A)\mathbb P(B)$$. Here $$A\cap B$$ means that both occur. Sharing digits is a reason to check this equality carefully.

The effect can also go in the opposite direction. A match for `01` at position 1 forces digit 2 to be 1, while a match at position 2 forces that same digit to be 0. The joint probability is zero, although the product of the individual probabilities is $$1/16$$.

The [expected count]({{ '/pro-02-expected-word-count/' | relative_url }}) still adds the individual means. Dependence matters when we seek further information about joint events or fluctuations.

## Keep one spacing within each group {#partition}

Fix an integer base $$b\ge2$$, a length $$k\ge1$$ and a word $$w$$. A test starting at $$i$$ reads digits $$i,\ldots,i+k-1$$. Starts separated by at least $$k$$ read disjoint sets of digits.

Group all positive starts into $$k$$ lists. For $$r=1,\ldots,k$$, list $$r,r+k,r+2k,\ldots$$. Each list consists of starts with the same remainder on division by $$k$$, with $$r=k$$ representing remainder zero. For pairs, the lists are the odd starts and the even starts. For triples, there are three lists.

## Why an entire list is independent {#proof}

Choose any $$s$$ distinct starts from one list. Their windows are disjoint, so requiring a match at all of them specifies $$sk$$ independent digits. The probability is $$b^{-sk}=(b^{-k})^s$$.

Full independence also permits some tests to fail. In any finite collection of disjoint windows, each window word is independently uniform among $$b^k$$ choices. A required success allows one word, and a required failure allows $$b^k-1$$ words. Counting choices therefore multiplies the success probabilities $$p=b^{-k}$$ and the failure probabilities $$1-p$$. This verifies mutual independence of the indicators throughout each list.

## Apply the partition with the word fixed {#scope}

Every positive start belongs to exactly one list. The count over the first $$N$$ starts is thus a sum of $$k$$ counts, each built from independent indicators with mean $$b^{-k}$$. At $$k=1$$ there is just one list. At other lengths different lists can share digits, so any estimate combining the lists must account for that possibility.

The interval probability is **source-checked**. The two joint-event examples and the finite independence proof are **verified here**, following the partition used in RQ-01.
