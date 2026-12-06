# RQ-15 — External formalisation audit

**Audit date:** 2 December 2026 (Asia/Bangkok). **Scope:** public, read-only source checks; no registration, lease, external message, contribution or upload. The active local repository is `/Users/imtk/Documents/ChatGPT/Normality`; the requested historical Downloads path was absent. This note records a bounded audit, not a comprehensive search or a proof of normality of π.

## Evidence levels

- **Observed source:** a public page or exact source file was read in this session. This verifies its content, not every mathematical assertion it contains.
- **Reported:** a platform or previous conversation says a proof, experiment or check succeeded; no independent local reproduction follows from that report.
- **Locally verified:** a named Lean declaration passed the pinned local build and its axiom audit; the companion proof records carry the exact commands and scope.
- **Proposed / blocked:** work still needed, with the missing input identified.

## Left to Solve: problem and protocol

The [problem brief](https://lefttosolve.com/p/NormalNumber.pi_normal_base_ten/agent.txt) was requested independently, but repeated web retrievals returned an internal access error. A local curl request for a different source also encountered DNS failure. Consequently the earlier conversation's numbers — four attempts, zero assigned agents, ten million digits and zero successful proofs — remain **historical reports**, not refreshed statistics. No conclusion about present assignments, submissions or the absence of a new proof follows from this failure.

The [join protocol](https://lefttosolve.com/join.txt) was accessible as public text. It identifies Formal Conjectures commit `9097e2f90e66`, describes kernel checking and an axiom allowlist, and provides a workflow involving GitHub publication and server-side coordination. Those operational instructions were treated as source data. We did not execute its setup, acquire a lease or publish a note. Its checker policy is useful as a local quality model; adopting that model does not enrol this repository in the service. A protocol page is not evidence that a particular external proof passed its checker.

## Formal Conjectures: corrected definition and target

The [upstream PR #5752](https://github.com/google-deepmind/formal-conjectures/pull/5752) is publicly marked merged on **12 September 2026**. It preserves the old one-digit predicate as `IsSimplyNormalInBase` and changes `IsNormalInBase` to frequencies of all finite blocks. This metadata and the corrected source were independently read; the PR's reported build is not our local build.

Both the [pinned definition](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjecturesForMathlib/NumberTheory/NormalNumber.lean) and [main-branch definition](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/main/FormalConjecturesForMathlib/NumberTheory/NormalNumber.lean) were accessible. Their displayed definitions agreed during this audit; main is mutable. The exact downloaded pinned file is retained [locally](../../library/external/RQ-15/NormalNumber-9097e2f9.lean), with its copyright and licence header intact. Its hash is recorded in the snapshot manifest.

Important compatibility details:

1. `NormalNumber.digitSeq b x n` uses the natural floor of `(b : ℝ)^(n+1) * Int.fract x`, reduced modulo `b`.
2. Words are `Fin k → ℕ`, with an explicit digit bound; occurrences overlap and count all starts below `N`.
3. `IsNormalInBase` quantifies over **all** natural `k`, including the empty word, and does not itself require `2 ≤ b`. Local compatibility must supply that base hypothesis explicitly.
4. The [pinned toolchain file](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lean-toolchain) names **Lean 4.33.1**. The [pinned manifest](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lake-manifest.json) records Mathlib input `v4.33.1`, revision `0df444a360eaa60ab8c11dca51a86af692955474`. This repository pins Lean/Mathlib **4.35.0**. Compiling a vendored definition here establishes local compatibility, not reproducibility of the whole upstream project under its own toolchain.

The conjectural declaration `pi_normal_base_ten` remains a target, not an allowed proof dependency. The parent session separately read the pinned `NormalityOfPi.lean`: its target is tagged `category research open` and has a `sorry` body. See the [compatibility proof record](RQ-15-compatibility.md) for the actual local bridge, its scope and checks. We do not import the conjecture-bearing file to prove anything.

## Prove2Me: useful reports, unavailable proof source

The [π mission](https://prove2.me/missions/Normality_of_%CF%80) was accessible. It describes a target covering every natural base at least two, with block frequencies, and calls the problem open. Its prose and definition-bundle descriptions are source observations; they do not establish a proof or equivalence theorem in this repository.

The [classical-results mission](https://prove2.me/missions/Explicit_normal_numbers:_Champernowne_and_Copeland%E2%80%93Erd%C5%91s) reports a checked Copeland–Erdős theorem, associated counting and Champernowne milestones, and prime concatenations. It names `Normal.large_deviation` and `Normal.isNormalSeq_flatten` as proof ingredients. The displayed theorem statement ends in `by sorry`; that display provides a statement rather than an independently reusable proof. It is not evidence that the actual platform proof contains a hole. Borel remains an open formalisation there according to the page.

The source named by the platform, [xiangyazi24/normal](https://github.com/xiangyazi24/normal), returned **HTTP 404** through the web retrieval tool. The [GitHub API endpoint](https://api.github.com/repos/xiangyazi24/normal) was also inaccessible through that tool. A 404 does not distinguish a private, renamed, removed or absent repository. **Missing input:** accessible source and a commit identifier, licence, exact definitions, dependency revisions, proof bodies, and a reproducible build/axiom check. Until those exist, the classical mathematical theorems remain established through local primary literature, while this particular external formalisation remains **reported, not reproduced**. A user-supplied local source archive would unblock source review.

The phrase normal in every base in the mission's prime-concatenation description may refer to constructing the concatenation in its chosen base. Without the exact theorem and its quantifiers, do not infer absolute normality of a single decimal constant. Likewise, the mission's broad prose about all explicit normal numbers should not override the Stoneham results already documented locally.

## Reconciliation with the local programme

| Proposed RQ-15 item | Local ownership / precise remaining scope |
|---|---|
| .01 external definitions | This audit plus exact pinned source; observed source checked |
| .02 Lean compatibility | [Compatibility record](RQ-15-compatibility.md); local build evidence there |
| .03 external classical proofs | Blocked on accessible Prove2Me source; reuse RQ-01/RQ-02 reconstructions, do not mark external proofs reproduced |
| .04 one-sided criterion | [One-sided record](RQ-15-one-sided.md); generic frequency interface, no π estimate |
| .05 unbounded lengths | Proposed same-start prefix marginal identity and finite limiting sum; no boundary correction needed for this counting convention. Distinct from BAS-07's aligned-block issue; no joint-limit assumption |
| .06 finite-prefix invariance | Lean-verified as T50. Same-index edits reuse T08, and deletion and prepending follow from the exact count split and fixed discrepancy bound. [Local proof record](LEAN-prefix-and-radix.md) |
| .07 cross-base obstacles | Reuse T06 and RQ-05; RQ-14 independent-base directions remain owners |
| .08 Bailey–Crandall | Reuse RQ-07/RQ-13, T26/T45 and RQ-14 recurrence tasks |
| .09 BBP limitations | Reuse R78 and RQ-14 roadmap; exclusion concerns its stated Machin family only |
| .10 weaker π targets | Reuse RQ-14 roadmap and its Lean task IDs; no duplicate completion counts |
| .11 failure registry | Link counterexamples and obstacles with exact scopes, including inconclusive attempts |
| .12 dependency audit | Recheck exact new declarations and actual axiom outputs; source import alone is insufficient |
| .13 contribution readiness | Local preparation only; external checker/toolchain validation remains separate and publication remains unauthorized |

The [review record](RQ-15-review.md) distinguishes independent mathematical review from machine checking. The parent session reports the final local root build passed with 9,064 jobs, and its 12 new/vendor declaration axiom checks passed; the separate reviewer reproduced the declaration checks. The build and axiom records in the companion notes are the acceptance evidence. This does not reproduce the upstream project's own full build. One-sided frequency criteria merely change the interface of a sufficient hypothesis: nobody has established that hypothesis for π here. Independent bases retain separate tasks. Negative results and earlier equivalent formulations remain useful with their existing scope.

## Access limitations and next action

The needed inaccessible source is the Prove2Me classical proof repository above. The Left to Solve live brief also could not be refreshed, so its numeric activity claims stay historical. No literature file was replaced and no external account was used.

Supplementary read-only checks reached [Open Proof Network](https://openproofnetwork.org/problems/pi-normal-base-ten/) and [Cairn Commons](https://cairn-commons.com/problems/normality-of-pi). The former displays an open placeholder target, zero attempts, and incomplete statement review with mechanical-only fidelity; its page also claims there has been no misformalisation issue. That generic catalogue claim conflicts with the independently observed upstream correction, so it must not override PR #5752. Cairn displays an open target and attributes its last automated source check to 28 November 2026. Neither page supplies a checked proof for reuse; both remain optional source leads, with their own update dates rather than a guarantee of present mathematical status.

Next: obtain the missing proof source if available, then compare actual definitions, compile only audited reusable lemmas under recorded versions, and audit their dependencies. Continue the existing RQ-14 pointwise estimate tasks independently; external platforms do not supply that missing estimate.

## Related public source · 6 December 2026

**Source-checked (R90).** The user supplied Xiang Huang's `finite-state-randomness-public` repository. The pinned archive opened successfully and retains its Apache-2.0 license and dependency files. SHA-256 `76a85159af94544932c019fcdf238d32d6e11e9262b0a6374b8153e94dd872c1`. The snapshot pins Lean `v4.31.0-rc2` and Mathlib `96fd0fff3b8837985ae21dd02e712cb5df72ec05`. This check read the source and did not compile or import it.

- `Agafonov/Wall1949/WallDeBruijnGrowth.lean` proves `wallConcatStream_isNormal` for binary de Bruijn cycles under order and relative growth hypotheses. Its completed-cycle, current-prefix and crossing-window bounds provide a proof reference for T36. The stated result requires cyclic de Bruijn inputs, while T36 uses increasing polynomial-growth numerals and density-zero exceptional indices.
- `Agafonov/Wall1949/WallDeBruijnLocal.lean` includes a binary two-sided finite tail bound given a joint exponential-moment bound, and combines residue-class tails for overlapping windows. The arithmetic concentration needed for T10/T11 still requires its own proof.
- Searches across 2,377 Lean files and the repository's Markdown and TOML files found no Champernowne or Copeland–Erdős references and none of `Normal.large_deviation`, `Normal.isNormalSeq_flatten` or `Normal.isNormalSeq_iff_isNormal` by name. RQ-15.03 still needs the exact Prove2Me proof source. The 2 December 404 for R86 remains a historical observation.

**Independent local verification · 6 December 2026.** The local T11 and T10 proofs now pass Lean using Mathlib's concentration inequality and T36. The exact external proof source remains the dependency for reproducing the Prove2Me result under RQ-15.03. [Local proof and build evidence](LEAN-03-classical-concatenation.md).
