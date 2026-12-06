# RQ-15 plan validation — 3 December 2026

> Subsequent checkpoint (3 December 2026). RQ-15.06 has since been completed as T50. The findings below record the preceding validation. [Proof and fresh checks](LEAN-prefix-and-radix.md)

[Backlog](../AGENT-TODO.md) · [Current handoff](../../CONTINUE.md) · [Separate review](RQ-15-plan-validation-review.md)

## Verdict and scope

All ten file/source requirement categories in the user's supplied plan are implemented. All thirteen proposed research directions have explicit ownership and evidence or a documented gap. The repository-integration work passes at that scope after the status/rendering corrections below. The full research programme is **not complete**: RQ-15.03 remains source-blocked and RQ-15.06 is partially covered but lacks its named finite-prefix/shift specializations. RQ-15.07–.10 are retained under existing tasks, not counted as newly completed mathematics. RQ-15.13 passes local preparation only; upstream-environment CI remains deferred.

The original 2 December implementation had not completed .05. During this validation, a concurrent local session integrated `PrefixMarginals.lean` as T49 together with further RQ-14 modules. This validation did not write their Lean proof code. It independently checked the latest root and expanded the RQ-15 declaration audit to include both T49 theorems. The accepted current checkpoint is therefore **9,069 jobs / fourteen RQ-15 and vendor axiom outputs**, not the earlier 9,064 / twelve checkpoint. Historical records are preserved with their dates.

No external source was refreshed on 3 December in this acceptance audit. URL accessibility, PR metadata and platform status observations in R82–R87 are the dated 2 December source audit, not newly observed live state.

## File/source requirement matrix

| Requirement | Finding | Local evidence |
|---|---|---|
| AGENTS.md: verification, compatibility, collaboration | Pass | [External results and local collaboration](../../AGENTS.md#external-results-and-local-collaboration): evidence labels, exact revisions, definition comparison, build/axiom gate, disjoint ownership and local-only contribution policy. |
| research/AGENT-TODO.md: RQ-15 and independent tasks | Pass | [P6 reconciliation](../AGENT-TODO.md#rq-15--local-integration-of-external-research) contains exactly .01–.13, distinguishes new criteria from mapped RQ-14 work and retains open .03/.06 gates. |
| research/THEOREM-LEDGER.md: external results/dependencies/status | Pass after correction | [Ledger](../THEOREM-LEDGER.md) separates T46/T47/T49 local proofs from X01–X06 external/proposed evidence. T10/T11 are not promoted from platform reports. T27/T29 remain open. T46/T47 now render inside the main table; X05 reflects T49. |
| research/FAILED-APPROACHES.md | Pass | [Twelve entries](../FAILED-APPROACHES.md) include exact counterexamples/barriers, evidence scope and the missing repair inputs. A failed source download is not labeled a mathematical impossibility. |
| research/notes/RQ-15-external-audit.md | Pass as bounded audit | [Audit](RQ-15-external-audit.md) covers Left to Solve, Formal Conjectures/PR #5752, Prove2Me and related trackers. It explicitly leaves inaccessible live activity statistics and unavailable proof source unverified. |
| library/REFERENCES.md | Pass | [R82–R87](../../library/REFERENCES.md#external-formalization-audit--2-december-2026), exact definition source, license header, [snapshot manifest](../../library/external/RQ-15/manifest.json) and dated access limitations. Web evidence is labeled an extract, not a raw full-site archive. |
| research/LOG.md | Pass | [Log](../LOG.md) retains original start/results/limits and appends this validation's findings and fresh evidence. |
| dashboard.html | Pass after status reconciliation | [Dashboard](../../dashboard.html) shows the open parent, verified compatibility/criteria, .03 source blocker and partial .06; retains RQ-14. Current count is 18 ledger rows marked Lean-verified. |
| CONTINUE.md | Pass after status reconciliation | [3 December checkpoint](../../CONTINUE.md#current-plan-validation-checkpoint--3-december-2026) precedes historical checkpoints, identifies new checks, .03/.06 gaps and ready work independent of source acquisition. |
| Lean sources | Pass for the claimed results | [Compatibility](../../lean/Normality/Compatibility.lean), [OneSided](../../lean/Normality/OneSided.lean), [PrefixMarginals](../../lean/Normality/PrefixMarginals.lean) and [root imports](../../lean/Normality.lean). No π conjecture is an imported proof dependency. |

## All thirteen research directions

“Complete” below means the stated local deliverable is checked. “Mapped” means the direction is incorporated under its existing owner; it does not close every mathematical obligation there.

| ID | Current acceptance | Evidence / remaining work |
|---|---|---|
| RQ-15.01 | Complete, bounded source audit | Exact upstream definition, digit conventions, base guard, empty word, PR correction and source-access limits recorded. The unavailable Left to Solve live brief was not independently refreshed. |
| RQ-15.02 | Complete, local interoperability | T46 proves fixed-base and absolute-predicate equivalence with the exact pinned source. b ≥ 2 and the empty-word case are explicit. This is not a full upstream-project CI run. |
| RQ-15.03 | Blocked; not complete | Prove2Me classical proof claims remain external reports. On 2 December the named `xiangyazi24/normal` source returned 404; source, commit, license and dependency/build records are missing. Obtain an accessible source archive and reproduce it before promoting those formalization claims. |
| RQ-15.04 | Complete, scoped criterion | T47: finite count partition, mass one for N>0, eventual lower estimates for each fixed word and normality equivalence. No separate Mathlib liminf theorem, general C hot-spot theorem or π-specific estimate is claimed. |
| RQ-15.05 | Complete at the new integrated checkpoint | T49 proves exact same-start extension counts and normality from a cofinal set of word lengths. Every longer length is chosen before N tends to infinity. Distinct from aligned base-power simple normality under BAS-07/T35. |
| RQ-15.06 | Partially covered; not complete | T40 is finite dependence and T08 is zero-density same-index substitution. Neither mapping alone supplies the named finite-prefix specialization or prefix deletion/prepending count comparison. Both explicit follow-up obligations are now retained in the backlog. |
| RQ-15.07 | Mapped, investigation incorporated | T05/T06/T14, RQ-05 and BAS-01–07 retain the base-power and independent-base scope. Their remaining Lean/proof tasks remain under those IDs. |
| RQ-15.08 | Mapped, reconstruction incorporated | RQ-07/RQ-13, T26/T45 and REC-02–04 retain the exact Bailey–Crandall reduction and conditional scope. Hypothesis A and the remaining finite-attractor implication are not proved by the mapping. |
| RQ-15.09 | Mapped, limitation incorporated | R78 and ALT retain the specified nonbinary Machin-family exclusion. No universal impossibility claim for decimal digit extraction is made. |
| RQ-15.10 | Mapped, weaker targets incorporated | REC-05, DIO, HOT and EMP-03 retain disjunctivity, run bounds, simple normality and disproof criteria. Their independent π estimates remain open. |
| RQ-15.11 | Complete, documentation gate | Twelve source-linked failure/barrier entries with repair tasks. |
| RQ-15.12 | Complete for accepted local RQ-15 graph | Exact source hash, current toolchain, successful integrated root build and all fourteen declaration axiom outputs. No claim to audit unavailable external proof graphs. |
| RQ-15.13 | Complete for local preparation; external CI deferred | Local pinned source/license, bridge, proof records and reproducible check package are present. Toolchain differs from upstream. No upstream service acceptance or exact-upstream-environment build is claimed or required for the local gate. |

This gives seven completed local deliverables (.01/.02/.04/.05/.11/.12/.13), four directions mapped to existing work (.07–.10), one source-blocked task (.03), and one partial formalization (.06). It is not a percentage of mathematical progress toward π.

## Governance acceptance

| Rule | Finding and limit |
|---|---|
| Independent verification | Pass at the recorded scope. X03/X04 remain reported; unavailable source is not a proof dependency. Separate AI-assisted scope reviews are explicitly distinguished from expert validation and kernel checking. |
| Lean verification | Pass for accepted local statements. Fresh root build and all fourteen RQ-15/vendor declaration axiom checks passed. Only `propext`, `Classical.choice`, `Quot.sound` appear; no `sorryAx` or additional assumption. |
| Parallel research | Pass structurally. RQ-14 remains authoritative, mapped obligations are not duplicated, and source acquisition does not block independent RQ-14 tasks. Concurrent T04/T48 work was preserved and integrated by its own session. This does not measure scheduling/performance of every past session. |
| Local-first policy | Pass for the reviewed actions and declared policy. This validation made no remote calls, account changes, registration, posts, PRs, pushes or uploads. Local files alone cannot prove the absence of every possible action by other sessions. |
| Preservation and deduplication | Pass at the observed scope. Git status/diff and a pre-validation source snapshot were checked before edits. No Lean proof source was changed by this validation. Existing/concurrent sources and historical logs were preserved. RQ-15.05 and BAS-07 remain distinct; .06 reuses T08/T40 rather than duplicating the general proof. |

## Fresh checks and reproducibility

From `lean/`, using Lean 4.35.0 and Mathlib v4.35.0, revision `56a005855ea17e0b0958f73ec801ae140b0a1679`:

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake build
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake env lean ../research/checks/RQ-15-plan-validation-2026-12-03-axioms.lean
```

- [Current integrated build output](../checks/RQ-15-plan-validation-2026-12-03-integrated-build.txt): successful, 9,069 jobs.
- [Axiom script](../checks/RQ-15-plan-validation-2026-12-03-axioms.lean) and [fourteen outputs](../checks/RQ-15-plan-validation-2026-12-03-integrated-axioms.txt): all standard foundations only.
- The earlier fresh pre-integration [9,064-job build](../checks/RQ-15-plan-validation-2026-12-03-build.txt) and [twelve outputs](../checks/RQ-15-plan-validation-2026-12-03-axioms.txt) are retained, but are not the current integrated checkpoint.
- [Structural checks](../checks/RQ-15-plan-validation-2026-12-03-structure.txt): required files, thirteen unique task rows, source hashes/byte identity, local links, dashboard IDs/tab targets, twelve registry entries and a contiguous ledger table passed. The ledger has 49 unique theorem rows, 18 marked Lean-verified. This acceptance audit's own declaration checks cover RQ-15/vendor results; additional RQ-14 theorem audits are in their own records.
- `git diff --check` passed. Structural link/HTML checks are not a browser visual review.

## Corrections made during validation

1. Removed the blank line that separated T46/T47 from the main Markdown table.
2. Reconciled current .05/T49 status in backlog, ledger X05 and dashboard; retained dated historical checkpoints.
3. Added a current handoff and explicit .06 open acceptance obligations instead of treating mapping as formal completion.
4. Linked the new T49 proof note to exact build/version/axiom evidence.

No mathematical theorem source was changed and no external proof was imported during this validation. Full plan sign-off still requires .03 source reproduction, the .06 specializations, and any broader upstream-CI requirement the user chooses to add. The π-specific distribution/cancellation estimate remains open.
