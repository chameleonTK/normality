# Research-agent TODO — potential questions before approaching π

[Home](../README.md) · [Agent operating instructions](../AGENTS.md) · [Theorem ledger](THEOREM-LEDGER.md) · [Log](LOG.md)

**Purpose:** move from validated existing mathematics to potentially novel, narrowly scoped normality theorems. All research tasks are initially open. RQ identifiers are stable. The broad themes may include solved special cases; each requires a literature/novelty check before a new claim. Priority P0 is prerequisite, P1 is core exploratory research, P2 is advanced or contingent. A negative result with rigorous evidence is a valid deliverable.

## P0 — Calibration and known proofs

**Session progress (2026-11-28):** RQ-00 source audit is recorded as partial at [RQ-00-literature-audit](notes/RQ-00-literature-audit.md); RQ-01 proof reconstructions are drafted at [RQ-01-proof-reconstructions](notes/RQ-01-proof-reconstructions.md). The primary Copeland–Erdős PDF and accessible Bugeaud chapter were read; Wall thesis and Borel original full proofs were not accessed, and Champernowne/Weyl originals were not fully audited. The Lean 4.35.0/Mathlib v4.35.0 baseline now builds and includes one formally verified elementary occurrence-count lemma; no target theorem has been formalized. Independent mathematical review remains outstanding; neither RQ acceptance gate is met.

**Lean setup progress (2026-11-28):** Added pinned Lean/Mathlib configuration and `lean/bootstrap-macos.sh`; the user ran the bootstrap successfully. After adding the expected root module and fixing decidability/filter namespace issues in the scaffold, `lake build` completed successfully (9,049 jobs). One non-fatal module-system warning remains. The six research theorems are not yet formalized.

### RQ-00 — Audit the mathematical literature baseline
- [ ] Search primary literature for each ledger theorem; distinguish accessible full text from abstract-only records.
- [ ] Record exact theorem numbers, hypotheses, conclusions, known counterexamples and subsequent improvements. Check current normality status of classical constants and relevant new preprints.
- **Deliverable:** `research/notes/RQ-00-literature-audit.md`, updated bibliography/ledger. **Gate:** no unsupported attribution or novelty claim; unresolved items labelled. **Dependencies:** none.

### RQ-01 — Which mechanisms are shared by existing normality proofs?
- [ ] Reconstruct Borel (probability and Fourier), Wall, Weyl, base-power equivalence, and Piatetski–Shapiro; supply complete proofs, not just statements.
- [ ] Reconstruct Champernowne, Copeland–Erdős and Stoneham proof structures; identify lemmas that control all prefixes rather than just convenient endpoints.
- [ ] Compare hypotheses in a matrix: counting, residue structure, concentration, tails, carries, uniformity, and quantifier scope.
- **Deliverable:** `RQ-01-proof-mechanisms.md` plus per-theorem proof notes. **Gate:** independent audit of each nontrivial inference and explicit treatment of boundary conditions. **Dependencies:** RQ-00.

### LEAN-01 — Establish a reproducible formalization baseline
- [x] Add a project-local Lean/Lake configuration pinned to Lean 4.35.0 and Mathlib v4.35.0, plus a checksum-verifying Apple Silicon bootstrap script.
- [x] Run the bootstrap where GitHub downloads are available; capture Lean/Lake versions and a successful `lake build`.
- [x] Add the Lake root module and fix the initial compile errors; `Normality.Definitions` now compiles.
- [x] Formalize and compile the elementary bound `occurrenceCount_le_starts`.
- [ ] Clean up the non-fatal `module`-system warning and add further finite-count/boundary lemmas before attempting theorem-level results.
- **Baseline deliverable:** reproducibly building project in `lean/` with verified definitions (complete). **Next gate:** add proven elementary lemmas and then theorem-level declarations linked to the text notes; no theorem counts as formalized based only on a scaffold. **Dependencies:** RQ-01 proof notes for theorem-level formalization.

### RQ-02 — Can combinatorial counting criteria be made more general?
- [ ] Prove a fixed-word concentration bound for uniformly sampled m-digit strings, accounting for overlap via residue classes.
- [ ] Reconstruct Copeland–Erdős, including arbitrary prefixes and the density threshold. Explore weaker conditions stated as counts of exceptional selected strings rather than total density.
- [ ] Search existing generalizations (polynomials, arithmetic functions, concatenation with repetitions); test a sparse counterexample constructed by selecting strings with biased digits.
- **Deliverable:** `RQ-02-counting.md` with exact candidate lemma and proofs/counterexamples. **Gate:** hypotheses must be independently verifiable and conclusion holds for all prefix lengths. **Dependencies:** RQ-01.

### RQ-03 — What arithmetic information supplies the missing digit-distribution estimates?
- [ ] Review Davenport–Erdős and modern arithmetic-function constructions. Derive at least one nontrivial estimate for internal digits of polynomial values.
- [ ] Identify whether a proof depends on distribution modulo powers of b, leading-digit control, exponential sums, or a density argument.
- [ ] Test whether analogous estimates transfer to a different explicitly specified arithmetic sequence; compare with known literature.
- **Deliverable:** `RQ-03-arithmetic-concatenation.md` with one validated special case or a precise obstacle. **Gate:** no transfer based solely on growth or irrationality. **Dependencies:** RQ-02.

## P1 — Series-based and analytic investigations

### RQ-04 — Under what conditions does an infinite arithmetic series generate a normal number?
- [ ] Study Stoneham and Bailey–Crandall 2002 in full. Reconstruct at least the $\alpha_{2,3}$ case; show all relevant modular order and carry estimates.
- [ ] Analyze the family $F=\sum_j u_j/(q_jb^{m_j})$. Separate tail bounds, local rational period distribution and intermediate-prefix control.
- [ ] Propose a sufficient criterion using explicit arithmetic data (not the desired equidistribution itself); demonstrate applicability to a known normal family. Test q_j=1 and sparse/repetitive choices.
- **Deliverable:** `RQ-04-series-criterion.md` with precise hypotheses, proof or counterexample. **Gate:** avoid circular assumptions, justify carries and arbitrary truncation endpoints. **Dependencies:** RQ-01.

### RQ-05 — How do denominator sequences affect digit distribution?
- [ ] Characterize rational period words via $p b^j\bmod q$; prove the period-length formula and investigate modular subgroup discrepancy.
- [ ] Study prime-power denominators, primitive-root cases and composite denominator obstructions. Quantify distribution over full periods and partial periods separately.
- [ ] Compare b-normal Stoneham constants with their non-normality in base bc (start with α₂,₃ in base 6). Seek a transferable criterion, and check it against known series.
- **Deliverable:** `RQ-05-denominators.md` with a table of residue estimates and counterexamples. **Gate:** long periods alone must not be treated as uniform distribution. **Dependencies:** RQ-04.

### RQ-06 — Which lacunary-sum conditions guarantee pointwise cancellation?
- [ ] Reconstruct Weyl and the mean-square Borel proof, including interpolation. Map the scope of van der Corput, large-sieve, and lacunary estimates from primary literature.
- [ ] For a fixed x, analyze correlations of $z_n=e(hb^nx)$; derive the shifted phases explicitly and determine which estimates remain equivalent to the original problem.
- [ ] Seek one nontrivial, checkable sufficient condition for a structured class of x, validated against rational and Liouville controls; a metric-only theorem must be identified as such.
- **Deliverable:** `RQ-06-lacunary.md` with theorem, explicit dependence of constants and pointwise vs metric distinction. **Gate:** any o(N) bound must be proved independently and apply to every fixed nonzero h. **Dependencies:** RQ-01; RQ-04 helpful.

### RQ-07 — Which perturbations of multiplication maps generate equidistribution?
- [ ] Derive the recurrence reduction for $y_n=\{by_{n-1}+r(n)\}$ and quantify the orbit error when r(n)→0.
- [ ] Construct counterexamples to “decaying forcing implies equidistribution,” including $r(n)=b^{-n}$ (rational series). Study exact periodic, sparse and rational-function forcing families separately.
- [ ] Identify known results and propose a small class with sufficient verifiable assumptions, not a universal claim.
- **Deliverable:** `RQ-07-perturbed-dynamics.md` containing the proof reduction, counterexamples, and a candidate lemma or precise obstacle. **Gate:** equidistribution cannot be assumed or derived only from expansion/chaos. **Dependencies:** RQ-04, RQ-06.

### RQ-08 — What is the weakest usable arithmetic condition for simple normality?
- [ ] Survey digit-frequency bounds for algebraic and transcendental numbers, including known irrationality/complexity results. Distinguish infinitude, positive lower density, convergence and uniformity.
- [ ] Investigate one sufficient condition involving arithmetic approximants or residue bounds; test against rational, sparse and simply-normal periodic examples.
- [ ] Quantify whether a bound applies to each digit and every prefix, and whether it extends to length-k words.
- **Deliverable:** `RQ-08-simple-normality.md`. **Gate:** prove a new-to-project implication or identify a rigorous limitation; no claim that irrationality exponent alone suffices. **Dependencies:** RQ-01, RQ-05.

## P2 — Independent mathematical perspectives and synthesis

### RQ-09 — Can invariant-measure arguments rule out non-uniform limiting distributions?
- [ ] Reconstruct invariance of orbit limits, the Piatetski–Shapiro argument and the maximum-entropy characterization for the full shift.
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
- [ ] Select one small parameterized extension with a clearly specified arithmetic novelty gap. Try special cases, degenerate cases, and possible counterexamples first.
- [ ] Attempt a complete theorem, with quantitative estimates and a dependency graph. If unsuccessful, isolate the exact missing lemma; do not promote a heuristic.
- **Deliverable:** `RQ-12-candidate-theorem.md`, proof or counterexample, literature comparison and independent review. **Gate:** genuinely new claim only after checking prior art and proof. **Dependencies:** RQ-04, RQ-05, RQ-06; RQ-07/RQ-11 where relevant.

## Final gate — approach π only after foundational calibration

### RQ-13 — Can a validated new lemma transfer to a classical constant?
- [ ] Read BBP and Bailey–Crandall Hypothesis A in full. State exact conditions; verify the recurrence for π in base 16 and the equivalence of base 16 and base 2 normality.
- [ ] Map every hypothesis of the candidate lemma from RQ-12 onto the actual π formula. Produce a table of established, unknown and false hypotheses. If any hypothesis is unknown, isolate it as an open subproblem rather than assuming it.
- [ ] Prefer a rigorous intermediate result: a new bound, a counterexample to an overly broad hypothesis, or a provable family of arithmetic constants. Only attempt a π proof when every required step can be independently established.
- **Deliverable:** `RQ-13-pi-transfer.md` with conditional implications and unresolved steps; if a full proof is claimed, include exact base, full proof, novelty review and independent expert review.
- **Gate:** do not mark π normal in the ledger unless a complete, checked proof is available. **Dependencies:** RQ-00, RQ-01, RQ-12 and the applicable specialist tasks.

## Suggested first assignment to a coding/research agent

“Read AGENTS.md and the theorem ledger. Execute RQ-00 and begin RQ-01 by writing a full proof of Wall's equivalence, Borel's theorem and the Piatetski–Shapiro criterion with precise hypotheses and references. Save all notes locally, include a proof-gap audit and update the log. Do not attempt to prove π normal yet. If a source is inaccessible, explicitly note that limitation.”

No tasks have been executed by a background agent. This backlog is a local research plan for future agent sessions.
