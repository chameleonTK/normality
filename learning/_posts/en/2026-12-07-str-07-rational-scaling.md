---
layout: "post"
published: true
title: "Multiplying or dividing by a nonzero rational preserves normality"
description: "Integer multiplication follows from interval preimages; division needs a separate argument that turns a common cylinder bound into exact frequencies."
lang: "en"
topic_id: "STR-07"
translation_key: "str-07"
edition: "rewritten"
permalink: "/str-07-rational-scaling/"
order: 640
stage: "foundations"
track: "STR"
knowledge_status: "Source-checked — 7 December 2026: Bailey–Crandall (2001), Theorem 2.4, local PDF p. 6; Maxfield (1953), Theorem 6 pp. 194–195. Verified here: the scalar reconstruction using finite-window variance and interval images. No fresh formal build."
prerequisites: ["STR-06","PRO-04"]
math: true
illustration: "rational-scaling"
theme: "mint"
caption: "Multiplication by three folds the unit interval into three branches. Uniformity passes forward directly; proving division preserves normality requires the additional argument in the text."
sections:
  - id: background
    title: "Why division is the harder direction"
  - id: integer
    title: "Positive integers preserve orbit uniformity"
  - id: division
    title: "Division gives a common upper bound for every word"
  - id: lemma
    title: "Use longer words to sharpen that bound"
  - id: unsmooth
    title: "Return from window averages to the original frequency"
  - id: rational
    title: "Finish the rational theorem, including signs"
question: "Why does knowing that {3zₙ} is equidistributed not, for an arbitrary sequence, prove that {zₙ} is equidistributed?"
answer: "For example zₙ={nα}/3 with irrational α stays in [0,1/3), while {3zₙ}={nα} is equidistributed. The division proof needs the radix-orbit structure and the common cylinder bound, not a general inverse-map assertion."
sources:
  - title: "Bailey & Crandall (2001), Theorem 2.4, local PDF p. 6, rational scaling"
    url: "https://doi.org/10.1080/10586458.2001.10504441"
  - title: "Maxfield (1953), Theorem 6, pp. 194–195; classical rational linear transfer"
    url: "https://doi.org/10.2140/pjm.1953.3.189"
---

## Why division is the harder direction {#background}

A decimal multiplication such as $$x\mapsto3x$$ can produce carries throughout the expansion. Normality is nevertheless preserved. More generally, for fixed integer base $$b\ge2$$ and rational $$a\ne0$$,
$$
x\text{ normal in base }b
\quad\Longleftrightarrow\quad
ax\text{ normal in base }b.
$$
This is the rational-scaling theorem stated in the sources.

Multiplication by a positive integer is easy from Wall's orbit characterization. Division is not obtained by casually reversing that argument: a many-to-one map can hide a nonuniform distribution. We will supply the missing step using longer digit words.

## Positive integers preserve orbit uniformity {#integer}

For a positive integer $$m$$, the preimage of $$I=[u,v)\subset[0,1)$$ under $$T_m(z)=\{mz\}$$ is
$$
\bigcup_{j=0}^{m-1}\left[\frac{j+u}{m},\frac{j+v}{m}\right).
$$
These disjoint intervals have total length $$v-u$$. If $$\{b^n x\}$$ is equidistributed, so is $$T_m(\{b^n x\})=\{b^n mx\}$$. Wall's theorem gives normality of $$mx$$.

We have only proved the forward implication here. The preimage calculation does not show that uniformity of the image forces uniformity of an arbitrary input sequence.

## Division gives a common upper bound for every word {#division}

Let $$q\ge1$$ be an integer, assume $$x$$ normal, and put $$y=x/q$$. A base-$$b$$ word $$v$$ of length $$L$$ corresponds to a half-open cylinder interval $$I_v$$ of length $$b^{-L}$$. It appears at digit start $$n+1$$ exactly when $$z_n=\{b^n y\}\in I_v$$.

If $$z_n\in I_v$$, then $$\{b^n x\}=T_q(z_n)$$ belongs to $$T_q(I_v)$$. When $$q|I_v|<1$$, this image is an interval on the circle, possibly split at zero, of total length $$q|I_v|$$. When $$q|I_v|\ge1$$, use the trivial bound one.

Equidistribution of the orbit of $$x$$ therefore implies
$$
\limsup_{N\to\infty}\frac{C_y(v,N)}N\le q\,b^{-L}.
$$
The same constant $$q$$ works for **every** length and word. This upper bound is weaker than the required exact frequencies, but its common constant lets us recover them.

## Use longer words to sharpen that bound {#lemma}

Here is the auxiliary fact we need. Suppose a stream satisfies
$$
\limsup_{N\to\infty}\frac{C(v,N)}N\le C b^{-|v|}
$$
for every finite positive-length word, with one finite constant $$C$$ independent of the word and length. We will prove it is normal.

Fix a target word $$w$$ of length $$k$$ and write $$p=b^{-k}$$. Let $$I_n$$ indicate its occurrence at start $$n+1$$. For an integer $$H\ge1$$ set
$$
F_H(n)=\frac1H\sum_{j=0}^{H-1} I_{n+jk}.
$$
This tests $$H$$ disjoint length-$$k$$ blocks inside one word of length $$Hk$$.

Under the finite uniform distribution on all $$b^{Hk}$$ such long words, the tests are independent with success probability $$p$$. Thus the mean of the nonnegative function $$(F_H-p)^2$$ is $$p(1-p)/H$$.

For fixed $$H$$, express the empirical average of this function as a finite weighted sum of the frequencies of length-$$Hk$$ words. All weights are nonnegative. Applying the assumed upper bound to each word gives
$$
\limsup_{N\to\infty}\frac1N\sum_{n=0}^{N-1}(F_H(n)-p)^2
\le \frac{C p(1-p)}H.
$$
There is no interchange of an infinite sum with a limit.

## Return from window averages to the original frequency {#unsmooth}

The square of an average is at most the average of the squares, so
$$
\limsup_{N\to\infty}
\left|\frac1N\sum_{n=0}^{N-1}F_H(n)-p\right|
\le \sqrt{\frac{C p(1-p)}H}.
$$
For each shift $$jk$$, the sums of indicators at starts $$0,\ldots,N-1$$ and $$jk,\ldots,jk+N-1$$ differ by at most $$jk$$. Consequently
$$
\left|\frac1N\sum_{n=0}^{N-1}F_H(n)
-\frac1N\sum_{n=0}^{N-1}I_n\right|
\le\frac{k(H-1)}{2N}.
$$
First let $$N$$ tend to infinity with $$H,k$$ fixed. The original frequency has limsup absolute error at most $$\sqrt{Cp(1-p)/H}$$ for every $$H$$. Then let $$H$$ grow: the error must be zero.

This proves the auxiliary fact without assuming any of the desired exact frequencies. Applying it to the preceding bound with $$C=q$$ proves normality of $$x/q$$.

## Finish the rational theorem, including signs {#rational}

Write a nonzero rational as $$a=p/q$$ with $$q\ge1$$ and nonzero integer $$p$$. Divide by $$q$$ using the argument above, then multiply by $$|p|$$ using the integer preimage calculation.

If $$p<0$$, also reflect the orbit by $$z\mapsto\{-z\}$$. Reflection preserves interval lengths; possible endpoint visits have density zero for an equidistributed sequence, as follows by bounding them inside arbitrarily short intervals. Thus negation preserves normality too.

We have proved that $$x$$ normal implies $$ax$$ normal. Applying the same result to $$1/a$$ proves the reverse implication. Denominators may share factors with the base; no coprimality condition was used. The scalar zero is excluded because it sends every input to the nonnormal constant zero.

For example, normality of $$x$$ in base ten gives normality of $$-7x/12$$ in that same base. Combining with STR-06 also permits rational translations. The source theorem is **source-checked**, and the scalar proof above is **verified here**. The word length and all rational parameters stay fixed before the prefix limits; the proof asserts no uniform rate over them and no normality result for a previously unproved constant.
