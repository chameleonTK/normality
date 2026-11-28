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
