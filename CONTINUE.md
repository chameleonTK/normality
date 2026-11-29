# Continuation prompt — Normality research

Continue the local Normality research project. Begin with [AGENTS.md](AGENTS.md), [README.md](README.md), the [research backlog](research/AGENT-TODO.md), [theorem ledger](research/THEOREM-LEDGER.md), [research log](research/LOG.md), and [dashboard](dashboard.html). Check the Git diff and existing notes before editing. Preserve prior work and keep all project files local.

## Current handoff · 29 November 2026

- **RQ-00 complete.** The [literature audit](research/notes/RQ-00-literature-audit.md) covers the current ledger and records the dated frontier search. The Piatetski–Shapiro (1951) and Dai–Lathrop–Lutz–Mayordomo (2004) PDFs are verified and linked in the [bibliography](library/REFERENCES.md). Wall’s 1949 thesis is deferred by user direction. Use the available Maxfield and Bugeaud sources for Wall’s characterization.
- **RQ-01 complete.** Start with the [proof-mechanism matrix](research/notes/RQ-01-proof-mechanisms.md), [foundational reconstructions](research/notes/RQ-01-proof-reconstructions.md), and [Stoneham proof](research/notes/RQ-01-Stoneham.md). A separate AI reviewer checked the arguments and the identified corrections were incorporated. Expert review is optional by user direction.
- **Lean baseline verified.** Lean 4.35.0 and Mathlib v4.35.0 built successfully with the module warning cleared. Three finite-count lemmas compiled. The normality theorem proofs remain at the text stage. See the [Lean guide](lean/README.md) for the local build command and formalization order.

## RQ-02 complete · 29 November 2026

The [RQ-02 note](research/notes/RQ-02-counting.md) proves a count-based sufficient criterion for an increasing polynomial-growth sequence: for each fixed base, word, and tolerance, the selected indices with atypical internal word counts must have density zero. Polynomial growth bounds each term length by $O(\log n)$, while strict increase gives total preceding length $\gg n\log n$. The proof therefore controls exceptional digit mass, joins, and every unfinished final term. The fixed-word concentration estimate and Copeland–Erdős theorem are reconstructed in [RQ-01 §6](research/notes/RQ-01-proof-reconstructions.md#6-copeland-e%C5%93rds-theorem).

The literature comparison covers Copeland–Erdős, Pollack–Vandehey (2015), Bugeaud’s repeated-term theorem, and polynomial-value concatenation results. The criterion is a synthesis of established methods; no novelty claim is made. Rational, simply normal periodic, sparse-zero, biased-set, Champernowne, and Stoneham controls are recorded. The local theorem ledger lists it as a derived result, not an established literature theorem.

## RQ-03 complete · 29 November 2026

The [RQ-03 note](research/notes/RQ-03-arithmetic-concatenation.md) derives, for each fixed base $b\ge2$ and fixed word $w$ of length $k$, the aggregate estimate

$$\sum_{n\le X} I_w(n^2)=2b^{-k}X\log_bX+O_{b,k,w}(X),$$

and the same estimate for $n^2+n$, by specializing Nakai–Shiokawa’s theorem (1992, p. 272). After normalization by total digit length, the signed discrepancy is $O(1/\log X)$. The note distinguishes this aggregate estimate from a bound on individual atypical terms, reviews Davenport–Erdős’ decimal exceptional-index result, and records the exact limitation for transferring to $\varphi(n)$: comparable growth does not establish digit distribution. Pollack–Vandehey’s density-zero preimage framework is the relevant established route for arithmetic-function concatenations. This is a source-based corollary; no novelty claim or expert-review claim is made.

## RQ-04 complete · 29 November 2026

The [RQ-04 note](research/notes/RQ-04-series-criterion.md) audits the existing all-prefix proof of Stoneham normality and specializes it to $\alpha_{2,3}$. It also records Bailey–Crandall’s published restricted criterion: for fixed coprime $b,c>1$, increasing exponents $m_k,n_k$, nondecreasing $\nu_k=n_k-n_{k-1}$, and nondecreasing $\mu_k/c^{\gamma n_k}$ eventually for some fixed $\gamma>1/2$, the series $\sum_k(c^{n_k}b^{m_k})^{-1}$ is normal in base $b$. The proof’s modular orders and incomplete sums control each orbit, including the actual partial final orbit; the Stoneham note separately checks the tail/carry transfer.

The arbitrary family $F=\sum_j u_j/(q_jb^{m_j})$ remains open. Repeated and sparse $q_j=1$ examples show that regular term structure or rapid spacing alone does not imply normality. For a general criterion one still needs fixed-frequency incomplete-sum bounds modulo the effective denominators and a tail/carry estimate valid for all prefixes. This is not a new theorem; T38 records the established restricted result.

## RQ-05 partial result · 29 November 2026

The [RQ-05 note](research/notes/RQ-05-denominators.md) gives the exact rational word/residue formula and period length, prime and prime-power full-cycle estimates, the $q=b^m-1$ long-period counterexample, and the base-two/base-six Stoneham comparison. It also records the fixed-frequency all-partial-length estimate for $q=c^j$ from RQ-01/Bailey–Crandall; extension beyond that fixed-power family remains open. No ledger claim or novelty claim was added.

## RQ-06 partial result · 29 November 2026

The [RQ-06 note](research/notes/RQ-06-lacunary.md) reconstructs Weyl's pointwise criterion, the mean-square/Borel–Cantelli proof with square-index interpolation, and Davenport–Erdős–LeVeque's metric criterion. It derives the shifted correlation identity and a fixed-shift van der Corput implication. Rational and sparse Liouville controls are nonnormal; Stoneham is checked using the prior independent estimate. A broader pointwise class with an independently verifiable bound remains open.

## RQ-07 complete · 29 November 2026

The [RQ-07 note](research/notes/RQ-07-perturbed-dynamics.md) proves the recurrence identity $y_n=\{b^n x-\tau_n\}$ with an explicit tail bound. Uniform distribution is equivalent to normality of the encoded series point. Rational and sparse Liouville forcings refute a decay-only claim; periodic and rational-function forcing are scoped separately; a Stoneham-coded forcing gives a known positive example. This exact transfer lemma is not a new normality criterion.

## RQ-08 complete · 29 November 2026

The [RQ-08 note](research/notes/RQ-08-simple-normality.md) separates digit occurrence, density, simple normality, subsequence behavior, and full normality. It records Adamczewski–Bugeaud's algebraic complexity lower bound and the contrasting normal/nonnormal Liouville examples, showing that complexity and irrationality exponent alone do not give digit frequencies. A per-digit all-prefix residue estimate is stated as a sufficient certificate, while the missing independent arithmetic estimate is made explicit.

## Next action

**Checkpoint: RQ-09 is next**, in the P2 section of the [research backlog](research/AGENT-TODO.md#rq-09--can-invariant-measure-arguments-rule-out-non-uniform-limiting-distributions). RQ-08 is complete. The plan review records P1 carry-forward gaps, orders P2 surveys before synthesis, defines P3 as conditional classical-constant transfer, and adds optional P4 formalization after a text proof is stable. RQ-05's known $q=c^j$ partial bound is preserved, while extension beyond it and a broader pointwise class in RQ-06 remain open. Stop before beginning RQ-09 and notify the user, as instructed. $\pi$ normality remains open.

After completing each task, refresh this handoff with the verified outcome, links to deliverables, any remaining review or access gaps, and the next ready action. Keep detailed history in the research log.
