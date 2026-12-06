# Proof record — FND-06 two finite counting endpoints

- **Date/status:** 6 December 2026; contained-window convention **source-checked**, finite boundary comparison and its limit consequence reconstructed and **verified here**. No novelty or research-status change.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-06-counting-endpoints.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-06-counting-endpoints.md), authored in separate recorded sessions. Prerequisite FND-05 complete.
- **Precise statement:** fix integer base $b\ge2$, an infinite digit stream over $\{0,\ldots,b-1\}$, and a nonempty word $w$ of integer length $k\ge1$. For every integer $N\ge0$, let $A_w(N)$ count matching one-based starts $1\le j\le N$, and $B_w(N)$ count matching starts $1\le j\le\max(0,N-k+1)$. Then

  $$0\le A_w(N)-B_w(N)\le\min(N,k-1)\le k-1.$$

  For $N>0$, dividing both counts by $N$ bounds their absolute difference by $(k-1)/N$. For fixed $k,w$, if either ratio converges, both converge to the same value. This does not establish existence or a particular value of that limit.

## Source annotation

Read **Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_**, chapter 4 opening, unnumbered block-count definition after eq. (4.1), printed p. 78 / PDF p. 96, in the [existing full local PDF](../../library/Bugeaud%20%282012%29.pdf), R02/R34 in the [bibliography](../../library/REFERENCES.md). [Exact public page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). The source defines contained windows; its zero-based start $j$ becomes one-based $j+1$ here. The all-starts convention and comparison bound are explicitly defined/derived locally, not attributed to an uninspected printed theorem. Access: relevant full-text passage read on 6 December 2026. SHA-256 `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`.

Read the existing local **Niven & Zuckerman (1951), “On the definition of normal numbers,” _Pacific Journal of Mathematics_ 1(1), 103–109**, §§1–2, printed pp. 103–104 / PDF pp. 2–3, R48; [local scan](../../library/ON%20THE%20DEFINITION%20OF%20NORMAL%20NUMBERS.pdf), [DOI](https://doi.org/10.2140/pjm.1951.1.103). Local `pdfinfo` and text extraction opened the 11-page file; exact-title/first-places searches recovered the publisher's primary PDF. That passage distinguishes overlapping counts from prescribed residue classes of starts. It supplies context against confusing alignment with the finite endpoint question; its later equivalence proof is **not** imported into FND-06. No new reference/download or access gap was needed.

Local sources read: [RQ-01 conventions](RQ-01-proof-reconstructions.md#conventions), which use all starts below a zero-based cutoff; [LEAN-02 scope](LEAN-02-prefix-stability.md), which explicitly calls $N+k$ a safe dependency prefix one longer than the tight bound for positive word length. The one-based all-starts range 1–$N$ here is exactly zero-based 0–$N-1$. For $N\ge1$, its last window ends at $N+k-1$. No new Lean verification or transfer of a research theorem is claimed.

## Proof

The eligible starts of $B$ form a subset of those of $A$. The word predicate is identical on the common starts, so their count difference is nonnegative and counts only matching extra starts. There are exactly $N-\max(0,N-k+1)$ extras. If $N\ge k-1$, this equals $k-1$; otherwise it equals $N$. Each extra start contributes at most one, proving the bound for every $N\ge0$ without a subsequence restriction.

For positive $N$, divide by $N$; at fixed word length, $(k-1)/N\to0$. If $A_w(N)/N\to\ell$, use

$$\left|B_w(N)/N-\ell\right|\le\left|B_w(N)/N-A_w(N)/N\right|+\left|A_w(N)/N-\ell\right|.$$

Both terms tend to zero. Interchanging $A$ and $B$ proves the converse. The base and word stay fixed before this limit. There is no assumed equidistribution, no claimed existence of the limit, and no replacement of a denominator by a different window count.

## Controls and boundaries

- **English main example:** stream beginning `111011`, $w=11$, $N=5$ gives $A=3$, $B=2$; the extra match begins at five and ends at six.
- **Thai main example:** all-zero stream, $w=000$, $N=4$ gives $A=4$, $B=2$, attaining the $k-1=2$ bound.
- **English checkpoint:** alternating `010101…`, $w=010$, $N=4$ gives $A=2$, $B=1$.
- **Thai checkpoint:** periodic `110110…`, $w=11$, $N=4$ gives $A=2$, $B=1$ and attains the bound one.
- **Boundary cases:** $N=0$ gives two zero counts and is excluded from division; $N<k$ permits no contained window but may permit all-starts matches; $k=1$ gives equality at every cutoff. For $N\ge1$ the first $N$ digits alone may not determine $A$; lookahead through $N+k-1$ suffices.
- **Growing-word obstruction:** in the all-one binary stream, choose $w_N$ to be $N$ ones. For every $N\ge1$, $A_{w_N}(N)=N$ and $B_{w_N}(N)=1$. Ratios tend to one and zero. This shows the fixed-length hypothesis cannot simply be omitted; it does not claim all varying-length schedules fail. Forty exact instances passed.
- **Exhaustive finite controls:** 21,590 binary stream/word/cutoff configurations passed the exact finite and normalized bounds, with $N=0,\ldots,6$, $k=1,\ldots,4$, and every binary prefix through the necessary lookahead. All four worked/checkpoint counts passed independently. The written set-inclusion proof supplies the general result.
- **Other streams:** rational, sparse-zero irrational, Champernowne and Stoneham controls are all covered as streams by the finite set argument. No distribution assertion follows for any of them.

## Review and artifacts

- [x] Exact ranges and zero-/one-based conversion explicit; both conventions count overlaps.
- [x] Uniform finite bound holds for every cutoff and handles empty/short prefixes.
- [x] Common denominator $N$ and its positive-domain restriction explicit.
- [x] Fixed $k,w$ precede the limit; growing-length failure supplied.
- [x] Source convention distinguished from local derivation; no claim that this proves a normality limit.
- Separate proof/editorial findings: [session review](LEARN-20261206-review.md), a language-model review aid, not expert scrutiny or formal verification.

Unpublished draft date/math/XML checks and bilingual SVG parity passed. The new `counting-endpoints` pose and shared figure were rasterized/visually inspected at 1280×640: the final boxed `11` crosses the dashed five-digit boundary, and labels give $A=3,B=2$. This is illustration-only QA. The session's isolated browser host was unavailable; browser/mobile/MathJax visual acceptance remains unverified. Final required root/subpath build, link and lab results are recorded in the [learning log](../../learning/LOGS.md) after completion.
