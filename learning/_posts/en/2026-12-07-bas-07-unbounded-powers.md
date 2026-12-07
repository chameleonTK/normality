---
layout: "post"
published: true
title: "Why simple normality in unbounded power bases forces normality"
description: "Prove Long’s criterion by counting internal word starts in long aligned groups and bounding the starts that cross their boundaries."
lang: "en"
topic_id: "BAS-07"
translation_key: "bas-07"
edition: "rewritten"
permalink: "/bas-07-unbounded-powers/"
order: 540
stage: "foundations"
track: "BAS"
knowledge_status: "source-checked — 7 December 2026. Read Long (1957), Theorems 1–2, pp. 1164–1165, and reconstructed the unbounded-power implication with explicit boundary and prefix bounds."
prerequisites: ["BAS-02","FND-10"]
math: true
illustration: "unbounded-powers"
theme: "mint"
caption: "Inside a group of m digits, a word of length k has m−k+1 internal starts. Only k−1 starts per group can cross its right boundary."
sections:
  - id: background
    title: "Test bigger groups without asking for all their word frequencies"
  - id: statement
    title: "State the unbounded-exponent criterion"
  - id: internal
    title: "Count words inside one fixed group length"
  - id: crossing
    title: "Bound everything left out"
  - id: prefix
    title: "Cover all prefixes before enlarging the group length"
  - id: scope
    title: "The two parameter choices have different jobs"
question: "For a word of length k = 3, what happens to the omitted-start fraction as a tested exponent m grows? Why must m be held fixed during the prefix limit?"
answer: "There are k−1 = 2 crossing starts per group, giving fraction 2/m. This tends to zero as the available m grow without bound. For each chosen m, simple normality supplies limits for finitely many fixed base-bᵐ digits; it does not supply a joint limit where m grows with the prefix."
sources:
  - title: "Calvin T. Long (1957), Note on normal numbers, Theorem 1, printed p. 1164, and Theorem 2, p. 1165. Full local paper checked for the unbounded versus finite set of power exponents. The internal-word proof is reconstructed here."
    url: "https://doi.org/10.2140/pjm.1957.7.1163"
---

## Test bigger groups without asking for all their word frequencies {#background}

Simple normality in base $$b^m$$ says that each aligned group of $$m$$ ordinary digits occurs with frequency $$b^{-m}$$. It asks about single digits in that larger base.

If the tested group lengths become arbitrarily large, most starts of a short word lie completely inside a group. That observation lets us recover full normality in the original base.

## State the unbounded-exponent criterion {#statement}

Fix integer base $$b\ge2$$. Suppose $$E$$ is an unbounded set of positive integers and a number $$x$$ is simply normal in base $$b^m$$ for every $$m\in E$$. Long's criterion gives normality in base $$b$$.

The converse holds too: base-$$b$$ normality gives full normality in each positive power by BAS-03, hence simple normality there. We prove the substantive forward implication with a fixed short word.

## Count words inside one fixed group length {#internal}

Fix a word $$w$$ of length $$k\ge1$$, and choose a tested $$m\in E$$ with $$m\ge k$$. There are $$m-k+1$$ internal offsets where $$w$$ fits entirely inside one length-$$m$$ group.

At any one of these offsets, exactly $$b^{m-k}$$ of the $$b^m$$ possible group values contain $$w$$, since the remaining digits are free. Simple normality in base $$b^m$$ makes their total group frequency $$b^{m-k}b^{-m}=p$$, where $$p=b^{-k}$$.

Thus, among the first $$J$$ complete groups, the number of internal matches divided by $$mJ$$ tends to $$(m-k+1)p/m$$. The sum over offsets is finite, with $$m$$ fixed.

## Bound everything left out {#crossing}

Among the first $$mJ$$ ordinary starts, each group has at most $$k-1$$ starts whose word crosses its right boundary, including the final group's boundary. Their total count is between zero and $$(k-1)J$$.

Consequently the limiting lower and upper values of $$C_w(mJ)/(mJ)$$ lie between

$$
\frac{m-k+1}{m}p
\quad\text{and}\quad
\frac{m-k+1}{m}p+\frac{k-1}{m}.
$$

Equivalently, its distance from $$p$$ has upper limiting bound at most $$(k-1)/m$$.

## Cover all prefixes before enlarging the group length {#prefix}

For arbitrary $$N$$, write $$N=mJ+r$$ with $$0\le r<m$$. The all-start word count changes by at most $$r$$ between the two cutoffs. Also $$mJ/N\to1$$ for this fixed $$m$$. Therefore the same limiting bounds hold over every prefix length, not just complete groups.

Now the tested exponents are unbounded, so for any positive tolerance we can choose such an $$m$$ making $$(k-1)/m$$ arbitrarily small. Taking the prefix limit for that choice gives $$C_w(N)/N\to p$$. Since $$k,w$$ were arbitrary and fixed, full normality follows.

## The two parameter choices have different jobs {#scope}

The group exponent is chosen for the desired boundary error. Then the prefix length grows for the finitely many group frequencies at that exponent. The argument never assumes a convergence rate uniform in $$m$$.

The criterion is **source-checked** in Long. The internal-count, crossing-start and all-prefix reconstruction is **verified here**. The next topic treats why a finite collection of such tests cannot force the same conclusion.
