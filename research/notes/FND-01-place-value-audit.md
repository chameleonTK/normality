# Proof/source record — FND-01 positional notation

[Learning backlog](../../learning/BLOG_TODOS.md) · [Learning log](../../learning/LOGS.md) · [Separate review](FND-01-review.md)

- **ID / date / status:** FND-01; 5 December 2026 (Asia/Bangkok); established conventions, elementary local derivations, editorial pair completed locally. No novelty or new research-theorem claim.
- **Deliverables:** [English](../../learning/_posts/en/2026-12-05-fnd-01-place-value.md) and [Thai](../../learning/_posts/th/2026-12-05-fnd-01-place-value.md), independently authored in successive, separately recorded writing passes. They have different openings, worked examples and checkpoints.
- **Precise scope:** for each fixed integer base $b\ge2$, evaluate a finite numeral with integer digits in $\{0,\ldots,b-1\}$. For integers $m\ge0$ and $r\ge1$, its nonnegative value is

  $$x=\sum_{i=0}^{m}a_i b^i+\sum_{j=1}^{r}d_jb^{-j}.$$

  Whole-number positions count leftward from $a_0$; fractional positions count rightward from $d_1$. An integer-only numeral omits the point and second sum. This is the finite positional convention, not a proof of existence or uniqueness of arbitrary real expansions.
- **Assumptions:** familiar finite arithmetic and fractions; nonnegative values; a single fixed base while reading each numeral. No limiting frequency, probability model, normality, irrationality or base-transfer hypothesis is used.

## Source annotation — source-checked

**Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_, Cambridge University Press**, R02/R34 in the [existing bibliography](../../library/REFERENCES.md). Read the chapter 4 opening, equation (4.1), printed p. 78 / PDF p. 96, in the existing [local full text](../../library/Bugeaud%20%282012%29.pdf). The following PDF page 97 is printed p. 79 and begins §4.1; the equation itself precedes that section. Its statement fixes an integer base at least two, digit values from zero to $b-1$, and reciprocal-base fractional weights. The book also chooses the expansion not eventually equal to $b-1$; a finite fractional string extended by zeros respects that choice. Neither post needs an infinite-expansion uniqueness argument.

- **Public source:** [existing full-text PDF, exact page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96).
- **Source revision:** 2012 monograph; inspected local file SHA-256 `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`.
- **Access/date:** local complete 318-page PDF opens through `pdfinfo`; relevant passage extracted through `pdftotext`; existing public PDF link also opened on 5 December 2026. This session read the relevant passage, not every proof in the book.
- **Search scope:** exact/source-specific searches for Bugeaud's base-$b$ / b-ary expansion and chapter 4 conventions recovered the existing PDF. No new reference was needed, no duplicate was downloaded, and no source-access blocker remains for FND-01.
- **Local context consulted:** [wiki foundations](../../wiki/01-foundations.md), L00.1 in [reading tasks](../../learning/BLOG_TODOS.md#reader-milestones), [radix word-count record](RQ-14-radix-word-counts.md), and [radix/prefix record](LEAN-prefix-and-radix.md). These supplied project notation and scope; no existing Lean theorem or external normality claim is transferred to the posts.

## Finite derivation — verified here

Each step left multiplies the unit size by $b$; each step right divides it by $b$. Repeating this finitely gives weights $b^i$ and $b^{-j}$. Adding the digit contributions gives the displayed rule. A collection of $b$ units in one place equals a single unit in the next because $b\,b^i=b^{i+1}$. Keeping digits below $b$ is consistent with that grouping rule. An internal zero contributes nothing but preserves the weights assigned to following digits. Appending a fractional zero adds only the term $0/b^{r+1}$.

The English examples evaluate thirteen as binary `1101`, five eighths as decimal `0.625` and binary `0.101`, and their combined value `1101.101`. The checkpoint evaluates binary `101.01` as $21/4=5.25$ and writes $6.5$ as binary `110.1`.

The Thai treatment groups six objects as binary `110`, evaluates base-five `23` as thirteen, and evaluates binary `0.11` and decimal `0.75` as $3/4$. Its checkpoint evaluates base-five `12.3` as $38/5=7.6$ and writes nine as binary `1001`. The shared figure gives the same correct five-eighths equality in both languages.

## Counterexample search and boundary audit

- **Rational/finite controls:** exact Python `fractions.Fraction` arithmetic passed for 22 displayed, figure and checkpoint values. Separately, the reviewer checked 19 distinct numeral values; all passed. These are finite calculation checks, not evidence for a normality theorem.
- **Zero controls:** binary `0.01` is $1/4$, while `0.1` is $1/2$; binary `0.1010` equals `0.101`; deleting internal zeros from `1001` gives `11`, changing nine to three. Zero before the point is explicitly allowed for values below one.
- **Digit/base controls:** binary `102` and `23` are rejected because they contain forbidden digits. Base-five `23` is valid. `10` means two in base two and five in base five. Bases zero and one are excluded by hypothesis.
- **Finite decomposition control:** independent Euclidean-division reconstructions passed for integers 0–99 in each of bases 2, 3, 5, 10 and 16 (500 cases). These support the arithmetic audit; the place-value rule is explained directly in the posts.
- **Infinite controls:** periodic, sparse-zero irrational, Champernowne and Stoneham streams concern infinite expansions and/or frequency assertions. Neither post makes such assertions; no finite prefix of these controls is used to infer a distribution theorem. Infinite-existence, ambiguity and canonical-digit proofs stay in their assigned later topics.
- **Limits/constants/endpoints:** no infinite sums, asymptotic constants, joint limits, overlap counts or interval endpoints occur in the central finite calculation. Neither text claims that every real has a finite expansion. Signs/negative values are outside the stated scope.

## Review checklist

- [x] No circular sufficient criterion or unproved distribution assumption.
- [x] Fixed base, digit restrictions, finite indices, powers, zero places and grouping explained.
- [x] No limit or interpolation claim; integer-only and zero whole-part cases explicit.
- [x] Source locator, exact statement, local file and access scope checked.
- [x] Elementary derivations distinguished from source conventions; no originality claim.
- [x] Separate proof/editorial review recorded in [FND-01-review.md](FND-01-review.md), with a final integration addendum. This language-model review is not expert scrutiny or formal verification.

## Artifact acceptance and limits

Both source files remained `published: false` during drafting. After the separate review, they were marked `published: true` to include the ready pair in the **local** artifact. Their explicit date is **2026-12-05**, the completion date, not a dynamic build date. No remote publication occurred.

From the repository root, the following required commands passed:

```sh
export BUNDLE_GEMFILE="$PWD/learning/Gemfile"
bundle exec jekyll build --source learning --destination learning/_site
python3 learning/check_jekyll.py
node --test learning/tests/lab.test.mjs
bundle exec jekyll build --source learning --destination /tmp/normality-preview --baseurl /normality
python3 learning/check_jekyll.py --output /tmp/normality-preview --baseurl /normality
```

Both artifacts have **34 pages / 953 internal links**; the 281-topic prerequisite/source graph passes; all **four lab tests** pass. The root HTTP comparison also matches all **42 served artifacts** using `python3 learning/check_jekyll.py --site-url http://127.0.0.1:8766/` and a server restricted to `learning/_site/` on localhost. Localhost socket operations required sandbox escalation and were approved; that is unrelated to native browser access.

Additional static checks passed for localized 5 December 2026 dates, explicit ISO dates, English/Thai alternate and language-navigation links, homepage feature and card links, contents/checkpoint/solution markup, source URL, correct Kramdown inline/display delimiters, and the pinned MathJax include. Both language articles contain **byte-identical SVG** with the same new `place-value` pose. The review's optional unaligned weight-label row was removed. All 28 legacy posts, three layouts and the stylesheet match their pre-task snapshots byte-for-byte; legacy routes remain included in the artifact check. Existing CSS still specifies four/two/one columns and local fonts; no layout or stylesheet edit was made.

**Visual limitations:** an isolated in-app-browser request returned “The browser access host is unavailable.” No native Chrome state was requested, and the earlier private-tab approval rejection was not bypassed. Therefore desktop/mobile layout, browser MathJax typesetting and browser interactions remain visually unverified. ImageMagick did not faithfully render inherited strokes/subscripts, so its output was discarded. A standalone Swift/AppKit file rasterizer subsequently worked with its compiler cache under `/tmp/`; inspection revealed that baseline-shift markup was not portable to that renderer. The figure now uses explicitly positioned base labels. The corrected 1280×640 raster was visually inspected: full mascot, unobstructed numeral strings, distinct small base subscripts and the correct equality are visible. That is an illustration-only visual check, not a browser screenshot or mobile-layout review.

## Conclusion and next action

FND-01 meets the mathematical/editorial and local artifact gates in both languages, within the explicitly permitted browser-access limitation. No theorem-ledger, research-proof or Lean status changes follow. No source gap remains. FND-02, long division as a digit algorithm, is the next ready writing topic; no FND-02 draft was started. Reader feedback, browser visual acceptance and a separately authorized public release remain distinct tasks.
