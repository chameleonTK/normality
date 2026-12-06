# Proof record — FND-04 the canonical digit shift

- **Date/status:** 6 December 2026; source conventions **source-checked**, exact identities reconstructed and **verified here**. No new theorem, external import or Lean-build claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-04-digit-shift.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-04-digit-shift.md). Separate writing passes; different openings, worked examples and solved checkpoints. Prerequisite FND-03 is complete.
- **Precise statement:** fix an integer $b\ge2$. For $u\in[0,1)$, define $T_b(u)=\{bu\}$. If $u$ has canonical digits $d_1,d_2,\ldots$ (not eventually all $b-1$), then $T_b(u)$ has canonical digits $d_2,d_3,\ldots$. For every integer $n\ge0$ and real $x$, with $u=\{x\}$,

  $$T_b^n(u)=\{b^n x\},\qquad d_{n+1}=\lfloor b\{b^n x\}\rfloor.$$

- **Assumptions:** ordinary place values, floor/fractional part, canonical uniqueness from FND-03 and preservation of a convergent-series limit under fixed scalar multiplication. No equidistribution or cancellation estimate is assumed.

## Source annotation

**Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_**, chapter 4 opening, eq. (4.1), printed p. 78 / PDF p. 96. R02/R34 in the [bibliography](../../library/REFERENCES.md); [existing full local PDF](../../library/Bugeaud%20%282012%29.pdf) and [public exact-page link](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). Read the relevant full-text passage in this 6 December source pass. It supplies fixed-base weights and the non-eventually-maximal convention, not an attributed new proof of every shift identity below. SHA-256: `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`.

Local context: [wiki foundations](../../wiki/01-foundations.md), T43 in the [ledger](../THEOREM-LEDGER.md), the [radix word-count record](RQ-14-radix-word-counts.md) and `lean/Normality/Radix.lean` were inspected. These identify consistent project conventions. No formal result is imported, rebuilt or axiom-certified in this editorial task; existing theorem status stays unchanged. No new reference/download or source-access blocker was needed.

## Proof reconstruction

Scale finite truncations by $b$ and pass to their limit to obtain $bu=d_1+v$, where $v=\sum_{j\ge1}d_{j+1}b^{-j}$. Legal digits give $0\le v\le1$. The upper bound can be attained only if every tail digit is $b-1$; canonical digits exclude that, so $v<1$. Therefore $\lfloor bu\rfloor=d_1$ and $\{bu\}=v$.

Deleting a finite prefix preserves the property “not eventually all $b-1$.” The tail is thus the canonical expansion of $v$ by FND-03 uniqueness. This proves the one-step identity, including zero/terminating values.

For every real $y$, $b\{y\}=by-b\lfloor y\rfloor$ differs from $by$ by an integer because $b$ is an integer. Taking fractional parts gives $\{b\{y\}\}=\{by\}$. Starting with $T_b^0(u)=u=\{u\}$, induction proves $T_b^n(u)=\{b^n u\}$ for every $n\ge0$. For $u=\{x\}$, the difference $b^n(x-u)=b^n\lfloor x\rfloor$ is an integer, yielding the formula for any real $x$. Applying the one-step floor identity to the $n$th tail gives digit $d_{n+1}$.

All parameters remain fixed in these identities. This is an exact finite-iterate statement, with no asymptotic frequency conclusion. The only infinite-sum operation scales convergent finite truncations by one fixed factor.

## Controls and boundary audit

- **English worked chain:** binary $5/8\to1/4\to1/2\to0$, emitting digits 1, 0, 1.
- **Thai worked chain:** decimal $0.3075\to0.075\to0.75\to0.5\to0$, emitting digits 3, 0, 7, 5. Adding the whole part 13 does not change the canonical fractional digits.
- **Solved checkpoints:** ternary $u=5/9$ shifts to $2/3$, then zero, emitting 1 and 2; binary $u=3/8$ shifts to $3/4$, then $1/2$, emitting 0 and 1.
- **Noncanonical controls:** the raw deletion from decimal `0.0999…` or `0.1999…` gives `0.999…=1`, whereas the correct fractional-part map at the corresponding terminating point gives zero. The texts explain why the canonical convention is necessary.
- **Signed/zero/integer controls:** 48,000 exact Fraction iterate/digit checks passed across bases 2, 3, 5, 10 and 16, denominators 1–30, numerators $-q\le p\le q$, and $n=0,\ldots,9$. Each checks the iterated fractional part and the equivalent floor difference. This includes negative reals, zero, integers, endpoints and unreduced rationals. All four worked/checkpoint chains passed independently.
- **Infinite-stream scope:** the symbolic proof applies equally to sparse, periodic or normal digit streams once their canonical expansion is fixed. It does not certify a frequency for any such stream. A rational reaching zero is a useful control against confusing digit dynamics with equidistribution.

## Review and artifact gate

- [x] Canonical-tail bound is strict; no accidental endpoint at one.
- [x] Tail remains canonical; uniqueness justifies identifying its digits.
- [x] Digit index is $n+1$ after $n$ shifts, including $n=0$.
- [x] Integer-base hypothesis used explicitly for fractional-part nesting.
- [x] Integer part and signed real inputs handled through $u=\{x\}$.
- [x] One central topic; no normality or base-transfer inference.
- Separate proof/editorial review: [session review](LEARN-20261206-review.md). It is a review aid, not expert scrutiny or formal verification.

Unpublished draft build passed date, MathJax-delimiter and XML/byte-identical bilingual-figure checks. The shared new `digit-shift` pose and SVG were rasterized/visually inspected with the standalone Swift/AppKit file renderer at 1280×640. This is an illustration-only review. The isolated browser host was unavailable in this session; browser/mobile layout and MathJax typesetting remain unverified. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) when the pair is marked complete. No research source or proof-status row was changed.
