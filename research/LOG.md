# Research log

[Home](../README.md) · [Agent TODO](AGENT-TODO.md)

## 2026-11-28 — Initial knowledge base v0.1

- Created a local-first Markdown wiki based on the earlier normality survey, with beginner reading tasks and a dependency-ordered research-agent backlog.
- Cross-checked core bibliographic records against publishers, academic repositories and accessible abstracts/excerpts. Full proof audits are not complete.
- Standardized count by starting position, so overlapping blocks and boundary conventions are explicit.
- Clarified that simply normal rational numbers exist, normality is stronger than disjunctivity, and all relevant limits are for fixed block length.
- Included all-prefix requirements for concatenation and absolute-normality constructions, tail/carry caveats for arithmetic series, and the distinction between pointwise and metric bounds.
- Corrected the earlier illustrative computational framing: floating-point multiplication maps are not valid long-orbit tests of specific real constants.
- Added a nearly-linear-time construction paper as a literature lead rather than calling the 2013 polynomial-time construction the latest complexity result.
- Did not repeat unverified recent-preprint claims from the earlier survey; current-frontier review is assigned to RQ-00.
- All reading and research tasks remain open; no experiments or novel proofs have been executed.

**Next:** RQ-00 and RQ-01 for an agent; L00.1 and L00.2 for the reader (or Stage 1 if prerequisites are already comfortable).

## 2026-11-28 — RQ-00 / RQ-01 session opened

- **Task IDs:** RQ-00 (active), RQ-01 (queued; dependent on RQ-00). User explicitly requested the six named theorem reconstructions, local wiki/bibliography/ledger updates, a separated management/mathematics HTML dashboard, and a continuation prompt. Lean work is to follow the text reconstruction.
- **Assumptions:** fixed integer base $b\ge2$ unless a theorem explicitly quantifies over bases; block length and target word fixed before prefix length tends to infinity. “Complete proof” means all invoked lemmas and boundary or interpolation steps are justified, or a gap is explicitly retained.
- **Status before research:** in progress. The opening files and related wiki entries have been read. No theorem proof has yet been audited in this session.
- **Project setup completed:** `dashboard.html` created with separate project-management and mathematics sections; `CONTINUE.md` created with scope and workflow. Dashboard records RQ-00 active and RQ-01 queued.
- **Sources checked and access level:** existing local bibliography R02–R08 and R14 entries inspected; metadata/links exist, but several are explicitly reading leads and do not establish that full primary texts were read. Exact theorem locations and access levels remain to be verified.
- **Next:** conduct exact-theorem primary-source search, annotate access levels, then create task-specific proof notes. Do not mark either RQ complete until its gate is met.

### Continuation — source and proof audit resumed

- **Task IDs:** RQ-00 (active), then RQ-01 and LEAN-01 as dependencies permit.
- **Assumptions:** retain fixed base and fixed-word order of limits; preserve the existing clean Git state and prior notes. No publication or synchronization is authorized.
- **Status at resumption:** `git status --short` and `git diff --` were clean. Dashboard still marks RQ-00/RQ-01 in progress, all six theorem records as drafts, and Lean lemma 01 as build-verified. Existing RQ-00/RQ-01 notes and their explicit open-source/review items were read before editing.
- **Work opened:** continue the outstanding primary-source checks for Borel, Wall, Weyl, Piatetski–Shapiro and Champernowne, and reassess the recorded proof gaps before any status change. The prior proof records remain unchanged pending this review.

### Progress update — source review and first proof reconstruction

- **Status:** RQ-00 and RQ-01 remain open/in progress; no acceptance gate is met.
- **Artifact:** drafted `research/notes/RQ-01-proof-reconstructions.md` with complete modern reconstructions for Borel (SLLN), Wall, Weyl, the Piatetski–Shapiro criterion (entropy), Champernowne (as a Copeland–Erdős corollary), and Copeland–Erdős (fixed-block concentration plus arbitrary-prefix control). It includes scope, counterexample checks, generalization leads, and explicit review gaps.
- **Primary-source access:** Copeland–Erdős 1946 author-hosted PDF was read in full. It states the near-linear counting hypothesis, proves the single-digit exceptional-count lemma, and outlines the fixed-block extension; our concentration lemma fills that outlined step. Champernowne's publisher record/first-page excerpt was checked, but not the complete paper. Borel's 1909 article and Wall's thesis are verified bibliographically; their full original proofs were not accessed. Bugeaud (2012), §§4.1 and 4.3, including Theorems 4.6 and 4.14 and bibliography entries 559–560, was accessed in full for the modern theorem statements and later context. Weyl's criterion proof is a local reconstruction based on the standard Fourier characterization; R05 remains the reference, while the Davenport–Erdős–LeVeque metric result was explicitly separated from it.
- **Independent-check limitation:** a delegated sidecar researcher returned a source/proof-structure memo on Champernowne and Copeland–Erdős. It independently confirmed source access limitations and the need for explicit cutoff/boundary handling, but this is not a mathematical proof review and does not count as independent verification.
- **Record changes:** added bibliography entries R31–R34 and R36; updated ledger local-proof status for T02–T04 and T10–T11 and added T31 for Piatetski–Shapiro; linked the proof record from the Borel, characterization, and concatenation wiki pages. Dashboard updated to show proof-record drafting in progress.
- **Self-audit findings:** (i) Piatetski–Shapiro requires one constant uniform across every word and length; the proof uses maximal entropy of stationary subsequential limits. (ii) Copeland–Erdős needs exceptional *digit length* control, not only exceptional integer count; near-linear-in-exponent density supplies it. (iii) The original Copeland–Erdős paper outlines its fixed-block extension and compresses interpolation, so the local proof is labelled a reconstruction. (iv) Champernowne is proved here by the CE corollary, not by a verified transcription of his original proof.
- **Outstanding:** have a mathematician or separate proof-checking reviewer audit all inferences; verify any stronger subexponential-constant Piatetski–Shapiro version before citing it as a theorem; locate complete Borel/Wall originals if possible; review exact references and assess the full RQ-00 frontier. No Lean files have been built or compiled yet.
- **Lean scaffold:** added `lean/Normality/Definitions.lean` for finite-alphabet streams, overlapping block counts, limiting-frequency normality, and a sequence-level interval-frequency predicate, plus `lean/README.md` with the staged plan. `command -v lean` and `command -v lake` returned no executable, and no Lean project/toolchain existed. The file imports Mathlib and remains uncompiled; this is groundwork only, not formal verification.
- **RQ-00 artifact:** added `research/notes/RQ-00-literature-audit.md` with theorem-by-theorem source locations, access status, limitations, counterexample scope, later-literature leads, and exact follow-up actions. This audit remains partial; it does not claim a systematic or current-frontier review.
- **Proof-check sidecar:** a separate AI text reviewer reported no concrete objection in the six proofs on the specified points (entropy maximum, concentration exponent, endpoint/boundary control, Wall interval squeeze, Weyl approximation, and Borel residue classes). The reviewer did not recheck source texts; this is not expert validation or formal verification. RQ-01 remains open.

## 2026-11-28 — LEAN-01 bootstrap prepared (initial environment limitation)

- **Task ID:** LEAN-01; at the time of this entry setup was awaiting a user-run bootstrap because this session's shell could not resolve GitHub and the system Homebrew installation path was not writable. That blocker was subsequently cleared; see the updates below.
- **Assumptions:** project-local Apple Silicon macOS setup; fixed Lean 4.35.0 and Mathlib v4.35.0; no shell-profile or system Homebrew changes. The Lean version is pinned to the Mathlib release tag.
- **Artifact:** added `lean/lean-toolchain`, `lean/lakefile.toml`, and `lean/bootstrap-macos.sh`. The script downloads the official elan v4.4.0 Apple Silicon release, checks SHA-256 `27af24edeace839730e8c9119783f12d5f694327d4771605021ca09db1ab0a87`, installs elan under `lean/.elan-home`, then runs `elan toolchain install`, `lake update`, `lake exe cache get`, and `lake build`.
- **Verification status at handoff:** only the script syntax had been checked; no Lean build was claimed at that point. The user later ran the script and the project build, as recorded below.
- **Record updates:** revised `lean/README.md`, `research/AGENT-TODO.md`, `CONTINUE.md`, and `dashboard.html`. LEAN-01 remains open until a successful build and subsequent compilation fixes are documented.
- **Next at handoff:** user-run bootstrap and output review. Superseded by the successful build and lemma verification below.

### LEAN-01 update — local toolchain and first successful build

- **Status:** Lean/Mathlib baseline complete; theorem formalization remains in progress.
- **Installed versions:** Lean 4.35.0 (arm64 Apple Darwin); Lake 5.0.0-src bundled with that toolchain; Mathlib v4.35.0 (revision `56a005855ea17e0b0958f73ec801ae140b0a1679`). The user's bootstrap also fetched Mathlib's cache (9,031 files) and dependency repositories.
- **First build failures:** Lake target `Normality` lacked the conventional root module `Normality.lean`. After adding it, compilation exposed (i) a missing classical decidability context for `Finset.filter` over the occurrence predicate and (ii) unqualified `Tendsto` names.
- **Corrections:** added `lean/Normality.lean` importing `Normality.Definitions`; made `occurrenceCount` noncomputable with a local `classical` block; opened the `Filter` namespace.
- **Verified result:** `lake build` completed successfully: “Build completed successfully (9049 jobs).” `Normality.Definitions` and the root `Normality` library compiled. One non-fatal warning remains: Mathlib is designed for the module system and the local definitions file does not yet start with `module`.
- **Scope limit:** this verifies Lean syntax/typechecking for the definitions scaffold only. No Borel, Wall, Weyl, Piatetski–Shapiro, Champernowne, or Copeland–Erdős theorem has been formalized or verified in Lean.
- **Record updates:** marked bootstrap/build items complete in the agent TODO and dashboard; added ignored paths for local elan/bootstrap/build artifacts. The theorem ledger was not changed because no mathematical theorem status changed.
- **Next:** consider the module-system migration, then add elementary occurrence-count lemmas with separate compilation checks. Preserve the distinction between compiled definitions and theorem proofs.

### LEAN-01 update — first supporting lemma verified

- **Work:** added `Normality.occurrenceCount_le_starts` in `lean/Normality/Definitions.lean`. For any alphabet size, stream, word, and prefix length `N`, it proves the all-starts occurrence count is at most `N` by bounding the cardinality of a filtered `Finset.range N` by the range cardinality.
- **Verification:** a subsequent `lake build` again completed successfully (9,049 jobs). The only diagnostic is the previously noted non-fatal module-system warning; the new theorem compiled.
- **Classification:** local formal derivation of an elementary finite-count lemma. It does not prove any normality theorem or asymptotic claim. Added ledger row T32 with independent review pending.
- **Next:** prove count identities/boundary comparisons needed to reconcile complete windows with all-start counts, then select theorem formalizations based on the stable text proof notes.

## Session entry template

Date / task ID / status (open, blocked, review, complete):

- Sources checked and access level:
- Assumptions and exact statement:
- Work performed / artifact path:
- Result (established reconstruction, derived, conjectural, empirical, negative):
- Proof gaps or counterexamples:
- Independent reviewer / review status:
- Next concrete action:

## 2026-11-28 — RQ-00/RQ-01 continuation and Lean finite bounds

- **Tasks/status:** RQ-00 active, RQ-01 active, LEAN-01 foundation step advanced. The dashboard remains the progress source; RQ-00 and RQ-01 are not complete because full primary-source checks and independent expert review remain outstanding.
- **Pre-edit state:** required instructions, README, backlog, ledger, log, dashboard and existing RQ notes were read. Git diff/status were clean before this continuation; the session entry was logged before the research edits.
- **Primary-source audit additions:** read Bailey–Misiurewicz (2006), *A Strong Hot Spot Theorem*, author-hosted full text: Theorem 1.1 p. 2 and Theorems 3.4–3.5 pp. 5–6. Read Hoeffding (1963), *Probability Inequalities for Sums of Bounded Random Variables*, full scan; Theorem 2 p. 16 gives the independent bounded-summand tail bound used for the Copeland–Erdős fixed-word concentration lemma. Bugeaud (2012) was rechecked at Theorem 4.6 and Lemma 4.7, pp. 83–85, and §4.7 p. 97. The latter is a secondary report of improvements and Shiokawa's sparse nonnormal concatenation; those primary papers remain open.
- **Exact-source status:** Wall's modern theorem location is verified as Bugeaud Theorem 4.14, §4.3; Wall's thesis remains unavailable. The Weyl scan is publicly hosted and a secondary pointer gives Satz 1 p. 315, but the primary page has not been inspected directly, so the locator is provisional. Borel's complete original and Champernowne's full paper remain unread; Piatetski-Shapiro (1951) remains citation/record-only and the 1957 improvement remains unaudited. These limitations are now stated in the audit and bibliography.
- **Proof-record changes:** expanded the Wall and Weyl proof audits; added a finite-frequency counterexample for Weyl and the periodic counterexample to allowing the Piatetski–Shapiro constant to vary freely with word length; recorded Bailey–Misiurewicz as a stronger hot-spot reformulation. Added a local selected-word counterexample with A(X) comparable to X^(1/2), whose concatenation has lower zero frequency at least 1/2, to show why one fixed sublinear power cannot replace the CE all-powers condition. Added a contrasting powers-of-b example for concatenation. These are local derivations/controls, not novelty claims.
- **Artifacts updated:** RQ-00/RQ-01 notes, bibliography entries R37–R38, relevant characterization/concatenation wiki pages, theorem ledger T33, Lean README, TODO, and dashboard. RQ-00/RQ-01 remain marked in progress; source gaps and expert-review requirement remain explicit.
- **Lean inspection and result:** confirmed Lean 4.35.0, Lake 5.0.0-src, Mathlib v4.35.0. A local library-name scan found general entropy/probability support but no direct target Weyl criterion or strong-law module used here; no target theorem was formalized. Added Mathlib module syntax and proved occurrenceCount_mono and occurrenceCount_interval_le, alongside existing occurrenceCount_le_starts. The final lake build from lean/ completed successfully (9,049 jobs) with the former module warning cleared. This verifies only the definitions and three finite-count lemmas, not any of the six normality theorems.
- **Self-audit status:** checked fixed-base/fixed-word order, countable intersections, endpoint squeezing, Fourier approximation, uniform entropy constant, residue-class independence, exceptional digit-length estimates, boundary starts and unfinished-term interpolation. This is an explicit local self-audit, not independent validation. Borel's and the other original arguments remain distinguished from the modern reconstructions.
- **Next concrete actions:** obtain complete primary text for Borel, Wall, Champernowne and Piatetski-Shapiro (1951); inspect Weyl Satz 1 p. 315 directly; inspect Piatetski-Shapiro (1957) and Shiokawa at primary-source level; complete a defined frontier search; request independent mathematical review. Keep both RQ checkboxes open until their stated gates are met.

## 2026-11-28 — RQ-00/RQ-01 primary-source continuation

- **Tasks/status before research:** RQ-00 and RQ-01 remain open; continue source-level checks listed above. The starting Git diff is preserved (11 locally modified project files from the preceding session); no user work is being reset or overwritten.
- **Assumptions:** fixed base and fixed word before limits; local files only; no publication or synchronization. Prefer primary texts and exact theorem/page verification; retain explicit access limitations when the originals cannot be read.
- **Next work:** pursue complete scans for Borel, Wall, Champernowne, Piatetski-Shapiro (1951/1957), Shiokawa, and directly inspect Weyl Satz 1. Update source records only when directly verified; do not close RQ gates while proofs or primary checks remain open.

### Source-audit result — primary Piatetski-Shapiro text; access attempts

- **New primary source verified:** Read Piatetski-Shapiro (1951), “On the laws of distribution of the fractional parts of an exponential function,” *Izv. Akad. Nauk SSSR Ser. Mat.* 15(1), 47–52, in the Math-Net full-text scan. Theorem II and its proof on printed p. 52 state the interval hot-spot criterion for the fixed map \(x\mapsto\{qx\}\): one constant bounds the limiting upper proportion in every interval by that constant times interval length, implying uniform distribution. The local fixed-word statement follows by taking each radix cylinder, with the same constant for every fixed word and length; the entropy reconstruction independently proves sufficiency of that cylinder condition. Updated R33 and both RQ notes accordingly.
- **Shiokawa citation located, primary text pending:** Bugeaud's §4.7 note identifies I. Shiokawa, “A remark on a theorem of Copeland–Erdős,” *Proceedings of the Japan Academy* 50(4) (1974), 273–276, DOI 10.3792/pja/1195518982. J-STAGE lists a free PDF and verifies author/title/pages. The research interface exposed the issue record but did not provide the article file for reading; added R39, with the construction explicitly attributed to Bugeaud pending primary inspection.
- **Download/access blockers found:** Borel's Springer PDF endpoint redirects to subscription metadata; Berkeley's Wall thesis record has no attached thesis file; Champernowne's Wiley PDF endpoint redirects to article metadata; Weyl's Zenodo article file timed out, while the alternate scan URL returned 404. Direct links are retained in `library/REFERENCES.md` for retrieval. Piatetski-Shapiro (1957) is indexed at Internet Archive, but the scanned article was not retrieved; secondary bibliographies disagree on volume/page notation, so its exact locator and claim remain open.
- **Progress state:** updated the bibliography, theorem ledger T31, RQ-00 source table/access status, RQ-01 primary-statement note, characterization wiki, TODO, dashboard description, and this log. RQ-00 and RQ-01 remain in progress. These source checks do not replace independent mathematical review or close either acceptance gate.

## 2026-11-28 — RQ-00 uploaded reference check

RQ-00 is open. Inspect the uploaded sources, beginning with the pending Shiokawa citation. Verify paper identity and distinguish the original base and hypotheses from later summaries.

Opened all 13 uploaded reference files. R40 is the 1957 article in volume CVIII, issue 2, beginning on printed p. 317. Updated the bibliography and RQ-00 note. The improved criterion still needs verification. The Wall conjecture upload concerns Fibonacci sequences. The file named NOTE ON NORMAL NUMBERS.txt opens as the four-page Copeland–Erdős PDF.

### RQ-00 — 1957 theorem transcription

Open. Check the printed criterion for fixed integer base and its quantifiers against the uploaded scan.

Read equations (3)–(5) directly on printed pp. 317–318. Recorded both directions and checked two power gauges in the RQ-00 note. The original proof and independent review remain open. A renewed search for Wall’s thesis located the Berkeley record but no downloadable dissertation.

## 2026-11-29 — RQ-00 / R40 proof audit

In progress. Read the supplied 1957 scan line by line for fixed integer base, checking sufficiency and the counterexample separately.

Completed the [R40 proof audit](notes/RQ-00-piatetski-shapiro-1957-proof-audit.md), covering (1)–(26). Restored the finite shift error and made endpoint coverage, grid discretization, the generic point and the general-base counterexample explicit. A separate agent checked those details and the residue-class argument. The existing scan sufficed. RQ-00 and RQ-01 remain open for the wider project gates.

## 2026-11-29 — RQ-00 literature coverage

Open. Check locally supplied follow-up literature first and search for primary results extending the six baseline theorems. Keep each base and theorem scope explicit.

### RQ-00 continuation — reconciliation and ledger audit

Open at resumption. Preserve the starting Git diff and work locally. Audit statements for fixed integer bases, distinguish access from proof review, and continue with available sources while Wall's thesis is sought separately.

- **Shiokawa correction:** visually checked printed p. 273 in the supplied scan. The theorem allows every fixed integer $g\ge2$ and each fixed $0<\theta<1$. Its increasing sequence has a nonnormal base-$g$ concatenation and satisfies both strict bounds $x^\theta<A(x)<g^2x^\theta$ for all sufficiently large $x$. Corrected R39, the RQ-00 audit and the concatenation wiki.
- **Download reconciliation:** retained the three existing Kanado–Saito, Lutz–Mayordomo and Becher–Lew Deveali PDFs after checking identity, page count and final page against their staged copies. Four incomplete transfers were superseded by the verified 22-, 16-, 13- and 14-page retries for base prescription, Borel hierarchy, polynomial-time construction and computable Liouville normality. Archived 46 additional PDFs locally, including the recovered Besicovitch, Schmidt, Stoneham and Szüsz–Volkmann scans and both $\sqrt2$ claim preprints. Each archived copy is linked from the bibliography.
- **Ledger and controls:** mapped each row to its theorem or derivation and recorded exact hypotheses and access. Checked Niven–Zuckerman’s overlapping and residue-class counts, Long’s finite-power counterexamples and unbounded-power theorem, and both sides of Schmidt’s base-dependence dichotomy. The Davenport–Erdős printed theorem needs positive degree, as shown by its proof and the periodic constant-polynomial counterexample. Corrected the title and source of the base-$bc$ Stoneham result. Also checked computation, interval discrepancy, entropy and finite-state results, fractal measures, algebraic complexity and the decaying-perturbation equivalence.
- **Frontier:** completed the dated targeted search for $\pi,e,\sqrt2,\log 2$. Kanado–Saito’s Corollary 1.2 is an equivalence whose vanishing limits remain to be proved for a target. Becher–Lew Deveali’s sparse binary sets support normality simultaneously in all odd bases under the stated local lower count. The Carella and Uberti claims await proof assessment. The results for finite digit prefixes, the conditional Hypothesis A implications and the proved complexity or construction results are recorded with distinct scopes.
- **Literature gate:** RQ-00 complete for the current ledger. T27–T29 remain open and T30 remains a candidate. T03 is supported by Maxfield and Bugeaud, with Wall’s thesis page unavailable. The R21 publisher reader exposed the full text but its download was blocked, and a renewed R33 download was blocked after the prior full-text check. The direct links are in the audit. RQ-01 remains open for proof review. The completed 1957 audit is linked from R40.

### RQ-00 access follow-up — supplied R21 and R33

Verified both PDFs already in the local library against the authors, titles, printed page ranges and final pages. The [1951 Piatetski-Shapiro scan](../library/Piatetski-Shapiro%20%281951%29.pdf) contains pp. 47–52 and confirms Theorem II on p. 52. The [Dai–Lathrop–Lutz–Mayordomo article](../library/Dai%E2%80%93Lathrop%E2%80%93Lutz%E2%80%93Mayordomo%20%282004%29.pdf) contains pp. 1–33 and confirms Theorem 7.2 on p. 27. Both access gaps are resolved. Wall’s 1949 thesis remains the outstanding source. RQ-00 is complete for the current ledger, and RQ-01 remains open for proof review.

## 2026-11-29 — RQ-01 proof mechanisms

In progress. Use the available primary papers and modern proofs. The user deferred the unavailable 1949 thesis. Fix the integer base and word or Fourier frequency before taking prefix limits. Review the six existing reconstructions and fill the Fourier, base-power and Stoneham gaps before comparing the mechanisms.

- **Reconstruction deliverables:** added Borel’s Fourier proof with square-cutoff interpolation, the base-power equivalence and Long’s finite/unbounded distinction, and a direct Champernowne proof with all-prefix bounds. Corrected the Copeland–Erdős digit-length range and the asymptotic zero-frequency control. Made the fractional-part convention in Wall and the stationary entropy step in Piatetski–Shapiro explicit.
- **Stoneham:** the [series proof](notes/RQ-01-Stoneham.md) proves a fixed-frequency bound for arbitrary prefixes from modular orders, a binomial expansion and geometric sums. It separately controls the series tail on the circle and gives the base-six zero-run counterexample. Bailey–Crandall, Theorems 4.6 and 4.8 and Corollary 4.9(i), and Bailey–Borwein, Corollary 1 and Example 1, are the full-text source comparisons.
- **Review:** the [mechanism matrix](notes/RQ-01-proof-mechanisms.md) covers counting, residue structure, concentration, tails, carries and quantifier order. A separate AI reviewer checked the foundational arguments, the new modular estimates and the matrix, and the concrete corrections were incorporated. The reconstruction and comparison checklist is complete. Independent expert review and theorem-level verification remain outstanding. No theorem was submitted to Lean in this session.

### RQ-01 closeout — review prerequisite waived

The user removed expert review as a prerequisite for proceeding. The recorded local audit and separate AI review, with the identified corrections incorporated, satisfy the RQ-01 reconstruction gate. Marked RQ-01 complete and advanced the handoff to RQ-02. Expert review is optional for reconstructions of established results.

Re-ran the project-local `lake build` from `lean/` successfully (9,049 jobs). Lean currently verifies the definitions and three finite-count lemmas. The RQ-01 normality proofs are complete as text reconstructions and are pending theorem-level formalization.

## 2026-11-29 — RQ-02 initial status

- **Task/status before research:** RQ-02 is ready after RQ-01. Begin with fixed base $b\ge2$, a fixed word length $k$ and fixed word $w$, and prefix limits taken only after these are fixed. Preserve the existing modified files and local reference corpus; do not publish or synchronize.
- **Initial hypothesis:** the Copeland–Erdős density hypothesis may be replaced by a direct bound on the total digit length of selected integers whose internal $w$-frequency is atypical. A count of exceptional integers alone is potentially insufficient because one exceptionally long selected integer can dominate a concatenation prefix. Any sufficient condition must also control the unfinished final integer at every prefix.
- **Status:** in progress; no candidate theorem accepted yet. Reuse the concentration-by-residue-classes and arbitrary-prefix estimates in `research/notes/RQ-01-proof-reconstructions.md`; inspect existing sources in `library/` before any new literature search.

## 2026-11-29 — RQ-02 candidate exceptional-mass criterion

- **Task/status before work:** RQ-02 in progress. Fixed integer base, word length, word and tolerance precede all prefix limits. The starting working tree already contained user/project modifications and numerous untracked reference PDFs; these were preserved. The session entry was written before the research edits.
- **Sources checked:** first reused the local Copeland–Erdős reconstruction and concentration-by-residue-classes proof in `research/notes/RQ-01-proof-reconstructions.md`. Read the full locally available Pollack–Vandehey (2015) paper, especially Theorem 1.1 and its proof (printed pp. 161–164) and Proposition 2.1 (p. 163). It defines weakly polynomial growth using cumulative digit-length lower bounds and pointwise term-length upper bounds, assumes preimages of all meager exceptional-value sets have density zero, and proves a weighted bad-term estimate plus join and unfinished-term control. The authors state their growth hypotheses are not necessary for their proof. A targeted web search also surfaced later Copeland–Erdős dimension, arithmetic-function, and prime-counting concatenation work; those hits are leads, not fully audited sources.
- **Candidate result:** added `research/notes/RQ-02-counting.md`. For each fixed word and tolerance, require that the total digit length of selected terms violating the internal frequency tolerance is o(total selected digit length), together with J/D_J→0 and the all-prefix endpoint condition ell_{J+1}/D_J→0. A direct proof bounds internal term errors, at most (k−1)J join starts, and every unfinished final term; it first takes the prefix limit at fixed parameters, then sends tolerance to zero. This is a sequence-relative sufficient criterion and is not claimed novel.
- **Examples/controls:** (i) a_j=b^j gives a nonnormal zero-dominated concatenation and fails the bad-mass condition (while its linear term lengths satisfy the endpoint ratio); (ii) the base-10 length-m family with a forced zero prefix has A(X) asymptotic to X^(1/2), remains nonnormal, and fails bad-mass; (iii) the irrational sparse-zero expansion gives another failed control; (iv) prefixes of any existing normal stream give a strictly increasing selected integer sequence with A(X) comparable to log X, satisfy the criterion, and yield a normal concatenation. The last is a corollary of an existing normal sequence, not a new construction.
- **Project state:** marked the already completed concentration and Copeland–Erdős reconstruction subtasks in the backlog; left the literature-generalization subtask and RQ-02 acceptance gate open. Updated the handoff and dashboard to show RQ-02 active. No theorem-ledger or wiki change was justified: the candidate is a local sufficient lemma with a close published precursor, and no novelty claim is supported.
- **Self-audit:** fixed quantifiers, short-term boundary effects, boundary-crossing starts, and arbitrary partial terms were checked in the note. Independent review was not requested or claimed. No tests were added or run.
- **Next:** compare the criterion line by line with Pollack–Vandehey and the available repetition/arithmetic-function results. Decide whether its hypotheses can be replaced by a more independently checkable condition while keeping the all-prefix conclusion. Keep RQ-02 open.

### RQ-02 literature-comparison continuation — starting status

- **Task/status before work:** RQ-02 remains in progress; the sequence-relative exceptional-digit-mass lemma is a candidate only. Preserve the existing modified and untracked project files. Keep base $b$, word $w$, and tolerance fixed before prefix limits; do not make a novelty claim.
- **Question:** compare (E)–(B) with Pollack–Vandehey (2015), Bugeaud’s repeated-term theorem, and arithmetic-function concatenation results. Seek a certificate in terms of selected exceptional *counts* plus growth bounds, and retain arbitrary-prefix control.

### RQ-02 literature comparison and closeout

- **Outcome:** added a count-based corollary to the digit-mass lemma. For fixed base, word, and tolerance, assume the selected integers satisfy $a_n\le(n+1)^C$ and the indices with atypical internal word count have natural density zero. Since $a_j\ge j$, the cumulative digit length is $\gg_b n\log n$; polynomial growth gives each term length $O(\log n)$. Thus bad-term digit mass is $o(n\log n)$, joins are $O(kn)$, and every unfinished term is $O(\log n)$, yielding all-prefix normality. The Copeland–Erdős condition implies this count criterion via the fixed-word concentration estimate; the note spells out the exponent choice.
- **Literature comparison:** Pollack–Vandehey (2015), Theorem 1.1/Proposition 2.1, is a close published analogue based on density-zero preimages of meager exceptional-value sets and weakly polynomial growth. Bugeaud (2012), Theorem 4.10 p. 87, concerns repeated terms with multiplicity proportional to digit length; it is a different construction. Arithmetic-function applications and polynomial-value results require their own exceptional-index or digit-distribution estimates. The criterion is presented as a synthesis, not as a novel literature claim.
- **Controls:** added rational all-one and simply-normal periodic streams, sparse-zero irrational prefixes, powers of the base, the biased sparse family, and normal-source prefixes from Champernowne or Stoneham expansions. The nonnormal controls violate the exceptional-index/digit-mass hypothesis; normal-source prefixes satisfy the lemma but are not new normal-number constructions.
- **Proof audit and limits:** checked fixed-parameter order, the weighted exception estimate, short-term contributions, join starts, and the uniform bound for every partial final term. No independent expert review is claimed; the local proof audit is recorded in the RQ-02 note. No tests were added or run.
- **Project updates:** marked RQ-02 complete as a literature-calibrated criterion/reconstruction, not a new theorem claim; added derived ledger entry T36, updated the concatenation wiki, backlog, dashboard, and [continuation handoff](../CONTINUE.md). `git diff --check` reported no whitespace errors in tracked changes. RQ-03 is now the next task: find an internal-digit estimate for polynomial values or document a precise arithmetic obstacle.

## 2026-11-29 — RQ-03 initial status

- **Task/status before research:** RQ-03 ready after RQ-02. Fix one integer base and one word/tolerance before all limits. Preserve the existing local modifications and reference corpus; no publishing or synchronization.
- **Starting question:** can a primary polynomial-value or arithmetic-function result furnish a concrete internal-digit estimate that feeds the exceptional-index criterion, or is there a precise obstacle for a small polynomial family? Growth of polynomial values alone is not a digit estimate.
- **Sources to inspect first:** local full-text Davenport–Erdős (1952), Nakai–Shiokawa (1992), Pollack–Vandehey (2015), and the existing source audit. Mark RQ-03 open unless a source-supported proof or exact obstruction meets its gate.

## 2026-11-29 — RQ-03 closeout

- **Source audit:** read the local full text of Davenport–Erdős (1952), Nakai–Shiokawa (1992), and Pollack–Vandehey (2015). Nakai–Shiokawa’s Theorem p. 272 gives, for each fixed integer base and block, an $O(X)$ error around $r^{-k}X\log_r g(X)$ for internal block counts of integer parts of positive nonconstant real-polynomial values. The proof uses digit-length bands, periodic interval tests, Fourier approximation, and polynomial exponential sums. Davenport–Erdős Theorem 2 p. 58 separately gives an $o(X)$ count of fixed-tolerance atypical values for nonconstant integer-valued polynomials in base 10. Pollack–Vandehey Theorem 1.1 and Proposition 2.1 give a density-zero exceptional-preimage/growth framework for arithmetic-function concatenations.
- **Derived result:** specialized Nakai–Shiokawa to $g(t)=t^2$ and $g(t)=t^2+t$. For every fixed $b\ge2$, word $w$ of length $k$, and $X\to\infty$, each sequence has internal count $2b^{-k}X\log_bX+O_{b,k,w}(X)$. The digit-length sum is $2X\log_bX+O_b(X)$, so the normalized signed aggregate discrepancy is $O_{b,k,w}(1/\log X)$. This does not bound the number of individual terms with atypical frequencies, because signed errors may cancel.
- **Controls and transfer limit:** growth or digit length alone cannot imply the estimate (base powers and the RQ-02 biased/sparse controls remain nonnormal). Transfer from squares to shifted squares uses Nakai–Shiokawa’s polynomial theorem, not a growth-only inference. No matching explicit aggregate $O(X)$ estimate for $\varphi(n)$ was found in the reviewed Pollack–Vandehey result; a fixed-word digit estimate for such a sequence remains open.
- **Status:** RQ-03 meets its stated gate through a validated source-based special case and is marked complete, with no novelty claim. Added derived ledger entry T37 and updated the concatenation wiki, backlog, dashboard, and handoff. No new references or access gaps; source proof mechanism checked, but Nakai–Shiokawa’s full analytic proof is not reconstructed and no separate expert review is claimed. No tests were added or run.
- **Next:** RQ-04, reconstruct the $\alpha_{2,3}$ Stoneham case and examine explicit arithmetic-series criteria with modular, carry, tail, and arbitrary-prefix control. Keep π normality open.

## 2026-11-29 — RQ-04 initial status

- **Task/status before work:** RQ-04 is the next ready task after RQ-03. The repository already contains the broad Stoneham proof reconstruction in [RQ-01-Stoneham](notes/RQ-01-Stoneham.md); treat it as prior work to audit and specialize, not as an unverified substitute for reading the local primary texts.
- **Assumptions:** keep the base and each nonzero Fourier frequency fixed before the prefix limit. For any proposed series family $F=\sum_j u_j/(q_jb^{m_j})$, state convergence, sign/size, denominator, spacing, and carry assumptions explicitly. Do not infer normality from rapid tail decay or long rational periods alone.
- **Starting question:** can the modular-period and arbitrary-prefix mechanism in the Stoneham proof give a criterion for a restricted variable-denominator series family, or can we isolate an exact obstruction? Inspect the complete local Stoneham (1973) and Bailey–Crandall (2002) sources, then record any justified subtask even if RQ-04 remains open.

## 2026-11-29 — RQ-04 closeout

- **Primary sources:** inspected the full local Stoneham (1973) scan, including its rational-fraction $(j,\varepsilon)$-normality setup and Theorem 3 p. 284, and Bailey–Crandall (2002), especially Definition 4.1, Lemmas 4.2–4.7, Theorem 4.8 and Corollary 4.9(i), printed pp. 533–536. The latter is the direct coprimality-only source for the Stoneham family.
- **Stoneham reconstruction:** audited [RQ-01-Stoneham](notes/RQ-01-Stoneham.md) against the source. The fixed-frequency estimate retains every incomplete final orbit; multiplicative orders modulo powers of the fixed coprime $c$ are comparable to $c^n$; the rational truncation error is bounded before reduction modulo one and sums to $O_{b,c,h}(\log N)$ across all used ranges. For $\alpha_{2,3}$, $\operatorname{ord}_{3^j}(2)=2\cdot3^{j-1}$ and the Bailey–Crandall hypotheses hold with $n_k=k$, $m_k=3^k$, any fixed $1/2<\gamma<1$.
- **Restricted criterion:** added [RQ-04-series-criterion](notes/RQ-04-series-criterion.md). It states Bailey–Crandall’s explicit exponent-gap conditions for $\sum_k(c^{n_k}b^{m_k})^{-1}$, outlines the modular-orbit exponential-sum/Erdős–Turan mechanism, and explains how the actual partial last orbit is included. This is a source-based reconstruction, not a new criterion.
- **Controls and general-family gap:** for $q_j=1$, $u_j=1$, $m_j=j$ gives the periodic geometric sum $1/(b-1)$ (or the integer $1$ in base 2); $m_j=2^j$ gives a sparse expansion with zero density of the digit $1$. These disconfirm growth/spacing-only extensions. For arbitrary $q_j,u_j$, the precise missing input is a fixed-frequency incomplete exponential-sum bound modulo the effective denominator, together with a tail/carry estimate uniform over arbitrary prefixes.
- **Status:** RQ-04 complete as a literature-calibrated result on a restricted family; unrestricted $F$ remains open. Added T38 for the established Bailey–Crandall criterion and updated the series wiki, backlog, dashboard and handoff. No novelty claim or independent expert review is made; the full analytic argument for the published exponential-sum lemma is not reproved in the note. No tests were added or run.
- **Next:** RQ-05, study multiplicative orders and distinguish full-period statistics from partial-period discrepancy. Keep long periods separate from uniformity, and leave $\pi$ normality open.

## 2026-11-29 — RQ-05 initial status

- **Task/status before work:** RQ-05 is ready after the RQ-04 closeout. The existing local Stoneham notes and Bailey–Crandall / Bailey–Borwein sources are in scope; preserve all previous working changes and keep the work local.
- **Assumptions:** fix base $b\ge2$ and block length $k$ before any denominator or prefix limit. For a reduced rational $p/q$ with $q>0$, distinguish the exact period of its expansion from frequency estimates, and distinguish a complete multiplicative orbit from all incomplete prefixes. No implication from large order alone to normality will be used.
- **Starting question:** express fixed-word counts over a rational period through the orbit of $p b^j\bmod q$; identify conditions that give balanced complete-period counts and determine what they do not say about partial periods. Include prime-power/primitive-root cases, composite obstructions, and the base-six Stoneham counterexample.

## 2026-11-29 — RQ-05 partial result and handoff

- **Exact reduction:** for fixed base $b$, word $w$ of length $k$, and reduced $p/q$ coprime to $b$, a word with numeric value $a$ occurs at remainder $r_j$ exactly when $aq/b^k\le r_j<(a+1)q/b^k$. The least remainder period is $\operatorname{ord}_q(b)$; the full-cycle word count is an interval count on the coset $p\langle b\rangle$.
- **Full-period cases:** proved the prime primitive-root interval estimate $N_w=q/b^k+O(1)$ and the fixed-prime-power unit-orbit version when $b$ generates the unit group. Derived $\operatorname{ord}_{\ell^u}(b)$ from $d=\operatorname{ord}_\ell(b)$ and $s=v_\ell(b^d-1)$ for odd $\ell\nmid b$. In particular, $\operatorname{ord}_{3^u}(2)=2\cdot3^{u-1}$.
- **Counterexample and Stoneham test:** for $q=b^m-1$, the exact order is $m$, while $1/q=0.00\ldots01$ has only one $1$ per period. Reused the audited RQ-01 estimates: $\alpha_{2,3}$ is normal in base 2 by the Bailey–Crandall all-prefix mechanism and not normal in base 6 by forced zero runs. The different conclusions use incomplete-orbit cancellation versus tail alignment, not period size alone.
- **Blocker/status:** added [RQ-05-denominators](notes/RQ-05-denominators.md), updated the arithmetic-series wiki, backlog, dashboard, and this handoff. The general partial-orbit discrepancy estimate for a useful family of composite moduli is not established; complete-period counts cannot be promoted to arbitrary prefixes. RQ-05 remains open, no ledger result or novelty claim was warranted, and no separate reviewer or new primary source was used.
- **Self-audit:** fixed $b,k,w$ before denominator limits; checked the gcd prerequisite in the order formula; distinguished full cycles from incomplete segments; verified the long-period pattern by its geometric-series identity. The Stoneham details are explicitly attributed to the audited local RQ-01 note and R11/R12. No tests were added or run.
- **Next:** proceed to RQ-06 under the user's instruction to continue through RQ-09, keeping RQ-05's incomplete-orbit gap visible. RQ-06 must keep pointwise fixed-$x$ Weyl sums distinct from metric mean-square results and preserve interpolation to all prefix lengths.

## 2026-11-29 — RQ-06 initial status

- **Task/status before research:** begin RQ-06 under the user's instruction to continue through RQ-09. RQ-05 has a partial deliverable and remains open; do not imply it is closed.
- **Assumptions:** fix base $b\ge2$, a point $x$, and each nonzero integer frequency $h$ before taking $N\to\infty$. Keep an almost-everywhere theorem distinct from a conclusion for a prescribed $x$. Any subsequence estimate must include a valid interpolation argument.
- **Starting question:** reconstruct the Weyl-sum mean-square/Borel route and Davenport–Erdős–LeVeque criterion from the local primary source; derive exact shifted correlations for $z_n=e(hb^n x)$; determine whether a verifiable structured pointwise condition can be proved without assuming the target Weyl cancellation.
- **Sources opened first:** local RQ-01 Fourier reconstruction and the full Davenport–Erdős–LeVeque (1963) scan, Theorem 1 and proof pp. 311–313. Its theorem is explicitly metric and includes an interpolation argument; it also gives counterexamples showing slow mean-square decay alone need not suffice.

## 2026-11-29 — RQ-06 partial result and handoff

- **Established reconstruction:** added [RQ-06-lacunary](notes/RQ-06-lacunary.md). Weyl's fixed-frequency criterion is stated pointwise. For $s_n(x)=b^nx$, integer-frequency orthogonality gives $\int|S_N|^2=N$; Chebyshev plus Borel–Cantelli on $N=j^2$ and the explicit gap bound $2j+1$ prove all-prefix cancellation almost everywhere. Davenport–Erdős–LeVeque's Theorem 1 is recorded in normalized form: $\sum_N N^{-1}\int|S_N/N|^2<\infty$ for each fixed frequency implies uniform distribution a.e. Its proof interpolates a suitable subsequence; its counterexample prevents weakening the sum to mean-square convergence alone.
- **Pointwise calculation:** derived $z_{n+r}\bar z_n=e(h(b^r-1)b^nx)$ and the finite-shift van der Corput implication. The correlation hypothesis is equivalent in strength to Weyl cancellation when quantified over all fixed $h$; it needs an independent bound to do proof work.
- **Controls:** for rational $x=a/q$, frequency $h=q$ gives $S_N=N$. The sparse Liouville number $L_b=\sum_j b^{-j!}$ is nonnormal from its factorial gaps, so a failing fixed Weyl frequency exists. The Stoneham point satisfies the shifted condition by the existing independent RQ-01 bound; this is a consistency check only.
- **Status/limits:** updated the Fourier wiki, backlog and dashboard. RQ-06 remains open at the requested broader, independently checkable pointwise-class subtask. Metric-only results are not used for prescribed constants. No ledger result, new theorem, or independent review is claimed.
- **Next:** RQ-07, derive the exact recurrence solution and error when the forcing tends to zero; test periodic, sparse, and rational-function examples before stating any criterion.

## 2026-11-29 — RQ-07 initial status

- **Task/status before research:** start RQ-07 under the user's authorization to continue through RQ-09. RQ-05 and RQ-06 remain partial/open. Keep all derivations local.
- **Assumptions:** fix base $b\ge2$, initial state $y_0\in[0,1)$, and forcing sequence $r(n)$. Interpret the recurrence on the circle, and assume only $r(n)\to0$ unless a stronger hypothesis is explicitly stated.
- **Starting question:** derive the exact accumulated forcing and tail relation for $y_n=\{by_{n-1}+r(n)\}$; quantify when it is asymptotic to a pure multiplication orbit; falsify any claim that decay alone implies equidistribution, using rational, sparse and rational-function forcing.

## 2026-11-29 — RQ-07 closeout

- **Derived recurrence formula:** with $x=y_0+\sum_{j\ge1}r(j)b^{-j}\pmod1$, iterate to get $y_n=\{b^nx-\tau_n\}$, where $\tau_n=\sum_{j>n}r(j)b^{n-j}$ and $|\tau_n|\le\sup_{j>n}|r(j)|/(b-1)\to0$. Uniform continuity of circle test functions proves that $y_n$ is UD iff $\{b^n x\}$ is UD, equivalently iff the encoded point is base-$b$ normal.
- **Controls:** $r(n)=b^{-n}$ encodes the rational $1/(b^2-1)$; for $b=2$ the recurrence approaches the 2-cycle $1/3,2/3$. The sparse forcing $r(n)=b^{-(n!-n)}$ encodes the nonnormal Liouville number $\sum b^{-n!}$. Periodic forcing tending to zero is eventually zero. The rational-function forcing $r(n)=1/n$ encodes $-\log(1-b^{-1})$; its normality is not claimed. A forcing supported at $n=3^j$ encodes the established normal number $\alpha_{2,3}$ in base 2.
- **Status:** added [RQ-07-perturbed-dynamics](notes/RQ-07-perturbed-dynamics.md), updated wiki 10 and backlog, and linked the proof in existing ledger T26. The task is complete as an exact transfer lemma plus rigorous counterexamples and a precise unresolved rational-function case. This is not a new normality criterion or novelty claim.
- **Self-audit:** absolute convergence follows from $r(n)\to0$ and geometric weights; the tail is bounded before reduction mod one; vanishing circle perturbations preserve continuous-test averages. The rational and factorial digit controls are explicit. No reviewer or new source was used, and no tests were added or run.
- **Next:** RQ-08, assess what arithmetic or approximation data can imply simple normality, with single-digit, lower-density, convergence, and all-prefix claims separated. Reach RQ-09 only as the user's checkpoint; it belongs to the backlog's P2 section, so stop and notify before beginning it.

## 2026-11-29 — RQ-08 initial status

- **Task/status before research:** begin RQ-08 under the user's instruction to proceed until the RQ-09/P2 boundary. RQ-05 and RQ-06 remain explicitly open; RQ-07 is complete as a transfer lemma and counterexample package.
- **Assumptions:** fix the base $b$ and digit before prefix limits. Distinguish occurrence infinitely often, positive lower density, convergent frequency, simple normality, and full block normality. No inference from irrationality exponent or complexity alone will be assumed.
- **Starting question:** inspect the local primary results on algebraic digit complexity and normal Liouville numbers; test whether rational approximation or complexity yields a usable all-prefix single-digit bound, and record controls that separate simple normality from full normality.

## 2026-11-29 — RQ-08 closeout

- **Literature checked:** Adamczewski–Bugeaud (2007), Theorem 1 p. 3 of the local full text, proves $p_x(k)/k\to\infty$ for every irrational algebraic number in each fixed base. This lower complexity bound is not a digit-frequency theorem. Becher–Heiber–Slaman (2015), Theorem p. 1 of local R17, gives a computable absolutely normal Liouville number. The local RQ-00 audit records Kanado–Saito's exact algebraic-number reformulation and the status of unverified square-root normality claims.
- **Quantifier audit and controls:** distinguished infinitely often, positive lower density, correct limiting frequency, selected-subsequence balance, all-prefix simple normality, and full block normality. The sparse Liouville series has zero density of 1s; the base-2 rational $1/3$ is simply normal but not normal; a staged binary stream balances at selected endpoints but not every prefix. The normal and nonnormal Liouville examples both have irrationality exponent $\infty$, so that scalar alone cannot determine normality.
- **Arithmetic limitation:** a radix-aligned approximation can force a specified zero run; arbitrary denominators need modular residue control, including incomplete prefixes. A per-digit all-prefix residue discrepancy $O(N^{1-\delta})$ would suffice for simple normality, but this is the target digit estimate itself absent an independent arithmetic proof. Such bounds for all fixed words are separately needed for normality.
- **Status:** added [RQ-08-simple-normality](notes/RQ-08-simple-normality.md), updated wiki 11, backlog and dashboard. RQ-08 is complete at its rigorous-limitation gate; no theorem establishing normality of a named algebraic constant and no novelty claim is made. No separate reviewer was used; local full texts and the existing source audit were relied upon.
- **Next/checkpoint:** RQ-09 is the next listed task and the first task under the backlog's P2 heading. Per the user's instruction to notify before starting P2, stop here and ask whether to begin RQ-09. Keep RQ-05 and RQ-06 open at their stated discrepancy gaps; keep $\pi$ normality open.

## 2026-11-29 — Plan review before P2

- **Review requested:** before RQ-09, compare the remaining P1 gaps with the P2/P3 roadmap; RQ-09 was not started.
- **Correction:** RQ-05's summary had understated the existing partial-period work. The RQ-01 Stoneham derivation already proves $\left|\sum_{u<J}e(hA b^u/c^j)\right|\ll_{b,c,h}j c^{j/2}$ uniformly in every partial length for fixed $c\perp b$, unit $A$, and fixed frequency. RQ-05 remains open only for extension beyond this fixed-power family and for conversion to broader useful denominator sequences. The note, backlog, dashboard, and handoff now state this accurately.
- **P1 carry-forward:** added explicit reminders for RQ-04's arbitrary-denominator/tail gap, RQ-05's beyond-$c^j$ gap, RQ-06's lack of a new independently bounded pointwise class, and RQ-07's unresolved $r(n)=1/n$ example. These do not block independent P2 surveys but must be handled or stated as hypotheses before RQ-12.
- **Future-phase revision:** P2 now distinguishes independent RQ-09/RQ-10 surveys, empirical RQ-11, and RQ-12 synthesis after a disposition of P1 gaps. Added P3 as the conditional classical-constant transfer/verification stage containing RQ-13; it begins only after a literature-checked candidate and is not an instruction to claim $\pi$ normality. Added optional P4 for theorem-level Lean formalization after a stable text proof; it is explicitly not a prerequisite for P1–P3 claims.
- **State:** updated `research/AGENT-TODO.md`, `research/notes/RQ-05-denominators.md`, `CONTINUE.md`, and `dashboard.html`. No mathematical task in P2/P3 was started; no theorem or novelty claim added.
