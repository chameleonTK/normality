# Research-agent TODO — potential questions before approaching π

[Home](../README.md) · [Agent operating instructions](../AGENTS.md) · [Theorem ledger](THEOREM-LEDGER.md) · [Log](LOG.md)

**Purpose:** move from validated existing mathematics to potentially novel, narrowly scoped normality theorems. RQ identifiers are stable. The broad themes may include solved special cases and require a literature check before a new claim. A rigorous negative result is a valid deliverable. The current research program is [RQ-14](notes/RQ-14-pi-normality-roadmap.md).

## P0 — Calibration and known proofs

**Session progress (2026-11-28):** RQ-00 remains partial at [RQ-00-literature-audit](notes/RQ-00-literature-audit.md); RQ-01 reconstructions and explicit local proof audits are recorded at [RQ-01-proof-reconstructions](notes/RQ-01-proof-reconstructions.md). Copeland–Erdős (1946), Bailey–Misiurewicz (2006), and Piatetski-Shapiro (1951) primary papers and Bugeaud (2012) relevant chapter passages were read. Piatetski-Shapiro's Theorem II, p. 52, is now checked against the Math-Net scan; it is the interval hot-spot form. Uploaded scans supplied direct checks for Borel, Champernowne, Weyl and Shiokawa. The [1957 proof audit](notes/RQ-00-piatetski-shapiro-1957-proof-audit.md) covers both directions of Theorem 1. Wall’s thesis remains outstanding. Lean 4.35.0/Mathlib v4.35.0 builds with the module warning removed and three elementary finite-count lemmas compiled; no target theorem has been formalized. Independent expert review remains outstanding; neither RQ acceptance gate is met.

**Lean setup progress (2026-11-28):** Added pinned Lean/Mathlib configuration and `lean/bootstrap-macos.sh`; the user ran the bootstrap successfully. After adding the expected root module and fixing decidability/filter namespace issues, the definitions module adopted the Mathlib module syntax. `lake build` completed successfully (9,049 jobs) without the former warning. The six research theorems are not yet formalized.

### RQ-00 — Audit the mathematical literature baseline
- [x] Search primary literature for each ledger theorem; distinguish accessible full text from abstract-only records.
- [x] Record exact theorem numbers, hypotheses, conclusions, known counterexamples and subsequent improvements. Check current normality status of classical constants and relevant new preprints.
- **Deliverable:** `research/notes/RQ-00-literature-audit.md`, updated bibliography/ledger. **Gate:** no unsupported attribution or novelty claim; unresolved items labelled. **Dependencies:** none.

**29 November 2026.** The ledger and dated frontier audit meet the RQ-00 gate. Wall’s original thesis is deferred. RQ-01 review status is recorded below.

### RQ-01 — Which mechanisms are shared by existing normality proofs?
- [x] Reconstruct Borel (probability and Fourier), Wall, Weyl, base-power equivalence, and Piatetski–Shapiro; supply complete proofs, not just statements.
- [x] Reconstruct Champernowne, Copeland–Erdős and Stoneham proof structures; identify lemmas that control all prefixes rather than just convenient endpoints.
- [x] Compare hypotheses in a matrix: counting, residue structure, concentration, tails, carries, uniformity, and quantifier scope.
- **Deliverable:** [mechanism comparison](notes/RQ-01-proof-mechanisms.md), [foundational reconstructions](notes/RQ-01-proof-reconstructions.md), and [Stoneham proof](notes/RQ-01-Stoneham.md). **Gate:** audit each nontrivial inference and explicitly treat boundary conditions. Record the scope and findings of the review. Expert review is optional for this reconstruction task. **Dependencies:** RQ-00.

**29 November 2026.** RQ-01 complete. The proof records and comparison were checked by a separate AI reviewer, and the identified corrections were incorporated. The user waived expert review as a prerequisite and deferred Wall’s thesis. Theorem-level Lean formalization remains a separate task.

### LEAN-01 — Establish a reproducible formalization baseline
- [x] Add a project-local Lean/Lake configuration pinned to Lean 4.35.0 and Mathlib v4.35.0, plus a checksum-verifying Apple Silicon bootstrap script.
- [x] Run the bootstrap where GitHub downloads are available; capture Lean/Lake versions and a successful `lake build`.
- [x] Add the Lake root module and fix the initial compile errors; `Normality.Definitions` now compiles.
- [x] Formalize and compile the elementary bound `occurrenceCount_le_starts`.
- [x] Clean up the `module`-system warning and add finite-count/boundary lemmas before attempting theorem-level results: monotonicity in the prefix and the bound for an interval of consecutive starts are compiled.
- **Baseline deliverable:** reproducibly building project in `lean/` with verified definitions (complete). **Next gate:** add proven elementary lemmas and then theorem-level declarations linked to the text notes; no theorem counts as formalized based only on a scaffold. **Dependencies:** RQ-01 proof notes for theorem-level formalization.

### RQ-02 — Can combinatorial counting criteria be made more general?
**Status (29 November 2026):** complete as a literature-calibrated criterion and proof reconstruction; no novelty claim. The arbitrary-prefix proof, count-based certificate, literature comparison, and controls are in [RQ-02-counting](notes/RQ-02-counting.md).
- [x] Prove a fixed-word concentration bound for uniformly sampled m-digit strings, accounting for overlap via residue classes. See [RQ-01 §6](notes/RQ-01-proof-reconstructions.md#6-copeland-e%C5%93rds-theorem).
- [x] Reconstruct Copeland–Erdős, including arbitrary prefixes and the density threshold. Derive the count-based sufficient condition from the digit-mass lemma.
- [x] Compare established generalizations for polynomial values, arithmetic functions, and repeated terms; test biased, periodic, sparse-zero, and normal-source controls. Pollack–Vandehey is a close published precursor; Bugeaud’s repetition theorem changes the concatenation; polynomial-value results require separate digit estimates.
- **Deliverable:** `RQ-02-counting.md` with the count-based criterion, complete prefix proof, literature comparison, and controls. **Gate:** the bad-index condition is independently verifiable from arithmetic estimates, and the proof covers every prefix length. **Dependencies:** RQ-01. No new-literature novelty is claimed.

### RQ-03 — What arithmetic information supplies the missing digit-distribution estimates?
- [x] Review Davenport–Erdős and modern arithmetic-function constructions. Derive at least one nontrivial estimate for internal digits of polynomial values; the square estimate is a local corollary of Nakai–Shiokawa (1992), not a new theorem.
- [x] Identify the mechanism: digit-length bands, periodic interval tests, Fourier approximation, and polynomial exponential sums; arithmetic-function results instead use density-zero exceptional preimages and growth control.
- [x] Test transfer to the distinct polynomial sequence $n^2+n$ using the same published theorem, and compare with Pollack–Vandehey’s arithmetic-function framework. Growth alone does not transfer the estimate to $\varphi(n)$.
- **Deliverable:** `RQ-03-arithmetic-concatenation.md` with one validated special case or a precise obstacle. **Gate:** no transfer based solely on growth or irrationality. **Dependencies:** RQ-02.

**29 November 2026.** RQ-03 complete at the calibrated-special-case gate. The note derives a fixed-base, fixed-word aggregate discrepancy $O_{b,k,w}(X)$ for internal occurrences in $n^2$ and $n^2+n$ from Nakai–Shiokawa’s Theorem on p. 272. It distinguishes this signed aggregate estimate from a bound on individually atypical terms, compares Davenport–Erdős and Pollack–Vandehey, and records why no corresponding quantitative estimate for $\varphi(n)$ follows from growth. No novelty claim is made.

## P1 — Series-based and analytic investigations

### RQ-04 — Under what conditions does an infinite arithmetic series generate a normal number?
- [x] Read the local Stoneham (1973) and Bailey–Crandall (2002) sources. Audit the existing all-prefix Stoneham reconstruction and its fixed-frequency, modular-order and tail/carry steps; specialize it to $\alpha_{2,3}$.
- [x] Analyze $F=\sum_j u_j/(q_jb^{m_j})$: distinguish tail/carry control from local rational-orbit discrepancy and arbitrary incomplete prefixes. Record the exact obstacle for unrestricted denominators and numerators.
- [x] State and apply Bailey–Crandall’s explicit exponent-growth criterion for the restricted family $u_j=1$, $q_j=c^{n_j}$ with fixed $c$ coprime to $b$. Test repeated and sparse $q_j=1$ controls, which are nonnormal.
- **Deliverable:** [RQ-04-series-criterion.md](notes/RQ-04-series-criterion.md) with precise hypotheses, source-based criterion, Stoneham specialization, controls and the remaining general-family gap. **Gate:** no circular equidistribution assumption; preserve carries and arbitrary truncation endpoints. **Dependencies:** RQ-01.

**29 November 2026.** RQ-04 complete as a literature-calibrated result for a restricted series family. Bailey–Crandall’s Theorem 4.8 gives a sufficient condition in terms of exponent gaps, and Corollary 4.9(i) covers Stoneham numbers. The local RQ-01 derivation supplies the fixed-frequency arbitrary-prefix and tail audit for $\alpha_{2,3}$. The arbitrary $(u_j,q_j,m_j)$ family remains open; the note states the missing incomplete exponential-sum and carry bounds. No novelty claim is made.

### RQ-05 — How do denominator sequences affect digit distribution?
- [x] Characterize rational period words via $p b^j\bmod q$ and prove the period-length formula; full-period counts reduce exactly to interval discrepancy of the multiplicative subgroup orbit.
- [x] Extend incomplete-orbit control beyond the fixed-power family $q=c^j$ (fixed $c\perp b$), for which RQ-01 already proves a fixed-frequency bound uniform in every partial length. Start with prime powers/primitive-root or another explicitly chosen varying-modulus family; keep the frequency, modulus, and cutoff dependence explicit, or record a precise obstruction.
- [x] Compare b-normal Stoneham constants with their non-normality in base bc (start with α₂,₃ in base 6); isolate a conditional transfer requirement and test it against the known series.
- **Deliverable:** `RQ-05-denominators.md` with a table of residue estimates and counterexamples. **Gate:** long periods alone must not be treated as uniform distribution. **Dependencies:** RQ-04.

**29 November 2026.** The [RQ-05 note](notes/RQ-05-denominators.md) proves the exact rational word/residue reduction, the multiplicative-order period formula, primitive-root and prime-power full-period counts, and the $q=b^m-1$ long-period counterexample. It also records the fixed-frequency all-partial-length estimate already proved for $q=c^j$ in RQ-01/Bailey–Crandall. The remaining gap is extension beyond that fixed-power family. The note contrasts the binary all-prefix proof and base-six forced-zero obstruction for $\alpha_{2,3}$. No new literature theorem or novelty claim is asserted.

**29 November 2026 — obstruction gate.** The open checkbox is closed at its stated alternative gate, not as a generalization: for every fixed base $b\ge2$, $q=b^m-1$ has period $m$ but the expansion of $1/q$ has exactly one digit $1$ per period. Thus long order and complete-period length alone cannot yield balanced frequencies; no uniform incomplete-orbit bound for varying moduli is claimed. The beyond-fixed-power estimate remains a research gap.

### RQ-06 — Which lacunary-sum conditions guarantee pointwise cancellation?
- [x] Reconstruct Weyl and the mean-square Borel/DEL proofs, including interpolation; distinguish their almost-everywhere scope from pointwise Weyl sums.
- [x] For fixed $x$, derive the shifted correlations of $z_n=e(hb^nx)$ and prove the finite-shift van der Corput reduction. The resulting correlation condition is equivalent in strength to Weyl cancellation unless independently estimated.
- [x] Seek an independently proved fixed-point estimate for a structured class beyond the already known Stoneham family, or isolate the exact obstacle; validate against rational and Liouville controls. A metric-only theorem is not a pointwise condition.
- **Deliverable:** `RQ-06-lacunary.md` with theorem, explicit dependence of constants and pointwise vs metric distinction. **Gate:** any o(N) bound must be proved independently and apply to every fixed nonzero h. **Dependencies:** RQ-01; RQ-04 helpful.

**29 November 2026.** The [RQ-06 note](notes/RQ-06-lacunary.md) reconstructs Weyl, the square-subsequence mean-square proof and interpolation, and Davenport–Erdős–LeVeque’s metric summability criterion. It derives the exact shifted phase $h(b^r-1)b^n x$ and proves the fixed-shift differencing implication. Rational and sparse Liouville controls fail pointwise cancellation; the Stoneham example satisfies the condition through the independently audited RQ-01 bound. A broader independently checkable pointwise class has not been found, so RQ-06 remains open at that subtask.

**29 November 2026 — obstruction gate.** The checkbox is closed through the permitted alternative: after fixed-shift differencing, the required correlations still need independent cancellation estimates; without them this is equivalent in strength to the original fixed-point Weyl-sum problem. Metric Borel/DEL results do not supply those estimates for a prescribed point. Rational and sparse Liouville controls and the checked Stoneham positive case are retained. The broader pointwise-class question remains open.

### RQ-07 — Which perturbations of multiplication maps generate equidistribution?
- [x] Derive the exact recurrence-to-series reduction for $y_n=\{by_{n-1}+r(n)\}$ and quantify the orbit error when $r(n)\to0$.
- [x] Construct the rational counterexample $r(n)=b^{-n}$ and analyze eventual-zero periodic forcing, sparse Liouville forcing, and $r(n)=1/n$.
- [x] State the exact normality-transfer lemma and check a structured forcing coding the established Stoneham constant; explicitly leave the rational-function example unresolved.
- **Deliverable:** `RQ-07-perturbed-dynamics.md` containing the proof reduction, counterexamples, and a candidate lemma or precise obstacle. **Gate:** equidistribution cannot be assumed or derived only from expansion/chaos. **Dependencies:** RQ-04, RQ-06.

**29 November 2026.** The [RQ-07 note](notes/RQ-07-perturbed-dynamics.md) proves $y_n=\{b^n x-\tau_n\}$ with $x=y_0+\sum_jr(j)b^{-j}$ and $|\tau_n|\le\sup_{j>n}|r(j)|/(b-1)\to0$. Thus the recurrence is equidistributed exactly when its encoded point is base-$b$ normal. Rational $r(n)=b^{-n}$ and sparse Liouville forcing refute a decay-only claim; periodic and $1/n$ forcing are separately scoped; Stoneham provides a checked positive example. This is an exact reduction, not a new normality criterion.

### RQ-08 — What is the weakest usable arithmetic condition for simple normality?
- [x] Survey the checked algebraic complexity result and normal/nonnormal transcendental examples; separate occurrence, lower density, convergence, subsequences, and full block frequencies.
- [x] Test irrationality exponent, radix-aligned approximation, and residue-count ideas against rational, sparse, and simply-normal periodic controls; identify the exact limitation.
- [x] State the all-prefix, per-digit bound sufficient for simple normality and explain why it does not extend to length-$k$ words without additional estimates.
- **Deliverable:** `RQ-08-simple-normality.md`. **Gate:** prove a new-to-project implication or identify a rigorous limitation; no claim that irrationality exponent alone suffices. **Dependencies:** RQ-01, RQ-05.

**29 November 2026.** The [RQ-08 note](notes/RQ-08-simple-normality.md) records the algebraic factor-complexity bound $p_x(k)/k\to\infty$ (Adamczewski–Bugeaud, Theorem 1), which supplies no digit-frequency estimate, and contrasts sparse nonnormal Liouville numbers with absolutely normal Liouville numbers. It proves that $\mu(x)=\infty$ alone does not decide normality, derives the limited zero-run information from radix-aligned approximation, and distinguishes digit frequency from block normality using $1/3$ in base 2. An all-prefix residue-count bound is stated as a sufficient certificate, but no independent arithmetic proof of it for a new constant was found. This meets the task's limitation gate; no novelty claim is made.

### P1 open carry-forward items

These are scoped gaps, not prerequisites for reading the independent P2 literature. Carry them explicitly into any synthesis or proposed theorem:

- **RQ-04:** arbitrary varying $(u_j,q_j,m_j)$ still needs incomplete-orbit cancellation and a tail/carry bound at every prefix.
- **RQ-05:** fixed powers $q=c^j$ have an established partial-sum estimate; extension beyond that family to a useful varying-modulus sequence remains open.
- **RQ-06:** no independently verified pointwise cancellation class beyond the already known Stoneham family has been produced; metric estimates do not fill this gap.
- **RQ-07:** the forcing $r(n)=1/n$ reduces to the base-$b$ distribution of $-\log(1-b^{-1})$, which is unresolved here.

Before RQ-12, either solve a scoped item or state it as an explicit hypothesis and assess whether the candidate theorem remains useful. Do not silently broaden a source theorem's denominator family or pointwise scope.

## P2 — Independent mathematical perspectives and synthesis

**P2 entry and carry-forward rule.** RQ-05 and RQ-06 remain open in their broad forms, but their exact formulas and missing estimates are now documented. Their open extension goals do not block RQ-09's invariant-measure survey or RQ-10's automata survey; the foundational Weyl/orbit material required by those tasks is already in RQ-01/RQ-06. Before RQ-12 selects a theorem candidate, revisit both gaps: either close a scoped subproblem or carry each as an explicit hypothesis/limitation. Do not treat Bailey–Crandall's fixed-power estimate as a bound for arbitrary denominators, or a metric theorem as pointwise evidence.

**Suggested sequence:** RQ-09 and RQ-10 are independent conceptual surveys; RQ-11 is an empirical support task and may proceed after its exact controls/configuration are fixed. RQ-12 is the synthesis gate and should follow RQ-09–RQ-11 plus an explicit disposition of the P1 carry-forward items. RQ-13 is downstream of a literature-checked RQ-12 candidate, not an open-ended search for a proof of $\pi$.

### RQ-09 — Can invariant-measure arguments rule out non-uniform limiting distributions?
- [x] Reuse and source-check the RQ-01 orbit-invariance and maximum-entropy reconstructions; focus on what additional invariant-measure hypotheses could distinguish Lebesgue measure from nonuniform limits.
- [x] Study Furstenberg's ×2,×3 conjecture and Rudolph–Johnson/Host-type theorems; list exact hypotheses.
- [x] Investigate a structured family of points or measures where extra invariance or entropy is independently justified. Produce a counterexample to the assumption that T_b invariance alone forces Lebesgue measure.
- **Deliverable:** `RQ-09-invariant-measures.md`. **Gate:** do not assert joint invariance or positive entropy without proof. **Dependencies:** RQ-01, RQ-06.

**29 November 2026.** Completed at the scope gate. Single-map invariance and positive entropy each admit explicit non-Lebesgue counterexamples. Rudolph–Johnson's joint hypotheses are recorded; Host's primary abstract is access-limited and no stronger statement is used. See [RQ-09](notes/RQ-09-invariant-measures.md).

### RQ-10 — How do finite-state predictability and normality behave under transformations?
- [x] Reconstruct finite-state incompressibility and Agafonov selection. Distinguish finite-state selection, general computable selection, and current-symbol selection.
- [x] Survey preservation under rational affine maps, sparse edits and nonlinear maps; classify proved cases and counterexamples.
- [x] Propose one restricted transformation class with verifiable conditions; seek a proof or counterexample using entropy/automata.
- **Deliverable:** `RQ-10-finite-state.md`. **Gate:** precise computational model and transformation assumptions; no finite ML experiment treated as proof. **Dependencies:** RQ-01.

**29 November 2026.** Completed at the restricted-transformation gate. Agafonov selection, finite-state incompressibility, rational affine maps and zero-density edits are kept within their stated models; a current-symbol selector is an explicit counterexample to broader preservation. See [RQ-10](notes/RQ-10-finite-state.md).

### RQ-11 — Which features distinguish normal series from similar non-normal series?
- [x] Build a reproducible exact-arithmetic experiment suite, covering controls from the [experiments page](../wiki/14-experiments.md).
- [x] Compare digits, block entropy and quantized finite-orbit discrepancy on known cases; log tail bounds, checksums, failure modes and precision limits. Broad modular-period comparisons and exact infinite-orbit discrepancy remain outside this first reproducible run.
- [x] Treat observations as finite controls only; no hypothesis about an unknown constant is advanced.
- **Deliverable:** `RQ-11-experiments.md`, local code, configuration, results, and checksum records. **Gate:** results reproducible; finite evidence labelled empirical. **Dependencies:** RQ-04, RQ-05.

**29 November 2026.** Completed as a reproducible finite-control suite. Exact interval arithmetic certifies Liouville and Stoneham prefixes; finite statistics are explicitly non-probative. The documented scope gaps are carried into RQ-12. See [RQ-11](notes/RQ-11-experiments.md).

### RQ-12 — Can Stoneham-type proofs yield broader arithmetic-series families?
- [x] Compare the criteria/obstacles from RQ-04–RQ-11 with existing Stoneham, Korobov, and Bailey–Crandall results, including recent work on sums of Stoneham constants.
- [x] Select one small parameterized extension with a clearly specified arithmetic novelty gap. Revisit the RQ-05 incomplete-orbit and RQ-06 pointwise gaps explicitly; try special cases, degenerate cases, and possible counterexamples first.
- [x] Audit a complete externally circulated two-sum proof, with quantitative estimates and a dependency graph. For the next $r\ge3$ extension, isolate the denominator-survival lemma still missing; do not promote a heuristic.
- **Deliverable:** `RQ-12-candidate-theorem.md`, proof or counterexample, literature comparison and independent review. **Gate:** genuinely new claim only after checking prior art and proof. **Dependencies:** RQ-04, RQ-05, RQ-06; RQ-07/RQ-11 where relevant.

**29 November 2026.** Completed as a literature-and-synthesis gate, not as a new project theorem. An AI-authored GitHub manuscript (R74) claims the general two-Stoneham sum theorem posed by Bailey–Borwein; a separate proof-text audit found no fatal gap, but the work remains an unreviewed preprint and its Lean companion was not verified. The narrowed follow-up is a fixed finite positive weighted sum with $r\ge3$; the exact bottleneck is reduced-denominator growth for the rational truncations. The P1 gaps remain explicitly delimited in [RQ-12](notes/RQ-12-candidate-theorem.md).

## P3 — Classical-constant transfer and verification

P3 begins only after P2 has identified and literature-checked a candidate lemma. It is a conditional transfer stage, not an instruction to claim normality for a classical constant. If the candidate is blocked by an unproved hypothesis, document the conditional result and stop at that obstacle.

### RQ-13 — Can a validated new lemma transfer to a classical constant?
- [x] Read the local BBP and Bailey–Crandall sources at the theorem, recurrence, and transfer sections. State exact conditions; verify the recurrence for $\pi$ in base 16 and the equivalence of base 16 and base 2 normality.
- [x] Map every hypothesis of the candidate lemma from RQ-12 onto the actual $\pi$ formula. Produce a table of established, unknown and false hypotheses. If any hypothesis is unknown, isolate it as an open subproblem rather than assuming it.
- [x] Record the rigorous conditional implication and exact obstruction. A new unconditional bound is not obtained; Hypothesis A remains the missing conjectural step, and the Stoneham-sum candidates do not match the $\pi$ forcing.
- **Deliverable:** `RQ-13-pi-transfer.md` with conditional implications and unresolved steps; if a full proof is claimed, include exact base, full proof, novelty review and independent expert review.
- **Gate:** do not mark π normal in the ledger unless a complete, checked proof is available. **Dependencies:** RQ-00, RQ-01, RQ-12 and the applicable specialist tasks.

**29 November 2026.** Completed as a conditional transfer audit. The BBP identity yields the exact rational-polynomial recurrence; its degree/nonsingularity assumptions hold and the omitted tail tends to zero. Hypothesis A would imply base-16 and hence base-2 normality, but Hypothesis A is open. The stronger exact-digit recurrence claim is separately labelled conjectural in Bailey–Crandall. See [RQ-13](notes/RQ-13-pi-transfer.md); T27 and T29 remain open.

## P4 — Optional formalization and reproducibility

This phase is a supporting verification lane, not a prerequisite for the mathematical claims in P1–P3. Formalize only after the text statement and proof audit are stable; distinguish machine-checked components from analytic steps that remain informal.

### LEAN-02 — Formalize one stable local result
- [x] Select one scoped lemma from the completed notes whose definitions and proof dependencies are available in Mathlib; write the exact theorem statement and imports before formalizing.
- [x] Prove the chosen result without `sorry` or unreported axioms, connect its Lean file to the text note, and record the exact Lean/Mathlib versions and successful build.
- [x] Keep the formalized finite-prefix dependency lemma separate from the unformalized asymptotic zero-density transfer theorem.
- **Deliverable:** one Lean file, proof-dependency note, and reproducible build record. **Dependencies:** stable RQ note; LEAN-01 baseline.

**29 November 2026.** Formalized that the first $N$ length-$k$ block-occurrence tests depend only on the first $N+k$ stream symbols. The checked file is `lean/Normality/PrefixStability.lean`, imported by the root module; full `lake build` succeeded on Lean 4.35.0 / Mathlib v4.35.0. This is a finite combinatorial component of RQ-10, not the asymptotic sparse-edit theorem or a normality theorem. See ledger T40 and the Lean guide.

### LEAN-03 — Formalize the established theorem ledger

- [x] Inventory every established or locally derived theorem in `research/THEOREM-LEDGER.md`; distinguish proved results from open/candidate statements and definitions.
- [ ] Formalize each proof-bearing ledger result in dependency order, or record a precise Mathlib/library or foundational-analysis blocker for any result not yet formalized. Never encode an unproved result as an axiom.
- [ ] Compile after each module and keep the theorem ledger's Lean status synchronized with declarations that actually build.
- [x] Formalize the finite window-to-edit-set bound: affected length-$k$ starts below $N$ are at most $k$ times the number of edited coordinates below $N+k$ (T42).
- [x] Formalize the fixed-$k$ density-zero limit and transfer of fixed-word frequencies for T08.
- [x] Formalize invariance of weak subsequential orbit-measure limits for T20.
- [x] Formalize the exact recurrence, vanishing-tail estimate and circle equidistribution transfer for T26.
- [x] Verify and integrate T36. The pinned module and root builds and the 13 public theorem axiom checks pass. [Proof, scope review and evidence](notes/LEAN-03-concatenation.md).
- [x] Formalize T11 and T10 independently of RQ-15.03. The fixed-word power saving, selected-index limit, T36 transfer and canonical-digit bridge pass the pinned root build and axiom checks. [Proof and evidence](notes/LEAN-03-classical-concatenation.md).
- [x] Formalize T14. Base-six zero runs for Stoneham’s α₂,₃ contradict the simple-normality limit. The pinned build and five axiom checks pass. [Proof and self-audit](notes/LEAN-03-stoneham-base-six.md).
- [x] Check the current batch in the pinned root build and combined axiom audit. T18, T19, T34 and T38 meet their full-statement gates. [Verification](notes/LEAN-03-batch-verification.md).
- [x] Verify T25 via Gauss-map ergodicity and the pointwise Birkhoff theorem. [Proof and checks](notes/T25-source-map.md).
- [x] Verify T06. Uniform cross-base decay and the simultaneous nested-cell construction realize the exact saturated spectrum. [Proof and checks](notes/T06-source-map.md#7-december-2026--full-spectrum-theorem-verified).
- [x] T23 subtask: prove the canonical-digit, integer-part and linear-form bridges and the divergence theorem conditional on R18 Theorem 5 at β = b. Focused build, split root check and 17 axiom checks pass. [Proof note](notes/T23-source-map.md#7-december-2026--canonical-digit-bridge-and-conditional-theorem).
- [x] Complete T23. Import and audit the pinned R92 stammering criterion, discharge the arithmetic hypothesis and verify canonical factor complexity divergence. [Proof and checks](notes/T23-source-map.md#7-december-2026--unconditional-theorem-verified).
- [x] T22/T15 drafts built: all eight modules pass the pinned build and 42 standard-axiom checks. [Evidence](checks/T22-T15-axioms.txt)
- [x] T22: R17 Lemma 4 ported from PaperLib R95 (built, standard axioms). [Port](../lean/PaperLib/README.md)
- [x] T22: non-effective R17 construction, `exists_absolutelyNormal_liouville` (standard axioms). [Evidence](checks/T22-bugeaud-axioms.txt)
- [x] T22: effective witness `effX` is absolutely normal and Liouville; prefixes are the executable `effPrefix`. [Evidence](checks/T22-effective-axioms.txt)
- [x] T22: `Computable (binaryNormalityPrefix effX)` (`R17EffectivePrimrec`, standard axioms).
- [x] **T22 complete:** bridge `TM2Bridge.tm2Computable_of_computable` proved; `t22_computable_absolutelyNormal_liouville` and `effX_t22` (standard axioms; root gate passed). [Axioms](checks/T22-final-axioms.txt) · [Root build](checks/T22-root-build.txt) [Obligations](notes/T22-source-map.md#7-december-2026--assembly-shared-refinement-lemmas-and-the-bluhm-dependency)
- [ ] T15 remaining: R15 Lemmas 2.4–2.6, t-sequences, Theorem 3.9, polynomial-time TM2 witness with separate operation, bit-length and simulation bounds. [Obligations](notes/T15-source-map.md#7-december-2026--shared-discrepancy-and-refinement-lemmas-cost-model-separated)
- [x] Verify T12 and T37. The polynomial normality and quadratic fixed-word error theorems passed the pinned scoped root build and combined axiom audit. [Verification](notes/T12-polynomial-concatenation.md#integrated-verification--7-december-2026).
- [x] Verify T21. Schmidt decay, the metric step and a countable intersection prove simultaneous Cantor-measure normality in the independent bases. [Proof and checks](notes/T21-source-map.md#7-december-2026--cancellation-and-simultaneous-normality).
- [ ] Complete the remaining three established or derived rows. Checked support and the exact outstanding proofs are in the [draft queue](notes/LEAN-DRAFT-QUEUE.md).
- [x] Formalize T13 for every coprime pair. The modular progression, fixed-frequency incomplete-range estimate, arbitrary-prefix transfer and binary specialization pass the pinned build and axiom checks. [Proof and review](notes/LEAN-03-stoneham-normality.md).
- **Deliverable:** a coverage matrix under `research/notes/`, incremental Lean modules, and reproducible full builds. This is a multi-session program; the formalization of an open conjecture is not promised. **Dependencies:** LEAN-01; stable text proofs and exact theorem scopes.

**29 November 2026 — coverage audit and first LEAN-03 lemma.** Five checked local declarations compiled: `occurrenceCount_le_starts`, `occurrenceCount_mono`, `occurrenceCount_interval_le`, `occurrenceCount_eq_of_prefix_eq`, and `occurrenceCount_le_add_changedStarts`. T32, T33, T40, and T41 are linked as Lean-verified ledger results. See [LEAN coverage audit](notes/LEAN-COVERAGE.md).

**30 November 2026 — LEAN-03 finite edit-window bound.** Added `changedStarts_card_le_mul_changedPositions_card`, linked as T42, proving the finite bound by mapping each affected start injectively to its edited coordinate and offset. The module and full root build pass on Lean 4.35.0 / Mathlib v4.35.0 (9,051 jobs). The fixed-`k` density-zero limit and T08 frequency transfer remain open. See [LEAN-03 note](notes/LEAN-03-edit-windows.md) and the updated [coverage matrix](notes/LEAN-COVERAGE.md).

**2 December 2026 — T08 verified for symbolic streams.** The fixed-shift density limit transfers each fixed word's limiting frequency in either direction. Lean 4.35.0 / Mathlib v4.35.0 verified the module and full build (9,052 jobs). See the [proof and audit](notes/LEAN-03-edit-windows.md).

**2 December 2026 — T20 verified.** The empirical-orbit average telescopes on bounded continuous tests. Lean proves invariance of any given weak subsequential limit, with a specialization to the fixed-base circle map. See the [proof and audit](notes/LEAN-03-orbit-measures.md).

**2 December 2026 — T26 verified.** The exact geometric tail and circle-distance bound give transfer of weak convergence and equidistribution. The [proof record](notes/LEAN-03-perturbed-orbit.md) gives interpretations and verification scope.

**4 December 2026 — six additional entries verified.** The root build and axiom audit cover T02, T05, T07, T09/T31, and T17. HOT-03’s finite-union bound is included. The remaining 20 established or derived rows include Long’s criterion and the concatenation theorems. [Proofs and reviews](notes/LEAN-03-normality-core.md) · [Coverage](notes/LEAN-COVERAGE.md).

**4 December 2026 — T35 verified.** Long’s equivalence, the finite-set counterexample, and FOU-04 prefix interpolation pass the pinned builds and axiom audits. Exceptional digit mass now has a checked term-internal estimate for T36. [Proofs and checks](notes/LEAN-03-long-and-prefix-interpolation.md).

## P5 · π normality research with required Lean verification

### RQ-14 · Parallel research routes to π normality

- [x] Review the wiki, research notes, proof coverage and primary literature. Record the [research routes and missing links](notes/RQ-14-pi-normality-roadmap.md).
- [x] Define canonical real digits and both normality targets. Prove the orbit shift, finite prefix identity and half-open floor interval (T43).
- [x] Finish the word encoding and exact occurrence/interval counts (T44).
- [x] Verify the general forced-orbit tail and weak distribution transfer (T26).
- [x] Verify Wall's equivalence (T03), rational nonnormality (T01), and the BBP identity and forced circle orbit (T45).
- [x] Verify Weyl's criterion, the signed BBP residues and the base-16 cancellation criterion (T04, T48).
- [x] Verify the finite weighted van der Corput bound with exact radix lags (T53, FOU-05) and joint invariance of given weak rectangular limits (T54, RIG-02).
- [x] Verify finite-attractor rationality and BBP exclusion (T55, REC-02), the conditional BBP normality implication (T56, REC-04), and dense-orbit word occurrence (T57, REC-05).
- [x] Verify the finite endpoint-circle error bound, exact BBP integer certificate, and constrained radix approximations (T58–T60).
- [ ] Continue the [ready parallel tasks](notes/RQ-14-pi-normality-roadmap.md#start-here), including Fourier correlations, finite attractors, Bellard's series, hot spots, modular obstructions, Diophantine bounds, joint orbits and base classes.
- [ ] Follow each route's dependencies in the [detailed task list](notes/RQ-14-parallel-todos.md). Use its open-question paragraphs to track what remains to connect the verified results to π.
- [ ] Obtain a verified result for π in a specified base, or a verified disproof. For absolute normality use the independent-base and power-class tasks in the same list.

Every accepted mathematical step in P5 requires a named Lean declaration, a successful pinned root build and an axiom audit. Conditional steps retain their hypotheses. The earlier optional verification policy applies to its historical phase only.

## P6 · External formalization audit and compatibility

### RQ-15 · Local integration of external research

RQ-14 remains the mathematical roadmap. RQ-15 records external evidence, compatibility and genuinely additional criteria; it does not restart completed results or duplicate RQ-14 obligations. The [external audit](notes/RQ-15-external-audit.md) is the source-status record. “Mapped” rows keep the original task authoritative; their mathematical gates remain open there.

| Proposed ID | Disposition / authoritative task | Deliverable and acceptance gate |
|---|---|---|
| RQ-15.01 | External definition audit | Exact upstream source/revision, PR history, digit convention, empty-word and base-guard comparison; source-check only. |
| RQ-15.02 | New compatibility bridge | Named Lean equivalence with the exact pinned definition, finite count equality, successful root build and axiom audit. No conjecture imported. |
| RQ-15.03 | External proof reproduction; access-dependent | Obtain actual Prove2Me/xiangyazi24 proof source, revision, license and toolchain; inspect theorem hypotheses, compile, audit dependency axioms. Displayed statements/badges do not meet the gate. Local T10/T11 proofs are verified independently under LEAN-03. This task tracks reproduction of the external source. |
| RQ-15.04 | New one-sided C=1 criterion | Prove finite frequency partition for N>0, derive convergence from eventual one-sided bounds for every fixed word, and compile/audit. This elementary criterion does not close HOT-03/T31 for a general constant C. |
| RQ-15.05 | Lean-verified as T49 | Exact same-start prefix marginalization and the cofinal word-length criterion are proved in `PrefixMarginals.lean`. Distinct from BAS-07/T35, which concerns aligned digits in powers of a base. No joint k,N limit; [proof and checks](notes/RQ-15-prefix-marginals.md). |
| RQ-15.06 | Lean-verified as T50 | Same-index substitutions beyond a fixed prefix reuse T08. Exact count splitting and the bound by the deleted prefix length give full deletion and prepending invariance. [Proof and checks](notes/LEAN-prefix-and-radix.md). |
| RQ-15.07 | Mapped: T05/T06/T14 and BAS-01–07 | Preserve independent base classes; existing RQ-05 Stoneham control and R09/R51 give obstructions. T06 verifies exact spectrum prescription for unions of common-power classes. [Proof and checks](notes/T06-source-map.md#7-december-2026--full-spectrum-theorem-verified). |
| RQ-15.08 | Mapped: RQ-07/RQ-13, T26/T29/T45, REC-02–04 | T55 verifies finite-attractor exclusion and T56 the implication from the explicit BBP dichotomy in base 16. Hypothesis A and the stronger exact recurrence-digit agreement remain open. |
| RQ-15.09 | Mapped: R78 and ALT tasks | Record the precise Machin-family restriction; no global impossibility claim about decimal BBP algorithms. |
| RQ-15.10 | Mapped: REC-05, DIO, HOT, EMP-03 | T57 verifies word occurrence for a dense orbit. Establishing density or frequency bounds for π and using them in a disproof criterion remain separate tasks. |
| RQ-15.11 | New failed-approach registry | Preserve counterexamples/barriers with sources, verification scope and explicit repair tasks. |
| RQ-15.12 | Local dependency audit | Audit every new public declaration and vendored proof, source hash and exact toolchain. This gate covers the RQ-15 import graph, not all external projects. |
| RQ-15.13 | Local contribution compatibility only | Keep the source, license, proof records and reproducible commands local. End-to-end upstream CI and any public contribution are deferred; registration/posting/push require separate authorization. |

- [x] RQ-15.01: audit exact definitions, PR history and public platform claims; retain access failures and historical activity counts as such.
- [x] RQ-15.02: compile the exact-source compatibility bridge (T46), including empty words and the base guard.
- [x] RQ-15.04: compile the one-sided criterion and finite partition (T47); independent hypothesis verification for π remains open.
- [x] RQ-15.11: establish the source-linked failed-approach registry.
- [x] RQ-15.12: complete the local RQ-15 root build and all twelve new/vendor declaration axiom checks; obtain separate scope review.
- [x] RQ-15.13: retain a local source/license/proof/check package. This gate makes no external CI or public contribution claim.
- [ ] Reproduce an external classical proof when source becomes accessible (RQ-15.03).
- [x] Formalize prefix marginalization and the unbounded-length symbolic criterion (RQ-15.05, T49). [Proof and scope](notes/RQ-15-prefix-marginals.md).
- [x] RQ-15.06: specialize T08 to streams agreeing outside a finite prefix and prove the separate count comparison for prefix deletion and prepending (T50). [Proof and checks](notes/LEAN-prefix-and-radix.md).
- [ ] Continue mapped mathematical tasks in RQ-14/LEAN-03 under their existing IDs.

**Verified checkpoint (2 December 2026):** the root build passed with 9,064 jobs; all twelve declaration audits list only the three standard foundational axioms. [Evidence](checks/RQ-15-root-build.txt) · [Axioms](checks/RQ-15-axioms.txt) · [Separate review](notes/RQ-15-review.md).

**Validation checkpoint (3 December 2026):** T49 is now integrated; the current root build passed with 9,069 jobs and all fourteen RQ-15/vendor axiom outputs use only the standard foundational axioms. [Plan validation](notes/RQ-15-plan-validation.md) · [fresh build](checks/RQ-15-plan-validation-2026-12-03-integrated-build.txt) · [fresh axioms](checks/RQ-15-plan-validation-2026-12-03-integrated-axioms.txt).

The RQ-15 parent stays open for external proof reproduction (.03). T50 verifies the explicit finite-prefix invariance obligations (.06). Mapped research directions retain their own open mathematical gates. Platform-reported results belong in the external evidence register of the theorem ledger, outside the local Lean-verified theorem count.

## Suggested first assignment to a coding/research agent

Use the current task in [CONTINUE.md](../CONTINUE.md). The local backlog and research log record the earlier calibrations.
