---
layout: "post"
published: true
title: "Fractional parts and distance around the circle"
description: "Represent numbers modulo one in [0,1), and measure closeness across the cut between zero and one."
lang: "en"
topic_id: "ORB-01"
translation_key: "orb-01"
edition: "rewritten"
permalink: "/orb-01-fractional-circle/"
order: 370
stage: "foundations"
track: "ORB"
knowledge_status: "verified here — 7 December 2026. Reconstructed fractional-part arithmetic and circle distance using the source-checked modulo-one conventions in Bugeaud."
prerequisites: ["FND-01"]
math: true
illustration: "fractional-circle"
theme: "mint"
caption: "The endpoints 0 and 1 represent the same circle point. The shorter arc between 0.98 and 0.02 crosses that cut and has length 0.04."
sections:
  - id: background
    title: "A step can cross the endpoint"
  - id: fractional
    title: "Discard the integer part by taking the floor"
  - id: modulo
    title: "Identify numbers differing by a whole number"
  - id: distance
    title: "Choose the shorter of the two arcs"
  - id: example
    title: "Compare line distance and circle distance"
question: "What is the fractional part of −7/4? What is its circle distance from the point represented by 9/10?"
answer: "The floor of −7/4 is −2, so its fractional part is 1/4. The absolute representative difference from 9/10 is 13/20, while the other arc has length 7/20. The circle distance is therefore 7/20."
sources:
  - title: "Yann Bugeaud (2012), Distribution Modulo One and Diophantine Approximation, notation and Chapter 1, especially Definition 1.1, printed p. 1/PDF p. 19. Full local text checked for the fractional-part and modulo-one setting. The elementary arithmetic and circle-distance examples are derived here."
    url: "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=19"
---

## A step can cross the endpoint {#background}

Starting at 0.98 on a track of length one, move forward 0.04 and wrap around. The new position is 0.02. These two positions are close along the track even though their coordinates in the interval differ by 0.96.

To describe this precisely, we need a rule for discarding whole turns and a distance that allows crossing the cut.

## Discard the integer part by taking the floor {#fractional}

The floor $$\lfloor x\rfloor$$ is the greatest integer at most the real number $$x$$. Its **fractional part** is $$\{x\}=x-\lfloor x\rfloor$$, which always lies in $$[0,1)$$. This interval includes zero and excludes one.

For example, $$\{3.27\}=0.27$$ and $$\{-0.2\}=0.8$$, since $$\lfloor-0.2\rfloor=-1$$. The floor moves downward on the number line. At an integer the fractional part is zero.

## Identify numbers differing by a whole number {#modulo}

We regard $$x$$ and $$y$$ as the same point **modulo one** when $$x-y$$ is an integer. Each such collection has exactly one representative in $$[0,1)$$, namely the fractional part. Visualizing these points on a circle identifies the endpoints 0 and 1.

Integer shifts do not change a fractional part. More generally, $$\{x+y\}=\{\{x\}+\{y\}\}$$: subtracting the integer parts of $$x$$ and $$y$$ changes their sum only by an integer. Thus $$\{0.98+0.04\}=0.02$$ gives the wrapped movement.

## Choose the shorter of the two arcs {#distance}

For representatives $$u,v\in[0,1)$$, put $$d=|u-v|$$. The two arc lengths connecting them are $$d$$ and $$1-d$$. Their **circle distance** is

$$
d_{\mathbb T}(u,v)=\min(|u-v|,1-|u-v|).
$$

Equivalently, for arbitrary real representatives $$x,y$$,

$$
d_{\mathbb T}(x,y)=\inf_{m\in\mathbb Z}|x-y-m|.
$$

Here $$\mathbb Z$$ is the set of integers and the infimum is the smallest attainable distance to an integer. Subtract the floors first. The remaining difference lies between −1 and 1, where the nearest integer is among −1, 0 and 1. This gives the same shorter-arc formula, independently of the original representatives.

## Compare line distance and circle distance {#example}

For 0.98 and 0.02 the two arc lengths are 0.96 and 0.04, so the circle distance is 0.04. For 0.2 and 0.7 both arcs have length 0.5. In general the circle distance lies between 0 and $$1/2$$ and is zero exactly when the two real representatives differ by an integer.

These facts explain how coordinates can jump at the cut while the circle position moves a short distance. The modulo-one setting is **source-checked**, and the formulas and examples are **verified here**.
