# RQ-15 plan validation — independent local review

**Date:** 3 December 2026 (Asia/Bangkok). **Scope:** compare the previous integration with its listed file requirements, RQ-15.01–.13 and governance. This review used local files only, made no remote requests, and did not compile or modify `PrefixMarginals.lean`. That module was integrated by concurrent work during this review; the final assessment below uses the resulting checked checkpoint, not its earlier draft state. The reviewer owns this note only; other concurrent edits are preserved.

## Verdict

The proposed integration is incorporated across all required files and all thirteen proposal IDs. It is **not** completion of all thirteen research directions. Seven scoped local deliverables now have supporting evidence (.01, .02, .04, .05, .11, .12 and .13); .03 remains source-blocked, .06 is explicitly partial with finite-prefix/shift obligations open, and .07–.10 retain their existing mathematical owners and remaining gaps. RQ-15.05 was completed by concurrent work during this review: its earlier unimported draft status is superseded by T49, the integrated root build and its two axiom checks. The research parent must remain open, and no normality conclusion about π follows. The current backlog, ledger, handoff and dashboard have been reconciled with this concurrent integration; the verification boundary is explicit below.

The distinction matters for .01 and .13: .01 completes a bounded source audit **with a documented failed attempt to refresh the Left to Solve brief**, not independent verification of its inaccessible current contents; .13 completes a **local** source/license/check package, not end-to-end upstream CI or a public contribution.

## Required-file coverage

| Required artifact | Current evidence | Assessment |
|---|---|---|
| [AGENTS.md](../../AGENTS.md) | External-result labels, definition compatibility, exact revisions/build/axiom checks, disjoint delegation, failure preservation and separate authorization for public actions | Incorporated |
| [Research backlog](../AGENT-TODO.md) | One reconciliation row for every ID .01–.13; individual scoped gates; .03 is blocked, .06 partial, .05 complete as T49, and .07–.10 mapped | Incorporated; research parent open |
| [Theorem ledger](../THEOREM-LEDGER.md) | T46/T47 and now T49 name actual declarations; external reports are separate; open T27/T29 retain their status | Incorporated; external reports excluded from verified count |
| [Failed approaches](../FAILED-APPROACHES.md) | Twelve scoped counterexamples/barriers with evidence, local proof limits and repair tasks | Documentation gate met |
| [External audit](RQ-15-external-audit.md) | Dated URL/source observations, failed brief/source access, upstream correction/toolchains, Prove2Me report limitations and deduplication | Bounded audit complete; inaccessible content not verified |
| [Bibliography](../../library/REFERENCES.md) | R82–R87, exact source links/revision, source access and toolchain distinctions, underlying literature reused | Incorporated |
| [Research log](../LOG.md) | Opening assumptions, outcomes, module/root/axiom records, separate review, preservation and continuing gaps | Incorporated; latest entry opens further work without closing .05 |
| [Handoff](../../CONTINUE.md) | RQ-15 checkpoint precedes historical handoffs; a new 3 December current checkpoint supersedes historical 2 December counts and .05 wording; .03/.06 and next action explicit | Incorporated |
| [Dashboard](../../dashboard.html) | RQ-15 parent open; T49 now verified; .03 source blocked; .06 partial; current 18-row coverage and 14-declaration audit | Incorporated |
| [Compatibility](../../lean/Normality/Compatibility.lean) | Exact pinned `NormalNumber` namespace imported; digit/count equality, empty-word case, base guard and absolute bridge; no conjecture module import | Previously compiled/axiom-audited; fresh checks owned by parent |
| [One-sided criterion](../../lean/Normality/OneSided.lean) | Exact finite partition, positive-prefix normalization, finite-family lower-bound argument and symbolic normality equivalence | Previously compiled/axiom-audited; no π-specific input |

README, the Lean guide, coverage note and method atlas provide additional navigation and scope updates. All eleven artifacts listed above exist in the current tree. The additional [prefix-marginalization source](../../lean/Normality/PrefixMarginals.lean) and [T49 proof note](RQ-15-prefix-marginals.md) are now present and supported by the integrated checkpoint.

## RQ-15 task coverage and honest completion status

| ID | Integration status | What has and has not been delivered |
|---|---|---|
| .01 | Scoped audit complete | Corrected definitions/PR and source conventions recorded; current Left to Solve brief remains inaccessible. Earlier activity counts are historical reports. |
| .02 | Local proof complete | T46 bridges the exact pinned Formal Conjectures predicate, including all-length versus positive-length difference and `b ≥ 2`. Does not bridge the unavailable Prove2Me bundle. |
| .03 | Blocked/open | Classical platform results are reported only. Actual proof source, revision, license, definitions and dependency build remain missing. |
| .04 | Local proof complete | T47 is the eventual-tolerance lower-frequency criterion, with the exact-target constant. No separately formalized `liminf` API equivalence or general hot-spot constant is claimed. |
| .05 | Local proof complete at integrated checkpoint | T49 and `PrefixMarginals.lean` are now root-imported; the 9,069-job build and both declaration axiom checks support acceptance. The reviewer inspected its exact same-start partition and fixed-longer-length finite-sum argument without running a duplicate compile. |
| .06 | Partial/open; existing foundations reused | T40 gives finite-prefix dependence; T08 transfers normality under a proved zero-density substitution hypothesis. A named finite-edit specialization and deletion/shift invariance are not supplied merely by this mapping. |
| .07 | Mapped | T05/T06/T14 and BAS own base-power and cross-base work. Literature obstructions are incorporated; all remaining Lean/base tasks are not marked complete. |
| .08 | Mapped | RQ-07/RQ-13, T26/T45 and REC own Bailey–Crandall. Existing conditional transfers are retained; Hypothesis A and further recurrence gates remain open. |
| .09 | Mapped | R78/ALT retain the restricted Machin-family obstruction. No universal exclusion of decimal BBP/digit extraction is asserted. |
| .10 | Mapped | REC-05, DIO, HOT and EMP-03 retain weaker π targets and needed estimates. Mapping is not a proof of any weaker π conjecture. |
| .11 | Documentation complete | Failed statements, controls, source/proof levels and repair hypotheses recorded. |
| .12 | Local dependency-audit gate complete at integrated checkpoint | The original twelve declarations plus both T49 declarations are covered by the current fourteen-declaration RQ-15 audit. Separate RQ-14 evidence covers its further new results. This does not reproduce inaccessible projects or their CI. |
| .13 | Narrow local-preparation gate complete | Exact source/license, proof notes and reproducible audit package retained locally. Upstream's own toolchain/CI and any public contribution remain deferred. |

The .05 same-start, unbounded symbolic-word criterion is correctly distinguished from BAS-07's aligned base-power simple-normality criterion. The .06 distinction between substitution at unchanged indices and deleting a prefix is also explicit. Counting any of these mapped rows as newly completed research would overstate the outcome.

## Governance and preservation checks

- **Evidence separation:** source observations, platform proof claims, proposed criteria and local declarations are distinguished in both prose and the ledger. The `by sorry` theorem display is not mistaken for a proof body or evidence that every underlying platform proof has a hole.
- **Mathematical scope:** the bridge fixes a base at least two, uses canonical fractional digits, and discharges the empty word separately. T47 fixes each length and word before the prefix limit and needs total mass one only eventually at positive prefixes. Both are generic interfaces, not an independent estimate for π.
- **Dependencies:** the root now imports Compatibility, OneSided, PrefixMarginals and the concurrent circle/Fourier/BBP modules, but no conjecture-bearing upstream π module. The historical twelve-declaration audit is dated 2 December. The current fourteen-declaration integrated audit adds T49 and still lists only `propext`, `Classical.choice`, and `Quot.sound`; these fresh commands were run by the parent, not duplicated by this reviewer.
- **Provenance:** both current manifest entries pass byte-count/SHA-256 checks; archive and vendor bytes are identical. The archived source retains the license header. Upstream Lean/Mathlib 4.33.1 and local 4.35.0 are distinguished; the current audit records the upstream Mathlib revision from the bounded web evidence.
- **Preservation:** the earlier session-start hash snapshot `/private/tmp/normality-rq15-before.json` remains available. No file listed there is missing. Of its pre-existing Lean source files, only the root `lean/Normality.lean` differs; its current change adds imports. This supports preservation of the earlier mathematical source modules. It does not establish that all authorized document edits preserve every historical sentence, or prove the absence of remote actions.
- **Local-only policy:** instructions, audit, handoff and log consistently prohibit registration/posting/PR/push/upload without separate authorization. No such operation was performed in this validation. Local file inspection cannot independently certify every past network or account action; the earlier execution report remains the evidence for that broader operational history.

## Findings, corrections and verification boundary

One documentation-rendering issue was identified during this review: a blank line between T45 and T46 ended the theorem table before the two new rows. It was reported to the parent and is **resolved in the current tree**. The concurrent T49 integration initially left stale .05-open and 15-row wording in the backlog, handoff, dashboard and ledger X05; this was reported to the parent for reconciliation. This is status drift from concurrent work, not evidence that the prefix theorem is unproved. These drift items are now **corrected**: the backlog checks .05 and opens the explicit .06 obligations; X05 points to T49; a new current handoff precedes historical checkpoints; and the dashboard reports T49, .06 partial, 18 verified rows and the current 14-declaration audit. The prefix proof note now gives exact versions, commands and integrated evidence links. No remaining substantive RQ-15 completion mismatch was found in the final inspected state.

The recorded 2 December root build passed with 9,064 jobs and its audit names twelve declarations. Those are historical evidence. During this validation, concurrent integration added T04/T48/T49 and increased the checked root graph. The [current integrated build output](../checks/RQ-15-plan-validation-2026-12-03-integrated-build.txt) records success with **9,069 jobs**. The [current integrated axiom output](../checks/RQ-15-plan-validation-2026-12-03-integrated-axioms.txt) contains all **fourteen** RQ-15 declaration results; the [current audit source](../checks/RQ-15-plan-validation-2026-12-03-axioms.lean) explicitly names both T49 declarations. Each output uses only the standard three foundational axioms. The separate [RQ-14 axiom record](../checks/RQ-14-bbp-weyl-axioms.txt) also contains both T49 declarations among its nineteen checks. The parent ran these fresh checks; this reviewer inspected their outputs without duplicating compilation.

Static inspection of T49 found no mathematical scope defect: every occurrence of a short word has exactly one fixed-length continuation at the same start; fixing a longer length before the limit allows a finite sum, whose limit is `b^m/b^(k+m)=b^(-k)`. This is not the aligned base-power criterion. The review does not extend to a line-by-line revalidation of every concurrent T48 proof, a missing external classical proof, a newly named finite-prefix theorem or upstream CI.

The appropriate completion statement is: **all file categories and all thirteen directions are incorporated; seven scoped local gates are complete, four directions are mapped, .03 is source-blocked and .06 remains partial.**
