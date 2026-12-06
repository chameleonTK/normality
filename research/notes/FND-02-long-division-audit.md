# Proof record — FND-02 long division as a digit algorithm

- **Date/status:** 6 December 2026 (Asia/Bangkok); elementary reconstruction, **verified here** by the derivation below and exact arithmetic controls. Editorial review and final artifact acceptance are recorded in the learning log.
- **Deliverables:** [English](../../learning/_posts/en/2026-12-06-fnd-02-long-division.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-02-long-division.md). Each was authored in a separate recorded writing pass, with independent examples and order of explanation.
- **Scope:** fix an integer $b\ge2$ and integers $q\ge1$, $0\le p<q$. Starting at $r_0=p$, ordinary integer division uniquely determines

  $$b r_n=q d_{n+1}+r_{n+1},\qquad 0\le r_{n+1}<q.$$

  For each integer $n\ge1$, the emitted digits lie in $\{0,\ldots,b-1\}$ and satisfy

  $$\frac pq=\sum_{j=1}^n\frac{d_j}{b^j}+\frac{r_n}{q b^n}.$$

- **Assumptions:** finite integer division, positional weights from FND-01, elementary convergence of $b^{-n}$ to zero with fixed $b$. No coprimality, normality, probabilistic independence or joint-limit assumption.

## Source annotation — source-checked

Read the existing local [Bugeaud (2012) full PDF](../../library/Bugeaud%20%282012%29.pdf), chapter 4 opening, equation (4.1), printed p. 78 / PDF p. 96. R02/R34 in the [bibliography](../../library/REFERENCES.md); [public full-text page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). SHA-256: `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`. Accessed on 6 December 2026 through local PDF extraction; the existing public PDF also opened. Searches using “b-ary expansion,” the equation locator and rational/periodic expansion variants recovered existing sources. No new reference was adopted or needed; no FND-02 source-access gap remains.

That passage supplies the fixed integer base, digit alphabet and reciprocal-base expansion convention; it is **not** cited as a printed proof of the remainder recurrence. The local [RQ-05 §1](RQ-05-denominators.md#1-fixed-parameters-and-the-remainder-orbit) supplies the project recurrence, rederived here rather than imported as a new proof claim. Also consulted [wiki foundations](../../wiki/01-foundations.md). The chapter's later normality theorems and external claims are outside this task.

## Proof

Inductively $0\le r_n<q$. Hence $0\le b r_n<bq$, so its quotient on division by $q$ is between zero and $b-1$. The division remainder lies in the same interval $[0,q)$, preserving the induction hypothesis. The floor expressions in the posts are precisely this unique integer division.

Divide the one-step equation by $q b^{n+1}$ to obtain

$$\frac{r_n}{q b^n}=\frac{d_{n+1}}{b^{n+1}}+\frac{r_{n+1}}{q b^{n+1}}.$$

The claimed finite identity is true at $n=0$ with empty sum. Replacing the last term by this equality proves it at every next step. The error therefore belongs to $[0,b^{-n})$ for **each** positive $n$, with no subsequence restriction. At fixed base $b\ge2$, the upper bound tends to zero, proving that the truncations converge to $p/q$. No limit interchange is needed.

If a remainder is zero, all later remainders and digits are zero. If a remainder returns to a previous value, the subsequent digit/remainder sequence repeats because the division rule is deterministic. The posts use this only to justify their displayed examples; a full eventual-periodicity characterization is reserved for its own topic.

## Exact controls and falsification scope

Python `fractions.Fraction` checks passed for all six displayed/checkpoint remainder chains:

| Fraction/base | Digits checked | Remainders, including the initial value |
|---|---|---|
| $1/7$, base 10 | 142857 | 1, 3, 2, 6, 4, 5, 1 |
| $3/8$, base 2 | 011 | 3, 6, 4, 0 |
| $5/12$, base 10 | 4166 | 5, 2, 8, 8, 8 |
| $5/8$, base 2 | 101 | 5, 2, 4, 0 |
| $1/6$, base 10 | 166 | 1, 4, 4, 4 |
| $2/7$, base 2 | 010 | 2, 4, 1, 2 |

The English checkpoint's exact error is $1/15000$; the Thai checkpoint's is $1/28$. Further exact tests covered every $0\le p<q\le30$ in each of bases 2, 3, 5, 10 and 16: **2,325 cases × 12 prefixes**, checking legal digits, the exact identity and the strict error bound at each prefix. These include $p=0$, $q=1$, unreduced fractions, terminating and periodic examples. They check arithmetic; the proof above supplies the general statement.

Negative fractions and improper fractions are explicitly handled by the scope restriction/separation of the whole part. The recurrence as written is not silently applied outside $0\le p<q$. Sparse-zero irrational, Champernowne and Stoneham examples are outside the rational-input hypothesis; no irrational-distribution result is inferred. A rational with a long or apparently balanced prefix still receives only its exact remainder certificate, not a normality conclusion.

## Review and integration

- [x] Fixed base and integer hypotheses explicit; no reduction requirement needed.
- [x] Digit bounds, zero/repeated remainders and finite indexing checked.
- [x] Exact tail controls all prefixes; no circular distribution criterion.
- [x] Source attribution limited to the exact passage read; derived steps identified.
- [x] Separate English/Thai writing passes recorded; examples and checkpoint values independently checked.
- Separate proof/editorial review: [session review](LEARN-20261206-review.md), a language-model review aid, not expert scrutiny or formal verification. No Lean file or theorem-ledger status is changed.

The shared remainder-chain SVG was parsed, compared byte-for-byte between languages, rasterized with the standalone Swift/AppKit file renderer and visually inspected at 1280×640. The full mascot, remainder arrows, output digits and explicit base subscript are visible. This illustration-only review does not certify browser/mobile layout or MathJax typesetting. Final root/subpath builds, route/link checks and lab results are recorded in [learning log](../../learning/LOGS.md).
