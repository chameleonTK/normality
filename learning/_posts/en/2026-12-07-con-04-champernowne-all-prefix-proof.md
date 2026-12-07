---
layout: "post"
published: true
title: "A direct proof of Champernowne normality at every prefix"
description: "Periodic slot counts handle a partially completed band; joins and an unfinished numeral then contribute vanishing errors."
lang: "en"
topic_id: "CON-04"
translation_key: "con-04"
edition: "rewritten"
permalink: "/con-04-champernowne-all-prefix-proof/"
order: 700
stage: "foundations"
track: "CON"
knowledge_status: "Verified here — 7 December 2026: modern digit-position proof, including arbitrary prefixes and explicit constants. Source-checked: Champernowne (1933), Theorem III statement p. 255/proof p. 259, and local RQ-01 §5. This is not a reproduction of the historical proof."
prerequisites: ["CON-02","CON-03","ORB-11"]
math: true
illustration: "champernowne-all-prefix-proof"
theme: "mint"
caption: "A prefix can contain complete short bands, only part of the current band, and part of one final numeral. The proof controls all three, rather than only full-band endpoints."
sections:
  - id: background
    title: "The difficult cutoff need not end with a numeral"
  - id: slot
    title: "Count one slot over any contiguous run"
  - id: band
    title: "Add the slot errors and the digit-length bands"
  - id: joins
    title: "Compare internal slots with all counted starts"
  - id: normalize
    title: "The preceding complete band supplies the denominator"
  - id: conclusion
    title: "Apply the proof separately to every fixed word"
question: "Why is it insufficient to verify the frequency only at the ends of complete m-digit bands? Which step in this proof handles a prefix halfway through such a band?"
answer: "Convergence on selected endpoints need not control intermediate frequencies. The periodic slot estimate applies to any contiguous run of completed m-digit numerals, so it handles a partial band; the remaining incomplete numeral is bounded separately by its length M."
sources:
  - title: "Champernowne (1933), Theorem III, statement p. 255, proof p. 259; classical theorem, modern reconstruction here"
    url: "https://doi.org/10.1112/jlms/s1-8.4.254"
  - title: "Copeland & Erdős (1946), p. 857, fixed-base integer concatenation as a special case"
    url: "https://doi.org/10.1090/S0002-9904-1946-08657-7"
---

## The difficult cutoff need not end with a numeral {#background}

We already know the exact internal counts across a complete band of equal-length numerals, and we have bounded starts crossing joins. But a reader may stop halfway through the band $$100,\ldots,999$$, or halfway through the numeral $$573$$ itself.

Full normality requires the correct frequencies at **every** sufficiently long prefix. Complete-band endpoints alone are not enough. We will strengthen the slot count to an arbitrary contiguous run of equal-length numerals, then keep the unfinished final numeral in the error.

Fix integer base $$b\ge2$$ and the stream defining $$C_b$$. Fix a word $$w$$ of length $$k\ge1$$, with integer value $$v\in\{0,\ldots,b^k-1\}$$, allowing leading zeros within this test word. Write $$p=b^{-k}$$. The goal is to prove its count $$C(w,N)$$ at starts $$1,\ldots,N$$ satisfies $$C(w,N)/N\to p$$.

## Count one slot over any contiguous run {#slot}

Consider a contiguous run of $$A$$ ordinary $$m$$-digit integers, with $$m\ge k$$. Specify an internal slot by the number $$s$$ of digits to the right of the tested word, where $$0\le s\le m-k$$.

The numeral of integer $$n$$ has $$w$$ in that slot exactly when
$$
\left\lfloor\frac{n}{b^s}\right\rfloor\bmod b^k=v.
$$
As an indicator in the integer $$n$$, this condition has period $$P_s=b^{s+k}$$ and exactly $$b^s$$ hits per period.

Divide the contiguous run into full periods of length $$P_s$$ starting from its own first integer, followed by a remainder shorter than $$P_s$$. Every full period contributes its exact expected count, and the remainder's error has magnitude at most $$P_s$$. Thus the slot count differs from $$Ap$$ by at most $$b^{s+k}$$.

The argument remains valid for the leading slot. We count only the actual ordinary numeral run, without introducing leading-zero numerals; any resulting leading bias is covered by this estimate.

## Add the slot errors and the digit-length bands {#band}

Summing over internal slots gives
$$
\left|I_{\mathrm{run}}(w)-pA(m-k+1)\right|
\le\sum_{s=0}^{m-k}b^{s+k}
\le\frac{b^{m+1}}{b-1}.
$$
The run may be an entire band or just its initial part. If $$m<k$$, it has no internal slots.

Now choose a prefix length $$N$$. Let $$r$$ be the number of fully completed numerals, let $$L_r$$ be their total digit length, and write
$$
N=L_r+R,\qquad 0\le R<\ell_{r+1}.
$$
Here $$\ell_{r+1}=M$$ is the length of the next numeral, even if $$R=0$$. Completed numerals in each digit-length band form a contiguous run, and all have lengths at most $$M$$.

Summing the previous error over lengths at most $$M$$ gives an error $$E$$ bounded by
$$
E\le\frac{b^{M+2}}{(b-1)^2}=D_b b^M,
\qquad D_b=\frac{b^2}{(b-1)^2}.
$$

## Compare internal slots with all counted starts {#joins}

Let $$I_r(w)$$ be the total within-numeral count in the completed numerals, and let
$$
Q_r=\sum_{j=1}^{r}\max(\ell_j-k+1,0)
$$
be the number of their internal slots. We have proved $$|I_r(w)-pQ_r|\le E$$.

For each numeral, the difference between its length and its internal-slot count is at most $$k-1$$, including numerals shorter than $$k$$. Therefore
$$
0\le L_r-Q_r\le(k-1)r.
$$
The boundary lemma also gives
$$
0\le C(w,N)-I_r(w)\le(k-1)r+R.
$$
It includes the join after the last completed numeral and all starts in the incomplete part.

Combining these inequalities, including the change from $$L_r$$ to $$N$$, yields
$$
|C(w,N)-pN|
\le E+(1+p)(k-1)r+(1+p)R
\le E+2(k-1)r+2R.
$$
No uncounted crossing-window term has been discarded.

## The preceding complete band supplies the denominator {#normalize}

For $$M\ge2$$, every $$(M-1)$$-digit numeral has already been completed. Hence
$$
N\ge (M-1)(b-1)b^{M-2}.
$$
Also $$r<b^M$$ and $$R<M$$. Consequently
$$
\left|\frac{C(w,N)}N-p\right|
\le
\frac{[D_b+2(k-1)]b^M+2M}
     {(M-1)(b-1)b^{M-2}}.
$$
The contribution proportional to $$b^M$$ is a constant depending on $$b,k$$ divided by $$M-1$$. The other contribution tends to zero as well.

As $$N\to\infty$$, the next numeral length $$M$$ tends to infinity. Thus the frequency error tends to zero at every prefix. This proves the desired limit for the fixed word.

## Apply the proof separately to every fixed word {#conclusion}

The base and word length stayed fixed throughout; all constants are allowed to depend on them. Repeating the proof for each positive length and each word gives normality of $$C_b$$ in the base used to construct it.

For $$k=1$$ the join term vanishes, as it should. Leading-zero test words, short early numerals, prefixes exactly at numeral boundaries and prefixes inside a numeral are all covered. The proof's full-prefix control also avoids the balanced-endpoint pitfall discussed earlier.

The classical result is **source-checked**. This complete modern digit-position reconstruction is **verified here**, following the local proof record rather than claiming to reproduce Champernowne's original padded-list argument. It establishes fixed-base normality, not an independent-base or absolute-normality conclusion. No new proof-assistant build is claimed.
