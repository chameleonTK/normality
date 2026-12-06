# Research log

[Home](../README.md) · [Agent TODO](AGENT-TODO.md)

## 2026-12-06 · T36 verification opened

- **Task and starting state:** T36 first, followed by independent T11 and T10. The weighted exceptional-mass estimate was integrated at the previous checkpoint. Candidate Lean proofs for boundary windows, growth bounds and all-prefix convergence exist in the working tree. The root currently imports only the weighted estimate module.
- **Assumptions:** Fix the integer base $b\ge2$, a positive word length and the word before the prefix limit. For T36 assume strictly increasing positive numerals, an eventual polynomial upper bound and zero density of atypical terms for every positive tolerance. T11 and T10 must establish the necessary numeral estimates separately. Local sources R06, R07, R25 and R38 are available.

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

## 2026-11-29 — RQ-09 initial status

- **Task/status before research:** begin P2 under the user's new instruction to proceed through the phase as planned. RQ-09 is first. The previously recorded P1 gaps remain carry-forward items, not facts to silently assume.
- **Assumptions:** distinguish a single-map $T_b$-invariant orbit limit from joint invariance under multiplicatively independent maps; distinguish entropy positivity from maximal entropy; state exact ergodicity and entropy hypotheses for rigidity theorems.
- **Starting question:** reuse the orbit-measure and maximum-entropy arguments in RQ-01, verify Furstenberg's $\times2,\times3$ conjecture and Rudolph–Johnson/Host theorems from primary sources, and give explicit non-Lebesgue invariant measures with generic points to show why single-map invariance or positive entropy alone cannot establish normality.

## 2026-11-29 — P2 completion record

- **RQ-09:** completed at the scope gate in [the invariant-measure note](notes/RQ-09-invariant-measures.md). Verified orbit-limit invariance by telescoping; constructed a non-Lebesgue, positive-entropy biased Bernoulli invariant measure; stated exact joint-invariance, joint-ergodicity and positive-entropy hypotheses for Rudolph–Johnson rigidity. Cassels' Cantor-measure result was checked against the local full scan. Host was accessed only at primary-abstract level and is not used for a theorem claim. Added R70–R73. No measure claim was transferred to $\pi$.
- **RQ-10:** completed in [the finite-state note](notes/RQ-10-finite-state.md). Distinguished lossless finite-state compression, finite-state prefix selection and arbitrary computable/current-symbol selection. Reconstructed the zero-density digit-edit bound; surveyed cited rational-affine preservation and scoped nonlinear transformations as unestablished here. No proof or experiment was attributed beyond its model.
- **RQ-11:** executed [the deterministic exact-prefix suite](experiments/rq11_exact.py) and stored [512-digit results](experiments/rq11-results-512.json). The Liouville and Stoneham prefixes use exact rational intervals with explicit tail bounds; all streams have SHA-256 values. Word counts, entropy and quantized finite-orbit discrepancy are finite diagnostics only. Modular-period comparison and exact infinite-orbit discrepancy remain unimplemented and are listed as limitations. No unknown constant was tested.
- **RQ-12:** completed as a synthesis/literature gate in [the candidate note](notes/RQ-12-candidate-theorem.md). Search located an AI-authored GitHub manuscript, posted 10 September 2026 and indexed as aiXiv:2609.01712, claiming normality of every admissible common-base sum of two Stoneham constants—the question Bailey–Borwein left open in 2012. The full displayed proof was inspected online; a separate AI text audit found no fatal gap in denominator survival, the two-stage fixed-prime-support character-sum estimate, or the all-prefix Weyl transfer. The claimed Lean formalization was not built or checked, and the manuscript is not peer reviewed; the project does not claim it as a result. Added R74–R76 for this and the Kano/Vandehey comparison. Narrowed the next candidate to fixed finite positive weighted sums with at least three Stoneham parameters; its exact blocker is reduced-denominator growth for the rational truncations. Added ledger candidate T39, not an established result.
- **P1 carry-forward:** RQ-04 arbitrary denominator/tail-carry family remains open; RQ-05 beyond-fixed-power denominators remains open, although the two-Stoneham manuscript supplies a specific smooth fixed-prime-support family; RQ-06 still lacks a general pointwise class, although R74's claimed proof gives one concrete all-prefix family; RQ-07's $r(n)=1/n$ example remains open. RQ-11's broader period/discrepancy metrics are also incomplete. These are not silently closed by RQ-12.
- **Verification/access:** the RQ-11 generator was run for its recorded output and checksums. RQ-12's external source was read through public web rendering; no copy was added to the local library and no external files were modified.
- **Next ready action:** P2 is complete. RQ-13/P3 has not started. Its first action is a conditional $\pi$ transfer audit against RQ-12 candidates; it must begin by reading BBP and Bailey–Crandall Hypothesis A in full and must keep $\pi$ normality open absent a complete proof.

## 2026-11-29 — RQ-13 and LEAN-02 closeout

- **RQ-13:** completed as a conditional transfer audit in [RQ-13](notes/RQ-13-pi-transfer.md). Local full texts R28 and R30 were checked at the BBP identity, Bailey–Crandall Hypothesis A, the recurrence, Theorem 3.1 tail transfer, and the exact-digit Conjecture 3.1. Index-shifting the §5 equation (7) series gives the recurrence forcing in equation (3); the denominator is positive for each positive integer, numerator/denominator degrees are 2/4, and hence forcing tends to zero. Irrationality of $\pi$ excludes the finite-attractor branch. Conditional on Hypothesis A, recurrence equidistribution transfers to $\{16^n\pi\}$; Wall then gives base-16 normality, and T05 gives equivalence with base 2. Hypothesis A remains open and the RQ-12 Stoneham candidate does not apply. T27/T29 remain open. A separate AI text audit confirmed the algebra and conditional logic; it does not validate Hypothesis A or establish normality.
- **LEAN-02:** formalized the finite-prefix stability statement `occurrenceCount_eq_of_prefix_eq` in [PrefixStability.lean](../lean/Normality/PrefixStability.lean). It proves that the first $N$ length-$k$ occurrence tests depend only on the first $N+k$ symbols. The full root `lake build` succeeded on Lean 4.35.0 (commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`) and Mathlib v4.35.0 (commit `56a005855ea17e0b0958f73ec801ae140b0a1679`), 9,050 jobs. The added module has no `sorry`, `admit`, or user-declared axioms. See [the proof-dependency note](notes/LEAN-02-prefix-stability.md) and ledger T40. The asymptotic density-zero edit theorem and every analytic normality theorem remain unformalized.
- **Handoff:** updated RQ-13 and LEAN-02 statuses, ledger T27/T29/T40, the π wiki, dashboard and [CONTINUE.md](../CONTINUE.md). P3 and P4 are complete at their stated scopes; no claim of $\pi$ normality was added.
- **Independent text audit:** a separate reviewer checked the polynomial index shift, denominator positivity, degree/nonsingularity assumptions, finite-attractor exclusion, vanishing-tail transfer and base-power implication in RQ-13; it found no issue in the conditional derivation. This review does not establish Hypothesis A.
- **Verification:** full `lake build` completed successfully (9,050 jobs). No tests were added or run beyond this requested formalization build.
- **Next ready action:** resume RQ-05 with a precisely scoped denominator family beyond fixed powers $q=c^j$, retaining the all-partial-length and fixed-frequency quantifiers.

## 2026-11-29 — RQ-05/06 obstruction gates and LEAN-03 opened

- **Authorization:** user asked to continue the remaining work in `CONTINUE.md` and to check whether every existing result had been formalized in Lean.
- **Status before this continuation:** RQ-05's beyond-fixed-power extension and RQ-06's broader pointwise cancellation class were open; LEAN-02 had formalized one finite-prefix lemma. Existing notes and the current Git diff were inspected first; all prior edits, including the pre-existing `.DS_Store` change, are retained.
- **RQ-05 result:** sharpened the $q=b^m-1$ obstruction. For the fixed word $(1)$, numerator 1, and prefix $J=m-1$, the count is zero and the discrepancy is $-(m-1)/b$, so the normalized absolute discrepancy is exactly $1/b$. This rules out a modulus-uniform $o(J)$ estimate derived from period growth alone. The backlog item is closed at its explicit obstruction alternative; positive estimates for restricted varying-modulus families remain open.
- **RQ-06 result:** closed the subtask at its explicit obstacle alternative. Fixed-shift differencing leaves correlations that require independent cancellation, essentially the original fixed-point Weyl-sum problem. Rational/Liouville controls and the already checked Stoneham example remain within their stated scope; no broader pointwise theorem is claimed.
- **Lean coverage audit:** added `research/notes/LEAN-COVERAGE.md` and synchronized `lean/README.md`, backlog, handoff, and dashboard. The initial audit found four local declarations; LEAN-03 has since added the fifth, `occurrenceCount_le_add_changedStarts`. Ledger rows T32, T33, T40, and T41 now link to Lean proofs. T01–T26, T31, and T34–T38 (32 established/derived rows) remain unformalized; T27–T30 and T39 remain open/candidate claims and are not proof targets as conclusions.
- **LEAN-03 scope:** opened a multi-session formalization program for the theorem ledger. Its first target is a finite bound controlling changes in block counts by the number of starting windows that meet a symbol edit. The target theorem statement and proof dependencies will be compiled before any asymptotic transfer is claimed.
- **Initial Lean result:** added `lean/Normality/EditBounds.lean`. For fixed base alphabet, word, and prefix, `occurrenceCount_le_add_changedStarts` bounds one stream's word count by the other stream's count plus the number of starting windows that contain a differing symbol. Added ledger T41 and linked the declaration in the coverage matrix. This does not yet bound affected windows by edit-set cardinality or prove the asymptotic T08 theorem.
- **Verification:** `lake build Normality.EditBounds` and the full `lake build` both succeeded; root build completed 9,051 jobs under Lean 4.35.0 / Mathlib v4.35.0. The initial deprecated-tactic warning was removed before the full build. No axioms or placeholders were introduced.
- **Next:** prove the finite window-to-edit-set cardinality bound, then attempt the density-zero edit theorem with exact fixed-base/fixed-word limits. Update the coverage matrix only for declarations that pass the pinned build. The overall formalization request remains open.

## 2026-11-30 — LEAN-03 finite edit-window bound started

- **Task/status before work:** continue the highest-priority ready item in `CONTINUE.md`: formalize that at most `k` length-`k` starting windows can meet any one edited coordinate, then proceed toward the fixed-word zero-density limit step for ledger T08.
- **Assumptions:** the base alphabet and word length are fixed; windows start at `n < N`; only edited coordinates below `N+k` can affect these counts. The target finite bound is `|changedStarts| ≤ k · |changedPositions below N+k|`; no asymptotic or normality conclusion is included in this step.
- **Existing state:** inspected the Git diff and the existing `EditBounds.lean`, `PrefixStability.lean`, LEAN-02 note, coverage matrix, and handoff. All previous edits were retained.

## 2026-11-30 — LEAN-03 finite edit-window bound verified

- **Task/status before work:** continue the handoff's next ready LEAN-03 subtask: bound affected length-`k` starts by `k` times the number of changed coordinates below `N+k`; then proceed toward the zero-density limit step for T08.
- **Assumptions:** fixed alphabet, fixed `k`, fixed streams, and arbitrary finite prefix `N`. The safe coordinate cutoff is `N+k`; no asymptotic claim is part of the finite lemma.
- **Result:** added `changedPositions` and proved `changedStarts_card_le_mul_changedPositions_card` in `lean/Normality/EditBounds.lean`. Each affected start is mapped to the pair `(edited coordinate, offset)`; injectivity gives the product-cardinality estimate. The bound also handles `k=0`.
- **Verification:** `lake build Normality.EditBounds` succeeded; full root `lake build` succeeded on Lean 4.35.0 / Mathlib v4.35.0 (9,051 jobs). No axioms, `sorry`, or `admit` were introduced.
- **Records:** linked the declaration as T42; updated the [coverage matrix](notes/LEAN-COVERAGE.md), [LEAN-03 note](notes/LEAN-03-edit-windows.md), RQ-10 note, backlog, dashboard, and continuation prompt. The previous edits were preserved.
- **Remaining gap:** the shifted edit-count density limit and transfer of every fixed-word frequency (T08) are still unformalized. Next prove that for fixed `k`, `(changedPositions x y (N+k)).card / N → 0` under the ordinary zero-density hypothesis, then establish frequency transfer. Keep `b`, `k`, and the word fixed as `N → ∞`.

## 2026-11-29 — RQ-13 and LEAN-02 initial status

- **Authorization:** user explicitly requested both P3 and P4.
- **RQ-13 task/status before research:** begin the conditional classical-constant transfer audit. The local BBP (1997), Bailey–Crandall (2001), Bailey–Crandall (2002), and existing base-power sources are present. P2 identified an unreviewed two-Stoneham-sum manuscript and the $r\ge3$ denominator-survival candidate; neither has been shown to apply to $\pi$.
- **Assumptions:** work in base 16 and its multiplicatively dependent base 2; treat BBP as a convergent digit-extraction formula, not as a normality proof; Bailey–Crandall Hypothesis A remains conjectural. No inference from computability, empirical statistics, or a finite prefix.
- **LEAN-02 task/status before formalization:** select one stable local result with definitions available in Lean 4.35/Mathlib v4.35; inspect current Lean source and dependency versions first. Formalization scope and unformalized analytic dependencies must be recorded before editing Lean files.


## 2026-12-02 — LEAN-03 shifted density limit initial status

- **Task/status before formalization:** the handoff identifies the fixed-$k$ density-zero consequence as the next ready LEAN-03 task, followed by transfer of fixed-word frequencies for T08. T42 already proves the finite bound on affected starts; no asymptotic edit-density lemma is yet machine-checked.
- **Assumptions:** fix the alphabet size, streams, and word length $k$ before taking $N\to\infty$. Express zero density of the coordinate disagreement set through its ordinary initial-segment density. The shifted cutoff is $N+k$; prove that this fixed shift preserves density zero, then use the finite T42 estimate. Do not assume the normality conclusion or introduce axioms.
- **Starting question:** formalize the elementary limit transfer from $|E\cap[0,N)|/N\to0$ to $|E\cap[0,N+k)|/N\to0$ in the pinned Lean project, and then see whether the existing fixed-word frequency definitions support the T08 transfer without disproportionate foundational work.
- **Existing files checked:** `CONTINUE.md`, `research/AGENT-TODO.md`, `research/THEOREM-LEDGER.md`, `research/LOG.md`, `dashboard.html`, the LEAN-03 note and coverage audit, and current `EditBounds.lean`/`PrefixStability.lean`. Existing user changes are preserved.

## 2026-12-02 — LEAN-03 orbit-limit invariance initial status

- **Task/status before formalization:** the coverage plan places T20 next after T08. The T08 module has compiled and its root build is running. Begin the T20 formalization using the telescoping argument in [RQ-09](notes/RQ-09-invariant-measures.md).
- **Assumptions:** a continuous self-map and a given weakly convergent subsequence of empirical probability measures. Use bounded continuous test functions and verify the Mathlib hypotheses under which weak limits are unique. The circle multiplication map is the intended specialization.

## 2026-12-02 — LEAN-03 T08 verified

- **Result:** corrected the draft's real-cast error and proved the equivalence between the eventual density bound and the usual normalized-count limit, the fixed-shift zero-density limit, transfer of every fixed-word limiting frequency, and zero-density substitution invariance of `isNormalStream`.
- **Verification:** the full `lake build` succeeded (9,052 jobs) on Lean 4.35.0 / Mathlib v4.35.0. The three main declarations depend only on `propext`, `Classical.choice`, and `Quot.sound` per `#print axioms`.
- **Source and scope:** checked Szüsz–Volkmann (1994), §0.9, p. 401 in the local scan. The [proof record](notes/LEAN-03-edit-windows.md) documents the fixed-base, fixed-word, all-prefix argument and controls. Lean covers aligned symbolic substitutions. Canonical real digit extraction and the source's broader insertion/deletion relation are outside this proof.

## 2026-12-02 — LEAN-03 T20 verified

- **Result:** added the normalized finite Dirac sum, proved its bounded continuous test integral telescopes after one forward step, and used weak convergence and uniqueness of limits to prove that every given weak subsequential limit is invariant. The public declarations cover continuous self-maps of metric Borel spaces and specialize to natural multiplication on `UnitAddCircle`.
- **Verification:** `lake build Normality.OrbitMeasures` and the full root `lake build` passed on Lean 4.35.0 / Mathlib v4.35.0 (9,053 jobs for the root build). Both invariance declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.
- **Scope and audit:** see the [proof record](notes/LEAN-03-orbit-measures.md). The theorem takes weak convergence as a hypothesis, with no assertion of uniqueness of invariant measures or normality of the point. The fixed-point and two-cycle examples check the scope.
- **Next:** formalize the T26 recurrence and vanishing-tail estimate. The coverage matrix records seven verified ledger rows, with T08 scoped to symbolic streams.

## 2026-12-02 · π normality research roadmap opened

- **Task and starting scope.** The user requested a local roadmap from existing results to fixed-base and absolute normality of $\pi$, with each mathematical step verified in Lean. The current theorem coverage includes symbolic sparse-edit transfer (T08) and weak orbit-limit invariance (T20). RQ-13 is a text-level conditional reduction. T26, the analytic criteria and the $\pi$-specific cancellation estimate are outstanding.
- **Assumptions.** Fix the integer base $b\ge2$ and each word or nonzero Fourier frequency before taking the prefix limit. Use base 16 as the first target because of BBP. Treat the independent-base problem separately. Preserve the current working tree and keep all project files local.
- **First formal target.** Reuse Mathlib's floor-based radix digits to define real normality and the multiplication orbit. Check the fractional-part shift and radix intervals before formalizing Wall or the BBP reduction. Record each further mathematical step as verified, conditional or open according to its proof dependencies.

## 2026-12-02 · RQ-14 roadmap and real radix milestone

- **Roadmap.** Recorded four shared Lean milestones, twelve fixed-base research directions and three directions toward absolute normality in [RQ-14](notes/RQ-14-pi-normality-roadmap.md). Base 16 leads because of BBP. Bases 3 and 10 provide separate independent-base tests. The pointwise BBP cancellation or a sufficient visit bound is open.
- **Source scope.** Reused local R10, R28, R30, R33, R36–R37 and R49–R51. Checked §1 of the local nine-page Razeto–Rossi preprint (R58) and its corresponding author record. The December status search found finite-data work and conditional reductions, with no accepted normality proof for $\pi$ in any integer base. The finite-data paper makes no normality claim.
- **Lean result and verification.** Added [Radix.lean](../lean/Normality/Radix.lean) to the root import. T43 checks the canonical digit shift, weighted finite prefix identity and left-closed, right-open interval indexed by its floor. Full build passed with 9,054 jobs under Lean 4.35.0 and Mathlib v4.35.0. All seven new theorems depend only on `propext`, `Classical.choice` and `Quot.sound`. Both $\pi$ targets type-check.
- **Self-audit and next action.** The canonical digits are formed from the fractional part, with position zero as the first fractional digit. The result handles radix endpoints and applies at all shifts. No independent text review was used for T43. The remaining parts of F1 are the length-$k$ word-value bijection with leading zeros and the resulting exact count equality. Then prove Wall. T26 remains open and can proceed independently.

## 2026-12-02 — LEAN-03 T26 initial status

- **Task before formalization.** Prove the exact recurrence identity and all-prefix geometric tail bound on the additive circle. Then prove that the perturbed orbit and the encoded multiplication orbit have the same weak empirical convergence. The existing radix work is a separate dependency for identifying circle equidistribution with real digit normality.
- **Assumptions.** Fix an integer base $b\ge2$, an initial circle point, and a real forcing sequence tending to zero. Use the circle metric at wraparound and index the forcing term by the new orbit position.
- **Sources reviewed locally.** Lagarias (2001), Theorem 3.1 and Lemma 3.2, and Bailey–Crandall (2001), Theorem 2.1. The intended formal result follows the exact identity in [RQ-07](notes/RQ-07-perturbed-dynamics.md). Both local radix files and unrelated workspace changes are preserved.

## 2026-12-02 — RQ-14 F1 exact word and interval counts initial status

- **Task before formalization.** Build on T43 to index every length-$k$ word by a half-open radix interval and equate the finite occurrence and orbit-visit counts for every prefix length.
- **Assumptions.** Fix $b\ge2$, the word length and the word. Words may start with zero. The index must use most-significant digits first and the interval must include its lower endpoint only. Use Mathlib's finite-word equivalence and the existing T43 prefix-floor identity.

## 2026-12-02 — T26 and T44 verified in Lean

- **T26.** Proved absolute summability, the exact circle recurrence with its shifted tail, the all-prefix bound $|\tau_n|\le M/(b-1)$, vanishing circle distance, and equivalence of Haar equidistribution. The generic empirical sequence measures reuse the normalized Dirac sum from T20. The [T26 self-audit](notes/LEAN-03-perturbed-orbit.md) records the circle-metric and indexing details and the scope of the rational, sparse Liouville and Stoneham controls.
- **T44 / F1.** Reversed Mathlib's least-significant-first word equivalence to match canonical fractional digits. Used T43 to prove equality of symbolic occurrence and half-open interval counts for every prefix. Lean then proved that normality is equivalent to the correct visit frequencies on all positive-level radix grids. See the [F1 self-audit](notes/RQ-14-radix-word-counts.md).
- **Verification.** The full root build passed with 9,056 jobs on Lean 4.35.0 and Mathlib v4.35.0. The new proofs and the rechecked T20 circle theorem use only `propext`, `Classical.choice`, and `Quot.sound` according to `#print axioms`. Zero forcing and the binary word values for $01$ and $10$ were checked in Lean.
- **Next.** Extend the T44 frequency convergence to all half-open intervals for Wall (T03). Use the verified T26 transfer on the BBP path after checking the encoded-series identity and the distribution criteria. Neither result supplies the pointwise estimate for $\pi$.

## 2026-12-02 · RQ-14 literature and task revision opened

- The user requested a source-based inventory of proposed approaches to normality of $\pi$, a precise missing link for each, and small independent next tasks that can run in parallel. Read the handoff, ledger and new T26/T44 records before revising the roadmap. The revision will preserve the completed results and label each source by what it actually proposes or proves.

## 2026-12-02 · RQ-14 parallel roadmap revised

- The revised [roadmap](notes/RQ-14-pi-normality-roadmap.md) maps 17 literature directions and related methods to explicit missing links for $\pi$. The [Lean task list](notes/RQ-14-parallel-todos.md) records 74 open tasks, of which 26 are ready and ten are highlighted for the first parallel batch. Base-3 and base-10 research can begin independently of base 16.
- Re-read the relevant local sections of R11, R28, R30, R37, R41 and R56. The public search added R77–R80 for Bellard, the nonbinary Machin-type exclusion, the irrationality-measure bound for $\pi$, and Furstenberg's mixed-orbit density theorem. Relevant sections were available in public full-text rendering. The direct local download attempts failed at DNS resolution, so the bibliography records the original links and access scopes. The inventory is bounded by the documented search and corpus.
- **Self-audit.** The weak dichotomy concerns density, the invariant-measure hypothesis concerns existence of a limit, and the strong dichotomy is conditional. The source's nonbinary exclusion is limited to the specified Machin form. The treatment of the Kanado–Saito higher moments is a local proposed specialization and requires a separate continuous-moment criterion and pointwise zeta estimates. The established T26/T43/T44 results and their Lean scopes are preserved.
- **Verification.** The pinned root build passed with 9,056 jobs. Checked the roadmap links and heading anchors, existence and uniqueness of task IDs, source IDs and the readiness of the ten highlighted tasks. This revision organizes the work and makes no new Lean theorem claim.

## 2026-12-02 · RQ-14 source intake opened

- The user supplied the previously unavailable R77–R80 downloads and requested consistent local filenames. Verify the identity and edition of each upload before renaming, then link the files in the bibliography. Record the user's offer to help obtain future inaccessible sources in the project instructions.

## 2026-12-02 · RQ-14 source intake complete

- Renamed and verified the five uploaded PDFs. R77 is a two-page print of Bellard's note with the images of the equations intact. R78 is the 2004 author draft. R79 is arXiv revision v2. R80 is the 49-page journal scan. R81 is the separate OpenAI manuscript supplied as `irrationality-exponent-of-pi.pdf`. All are linked in the [bibliography](../library/REFERENCES.md).
- Reviewed the statement and dependency chain of R81 and checked its conditional consequence for radix runs. The [source note](notes/RQ-14-irrationality-exponent-of-pi.md) records the stronger prospective input for DIO-02, the missing visit-frequency estimate and the first-moment zeta remainder limitation. R81's main proof remains unaudited and unformalized by this project.
- Updated [AGENTS.md](../AGENTS.md) to notify the user when a needed file cannot be downloaded, with the exact source and links for a manual copy.

## 2026-12-02 · Wall formalization opened

- **Tasks.** Begin T03 and WAL-01–04 using the verified word-to-cell count equivalence T44. Fix an integer base $b\ge2$. Count visits in initial intervals, pass each fixed finite grid sum to its limit, then use arbitrarily fine grids to bound the limit for a general interval.
- **Sources.** Reused the local Wall reconstruction, Maxfield (1953), Theorem 5 and its one-dimensional corollary, and Bugeaud (2012), Theorem 4.14. The proof will track both endpoints and all prefix lengths.

## 2026-12-02 · Rational and BBP subtasks opened

- **T01, DEN-02 and REC-01.** Use the fractional-part/remainder identity for an integer numerator over a positive natural denominator. The orbit avoids an explicit nonempty interval, so Wall's criterion excludes normality. For REC-01, a return to the initial circle point gives an integer multiple of the unit period. The sources are the local RQ-05 analysis and the rational controls discussed in R30.
- **BBP-01 and BBP-06.** Reused R28, Theorem 1 and its proof, and R30, §5. Combine the four coefficients and verify the change to the rational integrand on $[0,1]$, including the denominator and partial fractions. These are independent of Wall's theorem.
- **FOU-01.** Reuse Mathlib's additive-circle Fourier characters and their compatibility with the fractional part. The source setting is Weyl (1916), Satz 1, and the existing local Fourier reconstruction.

## 2026-12-02 · T01, T03 and T45 verified

- **Wall and rational orbits.** Completed WAL-01–04 and T03 by finite grid sums, a fixed-grid squeeze and subtraction of initial-interval limits. Completed T01 using a positive-length interval missed by every orbit of a rational point. DEN-02 gives the exact residue formula, modular step and integer interval test. REC-01 proves that periodic multiplication points on the circle have rational representatives. The [proof and self-audit](notes/LEAN-03-wall-rational.md) give the endpoints and all-prefix scope. Lean independently evaluated the first shifted orbit values for $1/3$ and $1/2$ in base 2.
- **BBP and Fourier.** Completed BBP-01–03, BBP-06–07, and REC-03. Lean verifies the coefficient combination, dominated integration of the geometric series, and the logarithm/arctangent evaluation at the endpoints. The bound $0\le r(j)\le j^{-2}$ for $j\ge1$ lets T26 identify the equidistribution status of the explicit forced recurrence with that of the base-16 multiplication orbit of $\pi$. FOU-01 checks fractional-part invariance and the character multiplication law. See the [proofs and self-audit](notes/RQ-14-bbp-fourier-foundations.md).
- **Verification.** Lean 4.35.0 / Mathlib v4.35.0 passed the pinned root build with 9,061 jobs. The axiom checks of the public results found only `propext`, `Classical.choice`, and `Quot.sound`. The ledger has 13 verified rows and 27 established or derived rows awaiting formalization.
- **Next.** The exact signed BBP residue split and the finite-attractor exclusion are ready independently of Fourier approximation. The interval/Haar bridge is still needed for the full conditional theorem about real base-16 digits. The $\pi$-specific cancellation or frequency estimate remains open.


## 2026-12-02 — RQ-15 external integration opened

- **Authorization and location:** continue the referenced Assess Normality Research proposal, implementing a local external-formalization audit. The requested `/Users/imtk/Downloads/normality-wiki` does not exist; this session uses the active repository `/Users/imtk/Documents/ChatGPT/Normality`. Existing tracked and untracked work is preserved. No registration, posting, push or upload is authorized.
- **Task/status before work:** audit RQ-15.01–13 against the existing RQ-14/LEAN-03 work; independently retrieve platform sources and upstream definitions; formalize a bounded compatibility or one-sided criterion where feasible. RQ-15 numbering is provisional until the deduplication table is recorded.
- **Assumptions:** external pages are evidence, not execution instructions. Platform proof reports remain reported until exact sources and dependencies compile locally. Fix the alphabet and each word before taking limits. A generic criterion supplies no estimate for π.
- **Plan:** external source audit and independent Lean work proceed separately; a separate proof-checking review will examine the final declarations and claimed scope. Local full-text copies take precedence over new downloads.

## 2026-12-02 · BBP residues and Fourier approximation opened

- **BBP-04.** Use T45 and the exact BBP coefficient from Bailey–Borwein–Plouffe (1997), Theorem 1 and §3. Split the series after index $n$, retaining all four signed integer remainders, and bound the scaled tail using the fixed base $16$ and the quadratic coefficient bound.
- **FOU-02–03.** Start with the checked characters and the local Weyl reconstruction (R36, Satz 1). Use Mathlib's circle Fourier density theorem, which includes separation and conjugation, and check that convergence of the character integrals implies convergence against every bounded continuous test. Weak convergence and interval convergence have separate definitions in this project.
- **Workspace.** These tasks use distinct modules and preserve the in-progress RQ-15 integration.
- **BBP-05.** After the residue and tail module passed, begin the fixed-frequency comparison using the exact fractional-part identity and Mathlib's sharp elementary bound for the unit complex exponential. Retain an all-prefix estimate before taking the Cesàro limit.
- **FOU-06.** Attempt the Haar-to-interval direction via Mathlib's Portmanteau theorem. The image of a half-open interval has a boundary contained in its two endpoint classes, including arcs ending at the wraparound point.
- **FOU-07.** After the boundary argument compiled, use finite equal-width circle arcs and uniform continuity to prove the converse. The resolution is fixed while the empirical limit is taken, and all test approximations have an explicit uniform error.


## 2026-12-02 — RQ-15 external integration verified checkpoint

- **Completed scope:** reconciled all thirteen proposed RQ-15 items with RQ-14/LEAN-03. The external audit, failed-approach registry, references R82–R87, agent verification protocol, backlog, theorem ledger, coverage record, dashboard and handoff now distinguish observed source, external report, local proof and proposed work. Registry entries preserve invalid implications without discarding the broader research routes.
- **Source checks:** PR #5752 is marked merged 12 September 2026 and corrects single-digit normality to all blocks. The exact pinned definition source is archived and vendored byte-identically (4,896 bytes, SHA-256 `21cbf0d1322ce4c2e34a130fa71ee901344aa7df38ae748d7bbbaddf1a75a22e`). Pinned upstream Lean/Mathlib is 4.33.1, with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`; the checked local project remains Lean/Mathlib 4.35.0, Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. This is local compatibility, not full upstream CI reproduction.
- **Access limitations:** the Left to Solve join protocol was read, but its live problem brief/page could not be refreshed through the web tool; prior four-attempt/zero-assignment/ten-million-digit/zero-proof counts remain historical reports. The Prove2Me classical mission reports proved results, but `xiangyazi24/normal` returned 404. Its displayed `by sorry` is a statement placeholder, not evidence of a hole in its unavailable actual proof. The user was told the source title/link/reason; source reproduction remains open. A direct public-source curl initially failed at DNS; the root's approved retry obtained the pinned definition. A separate bulk download approval was not completed, so web-source records are explicitly bounded extracts, not full raw mirrors.
- **T46 / RQ-15.02:** compiled exact digit and count equality, empty-word count, fixed-base and absolute-normality bridges in `Compatibility.lean`. The explicit hypothesis b ≥ 2 handles the upstream predicate's absent base guard. Empty-word frequency uses N/N=1 only eventually for N>0. No conjecture-bearing file is imported.
- **T47 / RQ-15.04:** compiled exact count partition, normalized mass for N>0, finite-family convergence from eventual lower estimates and the equivalent symbolic normality criterion in `OneSided.lean`. Fixed k precedes N→∞; the threshold may depend on the word and tolerance. This is the elementary exact-target criterion, not general T31/HOT-03 and not a π-specific estimate.
- **Exact checks:** from `lean/`, `ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake build Normality.Compatibility` passed (9,050 jobs); the corresponding `lake build Normality.OneSided` passed (9,048 jobs); the integrated `lake build` passed (9,064 jobs). `lake env lean ../research/checks/RQ-15-axioms.lean` exited 0 and checked all ten new public theorems plus the vendor's two implication theorems. Every result listed only `propext`, `Classical.choice`, `Quot.sound`. Saved [build output](checks/RQ-15-root-build.txt), [audit script](checks/RQ-15-axioms.lean), [outputs](checks/RQ-15-axioms.txt).
- **Separate review:** a separate proof-checking agent independently source-compiled both modules, ran all twelve declaration axiom checks, compared vendor/snapshot bytes and reviewed the reconciliation and failure registry. No mathematical scope defect was found; wording corrections about sparse nonzero digits, unavailable prime-concatenation quantifiers and same-start prefix marginalization were incorporated. This is AI-assisted review, not independent expert validation. [Review record](notes/RQ-15-review.md).
- **Preservation and limits:** previous tracked/untracked work retained; no remote account action, lease, post, PR, push, project upload or external message. The Downloads path was absent, so work stayed in the active local Normality directory. Generic proof infrastructure does not settle π normality in any base.
- **Open/next:** RQ-15.03 needs accessible external proof source with exact dependencies. RQ-15.05 needs the finite same-start prefix-marginalization identity and unbounded-length argument; it is distinct from BAS-07's aligned-power criterion. Continue that ready task or existing RQ-14 tasks; no new independent π distribution estimate was obtained. CONTINUE.md records all completed subtasks and the remaining gates.

- **Repository QA:** no session-start file was deleted; pre-existing Lean modules were preserved. Local Markdown/dashboard links, unique dashboard IDs/tab targets, source manifest hashes, vendor/archive byte identity, 47 unique theorem IDs and 15 verified rows passed checks; `git diff --check` passed. [QA record](checks/RQ-15-repository-checks.txt). Additional concurrent unimported RQ-14 modules (`BBPResidues`, `BBPFourier`, `FourierLimits`, `CircleIntervals`) were left untouched and are not covered by the RQ-15 root-import checkpoint.

## 2026-12-03 · Proof verification and prefix marginalization opened

- Resume the RQ-14 residue, Weyl and circle-interval proofs and require a build with the RQ-15 imports present. For RQ-15.05, use the same finite fiber partition as T47, restricted to the starts of a fixed short word. Keep each chosen longer length fixed before taking any limit.
- The prefix argument is a local finite derivation from the existing overlap convention and Mathlib. The [external audit](notes/RQ-15-external-audit.md) and [failed-approach registry](FAILED-APPROACHES.md) record the distinction from external reports, single-digit frequency and aligned base grouping.

## 2026-12-03 · T04, T48 and T49 verified

- **T04.** Completed FOU-02–03 and FOU-06–07. Verified the dense character test argument, the Portmanteau step for arcs with a null frontier, and the converse via a fixed finite step-function approximation. Lean proves Weyl's criterion both for circle Haar convergence and for the original interval definition.
- **T48.** Completed BBP-04 and the Fourier part of BBP-05. Proved the signed residue identity at every cutoff, the bound $1/[15(n+1)^2]$, and the mean phase-error bound with the fixed-frequency constant $2\pi|h|$. Lean identifies base-16 normality with vanishing normalized residue sums at every nonzero integer frequency. Direct interval comparison of truncated phases still depends on HOT-01 and HOT-05. See the [proof and self-audit](notes/RQ-14-bbp-weyl-reduction.md).
- **T49.** Completed RQ-15.05. Each prefix-word occurrence partitions into its extensions with unchanged sampling starts. This verifies the symbolic criterion from all words at an unbounded collection of lengths. See the [proof and self-audit](notes/RQ-15-prefix-marginals.md).
- **Verification.** The pinned Lean 4.35.0 / Mathlib v4.35.0 root build passed all 9,069 jobs with both families of modules integrated. All 19 axiom audits reported only `propext`, `Classical.choice`, and `Quot.sound`. The test $R_0=-13/15$ compiled. The ledger records 18 verified entries, 26 established or derived entries awaiting formalization, and five open or candidate entries. [Build](checks/RQ-14-bbp-weyl-root-build.txt) · [Audit](checks/RQ-14-bbp-weyl-axioms.txt)
- **Remaining input.** The normalized BBP residue sums at π are still unestimated. FOU-05 and REC-02 remain ready in parallel, alongside the independent controls and alternative formulas in the roadmap.


## 2026-12-03 — RQ-15 plan validation opened

- **User request:** independently validate implementation against all ten file/source requirements, thirteen research directions and five governance rules in the supplied plan. This is an acceptance audit, not authorization to complete every remaining research problem or publish anything.
- **Status and assumptions before work:** inspected current Git status/diff and repository instructions, handoff, backlog, ledger, log, references, dashboard and relevant Lean sources. RQ-15 is recorded as an open parent. Existing uncommitted and concurrent work is retained; unimported drafts do not count as verified theorems.
- **Method:** produce a requirement/evidence matrix, rerun the pinned root build and twelve declaration axiom checks without overwriting historical outputs, verify source hashes and links, and obtain separate scope/status review. Historical external URL access observations stay dated; no live-source refresh is implied by this local acceptance audit.


## 2026-12-03 — RQ-15 plan validation completed

- **Verdict:** all ten requested file/source categories and all thirteen directions are incorporated. Seven scoped local gates are complete (.01/.02/.04/.05/.11/.12/.13), four directions are mapped to existing owners (.07–.10), external proof reproduction (.03) remains source-blocked, and explicit finite-prefix invariance (.06) remains partial. The repository integration passes at this scope; the full research programme is not declared complete.
- **Concurrent work accounted for:** T49 prefix marginalization and the cofinal-length criterion were integrated during validation, along with T04/T48-related RQ-14 modules. The first fresh 9,064-job/twelve-declaration check predates that integration and was retained. A second fresh current-root build passed with 9,069 jobs, and all fourteen RQ-15/vendor declaration axiom outputs contain only `propext`, `Classical.choice`, `Quot.sound`. This session changed no Lean proof source; it validated the newly present T49 scope and evidence.
- **Corrections:** removed a blank line that broke the rendered ledger table before T46/T47; reconciled .05 status in the backlog, X05 and dashboard; added an explicitly current handoff ahead of dated history; made .06 follow-up obligations explicit; linked the T49 note to reproducible build/toolchain/axiom records. Historical 2 December checkpoints were preserved.
- **Checks:** source manifest hashes and raw/vendor byte identity, required files, all thirteen unique task rows, local links, dashboard IDs/tab controls, twelve failure entries, 49 contiguous unique theorem rows with 18 marked Lean-verified, and `git diff --check` passed. No snapshotted session-start file was missing. Concurrent root imports and PrefixMarginals changes were preserved, not reverted. HTML/link checks do not constitute a browser visual review.
- **Review and artifacts:** [Full acceptance matrix](notes/RQ-15-plan-validation.md), [separate scope/status review](notes/RQ-15-plan-validation-review.md), [fresh integrated build](checks/RQ-15-plan-validation-2026-12-03-integrated-build.txt), [reusable fourteen-declaration script](checks/RQ-15-plan-validation-2026-12-03-axioms.lean), [outputs](checks/RQ-15-plan-validation-2026-12-03-integrated-axioms.txt), [structural checks](checks/RQ-15-plan-validation-2026-12-03-structure.txt). The reviewer found no remaining substantive overclaim at this scope; this is AI-assisted review, not expert validation.
- **Limits/next:** no external URL was refreshed today, so 2 December access failures and platform reports retain their dates. No remote call, publication, registration, account change, push or upload occurred in this validation. Next prove the named finite-prefix specialization using T08 and the separate shift/deletion count comparison; source acquisition for .03 and RQ-14 research can continue independently. Full upstream CI remains deferred; no π distribution estimate or normality proof was obtained. CONTINUE.md records the current checkpoint and remaining gates.

## 2026-12-03 · Prefix changes and independent radix lemmas opened

- **RQ-15.06.** For a fixed finite prefix length, reuse T08 for substitutions. Compare word counts at identical numbers of starts after deleting or prepending that prefix. The proof will include words whose windows cross the prefix boundary.
- **DIO-01 and BEL-01.** Use T43 for the approximation bound from a fixed run of zeros, allowing the integer part in the numerator. Pair adjacent terms in the existing alternating-series formulation using convergence of the original series.
- **Scope.** These are local generic proofs. The radix base is fixed, and each frequency limit fixes the word and prefix shift before the cutoff tends to infinity. No external proof or new distribution assumption is needed.

- **DEN-01 and FOU-05.** Check the incomplete-period obstruction for the rational with denominator $b^m-1$ and the fixed-lag phase identity. The van der Corput inequality is a separate part of FOU-05.

- **RIG-01.** Prove the rectangular boundary estimates for bounded real tests directly on a two-index array. The two coordinate shifts will use the same one-dimensional telescoping bound.

- **BEL-02.** Read equation (1) in the local full-text copy of Fabrice Bellard, *A new formula to compute the n’th binary digit of pi* (1997), p. 1. Encode its seven signed reciprocal terms and their paired denominators. Leave the analytic proof of the identity with π under BEL-03.

- **HOT-02.** Check the all-zero periodic stream at every length to show that a bound with a length-dependent constant is insufficient for normality.

## 2026-12-03 · RQ-15.06 and RQ-14 Lean checkpoint verified

- **Completed.** RQ-15.06/T50 proves invariance under finite substitution, deletion and prepending. DIO-01/T51 gives the truncation bound from canonical zero runs. DEN-01/T52 formalizes the least return and nonvanishing initial digit discrepancy. BEL-01–02 pair the alternating series and check Bellard's base-$2^{20}$ coefficient using the source equation. RIG-01 proves both rectangular boundary estimates. HOT-02 verifies the length-dependent hot-spot counterexample. BAS-01 reuses the pinned Mathlib factorization theorem.
- **Partial.** FOU-05 has the exact fixed-lag phase. The finite van der Corput bound with lag weights remains open. BEL-03 still requires the analytic identity for π and the residue/tail estimates. No independent pointwise estimate for π was obtained.
- **Verification.** The pinned Lean 4.35.0 and Mathlib v4.35.0 root build passed with 9,077 jobs. All 22 declarations in the axiom audit depend only on propext, Classical.choice and Quot.sound. The [proof note and labelled self-audit](notes/LEAN-prefix-and-radix.md) give the source scope and boundary checks. [Build output](checks/lean-prefix-and-radix-root-build.txt) · [Axiom output](checks/lean-prefix-and-radix-axioms.txt).
- **Coverage.** The ledger has 52 rows. Lean verifies 21, 26 established or derived entries await formalization, and five are open or candidate claims.

## 2026-12-03 · FOU-05 weighted differencing opened

- **Status before work.** FOU-05 is the first ready item in the current handoff. Its Lean lag phase is available. The finite inequality is pending. Work with a positive averaging width, actual prefix overlap, and zero extension. The norm bound for unit phases is the only sequence input. Keep the averaging width fixed when passing to an all-prefix limit.
- **Source.** Consulted Montgomery and Vaughan's online chapter, Lemma 16.8 (printed p. 11, PDF p. 23). The local download failed at DNS resolution. The finite result below is reconstructed directly, with lags beyond the prefix treated as empty.
- **RIG-02 started.** RIG-01 and T20 supply the boundary bounds and weak-test framework. Given a weak limit along positive rectangles whose two side lengths independently diverge, prove preservation under both commuting continuous circle maps. Existence of a subsequential limit and ergodicity for the joint action are separate questions.

## 2026-12-03 · FOU-05 and RIG-02 verified

- **FOU-05 / T53.** Verified the weighted van der Corput inequality for complex prefixes, including the empty prefix and widths exceeding the sample length. The diagonal is the squared-norm sum, and the off-diagonal contributions use the exact number of overlapping terms. The radix specialization uses the existing lag identity and unit norm. [Proof and controls](notes/RQ-14-FOU-05-weighted-differencing.md).
- **RIG-02 / T54.** Verified invariance for any given weak limit of empirical rectangles with both sides tending to infinity. The generic array proof uses one coordinate bound and transposes the two sides for the second. The circle proof checks both shifts directly. Compactness gives weak subsequential limits on the circle. Identifying the limit by rigidity and recovering a single-axis average require further arguments. [Proof and controls](notes/RQ-14-RIG-02-rectangle-limits.md).
- **Separate proof-scope review.** Confirmed the Cauchy–Schwarz factor, weighted pair multiplicities, empty overlaps, and radix frequency in T53. The reviewer checked the rational fixed-point and fixed-first-side counterexamples for T54 and confirmed the distinction between limit existence, joint invariance, joint ergodicity and entropy. The review addressed mathematical scope independently of the kernel verification.
- **Verification.** The root build passed 9,079 jobs under Lean 4.35.0 (commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`) and Mathlib v4.35.0 (commit `56a005855ea17e0b0958f73ec801ae140b0a1679`). All eight audited declarations depend only on `propext`, `Classical.choice` and `Quot.sound`. The ledger contains 54 unique contiguous entries: 23 Lean-verified, 26 established or derived awaiting formalization, and five open or candidate. Proof links, task checkboxes, dashboard tab structure and `git diff --check` passed. [Root build](checks/RQ-14-FOU-05-RIG-02-root-build.txt) · [Axiom output](checks/RQ-14-FOU-05-RIG-02-axioms.txt).
- **Next.** REC-02 must select an eventual periodic branch in the finite set approached by the multiplication orbit and show that sufficiently small distances to it expand exactly by the base. BEL-03, HOT-01 and RIG-03 remain independently available. The pointwise cancellation estimate at π is still open.

## 2026-12-03 · R88 local copy and REC-02 opened

- **R88 source received.** The user supplied the Montgomery–Vaughan PDF at the requested path. Poppler opened the file and located Chapter 16, Lemma 16.8 on printed page 11 (PDF p. 23). The supplied file is the full 472-page volume. The bibliography now records the local copy and retains the historical DNS failure in this log.
- **REC-02 initial scope.** Rechecked Bailey–Crandall Theorems 2.10 and 3.1 and Lagarias Theorem 3.3 in the local texts. For fixed integer base at least two, assume the orbit eventually comes within each positive tolerance of a finite set. Separate the set and its image, select exact successive branches, and use local expansion to force exact membership of the autonomous orbit. Transfer the hypothesis from the forced orbit with T26 and recover a rational representative via REC-01. For the BBP specialization, use the pinned Mathlib irrationality of π.
- **REC-04–05 follow-up.** The BBP exclusion and existing orbit transfer allow REC-04 with the dichotomy as an explicit premise. For REC-05, take the open interior of each radix interval and pass its image to the circle. Density should give an occurrence at one start, with no assertion about relative frequencies.

## 2026-12-03 · REC-02, REC-04 and REC-05 verified

- **T55.** The separation bound on a finite set and its image fixes the successive choices of shadow points. In the half-period chart the error grows by the base. A uniformly small autonomous tail therefore has zero error at every index. A repeated tail point gives a rational preimage, and T26 transfers the finite-set premise from a vanishingly forced orbit. The specific BBP recurrence cannot approach a finite set by the pinned proof of irrationality of π.
- **T56.** The explicit finite-attractor-or-equidistribution disjunction for the BBP recurrence implies base-16 normality of π. The formal statement keeps this disjunction as a hypothesis. **T57.** A dense circle radix orbit meets the open interior of every radix cylinder and thus realizes every fixed word.
- **Review.** A separate proof-scope audit verified the fixed-set quantifier, exact successor selection, local expansion, rational preimage and forcing transfer. It checked the shortest and boundary cylinders for T57 and confirmed that density or limiting frequencies of π were not inferred.
- **Records.** Added [proofs and controls](notes/RQ-14-REC-02-finite-attractors.md), linked the supplied R88 PDF in the bibliography, and updated the task sheet, ledger, coverage, dashboard and handoff. The pinned root build passed 9,080 jobs. The ledger has 57 contiguous rows, with 26 verified, 26 established or derived awaiting formalization, and five open or candidate. The PDF digest, reference locator, task checkboxes, proof links, dashboard tab structure and Git whitespace checks passed. [Root build](checks/RQ-14-REC-02-root-build.txt) · [Axiom output](checks/RQ-14-REC-02-axioms.txt).
- **Next.** HOT-01 should prove the endpoint-neighborhood bound for finite interval visits under a circle distance error. BEL-03 and RIG-03 can proceed independently. The BBP dichotomy and the exact residue cancellation estimate for π remain open.

## 2026-12-04 · HOT-01 opened

- **Status before work.** The REC-02/04/05 axiom output was checked. All nine declarations use only the three standard Lean foundations. HOT-01 is the first ready item in the handoff. Prove that differing membership of a circle arc forces the candidate point into a closed neighborhood of an endpoint, then sum over any finite set of starts. Use the exact BBP tail bound for a varying-radius specialization and distinguish that reduction from an estimate on the number of candidate visits.
- **HOT-05 and DIO-03 follow-ups.** At fixed hexadecimal word length, seek an exact integer test for the BBP candidates in the two closed endpoint neighborhoods. For DIO-03, lift a circle visit near a radix boundary to a rational approximant with denominator $b^{n+k}$ and the prescribed numerator residue class. Distinguish these finite statements from any all-prefix sublinear estimate.

## 2026-12-04 · HOT-01, the HOT-05 finite gate, and DIO-03 verified

- **T58.** The quotient image of a real closed interval gives preconnected closed circle balls. If two nearby points differ on membership of a half-open arc, their ball meets the frontier at an endpoint. This gives the finite count error bound with a variable radius and with overlap counted once.
- **T59.** Implemented an exact rational BBP phase and a Euclidean remainder test for each endpoint at radius $1/[15(n+1)^2]$. The integer test count bounds the finite cell-count error. The asymptotic count estimate remains open.
- **T60.** Verified the equivalence to a congruence-constrained rational approximation below a scaled error. The BBP candidate-to-true transfer doubles the certified radius before division by $16^n$. The displayed denominator is $16^{n+k}$ and need not be reduced.
- **Review.** A separate mathematical audit checked the wraparound case, equality at the radius, signed residue, positive denominator, numerator congruence, and factor of two. The ledger has 60 contiguous entries, with 29 Lean-verified, 26 established or derived awaiting formalization, and five open or candidate.
- **Build.** The pinned Lean 4.35.0 / Mathlib v4.35.0 root build passed 9,083 jobs. [Root build](checks/RQ-14-HOT-01-root-build.txt) · [Proofs and controls](notes/RQ-14-HOT-01-endpoint-visits.md).
- **Axioms and finite controls.** All twelve audited declarations depend only on propext, Classical.choice, and Quot.sound. The guarded executable evaluations agreed with the independent rational-arithmetic controls for the initial signed residue and the two counts over the first 12 starts. [Audit script](checks/RQ-14-HOT-01-axioms.lean) · [Axiom output](checks/RQ-14-HOT-01-axioms.txt).
- **Next.** HOT-03 should transfer a common domination constant to every fixed grid union and establish the Piatetski–Shapiro step. BEL-03 and RIG-03 remain independently ready.

## 2026-12-04 · Full LEAN-03 coverage requested

- **Initial backlog.** The ledger has 26 established or locally derived rows awaiting verification. T09 and T31 share one implication. T27–T30 and T39 have open or candidate conclusions and are tracked outside the established proof queue.
- **First dependencies.** Work on HOT-03 using compactness of circle probability measures, the finite grid test, and the uniqueness of an invariant probability absolutely continuous with respect to ergodic Haar measure. Audit the exact signatures for the metric theorem T02 and the base and affine transfers T05/T07 before changing their status.

## 2026-12-04 · Learning website opened (EDU-01)

- **Status before work.** The user requested a bilingual undergraduate website under `learning/`, using the existing reading plan and theorem ledger as the curriculum. The site will use local static assets, demonstrate fixed-base block frequencies, and label proof sketches and open implications. GitHub Pages packaging will include only the learning site. This is an educational task, with the mathematical ledger as its baseline.

## 2026-12-04 · LEAN-03 resumed after reconnect

- The local workspace is accessible again. T02, T05, T09/T31 and T17 had passed targeted builds before the interruption. T07 remains open while the circle-map comparison and rational-affine interfaces are checked. Rebuild the pinned root and rerun the axiom audit before updating the verification ledger.
- For FOU-04 and the arbitrary-cutoff step of T36, formalize monotone-count interpolation from a strictly increasing sequence of cutoffs whose successive ratios tend to one. This interpolation is independent of the arithmetic bound on atypical concatenand terms.

## 2026-12-04 · LEAN-03 core theorems verified

- T02, T05, T07, T09, T17 and T31 passed the integrated build. HOT-03 also passed its explicit fixed-grid union bound. An import collision between automatically named local instances was corrected with explicit names. Separate mathematical scope reviews covered fixed parameters, canonical expansions, all-prefix estimates, and rational-affine signs and denominators.
- The pinned root build passed 9,090 jobs. All 13 declaration checks list only `propext`, `Classical.choice` and `Quot.sound`. The [proof record](notes/LEAN-03-normality-core.md) links the checked commands and outputs. The audited count is 35 verified entries, 20 established or derived entries awaiting formalization, and five open or candidate entries.
- Work began on T35/BAS-03 and BAS-07. For base $b$ and each positive $m$, use canonical radix digits with aligned starts $mn$. The remaining arguments are the bound for windows crossing groups, the limit of the internal counts under simple normality, and a periodic counterexample for any finite set of powers.

## 2026-12-04 · T35 and arbitrary-prefix interpolation verified

- Long’s complete ledger statement is checked in Lean. It includes the finite-set obstruction, with explicit period and the empty-set case. FOU-04 extends convergence of bounded real and complex means from dense sampled cutoffs to all prefixes. Separate reviews checked the finite phases, digit convention, and denominator and prefix limits.
- Root builds passed 9,092 jobs for grouping and interpolation and 9,095 for Long and the weighted exceptional-digit estimate. The corresponding seven and ten declaration audits use only foundational axioms. Ledger coverage is 36 verified, 19 established or derived pending, and five open or candidate entries.
- T36 work now starts from the weighted exceptional mass estimate and full-prefix interpolation. For polynomial growth, compare the length at $N$ to the length at $\lfloor N/2
floor$. Strict increase gives $a_{\lfloor N/2
floor}\ge \lfloor N/2
floor+1$, and $N+1\le (\lfloor N/2
floor+1)^2$ for $N\ge2$. This provides a logarithm-free route to the uniform length comparison needed for the normalized errors.

## 2026-12-04 · Learning editorial revision completed (BLOG-10)

- Expanded all fourteen English and Thai topics and rewrote the Thai interface, illustrations' captions, examples, and exposition. Corrected the illustrated π prefix to start with 3. The checked local builds and mathematical self-audit are recorded in the [learning log](../learning/LOGS.md).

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

## 2026-12-05 · FND-01 editorial source audit opened

- **Task/status:** FND-01 in progress, explicitly selected by the user from the learning backlog; no research proof obligation is being reassigned.
- **Scope/assumptions:** explain finite positional notation for a fixed integer base b ≥ 2 in separately authored English and Thai posts; use the existing local Bugeaud source and radix notes first. Arithmetic examples are local derivations.
- **Record:** [Learning session log](../learning/LOGS.md); source/proof self-audit will be saved under `notes/FND-01-place-value-audit.md`. No theorem-ledger or Lean-status change is intended.

### FND-01 editorial source audit completed

- First separately authored English/Thai rewritten pair completed; [source/proof audit](notes/FND-01-place-value-audit.md) and [separate review](notes/FND-01-review.md) record the finite scope, source locator, exact arithmetic and limits. Existing Bugeaud full text reused; no new source/access gap.
- Root/subpath Jekyll builds and 34-page/953-link checks plus four lab tests passed. Isolated browser host unavailable; no fresh visual/browser or Lean verification claimed. Native Chrome rejection respected.
- No ledger/wiki proof status changed. Learning backlog and `CONTINUE.md` now point to FND-02; no FND-02 work begun. All work remains local.

## 2026-12-06 · Learning legacy audit and FND-02 opened

- User authorized editorial removal of legacy posts below the current standard and continued single-topic writing. Audit/removal concerns the active learning site; research sources/proof records remain intact.
- FND-02 assumptions: fixed integer base b ≥ 2 and integers 0 ≤ p < q, q > 0. Reconstruct the elementary long-division recurrence and finite remainder identity from local RQ-05 §1 and R02 conventions. No change to a T/RQ/Lean proof status is implied.
- Deliverables and checkpoints are recorded in [learning log](../learning/LOGS.md); a source/proof audit and separate review will precede completion.

### FND-02 completed at the learning editorial gate

- [Source/proof reconstruction](notes/FND-02-long-division-audit.md) and [separate review](notes/LEARN-20261206-review.md) record the exact rational remainder identity, digit restrictions and all-prefix error. Both independently authored languages and local artifact gates pass (8 pages/162 links at root/subpath, four lab tests).
- The active legacy retirement and recoverable archive passed separate scope/hash review. No T/RQ/Lean proof status changes follow. Isolated browser host unavailable; native Chrome rejection respected.
- CONTINUE and learning backlog updated: FND-03 is next; two rewritten pairs complete.

## 2026-12-06 · FND-03 opened

- Learning proof reconstruction: fixed-base expansion ambiguity and canonical choice. Read R02 conventions and local T43/radix records first; prove geometric tails and the first-difference argument explicitly. Independent English/Thai authorship, separate review and local artifacts are the gate. No research theorem status change.

### FND-03 completed at the learning gate

- [Proof/source audit](notes/FND-03-expansion-choice-audit.md) and [separate review](notes/LEARN-20261206-review.md) cover canonical existence/uniqueness, geometric tails and all boundary cases. Both languages separately authored and checked. Root/subpath builds pass 10 pages/222 links plus four lab tests.
- No source gap, Lean build claim, ledger change or publication. Learning records and CONTINUE updated: three pairs complete; FND-04 is next.

## 2026-12-06 · FND-04 opened

- Reconstruct the fixed-base canonical digit shift for the learning pair, using existing source conventions/T43 as context. Verify exact one-step and iterated identities including integer endpoints; do not infer orbit distribution. No research theorem status change.

### FND-04 completed at the learning gate

- [Source/proof audit](notes/FND-04-digit-shift-audit.md) and [separate review](notes/LEARN-20261206-review.md) verify the exact canonical shift reconstruction and floor extraction, with integer/zero/negative-input controls. Both independently authored languages pass root/subpath builds (12 pages/282 links) and four lab tests.
- No orbit-distribution result, new Lean verification or proof-status change. CONTINUE and learning records updated: FND-05 next.

## 2026-12-06 · FND-05 opened

- Learning task: finite words and overlapping contained-window counts. Inspect local source convention first; explain counting only, without a normality claim or a research proof status change.

### FND-05 completed at the learning gate

- [Source/counting audit](notes/FND-05-overlapping-words-audit.md) and [separate review](notes/LEARN-20261206-review.md) verify finite contained-window counts and all boundary cases. Both languages pass required root/subpath builds (14 pages/342 links) and four lab tests.
- No new research theorem or Lean claim. Five learning pairs complete, FND-06 next; continuity updated.

## 2026-12-06 · FND-06 opened

- Learning reconstruction of the finite endpoint-count difference; fix b and nonempty length-k word before any prefix limit. Reuse local sources and distinguish finite contained windows from all-starts counts. No research proof status change.

### FND-06 completed at the learning gate

- [Proof/source audit](notes/FND-06-counting-endpoints-audit.md) and [separate review](notes/LEARN-20261206-review.md) verify the exact boundary bound and conditional fixed-word limit comparison, including growing-length counterexample. Independently authored languages pass required root/subpath builds (16 pages/402 links) and four lab tests.
- No new research result or Lean verification claim. Continuity updated: six learning pairs complete; FND-07 next.

## 2026-12-06 · FND-07 opened

- Learning exposition of one-digit limiting frequency, with explicit tolerance/threshold order and all-prefix periodic controls. Reuse source definitions; no research theorem status change.

### FND-07 completed at the learning gate

- [Source/limit audit](notes/FND-07-limiting-frequency-audit.md) and [separate review](notes/LEARN-20261206-review.md) verify the definition and all-prefix examples, with strict checkpoint tolerances and finite-evidence controls. Both language files separately authored. Required builds pass18pages/464links at root/subpath plus four lab tests.
- User confirmed sequential continuation of all remaining topics. Seven learning pairs complete, FND-08 next; continuity updated. No source gap, proof-status change or publication.

## 2026-12-06 · FND-08 opened

- Learning task: natural density versus finiteness. Read existing source context and the scanned printed401/PDF4 §0.9 directly. Do not import the paper's normality/editing claim; prove the finite counting examples independently. No research status change.

### FND-08 completed at the learning gate

- [Source/density audit](notes/FND-08-natural-density-audit.md) and [separate review](notes/LEARN-20261206-review.md) verify the finite/square/cube/even examples and exact source-attribution limits. Both independently authored languages passed required builds: 20 pages / 526 links at root/subpath and four lab tests.
- No source-access gap, external normality transfer, Lean verification claim or theorem-ledger change. Eight learning pairs complete; 273 remain. CONTINUE and learning records point to FND-09 under the user's explicit sequential-continuation authorization.

## 2026-12-06 · FND-09 opened

- Learning reconstruction of Big-O/little-o counting errors; fixed parameters, signed errors and all-prefix bounds explicit. Read local RQ-01/Bugeaud first and verify exact primary definitions. No research theorem status change.

### FND-09 completed at the learning gate

- [Audit](notes/FND-09-counting-errors-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) verify asymptotic notation and independently bounded counting examples. New R89 full text downloaded, opened, relevant pages visually read and bibliographed. Both language versions pass root/subpath builds: 22 pages / 586 links and four lab tests.
- Nine learning pairs complete, FND-10 next; continuity updated. No source gap, publication or research proof-status change.

## 2026-12-06 · FND-10 opened

- Read primary simple-normality definitions from local Borel p.260 and Niven–Zuckerman p.103. Reconstruct explicit periodic examples for the learning pair; no metric theorem or pointwise constant result is transferred. No research status change.

### FND-10 completed at the learning gate

- [Audit](notes/FND-10-simple-normality-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) verify the primary definition and exact periodic examples. Both separately authored languages pass root/subpath builds:24pages/646links plus4labtests. Ten pairs complete;FND-11next. No metric/pointwise transfer, proof-status change or publication.

## 2026-12-06 · FND-11 opened

- Learning definition/interpretation of fixed-base full word normality. Recheck existing sources, count endpoints and simple/full distinction; no new theorem/metric transfer or research status change.

### FND-11 completed at the learning gate

- [Audit](notes/FND-11-normality-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) cover fixed-base word-frequency definitions, endpoint reconciliation and exact finite/missing-word controls. Required paired builds passed26pages/714links and4labtests. Eleven pairs complete; FND-12 next. No theorem-ledger/Lean status change.

## 2026-12-06 · FND-12 opened

- Learning quantifier-order exposition: fixed base/word before cutoff limit, finite family maxima and abstract diagonal warning with exact scope. No assertion that a normal stream violates every uniform absolute-error formulation. No research proof status change.

### FND-12 completed at the learning gate

- [Audit](notes/FND-12-quantifier-order-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) cover threshold dependencies and exact logical scope. Required paired builds passed28pages/778links and4labtests. Twelve pairs complete; FND-13 next. No research proof-status change.

## 2026-12-06 · FND-13 opened

- Learning definition of absolute normality: same real, separate expansions, all integer bases. Verify exact source locators and rational two-base controls; no new all-base theorem or metric-to-pointwise transfer. No research-status change.

### FND-13 completed at the learning gate

- [Audit](notes/FND-13-absolute-normality-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) cover all-base definitions and exact rational controls. Required paired builds passed30pages/834links and4labtests. Thirteen pairs complete; FND-14 next. No metric transfer or research proof-status change.

## 2026-12-06 · FND-14 opened

- Learning exposition of limsup and persistent upper bias. Read existing upper-frequency source context, reconstruct bounded-sequence definitions/properties and scope controls. No source hot-spot theorem is transferred or newly certified.

### FND-14 completed at the learning gate

- [Audit](notes/FND-14-limsup-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) verify tail-limit definitions, exact controls and attribution scope. Required paired builds passed32pages/894links and4labtests. Fourteen pairs complete; FND-15next. No research proof-status change.

## 2026-12-06 · FND-15 opened

- Learning proof of the negation of a fixed-word frequency limit. EMP-03 remains the authoritative formalization obligation; this editorial proof does not complete its Lean task or change ledger status.

### FND-15 completed at the learning gate

- [Audit](notes/FND-15-disproving-normality-audit.md) and [separate review](notes/LEARN-foundations-next-review.md) verify the exact negation, increasing violating cutoffs and periodic controls. Checkpoint count-feasibility wording was corrected and cleared. Required paired builds passed 34 pages / 958 links and all four lab tests. Fifteen pairs complete; 266 remain; FND-16 next. No source gap or research proof-status change; EMP-03 is still open.

## 2026-12-06 · T36 verified

- Corrected the finite count rewrite and three elaboration issues in the numeral growth proof. Integrated the window and growth modules through the root import. The proof retains the existing declarations and establishes convergence at every prefix with the base and each word fixed.
- The pinned targeted build passed 9,054 jobs and the root build passed 9,097. All 13 public theorem axiom checks use the standard Lean foundations. A separate AI reviewer checked the endpoint and growth scope. [T36 proof and evidence](notes/LEAN-03-concatenation.md).
- T11 now proceeds independently from the local Copeland–Erdős and Hoeffding sources. The finite word concentration, the leading-zero-free numeral comparison, and the selected-index limit are separate obligations. T10 will use the consecutive positive integers.

## 2026-12-06 · LEARN-DOCS-01 opened

- User-requested learning-document cleanup: audit duplicate plans and old session handoffs, merge useful reader/pilot material, repair references and preserve articles and research evidence. Detailed scope is in [the learning log](../learning/LOGS.md#2026-12-06--learn-docs-01-opened). Documentation maintenance only; no mathematical or Lean status change.

### LEARN-DOCS-01 completed locally

- Learning documentation consolidated from five to three top-level Markdown records. All topic rows, reader milestones, pilot/release material and article bytes were preserved; links and stale handoffs were repaired. [Detailed self-audit and handoff](../learning/LOGS.md#learn-docs-01-completed-locally). Root/subpath Jekyll checks passed 34 pages / 958 links each and four lab tests passed. FND-16 remains the next writing assignment; no proof status changed.

## 2026-12-06 · T11 and T10 verified independently

- With the base, word length, word and tolerance fixed, Lean verifies the finite concentration bound and the power-saving count of ordinary numerals. The selection reduction supplies zero exceptional-index density, T36 controls every prefix, and the real bridge identifies the canonical digits. The checked inclusive wrapper handles the cutoff in the classical statement.
- Champernowne follows in each construction base from the consecutive positive integers. The proof uses the local R06/R07/R38 treatment and pinned Mathlib. The separate AI review checked the disjoint windows, exponent choice, real bridge and inclusive cutoff.
- The targeted build passed 9,059 jobs, the root build passed 9,101 jobs, and all 11 public theorem axiom checks list only Lean's standard foundations. The ledger has 39 verified, 16 established or derived pending, and five open or candidate rows. [T11/T10 proof and evidence](notes/LEAN-03-classical-concatenation.md).
- The next ready research task is T14, starting from the base-six Stoneham tail and its proportional runs of zero digits. RQ-15.03 remains the exact external source reproduction task.

## 2026-12-06 · T14 opened

- **Scope and starting state:** Formalize base-six nonnormality of the specific Stoneham number $\alpha_{2,3}$. The RQ-01 reconstruction and local Bailey–Borwein source are present. Lean already verifies the radix orbit and canonical digit floor formulas. The Stoneham series, scaled tail and density contradiction are pending.
- **Assumptions:** The integer base is six and the test digit is zero. Use the Stoneham series indexed by positive integers, identify the integer part after scaling a finite truncation, prove a strict positive-proportion zero run, and use two growing cutoffs within a hypothetical simple-normality limit.

## 2026-12-06 · WIKI-SYNC-01 opened

- **User-requested scope:** reconcile all sixteen wiki pages with the current local bibliography, theorem ledger, research notes and saved verification records. This documentation task takes priority over choosing a new mathematical proof obligation.
- **Assumptions and boundary:** preserve existing edits, research history and mathematical status; distinguish established literature, local text reconstructions, saved Lean verification, external reports, candidates and empirical findings. No new literature search, external publication or new theorem proof is part of this synchronization.
- **Starting status:** wiki audit in progress. The ledger and coverage matrix currently record 39 Lean-verified rows and 16 established/derived rows awaiting formalization; T14 has an opened research entry and is not yet ledger-verified. Record the cutoff explicitly if research advances during this edit.

### T14 verified

- The finite scaled truncation is integral. A geometric tail majorant gives a strict base-six cylinder bound at \(9\cdot3^n\), so all \(3^n\) canonical digits in the run are zero. The exact difference of the zero counts at \(10\cdot3^n\) and \(9\cdot3^n\) contradicts the simple-normality limit.
- The pinned module build passed 9,059 jobs, the integrated build passed 9,102 jobs, and all five public theorem axiom checks list only standard Lean foundations. Self-audit and exact finite controls are recorded. The separate AI reviewer was unavailable due to the workspace credit limit. [Proof and evidence](notes/LEAN-03-stoneham-base-six.md).
- The coverage is 40 verified ledger rows and 15 established or derived rows awaiting formalization. T13 remains the construction-base Stoneham normality task.

## 2026-12-06 · T13 opened

- **Scope:** construction-base normality of the Stoneham series for fixed coprime integers (b,cge2). Follow the local RQ-01 reconstruction and Bailey–Crandall R11, Corollary 4.9(i). The T14 base-six result concerns a different base.
- **Starting status:** the radix and Weyl interfaces are verified. The Stoneham series, phase comparison, order estimates, incomplete exponential sums and arbitrary-prefix assembly are not yet available as an integrated Lean proof. Start with the order estimate and its prime-power argument. Keep each nonzero integer frequency fixed before taking a limit.

## 2026-12-06 · WIKI-SYNC-01 completed locally

- Reconciled all sixteen wiki subject pages with the current local bibliography, ledger, coverage and linked research records. Added a [wiki guide and subject/source map](../wiki/README.md), linked it from the project home and recorded the [scope audit](notes/WIKI-SYNC-01-audit.md). Existing mathematical and editorial records were preserved.
- Incorporated the concurrent T14 acceptance: the dated wiki snapshot now reflects 40 verified ledger rows, 15 established/derived pending and five open/candidate rows. T13/T38 and π-specific cancellation, endpoint bounds and independent-base transfers retain their open gates. No new theorem or proof-status change arose from the synchronization.
- Separate read-only scope review identified finite-state proof-reconstruction wording and an inherited anchor error; both were corrected. All 242 local wiki link occurrences across 17 Markdown files, six audit links and explicit source/theorem IDs resolve. The seven-control 512-digit experiment reproduced the saved JSON exactly; whitespace checks passed. [Check record](checks/WIKI-SYNC-01-checks.txt).
- Read saved build/axiom evidence; no fresh Lean build, external retrieval, upload or publication was performed. CONTINUE.md records the completed task; mathematical work continues under the existing T13/LEAN-03/RQ-14/RQ-15.03 owners.
