# Proof record — FND-03 expansion ambiguity and canonical choice

- **Date/status:** 6 December 2026; established convention **source-checked**, elementary arguments reconstructed and **verified here**. No novelty, external proof import or theorem-ledger change.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-03-expansion-choice.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-03-expansion-choice.md). Separate writing sessions recorded in the learning log. English starts with decimal quarters; Thai starts with binary halves.
- **Statement:** fix an integer $b\ge2$. Two distinct fractional digit expansions of the same $u\in[0,1)$ must coincide up to some position $m-1$, differ by one at position $m$, and thereafter have the smaller-at-$m$ string equal to $b-1$ in every position and the larger-at-$m$ string equal to zero. Each $u$ has exactly one expansion that is not eventually all $b-1$. For a real $x$, first fix its integer part as $\lfloor x\rfloor$.
- **Prerequisite:** FND-01 place values. Finite arithmetic, floor and the limit of a geometric remainder are explained in each post. FND-02 is not silently required.

## Source annotation

Read R02/R34, **Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_**, chapter 4 opening, eq. (4.1), printed p. 78 / PDF p. 96, in the [existing complete local PDF](../../library/Bugeaud%20%282012%29.pdf). [Exact public PDF page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). Access/date: local extraction and existing public source checked on 6 December 2026. Local SHA-256 `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`. Its convention requires infinitely many digits different from $b-1$, equivalent to not being eventually all $b-1$. This is the precise scope of the source attribution; no reading of every proof in the book is claimed.

Consulted the [foundations wiki](../../wiki/01-foundations.md), [T43 record](../THEOREM-LEDGER.md), [radix word-count note](RQ-14-radix-word-counts.md) and the existing `Radix.lean` source for project conventions. No Lean result is transferred or newly certified; no import, new reference/download or source-access gap was needed. The ambiguity proof and floor construction below are written out as elementary reconstructions.

## Proof reconstruction

For integers $N>m\ge0$, telescope $(b-1)b^{-j}=b^{-(j-1)}-b^{-j}$ to get

$$\sum_{j=m+1}^N(b-1)b^{-j}=b^{-m}-b^{-N}.$$

At fixed $b,m$, let $N$ tend to infinity; the infinite maximal tail equals $b^{-m}$. Every finite truncation remains short by exactly $b^{-N}$. Taking $m=0$ includes the integer-boundary equality. Taking $m\ge1$ lets a nonzero terminating digit be reduced by one and followed by a maximal tail.

Suppose two expansions of the same fractional value first differ at $m$, with $a_m<c_m$. Their later-digit compensation equals $(c_m-a_m)b^{-m}\ge b^{-m}$. Each later difference is at most $b-1$, so the whole compensation is at most the maximal tail $b^{-m}$. Thus the digit gap is one and every later difference is maximal. A deficit at any single later position is a fixed positive contribution that all other positions, already bounded by their maxima, cannot offset. This proves the stated classification and uniqueness under the nonmaximal-tail convention. It assumes the same fixed integer part; the integer-boundary case is handled separately before fixing $u\in[0,1)$.

For existence let $F_n=\lfloor b^n u\rfloor$ and $d_n=F_n-bF_{n-1}$, $n\ge1$. Since $F_0=0$ and $bF_{n-1}\le b^n u<bF_{n-1}+b$, these are legal digits. Weighted cancellation gives $S_n=F_n/b^n$, and floor bounds give $0\le u-S_n<b^{-n}$ for every positive $n$. Hence $S_n\to u$. An eventually maximal tail after $m\ge1$ would instead force $u-S_m=b^{-m}$, contradicting that strict bound. If all digits were maximal from the start, their sum would be one, contradicting $u<1$. The constructed expansion therefore satisfies the convention.

## Controls and quantifier audit

- **Finite versus infinite:** finite binary `0.0111` is $7/16<1/2$; its infinite continuation with ones has value $1/2$. Finite decimal truncations of `0.24999…` differ from $1/4$ by $10^{-N}$ for each $N\ge2$.
- **Checkpoint values:** ternary `0.12222…` equals $2/3$, canonical `0.2000…`; finite `0.1222` is $53/81$, short by $1/81$. Base-five `0.124444…` equals $8/25$, canonical `0.13000…`; finite `0.1244` is $199/625$, short by $1/625$.
- **Zero/integer boundaries:** zero has no smaller digit from which to borrow a unit; all-zero digits are canonical. One is represented by integer part one and zero fractional digits, while the maximal fractional stream sums to one. No canonical fractional value equal to one is allowed.
- **Exact arithmetic:** 630 finite geometric identities checked across bases 2–16; 37,800 rational floor-prefix checks passed across bases 2, 3, 5, 10 and 16, all $0\le p<q\le35$, and lengths 1–12. Both solved checkpoint deficits passed exact Fraction arithmetic. The proof supplies the general statement; finite checks are controls.
- **Scope:** a repeating nonmaximal stream, a sparse-zero irrational stream or a normal construction can be compared by the same first-difference argument. No claim about their limiting digit frequencies is made. All limits keep base and tail-start fixed. No carry estimate, normality criterion or pointwise constant result is assumed.

## Review and artifacts

- [x] Tail identity follows from a finite formula and an all-prefix limit.
- [x] Ambiguity classification includes the necessary extremal equality conditions.
- [x] Canonical existence and uniqueness are separate arguments, both supplied.
- [x] Boundary $m=0$, zero, fixed integer part and excluded fractional endpoint one handled.
- [x] Matching mathematical scope; different language examples/checkpoints intentionally retained.
- Separate proof/editorial review is in [session review](LEARN-20261206-review.md); model agreement is not formal verification or expert scrutiny.

Both drafts use the same `expansion-choice` SVG and distinct pose. Drafts were built with `--unpublished` for markup checks: valid XML, byte-identical bilingual figures, fixed date 2026-12-06, inline/display MathJax delimiters and solved checkpoint markup passed. The standalone 1280×640 illustration raster was visually inspected; no browser/mobile review is implied. Final root/subpath build and lab outcomes are recorded in the [learning log](../../learning/LOGS.md) when the pair passes its gate. No research proof source was changed.
