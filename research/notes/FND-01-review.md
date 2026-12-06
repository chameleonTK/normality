# FND-01 — Separate proof and editorial scope review

- **Date:** 5 December 2026 (Asia/Bangkok).
- **Task:** read-only review of the first rewritten English/Thai pair, requested under AGENTS.md workflow step 6. Only this review record was written by the reviewer; posts, shared includes and unrelated work were left untouched.
- **Files reviewed:** [English post](../../learning/_posts/en/2026-12-05-fnd-01-place-value.md), [Thai post](../../learning/_posts/th/2026-12-05-fnd-01-place-value.md), [shared illustration](../../learning/_includes/illustrations/place-value.svg), and the `place-value` case in [mascot paths](../../learning/_includes/illustrations/mascot-paths.svg).
- **Revision scope:** both posts were unpublished drafts (`published: false`) at review time. This review does not certify a later build, browser rendering or release.

## Findings

**No mathematical or scope blocker found.** Both posts introduce the same central subject: finite positional notation in a fixed integer base. The English opening uses thirteen objects; the Thai opening uses grouping six eggs. Each proceeds from ordinary whole-number arithmetic to fractional places, then to the finite weighted-sum formula. They are independently structured expositions rather than sentence-by-sentence translations.

1. **Verified here — arithmetic.** Independently evaluated 19 distinct numeral examples and checkpoint values using Python `fractions.Fraction`, including binary `1101`, `0.101`, `1101.101`, `101.01`, `110.1`, `110`, `110.11`, `1001`, and base-five `23` and `12.3`. Every stated value agrees exactly. In particular, the English answers are 5.25 and `110.1` in base two; the Thai answers are 7.6 and `1001` in base two. The common illustration's `5/8 = 0.625` in base ten and `0.101` in base two is correct.
2. **Verified here — hypotheses and notation.** Both specify a fixed integer `b ≥ 2`, integer digit values `0,…,b−1`, finite indices `m ≥ 0`, `r ≥ 1`, powers and reciprocals, and the meanings of both sums. Both explicitly handle the no-fraction case by omitting the second sum. Restriction to nonnegative finite numerals is stated. There is no unproved existence/uniqueness claim for arbitrary real expansions and no normality or base-transfer theorem is inferred.
3. **Verified here — positional zeros.** Internal-zero removal examples change value as stated; trailing fractional zeros preserve value. Carry/grouping explanations agree with the digit restriction. No infinite-tail equality or canonical-digit theorem is silently assumed.
4. **Source-checked — locator and scope.** Read the existing local full PDF, Bugeaud (2012), chapter 4 opening, equation (4.1), PDF page 96. The following PDF page 97 bears printed page 79 and the heading §4.1, confirming that the cited opening is printed page 78. Equation (4.1) states integer `b ≥ 2`, the digit alphabet and reciprocal-base fractional weights. The posts correctly attribute only those conventions to that source and label their finite arithmetic as local derivation. Bugeaud's additional non-eventually-maximal-digit convention is not needed for these finite numerals (which can be extended by zeros). No claim of having audited the book's later normality proofs is made.
5. **Verified here — pairing metadata.** Matching topic ID `FND-01`, key `fnd-01`, edition `rewritten`, order 10, empty prerequisites, explicit language, paired permalinks, five outline anchors and solved checkpoints are present. Both use the same illustration include, which selects the same distinct `place-value` pose. Both dates are explicitly 2026-12-05; public deployment is a separate matter.
6. **Verified here — editorial scope.** Both start from a familiar concrete question, introduce notation after examples, retain one central subject, and leave long division, infinite-expansion existence and ambiguity to separate topics. Thai wording is natural in its own sequence and preserves the mathematical content without requiring identical examples. No absent next-post URL or prerequisite link was introduced.

## Optional presentation refinement

**Low severity, nonblocking:** the illustration's bottom `1/2`, `1/4`, `1/8` labels sit below a horizontal divider, rather than directly below the individual binary digits. The equal values above are unambiguous and correct, but the lower row would explain place values more directly if the three binary fractional digits were explicitly aligned with these weights. This is a visual communication suggestion, not a mathematical correction; final browser/render inspection belongs to the main session.

## Gate and limits

The pair passes this separate mathematical/editorial review. Completion still requires the main session's root and subpath builds, artifact checks, lab tests, date/navigation/mascot checks and accurate recording of any browser limitation. Both drafts must stay unpublished until that review is complete. This language-model review is a review aid, not independent expert scrutiny, formal verification, reader testing or a Lean build. No research theorem status is changed.

## Final integration addendum — 5 December 2026

- **Verified here:** re-read the final shared illustration. Removing the lower weight-label row resolves the optional alignment concern; the correct five-eighths equality and common pose remain.
- **Verified here:** both posts now have `published: true` for inclusion in the local-ready artifact, with their explicit date unchanged at 2026-12-05. This field is not evidence of public deployment.
- **Main-session results reported to this reviewer:** root and `/normality` Jekyll builds and artifact checks passed with 34 pages and 953 internal links; all four lab tests passed. These technical runs were performed by the main agent, not independently rerun in this review.
- **Final scope:** no unresolved mathematical/editorial review finding remains. The browser host was unavailable, so fresh browser/mobile visual acceptance is not claimed. No proof source was changed, and this editorial review makes no Lean-build claim or research-status change.
