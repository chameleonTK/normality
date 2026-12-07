# Learning blog session log

[Backlog](BLOG_TODOS.md) · [Reader milestones](BLOG_TODOS.md#reader-milestones)

This is chronological history. Earlier next steps, session boundaries and build
counts describe their dated revisions; use [the current backlog](BLOG_TODOS.md#progress-and-resumption)
for the active assignment.

## 2026-12-04 · BLOG-01 opened and completed

- **Scope.** Adapt the research curriculum for undergraduates, beginning with long division and ending at a precisely stated gap in a proposed route to π. Use the reference blog’s question-led exposition, familiar examples and stick-figure diagrams.
- **Sources reviewed.** The reading plan, theorem ledger, project bibliography, wiki entry on π, failed-approach registry and the public reference blog. The site content will include links to original papers and standard references when available.
- **Result.** Mapped three stages: foundations, classical proofs and advanced perspectives. The first edition covers digit expansions, full versus simple normality, Champernowne and Copeland–Erdős, Borel, Wall, Weyl, Stoneham, dynamics, entropy, approximation and π.

## 2026-12-04 · BLOG-02–06 opened

- **Scope at checkpoint.** Drafts for eleven paired articles are in [English](content/en.txt) and [Thai](content/th.txt). The illustrations and styles are in [art.py](art.py) and [style.css](assets/style.css). Source linkage, rendered pages, lab behavior and GitHub Pages packaging still require verification.
- **Assumptions.** English is the default at the root, with addressable Thai counterparts. The first release uses a generated static site and a manually triggered Pages workflow. Source manuscripts and project records stay outside the Pages artifact.
- **Next ready action.** Connect the manuscripts, illustrations and references through the static page generator, then verify rendering and the lab under a repository subpath.

## 2026-12-04 · BLOG-02–09 resumed

- **Starting state.** Workspace access returned. The bilingual manuscripts, illustrations and stylesheet survived. The interrupted generator write did not create a file.
- **Acceptance checks.** Build and audit both languages, links, illustrations, checkpoints, the digit laboratory and the Pages artifact. Draft the later-edition lessons from the local theorem ledger. Keep participant feedback and live deployment verification separate from local technical checks.

## 2026-12-04 · BLOG-02–07 local acceptance completed

- **BLOG-02 and BLOG-07.** Integrated fourteen illustrated posts per language. The three additions explain the common domination constant in the Piatetski–Shapiro criterion, all-prefix control in absolute constructions, and the gaps between complexity, base transfer and normality for specified constants. Cross-checked the new statements against the project ledger, the [1951 primary record](https://www.mathnet.ru/eng/im3297), the [2017 construction](https://arxiv.org/abs/1707.02628), and the linked references on the open questions.
- **Mathematical self-audit.** Checked the base and frequency quantifiers, the difference between finite and infinite counting conventions, overlapping windows, interval endpoint conventions, and the direction of the BBP conditional implication. Clarified the Champernowne sketch's normalization against the entire prefix and used max(0, L−k+1) in both language versions for finite windows. Reworded the advanced statements as proof ideas where steps are omitted.
- **BLOG-03 and BLOG-05.** Built 32 static HTML pages, including both indexes and labs, and checked 806 relative references, translation links and fragments. A clean second build matched the local preview byte-for-byte. In the browser under a simulated /normality/ project path, verified an English article, the same Thai article via its language link, the solution disclosure, Thai lab states, and the 390-pixel mobile layout. The mobile contents menu now folds below the article heading. This was a technical and mathematical self-audit. No participant results were collected.
- **BLOG-04.** Four automated tests passed, covering overlapping and absent blocks, normalization of whitespace and hexadecimal letters, and rejection of invalid input. In the Thai lab, confirmed that 000 produces two occurrences of 00, that 0102 triggers a base-2 validation message, and that the π preset switches to decimal and yields 49 complete two-digit starts.
- **BLOG-06.** Added a manually dispatched [Pages workflow](../.github/workflows/learning-pages.yml). Parsed its YAML and checked that the designated artifact contains only the generated site and runtime assets. The workflow is prepared locally and has not run on GitHub.
- **BLOG-08 and BLOG-09.** Prepared the [bilingual pilot protocol and live smoke test](README.md#undergraduate-reading-pilot). BLOG-08 remains open for authentic undergraduate observations and revisions. BLOG-09 remains open pending authorization to publish and a live deployment to verify.

## 2026-12-04 · BLOG-08 and BLOG-09 preflight resumed

- **Scope.** Rehearse release verification against a local project URL and make the pilot results easier to record. The main branch is ahead of its remote tracking reference; Pages preparation is limited to the learning-site files.
- **Acceptance checks.** Verify that the proposed release check detects missing or mismatched pages and assets. Exercise the pilot answer key and correct any ambiguity. Keep both tasks open until participant observations and an authorized live URL are available.

### Preflight results

- **BLOG-08.** Rehearsed the mathematical answer key with exact interval endpoints, overlapping counts, the base-power example and the balanced-prefix control. Clarified the Thai base-4-to-base-8 solution by naming base 64 as the intermediate step. Added an observation sheet in [pilot protocol](README.md#undergraduate-reading-pilot). Participant observations and any resulting revisions are pending.
- **BLOG-09.** Added `--site-url` to [check.py](check.py). Under a simulated project URL, verified all 32 pages and both runtime assets against the local build. Confirmed that it rejects a stale Thai article and a missing lab script. The 806 internal-reference checks and all four lab tests passed again. A live deployment remains pending authorization.

## 2026-12-04 · BLOG-10 opened

- **Scope.** Rewrite the Thai edition as original Thai exposition, expand all fourteen articles in both languages, and show the integer part and decimal point in the homepage illustration.
- **Acceptance checks.** Each post defines its own notation, develops a worked example, states and justifies its principal result at the appropriate level, and offers a solved checkpoint. Verify both editions, the homepage artwork, and the local static build.

### BLOG-10 completed locally

- **Editorial scope.** Rewrote the Thai homepage, article titles and text, navigation, captions, and lab prompts. Used the question-led exposition and worked examples in the user's [entropy](https://chameleontk.github.io/understanding-information-entropy/), [π](https://chameleontk.github.io/pi-is-transcendental/), and [SHAP](https://chameleontk.github.io/understanding-shap/) essays as style references. Expanded all fourteen articles in both languages, with independently structured treatments, displayed equations, intralanguage reading links and bilingual worked checkpoints. Both home illustrations now begin with 3.1415.
- **Mathematical self-audit.** Checked fixed-base and fixed-word quantifiers, canonical endpoints, overlap counting, all-prefix versus subsequential limits, Stoneham's incomplete sums, the common domination multiplier, the constructive square-checkpoint schedule, and the difference between empirical and asymptotic claims. Reused local theorem and source records for the named results. Exact small controls passed for nonleading concatenation windows, Stoneham's reduced phase identity, and the BBP modular signs and tail coefficient estimate. The BBP bound applies to coefficients with j ≥ 1, sufficient for all tails used in the reduction. The learning text labels the open pointwise Fourier and recurrence inputs separately from the verified implications.
- **Verification.** Both builds produced the same 32 pages and assets byte-for-byte. The static checker followed 900 relative references and verified the five visible SVG digit labels and accessible description on both homepages. The four lab tests passed. Chrome rendered the Thai Champernowne article and showed its section links and checkpoint. The browser session did not complete a fresh interactive walkthrough of the final build.
- **Next ready work.** [BLOG-08](README.md#undergraduate-reading-pilot) awaits participant observations. BLOG-09 awaits an authorized deployment and a live URL. [Manuscripts](content/) · [Build and preview](README.md).

## 2026-12-05 · BLOG-10 follow-up opened

- **Scope.** Fill the remaining proof gap in the prime-concatenation lesson and give a certified numerical BBP example and finite-set argument in the π lesson. Use the established local research results and rerun the technical checks for both editions.

### Follow-up completed locally

- **Construct lesson.** Added a proof of Copeland–Erdős using the finite-word concentration bound from Hoeffding, the density hypothesis, and a last-partial-numeral estimate. Reviewed the overlap partition, the choice 1−η < θ < 1, and the conversion from exceptional numeral count to digit mass. The proof keeps b, the word, and the tolerance fixed until after the prefix limit.
- **π lesson.** Derived the positive tail bound 1/[64(n+1)²] directly by pairing fractions. Added the exact second-digit certificate R₁ = −3019/4095 and the finite-set exclusion for the true orbit. The article still identifies the dichotomy and pointwise phase cancellation as open inputs. Exact arithmetic verified the intervals for the first three hexadecimal digits 2, 4 and 3.
- **Verification.** A clean second build matched the first. All 32 pages, 913 relative references, and the four digit-lab tests passed. Chrome opened the generated Thai homepage by file path and reported its title. Browser automation did not expose the rendered document body in this pass, so the final artwork and language links were verified in the generated HTML. The undergraduate pilot and hosted verification remain open.

## 2026-12-05 · LEARN-PLAN-01 / LEARN-JEKYLL-01 opened

- **User scope:** replace the learning backlog with a comprehensive, source-linked inventory of single-topic posts and implement the local Jekyll foundation. The user selected deferring all post rewrites to later sessions.
- **Assumptions:** retain English/Thai pairing, undergraduate progression, original manuscripts and existing local research records. The current research backlog remains authoritative for proof obligations; this editorial task does not close research gates.
- **Current status:** source inventory and site inspection in progress. Consult the local bibliography, theorem ledger, research notes, failed-approach registry and prior curriculum before creating the topic list.
- **Acceptance:** stable topic IDs, prerequisites, source/status boundaries and resumable checkboxes; Jekyll build, language navigation, assets and existing lab verified locally. No publication or remote repository changes.

## 2026-12-05 · LEARN-PLAN-01 completed

- Replaced learning/BLOG_TODOS.md with 281 single-topic assignments across 24 tracks, stable IDs, prerequisite/source columns, completion gates, source-access limits and a coverage map for T01–T60, RQ-00–15, the wiki and failed approaches.
- Self-audit scope: editorial/source mapping only; no mathematical proof or literature status was newly certified. All new topic checkboxes remain open.
- User confirmed this session ends at the plan and Jekyll foundation. Next writing assignment is FND-01 as a separate English/Thai pair.

## 2026-12-05 · LEARN-JEKYLL-01 completed locally

- **Deliverables.** Jekyll 4.4.1 configuration and locked bundle; shared layouts/includes/data; 28 individual legacy post files preserving both original text archives; original illustrations, stylesheet and digit lab; unpublished one-topic template; source-aware artifact/topic checker; updated local build documentation and manually dispatched Pages workflow. The public artifact excludes manuscripts, plans, research records, PDFs and build scripts.
- **Verification.** Standard documented Jekyll builds passed at the root and /normality. Both artifacts passed 32-page and 901-internal-link checks. The local HTTP comparison matched all 34 public files. Exact comparison of every legacy title, introduction, section, checkpoint and solution against the original source passed. All four existing lab tests passed. The 281-topic prerequisite graph has no missing dependencies or cycles, and every linked local source exists. Workflow YAML and manual-only trigger were checked locally.
- **New-post integration check.** Temporary fixtures outside the source tree exercised four paired rewritten-format test files: Markdown math markup, new-post catalog placement, counterparts, prerequisite links, edition navigation and rejection of a missing published translation. These are test fixtures, not authored lessons, and do not complete any topic.
- **Self-audit and limits.** This is an editorial/source-mapping and implementation self-audit, not a new proof check or frontier search. The browser access host was unavailable, so no new visual/mobile/browser-interaction acceptance is claimed; MathJax browser typesetting was not visually verified. The original lab logic and stylesheet are unchanged. No GitHub workflow ran and nothing was published, pushed or uploaded. Existing research proof statuses remain unchanged.
- **Dependencies.** Ruby-compatible Liquid 4.0.4 and the locked bundle were downloaded into ignored project-local vendor directories. No system Ruby configuration was changed.
- **Handoff.** LEARN-PLAN-01 and LEARN-JEKYLL-01 are complete; all 281 new topic checkboxes remain open. Next is FND-01 as a separate English/Thai pair using learning/templates/post.md. Participant testing and live-release verification remain separate open gates. The learning checkpoint in CONTINUE.md is updated.

## 2026-12-05 · LEARN-STYLE-01 opened

- **Scope:** adapt the local Jekyll learning site to the user-specified https://nomod.netlify.app/ reference, with a #fff page background and the supplied thinking stick-person mascot. Inspect the public design, reuse existing site components and illustration conventions, retain the separate-post content and bilingual routes.
- **Assumptions:** the mascot will be a reusable SVG rendition of the supplied figure/pose, suitable for the hero and small brand/author marks. This is a presentation change; the 281-topic writing plan and research proof statuses remain unchanged.
- **Acceptance:** reference-informed responsive layout and typography, white surfaces, consistent mascot, root/subpath build and artifact checks, relevant lab tests, and browser visual review if the access host is available. No publication.

## 2026-12-05 · LEARN-STYLE-01 completed locally

- **Reference.** Inspected the public [Nomod homepage](https://nomod.netlify.app/) and [article](https://nomod.netlify.app/how-to-travel-on-a-budget-and-enjoy-every-moment) through a read-only public browser run. Its desktop/mobile hierarchy supplied the centered serif introduction, split feature, borderless cards with rounded media, compact navigation and narrow reading column. The theme is an adaptation; no sample travel content, author identities or unrelated features were imported.
- **Implementation.** The page canvas is #fff with black type and pale-gray utilities. Source Serif 4 and Inter reproduce the reference’s typography; Noto Sans Thai supports the Thai edition. All three variable fonts are local assets, with their original SIL Open Font Licenses retained. Home, cards, article typography, contents, checkpoints and lab styling share the revised theme. Existing navigation remains usable on narrow screens.
- **Mascot.** Recreated the user-supplied round head, oval eyes, chin-resting finger, folded arms and long legs as reusable SVG paths. Full-body/head includes support the main feature, brand, card identities and adapted mathematical diagrams. The feature SVG was rasterized with the available SVG renderer and visually inspected. Original manuscript text, source article files, archived illustration generator and mathematical diagram labels were preserved.
- **Verification.** Both root and /normality Jekyll builds passed. Each artifact passed 32-page/901-internal-link checks; the topic graph still contains 281 assignments. All four lab tests passed. The HTTP comparison matched all 40 pages/runtime/font/license files. Fontconfig opened the three TrueType files and identified their families. The rendered SVG instances parsed as XML.
- **Limits.** The browser access host was unavailable. Automatic approval review rejected native Google Chrome inspection because its full app state could expose unrelated private tabs/session data. That rejection was not bypassed; no native browser state was read. The reference was reviewed separately through the public browser tool, but the local desktop/mobile layout and interactions remain unverified in a browser. Build and asset checks plus a visual review of the mascot are the local acceptance scope.
- **Handoff.** LEARN-STYLE-01 is complete within that local verification scope. No post rewrite, mathematical status change, publication, push or upload occurred. Keep the new theme and mascot for subsequent single-topic posts. FND-01 remains the next writing task.

## 2026-12-05 · LEARN-STYLE-02 opened

- **User request:** show publication dates instead of author labels, use four homepage cards per desktop row, and give different posts different mascot poses. Preserve the approved theme and article text.
- **Plan:** use each Jekyll post’s existing date in one localized shared include; keep two-column tablet and single-column phone layouts; add fourteen distinct reusable SVG poses keyed to the existing illustration slugs, shared between each English/Thai pair.
- **Acceptance:** root/subpath builds and existing artifact/lab checks; inspect rendered dates, absence of author bylines, unique per-topic poses and a rendered pose contact sheet. Native Chrome inspection remains outside this session’s scope after the prior approval rejection.

## 2026-12-05 · LEARN-STYLE-02 completed locally

- **Publication dates.** Added one shared date include to the cards, featured article and post layout; removed the author-style identity rows. Dates use the existing Jekyll post date, with localized English/Thai month names and machine-readable ISO timestamps. The current legacy posts retain their existing 4 December 2026 date; dates are not replaced by today’s build date.
- **Grid.** The reading list is now a continuous four-column desktop grid, so the first row includes four posts despite there being only three foundation lessons. Per-card categories and stage jump links remain. Existing two-column tablet and single-column phone breakpoints are retained.
- **Mascot.** Added fourteen distinct SVG poses for the fourteen existing topics: pointing (digits), counting (blocks), building (construct), raised arms (Borel), walking (Wall), circular gesture (Weyl), magnifying glass (Stoneham), marking a ceiling (domination), holding a globe (absolute), stepping (dynamics), reading (information), measuring (approximation), shrugging (open questions), and thinking (pi). The same topic uses identical pose geometry in English and Thai. The featured illustration follows its featured post’s pose. The approved thinking face remains the site’s brand mark.
- **Verification/self-audit.** Root and /normality builds and both 32-page/901-link checks passed. Checked all 28 article dates and 30 homepage dates, localized month names, removal of card author labels, fourteen unique mascot geometries and English/Thai pose parity. Rasterized and visually inspected a contact sheet of all fourteen poses. The four lab tests passed. No new browser visual acceptance is claimed; the prior native Chrome approval rejection was respected.
- **Handoff.** Updated the design guide and infrastructure checklist. The article text and 281-topic writing backlog remain unchanged; FND-01 is still the next writing assignment. No publication, push or upload occurred.

## 2026-12-05 · FND-01 opened

- **Assignment and assumptions.** First rewritten pair: positional notation in one fixed integer base b ≥ 2, with ordinary place-value arithmetic as the only prerequisite. Write English and Thai in separate writing passes; compare mathematical scope after both are drafted. No other topic is started.
- **Files.** `_posts/en/2026-12-05-fnd-01-place-value.md` and `_posts/th/2026-12-05-fnd-01-place-value.md`, initially `published: false`, using the current post template, layouts and illustration system. Preserve legacy posts and unrelated uncommitted research/site work.
- **Source starting points.** Local R02/R34, Bugeaud (2012), chapter 4 opening, equation (4.1), printed p. 78 (PDF p. 96); `wiki/01-foundations.md`; `research/notes/RQ-14-radix-word-counts.md`; L00.1 in the [reader milestones](BLOG_TODOS.md#reader-milestones). Recheck the local full text before citing it; finite arithmetic examples will be independently derived here.
- **Gate.** Both posts need a familiar opening question, gradual notation, worked examples, a solved checkpoint, exact sources, one shared topic pose, and a labelled editorial/proof audit. Run root/subpath Jekyll builds, artifact checks and the existing lab tests. Native Chrome/private-tab inspection remains excluded after the previous automatic approval rejection; browser QA is conditional on an isolated authorized surface. Keep all work local.

### FND-01 English writing pass completed

- Drafted the English post independently: thirteen objects → decimal/binary integer places → five eighths → finite weighted-sum notation → scope and checkpoint. It remains unpublished pending Thai authorship and the joint audit.
- Local PDF inspection corrected the backlog’s broad chapter locator to equation (4.1) on the chapter opening, printed p. 78 / PDF p. 96. The existing R02/R34 full text opens and extracts successfully; the existing public PDF link also opens. No additional reference or download is needed.
- End of English drafting session. The next separate writing pass starts from a Thai everyday example and the topic requirements, rather than translating the English manuscript.

### FND-01 separate Thai writing pass completed

- Authored Thai from grouping six eggs, reading base-five `23`, and sharing three quarters of a cake; introduced the finite-sum notation only after those examples. The Thai checkpoint uses base five and nine objects, rather than translating the English checkpoint. Both languages cover the same place-value rule, allowed digits, fractions, positional zeros and finite scope.
- Both posts remain `published: false` pending review. Added one shared `place-value` illustration and a distinct comparison gesture in the existing mascot include; no layout, stylesheet or legacy post was changed.

### FND-01 completed locally — first rewritten pair

- **Deliverables.** [English](_posts/en/2026-12-05-fnd-01-place-value.md) and [Thai](_posts/th/2026-12-05-fnd-01-place-value.md), one topic/file per language, independently authored in the two writing passes recorded above. Both follow the template, carry matching FND-01/fnd-01 metadata and solved checkpoints, and use the same new `place-value` comparison pose and figure. Both stayed unpublished while drafting, then became locally ready after review; explicit date 2026-12-05 records completion, never the build date. No public release occurred.
- **Sources/math.** Reused R02/R34's existing local full PDF: Bugeaud (2012), chapter 4 opening, eq. (4.1), printed p. 78 / PDF p. 96. Rechecked its public link. No new download or source gap. Both posts distinguish source-checked conventions and locally verified elementary arithmetic. Exact Fraction checks passed for 22 values plus forbidden-digit and finite integer controls. The [source/proof self-audit](../research/notes/FND-01-place-value-audit.md) records scope and controls; the [separate review](../research/notes/FND-01-review.md) found no mathematical/editorial blockers. Removed an optional unaligned row of figure weights; final review confirmed no unresolved finding. No research theorem or Lean status changed.
- **Required checks.** Root and `/normality` Jekyll builds passed with the exact commands in the handoff. Both artifact checks passed **34 pages / 953 internal links** and the 281-topic graph. All **four lab tests** passed. The root localhost comparison matched all **42 public artifacts**. Additional static checks passed for both localized dates, counterpart links, homepage feature/cards, section and solution markup, MathJax markup and byte-identical language-pair SVG. All 28 legacy post files, three layouts and the stylesheet remain byte-identical to their pre-task snapshots.
- **Visual limits.** The isolated in-app browser host was unavailable. Native Chrome/private-tab inspection was not attempted and the prior automatic approval rejection was respected. Desktop/mobile visual layout, browser MathJax and interactive acceptance remain unverified. A standalone Swift/AppKit rasterizer allowed an illustration-only visual review: replaced renderer-dependent baseline shifting with explicitly positioned base labels and inspected the corrected 1280×640 image. Both builds/checks passed again and the final language-pair SVGs are byte-identical. This is not a browser/mobile review; see the audit for scope. This topic meets the editorial/local artifact gate within the stated browser-access limitation; reader testing and public deployment are separate.
- **Handoff.** Marked FND-01 complete; completed rewritten pairs: **1 of 281**. Updated `CONTINUE.md` and the Jekyll guide. **Next: FND-02**, long division as a digit algorithm; no next-topic draft was started. LEARN-WRITE-01 remains open, as do participant and separately authorized live-release tasks. Everything remains local.

## 2026-12-06 · LEARN-LEGACY-01 and continued writing opened

- **User authorization.** Inspect the old posts against the current standard; remove those that do not meet it, then continue the remaining learning work. This supersedes the earlier instruction to keep legacy articles active. Preserve research records, unrelated edits, source manuscripts, and a local recoverable archive of any removed post. No publication or upload.
- **Initial evidence.** All 28 legacy post files (14 topics × two languages) remain active. Each lacks the current stable topic ID and dated evidence-status field; their section/source inventories show broad multi-topic lessons and incomplete exact source/access locators. Audit each pair against the present one-topic/prerequisite/source gate before retirement. This is an editorial audit, not a claim that their mathematics is false.
- **Continuation.** FND-02 is the next ready topic after the verified FND-01 pair. Its English and Thai drafts will be authored in separate passes, held unpublished until reviewed, and completed before another topic is started. Local sources first: RQ-05 §1, wiki foundations and R02/R34 chapter 4 opening eq. (4.1), printed p. 78 / PDF p. 96. Broader backlog continuation follows pair-by-pair; scope clarification is pending while this independent work proceeds.

### LEARN-LEGACY-01 completed locally

- Audited all fourteen legacy topic pairs; none met the current complete one-topic/prerequisite/evidence gate. This is an editorial finding, not a mathematical disproof. [Per-pair findings and all 28 removed paths](../research/notes/LEARN-LEGACY-01-audit.md).
- Created `content/legacy-posts-2026-12-06.tar.gz` and a detailed JSON manifest. Reopened the archive, compared every original byte-for-byte, then removed the 28 active `_posts` files. The original text manuscripts, illustration assets, research records and FND-01 pair remain intact. All retired routes are absent from both clean artifacts; the archive stays excluded.
- Repaired homepage stage anchors/navigation and the lab's former legacy-article link using current catalog routes. Root/subpath builds and both **6-page/102-link** checks passed; all **four lab tests** passed. Responsive CSS, local fonts and publication-date system remain unchanged. No browser visual claim, remote publication or upload.
- Continuity updated after this completed subtask. Continue FND-02 next; one new topic pair is complete, 280 remain.

### FND-02 English writing session completed

- Drafted English independently from decimal 1/7: familiar long division → integer remainder rule → legal digits → six exact steps → finite truncation identity and bound → solved 5/12 checkpoint. Source passage and local RQ-05 §1 consulted first. Still unpublished.
- End of this writing pass. Next, author Thai from its own concrete question and examples, then compare the mathematical scope.

### FND-02 separate Thai writing session completed

- Authored Thai independently from binary 5/8, introduced integer division and the changing units, then derived the general rule and exact remaining fraction. Used decimal 1/6 to explain a repeated state and binary 2/7 as the solved checkpoint. Both languages cover the same algorithm and all-prefix error identity with different examples/order.
- Both versions remain unpublished pending proof/editorial and artifact review. Added one shared remainder-chain figure and a distinct `long-division` mascot gesture through existing includes; dates are fixed at 2026-12-06.

### FND-02 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-02-long-division.md) and [Thai](_posts/th/2026-12-06-fnd-02-long-division.md), separately authored, reviewed and then included in the local site. Both carry date 2026-12-06, a matching topic/key, prerequisite FND-01, one shared new pose, worked examples and solved checkpoints.
- **Evidence:** [source/proof audit](../research/notes/FND-02-long-division-audit.md) distinguishes Bugeaud's source-checked conventions from the rederived recurrence. All-prefix finite identity and strict tail bound proved. Main arithmetic audit passed 2,325 rational/base cases ×12 prefixes; the [separate reviewer](../research/notes/LEARN-20261206-review.md) independently passed 147,600 exact controls and found no blockers. This is mathematical/editorial review, not formal verification or a new theorem.
- **Acceptance:** both root/subpath builds and **8-page/162-link** checks passed; all four lab tests passed. Draft math markup, dates and language-pair SVG parity passed. Shared figure rasterized and visually inspected. The isolated browser host was rechecked and unavailable on 6 December; no browser/mobile or MathJax visual claim. Native private-tab rejection was respected.
- **Next:** FND-03, expansion ambiguity and the canonical choice. Two of 281 pairs complete. No source gap, remote publication, upload or proof-status change. User scope question remains unanswered; continue the requested backlog sequentially, finishing each pair before starting another.

## 2026-12-06 · FND-03 opened

- **Scope/assumptions:** expansion ambiguity in one fixed integer base b ≥ 2; prove the terminating/trailing-maximal-digit identity, characterize equal fractional expansions by their first differing place, and specify canonical digits. FND-01 prerequisite is published. Real numbers outside [0,1) are handled by separating the integer part; integer-boundary ambiguity must be explicit.
- **Sources first:** existing R02/R34 chapter 4 opening eq. (4.1), printed p. 78/PDF p. 96; wiki foundations, T43 scope and local radix notes. No external normality claim or Lean result is imported. Build source/proof audit under `research/notes/FND-03-expansion-choice-audit.md`.
- **Writing:** separate English and Thai passes; both unpublished until mathematical/editorial review and final root/subpath verification. No FND-04 work before this pair is complete.

### FND-03 English writing session completed

- English begins with 0.25 versus 0.24999…, distinguishes finite truncations from an infinite sum, proves the maximal-tail identity, classifies collisions at their first differing position, and constructs canonical digits with floor bounds. Includes integer boundary and a solved ternary checkpoint. Remains unpublished.
- End of English pass; start a separate Thai writing session from binary halves, with its own exposition and checkpoint.

### FND-03 separate Thai writing session completed

- Thai begins with binary approximations to one half and their exact deficits, then obtains the general maximal-tail identity, classifies first-difference collisions, and constructs the canonical choice. Its solved base-five checkpoint is independent of the English ternary checkpoint. Mathematical scope agrees after separate authorship.
- Both drafts remain unpublished; shared binary-half illustration and distinct `expansion-choice` pose are ready for review.

### FND-03 completed locally

- **Deliverables:** [English](_posts/en/2026-12-06-fnd-03-expansion-choice.md), [Thai](_posts/th/2026-12-06-fnd-03-expansion-choice.md), [source/proof audit](../research/notes/FND-03-expansion-choice-audit.md). Separate authorship and different examples/checkpoints; same finite-tail limit, complete first-difference classification, integer boundaries and canonical existence/uniqueness. Both were unpublished until review, then locally ready with date 2026-12-06.
- **Review:** [separate proof/editorial reviewer](../research/notes/LEARN-20261206-review.md) found no blockers. Main exact controls passed 630 finite-tail identities and 37,800 canonical-prefix cases; reviewer independently passed 1,620 and 61,380. Finite calculations support the written general proofs; no formal-verification/new-theorem claim.
- **Acceptance:** required root/subpath builds and **10-page/222-link** checks passed, along with all four lab tests. Shared SVG parsed, bilingual parity checked and standalone 1280×640 raster visually inspected. Dates, math delimiters and solution markup passed. Full browser/mobile/MathJax visual checks remain unavailable after today's isolated-host failure.
- **Handoff:** three of 281 rewritten pairs complete; FND-04 is next. No source gap or research-status change. Legacy retirement remains in force and all work stays local.

## 2026-12-06 · FND-04 opened

- **Scope:** the canonical digit shift in a fixed integer base b ≥ 2. Define fractional part and T_b, prove one-step digit removal and the n-step identity, check terminating endpoints and distinguish an exact identity from a distribution theorem. FND-03 prerequisite is complete.
- **Sources:** existing R02/R34 eq. (4.1), printed 78/PDF96; local T43, `Radix.lean` and wiki foundations, already read in this source pass. Their convention is source-checked; the shift proof will be reconstructed explicitly. No Lean build or normality claim.
- Separate English/Thai writing sessions, unpublished drafts, shared new pose, solved checkpoints, source/proof audit and separate review before final builds.

### FND-04 English writing session completed

- English moves from decimal multiplication to T_b, proves the canonical tail identity with v<1, works through binary 5/8, handles the 0.0999… boundary trap, and derives iterates/floor digit extraction. Solved ternary checkpoint. Still unpublished.
- End of English pass; next Thai pass starts independently with the significance of an intervening zero in a decimal shift.

### FND-04 separate Thai writing session completed

- Thai begins with 0.3075 and the real zero emitted at the second shift, then defines fractional part and T_b, proves the tail identity and explains the noncanonical 0.1999… trap. Iteration/floor extraction follows, with an independent binary checkpoint. Scope agrees with English after separate authorship.
- Both drafts remain unpublished; shared decimal shift illustration and distinct pushing gesture ready for review.

### FND-04 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-04-digit-shift.md) · [Thai](_posts/th/2026-12-06-fnd-04-digit-shift.md) · [source/proof audit](../research/notes/FND-04-digit-shift-audit.md). Canonical one-step shift, exact iterates, next-digit floors, endpoint controls and explicit separation from normality. Separate authorship and solved checkpoints; date 2026-12-06.
- **Review:** [separate reviewer](../research/notes/LEARN-20261206-review.md) found no blockers and independently checked 311,850 exact iterate controls; main audit checked 48,000. All four examples/checkpoint chains pass. Shared SVG parsed, compared and visually inspected as a standalone raster. No formal-verification claim.
- **Integration:** root/subpath builds and **12-page/282-link** checks passed; all four lab tests passed. Both versions were unpublished during drafting and are locally ready after review. Internal RQ/T/Lean workflow details were moved out of the public FND-02/FND-04 exposition; provenance remains in their audits, with no mathematical changes.
- **Handoff:** four of 281 topic pairs complete; FND-05 next. Same browser-access limitation and local-only scope; no research status change.

## 2026-12-06 · FND-05 opened

- **Scope:** finite digit words and overlapping occurrences; count one specified nonempty word in a finite string using only completely contained windows. Define the digit alphabet, word length and eligible starts; distinguish word strings from integer values. No asymptotic frequency or counting-endpoint comparison yet (FND-06/07 own those). FND-01 prerequisite complete.
- **Sources first:** local R02/R34, block-count definition immediately after eq. (4.1), printed p. 78/PDF96; local T32–33/Definitions.lean and RQ-01 conventions. Reconcile zero-/one-based indices explicitly in the audit. Separate English/Thai writing passes and review before readiness.

### FND-05 English writing session completed

- English starts with two shared-digit copies of 11 in 11101, defines alphabet/ordered word, works every contained window, then gives the one-based finite count and exact eligible-start bound. Includes leading-zero distinction, short/empty input, no empty word, and an overlapping 101 checkpoint. Still unpublished. End of pass; Thai will start from a separate all-zero example.

### FND-05 separate Thai writing session completed

- Thai starts with three overlapping 00 matches in 0000, contrasts partitioning with sliding starts, then introduces ordered words/alphabet and the contained-window count. Independent 001 checkpoint and examples; same mathematical scope as English. Both drafts unpublished.
- Shared 11101 two-window figure uses a new `overlapping-words` pose. Broke the finite set definition over two math rows to keep the display compact without changing typography or CSS.

### FND-05 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-05-overlapping-words.md) · [Thai](_posts/th/2026-12-06-fnd-05-overlapping-words.md) · [source/counting audit](../research/notes/FND-05-overlapping-words-audit.md). Separate authoring sessions, different examples/checkpoints, common exact contained-window definition, allowed alphabet and leading-zero/order distinction.
- **Review:** [separate reviewer](../research/notes/LEARN-20261206-review.md) found no blockers after 134,970 finite controls; main audit passed 146,490 controls and nine direct cases. Source passage and zero-/one-based endpoint conversion read directly. Shared figure XML/parity and standalone raster inspection passed.
- **Acceptance:** both required builds and **14-page/342-link** checks passed; four lab tests passed. Draft math/date checks passed. Both versions became locally ready after review, with fixed date 2026-12-06; browser/mobile remains unverified under the stated host limitation.
- **Handoff:** five of 281 pairs complete, FND-06 next. No source gap or research theorem change. All retired routes remain removed; all work stays local.

## 2026-12-06 · FND-06 opened

- **Scope:** compare all first-N starting positions on an infinite stream with windows wholly contained in its first N digits. Prove 0 ≤ A−B ≤ min(N,k−1), then the same-limit consequence after division by N for fixed k. Explicitly test N<k, N=0 and a growing-k counterexample. Prerequisite FND-05 complete.
- **Sources first:** Bugeaud p. 78/PDF96 contained-window definition; RQ-01 conventions; LEAN-02 prefix-stability scope (safe N+k dependency versus tight N+k−1). Also read the existing Niven–Zuckerman 1951 scan, §§1–2, printed 103–104/PDF2–3, for overlapping versus residue-class context; its alignment theorem is not transferred here. No new download.
- Separate unpublished English/Thai writing sessions, shared new pose, proof/source audit and separate review before final builds.

### FND-06 English writing session completed

- English returns to 11 in a stream beginning 111011 and separates the first five digits from the first five starts. Derives the exact min(N,k−1) finite bound, all-prefix normalized error at fixed k, and a growing-length all-one counterexample. Alternating-stream checkpoint. Still unpublished; end of pass.

### FND-06 separate Thai writing session completed

- Thai starts with all-zero length-three windows at a four-digit cutoff, explicitly identifies missing lookahead information, then defines both counts and proves the boundary bound. Covers fixed-k limits, a growing-k counterexample and an independent 110110… checkpoint. Both drafts unpublished; same mathematical scope after separate authorship. Shared boundary-crossing figure and new pose ready for review.

### FND-06 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-06-counting-endpoints.md) · [Thai](_posts/th/2026-12-06-fnd-06-counting-endpoints.md) · [source/proof audit](../research/notes/FND-06-counting-endpoints-audit.md). Independently written examples/checkpoints; exact min(N,k−1) boundary bound, fixed-word normalized consequence, explicit lookahead and growing-length obstruction.
- **Review:** [separate reviewer](../research/notes/LEARN-20261206-review.md) found no blockers; independently checked 34,073 dependency-prefix/word cases, 400 sharpness controls and 20 growing-length examples. Main audit passed 21,590 exhaustive configurations and 40 growing-length cases. Source scans reused, no new reference/access gap. Shared figure XML/parity and standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **16-page/402-link** checks plus all four lab tests passed. Both drafts became locally ready after review with date 2026-12-06. Browser/mobile and MathJax visual acceptance remain unverified under the session's isolated-host limitation.
- **Handoff:** six of 281 rewritten pairs complete; FND-07 next. No research/Lean status change, publication or upload.

## 2026-12-06 · FND-07 opened

- **Scope:** one digit's limiting relative frequency in a fixed base. Define successive proportions, tolerance/threshold quantifiers, prove a periodic example using every prefix, distinguish finite evidence from an infinite limit. FND-05 prerequisite complete.
- **Sources:** existing Bugeaud Definition 4.1, printed p. 78/PDF96, read directly; Niven–Zuckerman §1, p. 103/PDF2 for historical context. No new normality theorem, probability model or reference/download needed. Separate English/Thai sessions and review before final gate.

### FND-07 English writing session completed

- English starts with oscillating zero proportions in 010101…, introduces the tolerance/threshold definition, proves the exact even/odd all-prefix bound and finite-prefix continuation control. Quantitative checkpoint at N=101 with sufficient threshold51. Unpublished; end of English pass. Thai will use periodic001 and digit1 independently.

### FND-07 separate Thai writing session completed

- Thai starts from digit1 proportions in periodic001, introduces tolerance/threshold after finite counting, and proves the all-prefix remainder-class formula tending to1/3. Uses independent N=8/tolerance checkpoint and opposite continuations of an arbitrary observed prefix. Both drafts unpublished; same limit/quantifier/evidence scope after separate authorship.
- Shared finite alternating-zero illustration and distinct `limiting-frequency` pose ready for review; caption explicitly separates illustration from an infinite proof.

### FND-07 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-07-limiting-frequency.md) · [Thai](_posts/th/2026-12-06-fnd-07-limiting-frequency.md) · [source/limit audit](../research/notes/FND-07-limiting-frequency-audit.md). Separate sessions and independent examples; precise tolerance/threshold quantifiers, all-prefix periodic bounds and same-finite-prefix/different-limit controls.
- **Review:** [separate reviewer](../research/notes/LEARN-20261206-review.md) found no blockers; 20,000 independent prefix/threshold controls and 10,395 prefix-tail identities passed. Main checks covered 10,000 prefixes per example and both exact checkpoints. Figure coordinates, XML/parity and standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **18-page/464-link** checks plus four lab tests passed. Explicit date 2026-12-06, both locally ready after review. Same browser/mobile/MathJax limitation; no source gap or research-status change.
- **User confirmed broader scope:** continue the remaining backlog sequentially. Seven of 281 pairs complete; continue to FND-08 without requesting renewed approval for each pair. Keep the pair-before-next-topic and separate-language-writing gates.

## 2026-12-06 · FND-08 opened

- **Scope:** natural density of a fixed set of positive positions; finite sets have density zero, while infinite square/cube positions can also have density zero. Include a positive-density periodic control. Prerequisite FND-07 complete; no sparse-edit preservation theorem is transferred.
- **Sources first:** local RQ-10 §2; Bugeaud Definition4.1 ratio convention; Szüsz–Volkmann1994 §0.9, printed401/PDF4, inspected visually from the existing17-page scan using the PDF skill because its text layer is incomplete. That source uses “set of density zero” but does not define the ratio there; the standard ratio definition and elementary examples will be stated/proved explicitly. No new download or access gap.
- Separate English/Thai writing sessions and unpublished drafts, source/proof audit, solved checkpoints and separate review before final builds.

### FND-08 English writing session completed

- English moves from three finite marks to the square positions, defines natural density, proves every finite set has densityzero and squares are infinite/densityzero, and compares even positions. All-prefix square-root bound with independent N50/tolerance checkpoint. Source attribution explicitly limits §0.9 to terminology/context; no digit-edit theorem used. Draft unpublished; end of English pass.

### FND-08 separate Thai writing session completed

- Thai starts with cube positions and proves the all-prefix m/N≤1/m² bound via m³≤N<(m+1)³ before contrasting finite sets and even positions. Independent cube checkpoint at N = 100 and sufficient threshold 1331. Same density/finiteness/base-scope content as English with different primary example/order. Both drafts unpublished; shared finite square-position illustration and distinct pose ready for review.

### FND-08 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-08-natural-density.md) · [Thai](_posts/th/2026-12-06-fnd-08-natural-density.md) · [source/density audit](../research/notes/FND-08-natural-density-audit.md). Independent writing sessions and examples: squares versus cubes, with finite/empty sets and even positions in both. All-prefix density proofs and explicit solved thresholds; date 2026-12-06.
- **Sources:** existing Szüsz–Volkmann scan §0.9 printed401/PDF4 read visually through the PDF skill; its use of density-zero terminology is distinguished from the ratio definition supplied here. No digit-edit theorem transferred. Bugeaud Definition4.1 supplies digit-position ratio context. No new reference/download or unresolved source gap.
- **Review:** [separate reviewer](../research/notes/LEARN-20261206-review.md) found no blockers, independently checking 60,000 prefix/threshold cases and 5,120 finite-set cases. Main exact controls covered every cutoff 1–100,000. Figure's 16 positions / four marks, XML/parity and standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **20-page/526-link** checks plus all four lab tests passed. Both drafts were unpublished until review and are now locally ready. Browser/mobile/MathJax visual review remains unverified under the isolated-host limitation; no native Chrome bypass.
- **Handoff:** eight of 281 rewritten pairs complete; **273 remain**, with **FND-09** (Big-O and little-o for counting errors) next. No FND-09 draft started. User authorization is to continue the remaining backlog sequentially, completing/reviewing each pair before the next; no renewed per-pair permission is required. All work remains local and no research proof status changed.

### Final checkpoint after FND-08 integration

- Root HTTP comparison matched all **28 served artifacts**; root/subpath artifact checks again passed 20 pages / 526 links and the 281-topic graph. All16 active post files form eight pairs; FND-01 date5December retained, new pairs2–8 date6December. Eight distinct mascot geometries, byte-identical per-pair SVG, one continuous catalog grid per language and solution markup checked.
- **Preservation:** all 22 snapshotted protected original files (fonts/styles/lab/tests/manuscripts/FND-01/config/default+post layouts/archived generator/checker) remain byte-identical. All 28 retired originals match archive hashes and their routes are absent from both destinations. Handoff/source links resolve.
- New task-writing sequence is **not complete**:273 pairs remain. Resume FND-09 next under the already confirmed authorization, keeping all work local and the same pair-by-pair gate. No draft is left half-written; no new approval is needed to proceed.

## 2026-12-06 · FND-09 opened

- **Authorization:** continue the remaining backlog sequentially, already confirmed by the user. FND-01–08 are complete; FND-09 is highest ready. Preserve prior content, retired-legacy archive and unrelated research work.
- **Scope:** Big-O and little-o as bounds for a signed counting error, with positive comparison scale, all sufficiently large integer cutoffs, explicit constants/thresholds and fixed base/word. Explain the useful o(N) error scale as a reformulation of frequency convergence, never an independent proof of that convergence.
- **Sources first:** read local RQ-01 counting conventions and Bugeaud's notation/counting passages; search for a primary exact definition of asymptotic notation before drafting. New adopted full text will be stored and checked in library/ and entered in REFERENCES. Separate English/Thai writing sessions, unpublished until review/build gate; audit under research/notes/FND-09-counting-errors-audit.md.

### FND-09 source subtask completed

- Added R89, Abel/Chapman/Demaine's MIT Lecture06:Asymptotics (Spring2024, printed header revision24January2024). Saved the complete14-page official PDF in library/, reopened it with pdfinfo/pdftotext, and rendered/read pp.7 and9 (Definition6, Definition7 and Theorem3). Registered exact locators and access scope in REFERENCES. Sandbox-only DNS failure was resolved by the approved read-only download; no access blocker remains.
- Source allows signed errors and a positive comparison scale. Its x>M cutoff is equivalent to the integer N≥N₀ convention used in the post. No other theorem in the lecture is imported.

### FND-09 English writing session completed

- English starts from absolute versus relative count errors, defines signed Big-O/little-o bounds on positive scales, and derives the fixed-word o(N) reformulation. Worked periodic001 error is bounded independently by2/3. Includes O(N)-versus-o(N) control, nonconvergent O(1) control, constants/quantifiers and solved thresholds. Remains unpublished. End of pass; Thai will use alternating-zero errors and its own checkpoint.

### FND-09 separate Thai writing session completed

- Thai starts from the half-occurrence error for odd prefixes of010101…, develops the same signed Big-O/little-o definitions, then proves bounded alternating-zero errors are o(N). Its independent checkpoint handles5√N and−2N, including an explicit sufficient threshold250001. Both drafts unpublished; matching mathematical scope checked after separate authorship. Shared relative-error illustration and a distinct pose added through existing includes.

### FND-09 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-09-counting-errors.md) · [Thai](_posts/th/2026-12-06-fnd-09-counting-errors.md) · [source/proof audit](../research/notes/FND-09-counting-errors-audit.md). Separate writing sessions, signed errors/positive scales, explicit eventual bounds, o(N) reformulation and independently bounded periodic examples. Added/verified the complete R89 MIT source in library/ and REFERENCES.
- **Review:** [separate review](../research/notes/LEARN-foundations-next-review.md) found two wording clarifications; both applied and cleared. Main algebra/threshold controls and 140,000 independent reviewer error identities passed. Shared finite-table figure parsed, checked and visually inspected through a standalone raster.
- **Acceptance:** both required builds and **22-page/586-link** checks passed; all four lab tests passed. Both drafts remained unpublished until review, then became locally ready with fixed date 2026-12-06. No new browser/mobile/MathJax visual acceptance is claimed.
- **Handoff:** nine of 281 pairs complete; 272 remain. FND-10 is next under the user's existing sequential-continuation authorization. No source gap, remote action, research-status change or new Lean verification claim.

## 2026-12-06 · FND-10 opened

- **Scope:** simple normality in one fixed integer base: every single-digit frequency must exist and equal1/b. Introduce from prior frequency definitions, prove explicit periodic controls for all prefixes, separate single-digit balance from finite evidence and longer-word requirements. Prerequisite FND-07 complete.
- **Sources first:** Borel1909 §11, printed260/PDF14, rendered/read directly from the existing25-page scan; Niven–Zuckerman1951 §1, printed103/PDF2; Bugeaud Definition4.1 for notation. The definition is adopted, not the source's probability-one proof. No new download required. Separate English/Thai sessions and unpublished drafts; own audit and separate review before builds.

### FND-10 English writing session completed

- English introduces equal limiting shares for every single digit in a fixed base, proves alternating binary simple normality at all prefixes, and contrasts periodic001/all-zero/finite balanced controls. Solved checkpoint compares repeated0011 and0001 with prefix remainders. Both full-word normality and metric results remain outside scope. Unpublished; end of English pass. Thai will start in base three independently.

### FND-10 separate Thai writing session completed

- Thai starts in base three, proves012 repeated has the required1/3 share for all digits at every prefix, and uses0012 as an infinitely repeating wrong-frequency control. Independent001122 checkpoint includes incomplete periods. Same fixed-base/single-digit scope after separate writing. Both drafts unpublished; shared binary illustration and new balanced-hands pose ready for review.

### FND-10 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-10-simple-normality.md) · [Thai](_posts/th/2026-12-06-fnd-10-simple-normality.md) · [source/definition audit](../research/notes/FND-10-simple-normality-audit.md). Separate authorship, binary versus ternary worked examples, complete all-prefix digit bounds and solved periodic checkpoints.
- **Sources/review:** primary Borel§11 p.260/PDF14 and Niven–Zuckerman§1 p.103/PDF2 read directly; definition only, no probability-one transfer. [Separate reviewer](../research/notes/LEARN-foundations-next-review.md) found no blockers after 190,000 exact per-digit periodic-prefix controls. Main controls, figure markup/parity and standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **24-page/646-link** checks passed; four lab tests passed. Both versions became locally ready after review with date2026-12-06. Same browser/mobile visual limitation; no remote publication or research-status change.
- **Handoff:** ten of281 pairs complete;271remain. FND-11 next under the continuing authorization.

## 2026-12-06 · FND-11 opened

- **Scope:** normality in one fixed integer base through all fixed finite word frequencies. Define all-starts counts and targets b^(−k), connect k=1 to simple normality, work finite windows and use one missing-word counterexample. No normality theorem for a specified constant or new construction. Prerequisites FND-05/FND-07/FND-10 complete.
- **Sources first:** existing Bugeaud Theorem4.5, printed82/PDF100, block-count definition p78/PDF96; Niven–Zuckerman1951 §1 equation(2), printed103/PDF2; RQ-01 conventions, RQ-08 scope and failed-approach registry. Source historical-equivalence theorem is checked at its statement, not reproved here. Separate language sessions and review before readiness.

### FND-11 English writing session completed

- English starts with the missing00 in alternating binary, defines all-starts word counts and all fixed-length targets, works the first five starts in001101, and distinguishes finite ratios from full limits. Includes decimal leading-zero targets, simple/full implication and endpoint convention scope. Independent10 checkpoint. Unpublished; end of English pass. Thai will begin with ternary012 instead.

### FND-11 separate Thai writing session completed

- Thai begins from simply normal ternary012 and its missing00, defines the same all-starts word criterion, works finite windows in012012, and separates finite data from the fully specified periodic counterexample. Independent decimal03/3 checkpoint. Same scope after separate authorship, both drafts unpublished; shared two-digit target grid and distinct pose ready for review.

### FND-11 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-11-normality.md) · [Thai](_posts/th/2026-12-06-fnd-11-normality.md) · [source/definition audit](../research/notes/FND-11-normality-audit.md). Separate authorship, correct fixed-word targets, explicit all-starts convention, source endpoint bridge, finite worked counts and exact missing-word controls.
- **Review:** [separate reviewer](../research/notes/LEARN-foundations-next-review.md) found no blockers; primary characterization source-checked, historical equivalence not claimed reproved. Worked counts/checkpoints and 6,000 independent missing-word/endpoint controls passed. Shared figure parity and standalone raster inspection passed.
- **Acceptance:** required root/subpath builds and **26-page/714-link** checks plus all four lab tests passed. Both language files became locally ready after review, fixed date 2026-12-06. Browser/mobile/MathJax visual acceptance remains unverified; no remote publication or research-status change.
- **Handoff:** eleven of 281 pairs complete; 270 remain. FND-12 next under the continuing authorization.

## 2026-12-06 · FND-12 opened

- **Scope:** unpack fixed-base normality's quantifier order, allowed threshold dependence, finite-family synchronization and why fixed-length convergence alone does not supply a growing-length estimate. Use a clearly labelled abstract error-array control; do not mislabel it as word counts or claim every uniform absolute-error formulation is false. FND-11 prerequisite complete.
- **Sources first:** local Bugeaud Theorem4.5 p82/PDF100, RQ-08 §1, T44 scope and RQ-01 fixed-parameter conventions. The all-starts prefix-marginal identity in RQ-15.05 was consulted to avoid overstating limitations of uniform absolute error; its theorem is not transferred into the article. Separate English/Thai sessions, unpublished drafts, own audit/review before final builds.

### FND-12 English writing session completed

- English unpacks the five choices of the normality statement, tracks fixed-data constants, supplies a conditional square-root error threshold and finite-family maximum, then gives an explicitly abstract diagonal array. It does not claim the array is a stream or disprove every uniform absolute-error formulation. Independent threshold checkpoint. Draft unpublished; end of pass.

### FND-12 separate Thai writing session completed

- Thai starts with distinct ternary-word guarantees, unpacks the same quantifier order, uses a conditional A_w/N threshold and finite-family maxima, and supplies an independently chosen abstract array with k=N+1. Its checkpoint uses3^k/N rather than the English2^k/N. Both drafts unpublished, equal mathematical scope checked after separate authorship; shared choice-order diagram/new pose ready for review.

### FND-12 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-12-quantifier-order.md) · [Thai](_posts/th/2026-12-06-fnd-12-quantifier-order.md) · [audit](../research/notes/FND-12-quantifier-order-audit.md). Separate writing sessions, explicit threshold dependencies, conditional bounds, finite maxima and carefully scoped abstract diagonal controls.
- **Review:** [separate reviewer](../research/notes/LEARN-foundations-next-review.md) found no blockers after 46,000 independent threshold/array/max controls. Main script typo corrected and rerun; article formulas unchanged. Shared figure date/math/XML/parity and standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **28-page/778-link** checks plus four lab tests passed. Both versions locally ready after review, date 2026-12-06. Browser/mobile/MathJax visuals remain unverified.
- **Handoff:** twelve of 281 pairs complete; 269 remain; FND-13 next. No source gap, remote action or research-status change.

## 2026-12-06 · FND-13 opened

- **Scope:** absolute normality means normality of the same real value in every integer base b≥2. Explain separate base expansions/word targets and allowed threshold dependence. Work one rational value in two bases; no cross-base transfer theorem, all-base construction or probability-one proof. Prerequisite FND-11 complete.
- **Sources first:** local Borel1909 §13, printed261/PDF15; Bugeaud Definition5.1, printed102/PDF120; RQ-01/Borel source notes and FA-03/FA-05. Use definitions only; do not repeat Borel's dated historical comments as current facts. Separate language writing sessions, unpublished drafts, own audit and separate review before builds.

### FND-13 English writing session completed

- English keeps the same value while changing bases, defines all-base normality with explicit word counts/threshold dependencies, and works1/3 in bases2and3 with a justified geometric sum and exact failure controls. It explicitly avoids pretending this is a full-normality separation example. Independent finite-base obligation checkpoint. Unpublished; end of pass.

### FND-13 separate Thai writing session completed

- Thai starts from one half in bases2/3, defines the same real/all-base obligation and gives exact geometric/zero-tail controls. Independent failure-in-base5 checkpoint. No cross-base normality separation or existence theorem claimed. Both drafts unpublished; same mathematical scope checked after separate authorship. Shared per-base target diagram and distinct pose ready for review.

### FND-13 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-13-absolute-normality.md) · [Thai](_posts/th/2026-12-06-fnd-13-absolute-normality.md) · [audit](../research/notes/FND-13-absolute-normality-audit.md). Independent rational controls and checkpoints, same fixed real across all integer bases, distinct expansions/targets, no existence/transfer/metric claim.
- **Review:** [separate reviewer](../research/notes/LEARN-foundations-next-review.md) found no blockers after primary-source definition checks and 20,200 exact controls. Main sums/counts and shared figure XML/parity/standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **30-page/834-link** checks plus four lab tests passed. Both versions locally ready after review, date 2026-12-06. Browser/mobile/MathJax visual limit unchanged.
- **Handoff:** thirteen of 281 pairs complete; 268 remain; FND-14 next. No source gap, remote action or research-status change.

## 2026-12-06 · FND-14 opened

- **Scope:** limsup of bounded proportions through tail suprema; finite spikes versus recurring upper values, relation to an existing limit and persistent upper bias. Abstract oscillating sequences explicitly labelled, alongside a genuine periodic digit-frequency control. No hot-spot/one-sided normality criterion transferred. FND-07 prerequisite complete.
- **Sources first:** existing Bugeaud Theorem4.6 p83/PDF101 and p78 frequency definition for the use of upper limiting word frequency; local RQ-08/T31 scope. The source passage uses limsup, not a definition of it; the tail-supremum explanation and elementary properties will be supplied explicitly. Separate language sessions, unpublished drafts and own audit/review before builds.

### FND-14 English writing session completed

- English starts from a finite spike then recurring0.4/0.6, defines bounded tail suprema and proves their convergence via an infimum, derives eventual-upper/arbitrarily-late-near-upper properties, and applies persistent bias logic. Genuine periodic001 frequency control is distinct from the abstract sequence. Independent repeating-fractions checkpoint. Unpublished; end of pass.

### FND-14 separate Thai writing session completed

- Thai independently uses an early1 followed by1/4and3/4, explains tail suprema/infimum and upper-limit behavior, then uses genuine alternating-zero proportions as its convergent control. Independent1/3and2/3 checkpoint. Same limsup/persistent-bias scope, abstract sequences explicitly not digit-frequency constructions. Both drafts unpublished; shared abstract diagram/new pose ready for review.

### FND-14 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-14-limsup.md) · [Thai](_posts/th/2026-12-06-fnd-14-limsup.md) · [audit](../research/notes/FND-14-limsup-audit.md). Independent bounded-sequence examples and genuine digit controls; tail-supremum/infimum proof, finite-spike invariance and persistent upper bias. No source hot-spot theorem transferred.
- **Review:** [separate reviewer](../research/notes/LEARN-foundations-next-review.md) found no blockers after40,400 exact controls. Main controls, diagram coordinate/XML/parity checks and standalone raster inspection passed.
- **Acceptance:** root/subpath builds and **32-page/894-link** checks plus four lab tests passed. Both versions ready locally after review, date2026-12-06. Browser/mobile visual limit unchanged.
- **Handoff:** fourteen of281pairs complete;267remain; FND-15next. No source gap, publication or research-status change.

## 2026-12-06 · FND-15 opened

- **Scope:** exact negation of fixed-base normality: one fixed word, one fixed positive tolerance, arbitrarily large violating cutoffs. Prove witness sufficiency/necessity, distinguish finite anomalies, moving words and shrinking tolerances; use exact periodic controls. FND-12/FND-14 prerequisites complete.
- **Sources first:** Bugeaud Theorem4.5 p82/PDF100, RQ-14 EMP-03 scope and RQ-11 finite-diagnostics limitations, failed-approach registry. The article is an elementary limit-negation reconstruction; the open formalization checkbox is not changed. Separate language sessions, unpublished drafts and source/proof review before builds.

### FND-15 English writing session completed

- English negates the exact all-fixed-word limit, proves both witness directions and the increasing-cutoff formulation, then works periodic001 with a fixed1/7gap. Distinguishes finite errors, shrinking tolerances and changing words; independent10^j checkpoint. Draft unpublished; end of pass.

### FND-15 separate Thai writing session completed

- Thai begins with absence of a pair in finite data, derives the same fixed-word/fixed-gap/arbitrary-cutoff witness and both proof directions, then uses missing00 in ternary012 with gap1/10. Independent square-cutoff checkpoint. Both drafts unpublished; same logical scope after separate authorship. Shared violating-cutoff diagram/new pose ready for review.

### FND-15 completed locally

- **Pair:** [English](_posts/en/2026-12-06-fnd-15-disproving-normality.md) · [Thai](_posts/th/2026-12-06-fnd-15-disproving-normality.md) · [audit](../research/notes/FND-15-disproving-normality-audit.md). Fixed-word/fixed-gap failure criterion, both proof directions and increasing violating cutoffs; independent periodic controls and solved checkpoints.
- **Review:** [separate reviewer](../research/notes/LEARN-foundations-next-review.md) cleared both versions after correcting the checkpoint's unsupported exact `1/j` error to an upper bound. Exact count gaps and threshold controls passed; draft math/date/XML and shared-figure parity checks passed. The standalone diagram and distinct pose were rasterized and inspected.
- **Acceptance:** root and `/normality` builds/checks passed **34 pages / 958 internal links**; all four lab tests passed. Both versions ready locally after review, date 2026-12-06. A draft QA assertion initially expected a date without its valid timezone timestamp; the corrected full-ISO assertion passed. Browser/mobile/MathJax visual acceptance remains unverified under the existing access limitation.
- **Handoff:** fifteen of 281 topic pairs complete; **266 pairs (532 individual posts) remain**. FND-16 is next. No new source access gap, publication or research/Lean status change; EMP-03 remains open.

## 2026-12-06 · LEARN-DOCS-01 opened

- **User request:** recheck Markdown files in learning/ and merge obsolete session documents where possible.
- **Scope and assumptions:** audit the five top-level guides plus the post template and 30 article files. Preserve all article content, stable topic/milestone IDs, evidence limits, pilot/release gates and dated history. Keep three distinct records: site guide, curriculum/backlog and session log.
- **Starting status:** reviewing references and stale handoffs. Merge the older reader milestones into BLOG_TODOS.md and the pilot/release protocol into README.md, then remove the two superseded files only after their content and incoming links are accounted for. FND-16 remains the next writing assignment; this maintenance task changes no proof status.

### LEARN-DOCS-01 completed locally

- **Consolidation:** moved all 35 L00–L07 reader milestones into [BLOG_TODOS.md](BLOG_TODOS.md#reader-milestones), and the full pilot, observation sheet, terminology table and live-release checks into [README.md](README.md#undergraduate-reading-pilot). Removed the superseded `READING-TODO.md` and `PILOT.md` and their Jekyll exclusion entries. README.md, BLOG_TODOS.md and LOGS.md are now the three top-level Markdown records; article sources and the post template remain separate.
- **Stale guidance:** replaced the backlog's obsolete zero-progress/FND-01-only handoff and legacy-retention instruction with the current checkpoint and authorized retirement status. README.md points to the backlog for changing writing progress. Historical session entries remain dated history; pilot questions are explicitly gated on the current articles covering their prerequisites.
- **Self-audit:** compared the moved text against a pre-edit snapshot; all 281 topic rows, 35 reader milestones, pilot/release content and 30 article hashes are preserved. Repaired incoming documentation links, including the stale Copeland–Erdős section target in CONTINUE.md. Local file/section links and whitespace checks passed. This is a documentation audit, not a mathematical proof or external-source revalidation.
- **Acceptance and handoff:** root and `/normality` Jekyll builds/checks passed **34 pages / 958 internal links** each; all four lab tests passed. No new article or research/Lean status change. Next writing assignment remains **FND-16**; participant feedback and an authorized live deployment remain pending. CONTINUE.md refreshed.

## 2026-12-06 · GitHub Pages deployment preflight

- **Request and scope.** The user requested step-by-step deployment help for `learning/`. Inspected the existing Jekyll settings, Git remote and manually triggered `.github/workflows/learning-pages.yml`; the workflow is untracked locally. No publication action was performed.
- **Verified locally.** `BUNDLE_GEMFILE="$PWD/learning/Gemfile" bundle exec jekyll build --source learning --destination /tmp/normality-pages-preflight --baseurl /normality` succeeded. `python3 learning/check_jekyll.py --output /tmp/normality-pages-preflight --baseurl /normality` passed 281 topic checks, 34 pages and 958 internal links. `node --test learning/tests/lab.test.mjs` passed all four tests.
- **Next deployment action.** Open `https://github.com/chameleonTK/normality/settings/pages` and select GitHub Actions as the publishing source. Review publication changes before committing/pushing the required sources and workflow, then run the existing manual workflow. GitHub settings, the remote revision, hosted rendering and LEARN-RELEASE-01 remain unverified. Expected default address: `https://chameleonTK.github.io/normality/`.

## 2026-12-07 · FND-16 opened

- **Scope and sources.** One fixed positive-length word and its half-open interval in a fixed integer base. Checked T43–T44, RQ-14 F1 and Bugeaud, Theorem 4.14, the interval displayed in its proof. The intended files are `_posts/en/2026-12-07-fnd-16-cylinder-interval.md` and `_posts/th/2026-12-07-fnd-16-cylinder-interval.md`. FND-03 and FND-05 are complete. Draft the languages in separate passes before reviewing the pair.

### FND-16 English writing pass complete

- Drafted an unpublished post beginning with decimal 37. It recovers the prefix from the floor and checks a binary leading-zero example. Thai authorship and the paired artifact gate follow.

### FND-16 Thai writing pass complete

- Drafted independently from a binary partition, with a ternary boundary checkpoint. Both drafts are ready for the editorial self-audit.

### FND-16 completed locally

- [English](_posts/en/2026-12-07-fnd-16-cylinder-interval.md) · [Thai](_posts/th/2026-12-07-fnd-16-cylinder-interval.md) · [Editorial self-audit](../research/notes/fnd-16-cylinder-interval-audit.md). Root and /normality checks passed 36 pages and 1024 links each, plus all four digit-lab tests. 16 of 281 pairs are complete. Next ready: EXA-01.

## 2026-12-07 · EXA-01 opened

- **Scope and sources.** Rational expansions in a fixed integer base have only finitely many different words of any given length, with a bound independent of that length. Read T01, its proof record and Bugeaud Theorem 4.17, p. 91 (PDF p. 109). FND-02 and FND-11 are complete. Intended drafts: `_posts/en/2026-12-07-exa-01-rational-nonnormality.md` and `_posts/th/2026-12-07-exa-01-rational-nonnormality.md`.

### EXA-01 English writing pass complete

- Draft uses decimal 1/6 to motivate the uniform bound on the number of distinct words. It keeps the selected missing word fixed at every cutoff. Thai writing and paired verification follow.

### EXA-01 Thai writing pass complete

- Draft opens with the two binary starts of 1/3, then uses terminating binary 5/8 to test what happens when the cycle is zero. Both drafts now enter the paired review.

### EXA-01 completed locally

- [English](_posts/en/2026-12-07-exa-01-rational-nonnormality.md) · [Thai](_posts/th/2026-12-07-exa-01-rational-nonnormality.md) · [Editorial self-audit](../research/notes/exa-01-rational-nonnormality-audit.md). Root and /normality checks passed 38 pages and 1088 links each, plus all four digit-lab tests. 17 of 281 pairs are complete. Next ready: EXA-02.

## 2026-12-07 · EXA-02 opened

- **Scope and sources.** Prove simple normality and pair-count failure for the same alternating binary expansion. Checked FA-04 and RQ-08 §2 against the definitions in FND-10 and FND-11, both complete. Intended drafts: `_posts/en/2026-12-07-exa-02-alternating-binary.md` and `_posts/th/2026-12-07-exa-02-alternating-binary.md`.

### EXA-02 English writing pass complete

- Draft derives all-cutoff counts from parity and covers the two legitimate pair-count endpoints. Thai writing and pair verification follow.

### EXA-02 Thai writing pass complete

- Draft groups digits by quotient and remainder on division by two, and counts a start at the final position explicitly. Both drafts are ready for the paired review.

### EXA-02 completed locally

- [English](_posts/en/2026-12-07-exa-02-alternating-binary.md) · [Thai](_posts/th/2026-12-07-exa-02-alternating-binary.md) · [Editorial self-audit](../research/notes/exa-02-alternating-binary-audit.md). Root and /normality checks passed 40 pages and 1148 links each, plus all four digit-lab tests. 18 of 281 pairs are complete. Next ready: EXA-03.

## 2026-12-07 · EXA-03 opened

- **Scope and sources.** An infinite set of digit positions can have natural density zero. Checked the sparse-position argument in RQ-08 §2 and the published FND-08 prerequisite. The examples use triangular and power-of-two positions so the zero-density count can be proved directly. Intended drafts: `_posts/en/2026-12-07-exa-03-infinite-density-zero.md` and `_posts/th/2026-12-07-exa-03-infinite-density-zero.md`.

### EXA-03 English writing pass complete

- Draft locates an arbitrary cutoff between powers of two, obtains its exact count and proves an upper bound tending to zero. Thai writing follows.

### EXA-03 Thai writing pass complete

- Draft constructs successive groups ending in a single 1, derives the triangular-position count and bounds all intermediate cutoffs. Shared figure illustrates the English sequence, with an explicit Thai caption.

### EXA-03 completed locally

- [English](_posts/en/2026-12-07-exa-03-infinite-density-zero.md) · [Thai](_posts/th/2026-12-07-exa-03-infinite-density-zero.md) · [Editorial self-audit](../research/notes/exa-03-infinite-density-zero-audit.md). Root and /normality checks passed 42 pages and 1204 links each, plus all four digit-lab tests. 19 of 281 pairs are complete. Next ready: EXA-04.

## 2026-12-07 · EXA-04 opened

- **Scope and sources.** Use periodic ternary examples where all three digit densities exist and are positive but differ. Adapt the distinction in RQ-08 §§1–2 and use the completed criterion in FND-10. Intended drafts: `_posts/en/2026-12-07-exa-04-positive-unequal-densities.md` and `_posts/th/2026-12-07-exa-04-positive-unequal-densities.md`.

### EXA-04 English writing pass complete

- Draft uses the period 0012 and bounds the partial-period error by 3/N. Thai writing follows.

### EXA-04 Thai writing pass complete

- Draft uses the period 01222 with the squeeze argument over arbitrary cutoffs and a checkpoint where only one digit meets the uniform target.

### EXA-04 completed locally

- [English](_posts/en/2026-12-07-exa-04-positive-unequal-densities.md) · [Thai](_posts/th/2026-12-07-exa-04-positive-unequal-densities.md) · [Editorial self-audit](../research/notes/exa-04-positive-unequal-densities-audit.md). Root and /normality checks passed 44 pages and 1260 links each, plus all four digit-lab tests. 20 of 281 pairs are complete. Next ready: EXA-05.

## 2026-12-07 · EXA-05 opened

- **Scope and sources.** Prove irrationality and zero-digit density one for the factorial-position series from RQ-08 §2.1. Consulted the canonical-expansion convention, the periodicity proof in EXA-01 and Bugeaud, Appendix A, Theorem A.3. EXA-01 and FND-08 are complete. Intended drafts: `_posts/en/2026-12-07-exa-05-sparse-irrational.md` and `_posts/th/2026-12-07-exa-05-sparse-irrational.md`.

### EXA-05 English writing pass complete

- Draft derives the factorial gap and uses the geometric upper bound on the nonzero share. Thai writing follows.

### EXA-05 Thai writing pass complete

- Draft contradicts a proposed period by choosing one factorial gap longer than the period. It controls the proportion using the last two factorial factors and counts the intervening zeros in the checkpoint.

### EXA-05 completed locally

- [English](_posts/en/2026-12-07-exa-05-sparse-irrational.md) · [Thai](_posts/th/2026-12-07-exa-05-sparse-irrational.md) · [Editorial self-audit](../research/notes/exa-05-sparse-irrational-audit.md). Root and /normality checks passed 46 pages and 1320 links each, plus all four digit-lab tests. 21 of 281 pairs are complete. Next ready: EXA-07.

## 2026-12-07 · EXA-07 opened

- **Scope and sources.** Any finite base-b digit prefix extends to a canonical rational expansion by appending zeros. Reviewed FA-01, the zero-tail construction in the wiki and EXA-01. EXA-06 waits for DIO-03, which in turn needs DIO-02. Intended drafts: `_posts/en/2026-12-07-exa-07-nonnormal-continuation.md` and `_posts/th/2026-12-07-exa-07-nonnormal-continuation.md`.

### EXA-07 English writing pass complete

- Draft recovers the rational from the prefix's integer value and bounds the share of zeros for every later cutoff.

### EXA-07 Thai writing pass complete

- Draft uses a balanced binary prefix and a ternary checkpoint that preserves leading zeros. Both language drafts state that a finite-prefix test has the same input on the constructed extension.

### EXA-07 completed locally

- [English](_posts/en/2026-12-07-exa-07-nonnormal-continuation.md) · [Thai](_posts/th/2026-12-07-exa-07-nonnormal-continuation.md) · [Editorial self-audit](../research/notes/exa-07-nonnormal-continuation-audit.md). Root and /normality checks passed 48 pages and 1376 links each, plus all four digit-lab tests. 22 of 281 pairs are complete. Next ready: EXA-09.

## 2026-12-07 · EXA-09 opened

- **Scope and sources.** Complete-stage balance can conceal a persistent gap at intervening cutoffs. Checked FA-10 and RQ-08 §2.4. FND-07 and FND-12 are complete. EXA-08 needs STR-01 and CON-01. Intended drafts: `_posts/en/2026-12-07-exa-09-balanced-endpoints.md` and `_posts/th/2026-12-07-exa-09-balanced-endpoints.md`.

### EXA-09 English writing pass complete

- Draft uses doubled runs and computes two subsequential limits, 1/3 and 1/2. Thai writing follows.

### EXA-09 Thai writing pass complete

- Draft triples run lengths and obtains the intermediate limit 1/4 with full-stage balance 1/2. Both versions identify the same failure of all-prefix convergence.

### EXA-09 completed locally

- [English](_posts/en/2026-12-07-exa-09-balanced-endpoints.md) · [Thai](_posts/th/2026-12-07-exa-09-balanced-endpoints.md) · [Editorial self-audit](../research/notes/exa-09-balanced-endpoints-audit.md). Root and /normality checks passed 50 pages and 1436 links each, plus all four digit-lab tests. 23 of 281 pairs are complete. Next ready: EXA-10.

## 2026-12-07 · EXA-10 opened

- **Scope and sources.** Construct a binary expansion containing every finite word whose single-digit frequency of 1 tends to zero. Checked the universal-insertion control in RQ-14 REC-05 and the scope of T57. FND-08 and FND-11 are complete. Intended drafts: `_posts/en/2026-12-07-exa-10-universal-words-zero-density.md` and `_posts/th/2026-12-07-exa-10-universal-words-zero-density.md`.

### EXA-10 English writing pass complete

- Draft bounds the fraction separately during padding and word insertion, with padding sized by cumulative word length. Thai writing follows.

### EXA-10 Thai writing pass complete

- Draft uses powers of two for the padding and a bound from the previous stage that applies at each point of the new one. Both drafts keep every designated word contiguous.

### EXA-10 completed locally

- [English](_posts/en/2026-12-07-exa-10-universal-words-zero-density.md) · [Thai](_posts/th/2026-12-07-exa-10-universal-words-zero-density.md) · [Editorial self-audit](../research/notes/exa-10-universal-words-zero-density-audit.md). Root and /normality checks passed 52 pages and 1500 links each, plus all four digit-lab tests. 24 of 281 pairs are complete. Next ready: PRO-01.

## 2026-12-07 · PRO-01 opened

- **Scope and sources.** One fixed-base probability model with independent uniform digits. Check its finite joint probabilities and explain what is random. Consulted the local Borel scan, RQ-01 §1, and the cylinder calculation in FND-16. FND-05 is the row's prerequisite and is complete. Intended drafts: `_posts/en/2026-12-07-pro-01-uniform-random-digits.md` and `_posts/th/2026-12-07-pro-01-uniform-random-digits.md`.

### PRO-01 English writing pass complete

- Draft starts with independent fair choices, then recovers arbitrary finite joint probabilities by counting cylinders. Thai writing follows.

### PRO-01 Thai writing pass complete

- Draft introduces independence through a fair three-sector wheel, then derives the same product rule from the uniform-point model. Both drafts distinguish digit independence from dependence of overlapping word events.

### PRO-01 completed locally

- [English](_posts/en/2026-12-07-pro-01-uniform-random-digits.md) · [Thai](_posts/th/2026-12-07-pro-01-uniform-random-digits.md) · [Editorial self-audit](../research/notes/pro-01-uniform-random-digits-audit.md). Root and /normality checks passed 54 pages and 1558 links each, plus all four digit-lab tests. 25 of 281 pairs are complete. Next ready: PRO-02.

### Writing checkpoint after PRO-01

- Ten new bilingual pairs passed the editorial gate. The backlog now contains 25 complete pairs and 256 remaining. EXA-06 awaits DIO-03, EXA-08 awaits STR-01 and CON-01, EXA-11 awaits INF-01, and EXA-12 awaits CON-01. PRO-02 is the first ready unchecked row.
- Rebuilt the local preview and verified 54 pages and 1,558 internal links at both the root and `/normality`. All four lab tests passed. The new inline SVGs passed XML and language-pair equality checks. The standalone raster preview omitted strokes, so it did not establish a visual check. Browser layout and MathJax rendering remain unverified.

## 2026-12-07 · LEARN-EDITORIAL-02 opened

- **Request.** Review the ten pairs written on 7 December for independent Thai exposition, one central subject per file, and gradual introduction from background.
- **Scope.** Read all twenty article bodies, their questions and answers, and compare the paired examples and reasoning. Improve pacing where formulas arrive before a concrete calculation. Record a per-topic editorial self-audit under research/notes/ and rerun the two site checks after revisions.

### LEARN-EDITORIAL-02 completed locally

- **Result.** All ten reviewed pairs have independent Thai exposition and one central subject per language file. The [per-topic review](../research/notes/LEARN-EDITORIAL-02-post-requirements.md) records concrete differences between the two language versions and explains the scope of each topic.
- **Revisions.** Slowed the introductions in both versions of EXA-05, EXA-10 and PRO-01 with concrete calculations before the general notation. Added a separate construction section in EXA-05. Clarified the Thai question in FND-16 and the base, motivating question and wording in EXA-03.
- **Verification.** Both root and /normality builds passed 54 pages and 1,562 internal links. Four lab tests and git diff --check passed. Structural checks confirmed twenty separate article files, ten pairs, background-first sections and solved checkpoints. This is an editorial self-audit. Reader comprehension and browser rendering remain unverified. Writing progress stays at 25 of 281 pairs. PRO-02 is next.

## 2026-12-07 · PRO-02 opened

- **Scope.** Complete only this English/Thai pair. Derive the expected occurrence count using indicators and a finite-average proof of additivity, including overlapping windows and both counting endpoints. PRO-01 and FND-05 are complete.
- **Source review.** Read RQ-01 §1 and its counting convention. Inspected Hoeffding (1963), printed p. 13/PDF p. 2, for the sum/mean setting in (1.1)–(1.2). The file is an image scan, so the page was rendered and read. Its independent-sum hypotheses are retained as source context. The overlapping-count formula and finite additivity proof will be derived here. Reuse the checked finite digit probabilities in PRO-01 and Bugeaud's prefix interval formula.
- **Files.** `_posts/en/2026-12-07-pro-02-expected-word-count.md` and `_posts/th/2026-12-07-pro-02-expected-word-count.md`. Draft English first, close that pass, then author Thai from its own example. Drafts remain hidden during review.

### PRO-02 English writing pass complete

- Draft begins with all eight three-bit outcomes, defines an indicator only after the concrete mean, and proves finite additivity by exchanging finite sums. Contains both counting endpoints and a solved 101 checkpoint. English draft hidden. Close this pass before Thai authorship.

### PRO-02 separate Thai writing pass complete

- Thai begins by counting all 27 three-digit ternary outcomes and the five that contain 22. It develops a score-table interpretation and proves the formula by counting marked entries by columns. English uses binary 00 and exchanges two finite sums. Both retain one subject, introduce notation after the motivating example and include distinct solved checkpoints. Shared figure shows two overlapping binary matches with a new mascot pose. Pair review and artifact verification follow.

### PRO-02 completed locally

- **Deliverables.** [English](_posts/en/2026-12-07-pro-02-expected-word-count.md) · [Thai](_posts/th/2026-12-07-pro-02-expected-word-count.md) · [Self-audit](../research/notes/pro-02-expected-word-count-audit.md). One subject per article, with distinct language-specific examples and proof presentations, gradual background and solved checkpoints.
- **Mathematical review.** The indicator proof handles overlap without an independence assumption on indicators. All-start and contained-window expectations include short prefixes and zero starts. Exact enumeration passed 1,370 cases, both opening distributions and both checkpoints.
- **Artifact checks.** Root and /normality builds passed 56 pages and 1,626 internal links each. All four lab tests passed. Draft math markup, date, section IDs, solution and shared valid SVG checks passed. Browser rendering and reader comprehension remain unverified.
- **Handoff.** 26 of 281 pairs complete, 255 remaining. PRO-03 is next. Completed only PRO-02 under the one-pair instruction. No new source-access gap arose. Research proof statuses were not changed.

## 2026-12-07 · PRO-03 opened

- **Scope.** Explain how overlapping word indicators can be dependent and partition the starts into disjoint-window classes. PRO-02 is complete. Source locators are RQ-01 §1 and §6, plus the checked PRO-01 finite joint probabilities. The proposed pair is `2026-12-07-pro-03-overlapping-dependence.md` in each language. English and Thai will be written separately. Continue the ready backlog pair by pair under the user's expanded instruction.

### PRO-03 English writing pass complete

- English opens with the positive dependence of adjacent 00 matches, contrasts incompatible 01 matches, and proves full mutual independence inside one residue list. Thai authorship follows in its own pass.

### PRO-03 completed locally

- [English](_posts/en/2026-12-07-pro-03-overlapping-dependence.md) · [Thai](_posts/th/2026-12-07-pro-03-overlapping-dependence.md) · [Self-audit](../research/notes/pro-03-overlapping-dependence-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 58 pages and 1,688 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 27 of 281 pairs complete. Next ready is PRO-04.

## 2026-12-07 · PRO-04 opened

- **Scope.** Define variance as the mean squared deviation and prove Chebyshev's inequality, with an independent-digit count as the application. PRO-01 is complete; PRO-02 and PRO-03 are available for clarification. Source is Hoeffding (1963), §1 p. 13, equation (1.5), reused from the inspected local scan. Intended files are `2026-12-07-pro-04-variance-chebyshev.md` in both languages. Begin English, then author Thai separately.

### PRO-04 English writing pass complete

- English starts with the four two-toss counts, defines the squared-error average, proves the inequality and derives the independent-digit variance using vanishing cross terms. Thai writing begins separately.

### PRO-04 separate Thai writing pass complete

- Thai begins with a one-draw ternary score and computes its variance directly before general notation. Distinct ternary checkpoint. Both versions derive cross-term cancellation only under independence. Exact controls passed.

### PRO-04 completed locally

- [English](_posts/en/2026-12-07-pro-04-variance-chebyshev.md) · [Thai](_posts/th/2026-12-07-pro-04-variance-chebyshev.md) · [Self-audit](../research/notes/pro-04-variance-chebyshev-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 60 pages and 1,750 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 28 of 281 pairs complete. Next ready is PRO-05.

## 2026-12-07 · PRO-05 opened

- **Scope.** Prove the first Borel–Cantelli lemma by a tail-union bound. Source checked in Bugeaud Appendix C.1, Lemma C.1, printed pp. 234–235/PDF pp. 252–253, full local text. PRO-04 is complete. Define infinitely many occurrences and probability-zero exceptions gradually. Intended pair: `2026-12-07-pro-05-borel-cantelli.md`.

### PRO-05 English writing pass complete

- English starts with inspections and geometric failure bounds, defines the infinite-occurrence event, proves the tail-union bound and illustrates square cutoffs. Thai authorship follows separately.

### PRO-05 separate Thai writing pass complete

- Thai starts with telescoping inspection probabilities and introduces the tail event after this explicit count. English uses geometric tails. Both prove the lemma without independence, retain outcome-dependent cutoffs and distinguish the square subsequence from all prefixes. Exact series controls passed.

### PRO-05 completed locally

- [English](_posts/en/2026-12-07-pro-05-borel-cantelli.md) · [Thai](_posts/th/2026-12-07-pro-05-borel-cantelli.md) · [Self-audit](../research/notes/pro-05-borel-cantelli-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 62 pages and 1,810 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 29 of 281 pairs complete. Next ready is PRO-06.

## 2026-12-07 · PRO-06 opened

- **Scope.** Establish the strong law for one residue class of disjoint word windows. Read RQ-01 §1. Reconstruct the Bernoulli strong law from the now-published Chebyshev and Borel–Cantelli tools, including interpolation, so the probability-one conclusion has a complete argument. Add PRO-04 and PRO-05 as explicit reader prerequisites alongside PRO-03. This uses existing checked sources Hoeffding p. 13 and Bugeaud Lemma C.1. Intended pair: `2026-12-07-pro-06-disjoint-window-law.md`.

### PRO-06 English writing pass complete

- English proves the Bernoulli law using square test counts, countably many tolerances and a monotone squeeze, then applies it to a fixed residue list. Thai writing follows separately.

### PRO-06 separate Thai writing pass complete

- Thai starts with ternary 01 tests and proves interpolation by bounding the additional centered score, while English uses monotone squeezing. Both control a countable tolerance family on one probability-one set, then apply the law to a single fixed word/residue. Exact interpolation controls passed.

### PRO-06 completed locally

- [English](_posts/en/2026-12-07-pro-06-disjoint-window-law.md) · [Thai](_posts/th/2026-12-07-pro-06-disjoint-window-law.md) · [Self-audit](../research/notes/pro-06-disjoint-window-law-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 64 pages and 1,878 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 30 of 281 pairs complete. Next ready is PRO-07.

## 2026-12-07 · PRO-07 opened

- **Scope.** Assemble the fixed-base normality proof from disjoint-list laws and a countable family of words. PRO-05, PRO-06 and FND-12 are complete. Recheck Borel's primary scan pp. 260–261/PDF pp. 14–15 and RQ-01 §1. The modern proof below follows the local reconstruction and uses the published probability tools. Intended pair: `2026-12-07-pro-07-borel-fixed-base.md`.

### PRO-07 English writing pass complete

- English distinguishes the one-word recombination and the countable-word step. It uses J_r(N) explicitly, avoids zero denominators at small N, and checks a seven-start binary pair. Thai writing follows independently.

### PRO-07 separate Thai writing pass complete

- Thai develops decimal 37 first, uses the seven-start weights as a concrete recombination before the all-words step, and links the fixed-length quantifier. Both proofs unite a finite residue family and then a countable word family. Exact partition controls passed.

### PRO-07 completed locally

- [English](_posts/en/2026-12-07-pro-07-borel-fixed-base.md) · [Thai](_posts/th/2026-12-07-pro-07-borel-fixed-base.md) · [Self-audit](../research/notes/pro-07-borel-fixed-base-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 66 pages and 1,949 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 31 of 281 pairs complete. Next ready is PRO-08.

## 2026-12-07 · PRO-08 opened

- **Scope.** One additional countable union over integer bases on the same interval measure. PRO-07 and FND-13 are complete. Source rechecked in Borel p. 261 and RQ-01 §1. Keep every fixed-word limit within its fixed base. Intended pair: `2026-12-07-pro-08-almost-every-absolute.md`.

### PRO-08 English writing pass complete

- English keeps one uniform point throughout, defines measurable fixed-base exceptions and takes their countable union. It retains separate fixed-base cutoffs and extends the measure statement to the real line by integer translates. Thai writing follows separately.

### PRO-08 separate Thai writing pass complete

- Thai motivates by rereading the same point in different bases and assembles failure sets directly. Both versions explain measurability and countable-base scope, retain fixed parameters in each limit and include distinct solved checkpoints. Proof self-audit passed.

### PRO-08 completed locally

- [English](_posts/en/2026-12-07-pro-08-almost-every-absolute.md) · [Thai](_posts/th/2026-12-07-pro-08-almost-every-absolute.md) · [Self-audit](../research/notes/pro-08-almost-every-absolute-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 68 pages and 2,009 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 32 of 281 pairs complete. Next ready is PRO-09.

## 2026-12-07 · PRO-09 opened

- **Scope.** Explain the logical difference between measure-one and membership of a specified point. Read FA-03 and RQ-01 §1. Reuse the checked probability-one normality statement and prove singleton measure zero directly. PRO-07 is complete. Intended pair: `2026-12-07-pro-09-prescribed-point.md`.

### PRO-09 English writing pass complete

- English begins with zero as a concrete exceptional point, proves the singleton/complement example and states a sufficient pointwise error estimate with explicit all-large-N scope. Thai writing follows independently.

### PRO-09 separate Thai writing pass complete

- Thai begins with binary 1/3 and its missing word, then builds the singleton and complement argument. Both versions preserve both directions of the logical limitation and show an independently proved all-prefix bound would suffice. Self-audit and exact controls passed.

### PRO-09 completed locally

- [English](_posts/en/2026-12-07-pro-09-prescribed-point.md) · [Thai](_posts/th/2026-12-07-pro-09-prescribed-point.md) · [Self-audit](../research/notes/pro-09-prescribed-point-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 70 pages and 2,069 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 33 of 281 pairs complete. Next ready is PRO-10.

## 2026-12-07 · PRO-10 opened

- **Scope.** Derive the two-sided Bernoulli/Hoeffding bound for one independent digit count. Reuse Hoeffding Theorem 2, p. 16/PDF p. 5, rendering the primary scan to check constants and hypotheses. Include the exponential-score argument and prove its Bernoulli exponential-mean estimate, with the calculus step signposted. PRO-03 and PRO-04 are complete. Intended pair: `2026-12-07-pro-10-exponential-digit-bound.md`.

### PRO-10 English writing pass complete

- English compares a 100-bit example with Chebyshev before the formal bound. It proves the exponential-mean lemma by bounded logarithmic curvature, factors independent scores, optimizes the parameter and handles the other tail via 1−Y. Thai writing follows separately.

### PRO-10 separate Thai writing pass complete

- Thai starts with an excess count of decimal 7, introduces the exponential score before its single-score lemma, and proves the same bound with the steps in that teaching order. English introduces the lemma first. Both signpost calculus, handle p=0/1 and verify independence. Exact binomial and numerical lemma/checkpoint controls passed.

### PRO-10 completed locally

- [English](_posts/en/2026-12-07-pro-10-exponential-digit-bound.md) · [Thai](_posts/th/2026-12-07-pro-10-exponential-digit-bound.md) · [Self-audit](../research/notes/pro-10-exponential-digit-bound-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 72 pages and 2,137 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 34 of 281 pairs complete. Next ready is PRO-11.

## 2026-12-07 · PRO-11 opened

- **Scope.** Partition starts of one fixed word and derive a two-sided concentration bound by a union bound, tracking class sizes. PRO-10 is complete. Consulted RQ-01 §6 and Hoeffding Theorem 2. Intended pair: `2026-12-07-pro-11-overlapping-word-bound.md`. Use the all-start convention with N+k−1 available digits and state conversion to contained windows.

### PRO-11 English writing pass complete

- English starts with binary pairs, proves the total-to-class threshold implication and derives a bound with the exact largest class size and a looser all-N form. Thai writing follows separately.

### PRO-11 separate Thai writing pass complete

- Thai starts with ternary triples and first explains the deterministic threshold implication numerically, then introduces the exact class sizes and probability bound. Both versions handle empty classes and contained-word endpoints. Exact small distributions and the threshold implication passed.

### PRO-11 completed locally

- [English](_posts/en/2026-12-07-pro-11-overlapping-word-bound.md) · [Thai](_posts/th/2026-12-07-pro-11-overlapping-word-bound.md) · [Self-audit](../research/notes/pro-11-overlapping-word-bound-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 74 pages and 2,199 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 35 of 281 pairs complete. Next ready is PRO-12.

## 2026-12-07 · PRO-12 opened

- **Scope.** Explain the square-cutoff schedule and the interpolation inequality for counts with unit-bounded increments. Consulted RQ-01 §1, RQ-06 §2, the checked Chebyshev statement and Bugeaud Lemma C.1. PRO-04, PRO-05 and FND-09 are complete. Intended pair: `2026-12-07-pro-12-square-interpolation.md`. Keep this topic centered on the all-prefix transfer, extending the specialized use in PRO-06.

### PRO-12 English writing pass complete

- English opens with positions 100, 114 and 121, obtains square convergence using fixed tolerances, then states and proves a deterministic unit-increment count rule. Thai writing follows separately.

### PRO-12 separate Thai writing pass complete

- Thai starts at 100 and 120 digits, proves the deterministic transfer first and then obtains its square premise probabilistically. English develops the square premise first. Both require unit-bounded increments and a fixed target, with distinct error-rate checkpoints. Exact interpolation controls passed.

### PRO-12 completed locally

- [English](_posts/en/2026-12-07-pro-12-square-interpolation.md) · [Thai](_posts/th/2026-12-07-pro-12-square-interpolation.md) · [Self-audit](../research/notes/pro-12-square-interpolation-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 76 pages and 2,267 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 36 of 281 pairs complete. Next ready is ORB-01.

## 2026-12-07 · ORB-01 opened

- **Scope.** Fractional parts as representatives modulo one and shortest circle distance, including negative numbers and crossing the cut. FND-01 is complete. Read Bugeaud ch. 1 opening and the notation locator; consult the circle-distance convention in the local perturbed-orbit note without importing its further theorem. Intended pair: `2026-12-07-orb-01-fractional-circle.md`.

### ORB-01 English writing pass complete

- English begins with a wrapped move from 0.98 to 0.02, defines floor and negative fractional parts, then proves the representative-independent shortest-arc formula. Thai writing follows separately.

### ORB-01 separate Thai writing pass complete

- Thai starts with walking backward past zero, develops floor for negatives before addition, then teaches the two possible paths on the circle. Distinct negative-number checkpoint. Exact arithmetic controls passed for fractional parts, addition and circle distance.

### ORB-01 completed locally

- [English](_posts/en/2026-12-07-orb-01-fractional-circle.md) · [Thai](_posts/th/2026-12-07-orb-01-fractional-circle.md) · [Self-audit](../research/notes/orb-01-fractional-circle-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 78 pages and 2,325 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 37 of 281 pairs complete. Next ready is ORB-02.

## 2026-12-07 · ORB-02 opened

- **Scope.** Define interval visit frequencies and uniform distribution modulo one. ORB-01 and FND-07 are complete. Read Bugeaud Definition 1.1, p. 1/PDF p. 19. Keep every test interval fixed in the prefix limit, and use periodic examples to show why a few balanced intervals do not suffice. Intended pair: `2026-12-07-orb-02-uniform-distribution.md`.

### ORB-02 English writing pass complete

- English starts with quarter/three-quarter alternation, defines one fixed interval's count, states all-prefix convergence and gives a four-point checkpoint. Thai writing follows separately.

### ORB-02 separate Thai writing pass complete

- Thai starts with decimal positions 0.1 and 0.6, then introduces interval counts before the target proportion. Both versions keep intervals fixed before limits, use half-open endpoints, and give distinct periodic checkpoints. Exact interval controls passed.

### ORB-02 completed locally

- [English](_posts/en/2026-12-07-orb-02-uniform-distribution.md) · [Thai](_posts/th/2026-12-07-orb-02-uniform-distribution.md) · [Self-audit](../research/notes/orb-02-uniform-distribution-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 80 pages and 2,389 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 38 of 281 pairs complete. Next ready is ORB-03.

## 2026-12-07 · ORB-03 opened

- **Scope.** Exact equality of all-start word counts and radix-orbit cell visits, at every finite cutoff. FND-04 and FND-16 are complete. Consulted T43–T44, RQ-14 F1 and Bugeaud Theorem 4.14 proof, p. 89/PDF p. 107. Intended pair: `2026-12-07-orb-03-word-interval-count.md`.

### ORB-03 English writing pass complete

- English starts with a decimal pair shifted from positions 3–4 and proves indicator equality before summing. Boundary example uses binary 1/2 and its exact adjacent cells. Thai writing follows separately.

### ORB-03 separate Thai writing pass complete

- Thai follows the orbit of binary 1/4 and its 00 tail, develops the position offset explicitly, then sums the event identity. English starts from an interior decimal pair. Both use all starts below N with correct half-open endpoints and explicit contained-word conversion. Exact rational event checks passed.

### ORB-03 completed locally

- [English](_posts/en/2026-12-07-orb-03-word-interval-count.md) · [Thai](_posts/th/2026-12-07-orb-03-word-interval-count.md) · [Self-audit](../research/notes/orb-03-word-interval-count-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 82 pages and 2,457 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 39 of 281 pairs complete. Next ready is ORB-04.

## 2026-12-07 · ORB-04 opened

- **Scope.** Approximate an arbitrary half-open interval from inside and outside by fixed radix cells; prove the two-boundary-cell error and the correct limit order. ORB-02 and FND-16 are complete. Read Bugeaud Theorem 4.14 proof p. 90/PDF p. 108 and RQ-01 §2. Intended pair: `2026-12-07-orb-04-radix-grid-approximation.md`.

### ORB-04 English writing pass complete

- English approximates decimal [0.23,0.67), defines inner and outer unions and proves the fixed-grid tolerance argument. Its checkpoint treats both endpoints in one cell. Thai writing follows separately.

### ORB-04 separate Thai writing pass complete

- Thai begins with a dyadic eighth grid, explains the endpoint cells before the tolerance proof, and uses a two-cell straddling checkpoint. English uses a decimal grid and a one-cell checkpoint. Both retain fixed-grid convergence before arbitrary refinement. Exact rational grid controls passed.

### ORB-04 completed locally

- [English](_posts/en/2026-12-07-orb-04-radix-grid-approximation.md) · [Thai](_posts/th/2026-12-07-orb-04-radix-grid-approximation.md) · [Self-audit](../research/notes/orb-04-radix-grid-approximation-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 84 pages and 2,521 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 40 of 281 pairs complete. Next ready is ORB-05.

## 2026-12-07 · Probability and orbit writing checkpoint

- **Completed this run.** Fourteen new bilingual pairs, PRO-03–12 and ORB-01–04, totaling 28 new article files and fourteen shared illustrations with topic-specific poses. Each pair was authored in separate English and Thai passes, reviewed and checked before the next pair began. PRO-06 now explicitly lists the completed PRO-04 and PRO-05 tools used in its self-contained proof.
- **Final verification.** Root and /normality builds passed 84 pages and 2,521 internal links each. All four digit-lab tests passed. All fourteen new pairs passed metadata/track, source-pair, date, math-markup, solution and shared well-formed SVG checks in both builds. Exact mathematical controls are described in each topic audit. A checkpoint rounding value in PRO-10 and a figure index in PRO-06 were corrected before these final builds. git diff --check passed.
- **Source finding.** The supplied Bugeaud p. 90 display reverses the inner/outer count inequality. This was confirmed visually. ORB-04 uses the correct inclusion ordering, with the exact finding in its [audit](../research/notes/orb-04-radix-grid-approximation-audit.md).
- **Current progress.** 40 of 281 pairs complete, 241 remaining. ORB-05 is next. PRO-13 waits for FOU-07. Browser/mobile/MathJax visual review and reader comprehension remain unverified. Local editorial and mathematical self-audits do not change research proof statuses.

## 2026-12-07 · ORB-05 opened

- **Scope.** Prove both directions of Wall's fixed-base characterization by combining the completed exact-count and interval-grid lessons. ORB-03 and ORB-04 are complete. Read Maxfield (1953), Theorem 5 and one-dimensional attribution, p. 193; Bugeaud (2012), Theorem 4.14, pp. 89–90; and the local proof record. Wall's thesis remains deferred as previously directed. Preserve the corrected inclusion ordering recorded in ORB-04. Intended pair: `2026-12-07-orb-05-wall-characterization.md`.

### ORB-05 English writing pass complete

- English motivates with decimal 37, states the equivalence and assembles the cell/grid direction before the converse. It checks binary 1/3 and the n=0 versus n=1 convention. Thai authorship follows separately.

### ORB-05 separate Thai writing pass complete

- Thai starts with binary 1/4 and proves the orbit-to-word direction first. English starts with decimal 37 and proves the grid direction first. Both retain the fixed-base scope and corrected inclusion order, and distinguish source checking from the modern local proof assembly. Exact controls passed.

### ORB-05 completed locally

- [English](_posts/en/2026-12-07-orb-05-wall-characterization.md) · [Thai](_posts/th/2026-12-07-orb-05-wall-characterization.md) · [Self-audit](../research/notes/orb-05-wall-characterization-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 86 pages and 2,589 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 41 of 281 pairs complete. Next ready is ORB-06.

## 2026-12-07 · ORB-06 opened

- **Scope.** Define anchored interval discrepancy and distinguish frequency from count normalization. ORB-02 and FND-09 are complete. Consult local Bugeaud discrepancy definitions and notation, cross-checking the R05/R16 starting locators through the bibliography. Reconstruct the endpoint examples and the fixed-grid equivalence to uniform distribution. Intended pair: `2026-12-07-orb-06-star-discrepancy.md`.

### ORB-06 English writing pass complete

- English begins with two midpoint samples, defines the anchored supremum and its count normalization, proves the two-endpoint comparison and fixed-grid equivalence to uniform distribution. Thai writing follows independently.

### ORB-06 separate Thai writing pass complete

- Thai opens with a left-endpoint sample and a supremum approached from the right, develops count versus frequency units before the interval comparison, then proves the fixed-grid step. English uses midpoint samples. Exact staircase controls and solved checkpoints passed.

### ORB-06 completed locally

- [English](_posts/en/2026-12-07-orb-06-star-discrepancy.md) · [Thai](_posts/th/2026-12-07-orb-06-star-discrepancy.md) · [Self-audit](../research/notes/orb-06-star-discrepancy-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 88 pages and 2,655 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 42 of 281 pairs complete. Next ready is ORB-07.

## 2026-12-07 · ORB-07 opened

- **Scope.** Introduce empirical measures and weak convergence through continuous tests, specializing the target to uniform measure. ORB-02 is complete. Read Bugeaud Theorem 1.2, pp. 1–2/PDF pp. 19–20, and the local continuous-test formulations. Prove the uniform-target equivalence through fixed-grid approximation and continuous boundary ramps; do not transfer arbitrary discontinuous tests for general measures. Intended pair: `2026-12-07-orb-07-continuous-tests.md`.

### ORB-07 English writing pass complete

- English introduces continuous height scores, empirical measure and the uniform-target equivalence, then proves both directions with a fixed grid and continuous ramps. Thai writing follows independently.

### ORB-07 separate Thai writing pass complete

- Thai introduces weighted observations before weak convergence, teaches the ramp direction first and then the cell approximation. English presents the directions in the reverse order. Both restrict the indicator conclusion to the uniform target and state the fixed-test quantifier. Exact ramp and numerical test-function controls passed.

### ORB-07 completed locally

- [English](_posts/en/2026-12-07-orb-07-continuous-tests.md) · [Thai](_posts/th/2026-12-07-orb-07-continuous-tests.md) · [Self-audit](../research/notes/orb-07-continuous-tests-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 90 pages and 2,719 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 43 of 281 pairs complete. Next ready is ORB-08.

## 2026-12-07 · ORB-08 opened

- **Scope.** Explain why small circle distance need not preserve interval indicators, and derive the boundary-strip count comparison. ORB-01 and ORB-03 are complete. Consulted T58, the RQ-14 HOT-01 boundary convention and the continuous-test lesson. Use a counterexample of arbitrary close sequences, then a conditional equidistribution transfer with explicit boundary-frequency control. Intended pair: `2026-12-07-orb-08-boundary-control.md`.

### ORB-08 English writing pass complete

- English begins with two sequences approaching 1/2 from opposite sides, derives the boundary-strip count bound and proves the uniform-sequence transfer by fixed-strip limits. Thai writing follows separately.

### ORB-08 separate Thai writing pass complete

- Thai starts with close points straddling the circle cut, rather than an interior boundary. It derives the same strip bound by separating the early indices. Both versions justify endpoint singleton frequency zero under uniform distribution and keep strip width fixed before the prefix limit. Exact controls passed.

### ORB-08 completed locally

- [English](_posts/en/2026-12-07-orb-08-boundary-control.md) · [Thai](_posts/th/2026-12-07-orb-08-boundary-control.md) · [Self-audit](../research/notes/orb-08-boundary-control-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 92 pages and 2,783 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 44 of 281 pairs complete. Next ready is ORB-09.

## 2026-12-07 · ORB-09 opened

- **Scope.** A dense radix orbit hits the open interior of every positive-length word cell, giving occurrence of every word. ORB-03 is complete. Read the T57/REC-05 note and Bugeaud Definition 4.19 and ensuing density remark, p. 92/PDF p. 110. Explain the positive-length interior and distinguish qualitative occurrence from frequency. Intended pair: `2026-12-07-orb-09-dense-word-occurrence.md`.

### ORB-09 English writing pass complete

- English opens with an interior subinterval for binary 01 and proves the arbitrary-word statement. A finite-tail argument explains arbitrarily late occurrence without any frequency claim. Thai writing follows separately.

### ORB-09 separate Thai writing pass complete

- Thai opens with the ternary word 02 and its interior arc, while English uses binary 01. Both explain why the full range of words, including leading zeros and extreme cells, has positive interior. Checkpoints avoid boundary equality explicitly. Exact cell controls passed.

### ORB-09 completed locally

- [English](_posts/en/2026-12-07-orb-09-dense-word-occurrence.md) · [Thai](_posts/th/2026-12-07-orb-09-dense-word-occurrence.md) · [Self-audit](../research/notes/orb-09-dense-word-occurrence-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 94 pages and 2,843 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 45 of 281 pairs complete. Next ready is ORB-10.

## 2026-12-07 · ORB-10 opened

- **Scope.** Build a dense radix orbit whose visits to a fixed positive-length interval have limiting frequency zero. ORB-02, ORB-09 and EXA-10 are complete. Reuse each language's proved universal-word zero-density construction and prove directly that every open arc contains a radix cell whose word appears. Source context is Bugeaud p. 92 and the REC-05 counterexample. Intended pair: `2026-12-07-orb-10-density-without-frequency.md`.

### ORB-10 English writing pass complete

- English reuses its cumulative-word-length padding and proves a dyadic cell fits inside every open arc. It then identifies the zero-frequency half-interval exactly by digit one. Thai writing follows independently.

### ORB-10 separate Thai writing pass complete

- Thai reuses its exponential-padding construction and proves the wrong half-interval frequency before proving density. English uses the cumulative-length padding and reverses that presentation order. Both refer to a single canonical binary number and justify density directly. Exact controls passed.

### ORB-10 completed locally

- [English](_posts/en/2026-12-07-orb-10-density-without-frequency.md) · [Thai](_posts/th/2026-12-07-orb-10-density-without-frequency.md) · [Self-audit](../research/notes/orb-10-density-without-frequency-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 96 pages and 2,911 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 46 of 281 pairs complete. Next ready is ORB-11.

## 2026-12-07 · ORB-11 opened

- **Scope.** State and prove a deterministic finite-prefix bound for count cutoffs with relatively small gaps; derive its asymptotic use and compare with the geometric-gap control. FND-09 and EXA-09 are complete. Read the local long/prefix interpolation record and RQ-06 §2; source context reuses the checked counting conventions. Intended pair: `2026-12-07-orb-11-prefix-interpolation.md`.

### ORB-11 English writing pass complete

- English motivates with a short relative gap, states a finite estimate, proves it by centered increments and only then takes limits. The checkpoint uses cubic cutoffs. Thai writing follows separately.

### ORB-11 separate Thai writing pass complete

- Thai motivates with 10,000 to 10,050 versus doubled cutoffs and uses a quadratic-plus-linear checkpoint. English uses a cubic schedule. Both prove the finite estimate before the asymptotic consequence and state the sufficient, rather than necessary, role of small relative gaps. Exact controls passed.

### ORB-11 completed locally

- [English](_posts/en/2026-12-07-orb-11-prefix-interpolation.md) · [Thai](_posts/th/2026-12-07-orb-11-prefix-interpolation.md) · [Self-audit](../research/notes/orb-11-prefix-interpolation-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 98 pages and 2,975 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 47 of 281 pairs complete. Next ready is BAS-01.

## 2026-12-07 · BAS-01 opened

- **Scope.** Regroup canonical digits into aligned blocks of fixed length m to obtain the same real number in base b^m. FND-11 is complete. Read the grouping identity in the local Long/base-power record and consult the Bugeaud base-power definitions, plus the R48 source locator. Preserve leading zeros inside groups and distinguish the aligned starts from all starts. Intended pair: `2026-12-07-bas-01-power-base-grouping.md`.

### BAS-01 English writing pass complete

- English begins with binary pairs and base four, proves equality at finite partial sums, then verifies canonicity. It explicitly leaves the phase-frequency issue to BAS-02. Thai writing follows separately.

### BAS-01 separate Thai writing pass complete

- Thai opens with decimal pairs becoming base-100 digits and works ternary-to-base-nine groups, while English uses binary-to-four/eight. Both prove equality by finite sums before limits, preserve canonical expansions and state the alignment limitation. Exact grouping controls passed.

### BAS-01 completed locally

- [English](_posts/en/2026-12-07-bas-01-power-base-grouping.md) · [Thai](_posts/th/2026-12-07-bas-01-power-base-grouping.md) · [Self-audit](../research/notes/bas-01-power-base-grouping-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 100 pages and 3,035 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 48 of 281 pairs complete. Next ready is BAS-02.

## 2026-12-07 · Orbit and grouping writing checkpoint

- **Completed this run.** Eight new bilingual pairs, ORB-05–11 and BAS-01, totaling sixteen article files and eight shared illustrations with topic-specific poses. Each pair was drafted in separate English and Thai passes, self-audited and verified before the next topic began. The Thai treatments use their own motivating examples, teaching orders and checkpoints.
- **Coverage.** Wall's equivalence, star discrepancy and normalization, weak convergence through continuous tests, endpoint control, dense-orbit word occurrence, a dense nonuniform orbit, general prefix interpolation, and the canonical grouping identity for power bases.
- **Verification.** Final root and /normality builds each passed 100 pages and 3,035 internal links. All four lab tests passed. All eight new pairs passed metadata/track, language pairing, dates, math markup, solution disclosures and matching well-formed SVG checks. Exact mathematical controls and source locators are recorded in each topic's audit. git diff --check passed. Browser typography/MathJax and reader comprehension remain unverified.
- **Handoff.** 48 of 281 pairs complete, 233 remaining. BAS-02 is next and must resolve the aligned-phase frequency issue explicitly. The original Wall thesis remains deferred as previously directed; accessible Maxfield/Bugeaud passages were used with the limitation stated. No new source acquisition was needed in this run. This editorial work changes no research proof status.

## 2026-12-07 · BAS-02 opened

- **Scope.** Prove that full overlapping normality gives the correct frequency along each aligned phase, with no assumption that a fixed phase is already normal. Read Niven–Zuckerman (1951), §§1–3, pp. 103–109, and the local base-power reconstruction. Use a finite-window mean-square proof of the phase statement, with all-window averages derived from normality. PRO-04 is complete and is added as an explicit reader prerequisite for its variance calculation. Intended pair: `2026-12-07-bas-02-aligned-phases.md`.

### BAS-02 English writing pass complete

- English opens with binary 0011, derives finite-window square averages from normality at fixed longer lengths, bounds the phase by the full nonnegative sum and removes smoothing before enlarging the window. Thai authorship follows independently.

### BAS-02 separate Thai writing pass complete

- Thai starts with 0110 and word 11, removes finite smoothing before teaching its mean-square estimate, and explicitly separates the auxiliary uniform word list from the prescribed stream. English teaches the estimates in the other order. Both keep H fixed before N and then enlarge H. Exact finite-window controls passed.

### BAS-02 completed locally

- [English](_posts/en/2026-12-07-bas-02-aligned-phases.md) · [Thai](_posts/th/2026-12-07-bas-02-aligned-phases.md) · [Self-audit](../research/notes/bas-02-aligned-phases-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 102 pages and 3,103 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 49 of 281 pairs complete. Next ready is BAS-03.

## 2026-12-07 · BAS-03 opened

- **Scope.** Prove both directions of equivalence between normality in b and in b^m, using the completed phase lemma for the forward direction and finite residue-orbit recombination for the reverse. BAS-02 and ORB-05 are complete. Read Maxfield Theorem 3, p. 190, Schmidt (1960) Theorem 1(A), pp. 661–662 and RQ-01 §7. Intended pair: `2026-12-07-bas-03-power-base-normality.md`.

### BAS-03 English writing pass complete

- English proves the normal-to-power direction by decomposing grouped starts into phases modulo the longer word length, then proves the converse by interval preimages and orbit recombination. Thai writing follows separately.

### BAS-03 separate Thai writing pass complete

- Thai begins with base nine/three and proves the orbit-preimage direction first. English begins with base eight/two and proves the aligned-word direction first. Both keep the exponent fixed, preserve canonical grouping and give distinct solved checkpoints. Exact preimage and phase-count controls passed.

### BAS-03 completed locally

- [English](_posts/en/2026-12-07-bas-03-power-base-normality.md) · [Thai](_posts/th/2026-12-07-bas-03-power-base-normality.md) · [Self-audit](../research/notes/bas-03-power-base-normality-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 104 pages and 3,171 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 50 of 281 pairs complete. Next ready is BAS-04.

## 2026-12-07 · BAS-04 opened

- **Scope.** Use a common positive power to transfer normality and give exact prime-exponent checks for dependence. BAS-03 is complete. Reused Schmidt (1960), Theorem 1(A), pp. 661–662, with source definition of r~s. Intended pair: `2026-12-07-bas-04-common-power-bases.md`.

### BAS-04 English writing pass complete

- English opens with 4 and 8 through 64, proves the common-power transfer and then develops the exact prime-exponent test. Thai writing follows independently.

### BAS-04 separate Thai writing pass complete

- Thai begins with 9 and 27 through 729 and teaches the arithmetic test before the transfer proof. English begins with 4 and 8 and teaches the transfer first. Both require positive exponents and distinguish prime support from proportional exponent vectors. Exact controls passed.

### BAS-04 completed locally

- [English](_posts/en/2026-12-07-bas-04-common-power-bases.md) · [Thai](_posts/th/2026-12-07-bas-04-common-power-bases.md) · [Self-audit](../research/notes/bas-04-common-power-bases-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 106 pages and 3,231 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 51 of 281 pairs complete. Next ready is BAS-05.

## 2026-12-07 · BAS-05 opened

- **Scope.** Show that binary normality does not universally imply decimal normality, using exact independence of the bases and Schmidt Theorem 1(B). BAS-04 is complete. Read Schmidt p. 661 and FA-05. The deep separation theorem is source-checked as a theorem statement; this explanatory post will not claim a reconstruction of its full proof. Intended pair: `2026-12-07-bas-05-binary-decimal-separation.md`.

### BAS-05 English writing pass complete

- English begins with the power-of-two family, proves independence from ten by prime 5 and applies the source-checked separation theorem. It explicitly distinguishes the theorem statement from local deductions. Thai writing follows separately.

### BAS-05 separate Thai writing pass complete

- Thai begins with the shared-factor question and derives the need for a genuine separation theorem. English starts from the power-of-two family. Both use Schmidt's existence statement at its checked source scope, avoid inferring an individual's status and include distinct checkpoints. Arithmetic controls passed.

### BAS-05 completed locally

- [English](_posts/en/2026-12-07-bas-05-binary-decimal-separation.md) · [Thai](_posts/th/2026-12-07-bas-05-binary-decimal-separation.md) · [Self-audit](../research/notes/bas-05-binary-decimal-separation-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 108 pages and 3,291 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 52 of 281 pairs complete. Next ready is BAS-06.

## 2026-12-07 · BAS-06 opened

- **Scope.** State the exact allowable normal-base prescription and explain its required dependence closure. BAS-05 is complete. Read Becher–Slaman Theorem 5 and Schmidt's 1962 Satz p. 299 in the local full texts. Preserve source theorem versus local arithmetic deductions and avoid inferring computability for arbitrary prescriptions. Intended pair: `2026-12-07-bas-06-prescribed-base-sets.md`.

### BAS-06 English writing pass complete

- English begins with the impossible 4/8 prescription, proves closure necessity and uses the exact source theorem for sufficiency. It distinguishes arbitrary prescriptions from computable membership access. Thai writing follows separately.

### BAS-06 separate Thai writing pass complete

- Thai starts from an impossible 9/27/3 request and develops the base-six class example; English starts with 4/8 and uses the union of the 2 and 3 classes. Both state necessity locally, attribute sufficiency to the exact primary theorem and preserve relative computability. Source and arithmetic self-audits passed.

### BAS-06 completed locally

- [English](_posts/en/2026-12-07-bas-06-prescribed-base-sets.md) · [Thai](_posts/th/2026-12-07-bas-06-prescribed-base-sets.md) · [Self-audit](../research/notes/bas-06-prescribed-base-sets-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 110 pages and 3,355 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 53 of 281 pairs complete. Next ready is BAS-07.

## 2026-12-07 · BAS-07 opened

- **Scope.** Prove Long's criterion that simple normality in an unbounded collection of positive power bases forces full base-b normality. BAS-02 and FND-10 are complete. Read Long Theorems 1–2, pp. 1164–1165, and the local internal-phase proof record. Use fixed grouping length first, control crossing starts and arbitrary prefixes, and only then enlarge the tested exponent. Intended pair: `2026-12-07-bas-07-unbounded-powers.md`.

### BAS-07 English writing pass complete

- English proves internal counts at a fixed tested exponent, bounds boundary-crossing starts and transfers complete-group bounds to every prefix before enlarging the exponent. The primary source identifies the author as Calvin T. Long. Thai writing follows separately.

### BAS-07 separate Thai writing pass complete

- Thai motivates with a two-digit word inside a ten-digit group, then develops the same fixed-group proof using a distinct boundary-tolerance checkpoint. Both preserve the order of limits and distinguish simple power-base tests from full normality. Exact internal-extension controls passed.

### BAS-07 completed locally

- [English](_posts/en/2026-12-07-bas-07-unbounded-powers.md) · [Thai](_posts/th/2026-12-07-bas-07-unbounded-powers.md) · [Self-audit](../research/notes/bas-07-unbounded-powers-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 112 pages and 3,419 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 54 of 281 pairs complete. Next ready is BAS-08.

## 2026-12-07 · BAS-08 opened

- **Scope.** Construct a periodic rational passing simple normality at any prescribed finite list of power bases while failing full normality. BAS-07 and EXA-02 are complete. Read Long Theorem 2 p. 1165 and the local finite-set construction. Use L = lcm of the positive tested exponents and the periodic list of all length-L words. Intended pair: `2026-12-07-bas-08-finite-power-counterexample.md`.

### BAS-08 English writing pass complete

- English constructs the periodic base-B digit cycle, computes tested divisor-slot counts and handles arbitrary grouped prefixes. It gives the exact binary 00011011 control. Thai writing follows separately.

### BAS-08 separate Thai writing pass complete

- Thai starts from base-four/eight tests and develops a 384-bit checkpoint for exponents 2 and 3, while English uses the small binary 1/2-exponent control. Both preserve period alignment, canonical digits and all-prefix limits. Exact full-period counts passed.

### BAS-08 completed locally

- [English](_posts/en/2026-12-07-bas-08-finite-power-counterexample.md) · [Thai](_posts/th/2026-12-07-bas-08-finite-power-counterexample.md) · [Self-audit](../research/notes/bas-08-finite-power-counterexample-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 114 pages and 3,484 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 55 of 281 pairs complete. Next ready is BAS-09.

## 2026-12-07 · BAS-09 opened

- **Scope.** Explain the admissible set of positive power exponents at which one number can be simply normal, with exact theorem hypotheses. BAS-07 is complete. Read the R22 primary theorem before drafting. Keep this distinct from full-normality dependence classes and preserve any special base or finiteness condition. Intended pair: `2026-12-07-bas-09-simple-power-sets.md`.

### BAS-09 English writing pass complete

- English derives divisor closure by finite block expansion and arbitrary-cutoff interpolation, derives the finite-or-all restriction from BAS-07, then states the exact simultaneous primary theorem for primitive bases. It distinguishes source-checked sufficiency from the local necessity proof. Thai writing follows separately.

### BAS-09 separate Thai writing pass complete

- Thai begins with the independently chosen base-three/nine prescription, derives divisor closure from splitting digit slots, then separates infinite-set necessity from deep simultaneous existence. Both articles state the exact primitive-base quantifiers and reject lcm closure. Self-audit found the Thai existence sentence could suggest uniqueness; clarified explicitly that the theorem asserts existence, not uniqueness.

- Verification caught Markdown stripping the initial TeX delimiters in BAS-09. Converted both drafts to the site's established double-dollar delimiters and reran both builds before completion.

### BAS-09 completed locally

- [English](_posts/en/2026-12-07-bas-09-simple-power-sets.md) · [Thai](_posts/th/2026-12-07-bas-09-simple-power-sets.md) · [Self-audit](../research/notes/bas-09-simple-power-sets-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 116 pages and 3,542 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 56 of 281 pairs complete. Next ready is BAS-10.

## 2026-12-07 · BAS-10 opened

- **Scope.** Prove the primitive-root decomposition by gcd of prime exponents, identify common-power classes by that unique root, and deduce exact coverage for absolute normality. BAS-04 and FND-13 are complete. Consulted RQ-14 parallel-todos BAS-02/BAS-05 and the roadmap coverage row; formal research obligations remain open there, so this learning reconstruction will not close them or claim a Lean build. Intended pair: `2026-12-07-bas-10-primitive-base-coverage.md`.

### BAS-10 English writing pass complete

- English moves from a hypothetical base-16 result to the gcd construction, proves uniqueness and common-power classification, then deduces primitive-base coverage for absolute normality. The local formal research tasks remain open. Thai writing follows separately.

### BAS-10 separate Thai writing pass complete

- Thai starts by asking whether prime bases alone suffice, compares 36 and 12, then develops the gcd formula, uniqueness and exact coverage. English begins with base-16 transfer and uses different decomposition examples/checkpoint. Both keep the primitive/composite distinction explicit. Self-audit and exact decomposition controls passed for bases 2 through 10000 and all displayed examples; no formal research checkbox is changed.

### BAS-10 completed locally

- [English](_posts/en/2026-12-07-bas-10-primitive-base-coverage.md) · [Thai](_posts/th/2026-12-07-bas-10-primitive-base-coverage.md) · [Self-audit](../research/notes/bas-10-primitive-base-coverage-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 118 pages and 3,602 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 57 of 281 pairs complete. Next ready is STR-01.

## 2026-12-07 · Base-change writing checkpoint

- **Completed in order:** BAS-02–10, nine English/Thai pairs (eighteen posts), each authored in separate language passes and verified before the next pair began. Each topic has its own shared illustration, distinct mascot pose, solved checkpoint and self-audit. Thai examples and explanations were independently developed.
- **Source and prerequisite repairs:** BAS-02 explicitly adds PRO-04 for the variance proof. R10's bibliography locator now distinguishes Maxfield's all-powers simple-normality criterion from Schmidt's fixed/common-power equivalence. BAS-05/06/09 label the deep existence implications as source-checked, without claiming a reconstructed sufficiency proof. BAS-10 does not close the separate formal research obligations.
- **Final verification:** rebuilt the local preview and the /normality variant; each passed 118 pages / 3,602 internal links, alongside the 281-topic dependency/source check. All four lab tests passed at every pair gate. Aggregate checks passed for eighteen new source files and their generated pages: paired metadata, publication/date display, generated math delimiters, valid identical bilingual SVGs, self-audit files and 57 completed backlog rows. Exact mathematical controls are documented in individual audits. The BAS-09 delimiter failure was fixed and both builds rerun successfully. Git whitespace check passed.
- **Limits and next:** browser/mobile/MathJax visual rendering and hosted release remain unverified. No publication, push, research-ledger status change or fresh Lean build was performed for this writing run. Total 57 of 281 pairs complete, 224 remaining. Next ready: STR-01, changing finitely many digits preserves normality.

## 2026-12-07 · STR-01 opened

- **Scope:** finite substitutions at unchanged coordinates preserve normality. Prerequisites FND-05/FND-09 are complete. Read T50, RQ-15.06 in LEAN-prefix-and-radix, and the edit-window proof record. Consult the local Szüsz–Volkmann primary text §0.9 p. 401 for the broader source statement; reconstruct only the finite-substitution case here. Files: `2026-12-07-str-01-finite-digit-changes.md` in both language directories. Self-audit; no new formal build or research-status change.

### STR-01 English writing pass complete

- English develops the typo question, bounds affected starts by kM, transfers every fixed-word limit and checks canonical expansions. Rendered/read the local primary scan: printed p. 401 is PDF p. 4 (PDF p. 3 is printed p. 400). Thai follows in its own pass.

### STR-01 separate Thai writing pass complete

- Thai starts at a binary seventh-digit edit, develops the damage bound and uses distinct position/checkpoint examples. Self-audit checked boundary starts, fixed k before N, symmetry, canonical tails and the scope of substitutions. Exhaustive binary one-edit controls through length six passed. Both drafts are reviewed; enable only for the local verification build below.

### STR-01 completed locally

- [English](_posts/en/2026-12-07-str-01-finite-digit-changes.md) · [Thai](_posts/th/2026-12-07-str-01-finite-digit-changes.md) · [Self-audit](../research/notes/str-01-finite-digit-changes-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 120 pages and 3,662 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 58 of 281 pairs complete. Next ready is STR-02.

## 2026-12-07 · STR-02 opened

- **Scope:** deletion of a fixed finite prefix via the exact split of start counts. STR-01 is complete. Source: T50 / RQ-15.06 in LEAN-prefix-and-radix, exact count identity and discrepancy at most d. The broader primary context is Szüsz–Volkmann §0.9 p. 401, read in this session. Files: `2026-12-07-str-02-delete-finite-prefix.md`. Author English then Thai; no zero-density shift assumption.

### STR-02 English writing pass complete

- English distinguishes deletion from aligned substitutions, derives the exact long-interval split, obtains d rather than 2d and treats N < d explicitly. Thai follows separately.

### STR-02 separate Thai writing pass complete

- Thai uses a four-digit reading shift and a separate two-digit checkpoint. Self-audit checked overlapping windows beyond the cutoff, N < d, d = 0, the sharp d bound and the fixed-shift hypothesis. Exhaustive binary indicator splits passed for d=0..5 and N=0..6. Enable reviewed pair for both local builds.

### STR-02 completed locally

- [English](_posts/en/2026-12-07-str-02-delete-finite-prefix.md) · [Thai](_posts/th/2026-12-07-str-02-delete-finite-prefix.md) · [Self-audit](../research/notes/str-02-delete-finite-prefix-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 122 pages and 3,720 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 59 of 281 pairs complete. Next ready is STR-03.

## 2026-12-07 · STR-03 opened

- **Scope:** prepend any fixed valid finite digit word to a normal stream; prove the reverse-shift transfer with constants and crossing-boundary starts. STR-02 is complete. Read local T50/RQ-15.06 and its fixed-shift proof. Source context remains Szüsz–Volkmann §0.9 p. 401, locally read. Files: `2026-12-07-str-03-prepend-finite-prefix.md`. This is conditional normal-tail transfer, not yet a construction of a known normal tail.

### STR-03 English writing pass complete

- English begins with a repetitive decimal prefix, proves the direct count with early/crossing starts included and derives the digit-series value including leading zeros. Thai follows independently.

### STR-03 separate Thai writing pass complete

- Thai motivates with a hundred-zero prefix, uses independent 04 and 101 value examples, and explains the join before the limit. Self-audit includes early/crossing starts in A, handles N < d and d = 0, checks canonical tails and the conditional normal-tail hypothesis. Fixed-prefix bounds and rational value controls passed. Enable reviewed pair for verification.

### STR-03 completed locally

- [English](_posts/en/2026-12-07-str-03-prepend-finite-prefix.md) · [Thai](_posts/th/2026-12-07-str-03-prepend-finite-prefix.md) · [Self-audit](../research/notes/str-03-prepend-finite-prefix-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 124 pages and 3,778 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 60 of 281 pairs complete. Next ready is STR-04.

## 2026-12-07 · STR-04 opened

- **Scope:** the finite combinatorial incidence bound: one edited coordinate affects at most k starts, and finitely many observed edits give a k-times-count bound. This isolates the finite lemma before STR-05's density argument, without repeating a normality transfer proof. FND-05 complete. Sources T41–T42 and LEAN-03-edit-windows, whose injection is read directly. Files: `2026-12-07-str-04-one-edit-windows.md`.

### STR-04 English writing pass complete

- English focuses on the finite lemma, beginning with an edit beyond the last counted start. It gives the exact clipped interval, the edit/offset injection and count comparison, with no asymptotic transfer. Thai follows separately.

### STR-04 separate Thai writing pass complete

- Thai develops a length-four sliding-window example before clipped starts and the beyond-cutoff warning. English begins with a length-three boundary example. Both distinguish affected windows from actual word-count changes and provide the finite injection without a normality assumption. Exact clipped-interval and two-edit injection controls passed for N=1..8, k=1..6. Self-audit checked one-based versus local zero-based endpoints and k=0 separately.

### STR-04 completed locally

- [English](_posts/en/2026-12-07-str-04-one-edit-windows.md) · [Thai](_posts/th/2026-12-07-str-04-one-edit-windows.md) · [Self-audit](../research/notes/str-04-one-edit-windows-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 126 pages and 3,836 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 61 of 281 pairs complete. Next ready is STR-05.

## 2026-12-07 · STR-05 opened

- **Scope:** zero-density substitutions in aligned digit streams preserve full fixed-base normality. STR-04 and FND-08 complete. Reuse the read primary Szüsz–Volkmann §0.9 p. 401 and local T08 / LEAN-03-edit-windows / RQ-10 §2. Prove shifted cutoff E(N+k)/N tends to zero for fixed k before the frequency transfer; distinguish substitutions from insertions. Files: `2026-12-07-str-05-zero-density-substitutions.md`.

### STR-05 English writing pass complete

- English motivates with square-position edits, proves the shifted-cutoff factorization and epsilon bound, and distinguishes sufficient density zero from necessary conditions. Thai follows separately.

### STR-05 separate Thai writing pass complete

- Thai starts from powers-of-two edits, proves their bound at every L and distinguishes actual changes from allowed positions. English uses square positions. Both establish shifted density before normality transfer, preserve fixed-k quantifiers, cover canonical output, and show zero density is sufficient rather than necessary. Exact square/power-of-two counting controls passed for L=1..10000 and the fixed-k shifted-factor bounds passed. Self-audit complete; enable pair for verification.

### STR-05 completed locally

- [English](_posts/en/2026-12-07-str-05-zero-density-substitutions.md) · [Thai](_posts/th/2026-12-07-str-05-zero-density-substitutions.md) · [Self-audit](../research/notes/str-05-zero-density-substitutions-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 128 pages and 3,896 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 62 of 281 pairs complete. Next ready is STR-06.

## 2026-12-07 · Digit-edit writing checkpoint

- **Completed in order:** STR-01–05, five English/Thai pairs (ten posts). Each pair was authored in separate language passes, mathematically and editorially self-audited, and verified before starting the next topic. Each has a separate illustration and mascot pose shared by its two language versions, a solved checkpoint and an audit under research/notes/.
- **Scope and sources:** read T50/RQ-15.06, T41/T42, the edit-window and density-transfer proof records, RQ-10 §2, and the corresponding finite injection in EditBounds.lean. Rendered/read the existing Szüsz–Volkmann primary scan at §0.9, printed p. 401 / PDF p. 4. No new download was needed. Its broader edit relation is distinguished from the aligned-substitution proofs here. Finite prefix shifts use exact count splits, not an assumed zero-density disagreement set.
- **Editorial verification:** Thai explanations use independent motivations and checkpoints. Each post develops one result from concrete context through notation and counting. Checked fixed k before N, all-prefix bounds, crossing windows, initial boundaries, d = 0, N < d, canonical digit tails and sufficient versus necessary hypotheses. Evidence labels distinguish local text proofs from source context and historical formal records.
- **Final checks:** rebuilt the local preview and /normality variant; both passed 128 pages / 3,896 internal links and the 281-topic dependency/source checks. All four lab tests passed at every pair gate. Aggregate checks passed for ten posts: bilingual metadata, dates, generated math, one solved checkpoint each, matching valid SVG across both languages/builds and five audit files. Exact finite controls are recorded in the pair audits. Final whitespace check passed.
- **Handoff:** 62 of 281 pairs complete, 219 remaining. Next ready is STR-06, rational translations preserve normality. Browser/mobile/MathJax visual acceptance and hosted publication remain unverified. No publication, push, fresh Lean build or research-ledger change was performed in this writing run.

## 2026-12-07 · STR-06 opened

- **Scope:** addition of a fixed rational preserves fixed-base normality. ORB-05 is complete; explicitly add completed BAS-03 because the reconstruction splits a rational radix orbit into periodic phases and uses power-base equivalence. Read local Bailey–Crandall Theorem 2.4 and Aistleitner Theorem 1. Citation correction: Bailey–Crandall 2.4 states rational multiplication and power-base transfer, not rational addition; use Aistleitner Theorem 1 (author PDF p. 3) as the translation source. Reconstruct the rational special case by eventual periodicity, with no claim of the broader sparse-addend theorem. Files: `2026-12-07-str-06-rational-translations.md`.

### STR-06 English writing pass complete

- English contrasts carries with rational orbit phases, proves eventual periodicity without coprimality, justifies each phase using BAS-03 and an explicit integer-map preimage, and recombines every prefix. Thai follows independently.

### STR-06 separate Thai writing pass complete

- Thai begins with terminating 1/8 versus repeating 1/11 and develops modular recurrence before rotations. English uses binary thirds. Self-audit checks denominator/base common factors, negative numerators, finite transients, phase justification and all-prefix recombination. Exact residue-cycle controls passed for bases 2..12, denominators 1..40 and signed numerators; both checkpoint orbits passed.

### STR-06 completed locally

- [English](_posts/en/2026-12-07-str-06-rational-translations.md) · [Thai](_posts/th/2026-12-07-str-06-rational-translations.md) · [Self-audit](../research/notes/str-06-rational-translations-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 130 pages and 3,956 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 63 of 281 pairs complete. Next ready is STR-07.

## 2026-12-07 · STR-07 opened

- **Scope:** nonzero rational scaling preserves and reflects full normality in a fixed integer base. Source-check Bailey–Crandall (2001), Theorem 2.4, local PDF p. 6, and Maxfield (1953), Theorem 6 pp. 194–195. Integer multiplication is a direct interval-preimage argument; division will use a locally proved finite-window mean-square lemma, not an invalid inversion of an equidistribution map. Add completed PRO-04 for that variance calculation. Files: `2026-12-07-str-07-rational-scaling.md`. The auxiliary lemma only serves this proof; no separate research novelty or formal-build claim.

### STR-07 English writing pass complete

- English proves integer multiplication by exact preimages, division by a q-uniform cylinder upper bound followed by an explicit finite-window variance lemma, and rational signs/reciprocals. It warns that arbitrary equidistributed images cannot be inverted. Thai follows separately.

### STR-07 separate Thai writing pass complete

- Thai starts with division by three versus ten, derives the uniform cylinder bound before the finite-window lemma and uses a different shared-factor checkpoint. Self-audit checks positivity of finite weights, constants independent of word length, shift error k(H-1)/(2N), first N then H limits, signs and reciprocal transfer. Exact variance controls passed for b=2,3; k=1,2; H=1..3, plus integer-preimage length sums. This is a self-contained scalar proof, not a claim to reproduce Maxfield's full tuple theorem.

### STR-07 completed locally

- [English](_posts/en/2026-12-07-str-07-rational-scaling.md) · [Thai](_posts/th/2026-12-07-str-07-rational-scaling.md) · [Self-audit](../research/notes/str-07-rational-scaling-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 132 pages and 4,020 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 64 of 281 pairs complete. Next ready is STR-08.

## 2026-12-07 · STR-08 opened

- **Scope:** one inserted valid digit after each original-coordinate cut in a zero-density set, as in Aistleitner (2011), Theorem 2, author PDF p. 3; read its proof pp. 5–6 and bounded-block Remark 2. STR-05 complete. Use an independent all-prefix word-count proof matching retained original starts, bounding broken windows and inserted starts. Do not infer insertion preservation from aligned disagreement density. Files: `2026-12-07-str-08-sparse-insertions.md`.

### STR-08 English writing pass complete

- English matches starts with u(i)=i+s(i-1), proves M/N tends to one, bounds count discrepancy by I+B and frequency discrepancy by (2I+B)/N. It preserves original-coordinate cuts, includes prefixes ending after an insertion and distinguishes bounded blocks from sparse cuts with unbounded mass. Thai follows separately.

### STR-08 separate Thai writing pass complete

- Thai starts with locating the old fourth digit after an insertion, develops the coordinate ledger and uses different bounded-block/unbounded-mass examples. Self-audit checks original cuts, k=1, every output cutoff, windows extending beyond M, the single B rather than doubled B term and denominator correction. Exhaustive insertion-prefix count controls passed for all binary inputs of length seven, four cut sets and k=1..3. Source statement includes one digit per cut; Remark 2's uniform K is preserved.

### STR-08 completed locally

- [English](_posts/en/2026-12-07-str-08-sparse-insertions.md) · [Thai](_posts/th/2026-12-07-str-08-sparse-insertions.md) · [Self-audit](../research/notes/str-08-sparse-insertions-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 134 pages and 4,078 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 65 of 281 pairs complete. Next ready is STR-09.

## 2026-12-07 · STR-09 opened

- **Scope:** explain why rational-affine preservation does not prove preservation under squaring. STR-07 complete. Read RQ-10 §4 and RQ-14 CMP obligations; use Bailey–Crandall 2.4 only for its actual rational-scaling statement. Demonstrate the false fractional-part identity with rational controls and distinguish an arbitrary equidistributed sequence mapped by squaring from the radix orbit of x². No current-frontier or universal failure claim. Files: `2026-12-07-str-09-nonlinear-proof-gap.md`.

### STR-09 English writing pass complete

- English separates the target radix orbit, the even-exponent squared identity and the distribution of pointwise squares. The rational 1/7 control tests algebra only. It records the missing estimate without claiming an open-frontier status or a universal failure theorem. Thai follows independently.

### STR-09 separate Thai writing pass complete

- Thai begins with the missing rational multiplier hypothesis and uses the independent 2/7 algebra control; English uses 1/7 and a different solved checkpoint. Both distinguish {bⁿx²}, the even-exponent identity and pointwise squared fractional orbits. Self-audit confirms no normal-input counterexample or current-frontier claim is being made. Exact rational identities and square-map half-population controls passed.

### STR-09 completed locally

- [English](_posts/en/2026-12-07-str-09-nonlinear-proof-gap.md) · [Thai](_posts/th/2026-12-07-str-09-nonlinear-proof-gap.md) · [Self-audit](../research/notes/str-09-nonlinear-proof-gap-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 136 pages and 4,136 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 66 of 281 pairs complete. Next ready is CON-01.

## 2026-12-07 · CON-01 opened

- **Scope:** define Champernowne's integer concatenation and state its fixed-base normality theorem, with no proof yet claimed in this introductory post. FND-11 complete. Source-check R06 Theorem III pp. 259–260 (not Theorem I, which is a more general sufficient condition) and the all-base construction in R07. Compare RQ-01 §5 and Bugeaud §4.2. Files: `2026-12-07-con-01-champernowne-constant.md`.

- **Locator refinement after reading the scan:** Theorem III is stated on printed p. 255 and proved on p. 259. Printed p. 260 starts the Theorem IV proof, so the initial broad 259–260 locator was tightened before drafting. Theorem I concerns a different construction concatenating padded complete word lists, rather than the ordinary integer concatenation. R07's uploaded .txt filename contains a PDF; opened it with pdftotext and read its all-base theorem on printed p. 857.

### CON-01 English writing pass complete

- English introduces the decimal recipe before fixed-base notation, states the source-checked theorem without claiming its proof here, and uses joins/leading digits to motivate the separated proof components. Thai follows independently.

### CON-01 separate Thai writing pass complete

- Thai develops a base-three worked construction and binary checkpoint, with a distinct 19|20 join example. Both state the fixed-base theorem and clearly defer its proof, distinguish reconstruction in another base from converting a fixed value, and preserve no-leading-zero conventions. Exact binary/ternary prefixes and join controls passed. Corrected R06 locator to Theorem III statement p.255/proof p.259; no broader bibliography or research record was overwritten.

### CON-01 completed locally

- [English](_posts/en/2026-12-07-con-01-champernowne-constant.md) · [Thai](_posts/th/2026-12-07-con-01-champernowne-constant.md) · [Self-audit](../research/notes/con-01-champernowne-constant-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 138 pages and 4,194 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 67 of 281 pairs complete. Next ready is CON-02.

## 2026-12-07 · CON-02 opened

- **Scope:** count a fixed word at every internal position across all ordinary m-digit base-b numerals, isolating the leading-digit restriction. CON-01 and FND-05 complete. Read RQ-01 §5's digit-position proof and Champernowne's complete-word-list construction. Derive the exact ordinary-band formula; do not count joins as internal occurrences or claim the all-prefix theorem here. Files: `2026-12-07-con-02-complete-band-word-counts.md`.

### CON-02 English writing pass complete

- English starts from decimal 07 versus 37, derives each nonleading slot count and the exact leading correction, then normalizes by digit mass. It explicitly excludes joins and partial bands. Thai follows independently.

### CON-02 separate Thai writing pass complete

- Thai starts from padded binary words versus ordinary numerals and uses a binary four-digit band plus a ternary checkpoint. Self-audit checks m=k, excludes m<k, permits overlapping starts and separates slot counts from digit normalization. Exhaustive all-word controls passed for bases 2/3/4 with m≤4 and base ten with m≤3, including the exact leading correction and normalized inequality.

### CON-02 completed locally

- [English](_posts/en/2026-12-07-con-02-complete-band-word-counts.md) · [Thai](_posts/th/2026-12-07-con-02-complete-band-word-counts.md) · [Self-audit](../research/notes/con-02-complete-band-word-counts-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 140 pages and 4,258 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 68 of 281 pairs complete. Next ready is CON-03.

## 2026-12-07 · CON-03 opened

- **Scope:** finite error from crossing concatenation boundaries, including the last completed-block boundary and a prefix ending inside the next block. FND-05/FND-09 complete. Read RQ-02 §2 and the local concatenation proof's join terms. Each boundary affects at most k−1 starts; normalize by digit length, not term count. Files: `2026-12-07-con-03-concatenation-boundaries.md`.

### CON-03 English writing pass complete

- English includes the final completed-block join under the all-start convention, derives the partial-prefix R term and shows why numeral-length growth makes both errors small without claiming normality from boundary control alone. Thai follows separately.

### CON-03 separate Thai writing pass complete

- Thai uses 99|100 and a short-block checkpoint that specifically exposes the last-join convention. Self-audit checks k=1, blocks shorter than k, windows crossing several joins and every partial prefix. Exact finite inequalities passed for every four-block length vector in {1,2,3}^4, three binary controls and k=1..3. Digit-length normalization is distinguished from merely counting joins.

### CON-03 completed locally

- [English](_posts/en/2026-12-07-con-03-concatenation-boundaries.md) · [Thai](_posts/th/2026-12-07-con-03-concatenation-boundaries.md) · [Self-audit](../research/notes/con-03-concatenation-boundaries-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 142 pages and 4,318 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 69 of 281 pairs complete. Next ready is CON-04.

## 2026-12-07 · CON-04 opened

- **Scope:** complete modern direct proof that ordinary integer concatenation is normal in each fixed construction base, including every prefix. CON-02/CON-03/ORB-11 complete. Read RQ-01 §5 digit-position proof and primary Champernowne Theorem III proof p. 259; retain distinction between that historical route and this modern residue-count reconstruction. Extend slot counting to a contiguous partial band using period b^(s+k); sum errors, include joins/short numerals and unfinished last numeral, and display fixed-base/word constants. Files: `2026-12-07-con-04-champernowne-all-prefix-proof.md`.

### CON-04 English writing pass complete

- English strengthens slot counts to any contiguous run, sums explicit geometric errors, accounts for eligible slots versus digits and joins/unfinished starts, then uses the complete previous band as a denominator lower bound. It fixes b,k before N and treats R=0 by taking M as the next numeral's length. Thai follows independently.

### CON-04 separate Thai writing pass complete

- Thai begins with the independently checked binary N=66 cutoff (18 completed numerals, two digits of 19), then develops slots and explicit error accounting. English begins with an unfinished decimal band. Self-audit checks m<k, leading-zero words, arbitrary phase of integer periods, the last completed join, R=0 and next-numeral definition of M. Exact slot-period/run controls, sample all-prefix error bounds for bases 2/3/4/10 and both worked checkpoints passed. Both proofs fix b,k before N; no endpoint-only argument or new formal-build claim.

### CON-04 completed locally

- [English](_posts/en/2026-12-07-con-04-champernowne-all-prefix-proof.md) · [Thai](_posts/th/2026-12-07-con-04-champernowne-all-prefix-proof.md) · [Self-audit](../research/notes/con-04-champernowne-all-prefix-proof-audit.md). Both languages were authored in separate passes with their own examples and one central result.
- Root and /normality passed 144 pages and 4,386 links each, plus four lab tests. Exact controls and paired SVG/date/math checks passed. Browser rendering remains unverified.
- 70 of 281 pairs complete. Next ready is CON-05.

## 2026-12-07 · Transformation and concatenation writing checkpoint

- **Completed sequentially:** STR-06–09 and CON-01–04, eight English/Thai pairs (sixteen posts). Each English pass was followed by independently authored Thai, mathematical/editorial self-audit, exact controls and successful root/subpath checks before the next topic opened. Each topic has its own illustration, distinct mascot pose, solved checkpoint and audit under research/notes/.
- **Source and prerequisite corrections:** STR-06 now cites Aistleitner Theorem 1's rational special case; Bailey–Crandall Theorem 2.4 is rational multiplication/power-base transfer, not addition. Completed BAS-03 and PRO-04 were added explicitly to STR-06 and STR-07 respectively. CON-01 now points to Champernowne Theorem III, statement p. 255/proof p. 259; Theorem I is a different padded-list construction. These refinements are in the backlog and audits. No source download was needed.
- **Proof scope:** rational translations use eventual residue periods with justified power-base phases; rational division uses an independently proved common-cylinder upper-bound/variance argument. Sparse insertion counts track shifted indices and both denominators, with a uniform bound on inserted block lengths. Nonlinear transformation discussion identifies an inference gap without a universal squaring theorem or frontier claim. Champernowne's modern direct proof handles partial bands, joins, short numerals and every unfinished-final-numeral cutoff with explicit fixed-base/word constants. The historical proof is not conflated with the reconstruction.
- **Final verification:** rebuilt local preview and /normality output. Both passed 144 pages / 4,386 internal links and 281-topic prerequisite/source checks. Four lab tests passed at every pair gate. Aggregate checks passed for all sixteen new posts: date display, generated math, one solution each, identical well-formed shared SVG across both languages/builds and eight audit records. Exact finite controls are recorded in each audit. Git whitespace check passed.
- **Handoff:** 70 of 281 pairs complete, 211 remaining. Next ready: CON-05, most long numeral strings are block-typical. Browser/mobile/MathJax visual acceptance and hosted publication remain unverified. All work stayed local; no push, publication, fresh Lean build or research-ledger status change was performed.
