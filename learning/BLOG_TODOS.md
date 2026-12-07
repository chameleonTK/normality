# Learning blog topic backlog

[Session log](LOGS.md) · [Jekyll guide](README.md) · [Reader milestones](#reader-milestones) · [Theorem ledger](../research/THEOREM-LEDGER.md) · [Bibliography](../library/REFERENCES.md)

**Plan date:** 5 December 2026 (Asia/Bangkok). **Inventory:** 281 proposed posts across 24 tracks. **Scope:** a comprehensive inventory drawn from the current local library, wiki, research notes, theorem ledger, experiments and failed-approach registry. It covers the present source corpus and explicitly identified extensions; it cannot enumerate every possible future topic. This is an editorial plan, not a fresh literature-frontier audit.

**Plan history:** the initial 5 December session covered the topic plan and Jekyll foundation; later sessions completed FND-01–15, and continued sequential writing has since been authorized. Use the progress section below for the current assignment. The fourteen earlier lessons in each language were preserved at migration. On 6 December 2026 the user authorized removal of old posts below the current standard: all 28 active legacy files were retired after [editorial audit](../research/notes/LEARN-LEGACY-01-audit.md), with recoverable copies in the excluded local archive. Their retirement does not complete any topic below.

## Progress and resumption

- [x] **LEARN-PLAN-01:** inventory source material, split the curriculum into one-topic post assignments, record prerequisites and evidence limits.
- [x] **LEARN-JEKYLL-01:** build and verify the Jekyll foundation, import the existing manuscripts faithfully and retain the digit lab.
- [x] **LEARN-STYLE-01:** adapt the theme to Nomod with a #fff canvas, thinking stick-person mascot, local English/Thai fonts and responsive editorial layouts. Local build/artifact checks passed; native-browser visual review was blocked by automatic approval review.
- [x] **LEARN-STYLE-02:** show localized publication dates without author bylines, use a continuous four-column desktop reading grid, and give the fourteen existing topics distinct mascot poses shared between languages.
- [x] **LEARN-LEGACY-01:** audit all 28 legacy posts against the current gate; retire nonconforming active posts, archive exact originals and repair active navigation (6 December 2026).
- [x] **LEARN-DOCS-01:** consolidate the older reader/pilot documents, repair references and verify content preservation (6 December 2026).
- [ ] **LEARN-WRITE-01:** continue from the current writing assignment below; follow explicit prerequisites for later posts.
- [ ] **LEARN-PILOT-01:** obtain actual undergraduate reader feedback using the [pilot protocol](README.md#undergraduate-reading-pilot) (carries forward BLOG-08).
- [ ] **LEARN-RELEASE-01:** run the [live Pages check](README.md#live-pages-check) after a separately authorized deployment (carries forward BLOG-09).

**Current writing assignment:** CON-05 — most long numeral strings are block-typical. **Next ready topic:** CON-05. **Completed new topic pairs:** 70; 211 pairs remain. See [LOGS.md](LOGS.md) for completed pairs and checks.

### Required writing standards for every session

- **Write Thai for Thai readers.** Author the Thai post independently in a separate writing pass, using natural Thai explanations and a teaching sequence suited to Thai readers. Do not translate the English post line by line. The two versions must agree mathematically, while examples, wording and the order of explanation may differ.
- **Keep one subject in each post.** Each post must focus on one theory, problem, conjecture, finding or proof. Save each topic in its own file for each language. Supporting examples and proof steps must serve that central subject.
- **Introduce the subject gradually.** Begin with the background and a concrete example or question that motivates the subject. Build understanding step by step, explain notation before using it, and lead into the central statement and reasoning. Give the reader the necessary context before introducing abstract formulas.

Recheck all three standards when reviewing each English/Thai pair before marking its topic complete.

### Topic completion gate

Each unchecked topic is **planned**, not drafted or proved. Check it only after its English and Thai files both satisfy the editorial and verification gates. For an interrupted topic, append `In progress — <language/file/stage/remaining work>` to its row and record the handoff in the log. Preserve stable IDs when reordering or inserting topics; do not reuse IDs for different subjects.

1. Read this backlog, the latest learning log and the current research source/status records. Select the first ready unchecked topic whose prerequisites have completed new posts, or explicitly record any equivalent prerequisite already available to readers. An absent prerequisite post is not silently satisfied by an unpublished note.
2. Record topic ID, scope, files and source locators in LOGS.md before drafting. Recheck the exact local source, theorem/page, hypotheses, version and access level. Rxx identifiers resolve through the linked bibliography; Txx through the theorem ledger; RQ/LEAN identifiers through the linked source notes. Source pointers below are starting locators, not claims that this session read every cited proof or PDF.
3. Create **one central theory, problem, conjecture, finding or proof per post**, one file per language. A theorem introduction and its substantial proof may be separate linked posts when listed separately. Do not turn a row into an omnibus chapter.
4. Begin with the background needed to pose one concrete question. Develop the idea gradually: motivating example, definitions as needed, precise central statement, worked reasoning or proof, scope/obstruction, and one solved checkpoint. Introduce notation before using it; link prerequisites. Keep supplementary comparisons brief or move them to their own listed post.
5. Keep fixed b, k and h explicit where applicable. Check endpoints, overlap, carries, constants and all-prefix limits. Try suitable rational, periodic, sparse-zero, Champernowne and Stoneham controls. Label established results, local derivations, conditional implications, candidates and empirical findings separately.
6. Use the dated evidence labels **verified here**, **source-checked**, **externally reported** or **proposed** for external/research claims; state exactly what was checked. A planned post about an open problem completes an explanation, never the mathematical conjecture. Do not refresh a proof status by assumption.
7. Check English/Thai mathematical equivalence, source links, examples, figures and solutions; run the Jekyll artifact checks and relevant lab tests. Mark the topic complete only after both versions pass. A clearly labelled self-audit is allowed for editorial work; changes to research proofs retain the research workflow.
8. Update LOGS.md and the learning checkpoint in ../CONTINUE.md after each completed topic or subtask. List deliverables, verification limits, remaining source gaps and the next ready topic. Keep public release separate.

### File convention for later rewrites

Use `_posts/en/YYYY-MM-DD-<topic-id>-<short-slug>.md` and `_posts/th/YYYY-MM-DD-<topic-id>-<short-slug>.md`, with the actual writing date. The lowercase ID is part of the filename; front matter uses the uppercase stable ID. Set the same `topic_id` and `translation_key` in both languages, `edition: rewritten`, explicit `lang`, `order`, `stage`, `knowledge_status`, `prerequisites`, source entries and permalink. Follow [templates/post.md](templates/post.md). No empty article files are created for the backlog. Hide a draft until it has content and passed review; do not link to nonexistent translations or prerequisites.

**Evidence gate versus writing gate:** the ledger and research tasks own mathematical proof obligations. An editorial checkbox never changes a T/RQ/LEAN status. Topics marked *open*, *candidate*, *externally reported*, *reading lead* or *source required* must preserve that limitation in the finished post unless a separately documented audit supplies stronger evidence.

## Topic inventory

The order below is a broad reading progression, not a forced linear course. Probability, arithmetic, Fourier, dynamics, information and formalization become optional branches after the foundations. Prerequisites reference stable topic IDs and may point forward to another branch; use the dependency graph rather than assuming all earlier rows are prerequisites. Every row below is one proposed post.

## FND — Digits, limits and the definition of normality

Entry path; elementary undergraduate background.

Local source map: [01-foundations.md](../wiki/01-foundations.md) · [reader milestones](#reader-milestones)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | FND-01 | **Positional notation in a fixed base.** Explain place values and how the same value has different digit strings. [English](_posts/en/2026-12-05-fnd-01-place-value.md) · [Thai](_posts/th/2026-12-05-fnd-01-place-value.md) · [Audit](../research/notes/FND-01-place-value-audit.md). | — | R02 ch. 4 opening, eq. (4.1), p. 78; L00.1 |
| [x] | FND-02 | **Long division as a digit algorithm.** Derive the remainder recurrence for one rational expansion. [English](_posts/en/2026-12-06-fnd-02-long-division.md) · [Thai](_posts/th/2026-12-06-fnd-02-long-division.md) · [Audit](../research/notes/FND-02-long-division-audit.md). | FND-01 | R02 ch. 4; RQ-05 §1 |
| [x] | FND-03 | **Why some numbers have two expansions.** Choose canonical digits and resolve terminating versus trailing maximal digits. [English](_posts/en/2026-12-06-fnd-03-expansion-choice.md) · [Thai](_posts/th/2026-12-06-fnd-03-expansion-choice.md) · [Audit](../research/notes/FND-03-expansion-choice-audit.md). | FND-01 | T43; RQ-14 F1 |
| [x] | FND-04 | **The digit shift map.** Show that multiplication by the base removes the first fractional digit. [English](_posts/en/2026-12-06-fnd-04-digit-shift.md) · [Thai](_posts/th/2026-12-06-fnd-04-digit-shift.md) · [Audit](../research/notes/FND-04-digit-shift-audit.md). | FND-03 | T43; RQ-14 F1 |
| [x] | FND-05 | **A finite word and its overlapping occurrences.** Define a word and count every sliding start using a small example. [English](_posts/en/2026-12-06-fnd-05-overlapping-words.md) · [Thai](_posts/th/2026-12-06-fnd-05-overlapping-words.md) · [Audit](../research/notes/FND-05-overlapping-words-audit.md). | FND-01 | T32–T33; RQ-01 conventions |
| [x] | FND-06 | **Two legitimate counting endpoints.** Compare all starts below N with windows contained in N digits; bound their difference. [English](_posts/en/2026-12-06-fnd-06-counting-endpoints.md) · [Thai](_posts/th/2026-12-06-fnd-06-counting-endpoints.md) · [Audit](../research/notes/FND-06-counting-endpoints-audit.md). | FND-05 | T40; R48 §§1–3 |
| [x] | FND-07 | **What a limiting digit frequency means.** Introduce limits through successive digit proportions. [English](_posts/en/2026-12-06-fnd-07-limiting-frequency.md) · [Thai](_posts/th/2026-12-06-fnd-07-limiting-frequency.md) · [Audit](../research/notes/FND-07-limiting-frequency-audit.md). | FND-05 | R02 ch. 4; L00.3 |
| [x] | FND-08 | **Natural density of a set of positions.** Define density and distinguish sparse positions from a finite set. [English](_posts/en/2026-12-06-fnd-08-natural-density.md) · [Thai](_posts/th/2026-12-06-fnd-08-natural-density.md) · [Audit](../research/notes/FND-08-natural-density-audit.md). | FND-07 | RQ-10 §2 |
| [x] | FND-09 | **Big-O and little-o for counting errors.** Explain why o(N) is the useful scale for a fixed word. [English](_posts/en/2026-12-06-fnd-09-counting-errors.md) · [Thai](_posts/th/2026-12-06-fnd-09-counting-errors.md) · [Audit](../research/notes/FND-09-counting-errors-audit.md). | FND-07 | RQ-01 conventions |
| [x] | FND-10 | **Simple normality in one base.** State and interpret equal limiting single-digit frequencies. [English](_posts/en/2026-12-06-fnd-10-simple-normality.md) · [Thai](_posts/th/2026-12-06-fnd-10-simple-normality.md) · [Audit](../research/notes/FND-10-simple-normality-audit.md). | FND-07 | R04 pp. 260–261; R48 |
| [x] | FND-11 | **Normality in one base.** Introduce all finite word frequencies with the base and length fixed. [English](_posts/en/2026-12-06-fnd-11-normality.md) · [Thai](_posts/th/2026-12-06-fnd-11-normality.md) · [Audit](../research/notes/FND-11-normality-audit.md). | FND-05 FND-07 FND-10 | R02 §4.1; R48 |
| [x] | FND-12 | **The quantifier order in normality.** Keep k fixed before N grows and allow thresholds to depend on the word. [English](_posts/en/2026-12-06-fnd-12-quantifier-order.md) · [Thai](_posts/th/2026-12-06-fnd-12-quantifier-order.md) · [Audit](../research/notes/FND-12-quantifier-order-audit.md). | FND-11 | T44; RQ-08 §1 |
| [x] | FND-13 | **Absolute normality.** Define the additional requirement over every integer base. [English](_posts/en/2026-12-06-fnd-13-absolute-normality.md) · [Thai](_posts/th/2026-12-06-fnd-13-absolute-normality.md) · [Audit](../research/notes/FND-13-absolute-normality-audit.md). | FND-11 | T02; R04 |
| [x] | FND-14 | **Limsup as a way to express persistent bias.** Interpret an upper limiting frequency before using sufficient criteria. [English](_posts/en/2026-12-06-fnd-14-limsup.md) · [Thai](_posts/th/2026-12-06-fnd-14-limsup.md) · [Audit](../research/notes/FND-14-limsup-audit.md). | FND-07 | T31; RQ-08 §2 |
| [x] | FND-15 | **What would disprove normality.** Negate the fixed-word limit using one word, one tolerance and arbitrarily large prefixes. [English](_posts/en/2026-12-06-fnd-15-disproving-normality.md) · [Thai](_posts/th/2026-12-06-fnd-15-disproving-normality.md) · [Audit](../research/notes/FND-15-disproving-normality-audit.md). | FND-12 FND-14 | RQ-14 EMP-03 |
| [x] | FND-16 | **A cylinder interval for a digit word.** Turn a length-k word into a half-open interval of length b^(-k). [English](_posts/en/2026-12-07-fnd-16-cylinder-interval.md) · [Thai](_posts/th/2026-12-07-fnd-16-cylinder-interval.md) · [Audit](../research/notes/fnd-16-cylinder-interval-audit.md). | FND-03 FND-05 | T43–T44; RQ-14 F1 |

## EXA — Examples that separate the definitions

Read after the core definition; use these as controls in later proofs.

Local source map: [02-examples.md](../wiki/02-examples.md) · [RQ-08-simple-normality.md](../research/notes/RQ-08-simple-normality.md) · [FAILED-APPROACHES.md](../research/FAILED-APPROACHES.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | EXA-01 | **Why every rational number is nonnormal.** Use eventual periodicity to exhibit missing sufficiently long words. [English](_posts/en/2026-12-07-exa-01-rational-nonnormality.md) · [Thai](_posts/th/2026-12-07-exa-01-rational-nonnormality.md) · [Audit](../research/notes/exa-01-rational-nonnormality-audit.md). | FND-02 FND-11 | T01; R10 Thm. 5 |
| [x] | EXA-02 | **The alternating binary sequence.** Prove simple normality while showing failure of two-digit normality. [English](_posts/en/2026-12-07-exa-02-alternating-binary.md) · [Thai](_posts/th/2026-12-07-exa-02-alternating-binary.md) · [Audit](../research/notes/exa-02-alternating-binary-audit.md). | FND-10 FND-11 | FA-04; RQ-08 §2 |
| [x] | EXA-03 | **Infinitely many occurrences can have density zero.** Build a sparse-position example separating recurrence from frequency. [English](_posts/en/2026-12-07-exa-03-infinite-density-zero.md) · [Thai](_posts/th/2026-12-07-exa-03-infinite-density-zero.md) · [Audit](../research/notes/exa-03-infinite-density-zero-audit.md). | FND-08 | RQ-08 §2.1 |
| [x] | EXA-04 | **Positive digit densities can be unequal.** Use a periodic biased word to separate positivity from balance. [English](_posts/en/2026-12-07-exa-04-positive-unequal-densities.md) · [Thai](_posts/th/2026-12-07-exa-04-positive-unequal-densities.md) · [Audit](../research/notes/exa-04-positive-unequal-densities-audit.md). | FND-10 | RQ-08 §2.2 |
| [x] | EXA-05 | **A sparse irrational with mostly zero digits.** Prove irrationality and zero-digit density one for a specified sparse series. [English](_posts/en/2026-12-07-exa-05-sparse-irrational.md) · [Thai](_posts/th/2026-12-07-exa-05-sparse-irrational.md) · [Audit](../research/notes/exa-05-sparse-irrational-audit.md). | EXA-01 FND-08 | RQ-08 §2.2; RQ-06 controls |
| [ ] | EXA-06 | **A transcendental number need not be normal.** Use the sparse Liouville control and state its approximation argument separately. | EXA-05 DIO-03 | FA-02; RQ-08 §3 |
| [x] | EXA-07 | **Every finite prefix has a nonnormal continuation.** Append zeros and explain what no finite test can certify. [English](_posts/en/2026-12-07-exa-07-nonnormal-continuation.md) · [Thai](_posts/th/2026-12-07-exa-07-nonnormal-continuation.md) · [Audit](../research/notes/exa-07-nonnormal-continuation-audit.md). | EXA-01 | FA-01 |
| [ ] | EXA-08 | **Every finite prefix has a normal continuation.** Combine a known normal tail with finite-prefix invariance. | STR-01 CON-01 | T50; RQ-11 |
| [x] | EXA-09 | **Balanced endpoints can hide biased prefixes.** Construct growing stages with good endpoints and large intermediate deviations. [English](_posts/en/2026-12-07-exa-09-balanced-endpoints.md) · [Thai](_posts/th/2026-12-07-exa-09-balanced-endpoints.md) · [Audit](../research/notes/exa-09-balanced-endpoints-audit.md). | FND-07 FND-12 | FA-10; RQ-08 §2.4 |
| [x] | EXA-10 | **Every word can occur without the right frequency.** Construct a sparse universal-word insertion into a zero background. [English](_posts/en/2026-12-07-exa-10-universal-words-zero-density.md) · [Thai](_posts/th/2026-12-07-exa-10-universal-words-zero-density.md) · [Audit](../research/notes/exa-10-universal-words-zero-density-audit.md). | FND-08 FND-11 | T57 scope; RQ-14 REC-05 |
| [ ] | EXA-11 | **Maximal word complexity need not mean normality.** Use a biased full-support sequence to separate occurrence from frequency. | EXA-10 INF-01 | RQ-08 §4; RQ-09 §3 |
| [ ] | EXA-12 | **A normal number can still be computable.** Explain the Champernowne example as a limit on randomness analogies. | CON-01 | T10; R06 |

## PRO — Probability and Borel’s normal number theorem

Introduce each probability tool before the theorem that uses it.

Local source map: [03-borel.md](../wiki/03-borel.md) · [RQ-01-proof-reconstructions.md](../research/notes/RQ-01-proof-reconstructions.md) · [RQ-06-lacunary.md](../research/notes/RQ-06-lacunary.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | PRO-01 | **Uniform random digits as a probability model.** Define independent uniform digits without assigning randomness to a named constant. [English](_posts/en/2026-12-07-pro-01-uniform-random-digits.md) · [Thai](_posts/th/2026-12-07-pro-01-uniform-random-digits.md) · [Audit](../research/notes/pro-01-uniform-random-digits-audit.md). | FND-05 | R04; RQ-01 §1 |
| [x] | PRO-02 | **The expected number of occurrences of a word.** Compute the expectation for overlapping block indicators. [English](_posts/en/2026-12-07-pro-02-expected-word-count.md) · [Thai](_posts/th/2026-12-07-pro-02-expected-word-count.md) · [Audit](../research/notes/pro-02-expected-word-count-audit.md). | PRO-01 FND-05 | RQ-01 §1; R38 |
| [x] | PRO-03 | **Why overlapping block tests are dependent.** Identify shared digits and separate disjoint windows by residue class. [English](_posts/en/2026-12-07-pro-03-overlapping-dependence.md) · [Thai](_posts/th/2026-12-07-pro-03-overlapping-dependence.md) · [Audit](../research/notes/pro-03-overlapping-dependence-audit.md). | PRO-02 | RQ-01 §1 and §6 |
| [x] | PRO-04 | **Variance and Chebyshev’s inequality.** Derive a finite fluctuation bound from a second moment. [English](_posts/en/2026-12-07-pro-04-variance-chebyshev.md) · [Thai](_posts/th/2026-12-07-pro-04-variance-chebyshev.md) · [Audit](../research/notes/pro-04-variance-chebyshev-audit.md). | PRO-01 | RQ-01 §1; L02.1 |
| [x] | PRO-05 | **The first Borel–Cantelli lemma.** Prove that summable bad-event probabilities give finitely many failures. [English](_posts/en/2026-12-07-pro-05-borel-cantelli.md) · [Thai](_posts/th/2026-12-07-pro-05-borel-cantelli.md) · [Audit](../research/notes/pro-05-borel-cantelli-audit.md). | PRO-04 | R04; RQ-01 §1 |
| [x] | PRO-06 | **The strong law for disjoint word windows.** Apply an independent-digit strong law at each residue class. [English](_posts/en/2026-12-07-pro-06-disjoint-window-law.md) · [Thai](_posts/th/2026-12-07-pro-06-disjoint-window-law.md) · [Audit](../research/notes/pro-06-disjoint-window-law-audit.md). | PRO-03 PRO-04 PRO-05 | RQ-01 §1 |
| [x] | PRO-07 | **Borel’s theorem in one fixed base.** Assemble the fixed-word and countable-word argument. [English](_posts/en/2026-12-07-pro-07-borel-fixed-base.md) · [Thai](_posts/th/2026-12-07-pro-07-borel-fixed-base.md) · [Audit](../research/notes/pro-07-borel-fixed-base-audit.md). | PRO-05 PRO-06 FND-12 | T02; R04 pp. 261–262 |
| [x] | PRO-08 | **From one base to almost-everywhere absolute normality.** Take a countable union of null exceptional sets over integer bases. [English](_posts/en/2026-12-07-pro-08-almost-every-absolute.md) · [Thai](_posts/th/2026-12-07-pro-08-almost-every-absolute.md) · [Audit](../research/notes/pro-08-almost-every-absolute-audit.md). | PRO-07 FND-13 | T02; RQ-01 §1 |
| [x] | PRO-09 | **Why probability one cannot settle a prescribed constant.** Explain how a measure-zero exceptional set can contain any named point. [English](_posts/en/2026-12-07-pro-09-prescribed-point.md) · [Thai](_posts/th/2026-12-07-pro-09-prescribed-point.md) · [Audit](../research/notes/pro-09-prescribed-point-audit.md). | PRO-07 | FA-03 |
| [x] | PRO-10 | **The exponential concentration inequality for digit counts.** Derive the stated Hoeffding bound with explicit independence assumptions. [English](_posts/en/2026-12-07-pro-10-exponential-digit-bound.md) · [Thai](_posts/th/2026-12-07-pro-10-exponential-digit-bound.md) · [Audit](../research/notes/pro-10-exponential-digit-bound-audit.md). | PRO-03 PRO-04 | R38 Thm. 2 p. 16; RQ-01 §6 |
| [x] | PRO-11 | **Concentration for an overlapping fixed word.** Partition starts by residues modulo k and track the union bound. [English](_posts/en/2026-12-07-pro-11-overlapping-word-bound.md) · [Thai](_posts/th/2026-12-07-pro-11-overlapping-word-bound.md) · [Audit](../research/notes/pro-11-overlapping-word-bound-audit.md). | PRO-10 | RQ-01 §6; R38 |
| [x] | PRO-12 | **Square-subsequence convergence and interpolation.** Use variance and Borel–Cantelli on squares, then control intervening prefixes. [English](_posts/en/2026-12-07-pro-12-square-interpolation.md) · [Thai](_posts/th/2026-12-07-pro-12-square-interpolation.md) · [Audit](../research/notes/pro-12-square-interpolation-audit.md). | PRO-04 PRO-05 FND-09 | RQ-01 §1; RQ-06 §2 |
| [ ] | PRO-13 | **The Davenport–Erdős–LeVeque metric criterion.** State the summability condition and reconstruct its almost-everywhere conclusion. | PRO-05 FOU-07 | R31 pp. 311–314; RQ-06 §2 |

## ORB — Equidistribution and the radix orbit

The bridge from digit counting to dynamics.

Local source map: [04-characterizations.md](../wiki/04-characterizations.md) · [RQ-14-radix-word-counts.md](../research/notes/RQ-14-radix-word-counts.md) · [LEAN-03-wall-rational.md](../research/notes/LEAN-03-wall-rational.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | ORB-01 | **Fractional parts and the circle.** Introduce arithmetic modulo one and distance across the endpoint. [English](_posts/en/2026-12-07-orb-01-fractional-circle.md) · [Thai](_posts/th/2026-12-07-orb-01-fractional-circle.md) · [Audit](../research/notes/orb-01-fractional-circle-audit.md). | FND-01 | R02 ch. 1; T26 |
| [x] | ORB-02 | **Uniform distribution modulo one.** Define interval visit frequencies for a sequence of points. [English](_posts/en/2026-12-07-orb-02-uniform-distribution.md) · [Thai](_posts/th/2026-12-07-orb-02-uniform-distribution.md) · [Audit](../research/notes/orb-02-uniform-distribution-audit.md). | ORB-01 FND-07 | R02 ch. 1 |
| [x] | ORB-03 | **The exact word-to-interval counting identity.** Prove that a word at start n is one radix-cell visit with the same endpoint convention. [English](_posts/en/2026-12-07-orb-03-word-interval-count.md) · [Thai](_posts/th/2026-12-07-orb-03-word-interval-count.md) · [Audit](../research/notes/orb-03-word-interval-count-audit.md). | FND-04 FND-16 | T44; RQ-14 F1 |
| [x] | ORB-04 | **Approximating an interval by radix grids.** Bound the two boundary cells while keeping the grid fixed in the prefix limit. [English](_posts/en/2026-12-07-orb-04-radix-grid-approximation.md) · [Thai](_posts/th/2026-12-07-orb-04-radix-grid-approximation.md) · [Audit](../research/notes/orb-04-radix-grid-approximation-audit.md). | ORB-02 FND-16 | RQ-01 §2 |
| [x] | ORB-05 | **Wall’s characterization of normality.** Combine exact cell counts and interval approximation in both directions. [English](_posts/en/2026-12-07-orb-05-wall-characterization.md) · [Thai](_posts/th/2026-12-07-orb-05-wall-characterization.md) · [Audit](../research/notes/orb-05-wall-characterization-audit.md). | ORB-03 ORB-04 | T03; R10 Thm. 5; R02 Thm. 4.14 |
| [x] | ORB-06 | **Star discrepancy.** Define the supremum interval-count error and compare normalized conventions. [English](_posts/en/2026-12-07-orb-06-star-discrepancy.md) · [Thai](_posts/th/2026-12-07-orb-06-star-discrepancy.md) · [Audit](../research/notes/orb-06-star-discrepancy-audit.md). | ORB-02 FND-09 | R05; R16 |
| [x] | ORB-07 | **Weak convergence through continuous test functions.** Introduce the continuous-test formulation of an orbit law. [English](_posts/en/2026-12-07-orb-07-continuous-tests.md) · [Thai](_posts/th/2026-12-07-orb-07-continuous-tests.md) · [Audit](../research/notes/orb-07-continuous-tests-audit.md). | ORB-02 | T20; RQ-09 §1 |
| [x] | ORB-08 | **Why discontinuous interval indicators need endpoint control.** Explain why close points can lie on opposite sides of a cell boundary. [English](_posts/en/2026-12-07-orb-08-boundary-control.md) · [Thai](_posts/th/2026-12-07-orb-08-boundary-control.md) · [Audit](../research/notes/orb-08-boundary-control-audit.md). | ORB-01 ORB-03 | T58; RQ-14 HOT-01 |
| [x] | ORB-09 | **Dense orbits imply occurrence of every word.** Prove the qualitative occurrence result using the interior of a cylinder. [English](_posts/en/2026-12-07-orb-09-dense-word-occurrence.md) · [Thai](_posts/th/2026-12-07-orb-09-dense-word-occurrence.md) · [Audit](../research/notes/orb-09-dense-word-occurrence-audit.md). | ORB-03 | T57; RQ-14 REC-05 |
| [x] | ORB-10 | **Why density does not imply equidistribution.** Use unequal visit frequencies to distinguish support from an orbit law. [English](_posts/en/2026-12-07-orb-10-density-without-frequency.md) · [Thai](_posts/th/2026-12-07-orb-10-density-without-frequency.md) · [Audit](../research/notes/orb-10-density-without-frequency-audit.md). | ORB-02 ORB-09 EXA-10 | FA-09; RQ-14 REC-05 |
| [x] | ORB-11 | **A finite prefix interpolation lemma.** Give a quantitative condition on cutoff gaps that transfers counts to every N. [English](_posts/en/2026-12-07-orb-11-prefix-interpolation.md) · [Thai](_posts/th/2026-12-07-orb-11-prefix-interpolation.md) · [Audit](../research/notes/orb-11-prefix-interpolation-audit.md). | FND-09 EXA-09 | FOU-04; LEAN-03 long/prefix record |

## BAS — Changing bases

Separate dependent-base theorems from independent-base problems.

Local source map: [05-structure.md](../wiki/05-structure.md) · [RQ-01-proof-reconstructions.md](../research/notes/RQ-01-proof-reconstructions.md) · [LEAN-03-long-and-prefix-interpolation.md](../research/notes/LEAN-03-long-and-prefix-interpolation.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | BAS-01 | **Grouping digits into a power base.** Relate aligned blocks of base b to single digits in base b^m. [English](_posts/en/2026-12-07-bas-01-power-base-grouping.md) · [Thai](_posts/th/2026-12-07-bas-01-power-base-grouping.md) · [Audit](../research/notes/bas-01-power-base-grouping-audit.md). | FND-11 | R48; T05 |
| [x] | BAS-02 | **Aligned and overlapping block frequencies.** Explain the phase issue and the proof that resolves it for normal streams. [English](_posts/en/2026-12-07-bas-02-aligned-phases.md) · [Thai](_posts/th/2026-12-07-bas-02-aligned-phases.md) · [Audit](../research/notes/bas-02-aligned-phases-audit.md). | BAS-01 PRO-04 | R48 §§1–3; RQ-01 §7 |
| [x] | BAS-03 | **Normality is equivalent in a base and its powers.** Reconstruct both directions with the alignment argument explicit. [English](_posts/en/2026-12-07-bas-03-power-base-normality.md) · [Thai](_posts/th/2026-12-07-bas-03-power-base-normality.md) · [Audit](../research/notes/bas-03-power-base-normality-audit.md). | BAS-02 ORB-05 | T05; R10 Thm. 3; R50 Thm. 1 |
| [x] | BAS-04 | **Multiplicatively dependent bases.** Use a common power to transfer normality between bases such as 4 and 8. [English](_posts/en/2026-12-07-bas-04-common-power-bases.md) · [Thai](_posts/th/2026-12-07-bas-04-common-power-bases.md) · [Audit](../research/notes/bas-04-common-power-bases-audit.md). | BAS-03 | T05; R50 |
| [x] | BAS-05 | **Why binary normality gives no decimal theorem.** Distinguish multiplicative independence from sharing a prime factor. [English](_posts/en/2026-12-07-bas-05-binary-decimal-separation.md) · [Thai](_posts/th/2026-12-07-bas-05-binary-decimal-separation.md) · [Audit](../research/notes/bas-05-binary-decimal-separation-audit.md). | BAS-04 | T06; R50–R51; FA-05 |
| [x] | BAS-06 | **Prescribing a set of normal bases.** Present the closure condition in Schmidt and Becher–Slaman’s theorem. [English](_posts/en/2026-12-07-bas-06-prescribed-base-sets.md) · [Thai](_posts/th/2026-12-07-bas-06-prescribed-base-sets.md) · [Audit](../research/notes/bas-06-prescribed-base-sets-audit.md). | BAS-05 | T06; R51 Satz p. 299; R09 Thm. 5 |
| [x] | BAS-07 | **Long’s unbounded-power criterion.** Prove that simple normality in unbounded powers of b suffices. [English](_posts/en/2026-12-07-bas-07-unbounded-powers.md) · [Thai](_posts/th/2026-12-07-bas-07-unbounded-powers.md) · [Audit](../research/notes/bas-07-unbounded-powers-audit.md). | BAS-02 FND-10 | T35; R49 Thms. 1–2 |
| [x] | BAS-08 | **Why finitely many simple-normality power tests fail.** Construct the periodic finite-set counterexample. [English](_posts/en/2026-12-07-bas-08-finite-power-counterexample.md) · [Thai](_posts/th/2026-12-07-bas-08-finite-power-counterexample.md) · [Audit](../research/notes/bas-08-finite-power-counterexample-audit.md). | BAS-07 EXA-02 | T35; R49 |
| [x] | BAS-09 | **Which simple-normality power sets are possible.** Explain the admissible exponent-set theorem without conflating it with full normality. [English](_posts/en/2026-12-07-bas-09-simple-power-sets.md) · [Thai](_posts/th/2026-12-07-bas-09-simple-power-sets.md) · [Audit](../research/notes/bas-09-simple-power-sets-audit.md). | BAS-07 | R22 Thm. 1 |
| [x] | BAS-10 | **Primitive bases and absolute-normality coverage.** Reduce power classes while retaining mixed-prime bases such as 6 and 10. [English](_posts/en/2026-12-07-bas-10-primitive-base-coverage.md) · [Thai](_posts/th/2026-12-07-bas-10-primitive-base-coverage.md) · [Audit](../research/notes/bas-10-primitive-base-coverage-audit.md). | BAS-04 FND-13 | RQ-14 BAS tasks |

## STR — Transformations that preserve normality

Each post proves one transfer and states exactly what it preserves.

Local source map: [05-structure.md](../wiki/05-structure.md) · [RQ-10-finite-state.md](../research/notes/RQ-10-finite-state.md) · [LEAN-prefix-and-radix.md](../research/notes/LEAN-prefix-and-radix.md) · [LEAN-03-edit-windows.md](../research/notes/LEAN-03-edit-windows.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | STR-01 | **Changing finitely many digits preserves normality.** Bound the number of affected starts for a fixed word. [English](_posts/en/2026-12-07-str-01-finite-digit-changes.md) · [Thai](_posts/th/2026-12-07-str-01-finite-digit-changes.md) · [Audit](../research/notes/str-01-finite-digit-changes-audit.md). | FND-05 FND-09 | T50; RQ-15.06 |
| [x] | STR-02 | **Deleting a finite prefix preserves normality.** Use the exact start-count split and the fixed shift discrepancy. [English](_posts/en/2026-12-07-str-02-delete-finite-prefix.md) · [Thai](_posts/th/2026-12-07-str-02-delete-finite-prefix.md) · [Audit](../research/notes/str-02-delete-finite-prefix-audit.md). | STR-01 | T50; LEAN-prefix/radix |
| [x] | STR-03 | **Prepending a finite prefix preserves normality.** Derive the reverse shift transfer with fixed-prefix constants. [English](_posts/en/2026-12-07-str-03-prepend-finite-prefix.md) · [Thai](_posts/th/2026-12-07-str-03-prepend-finite-prefix.md) · [Audit](../research/notes/str-03-prepend-finite-prefix-audit.md). | STR-02 | T50; LEAN-prefix/radix |
| [x] | STR-04 | **One digit edit affects at most k windows.** Prove the finite incidence bound before taking any limit. [English](_posts/en/2026-12-07-str-04-one-edit-windows.md) · [Thai](_posts/th/2026-12-07-str-04-one-edit-windows.md) · [Audit](../research/notes/str-04-one-edit-windows-audit.md). | FND-05 | T41–T42 |
| [x] | STR-05 | **Zero-density substitutions preserve normality.** Pass the finite edit-window bound to each fixed-word limit. [English](_posts/en/2026-12-07-str-05-zero-density-substitutions.md) · [Thai](_posts/th/2026-12-07-str-05-zero-density-substitutions.md) · [Audit](../research/notes/str-05-zero-density-substitutions-audit.md). | STR-04 FND-08 | T08; R69 §0.9; RQ-10 §2 |
| [x] | STR-06 | **Rational translations preserve normality.** Explain the rational-affine transfer for addition of a rational. [English](_posts/en/2026-12-07-str-06-rational-translations.md) · [Thai](_posts/th/2026-12-07-str-06-rational-translations.md) · [Audit](../research/notes/str-06-rational-translations-audit.md). | ORB-05 BAS-03 | T07; R68 Thm. 1 (rational special case); R30 Thm. 2.4 concerns multiplication, not addition |
| [x] | STR-07 | **Nonzero rational scaling preserves normality.** State and prove the rational multiplication/division result with base fixed. [English](_posts/en/2026-12-07-str-07-rational-scaling.md) · [Thai](_posts/th/2026-12-07-str-07-rational-scaling.md) · [Audit](../research/notes/str-07-rational-scaling-audit.md). | STR-06 PRO-04 | T07; R10 Thm. 6; R30 Thm. 2.4 |
| [x] | STR-08 | **Sparse insertions require a separate theorem.** Distinguish changed indices from shifted indices and check the source’s insertion hypotheses. [English](_posts/en/2026-12-07-str-08-sparse-insertions.md) · [Thai](_posts/th/2026-12-07-str-08-sparse-insertions.md) · [Audit](../research/notes/str-08-sparse-insertions-audit.md). | STR-05 | R68 Thm. 2; RQ-10 §2 |
| [x] | STR-09 | **Why nonlinear transformations need new proofs.** Use the example of x and x^2 to identify the absent transfer lemma. [English](_posts/en/2026-12-07-str-09-nonlinear-proof-gap.md) · [Thai](_posts/th/2026-12-07-str-09-nonlinear-proof-gap.md) · [Audit](../research/notes/str-09-nonlinear-proof-gap-audit.md). | STR-07 | RQ-10 §4; RQ-14 CMP |

## CON — Concatenation constructions and their proof components

Split a construction, its counting lemmas and its all-prefix proof into individual posts.

Local source map: [06-concatenation.md](../wiki/06-concatenation.md) · [RQ-01-proof-reconstructions.md](../research/notes/RQ-01-proof-reconstructions.md) · [RQ-02-counting.md](../research/notes/RQ-02-counting.md) · [LEAN-03-concatenation.md](../research/notes/LEAN-03-concatenation.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [x] | CON-01 | **Champernowne’s constant.** Introduce the integer concatenation and state its fixed-base theorem. [English](_posts/en/2026-12-07-con-01-champernowne-constant.md) · [Thai](_posts/th/2026-12-07-con-01-champernowne-constant.md) · [Audit](../research/notes/con-01-champernowne-constant-audit.md). | FND-11 | T10; R06 Thm. III statement p. 255, proof p. 259; R07 for all-base construction |
| [x] | CON-02 | **Counting internal words across a complete digit-length band.** Derive the position counts and isolate leading-digit restrictions. [English](_posts/en/2026-12-07-con-02-complete-band-word-counts.md) · [Thai](_posts/th/2026-12-07-con-02-complete-band-word-counts.md) · [Audit](../research/notes/con-02-complete-band-word-counts-audit.md). | CON-01 FND-05 | RQ-01 §5; R06 |
| [x] | CON-03 | **The cost of crossing concatenation boundaries.** Bound at most k-1 starts per join and normalize by total digit length. [English](_posts/en/2026-12-07-con-03-concatenation-boundaries.md) · [Thai](_posts/th/2026-12-07-con-03-concatenation-boundaries.md) · [Audit](../research/notes/con-03-concatenation-boundaries-audit.md). | FND-05 FND-09 | RQ-02 §2; LEAN-03 concatenation |
| [x] | CON-04 | **Champernowne’s direct all-prefix proof.** Combine band counts, joins and the unfinished final numeral. [English](_posts/en/2026-12-07-con-04-champernowne-all-prefix-proof.md) · [Thai](_posts/th/2026-12-07-con-04-champernowne-all-prefix-proof.md) · [Audit](../research/notes/con-04-champernowne-all-prefix-proof-audit.md). | CON-02 CON-03 ORB-11 | T10; RQ-01 §5 |
| [ ] | CON-05 | **Most long numeral strings are block-typical.** Turn overlapping-word concentration into an exceptional-string count. | PRO-11 | R07; R38; RQ-01 §6 |
| [ ] | CON-06 | **The Copeland–Erdős counting threshold.** State the density hypothesis with its correct quantifiers. | CON-05 | T11; R07 pp. 857–860 |
| [ ] | CON-07 | **The Copeland–Erdős all-prefix proof.** Control bad numerals, joins and the last partial term. | CON-03 CON-05 CON-06 | T11; RQ-01 §6 |
| [ ] | CON-08 | **Concatenating the primes.** Verify the density hypothesis for the prime sequence using the needed prime-count estimate. | CON-06 CON-07 | R07; RQ-01 §6 |
| [ ] | CON-09 | **Why square growth misses the Copeland–Erdős gate.** Compute the counting function and explain why another theorem is needed. | CON-06 | RQ-03 §1 |
| [ ] | CON-10 | **Exceptional digit mass rather than exceptional term count.** Formulate the weighted sufficient concatenation lemma. | CON-03 CON-05 | RQ-02 §§1–2 |
| [ ] | CON-11 | **From polynomial growth to small exceptional digit mass.** Prove the count-based criterion for an increasing sequence with density-zero bad indices. | CON-10 FND-08 | T36; RQ-02 §5 |
| [ ] | CON-12 | **Why an unfinished last term matters.** Isolate the maximum-term-length condition needed between cutoffs. | CON-10 ORB-11 | RQ-02 §2; LEAN-03 interpolation |
| [ ] | CON-13 | **Shiokawa’s sparse nonnormal concatenations.** State the power-density counterexample with its base and exponent restrictions. | CON-06 | T34; R39 Thm. p. 273 |
| [ ] | CON-14 | **Repeated concatenands and weighted criteria.** Compare Bugeaud’s repetition theorem with an unchanged sequence’s criterion. | CON-10 | R02 ch. 4; RQ-02 §4 |
| [ ] | CON-15 | **A sparse selection that still has normal concatenation.** Explain the positive control showing a sufficient density condition is not necessary. | CON-11 | RQ-02 §6.5 |

## ARI — Polynomial values and arithmetic-function concatenations

Keep source-based arithmetic input separate from the general counting transfer.

Local source map: [RQ-03-arithmetic-concatenation.md](../research/notes/RQ-03-arithmetic-concatenation.md) · [06-concatenation.md](../wiki/06-concatenation.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | ARI-01 | **The Davenport–Erdős polynomial-concatenation theorem.** State the positive-integer-value and nonconstant-polynomial hypotheses. | CON-09 | T12; R08 Thms. 1–2 |
| [ ] | ARI-02 | **Digit-length bands for polynomial values.** Explain why a polynomial’s growth organizes the counting argument but does not settle it. | ARI-01 | RQ-03 §2 |
| [ ] | ARI-03 | **Internal digit counts as periodic interval tests.** Translate a word in a polynomial value into a residue-interval condition. | FND-16 ARI-02 | RQ-03 §2 |
| [ ] | ARI-04 | **The Nakai–Shiokawa discrepancy theorem.** Introduce its exact smoothness, growth and base hypotheses from the primary theorem. | ARI-03 FOU-03 | R52 Thm./Cor. p. 272 |
| [ ] | ARI-05 | **The square-concatenation digit estimate.** Derive the stated fixed-word aggregate estimate for n^2. | ARI-04 | T37; RQ-03 §3 |
| [ ] | ARI-06 | **Transferring the polynomial estimate to n^2+n.** Check the same theorem’s hypotheses for this second polynomial. | ARI-04 | T37; RQ-03 §4 |
| [ ] | ARI-07 | **Aggregate cancellation does not bound every atypical term.** Separate a signed total error from exceptional-index concentration. | ARI-05 CON-11 | RQ-03 §3 |
| [ ] | ARI-08 | **The Pollack–Vandehey arithmetic-function criterion.** Introduce growth and density-zero exceptional-preimage hypotheses. | CON-11 | R25 Thms. 1.1–1.2 p. 162 |
| [ ] | ARI-09 | **Why growth alone says nothing about totient digits.** Identify the additional exceptional-preimage information needed for phi(n). | ARI-08 | RQ-03 §5 |
| [ ] | ARI-10 | **Besicovitch’s single-digit theorem for squares.** State its exceptional-count result without extending it to all words. | PRO-10 ARI-01 | R54 Thm. 3 p. 154 |

## MOD — Rational periods and modular distribution

These are the arithmetic prerequisites for series constructions.

Local source map: [RQ-05-denominators.md](../research/notes/RQ-05-denominators.md) · [07-arithmetic-series.md](../wiki/07-arithmetic-series.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | MOD-01 | **The remainder orbit of a rational expansion.** Prove the exact digit rule from p*b^n modulo q. | FND-02 | RQ-05 §1 |
| [ ] | MOD-02 | **Multiplicative order equals period length.** Prove the formula for a reduced denominator coprime to the fixed base. | MOD-01 | RQ-05 §1 |
| [ ] | MOD-03 | **Denominators sharing factors with the base.** Separate a preperiod from the remaining coprime period. | MOD-01 | R02 ch. 4; RQ-05 setup |
| [ ] | MOD-04 | **Rational word counts as residue-interval counts.** Derive the exact finite correspondence including endpoints. | MOD-01 FND-16 | RQ-05 §1 |
| [ ] | MOD-05 | **Complete primitive-root cycles.** Count full residue cycles and their interval errors. | MOD-02 MOD-04 | RQ-05 §3 |
| [ ] | MOD-06 | **Orders modulo prime powers.** State the prime-power order formula and its exceptional cases. | MOD-02 | RQ-05 §3 |
| [ ] | MOD-07 | **Incomplete orbit sums need cutoff-dependent estimates.** Explain why full-cycle balance does not control an arbitrary initial segment. | MOD-04 FOU-03 | RQ-05 §§2–3 |
| [ ] | MOD-08 | **A long period with badly biased digits.** Analyze 1/(b^m-1), its exact period and its first m-1 zero digits. | MOD-02 | T52; FA-06 |
| [ ] | MOD-09 | **Fixed-power modulus estimates for Stoneham proofs.** Introduce the uniform partial-length estimate for q=c^j with frequency dependence. | MOD-07 FOU-03 | RQ-01 Stoneham; R11 |
| [ ] | MOD-10 | **Korobov-type incomplete exponential sums.** State the relevant fixed-prime-support scope of the published estimates. | MOD-07 | R76; RQ-12 |
| [ ] | MOD-11 | **Artin-type order information and its limitation.** Distinguish a long multiplicative order hypothesis from a word-distribution estimate. | MOD-05 MOD-08 | R11 §4; RQ-14 DEN |

## SER — Arithmetic series and Stoneham numbers

Follow one series family at a time; keep tails, carries and orbit counts separate.

Local source map: [07-arithmetic-series.md](../wiki/07-arithmetic-series.md) · [RQ-01-Stoneham.md](../research/notes/RQ-01-Stoneham.md) · [RQ-04-series-criterion.md](../research/notes/RQ-04-series-criterion.md) · [RQ-12-candidate-theorem.md](../research/notes/RQ-12-candidate-theorem.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | SER-01 | **Stoneham numbers and the coprimality hypothesis.** Introduce alpha_(b,c) and the exact fixed-base theorem. | FND-11 MOD-02 | T13; R11 Cor. 4.9(i) |
| [ ] | SER-02 | **A first binary Stoneham example.** Compute a certified prefix of alpha_(2,3) using rational bounds. | SER-01 EXP-03 | RQ-04; RQ-11 |
| [ ] | SER-03 | **Bounding the tail of a Stoneham series.** Derive the error at a specified truncation stage. | SER-01 FND-09 | RQ-01 Stoneham |
| [ ] | SER-04 | **Small real errors and digit carries.** Explain why a tail bound needs distance-to-endpoint control to certify digits. | SER-03 ORB-08 | RQ-01 Stoneham; RQ-11 §3 |
| [ ] | SER-05 | **The rational-orbit blocks inside a Stoneham expansion.** Identify denominators and relevant modular orders of the truncations. | SER-03 MOD-06 | RQ-01 Stoneham |
| [ ] | SER-06 | **The incomplete-sum step in the Stoneham proof.** Reconstruct the fixed-frequency bound valid for every partial length. | SER-05 MOD-09 | RQ-01 Stoneham; R11 §4 |
| [ ] | SER-07 | **Stoneham normality for every prefix.** Assemble the orbit estimate and tail transfer without an endpoint-only shortcut. | SER-04 SER-06 ORB-11 | T13; RQ-01 Stoneham |
| [ ] | SER-08 | **The same Stoneham number in base six.** Prove the long zero-run obstruction for alpha_(2,3). | SER-01 DIO-01 | T14; R12 Cor. 1/Example 1 |
| [ ] | SER-09 | **Bailey–Crandall’s exponent-gap series criterion.** State the restricted denominator family and all monotonicity/growth assumptions. | SER-07 | T38; R11 Thm. 4.8 pp. 535–536 |
| [ ] | SER-10 | **Why rapid spacing alone does not make a normal series.** Use repeated and sparse denominator-one controls. | EXA-05 SER-03 | RQ-04 §§2–3 |
| [ ] | SER-11 | **General variable-denominator series: the missing lemma.** State the required independent incomplete-sum and carry estimates. | SER-09 MOD-07 | T30 proposed; RQ-04 |
| [ ] | SER-12 | **Kano’s Korobov-type construction theorem.** Present the one-series growth and nondivisibility hypotheses. | SER-09 MOD-10 | R75 Thm. 1 p. 911 |
| [ ] | SER-13 | **A sum of two Stoneham constants: an audited external claim.** Explain the reported theorem and the present limits of its local text review. | SER-07 AUD-03 | R74; RQ-12 §§1–2; externally reported |
| [ ] | SER-14 | **Weighted sums of three or more Stoneham constants.** State the candidate and the unresolved denominator-survival condition. | SER-13 | T39 candidate; RQ-12 §4 |

## FOU — Fourier tools and lacunary sums

Develop each analytic tool before using it in a normality reduction.

Local source map: [09-fourier.md](../wiki/09-fourier.md) · [RQ-06-lacunary.md](../research/notes/RQ-06-lacunary.md) · [RQ-14-FOU-05-weighted-differencing.md](../research/notes/RQ-14-FOU-05-weighted-differencing.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | FOU-01 | **Complex phases on the unit circle.** Introduce e(t)=exp(2*pi*i*t) through rotations and cancellation. | ORB-01 | R36; L04.3 |
| [ ] | FOU-02 | **A geometric sum and irrational rotations.** Prove equidistribution of n*theta for irrational theta using a bounded geometric sum. | FOU-01 ORB-02 | R36; R02 ch. 1 |
| [ ] | FOU-03 | **Weyl’s criterion.** Reconstruct the equivalence with vanishing sums at every fixed nonzero frequency. | FOU-01 ORB-02 | T04; R36 Satz 1 p. 315 |
| [ ] | FOU-04 | **Approximating interval tests by continuous functions.** Explain the approximation step in the proof of Weyl’s criterion. | ORB-04 FOU-01 | RQ-01 §3; R36 |
| [ ] | FOU-05 | **The Weyl-sum formulation of normality.** Combine Wall and Weyl while displaying the fixed-base and frequency quantifiers. | ORB-05 FOU-03 | T03–T04; RQ-06 §1 |
| [ ] | FOU-06 | **Why b^n*theta is not a geometric-sum problem.** Compare linear phases with the lacunary phase sequence. | FOU-02 FOU-05 | RQ-06 §3 |
| [ ] | FOU-07 | **Orthogonality gives a mean-square identity.** Compute the integral of the squared lacunary sum. | FOU-01 PRO-04 | RQ-01 §1 Fourier proof; RQ-06 §2 |
| [ ] | FOU-08 | **The Fourier proof of Borel’s theorem.** Use the metric identity, square cutoffs and interpolation. | FOU-07 PRO-12 | T02; RQ-01 §1 |
| [ ] | FOU-09 | **Metric cancellation does not imply cancellation at pi.** Identify why an integral estimate cannot certify one prescribed phase. | FOU-07 PRO-09 | FA-03; RQ-06 |
| [ ] | FOU-10 | **The finite weighted van der Corput inequality.** Prove the finite bound with weights 1-r/H and actual overlapping ranges. | FOU-01 FND-09 | T53; R88 Lemma 16.8 |
| [ ] | FOU-11 | **The exact lag phase for radix sums.** Derive h*(b^r-1)*b^n*x without changing the target point. | FOU-05 | T53; RQ-06 §3 |
| [ ] | FOU-12 | **Fixed-shift correlations as a sufficient condition.** Pass the finite differencing bound to the limit with H chosen in the correct order. | FOU-10 FOU-11 | RQ-06 §3 |
| [ ] | FOU-13 | **Why differencing alone leaves the hard problem.** Identify the missing independent correlation estimates and test the rational control. | FOU-12 EXA-01 | FA-09; RQ-06 §5 |
| [ ] | FOU-14 | **Frequency dependence in an exponential-sum estimate.** Explain why one fixed h, bounded h, and all h are different claims. | FOU-05 FND-12 | RQ-01 Stoneham; RQ-14 FOU |
| [ ] | FOU-15 | **Quantitative discrepancy from Fourier bounds.** Introduce the truncation parameter and the finite-frequency error term; source-check the exact inequality. | ORB-06 FOU-03 | R05 reading lead; R02 ch. 1 |

## DYN — Invariant measures and dynamics

Introduce measure concepts before rigidity statements; conditional applications remain conditional.

Local source map: [10-dynamics.md](../wiki/10-dynamics.md) · [RQ-09-invariant-measures.md](../research/notes/RQ-09-invariant-measures.md) · [RQ-14-RIG-02-rectangle-limits.md](../research/notes/RQ-14-RIG-02-rectangle-limits.md) · [RQ-14-REC-02-finite-attractors.md](../research/notes/RQ-14-REC-02-finite-attractors.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | DYN-01 | **An empirical orbit measure.** Turn successive orbit visits into a probability measure. | ORB-07 | T20; RQ-09 §1 |
| [ ] | DYN-02 | **Why every given weak orbit limit is invariant.** Prove the telescoping continuous-test identity and its limit. | DYN-01 | T20; LEAN-03 orbit measures |
| [ ] | DYN-03 | **Invariance does not force the uniform measure.** Use fixed-point and periodic-orbit measures as counterexamples. | DYN-02 | FA-08; RQ-09 §1 |
| [ ] | DYN-04 | **Biased Bernoulli digit measures.** Construct an invariant law with nonuniform digits and positive entropy. | PRO-01 DYN-03 INF-02 | RQ-09 §3 |
| [ ] | DYN-05 | **Birkhoff’s ergodic theorem and generic points.** State its measure-specific almost-everywhere conclusion. | DYN-01 PRO-09 | R23 reading lead; RQ-09 |
| [ ] | DYN-06 | **Rectangular averages under two base maps.** Define the mixed orbit and prove the finite boundary error. | DYN-01 | RQ-14 RIG-01 |
| [ ] | DYN-07 | **A weak rectangular limit is invariant under both maps.** Pass each finite boundary bound to the given weak limit. | DYN-06 DYN-02 | T54; RQ-14 RIG-02 |
| [ ] | DYN-08 | **Why rectangular convergence need not transfer to an axis.** State the missing sampling hypothesis without inferring a single-base conclusion. | DYN-07 | RQ-14 RIG-03 open |
| [ ] | DYN-09 | **The Rudolph positive-entropy rigidity theorem.** Explain joint invariance, joint ergodicity and the relatively-prime-base hypothesis. | DYN-04 DYN-07 | R70 Thm. 1; RQ-09 §2 |
| [ ] | DYN-10 | **Johnson’s independent-base extension.** Present its attributed scope while retaining the original-full-text access gap. | DYN-09 | R72 via R73; source check required |
| [ ] | DYN-11 | **Furstenberg’s mixed-orbit density theorem.** Explain nonlacunary semigroup density and its topological conclusion. | ORB-09 BAS-05 | R80 Thm. IV.1 p. 48 |
| [ ] | DYN-12 | **Finite attractors for a multiplication orbit.** Prove that approach to a fixed finite set forces rationality modulo one. | ORB-01 EXA-01 | T55; R30 Thm. 2.10 |

## HOT — Hot spots and one-sided frequency criteria

Keep exact-target one-sided bounds distinct from a common domination factor.

Local source map: [04-characterizations.md](../wiki/04-characterizations.md) · [RQ-00-piatetski-shapiro-1957-proof-audit.md](../research/notes/RQ-00-piatetski-shapiro-1957-proof-audit.md) · [RQ-15-one-sided.md](../research/notes/RQ-15-one-sided.md) · [RQ-15-prefix-marginals.md](../research/notes/RQ-15-prefix-marginals.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | HOT-01 | **Why lower bounds for every word can be enough.** Use the exact finite partition to force the complementary upper bounds. | FND-11 FND-14 | T47; RQ-15.04 |
| [ ] | HOT-02 | **Same-start prefix marginalization.** Prove that a word count is the sum over all suffix extensions. | FND-05 | T49; RQ-15.05 |
| [ ] | HOT-03 | **Correct frequencies at unbounded word lengths suffice.** Pass a fixed finite extension sum to its limit. | HOT-02 | T49; RQ-15.05 |
| [ ] | HOT-04 | **Piatetski–Shapiro’s common-constant criterion.** Introduce one C shared by all fixed words and all lengths. | FND-14 ORB-05 | T09/T31; R33 Thm. II; R34 Thm. 4.6 |
| [ ] | HOT-05 | **Why a constant depending on word length is insufficient.** Use the all-zero stream and a growing domination factor as a control. | HOT-04 | RQ-14 HOT-02; FA-09 |
| [ ] | HOT-06 | **From cylinder domination to finite grid unions.** Prove the finite-union step without interchanging length and prefix limits. | HOT-04 ORB-04 | RQ-14 HOT-03; LEAN-03 core |
| [ ] | HOT-07 | **The invariant-measure proof of the hot-spot criterion.** Explain how common domination and radix dynamics force Lebesgue measure. | HOT-06 DYN-02 | T09/T31; LEAN-03 core |
| [ ] | HOT-08 | **The 1957 interval-gauge refinement.** Reconstruct the precise gauge condition and its quantifiers from the supplied scan. | HOT-04 | R40 Thm. 1 pp. 317–322; RQ-00 proof audit |
| [ ] | HOT-09 | **The Bailey–Misiurewicz strong hot-spot theorem.** Distinguish its stronger cylinder formulation and converse from the uniform-C special case. | HOT-08 | R37 Thms. 1.1, 3.4–3.5 |

## DIO — Approximation, digit runs and algebraic complexity

Treat restrictions on approximation as weaker information than digit frequencies.

Local source map: [11-diophantine.md](../wiki/11-diophantine.md) · [RQ-08-simple-normality.md](../research/notes/RQ-08-simple-normality.md) · [RQ-14-irrationality-exponent-of-pi.md](../research/notes/RQ-14-irrationality-exponent-of-pi.md) · [RQ-14-HOT-01-endpoint-visits.md](../research/notes/RQ-14-HOT-01-endpoint-visits.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | DIO-01 | **A zero run gives a good radix rational approximation.** Derive the strict truncation-error bound with the starting index explicit. | FND-03 FND-09 | T51; RQ-14 DIO-01 |
| [ ] | DIO-02 | **The irrationality exponent.** Define the exponent and its quantifiers using rational approximation. | FND-07 | R79 introduction; RQ-14 exponent note |
| [ ] | DIO-03 | **Liouville’s approximation construction.** Prove the required approximation scale for the sparse series control. | DIO-02 EXA-05 | RQ-08 §3; R17 context |
| [ ] | DIO-04 | **Finite irrationality exponent bounds long zero runs.** Translate an eventual approximation lower bound into a run-length constraint. | DIO-01 DIO-02 | RQ-14 exponent note |
| [ ] | DIO-05 | **Why a run-length bound does not prove balance.** Separate individual long-run restrictions from counts of visits over many starts. | DIO-04 FND-11 | RQ-08 §3; FA-02 |
| [ ] | DIO-06 | **The published Zeilberger–Zudilin bound for pi.** Explain the stated numerical bound and its conditional uses in this project. | DIO-02 | R79 Part II; RQ-14 exponent note |
| [ ] | DIO-07 | **The exponent-two manuscript for pi: a claim to audit.** Present the manuscript’s exact claim and the pending proof-audit boundary. | DIO-06 AUD-03 | R81; not independently validated here |
| [ ] | DIO-08 | **Irrational algebraic numbers have superlinear word complexity.** State the Adamczewski–Bugeaud theorem and compare it with maximal complexity. | INF-01 DIO-02 | T23; R18 Thm. 1 |
| [ ] | DIO-09 | **Quantitative complexity and digit-change lower bounds.** Explain the two distinct complexity notions in Bugeaud–Evertse. | DIO-08 | R65 §2 |
| [ ] | DIO-10 | **Absolutely normal Liouville numbers.** Explain why very strong approximation and absolute normality can coexist. | DIO-03 ABS-01 | T22; R17 opening theorem |
| [ ] | DIO-11 | **Endpoint visits as congruence-restricted rational approximations.** Derive the exact denominator and numerator-congruence correspondence. | ORB-08 DIO-01 | T60; RQ-14 DIO-03 |
| [ ] | DIO-12 | **Why an approximation exponent alone does not count endpoint hits.** Identify the missing estimate over many starts in the BBP endpoint problem. | DIO-11 DIO-04 | RQ-14 HOT-05; RQ-14 exponent note |

## INF — Entropy, compression and selection

Each computational model gets its own definition and theorem scope.

Local source map: [12-information.md](../wiki/12-information.md) · [RQ-10-finite-state.md](../research/notes/RQ-10-finite-state.md) · [LEAN-03-normality-core.md](../research/notes/LEAN-03-normality-core.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | INF-01 | **Word complexity of a digit stream.** Define p(k), the count of distinct words, and compare with b^k. | FND-05 | R18; RQ-08 §4 |
| [ ] | INF-02 | **Shannon entropy of a finite distribution.** Introduce entropy and the convention 0*log(0)=0. | PRO-01 | R14 §2.1; T17 |
| [ ] | INF-03 | **Why the uniform distribution uniquely maximizes entropy.** Prove the finite-alphabet maximum-entropy result. | INF-02 | T17; LEAN-03 core |
| [ ] | INF-04 | **Empirical block entropy characterizes normality.** Apply the maximum-entropy result separately at every fixed length. | INF-03 FND-11 | T17; R14; R46 |
| [ ] | INF-05 | **One-digit entropy cannot certify full normality.** Use the alternating periodic control at length one and two. | INF-04 EXA-02 | RQ-08; T17 scope |
| [ ] | INF-06 | **Information-lossless finite-state compressors.** Define the machine model and the role of the final state. | INF-01 | R14; R21 §2 |
| [ ] | INF-07 | **Finite-state incompressibility and normality.** State the characterization with the exact compressor class. | INF-06 FND-11 | T18; R14 characterization theorem |
| [ ] | INF-08 | **Finite-state dimension one in the binary formulation.** Distinguish its liminf definition from empirical entropy and stronger dimension notions. | INF-06 INF-04 | T18; R21 Thm. 7.2; R46 Thm. 6.1 |
| [ ] | INF-09 | **Ziv–Lempel’s individual-sequence compression framework.** Explain the cited asymptotic finite-state benchmark and its relation to block entropy. | INF-07 | R66; R46 Thm. 5.3 |
| [ ] | INF-10 | **Agafonov’s finite-state selection theorem.** Define prefix-based selection and the infinite-output hypothesis. | FND-11 INF-06 | T19; R55 theorem p. 324 |
| [ ] | INF-11 | **Probabilistic finite-state selectors.** Introduce the extension while keeping its model separate from deterministic selection. | INF-10 | R47 Thms. 5 and 33 |
| [ ] | INF-12 | **Normality and algorithmic randomness.** Explain why computable normal streams separate normality from algorithmic randomness. | EXA-12 INF-07 | R27 reading lead; R14 |
| [ ] | INF-13 | **Why a conventional compression experiment is insufficient.** Compare one software compressor with quantification over lossless finite-state machines. | INF-07 EXP-07 | RQ-10 §1; RQ-14 ENT |

## ABS — Effective absolute-normal constructions

Existence, computation time and discrepancy are different deliverables.

Local source map: [08-absolute-constructions.md](../wiki/08-absolute-constructions.md) · [RQ-01-proof-mechanisms.md](../research/notes/RQ-01-proof-mechanisms.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | ABS-01 | **From measure-one existence to a computable example.** Introduce the effective-construction problem left open by a metric proof. | PRO-08 | R24 reading lead; R15 |
| [ ] | ABS-02 | **Avoiding finitely many bad digit events at each stage.** Explain the finite-stage construction mechanism and its invariant. | ABS-01 PRO-11 | R15; R16 |
| [ ] | ABS-03 | **Nested intervals and certified output digits.** Show what a stage must establish to determine a prefix. | ABS-02 FND-03 | R15; R16 |
| [ ] | ABS-04 | **Why construction stages need all-prefix guarantees.** Separate completed-stage estimates from intermediate prefix control. | ABS-03 ORB-11 | R16; RQ-01 mechanisms |
| [ ] | ABS-05 | **A polynomial-time absolutely normal construction.** State the model, output convention and theorem from Becher–Heiber–Slaman. | ABS-04 | T15; R15 Thm. 4.3 |
| [ ] | ABS-06 | **Nearly linear online binary computation.** Explain n*polylog(n), the cost model and the exact output claim. | ABS-05 | T15; R26 Thm. 5.5 |
| [ ] | ABS-07 | **An explicit discrepancy bound in every fixed base.** State the 3433*b/sqrt(N) bound and base-dependent starting threshold. | ABS-04 ORB-06 | T16; R16 Thm. 1 |
| [ ] | ABS-08 | **Computing an absolutely normal Liouville number.** Explain the simultaneous construction goals and their compatibility. | ABS-03 DIO-10 | T22; R17 |

## GEO — Fractals, topology and other expansions

Advanced optional branches; mark missing primary full texts before drafting proofs.

Local source map: [13-generalizations.md](../wiki/13-generalizations.md) · [10-dynamics.md](../wiki/10-dynamics.md) · [REFERENCES.md](../library/REFERENCES.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | GEO-01 | **Normality under Cantor measure.** State the Cassels conclusion in bases multiplicatively independent of three. | PRO-09 BAS-05 | T21; R67 theorem p. 95 |
| [ ] | GEO-02 | **Equidistribution from fractal measures.** Introduce the Hochman–Shmerkin result with its measure-specific typicality scope. | GEO-01 DYN-05 | T21; R19 Thm. 1.4 |
| [ ] | GEO-03 | **Sparse Cantor sets and normality in odd bases.** State the precise sparsity hypothesis and simultaneous odd-base conclusion. | GEO-01 | R42 Def./Thms. 1–3 p. 2 |
| [ ] | GEO-04 | **Hausdorff dimension versus Lebesgue measure.** Explain why size by dimension and size by measure answer different questions. | PRO-09 | R02; wiki 13; source details to check |
| [ ] | GEO-05 | **Measure-one and Baire-category largeness.** Explain the distinction and source-check the normal-set category statement. | PRO-08 | wiki 13; R02; theorem locator needed |
| [ ] | GEO-06 | **The Borel hierarchy of the absolutely normal set.** Unpack the Pi^0_3-completeness theorem as a descriptive complexity result. | FND-12 GEO-05 | T24; R13 Thm. 3.2/Cor. 3.3 |
| [ ] | GEO-07 | **Continued-fraction normality.** Introduce the Gauss-law cylinder frequencies rather than uniform digits. | FND-11 PRO-01 | R20; wiki 13 |
| [ ] | GEO-08 | **Simultaneous absolute and continued-fraction normality.** State the existence/construction theorem for the same real number. | GEO-07 ABS-01 | T25; R20 Thm. 1 |
| [ ] | GEO-09 | **Normality in variable-base expansions.** Introduce Cantor-series conventions as an extension requiring its own probability law. | FND-11 GEO-07 | wiki 13; additional primary source required |
| [ ] | GEO-10 | **Normality for noninteger-base expansions.** Explain why integer-base cylinder sizes do not transfer unchanged. | FND-16 GEO-07 | wiki 13; additional primary source required |

## EXP — Exact experiments and finite evidence

One reproducible finding or diagnostic per post; retain data-generation assumptions.

Local source map: [14-experiments.md](../wiki/14-experiments.md) · [RQ-11-experiments.md](../research/notes/RQ-11-experiments.md) · [normality_controls.py](../research/experiments/rq11_exact.py) · [lab.mjs](assets/lab.mjs)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | EXP-01 | **Counting overlapping words correctly.** Implement the complete-window convention and include absent words. | FND-05 FND-06 | RQ-11; digit lab |
| [ ] | EXP-02 | **An exact digit generator for rational controls.** Use integer remainders rather than floating-point expansions. | FND-02 MOD-01 | RQ-11 §1 |
| [ ] | EXP-03 | **Certified series digits using rational tail intervals.** Accept only digits shared by both endpoints of the certified interval. | SER-03 SER-04 | RQ-11 §3 |
| [ ] | EXP-04 | **The reproducible normality-control experiment.** Describe inputs, parameters, generated artifacts and expected control behavior. | EXP-01 EXP-02 | RQ-11 §§1–4 |
| [ ] | EXP-05 | **What the Stoneham-versus-base-six experiment shows.** Present finite control results alongside the separate infinite theorem. | EXP-03 SER-08 | RQ-11 §2; T13–T14 |
| [ ] | EXP-06 | **Estimating discrepancy from a finite orbit.** Separate an exact finite statistic from its asymptotic interpretation. | ORB-06 EXP-01 | RQ-11 §2; wiki 14 |
| [ ] | EXP-07 | **Overlapping blocks and statistical test assumptions.** Explain why naive independent multinomial reasoning can fail. | PRO-03 EXP-01 | R29; wiki 14 |
| [ ] | EXP-08 | **Chi-square tests of single-digit counts.** State the finite null model and its sample-size limitations. | PRO-01 EXP-07 | R57; R59; exact test source to check |
| [ ] | EXP-09 | **Poisson models for occurrences in pi digits.** Explain the empirical study’s model and the distinction from a normality theorem. | EXP-07 | R29 pp. 375–384 |
| [ ] | EXP-10 | **Bayesian evidence for finite digit models.** Describe what a Bayes factor compares and what it leaves unproved. | EXP-08 | R59 Examples 2–4 |
| [ ] | EXP-11 | **Monte Carlo calculations driven by pi digits.** Separate a simulation’s numerical performance from infinite normality. | EXP-09 | R58 §§1.1, 2–4 |
| [ ] | EXP-12 | **Large decimal digit surveys.** Explain the finite word lengths and coverage in Trub’s digit-statistics study. | EXP-01 EXP-08 | R57 §II |
| [ ] | EXP-13 | **A finite test can falsify a proposed numerical bound.** Show how a counterexample refutes an all-prefix estimate but cannot prove normality. | EXP-04 FND-15 | RQ-14 EMP; FA-01 |

## BBP — Pi, digit extraction and the exact BBP reductions

Present each identity, transfer and remaining conjecture separately.

Local source map: [15-pi.md](../wiki/15-pi.md) · [RQ-13-pi-transfer.md](../research/notes/RQ-13-pi-transfer.md) · [RQ-14-bbp-fourier-foundations.md](../research/notes/RQ-14-bbp-fourier-foundations.md) · [RQ-14-bbp-weyl-reduction.md](../research/notes/RQ-14-bbp-weyl-reduction.md) · [RQ-14-HOT-01-endpoint-visits.md](../research/notes/RQ-14-HOT-01-endpoint-visits.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | BBP-01 | **The normality conjecture for pi.** State one fixed-base target and distinguish simple, full and absolute versions. | FND-11 FND-13 EXA-06 | T27; local RQ-00/RQ-14 dated baseline |
| [ ] | BBP-02 | **The Bailey–Borwein–Plouffe identity for pi.** Introduce the base-16 series and derive the analytic identity. | FND-09 | T45; R28 Thm. 1 |
| [ ] | BBP-03 | **Extracting a distant hexadecimal digit.** Explain modular exponentiation in the BBP algorithm and certified precision. | BBP-02 MOD-01 | R28 §3 |
| [ ] | BBP-04 | **Why digit extraction does not prove normality.** Identify the missing many-start frequency estimate. | BBP-03 EXP-13 | FA-01; RQ-13 |
| [ ] | BBP-05 | **The exact signed BBP residue decomposition.** Derive the shared-index signed combination without assuming independent components. | BBP-02 MOD-04 | T48; RQ-14 BBP/Weyl |
| [ ] | BBP-06 | **The explicit BBP tail bound.** Prove the radius 1/[15(n+1)^2] in the stated orbit identity. | BBP-05 | T48; RQ-14 BBP/Weyl |
| [ ] | BBP-07 | **A Fourier criterion on the BBP residues.** Transfer Weyl sums from pi’s orbit to the truncated signed residues. | BBP-06 FOU-05 | T48; RQ-14 BBP/Weyl |
| [ ] | BBP-08 | **The forced base-sixteen recurrence for pi.** Derive the recurrence and identify its encoded real value. | BBP-02 REC-01 | T45; RQ-13 §1 |
| [ ] | BBP-09 | **Why the BBP recurrence cannot approach a finite set.** Combine the encoded point, tail transfer and irrationality of pi. | BBP-08 DYN-12 | T55; RQ-14 REC-02 |
| [ ] | BBP-10 | **The conditional dichotomy-to-normality theorem for pi.** State the still-unproved dichotomy premise and prove only the implication. | BBP-09 REC-04 ORB-05 | T56; R30 Thm. 1.1; RQ-13 |
| [ ] | BBP-11 | **An exact integer test for candidate endpoint hits.** Derive the finite arithmetic certificate at a fixed hexadecimal cell. | BBP-06 ORB-08 | T59; RQ-14 HOT-05 finite gate |
| [ ] | BBP-12 | **What the endpoint-hit certificate still needs.** State the two separate asymptotic tasks: endpoint visits and candidate cell frequencies. | BBP-11 DIO-12 | RQ-14 HOT-05 open |
| [ ] | BBP-13 | **Why base sixteen and base two are equivalent here.** Apply the common-power theorem to the precise pi targets. | BAS-04 BBP-01 | T05/T27; RQ-13 §3 |
| [ ] | BBP-14 | **Bellard’s alternating binary-power formula.** Introduce the identity and distinguish verified pairing from pending analytic proof. | BBP-02 | R77 eq. (1); RQ-14 BEL-01–03 |
| [ ] | BBP-15 | **Pairing Bellard terms into a positive radix.** Explain the exact algebraic grouping and what it does not yet estimate. | BBP-14 | RQ-14 BEL-01–02; LEAN-prefix/radix |
| [ ] | BBP-16 | **The Machin-family exclusion theorem.** State the excluded formula class and why it is not a universal decimal-algorithm impossibility. | BBP-03 BAS-05 | R78 Def. 1/Thm. 7; FA-11 |

## REC — Perturbed dynamics and Bailey–Crandall hypotheses

A recurrence transfer is not itself a source of equidistribution.

Local source map: [RQ-07-perturbed-dynamics.md](../research/notes/RQ-07-perturbed-dynamics.md) · [LEAN-03-perturbed-orbit.md](../research/notes/LEAN-03-perturbed-orbit.md) · [RQ-14-REC-02-finite-attractors.md](../research/notes/RQ-14-REC-02-finite-attractors.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | REC-01 | **Solving a perturbed multiplication recurrence.** Derive the exact series-coded orbit formula from y_n={b*y_(n-1)+r(n)}. | ORB-01 FND-09 | T26; RQ-07 §1 |
| [ ] | REC-02 | **Vanishing forcing gives asymptotic circle-orbit agreement.** Prove the tail bound and circle-distance convergence. | REC-01 | T26; R56 Thm. 3.1/Lemma 3.2 |
| [ ] | REC-03 | **Equidistribution transfers across vanishing circle distance.** Prove the continuous-test transfer without assuming either orbit is uniform. | REC-02 ORB-07 | T26; LEAN-03 perturbed orbit |
| [ ] | REC-04 | **Bailey–Crandall Hypothesis A.** State the actual polynomial/rational forcing restrictions and strong alternatives. | REC-01 | T29 open; R30 Hypothesis A; R56 §4 |
| [ ] | REC-05 | **A decaying rational forcing with a nonnormal orbit.** Compute r(n)=b^(-n) and its rational encoded point. | REC-01 EXA-01 | FA-07; RQ-07 §3 |
| [ ] | REC-06 | **The forcing r(n)=1/n.** Identify the logarithmic encoded constant and the unproved distribution question. | REC-01 REC-03 | RQ-07 §3; R56 |
| [ ] | REC-07 | **A Stoneham-coded positive recurrence example.** Separate normality established by arithmetic estimates from its recurrence representation. | SER-07 REC-03 | RQ-07 §3 |
| [ ] | REC-08 | **The weak dense-or-finite alternative.** Explain why density supplies words but does not give their frequencies. | REC-04 ORB-10 | R56 §4; RQ-14 REC |
| [ ] | REC-09 | **Existence of an orbit law for a BBP number.** State the invariant-limit question and distinguish existence from uniqueness and uniformity. | REC-03 DYN-02 | R56 §6; RQ-14 RIG |

## RTE — Focused frontier problems beyond the reductions

Problem posts, not claims of new theorems; use existing research IDs for the obligations.

Local source map: [RQ-14-pi-normality-roadmap.md](../research/notes/RQ-14-pi-normality-roadmap.md) · [RQ-14-parallel-todos.md](../research/notes/RQ-14-parallel-todos.md) · [RQ-13-pi-transfer.md](../research/notes/RQ-13-pi-transfer.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | RTE-01 | **Joint cancellation for the signed BBP components.** Explain why separate marginal estimates do not control the phase of their signed sum. | BBP-07 FOU-14 | RQ-14 BBP/FOU open |
| [ ] | RTE-02 | **A pointwise correlation estimate for pi.** Formulate the exact lagged-sum estimate needed after differencing. | FOU-13 BBP-07 | RQ-14 FOU open |
| [ ] | RTE-03 | **A hot-spot bound for pi’s actual orbit.** State the common domination constant required across all fixed words. | HOT-07 BBP-12 | RQ-14 HOT open |
| [ ] | RTE-04 | **A sampling theorem from mixed orbits to one axis.** Formulate the missing transfer hypothesis after rectangular invariance. | DYN-08 | RQ-14 RIG-03 open |
| [ ] | RTE-05 | **G-functions and arithmetic constants.** Define the proposed structural family and the absent orbit-distribution implication. | REC-09 | R56 §§5–7; RQ-14 GFN open |
| [ ] | RTE-06 | **A pointwise use of fractal-measure theorems for pi.** Identify the membership or scenery condition a named point would need. | GEO-02 PRO-09 | RQ-14 FRC open |
| [ ] | RTE-07 | **Bernoulli-polynomial moments as normality tests.** Introduce the moment formulation with each moment order fixed. | FOU-03 | R41 Thms. 2.1–2.3; RQ-14 ZET |
| [ ] | RTE-08 | **The Kanado–Saito zeta equivalence for algebraic irrationals.** State the algebraic hypotheses and first-moment dependence on Ridout. | RTE-07 DIO-08 | R41 Thm. 1.1/Cor. 1.2 |
| [ ] | RTE-09 | **Why the zeta-moment route does not yet settle pi.** Separate the real-phase higher moments from the missing pi-specific first-moment estimate. | RTE-08 | RQ-14 ZET open |
| [ ] | RTE-10 | **An independent entropy bound for pi.** State the missing deficit or compressor estimate instead of assuming the entropy criterion. | INF-04 INF-07 | RQ-14 ENT open |
| [ ] | RTE-11 | **A proved normal stream with a quantified edit relation to pi.** Identify the exact infinite comparison a transformation route would require. | STR-05 BBP-01 | RQ-14 CMP open |
| [ ] | RTE-12 | **Deterministic avoidance of metric exceptional sets.** State the extra input needed to apply an almost-everywhere theorem to pi. | PRO-09 FOU-09 | RQ-14 MET open |
| [ ] | RTE-13 | **Simple normality as a genuinely weaker pi target.** State the single-digit target without labelling it full normality. | FND-10 BBP-01 | RQ-08; RQ-14 WAL |
| [ ] | RTE-14 | **One pi estimate for each primitive base class.** Explain why bases three, six and ten require separate estimates or valid transfers. | BAS-10 BBP-13 | RQ-14 BAS open |

## AUD — Proof audits, counterexamples and responsible claims

One failed inference, source audit or evidence distinction per post.

Local source map: [16-proof-atlas.md](../wiki/16-proof-atlas.md) · [FAILED-APPROACHES.md](../research/FAILED-APPROACHES.md) · [RQ-00-literature-audit.md](../research/notes/RQ-00-literature-audit.md) · [RQ-15-external-audit.md](../research/notes/RQ-15-external-audit.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | AUD-01 | **A normality proof’s all-prefix audit.** Show how an endpoint-only argument can fail and how to locate a repair lemma. | EXA-09 ORB-11 | FA-10; RQ-01 mechanisms |
| [ ] | AUD-02 | **An equivalent reformulation is not a proof.** Use Weyl, entropy or recurrence criteria to expose a circular argument. | FOU-05 INF-04 | FA-09 |
| [ ] | AUD-03 | **Reading an unreviewed normality claim.** Separate a theorem statement, accessible proof, source check and validated result. | FND-12 | RQ-00 audit; RQ-15 evidence levels |
| [ ] | AUD-04 | **The Isaac tail-invariance obstruction.** State TU and the reported counterexample with exact version-dependent scope. | AUD-03 | R60 Thm. 1.1/Def. 2.1; R62–R63 |
| [ ] | AUD-05 | **Carella’s normality claims: an audit problem.** State the exact claims and identify the proof-assessment task without accepting the conclusion. | AUD-03 | R43 v5; proof assessment pending |
| [ ] | AUD-06 | **Uberti’s binary square-root claim: an audit problem.** Read the claim in its own version and state what remains unaudited. | AUD-03 | R44 §3 pp. 7–8; proof assessment pending |
| [ ] | AUD-07 | **Isaac’s 2018 square-root claim: an audit problem.** Separate this version’s argument from the earlier TU-based claims. | AUD-03 AUD-04 | R61 v5; proof assessment pending |
| [ ] | AUD-08 | **Campbell’s concatenation counterexample.** Identify the challenged extension and preserve the separate valid sparse-edit result. | CON-10 STR-05 | R64 Lemma 3/Thm. 8; R69 Thm. 2 versus §0.9 |
| [ ] | AUD-09 | **How source access limits a reconstruction.** Use Wall’s missing thesis and available alternate primary statements as an evidence example. | AUD-03 ORB-05 | R32 deferred; R10; R34 |
| [ ] | AUD-10 | **How to record a candidate theorem.** Use the weighted Stoneham-sum candidate to separate local novelty from literature novelty. | SER-14 AUD-03 | T39; RQ-12 |
| [ ] | AUD-11 | **What a finite counterexample actually refutes.** Separate a bad constant, a failed hypothesis and a refuted universal assertion. | EXP-13 | FAILED-APPROACHES reopening protocol |

## FRM — Formal proof and the project’s Lean findings

Explain one mathematical compatibility or verified lemma per post; link the existing build evidence.

Local source map: [LEAN-COVERAGE.md](../research/notes/LEAN-COVERAGE.md) · [RQ-15-compatibility.md](../research/notes/RQ-15-compatibility.md) · [RQ-15-prefix-marginals.md](../research/notes/RQ-15-prefix-marginals.md) · [LEAN-02-prefix-stability.md](../research/notes/LEAN-02-prefix-stability.md)

| Done | ID | Post topic and single focus | Prerequisites | Source / evidence starting point |
|---|---|---|---|---|
| [ ] | FRM-01 | **Formalizing a digit stream and an occurrence count.** Introduce the finite alphabet, word and all-start count definitions. | FND-05 FND-06 | T32; lean/Normality/Definitions.lean |
| [ ] | FRM-02 | **The occurrence count is at most the number of starts.** Explain the finite-filter cardinality lemma. | FRM-01 | T32 |
| [ ] | FRM-03 | **An interval of d starts contains at most d occurrences.** Explain the interval count bound and its endpoint convention. | FRM-02 | T33 |
| [ ] | FRM-04 | **Finite-prefix agreement gives identical word counts.** Prove how many symbols a finite family of length-k tests depends on. | FRM-01 | T40; LEAN-02 |
| [ ] | FRM-05 | **The exact edit-window comparison.** Explain the finite changed-start comparison before asymptotic normality transfer. | FRM-01 STR-04 | T41–T42; LEAN-03 edit windows |
| [ ] | FRM-06 | **Canonical real digits versus symbolic streams.** Explain the real-radix bridge and why canonical expansion conventions matter. | FND-03 ORB-03 | T43–T44; LEAN-prefix/radix |
| [ ] | FRM-07 | **A formal definition correction from simple to full normality.** Explain the precise predicate error and the pinned upstream definition. | FND-10 FND-11 | R83 PR #5752; RQ-15.01 |
| [ ] | FRM-08 | **The checked compatibility theorem with an upstream definition.** Cover base guards, empty words and counting endpoints without importing the conjecture. | FRM-06 FRM-07 | T46; RQ-15.02 |
| [ ] | FRM-09 | **A successful Lean build can still depend on assumptions.** Explain sorryAx, explicit axioms and declaration-specific dependency inspection. | FRM-01 AUD-03 | FA-12; RQ-15.12 |
| [ ] | FRM-10 | **Reproducing a proof under pinned revisions.** Explain the exact toolchain, dependency and licence evidence a reproduction requires. | FRM-09 | RQ-15.03/.12; R83–R86 |
| [ ] | FRM-11 | **Why checking a definition bridge does not reproduce other proofs.** Separate T46 from the external Champernowne/Copeland–Erdos reports. | FRM-08 FRM-10 | R84–R86; RQ-15 audit |
| [ ] | FRM-12 | **Conditional theorems in a proof assistant.** Explain why a checked implication leaves its conjectural premise unproved. | BBP-10 FRM-09 | T56; RQ-14 REC-04 |

## Coverage audit and source gaps

The local ledger’s T01–T60 are represented. In particular, T09 and T31 are the same common-constant criterion and are not two discoveries; T15 contains two algorithms with different costs. RQ-00–RQ-13 feed the classical, arithmetic, experimental and synthesis tracks. RQ-14 feeds the focused pi reductions and open-route posts. RQ-15 feeds the evidence, compatibility and import-audit posts. LEAN-01–03 supply formalization context. All sixteen wiki chapters and stages 0–7 of the earlier reading curriculum have corresponding tracks.

| Source family | Topic coverage |
|---|---|
| T01–T09 | EXA-01; PRO-07–08; ORB-05; FOU-03; BAS-03–06; STR-05–07; HOT-04–07 |
| T10–T19 | CON-01–08; ARI-01–06; SER-01–08; ABS-05–07; INF-04/07–11 |
| T20–T29 | DYN-02; GEO-01–02/06/08; DIO-08/10; REC-01–04; BBP-01/10; RTE-08 |
| T30–T39 | SER-11/09/14; HOT-04; FRM-02–03; CON-13/11; BAS-07–08; ARI-05–06 |
| T40–T49 | FRM-04–08; STR-04; FND-03–04; ORB-03; BBP-02/05–08; HOT-01–03 |
| T50–T60 | STR-01–03; DIO-01/11; MOD-08; FOU-10–11; DYN-07/12; BBP-09–12; ORB-09 |
| Failed approaches FA-01–12 | EXA-07; EXA-06; PRO-09; EXA-02; BAS-05; MOD-08; REC-05; DYN-03–04; AUD-02; EXA-09; BBP-16; FRM-09 |
| Remaining research obligations | RTE posts explain the existing RQ-14 tasks; SER-11/14 retain RQ-04/RQ-12 gaps; FRM-10–11 retain the RQ-15.03 access blocker |

**Existing access limitations to carry forward (not new failed downloads this session):**

- R32, Wall’s 1949 thesis: full text was not obtained and is deferred by prior user direction. [Institutional record](https://math.berkeley.edu/publications/normal-numbers). Use the available Maxfield/Bugeaud passages for ORB-05; do not claim a fresh reading of the thesis.
- R71, Host’s *Nombres normaux, entropie, translations*: only its abstract was checked in the research baseline. [DOI/landing page](https://doi.org/10.1007/BF02761660). A separate exact-theorem post is reserved below pending the primary full text.
- R72, Johnson’s *Measures on the circle invariant under multiplication by a non-lacunary semigroup*: original full text remains unchecked. [DOI/landing page](https://doi.org/10.1007/BF02808098). DYN-10 must retain its attribution through R73 until the original is checked.
- R86, external classical formalization: [reported repository](https://github.com/xiangyazi24/normal) returned 404 in the 2 December audit. No verified direct archive URL or revision is available. FRM-10–11 must not claim reproduction; source acquisition remains RQ-15.03.
- R05/R23/R24/R27 include reading leads or passages not independently audited here. GEO-04–05, GEO-09–10, FOU-15 and EXP-08 require exact primary statement/test locators before drafting theorem-level accounts. Reuse local copies first; if a newly needed full text cannot be downloaded, record and report its title, direct URL if known, fallback DOI and reason.
- R43/R44/R61 and R74/R81 are claim/audit topics, not accepted additions to the established theorem list. Preserve exact revisions and the prior audit’s scope. Historical records of external platforms are not live proof-status evidence.

## Reserved extension topics needing additional source work

These are concrete single-topic assignments too. Their source work is an explicit dependency; they may expand the plan without changing existing IDs.

| Done | ID | Post topic and single focus | Prerequisites | Source gate |
|---|---|---|---|---|
| [ ] | EXT-01 | **Host’s normality criterion.** Explain the exact entropy/conservativity hypothesis and almost-everywhere conclusion. | DYN-05 DYN-09 | R71 primary full text and theorem locator required; abstract-only baseline |
| [ ] | EXT-02 | **A de Bruijn cycle as a finite balance example.** Show exact fixed-length word counts in a cyclic sample and distinguish cyclic from infinite normality. | EXA-02 FND-06 | Acquire/check a primary combinatorial source; do not infer full normality from a finite cycle |
| [ ] | EXT-03 | **A normal number’s transcendence is a separate question.** Use the specified Champernowne constant and verify the appropriate transcendence theorem. | CON-04 DIO-02 | Locate and read the primary theorem before attributing a result |
| [ ] | EXT-04 | **A Martin-Lof random sequence is normal.** Reconstruct the effective-null-set implication in the chosen base. | PRO-11 INF-12 | R27 is a reading lead; obtain an exact accessible primary proof/source |
| [ ] | EXT-05 | **A single normal number need not stay normal under arbitrary addition.** Use x plus -x with canonical fractional digits and rational-affine invariance to give the precise counterexample. | STR-07 EXA-01 | Elementary derivation to audit; distinguish independent randomness from deterministic addition |
| [ ] | EXT-06 | **The algebraic-number normality conjecture.** State absolute normality for irrational algebraic reals and compare it with the proved complexity theorem. | DIO-08 BAS-10 | T28; R18/R41; refresh the literature before any current-frontier claim |

## Session handoff

- **Current assignment and counts:** use [Progress and resumption](#progress-and-resumption), the single current checkpoint in this file. Dated build results and earlier session boundaries remain in [LOGS.md](LOGS.md).
- **Legacy split map:** digits -> FND/MOD; blocks -> FND/EXA; construct -> CON/ARI; borel -> PRO; wall -> ORB; weyl -> FOU; stoneham -> MOD/SER; domination -> HOT; absolute -> ABS; dynamics -> DYN/REC; information -> INF; approximation -> DIO; open-questions -> BAS/GEO/RTE; pi -> BBP/RTE. These are source groupings, not completed rewritten topics.
- **Retirement status:** all 28 legacy posts were retired under the 6 December authorization and [editorial audit](../research/notes/LEARN-LEGACY-01-audit.md). Retain the original manuscripts, excluded archive and manifest. Reactivation requires the current topic/source gate.
- **Open acceptance gates:** reader observations and an authorized live deployment remain separate from local editorial/build checks. See the [pilot and release protocols](README.md#undergraduate-reading-pilot).

## Reader milestones

These personal study checkpoints were consolidated from the earlier reading
curriculum on 6 December 2026. L00–L07 IDs remain stable because source notes
and topic rows refer to them. Their checkboxes record a reader's learning;
they do not mark any of the 281 English/Thai topic pairs complete or satisfy a
missing prerequisite post. The numbered topic inventory above owns article
production. External reading links are retained as starting points; their live
availability was not rechecked during this documentation cleanup.

**Audience:** technically literate reader without formal mathematical training. Programming, language-model or statistics experience is helpful but not assumed. The order is deliberate: elementary proofs before graduate-level tools. Check a task only after completing its checkpoint; reading passively is not sufficient. No fixed deadline is assumed.

Use [learning notes](../templates/LEARNING-NOTE.md) for each milestone. Read the wiki page before the primary paper. Skip advanced prerequisites only if you can solve the associated checkpoint without assistance.

### Stage 0 — Mathematical literacy (start here)

- [ ] **L00.1 — Number systems.** Read [foundations](../wiki/01-foundations.md) and [OpenStax Precalculus 2e](https://openstax.org/books/precalculus-2e/pages/1-introduction-to-functions) as needed. Learn fractions, real numbers, integer powers, place value, floor and fractional part. **Checkpoint:** convert 13 to binary, 0.101₂ to decimal, and 1/3 to binary; explain why rational expansions repeat.
- [ ] **L00.2 — Logic and proof.** Read Richard Hammack's [Book of Proof](https://richardhammack.github.io/BookOfProof/) (logic, sets, direct proof, contradiction, induction). **Checkpoint:** write the negation of “for every ε>0 there exists N such that for every n≥N…”; prove that the sum of two even integers is even.
- [ ] **L00.3 — Sequences, limits and series.** Use [Khan Academy Precalculus](https://www.khanacademy.org/math/precalculus) (series; limits and continuity), and [OpenStax sequences and series](https://openstax.org/books/precalculus-2e/pages/11-key-concepts). **Checkpoint:** prove $1/n\to0$, sum $\sum_{j\ge1}2^{-j}$, and distinguish a finite prefix from an asymptotic limit.
- [ ] **L00.4 — Counting and probability.** Read probability and combinatorics in the same resources. **Checkpoint:** count 4-bit strings and those starting with `01`; explain expectation, independence and why adjacent overlapping blocks are not independent.
- [ ] **L00.5 — Modular arithmetic.** Learn congruences, gcd, Euclidean algorithm, primes and modular exponentiation (Hammack; use R02 later). **Checkpoint:** calculate $2^n\bmod9$ for n=1,…,6 and identify its period.

**Stage exit:** explain all five terms — sequence, limit, quantifier, probability, modulo — with your own examples.

### Stage 1 — Understand the normality problem

- [ ] **L01.1 — First orientation.** Read [Wikipedia: Normal number](https://en.wikipedia.org/wiki/Normal_number), then [foundations](../wiki/01-foundations.md). **Checkpoint:** state simple, full and absolute normality precisely in your own words.
- [ ] **L01.2 — Examples.** Read [examples](../wiki/02-examples.md). **Checkpoint:** explain why `0123456789` repeated forever is simply normal but not normal, and why every rational fails full normality.
- [ ] **L01.3 — Constructive intuition.** Read [concatenation](../wiki/06-concatenation.md), up to Champernowne. Write a short program or hand-count the first 100 digits. **Checkpoint:** explain why a normal sequence need not be unpredictable.
- [ ] **L01.4 — Finite evidence.** Read the finite-prefix argument in [examples](../wiki/02-examples.md). **Checkpoint:** give normal and non-normal continuations of any fixed prefix.

**Stage exit:** give a five-minute explanation of normality to another non-mathematician, including why π being irrational is not enough.

### Stage 2 — Probability, measure and Borel

- [ ] **L02.1 — Random variables.** Study Bernoulli variables, expectation, variance, Chebyshev's inequality, independent events. Use [MIT 6.041SC](https://ocw.mit.edu/courses/6-041sc-probabilistic-systems-analysis-and-applied-probability-fall-2013/) or an introductory probability text. **Checkpoint:** derive the expectation and variance of a count of a single digit among N independent digits.
- [ ] **L02.2 — Probability-one events.** Study countable unions, null sets, strong law, first Borel–Cantelli lemma; use the same course and [Borel page](../wiki/03-borel.md). **Checkpoint:** explain why probability one does not mean every number.
- [ ] **L02.3 — Borel's proof.** Reconstruct [03](../wiki/03-borel.md) with the strong law, then optionally with Chebyshev and square subsequences. Read R02 chapter 4. **Checkpoint:** write a complete proof for one fixed base and extend it to all bases.

**Stage exit:** identify precisely why the proof cannot establish the normality of π.

### Stage 3 — Classical constructive proofs

- [ ] **L03.1 — Champernowne.** Read [06](../wiki/06-concatenation.md), then R06. **Checkpoint:** derive the count $b^{m-k}$ for a fixed internal word and explain boundary and arbitrary-prefix issues.
- [ ] **L03.2 — Concentration.** Study the binomial distribution and a Hoeffding/Chernoff bound. **Checkpoint:** explain why highly atypical words form exponentially small fractions of long strings.
- [ ] **L03.3 — Copeland–Erdős.** Read R07, with [06](../wiki/06-concatenation.md) as a guide. **Checkpoint:** explain why $X/\log X$ satisfies the density condition but $X^{1/2}$ does not.
- [ ] **L03.4 — Polynomial concatenations.** Read R08 and the corresponding part of R02. Focus first on the theorem and proof structure, not every technical estimate. **Checkpoint:** list the new ingredients needed beyond Copeland–Erdős.

**Stage exit:** produce one proof reconstruction and one paper annotation, using [templates](../templates/PROOF.md).

### Stage 4 — Equidistribution and Fourier analysis

- [ ] **L04.1 — Fractional parts and uniform distribution.** Read [04](../wiki/04-characterizations.md), then R02 chapter 1. **Checkpoint:** show how occurrence of `37` becomes membership in [0.37,0.38).
- [ ] **L04.2 — Wall's equivalence.** Reconstruct the proof by radix intervals and interval approximation. **Checkpoint:** justify why checking all radix intervals implies uniform distribution for arbitrary intervals.
- [ ] **L04.3 — Complex numbers and Fourier basics.** Review complex arithmetic, Euler's formula, geometric series, integrals of sine/cosine, and uniform approximation by trigonometric polynomials. **Checkpoint:** calculate $\int_0^1e^{2\pi iht}dt$ for nonzero integer h.
- [ ] **L04.4 — Weyl's criterion.** Read [09](../wiki/09-fourier.md), R05 and R02 chapter 1. **Checkpoint:** prove equidistribution of $\{n\theta\}$ for irrational θ and explain why the same geometric sum argument fails for $\{b^n\theta\}$.
- [ ] **L04.5 — Discrepancy and lacunary sums.** Reconstruct the mean-square proof in [09](../wiki/09-fourier.md). **Checkpoint:** derive $\int|S_N|^2=N$ and explain why the estimate is not a pointwise bound.

**Stage exit:** translate the normality definition into the Weyl-sum problem, stating all quantifiers.

### Stage 5 — Arithmetic series: the most relevant bridge to constants

- [ ] **L05.1 — Rational periodic expansions.** Revisit modular arithmetic and multiplicative order. **Checkpoint:** prove that a reduced fraction with denominator coprime to b has a periodic base-b expansion of length equal to the order of b.
- [ ] **L05.2 — Stoneham numbers.** Read [07](../wiki/07-arithmetic-series.md), then R11 and R12. **Checkpoint:** derive a tail bound and explain why one must also analyze carries and modular residue distribution.
- [ ] **L05.3 — Base dependence.** Read [05](../wiki/05-structure.md), R02 chapters 4 and 6, and R09. **Checkpoint:** explain why normality in binary and base 4 are equivalent but binary and decimal are not.
- [ ] **L05.4 — Absolute constructions.** Read [08](../wiki/08-absolute-constructions.md), then R15 and R16. **Checkpoint:** explain why controlling one prefix per stage is insufficient without intermediate-length estimates.

**Stage exit:** write a comparison of combinatorial and arithmetic-series proofs, listing the assumptions specific to each.

### Stage 6 — Advanced tracks (parallel options)

These are graduate-level topics. Do not feel obliged to complete every branch before proceeding; the first branch is especially useful for the project.

- [ ] **L06.1 — Measure and ergodic theory.** Learn sigma-algebras, Lebesgue measure, integrable functions, invariant measures and Birkhoff's theorem. Read [10](../wiki/10-dynamics.md), then R23 and R19. **Checkpoint:** show every weak limit of orbit empirical measures is invariant; give a non-Lebesgue invariant measure.
- [ ] **L06.2 — Diophantine approximation.** Read [11](../wiki/11-diophantine.md), R02 chapters 2, 7 and 9, then R18. **Checkpoint:** derive the zero-run approximation bound and explain why even maximal word complexity is insufficient.
- [ ] **L06.3 — Information theory and automata.** Read [12](../wiki/12-information.md), R14 and R21. **Checkpoint:** derive the entropy/KL identity and distinguish finite-state from general-purpose compression.
- [ ] **L06.4 — Topology and generalized expansions.** Read [13](../wiki/13-generalizations.md), R13 and R20. **Checkpoint:** contrast measure-one and comeagre sets; explain why continued-fraction normality does not use uniform single-digit frequencies.
- [ ] **L06.5 — Computational laboratory.** Read [14](../wiki/14-experiments.md). Reproduce counts and discrepancy on controls using exact digit-generation methods. **Checkpoint:** produce a reproducible report with caveats about overlap dependence.

### Stage 7 — Research preparation and π

- [ ] **L07.1 — Synthesize.** Read [proof atlas](../wiki/16-proof-atlas.md), and complete a theorem/assumption comparison. **Checkpoint:** identify three invalid arguments and provide counterexamples.
- [ ] **L07.2 — Read BBP.** Read [15](../wiki/15-pi.md), then R28. **Checkpoint:** distinguish digit extraction from uniform distribution.
- [ ] **L07.3 — Read Bailey–Crandall.** Read R30 closely. **Checkpoint:** derive the recurrence reduction and state Hypothesis A's actual hypotheses and alternatives from the source.
- [ ] **L07.4 — Examine empirical evidence.** Read R29. **Checkpoint:** state what the experiment supports, and what it cannot prove.
- [ ] **L07.5 — Choose a small research question.** Read the [agent backlog](../research/AGENT-TODO.md). **Checkpoint:** formulate one candidate lemma, list its known analogues, and attempt to disprove it before trying to prove it.

**Final exit criterion:** understand at least one complete constructive normality proof, one equidistribution proof, and the reason each method is insufficient by itself for π. That is a meaningful research milestone even without a new theorem.
