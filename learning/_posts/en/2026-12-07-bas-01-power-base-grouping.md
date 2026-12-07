---
layout: "post"
published: true
title: "Grouping aligned digits changes the base to a power"
description: "Show that blocks of m base-b digits form single base-bᵐ digits of the same number, with leading zeros preserved inside each block."
lang: "en"
topic_id: "BAS-01"
translation_key: "bas-01"
edition: "rewritten"
permalink: "/bas-01-power-base-grouping/"
order: 480
stage: "foundations"
track: "BAS"
knowledge_status: "verified here — 7 December 2026. Reconstructed the canonical grouping identity from the local base-power proof record and Bugeaud §4.1."
prerequisites: ["FND-11"]
math: true
illustration: "power-base-grouping"
theme: "mint"
caption: "In binary 0.01|10|11|00… the aligned pairs have values 1, 2, 3, 0. These are the digits of the same number in base four."
sections:
  - id: background
    title: "A pair of binary digits can be read as one base-four digit"
  - id: definition
    title: "Define the aligned group value"
  - id: proof
    title: "Match every place-value contribution"
  - id: example
    title: "A terminating expansion keeps its zero tail"
  - id: scope
    title: "Grouping selects a specific phase of word starts"
question: "Group the binary expansion 0.001101000… into blocks of three digits. What are its first three base-eight digits?"
answer: "The groups are 001, 101 and 000, with integer values 1, 5 and 0. Thus the same number begins 0.150… in base eight. The leading zeros are retained until each three-digit group is read as an integer."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, §4.1, printed pp. 78–79/PDF pp. 96–97, positional expansion and normality in power bases. The explicit grouping identity is reconstructed here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96"
---

## A pair of binary digits can be read as one base-four digit {#background}

Write a binary expansion with separators: 0.01|10|11|00… . The groups `01`, `10`, `11`, `00` have integer values 1, 2, 3, 0. Reading these as base-four digits gives 0.1230… .

Why do the two expansions represent the same real value? Each base-four place corresponds to two binary places. We will prove that equality for any fixed group length.

## Define the aligned group value {#definition}

Fix integer base $$b\ge2$$ and an integer $$m\ge1$$. Put $$B=b^m$$. Let $$x\in[0,1)$$ have canonical base-$$b$$ digits $$d_1d_2\cdots$$. Group from the first digit into consecutive blocks of exactly $$m$$ digits.

The value of group $$j\ge1$$ is

$$
D_j=\sum_{r=1}^{m}d_{(j-1)m+r}\,b^{m-r}.
$$

Its value lies between 0 and $$b^m-1=B-1$$, so it is a valid digit in base $$B$$. A grouped digit may have a value needing several decimal symbols; it is still one digit in the new base.

## Match every place-value contribution {#proof}

Multiplying each group by its new place value gives

$$
D_j B^{-j}
=\sum_{r=1}^{m}d_{(j-1)m+r}\,b^{-((j-1)m+r)}.
$$

For any finite number $$J$$ of groups, summing over $$j=1,\ldots,J$$ reproduces precisely the first $$mJ$$ base-$$b$$ terms. Letting $$J$$ grow gives the same number $$x$$, because both positional series converge.

The new expansion is canonical too. If all sufficiently late $$D_j$$ equaled $$B-1$$, every base-$$b$$ digit in those groups would equal $$b-1$$. That would contradict canonicity of the original expansion. Thus the grouped digits are exactly the canonical base-$$B$$ digits.

## A terminating expansion keeps its zero tail {#example}

In binary, $$1/2=0.10000\ldots$$. Grouping pairs gives `10|00|00|…`, hence base-four digits 2, 0, 0, … . Indeed $$2/4=1/2$$. The all-zero expansion also groups correctly.

For a leading-zero example, binary 0.001|101|000… gives base-eight 0.150… . The first group still has length three even though its integer value is only one.

## Grouping selects a specific phase of word starts {#scope}

A group $$j$$ begins at base-$$b$$ position $$(j-1)m+1$$. Grouped-digit frequencies therefore count aligned starts 1, $$m+1$$, $$2m+1$$, … . The [normality definition]({{ '/fnd-11-normality/' | relative_url }}) counts every start, including the other phases.

The positional equality alone does not resolve that frequency issue. It identifies exactly which digits and starts must be compared. Source conventions are **source-checked**; the equality, canonical-choice proof and examples are **verified here**.
