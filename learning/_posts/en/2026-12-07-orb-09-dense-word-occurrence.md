---
layout: "post"
published: true
title: "A dense radix orbit must encounter every finite word"
description: "Use the nonempty interior of a word’s interval to turn orbit density into digit occurrence."
lang: "en"
topic_id: "ORB-09"
translation_key: "orb-09"
edition: "rewritten"
permalink: "/orb-09-dense-word-occurrence/"
order: 450
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reconstructed T57 and the REC-05 open-cell argument, with source context checked in Bugeaud p. 92."
prerequisites: ["ORB-03"]
math: true
illustration: "dense-word-occurrence"
theme: "mint"
caption: "Every word cell has a nonempty open interior. A dense orbit enters that interior, so the matching word occurs at the corresponding digit start."
sections:
  - id: background
    title: "To find a word, ask the orbit to enter its cell"
  - id: density
    title: "Define the qualitative orbit property"
  - id: proof
    title: "Choose an open arc inside a fixed word cell"
  - id: tails
    title: "The same reasoning can find occurrences after any cutoff"
  - id: scope
    title: "Occurrence is the full conclusion of this argument"
question: "In base two, why must a dense radix orbit produce the word 000? Give an open interval whose visit certifies it."
answer: "The word has cell [0,1/8). Its interior contains the open interval (1/32,3/32). Density gives an orbit point there, and the exact word/cell identity gives 000 at the associated start. Choosing an interior interval avoids endpoint ambiguity."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, Definition 4.19 and the following orbit-density remark, printed p. 92/PDF p. 110. Full local text read for the occurrence/density setting. The one-direction argument is reconstructed here following T57/REC-05."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=110"
---

## To find a word, ask the orbit to enter its cell {#background}

The binary word `01` corresponds to $$[1/4,1/2)$$. If a radix-orbit point enters the smaller open interval $$(5/16,7/16)$$, it lies strictly inside that cell and therefore certifies a copy of `01`.

A dense orbit enters every nonempty open arc. This should force every word to appear, because each word cell has room for such an arc.

## Define the qualitative orbit property {#density}

Fix integer base $$b\ge2$$ and real $$x$$. Its radix orbit is $$z_n=\{b^n x\}$$ for $$n\ge0$$. We call the orbit **dense on the circle** when every nonempty open arc contains some $$z_n$$.

This condition asks for at least one visit to each open region. It supplies no prescribed proportion of visits as the number of points grows. We will use exactly the existence of a visit.

## Choose an open arc inside a fixed word cell {#proof}

Fix any word $$w$$ of length $$k\ge1$$, with index $$a$$. Its cell is $$I_w=[a/b^k,(a+1)/b^k)$$, of strictly positive length $$b^{-k}$$. The interior

$$
J_w=(a/b^k,(a+1)/b^k)
$$

is nonempty. This remains true for the all-zero word and for the last cell ending at one. Density supplies an index $$n$$ with $$z_n\in J_w\subseteq I_w$$.

By the [exact counting correspondence]({{ '/orb-03-word-interval-count/' | relative_url }}), the digits starting at position $$n+1$$ are $$w$$. Since the word was arbitrary, every positive-length finite word occurs.

## The same reasoning can find occurrences after any cutoff {#tails}

Removing finitely many initial points from a dense sequence leaves a dense set of tail points on the circle. To see this, choose an open arc and a smaller nonempty arc inside it avoiding those finitely many points. Density gives a point in the smaller arc, and its index must be in the tail.

Apply this to the interior of the word cell after any proposed index cutoff. The word therefore appears at arbitrarily late starts. This conclusion still contains no lower bound for its limiting frequency.

## Occurrence is the full conclusion of this argument {#scope}

The result matches the **source-checked** density/word setting in Bugeaud. The open-cell proof and tail argument are **verified here**.

Normality asks for each fixed word to have frequency $$b^{-k}$$. Density supplies visits but leaves the waiting times between them unrestricted. A separate quantitative argument is needed to obtain a frequency law.
