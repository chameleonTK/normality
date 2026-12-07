---
layout: "post"
published: true
title: "How radix grids approximate an arbitrary interval"
description: "Control the two boundary cells, then take prefix limits with the grid fixed before choosing a finer grid."
lang: "en"
topic_id: "ORB-04"
translation_key: "orb-04"
edition: "rewritten"
permalink: "/orb-04-radix-grid-approximation/"
order: 400
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reconstructed the fixed-grid approximation step in Bugeaud’s Theorem 4.14 proof and RQ-01 §2."
prerequisites: ["ORB-02","FND-16"]
math: true
illustration: "radix-grid-approximation"
theme: "mint"
caption: "Full cells inside [u,v) give an inner approximation. Adding the cells meeting its two ends gives an outer approximation. At most two cells contribute the gap."
sections:
  - id: background
    title: "The test interval may miss the grid boundaries"
  - id: grid
    title: "Build the two approximations"
  - id: boundary
    title: "Only cells at the ends can be partly used"
  - id: limits
    title: "Hold the grid fixed while the number of visits grows"
  - id: scope
    title: "The grid is chosen before the prefix cutoff"
question: "On the decimal tenths grid, what inner and outer cell unions approximate [0.31,0.34)? How many boundary cells are involved?"
answer: "There is no full tenth cell inside the interval, so the inner union is empty. The outer union is [0.3,0.4). Both endpoints lie in the same cell, so only one boundary cell is involved. Its length 0.1 is within the general two-cell bound 0.2."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, proof of Theorem 4.14, printed p. 90/PDF p. 108. Full local text checked for inner/outer radix-endpoint approximation. Explicit cell counts and limit order are reconstructed here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=108"
---

## The test interval may miss the grid boundaries {#background}

Suppose visit frequencies are known for all decimal tenths: $$[0,0.1),[0.1,0.2),\ldots$$. We want the share of visits to $$[0.23,0.67)$$. Its endpoints lie inside grid cells.

The full cells $$[0.3,0.4),[0.4,0.5),[0.5,0.6)$$ lie inside the target. Adding the two end cells gives the outer interval $$[0.2,0.7)$$. These two unions squeeze the target, and a finer grid makes the squeeze tighter.

## Build the two approximations {#grid}

Fix an integer base $$b\ge2$$ and a grid level $$m\ge1$$. The [radix cells]({{ '/fnd-16-cylinder-interval/' | relative_url }}) are

$$
[jb^{-m},(j+1)b^{-m}),\qquad j=0,\ldots,b^m-1.
$$

Each cell has length $$\delta=b^{-m}$$. Fix any target interval $$I=[u,v)$$ with $$0\le u<v\le1$$. Let $$I^-$$ be the union of cells wholly contained in $$I$$. Let $$I^+$$ be the union of cells that meet $$I$$. Then $$I^-\subseteq I\subseteq I^+$$. Either union is finite; the inner union may be empty.

## Only cells at the ends can be partly used {#boundary}

A cell meeting $$I$$ but not wholly inside it must contain one of its boundary cuts. There are at most two such cells. If both cuts lie in one cell, there is only one. If a cut already lies on a grid boundary, it creates no partial cell on that side.

Thus the difference between the outer and inner lengths is at most $$2\delta$$, and in particular

$$
|I|-2\delta\le|I^-|\le|I|\le|I^+|\le|I|+2\delta.
$$

Here vertical bars denote interval length or the total length of a finite disjoint cell union. The half-open convention assigns an exact grid-boundary point to one cell.

## Hold the grid fixed while the number of visits grows {#limits}

Let $$y_1,y_2,\ldots$$ be points in $$[0,1)$$. Suppose every fixed radix cell at every positive level has [visit frequency]({{ '/orb-02-uniform-distribution/' | relative_url }}) tending to its length. We will show the same for $$I$$.

Choose a tolerance $$\varepsilon>0$$, then choose $$m$$ so that $$2b^{-m}<\varepsilon/2$$. Keep this level fixed. Because $$I^-$$ and $$I^+$$ are finite unions of disjoint cells, their visit fractions tend to their lengths by addition of finitely many convergent counts. Thus some cutoff makes both errors less than $$\varepsilon/2$$ at every later prefix.

At those prefixes the target fraction is between these two union fractions. The length bounds then place it strictly between $$|I|-\varepsilon$$ and $$|I|+\varepsilon$$. This proves convergence to $$v-u$$ for the chosen interval.

## The grid is chosen before the prefix cutoff {#scope}

For a given tolerance we first selected a grid and then let the prefix size grow for that finite grid. We did not assume convergence for cells whose level changes with the prefix length. The argument is conditional on independently known cell-frequency limits; it transfers them to arbitrary intervals.

The source approximation is **source-checked**. The two-cell bound and explicit tolerance argument are **verified here**.
