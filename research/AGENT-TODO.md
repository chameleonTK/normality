# Research-agent TODO — potential questions before approaching π

[Home](../README.md) · [Agent operating instructions](../AGENTS.md) · [Theorem ledger](THEOREM-LEDGER.md) · [Log](LOG.md)

**Purpose:** move from validated existing mathematics to potentially novel, narrowly scoped normality theorems. All research tasks are initially open. RQ identifiers are stable. The broad themes may include solved special cases; each requires a literature/novelty check before a new claim. Priority P0 is prerequisite, P1 is core exploratory research, P2 is advanced or contingent. A negative result with rigorous evidence is a valid deliverable.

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
- [ ] Extend incomplete-orbit control beyond the fixed-power family $q=c^j$ (fixed $c\perp b$), for which RQ-01 already proves a fixed-frequency bound uniform in every partial length. Start with prime powers/primitive-root or another explicitly chosen varying-modulus family; keep the frequency, modulus, and cutoff dependence explicit, or record a precise obstruction.
- [x] Compare b-normal Stoneham constants with their non-normality in base bc (start with α₂,₃ in base 6); isolate a conditional transfer requirement and test it against the known series.
- **Deliverable:** `RQ-05-denominators.md` with a table of residue estimates and counterexamples. **Gate:** long periods alone must not be treated as uniform distribution. **Dependencies:** RQ-04.

**29 November 2026.** The [RQ-05 note](notes/RQ-05-denominators.md) proves the exact rational word/residue reduction, the multiplicative-order period formula, primitive-root and prime-power full-period counts, and the $q=b^m-1$ long-period counterexample. It also records the fixed-frequency all-partial-length estimate already proved for $q=c^j$ in RQ-01/Bailey–Crandall. The remaining gap is extension beyond that fixed-power family. The note contrasts the binary all-prefix proof and base-six forced-zero obstruction for $\alpha_{2,3}$. No new literature theorem or novelty claim is asserted.

### RQ-06 — Which lacunary-sum conditions guarantee pointwise cancellation?
- [x] Reconstruct Weyl and the mean-square Borel/DEL proofs, including interpolation; distinguish their almost-everywhere scope from pointwise Weyl sums.
- [x] For fixed $x$, derive the shifted correlations of $z_n=e(hb^nx)$ and prove the finite-shift van der Corput reduction. The resulting correlation condition is equivalent in strength to Weyl cancellation unless independently estimated.
- [ ] Seek an independently proved fixed-point estimate for a structured class beyond the already known Stoneham family, or isolate the exact obstacle; validate against rational and Liouville controls. A metric-only theorem is not a pointwise condition.
- **Deliverable:** `RQ-06-lacunary.md` with theorem, explicit dependence of constants and pointwise vs metric distinction. **Gate:** any o(N) bound must be proved independently and apply to every fixed nonzero h. **Dependencies:** RQ-01; RQ-04 helpful.

**29 November 2026.** The [RQ-06 note](notes/RQ-06-lacunary.md) reconstructs Weyl, the square-subsequence mean-square proof and interpolation, and Davenport–Erdős–LeVeque’s metric summability criterion. It derives the exact shifted phase $h(b^r-1)b^n x$ and proves the fixed-shift differencing implication. Rational and sparse Liouville controls fail pointwise cancellation; the Stoneham example satisfies the condition through the independently audited RQ-01 bound. A broader independently checkable pointwise class has not been found, so RQ-06 remains open at that subtask.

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
- [ ] Reuse and source-check the RQ-01 orbit-invariance and maximum-entropy reconstructions; focus on what additional invariant-measure hypotheses could distinguish Lebesgue measure from nonuniform limits.
- [ ] Study Furstenberg's ×2,×3 conjecture and Rudolph–Johnson/Host-type theorems; list exact hypotheses.
- [ ] Investigate a structured family of points or measures where extra invariance or entropy is independently justified. Produce a counterexample to the assumption that T_b invariance alone forces Lebesgue measure.
- **Deliverable:** `RQ-09-invariant-measures.md`. **Gate:** do not assert joint invariance or positive entropy without proof. **Dependencies:** RQ-01, RQ-06.

### RQ-10 — How do finite-state predictability and normality behave under transformations?
- [ ] Reconstruct finite-state incompressibility and Agafonov selection. Distinguish finite-state selection, general computable selection, and current-symbol selection.
- [ ] Survey preservation under rational affine maps, sparse edits and nonlinear maps; classify proved cases and counterexamples.
- [ ] Propose one restricted transformation class with verifiable conditions; seek a proof or counterexample using entropy/automata.
- **Deliverable:** `RQ-10-finite-state.md`. **Gate:** precise computational model and transformation assumptions; no finite ML experiment treated as proof. **Dependencies:** RQ-01.

### RQ-11 — Which features distinguish normal series from similar non-normal series?
- [ ] Build a reproducible exact-arithmetic experiment suite, covering controls from the [experiments page](../wiki/14-experiments.md).
- [ ] Compare modular periods, tail growth, digits, block entropy and discrepancy on known cases; log failure modes and precision limits.
- [ ] Use observations only to generate a falsifiable hypothesis; attempt counterexamples and then an analytical proof.
- **Deliverable:** `RQ-11-experiments.md`, local code, configuration, results, and checksum records. **Gate:** results reproducible; finite evidence labelled empirical. **Dependencies:** RQ-04, RQ-05.

### RQ-12 — Can Stoneham-type proofs yield broader arithmetic-series families?
- [ ] Compare the criteria/obstacles from RQ-04–RQ-11 with existing Stoneham, Korobov, and Bailey–Crandall results, including recent work on sums of Stoneham constants.
- [ ] Select one small parameterized extension with a clearly specified arithmetic novelty gap. Revisit the RQ-05 incomplete-orbit and RQ-06 pointwise gaps explicitly; try special cases, degenerate cases, and possible counterexamples first.
- [ ] Attempt a complete theorem, with quantitative estimates and a dependency graph. If unsuccessful, isolate the exact missing lemma; do not promote a heuristic.
- **Deliverable:** `RQ-12-candidate-theorem.md`, proof or counterexample, literature comparison and independent review. **Gate:** genuinely new claim only after checking prior art and proof. **Dependencies:** RQ-04, RQ-05, RQ-06; RQ-07/RQ-11 where relevant.

## P3 — Classical-constant transfer and verification

P3 begins only after P2 has identified and literature-checked a candidate lemma. It is a conditional transfer stage, not an instruction to claim normality for a classical constant. If the candidate is blocked by an unproved hypothesis, document the conditional result and stop at that obstacle.

### RQ-13 — Can a validated new lemma transfer to a classical constant?
- [ ] Read BBP and Bailey–Crandall Hypothesis A in full. State exact conditions; verify the recurrence for π in base 16 and the equivalence of base 16 and base 2 normality.
- [ ] Map every hypothesis of the candidate lemma from RQ-12 onto the actual π formula. Produce a table of established, unknown and false hypotheses. If any hypothesis is unknown, isolate it as an open subproblem rather than assuming it.
- [ ] Prefer a rigorous intermediate result: a new bound, a counterexample to an overly broad hypothesis, or a provable family of arithmetic constants. Only attempt a π proof when every required step can be independently established.
- **Deliverable:** `RQ-13-pi-transfer.md` with conditional implications and unresolved steps; if a full proof is claimed, include exact base, full proof, novelty review and independent expert review.
- **Gate:** do not mark π normal in the ledger unless a complete, checked proof is available. **Dependencies:** RQ-00, RQ-01, RQ-12 and the applicable specialist tasks.

## P4 — Optional formalization and reproducibility

This phase is a supporting verification lane, not a prerequisite for the mathematical claims in P1–P3. Formalize only after the text statement and proof audit are stable; distinguish machine-checked components from analytic steps that remain informal.

### LEAN-02 — Formalize one stable local result
- [ ] Select one scoped lemma from the completed notes whose definitions and proof dependencies are available in Mathlib; write the exact theorem statement and imports before formalizing.
- [ ] Prove the chosen result without `sorry` or unreported axioms, connect its Lean file to the text note, and record the exact Lean/Mathlib versions and successful build.
- [ ] If the proof is analytic or uses unavailable infrastructure, isolate elementary formalizable sublemmas and leave the full theorem labelled text-proved, not formalized.
- **Deliverable:** one Lean file, proof-dependency note, and reproducible build record. **Dependencies:** stable RQ note; LEAN-01 baseline.

## Suggested first assignment to a coding/research agent

“Read AGENTS.md and the theorem ledger. Execute RQ-00 and begin RQ-01 by writing a full proof of Wall's equivalence, Borel's theorem and the Piatetski–Shapiro criterion with precise hypotheses and references. Save all notes locally, include a proof-gap audit and update the log. Do not attempt to prove π normal yet. If a source is inaccessible, explicitly note that limitation.”

No tasks have been executed by a background agent. This backlog is a local research plan for future agent sessions.
