# Learning work — separate proof, editorial and retirement scope review

**Date:** 6 December 2026 (Asia/Bangkok). **Status:** separate language-model review aid; no mathematical/editorial blocker found in the reviewed drafts. This is not expert certification or formal verification.

## Assignment and revision scope

Reviewed [English FND-02](../../learning/_posts/en/2026-12-06-fnd-02-long-division.md), [Thai FND-02](../../learning/_posts/th/2026-12-06-fnd-02-long-division.md), the [remainder-chain illustration](../../learning/_includes/illustrations/long-division.svg), and its `long-division` case in [the mascot include](../../learning/_includes/illustrations/mascot-paths.svg). Both posts were `published: false` at review time. Also scope-reviewed the user-authorized retirement recorded in [LEARN-LEGACY-01-audit.md](LEARN-LEGACY-01-audit.md), its excluded archive/manifest, the active lab links and homepage stage anchors.

The reviewer wrote only this record and did not modify posts, illustrations, navigation, archives or other records. The parent agent owns final integration and Jekyll build acceptance. No Lean source was part of this change; no Lean build is claimed or needed to validate the editorial edits.

## FND-02 proof audit

**No blocker found.** For fixed integer `b ≥ 2`, integers `q ≥ 1` and `0 ≤ p < q`, set `r₀=p`. Euclidean division uniquely supplies

\[
b r_n=q d_{n+1}+r_{n+1},\qquad 0\le r_{n+1}<q.
\]

Induction keeps `0 ≤ r_n < q`. Therefore `0 ≤ b r_n < bq`, which proves `0 ≤ d_{n+1} < b`. Dividing the recurrence by `q b^(n+1)` and summing telescopes, giving at every positive integer `n`

\[
\frac pq=\sum_{j=1}^n\frac{d_j}{b^j}+\frac{r_n}{qb^n},
\qquad
0\le\frac{r_n}{qb^n}<b^{-n}.
\]

Both posts provide these steps and hold the base and denominator fixed. The bound controls every truncation, including zero remainders; convergence follows from `b^(-n) → 0`. No subsequence interpolation, coprimality, reduced-fraction assumption, normality theorem or period-length theorem is used. Integer-part separation confines the construction to nonnegative rational values without a missing sign convention.

**Verified here — independent exact controls.** A separate Python `fractions.Fraction` computation checked the recurrence, digit/remainder bounds, telescoping identity and strict truncation bound in **147,600 cases**: `b=2,…,16`, `q=1,…,40`, every integer `0 ≤ p < q`, and every prefix length `n=1,…,12`. This includes zero, denominator one and unreduced fractions. These controls support the audit; the displayed algebra supplies the general argument.

All six worked/example/checkpoint chains agree exactly:

| Fraction/base | Digits checked | Remainders checked |
|---|---|---|
| `1/7`, base 10 | `142857` | `1,3,2,6,4,5,1` |
| `5/8`, base 2 | `101` | `5,2,4,0` |
| `3/8`, base 2 | `011` | `3,6,4,0` |
| `1/6`, base 10 | `166` | `1,4,4,4` |
| `5/12`, base 10 | `4166` | `5,2,8,8,8` |
| `2/7`, base 2 | `010` | `2,4,1,2` |

The English checkpoint tail is exactly `5/12 − 4166/10000 = 1/15000`. The Thai checkpoint tail is exactly `2/7 − 1/4 = 1/28`. A repeated remainder yields the same future by determinism; the posts correctly use this only to justify their particular repeating examples. Zero-remainder absorption and leading-zero placement are correct.

## Editorial, source and pairing audit

- **Equivalent mathematics, independent exposition:** the English post starts from decimal `1/7`; Thai begins by constructing binary `5/8`. Both cover Euclidean division, legal digit bounds, the floor formula, exact remainder/error identity, convergence at every prefix, zero remainders and deterministic repetition in examples. Their different order and checkpoints preserve the same mathematical scope. The learning log records separate writing sessions; this review assesses the resulting manuscripts rather than certifying an unobserved writing process.
- **Single-topic scope:** the central topic remains long division as a digit algorithm. General rational period theory and ambiguity of expansions are explicitly left to their own topics. Familiar questions precede notation; prerequisite links lead to the completed FND-01 pair. No nonexistent future post is linked.
- **Metadata:** matching `FND-02`/`fnd-02`, `edition: rewritten`, order 20, prerequisite `[FND-01]`, explicit EN/TH languages, paired permalinks, solved checkpoints and explicit 2026-12-06 dates are present. Each body's five section IDs match its own outline. Both select the same `long-division` illustration and distinct pose.
- **Source-checked scope:** Bugeaud (2012), chapter 4 opening, equation (4.1), printed p. 78 / PDF p. 96, supports only the fixed integer base, digit alphabet and fractional place-value conventions attributed to it. The [existing RQ-05 §1](RQ-05-denominators.md#1-fixed-parameters-and-the-remainder-orbit) has the same recurrence with a reduced positive fraction. The posts explicitly rederive the elementary recurrence and tail formula, legitimately treating zero and unreduced fractions without importing the later multiplicative-order hypotheses. No uninspected source proof or new theorem is claimed.
- **Illustration:** the chain `5 → 2 → 4 → 0`, emitted digits `1,0,1`, and binary `0.101 = 5/8` are correct. Both captions explain the roles. The shared include guarantees pair geometry parity; browser rendering and accessibility interaction remain outside this read-only source review.

## Legacy retirement scope audit

**Verified here:** read the retirement audit and independently reopened its archive and manifest. All **28** archived files match their manifest SHA-256 hashes. Every recorded active source path is absent. Parsing the archived YAML front matter confirmed that all 28 lack the four mandatory current fields `topic_id`, `knowledge_status`, `prerequisites` and `track`; all recorded titles, permalinks, source arrays and section-heading inventories agree with the archived originals. Thus none passes the complete current metadata gate as written. The per-pair scope inventory is consistent with the move from broad lessons to granular topics.

The retirement decision is an editorial gate decision under the user's newly reported authorization, not a disproof of all archived mathematics. Originals remain recoverable through the archive and original text manuscripts. On-disk root and `/tmp/normality-preview` artifacts inspected during this review contain none of the retired article routes or retirement archive files. `_config.yml` excludes `content`, so the originals are outside the public artifact.

The lab links now point to each language's current reading catalog. Homepage stage links are emitted only for stages with active posts, and the rewritten loop assigns an anchor to the first card in each stage. This addresses the orphaned navigation caused by retirement without reactivating old routes or pretending one narrow post replaces an entire old lesson. The shared four/two/one-column responsive stylesheet was not changed by these repairs. No stale-route, archive-retention or scope blocker was found in this review.

## Remaining gate and limits

FND-02 passes this separate mathematical/editorial review. The main agent must still complete the final paired Jekyll root/subpath builds and artifact checks, lab tests, dates/navigation checks and handoff updates before marking the topic complete or changing the draft flags. Reported six-page/102-link checks concern the post-retirement site before FND-02 integration, not final acceptance of the new pair. No fresh browser/mobile/MathJax visual acceptance is claimed. No private-tab inspection, publication, push, upload, remote contribution or theorem-status change was performed by this reviewer.

## FND-02 integration update

The main agent subsequently reported successful final root and `/normality` builds/checks with **8 pages and 162 internal links**, plus all **four lab tests**. These integration runs were not independently repeated by this reviewer. They supersede the earlier six-page post-retirement counts for FND-02 acceptance; browser visual limits remain unchanged.

## FND-03 separate review

**Files and revision:** [English](../../learning/_posts/en/2026-12-06-fnd-03-expansion-choice.md), [Thai](../../learning/_posts/th/2026-12-06-fnd-03-expansion-choice.md), [shared illustration](../../learning/_includes/illustrations/expansion-choice.svg), and the `expansion-choice` mascot case. Both posts are unpublished drafts at this review. Only this review record was modified by the reviewer.

**No mathematical/editorial blocker found.** The two explanations independently introduce the same central question: how two infinite digit expansions can represent one value, and how to choose one consistently. English starts from a decimal quarter, Thai from binary halves; both distinguish every finite truncation from its limiting value before using an infinite tail.

### Proof and boundary checks

1. **Finite and infinite tails:** for fixed integer `b ≥ 2`, integer `m ≥ 0` and `N > m`, both derive the finite telescoping identity

   \[
   \sum_{j=m+1}^{N}(b-1)b^{-j}=b^{-m}-b^{-N}.
   \]

   Passing to the limit at fixed base and fixed `m` gives exactly `b^(-m)`, not a positive residual error. The decimal and binary examples and the strict deficits at each finite truncation follow. The `m=0` case is explicitly treated as an integer boundary: the all-maximal fractional tail has value one.
2. **Collision classification:** after the first differing position `m ≥ 1`, the digit gap contributes at least `b^(-m)`, while all later differences can contribute at most that amount in the opposite direction. Equality therefore forces a gap of exactly one and every later difference to attain its maximum. The reason one deficient later digit cannot be recovered is valid: subtracting each difference from `b−1` gives a convergent sum of nonnegative deficits. One positive deficit makes the sum strictly positive. This yields exactly the zero-tail/maximal-tail pair. Both posts explicitly restrict this comparison to the same integer part and fractional values in `[0,1)`, with integer-boundary ambiguity handled separately.
3. **Canonical existence:** for `u=x−floor(x)∈[0,1)`, `F₀=0` and `d_n=F_n−bF_(n−1)` are integers. The displayed floor inequalities imply `0 ≤ d_n ≤ b−1`. Weighted summation telescopes to `F_n/b^n`, whose error from `u` is nonnegative and strictly smaller than `b^(−n)` at every positive prefix. Thus the generated digits converge to the specified value.
4. **No eventually maximal tail:** if all digits after a positive position `m` were `b−1`, the exact remaining tail would equal `b^(−m)`, contradicting that prefix's strict error bound. The posts correctly separate the `m=0` case, which would force `u=1`. This handles terminating values and integers without silently applying a positive-prefix formula at zero.
5. **Canonical uniqueness:** first-difference classification forces one of two distinct equal-value strings to have an eventually maximal tail. Excluding that tail leaves at most one; the floor construction supplies at least one. Together this proves the stated uniqueness. The floor decomposition also works for negative real `x`; no signed-string convention is needed because representation is explicitly as the floor plus a fractional part.

### Independent exact controls and checkpoints

**Verified here:** independently checked **1,620** finite maximal-tail identities (`b=2,…,16`, `m=0,…,8`, twelve successive choices of `N>m`) and **61,380** exact rational floor-digit/prefix cases (`b=2,…,12`, denominators `q=1,…,30`, all `0 ≤ p < q`, prefix lengths `1,…,12`). Digits, telescoping values and strict bounds passed. Additional exact floor-decomposition controls included negative values and integer boundaries. These finite controls corroborate the displayed algebra; they do not substitute for the infinite-tail and first-difference arguments.

- **English checkpoint:** the infinite ternary value is `2/3`, with canonical digits `0.2000…` in base three. The finite `0.1222` in base three is exactly `53/81`, with missing tail `1/81`.
- **Thai checkpoint:** the infinite base-five value is `8/25`, with canonical digits `0.13000…` in base five. The finite `0.1244` in base five is exactly `199/625`, with missing tail `1/625`.
- **Shared figure:** binary `0.1000… = 0.0111… = 1/2` and both captions are mathematically correct. Both posts select identical figure geometry and the distinct `expansion-choice` pose. No browser visual rendering is certified here.

### Source, editorial scope and remaining gate

Re-read the existing local Bugeaud PDF at page 96: chapter 4 opening equation (4.1), printed p. 78, states integer `b ≥ 2`, the digit alphabet, and infinitely many digits different from `b−1`. That is equivalent to the posts' not-eventually-maximal convention. The posts correctly label the convention source-checked and the elementary proofs reconstructed here; they import no Lean declaration or new normality result. Their broader proof content is justified directly rather than attributed to that single source equation.

Matching topic/key `FND-03`/`fnd-03`, order 30, edition, date 2026-12-06, prerequisite `[FND-01]`, paired routes, five section anchors and independent solved checkpoints are present. Both versions preserve the same mathematical scope despite different examples. The log records separate writing sessions; this is an audit of the resulting texts, not independent observation of the writing process. No broader second theorem about digit frequencies or dynamics is introduced.

FND-03 passes this separate mathematical/editorial review. Final paired Jekyll root/subpath integration, artifact/date/navigation checks, lab tests and continuity updates remain with the main agent before completion or changing draft status. The reviewer has not performed a browser/mobile review, Lean build or remote action, and no mathematical research status changes.

## FND-03 integration update

The main agent reported final root and `/normality` builds/checks with **10 pages and 222 internal links**, plus all **four lab tests**. The link count is 222. These are main-session integration results, not independent reviewer reruns; the browser limitations remain unchanged.

## FND-04 separate review

**Files and revision:** [English](../../learning/_posts/en/2026-12-06-fnd-04-digit-shift.md), [Thai](../../learning/_posts/th/2026-12-06-fnd-04-digit-shift.md), [shared decimal-shift figure](../../learning/_includes/illustrations/digit-shift.svg), and the `digit-shift` mascot case. Both posts are unpublished drafts at review time. The reviewer modified only this review record.

**No mathematical/editorial blocker found.** Both explain the exact digit-shift identity in a fixed integer base, justify the canonical-tail restriction, derive all iterates and the digit extraction formula, and explicitly avoid a frequency or normality conclusion. English develops a binary `5/8` example after the general construction; Thai starts with the intervening zero in decimal `0.3075`. These are different presentations of the same mathematical content.

### Proof checks

- **One-step limit:** multiplying finite truncations by the fixed constant `b` and passing to their limit gives `bu=d₁+v`, where `v=Σ(j≥1) d_(j+1)/b^j`. No change of base, exchange of two limits or unlicensed rearrangement is used.
- **Strict tail range:** `v≥0`, and comparison with the all-maximal geometric sum gives `v≤1`. Equality would force every remaining digit to equal `b−1`, because the weighted deficits from those maximal values form a convergent nonnegative sum. That would contradict the canonical convention. Hence `v<1`, which proves `floor(bu)=d₁` and `{bu}=v` rather than merely a congruence modulo one.
- **Canonical preservation:** removing finitely many digits from a string that is not eventually maximal leaves a string that is not eventually maximal. Canonical uniqueness from FND-03 therefore identifies the shifted value's digits with that exact remaining string.
- **Iteration and zero iterate:** `T_b^0(u)=u={u}` for `u∈[0,1)`. The relation `b{y}=by−b floor(y)` differs from `by` by an integer, so induction proves `T_b^n(u)={b^n u}` at every nonnegative integer `n`. This is pointwise for every allowed starting value.
- **All real inputs:** if `u={x}`, the difference `b^n x−b^n u=b^n floor(x)` is an integer even for negative `x`. Thus `{b^n x}` is the same shifted fractional value. Applying the first-digit rule yields `d_(n+1)=floor(b{b^n x})`, with the correct `n+1` indexing and no assumption that the whole part is zero.
- **Endpoints:** zero is fixed, terminating canonical tails keep emitting zeros, and the supplied noncanonical decimal traps are correct. Naively dropping the first fractional digit of `0.0999…` or `0.1999…` produces an all-nine tail of value one, whereas the map's true fractional output is zero. The canonical restriction repairs exactly that discrepancy.

### Examples and independent controls

**Verified here:** independent exact `Fraction` calculations passed **311,850** rational point/iterate controls: integer bases `2,…,16`, denominators `1,…,30`, numerators from `−2q` through `2q`, and `n=0,…,10`. Each checked equality of the iterated map with both `{b^n u}` and `{b^n x}`, the direct floor-difference digit, its digit bounds, and the exact one-step decomposition/range. This includes negative inputs, integers, zero and terminating/nonterminating rational controls. These finite controls support the preceding general argument; they do not certify an asymptotic frequency.

All four displayed/checkpoint chains passed independently:

| Starting value/base | Successive values, including the start | Digits emitted |
|---|---|---|
| `5/8`, base 2 | `5/8, 1/4, 1/2, 0` | `1,0,1` |
| `0.3075`, base 10 | `0.3075, 0.075, 0.75, 0.5, 0` | `3,0,7,5` |
| English checkpoint `5/9`, base 3 | `5/9, 2/3, 0` | `1,2` |
| Thai checkpoint `3/8`, base 2 | `3/8, 3/4, 1/2` | `0,1` |

The shared figure's decimal multiplication `10×0.625=6+0.25` and resulting fractional part `0.25` are correct. Both posts use the same figure and distinct pushing gesture, with accurate captions. This is a source-level figure audit; no browser rendering is claimed.

### Editorial, source and remaining gate

Pair metadata agrees: `FND-04`/`fnd-04`, edition `rewritten`, order 40, explicit 2026-12-06 date, prerequisite `[FND-03]`, paired language routes and solved checkpoints. Each version's section anchors match its outline. Both introduce the fractional-part notation and iteration before relying on them. Their independent writing sessions are recorded in the log; this review assesses the texts rather than observing authorship. The single central subject remains the exact canonical digit shift; no equidistribution criterion or new dynamics theorem is added.

Source attribution stays within Bugeaud's equation (4.1), chapter 4 opening, printed p. 78 / PDF p. 96, for fixed-base canonical conventions. The local T43 convention is project context; both posts write out the needed proof and expressly avoid a new Lean-build/formal-verification claim. No research status changes.

FND-04 passes this separate mathematical/editorial review. The main agent retains final paired root/subpath builds, artifact/date/navigation checks, lab tests and continuity updates before marking completion or changing draft status. Browser/mobile/MathJax visual acceptance remains unperformed by this reviewer, and no private state or remote action was accessed.

## FND-04 integration update

The main agent reported final root and `/normality` builds/checks with **12 pages and 282 internal links**, plus all **four lab tests**. The subsequent public-prose cleanup removed internal RQ/T/Lean identifiers from FND-02/FND-04 while retaining provenance in their audits; the main agent reports no mathematical change. These are integration reports, not independently repeated builds or a renewed full review of the wording cleanup. Browser limitations remain unchanged.

## FND-05 separate review

**Files and revision:** [English](../../learning/_posts/en/2026-12-06-fnd-05-overlapping-words.md), [Thai](../../learning/_posts/th/2026-12-06-fnd-05-overlapping-words.md), [shared overlapping-window figure](../../learning/_includes/illustrations/overlapping-words.svg), and the `overlapping-words` mascot case. Both posts remain unpublished drafts during review. The reviewer changed only this record.

**No mathematical/editorial blocker found.** The central subject is one specified nonempty digit word and all of its completely contained occurrences in a finite input. English starts from `11` in `11101`; Thai starts from `00` in `0000`. Both distinguish sliding starts from disjoint partitioning, explain leading zeros and ordering, define the same finite count and prove the same eligible-start bound.

### Counting and source checks

- The base is a fixed integer `b ≥ 2`; the alphabet contains exactly the integer digit values `0,…,b−1`. Word length `k ≥ 1` and input length `L ≥ 0` are digit counts. Both explicitly exclude an empty target word and permit an empty input.
- One-based start `j` covers positions `j,…,j+k−1`. Complete containment is precisely `1 ≤ j ≤ L−k+1`. The integer-start domain is empty when `L<k`, including `L=0`; no unseen continuation is read.
- Every eligible start supplies at most one match to the fixed word, so `0 ≤ C_w(s) ≤ max(0,L−k+1)`. The all-zero examples attain the bound, and the absent-word examples show that eligible starts need not match.
- Counting advances by one position even after a match. Shared digits do not invalidate either occurrence. Leading zeros remain part of a word, so `01` differs from `1`; order matters, so `01` differs from `10`.
- The count `b^k` follows by choosing a digit independently in each coordinate in the combinatorial sense. Both texts explicitly avoid assigning probabilities, requiring that every word occur, or asserting a limiting frequency.
- **Source-checked:** re-read the block-count definition immediately following Bugeaud's equation (4.1), printed p. 78 / PDF p. 96. It uses zero-based starts `0 ≤ j ≤ N−k` and digits `a_(j+1),…,a_(j+k)`. Setting `L=N` and replacing the source start by `j+1` gives exactly the posts' contained one-based convention. The empty-input extension and finite bound are locally explained, not represented as an additional quoted source theorem.
- The different infinite-stream convention that allows starts beyond the last complete visible window is not silently imported. Its comparison is deliberately deferred to FND-06. No limit or normalization is attempted here.

### Independent controls, examples and checkpoints

**Verified here:** independently enumerated all strings of lengths `L=0,…,6` and all target words of lengths `k=1,…,4` over bases two and three. **134,970** input/word cases passed the one-based/zero-based indexing equivalence and the `max(0,L−k+1)` bound. Summing over all words at each fixed length also gave exactly the number of eligible starts. These controls check the implementation of the finite definition; the domain argument above proves the bound generally.

All nine separately checked worked/checkpoint/boundary examples passed:

| Input | Target | Matching one-based starts |
|---|---|---|
| `11101` | `11` | `1,2` |
| `01010` | `010` | `1,3` |
| `0000` | `00` | `1,2,3` |
| `0101010` | `010` | `1,3,5` |
| English checkpoint `10101` | `101` | `1,3` |
| Thai checkpoint `0010010` | `001` | `1,4` |
| `0000` | `11` | none |
| empty input | `0` | none |
| `1` | `11` | none |

The English checkpoint has three eligible starts and windows `101,010,101`. The Thai checkpoint has five eligible starts and windows `001,010,100,001,010`. Both answer keys correctly retain leading zeros. The shared figure's first rectangle encloses digits at positions one and two, and its second rectangle encloses positions two and three in the same `11101` string. Captions and row-start labels agree. No browser visual rendering was reviewed.

### Pairing, editorial scope and remaining gate

Matching `FND-05`/`fnd-05`, edition, order 50, date 2026-12-06, prerequisite `[FND-01]`, paired routes, solved checkpoints and shared pose are present. Each body's anchors match its own section inventory. Different exposition order and examples preserve the same mathematical scope; the log records independent writing sessions, which this reviewer did not observe directly. The topic stays with the finite counting definition and does not expand into normality or finite-to-infinite inference.

FND-05 passes this separate mathematical/editorial review. The main agent still owns final paired root/subpath builds, artifact/date/navigation checks, lab tests, draft-to-ready changes and continuity updates. This review certifies neither browser/mobile/MathJax appearance nor a Lean build, mathematical novelty, public deployment or research-status change. No other files, agents, private browser state or remote actions were used.

## FND-05 integration update

The main agent reported successful final root and `/normality` builds/checks with **14 pages and 342 internal links**, plus all **four lab tests**. These are main-session integration results, not reviewer reruns. Browser visual limitations remain unchanged.

## FND-06 separate review

**Files and revision:** [English](../../learning/_posts/en/2026-12-06-fnd-06-counting-endpoints.md), [Thai](../../learning/_posts/th/2026-12-06-fnd-06-counting-endpoints.md), [shared boundary figure](../../learning/_includes/illustrations/counting-endpoints.svg), and the `counting-endpoints` mascot case. Both posts are unpublished drafts at review time. Only this review record was changed by the reviewer.

**No mathematical/editorial blocker found.** Both texts distinguish the first `N` starting positions of a specified infinite stream from the windows entirely contained in its first `N` digits. They preserve overlaps in both conventions, identify their finite boundary difference, and state the normalized consequence only for one fixed word/length with a limit supplied conditionally.

### Definitions, bound and limits

- `A_w(N)` tests the one-based starts `1,…,N`. `B_w(N)` tests `1,…,max(0,N−k+1)`. The second start set is a subset of the first, and a start in their intersection checks exactly the same digits. Neither convention consumes digits after a match.
- There are exactly `N−max(0,N−k+1)=min(N,k−1)` starts in the difference of the domains. Each contributes zero or one additional match. Hence `0 ≤ A−B ≤ min(N,k−1) ≤ k−1` for every integer `N≥0` and fixed nonempty word length `k≥1`.
- `N=0` has no allowed starts, so both counts are zero. `N<k` has no contained window but can have an all-starts match using the known infinite continuation. `k=1` has no crossing window and the counts agree. All these edge cases are explicitly treated.
- At `N≥1`, the last all-starts window ends at the one-based position `N+k−1`. This is the tight required prefix length in general, not `N+k`. The text correctly exempts `N=0` from that lookahead statement. A sample of only `N` digits generally cannot determine `A`; the examples with prescribed infinite streams do not pretend otherwise.
- Both normalizations use the same positive denominator `N`. The error is at most `(k−1)/N` at every positive cutoff. With `k,w` fixed, it tends to zero; therefore convergence of either ratio implies convergence of the other to the same value. No convergence, uniform digit law or particular limit is assumed or proved by the boundary estimate itself. No subsequence or interchange of growing word length with the prefix limit occurs.
- The all-one binary stream with a new word of `N` ones at each positive cutoff has `A=N` and `B=1`, so the ratios tend to one and zero. Its finite-bound difference is exactly `N−1`. This correctly disproves automatically dropping the fixed-length hypothesis. Arbitrary digit streams are the stated domain here; the all-one stream need not be a canonical real expansion for this counting counterexample.

### Independent controls and examples

**Verified here:** exhaustively checked all required finite dependency strings over bases two and three, cutoffs `N=0,…,4` and word lengths `k=1,…,3`. All **34,073** stream-prefix/word cases passed the exact boundary bound and positive-cutoff normalized bound, including empty cutoffs and words longer than their cutoff. An additional **400** all-one cases (`N,k=1,…,20`) attain the sharp bound, and **20** changing-word cases confirm `A=N,B=1` when `k=N`.

All four worked/checkpoint cases passed:

| Stream/word/cutoff | All-starts A | Contained B |
|---|---:|---:|
| starts `111011`, word `11`, `N=5` | 3 | 2 |
| all zeros, word `000`, `N=4` | 4 | 2 |
| English checkpoint alternating `010101…`, word `010`, `N=4` | 2 | 1 |
| Thai checkpoint repeating `110`, word `11`, `N=4` | 2 | 1 |

The English checkpoint correctly gives eligible contained starts one and two, only the first matching; its normalized values are `1/2` and `1/4`. The Thai checkpoint correctly gives three eligible contained starts, only the first matching, and reaches the exact bound `min(4,1)=1`. The shared figure places the cutoff between digits five and six and boxes the crossing pair at positions five and six; labels `A=3,B=2` and both captions agree. This is a source-level figure audit, not browser rendering.

### Sources, editorial scope and remaining gate

Bugeaud's block-count definition following equation (4.1), printed p. 78 / PDF p. 96, supplies the contained-window convention already checked in the preceding review. Re-read the [RQ-01 conventions](RQ-01-proof-reconstructions.md#conventions): its zero-based starts below `N` become the posts' one-based starts through `N`, with the same fixed-word boundary observation. Also re-read [LEAN-02 prefix stability](LEAN-02-prefix-stability.md): its safe dependency prefix `N+k` is explicitly one digit longer than the tight nonempty-word endpoint. The posts use the tighter count by direct indexing, without claiming a new formal build. No Niven–Zuckerman residue-class/alignment theorem is needed or transferred by this proof; that source is context in the main source audit, not an invoked result here.

Pair metadata agrees: `FND-06`/`fnd-06`, edition, order 60, date 2026-12-06, prerequisite `[FND-05]`, paired routes, solved checkpoints and common illustration/pose. Five section anchors match each outline. The English crossing-`11` opening and Thai all-zero opening are independently structured but mathematically equivalent. The log records separate writing sessions; this review assesses the texts rather than directly observing that process. Both keep the single subject of counting endpoints and their fixed-word limit comparison.

FND-06 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity updates remain with the main agent. No fresh browser/mobile/MathJax visual acceptance, Lean build, new mathematical result, research-status change, additional agent or remote action is claimed by this reviewer.

## FND-06 integration update

The main agent reported final root and `/normality` builds/checks with **16 pages and 402 internal links**, plus all **four lab tests**. These integration results were not independently rerun by this reviewer; browser limitations remain unchanged.

## FND-07 separate review

**Files and revision:** [English](../../learning/_posts/en/2026-12-06-fnd-07-limiting-frequency.md), [Thai](../../learning/_posts/th/2026-12-06-fnd-07-limiting-frequency.md), [shared finite-proportion figure](../../learning/_includes/illustrations/limiting-frequency.svg), and its `limiting-frequency` mascot case. Both posts are unpublished drafts at review. Only this review record was changed by the reviewer.

**No mathematical/editorial blocker found.** Both introduce one digit's finite relative proportions, define their limit through every sufficiently long prefix, prove a periodic-stream example with a bound at every positive cutoff, and show that an unspecified continuation cannot be certified from finite observations. English counts zeros in an alternating stream; Thai counts ones in repeated `001`. Different examples and ordering preserve the same single-topic mathematical scope.

### Definition and all-prefix proofs

- The base `b ≥ 2`, stream, counted digit and proposed target `ℓ` are fixed before a tolerance is chosen. For every `ε>0` there must exist one positive integer `N₀` such that every integer `N≥N₀` has strict error `<ε`. Dependence of `N₀` is correctly allowed on the fixed data and tolerance; a new threshold for each separate cutoff or success only along selected cutoffs is not substituted.
- `f_a(N)=D_a(N)/N` is defined only at positive integer `N`; `0≤f≤1` follows directly from the digit count. Both explicitly avoid division at zero and require an actual limit before calling a value the limiting frequency. Neither assumes monotonicity or equal digit frequencies.
- **English:** at even `N=2m` the zero proportion in `010101…` equals `1/2`; at odd `N=2m+1` it equals `1/2+1/(2N)`. Thus absolute error is at most `1/(2N)` for every positive cutoff, including `N=1`. Choosing any positive integer `N₀>1/(2ε)` supplies the strict tolerance for all later prefixes.
- **Thai:** for every positive `N=3m+r`, `r∈{0,1,2}`, the repeated `001` stream has exactly `m` ones. Therefore `f₁(N)=1/3−r/(3N)` and `0≤1/3−f₁(N)≤2/(3N)<1/N`. Choosing `N₀>1/ε` gives the stated strict tolerance at every later prefix. This includes both intermediate residue classes rather than only complete periods.
- **Finite evidence:** an arbitrary prefix of length `M≥1` containing `C` copies of the counted digit can be extended by a different allowed digit forever, giving proportion `C/N→0`, or by the counted digit forever, giving `1−(M−C)/N→1`. The texts use digits zero/one, both legal in every allowed base. They are statements about arbitrary digit streams, with no unannounced canonical-real restriction or assertion about a prescribed number's normality.

### Exact controls, checkpoints and figure

**Verified here:** independent exact `Fraction` checks passed **20,000** all-prefix formula/bound controls for the alternating-zero and repeated-`001` examples at `N=1,…,10000`, including both proposed tolerance thresholds. Another **10,395** exact prefix/constant-tail identities passed for `M=1,…,30`, every feasible count `C`, and 21 successive cutoffs from `M`. These finite checks support the displayed general formulas; the formulas and tolerance argument prove the infinite limits.

- **English checkpoint:** `51/101−1/2=1/202`. Threshold `N₀=51` is sufficient because `1/(2N)≤1/102<1/100` for `N≥51`. It need not be minimal, as the answer explicitly says.
- **Thai checkpoint:** at `N=8` there are two ones, so the proportion is `1/4`, with distance `1/12` from `1/3`. Threshold `N₀=101` is sufficient since the proven error is `<1/N≤1/101<1/100`. Again no minimality is claimed.
- **Figure:** parsed the SVG and checked all five circle coordinates. Its points at `N=2,3,4,5,6` use proportions `1/2,2/3,1/2,3/5,1/2` under `y=225−150f`; their heights are `150,125,150,135,150`. The half-line is at `y=150`, as required. The English caption describes finite illustrative points, and Thai explicitly identifies the alternating-zero plot as another example rather than its own repeated-`001` data. No finite plot is presented as proof.

### Sources, pairing and remaining gate

**Source-checked:** freshly read Bugeaud's Definition 4.1 on printed p. 78 / PDF p. 96 of the existing full local text. It defines a digit's frequency as the limit of its count divided by positive prefix length when that sequence converges, and says the frequency does not exist otherwise. The posts attribute that definition only, distinguishing their own examples and quantitative proofs. No simply-normality theorem, probability model or historical alignment result is imported.

Metadata agrees: `FND-07`/`fnd-07`, edition, order 70, explicit date 2026-12-06, prerequisite `[FND-05]`, paired routes, solved checkpoints and shared pose. Each language's different number/order of sections matches its own anchors and outline. The log records separate writing sessions; the reviewer assesses the output, not direct observation of authorship. The scope is one limiting digit frequency, with no claim about every longer word or normality of a named constant.

FND-07 passes this separate mathematical/editorial review. Final paired root/subpath integration, artifact/date/navigation checks, lab tests, readiness changes and continuity records remain with the main agent. No browser/mobile/MathJax visual acceptance, new formal verification, research-status change, extra agent, private-state access or remote action was performed by this reviewer.

## FND-07 integration update

The main agent reported final root and `/normality` builds/checks with **18 pages and 464 internal links**, plus all **four lab tests**. These are main-session results rather than reviewer reruns. Browser visual limitations remain unchanged.

## FND-08 separate review

**Files and revision:** [English](../../learning/_posts/en/2026-12-06-fnd-08-natural-density.md), [Thai](../../learning/_posts/th/2026-12-06-fnd-08-natural-density.md), [shared marked-position figure](../../learning/_includes/illustrations/natural-density.svg), and the `natural-density` mascot case. Both posts are unpublished drafts at review time. Only this review record was modified by the reviewer.

**No mathematical/editorial blocker found.** Both define the natural density of a fixed subset of positive positions, distinguish finite cardinality from zero density, prove an infinite zero-density example at every positive cutoff, and compare it with the even positions. English uses squares; Thai uses cubes. The different examples support the same mathematical scope and do not need identical formulas to establish equivalence of the exposition.

### Definition and elementary proofs

- `A` is a fixed subset of `{1,2,…}`, `A(N)` counts its intersection with `{1,…,N}`, and the ratio is defined only for integer `N≥1`. Natural density is the limit when it exists; neither post assumes every set has one. The zero-density tolerance condition covers every sufficiently large positive cutoff, without changing the selected set as `N` grows.
- A finite set with `M` elements has `0≤A(N)/N≤M/N→0`, including `M=0`. Both treat this as a one-way implication, not an equivalence.
- **English squares:** the exact count is `floor(√N)`. For every positive cutoff, `A(N)/N≤1/√N`; choosing integer `N₀>1/ε²` makes the bound strictly smaller than `ε` at every `N≥N₀`. The proof covers the intervals between successive squares, not only square cutoffs. The strictly increasing positive square sequence proves infinitude independently of the density estimate.
- **Thai cubes:** the unique integer `m≥1` with `m³≤N<(m+1)³` gives exactly `m` selected positions. Thus `A(N)/N=m/N≤1/m²`. Given `ε>0`, choose positive integer `K` with `1/K²<ε`; at all `N≥K³`, `m≥K`, giving the required strict bound. This keeps the set fixed and proves a statement for all later cutoffs, without a hidden subsequence limit.
- **Evens:** `E(N)=floor(N/2)`. English uses `0≤1/2−E(N)/N<1/N`; Thai obtains the stronger even/odd bound `|E(N)/N−1/2|≤1/(2N)`. Both are valid at every positive cutoff and prove density `1/2`.
- Abstract position sets have no base parameter. Both posts correctly require fixing the base and digit stream when positions are derived from a digit occurrence. No editing theorem or normality conclusion follows from these set-density facts alone.

### Independent controls, checkpoints and figure

**Verified here:** independent exact arithmetic passed **60,000** square/cube/even prefix controls at `N=1,…,20000`, including the stated strict tolerance thresholds. Another **5,120** finite-set cases (every subset of the first eight positions, twenty positive cutoffs each) passed the finite-cardinality bound. These support the general proofs rather than replace their limit arguments.

- **English checkpoint:** the positive squares through 50 are `1,4,9,16,25,36,49`, count seven and proportion `7/50`. Threshold `N₀=10001` gives `1/√N<1/100` for every later cutoff. The strict inequality is handled correctly; `N=10000` itself would give exactly `1/100` for the square proportion.
- **Thai checkpoint:** the positive cubes through 100 are `1,8,27,64`, count four and proportion `4/100=0.04`. At every `N≥1331=11³`, `m≥11`, so the ratio is at most `1/121<0.01`. It is explicitly a sufficient threshold, with no minimality claim.
- **Figure:** parsed all 16 circles and checked the equally spaced coordinates against position index `j` via `x=242+22(j−1)`. The four filled circles are precisely positions `1,4,9,16`; twelve other slots remain unfilled. Both captions are correct. Thai explicitly states the finite ratio `4/16` and warns that the image is not evidence of a limit. English refers to the text's all-cutoff proof. No browser rendering is certified.

### Exact source-attribution boundary

**Source-checked visually:** opened the provided local rendered scan of Szüsz–Volkmann (1994), §0.9, printed p. 401 / local PDF p. 4. That passage uses an index set of density zero while discussing digit changes, insertions and cancellations. It does **not** define the count-ratio limit there. Both posts accurately confine source attribution to the terminology, explicitly write their own natural-density definition and elementary proofs, and expressly avoid importing that passage's editing/normality assertion. Thus no unverified insertion/cancellation theorem is smuggled into this elementary topic. Bugeaud's Definition 4.1 is separately identified only as count/prefix-length context for digit positions. Existing local full texts are reused; this review requires no new download and introduces no source-access gap.

### Pairing and remaining gate

Matching `FND-08`/`fnd-08`, edition, order 80, explicit 2026-12-06 date, prerequisite `[FND-07]`, paired routes, solved checkpoints and shared figure/pose are present. Each language's own sections match its outline, including Thai's additional finite-set section. The log/main task records separate writing sessions; this review assesses the resulting texts, not direct observation of authorship. One central topic remains natural density and its elementary controls.

FND-08 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity updates remain with the main agent. The reviewer claims no browser/mobile/MathJax visual acceptance, new Lean result, proof-status change, additional agent, remote operation or access to unrelated private state.

## Final integration addendum — main-agent reported checks

The following final results were reported by the main agent and were **not independently rerun by this reviewer**:

- FND-08 integration passed root and `/normality` Jekyll builds/artifact checks with **20 pages and 526 internal links**, plus all **four lab tests**. The root HTTP comparison matched all **28 served artifacts**.
- All **16** active rewritten files pair correctly across eight topics. FND-01 retains 5 December 2026; FND-02–08 use 6 December 2026. Eight distinct mascot poses have byte-identical English/Thai SVGs; each homepage retains one continuous catalog grid.
- The **22 protected original files** (styles/fonts, lab/tests, manuscripts, FND-01, configuration/layouts, archived generator and checker) remain unchanged. All **28** retired archive hashes match and retired routes are absent from both build destinations.
- Browser/mobile visual acceptance remains unverified because the isolated host is unavailable. No remote action, publication, push or upload occurred.

The final handoff is **8 of 281 rewritten pairs complete**, **273 remaining**, with **FND-09 next** under the user's explicit authorization for sequential continuation. No further draft was started by this reviewer. The preceding separate reviews support the mathematical/editorial gates only within their recorded scope; the integration results above belong to the main agent's verification record.
