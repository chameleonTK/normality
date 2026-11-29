# Theorem ledger

[Home](../README.md) · [References](../library/REFERENCES.md) · [Agent TODO](AGENT-TODO.md)

**Status key:** E = established in literature; D = local derivation written (not independently reviewed); S = sketch only; O = open in literature baseline; C = candidate. E does not mean that the original proof has been independently verified in this project. All independent review boxes are initially unchecked.

| ID | Statement (scope) | Status | Local proof | Source | Independent review |
|---|---|---|---|---|---|
| T01 | Rational numbers are not fully normal in any integer base | E | D | R10, Theorem 5 at $k=1$ and elementary periodicity | ☐ |
| T02 | Almost every real is absolutely normal | E | D (SLLN and Fourier reconstructions) | R04; note RQ-01 | ☐ |
| T03 | Base-b normality iff fractional parts of bⁿx are equidistributed | E | D (RQ-01 reconstruction) | R10, Theorem 5 p. 193 and attribution; R02, Theorem 4.14; R32 (thesis record) | ☐ |
| T04 | Weyl exponential criterion for uniform distribution | E | D (RQ-01 reconstruction) | R36, Satz 1 p. 315 | ☐ |
| T05 | Normality in multiplicatively dependent bases is equivalent | E | D (RQ-01 base-power equivalence) | R50, Theorem 1(A–B), pp. 661–662 | ☐ |
| T06 | Normal sets of bases can be prescribed subject to multiplicative-dependence closure | E | Not reconstructed | R51, Satz p. 299; R09, Theorem 5 | ☐ |
| T07 | Rational affine transformations preserve base-b normality (nonzero multiplier) | E | Partial | R30, Theorem 2.4; R10, Theorem 6; R68, Theorem 1 | ☐ |
| T08 | Zero-density digit substitutions preserve base-b normality | E | D | R69, §0.9 p. 401; overlapping-window count | ☐ |
| T09 | Uniform upper block-frequency bound Cb⁻ᵏ implies normality | E | D (same RQ-01 entropy proof as T31) | R33, Theorem II p. 52; R34, Theorem 4.6; same criterion as T31 | ☐ |
| T10 | Champernowne construction normal in its base | E | D (direct digit-position count and T11 corollary) | R06,R07; note RQ-01 | ☐ |
| T11 | Copeland–Erdős density criterion for increasing integer concatenations | E | D (fixed-block concentration and prefix interpolation reconstructed) | R07; note RQ-01 | ☐ |
| T12 | Nonconstant polynomial with positive integer values at positive integers gives normal decimal concatenation | E | S | R08, Theorems 1–2 p. 58 and proof p. 59; R52, Theorem and Corollary p. 272 | ☐ |
| T13 | Stoneham $\alpha_{b,c}$ is normal in base $b$ for coprime integers $b,c\ge2$ | E | D ([all-prefix proof](notes/RQ-01-Stoneham.md)) | R11, Corollary 4.9(i) p. 536 | ☐ |
| T14 | Stoneham α(2,3) not normal in base 6 | E | D ([base-six zero-run proof](notes/RQ-01-Stoneham.md)) | R12, Corollary 1 and Example 1 p. 11 of draft | ☐ |
| T15 | Computable absolutely normal number in polynomial time | E | Not reconstructed | R15, Theorem 4.3; R26, Theorem 5.5 for online binary computation | ☐ |
| T16 | One absolutely normal $x$ has full interval discrepancy at most $3433b/\sqrt N$ for each $b\ge2$ and all $N\ge N_0(b)$ | E | Not reconstructed | R16, Theorem 1 p. 2 of preprint | ☐ |
| T17 | Normality iff empirical block entropy tends to the maximum for every fixed block length | E | D | R14, §2.1; elementary uniqueness of entropy maximum; see also R46 | ☐ |
| T18 | Normality iff lossless finite-state incompressibility, equivalently finite-state dimension 1 in the binary formulation cited here | E | Not reconstructed | R14, Characterization Theorem; R21, Theorem 7.2 p. 27; R46, Theorem 6.1 | ☐ |
| T19 | Finite-state prefix selection preserves normality if subsequence infinite | E | Not reconstructed | R55, Theorem p. 324; R14, §4; R47, Theorem 5 | ☐ |
| T20 | Weak subsequential orbit limits on the circle are invariant under $T_b$ | E | D | Local telescoping derivation on the circle; R23 for context | ☐ |
| T21 | Cantor-measure a.e. point normal in bases multiplicatively independent of 3 | E | Not reconstructed | R67, Theorem p. 95 via rational scaling; R19, Theorem 1.4 | ☐ |
| T22 | Absolutely normal Liouville numbers exist, including computable ones | E | Not reconstructed | R17, Theorem p. 1 of draft | ☐ |
| T23 | Irrational algebraic numbers have p(k)/k→∞ | E | Not reconstructed | R18, Theorem 1; R65, Theorem 2.1 | ☐ |
| T24 | Absolutely normal set is Π⁰₃-complete | E | Not reconstructed | R13, Theorem 3.2 and Corollary 3.3 | ☐ |
| T25 | Simultaneously absolutely normal and continued-fraction normal numbers exist | E | Not reconstructed | R20, Theorem 1 p. 2 of draft | ☐ |
| T26 | Decaying series forcing gives circle-orbit asymptotic equivalence | E | D ([RQ-07 exact recurrence proof](notes/RQ-07-perturbed-dynamics.md)) | R30, Theorem 2.1 and proof of Theorem 3.1; R56, Theorem 3.1 and Lemma 3.2 | ☐ |
| T27 | π normal in base 2 (equivalently base 16) | O | None | R29 (finite data); R30, Theorem 1.1 (conditional); RQ-00 frontier | — |
| T28 | Every irrational algebraic real absolutely normal | O | None | R18, Theorem 1 (complexity); R41, Corollary 1.2 (equivalence); RQ-00 frontier | — |
| T29 | Bailey–Crandall Hypothesis A | O | None | R30, Hypothesis A; R56, §4 | — |
| T30 | Broader normality criterion for arithmetic series with variable denominators | C | None | RQ-04,RQ-12 | — |
| T31 | Piatetski–Shapiro hot-spot criterion: a single C with limsup C_w(N)/N ≤ Cb⁻ᵏ for every fixed word implies base-b normality | E | D (entropy reconstruction; review pending) | R33, Theorem II p. 52 (primary interval form); R02, Theorem 4.6 (block form) | ☐ |
| T32 | For every finite-alphabet stream, word, and N, the number of occurrences starting below N is at most N | D | Lean-verified: [`occurrenceCount_le_starts`](../lean/Normality/Definitions.lean) | Finset filter-cardinality bound; local formalization | ☐ |
| T33 | For a finite-alphabet stream, word, and interval of d consecutive starting positions, the occurrence count is at most d | D | Lean-verified: [`occurrenceCount_interval_le`](../lean/Normality/Definitions.lean) | Finset filter-cardinality bound; local formalization | ☐ |
| T34 | For each fixed integer $g\ge2$ and fixed $0<\theta<1$, an increasing positive integer sequence can have a nonnormal base-$g$ concatenation with $x^\theta<A(x)<g^2x^\theta$ for all sufficiently large $x$ | E | Unreconstructed | R39, Theorem p. 273 | ☐ |
| T35 | For fixed $b\ge2$, simple normality to $b^m$ for an unbounded set of positive exponents $m$ is equivalent to $b$-normality. Finite prescribed sets of powers admit periodic counterexamples | E | D (RQ-01 alignment and periodic counterexample) | R49, Theorems 1–2; R48, §§1–3 for overlapping versus aligned counts | ☐ |
| T36 | For fixed $b\ge2$, an increasing sequence $a_n\le(n+1)^C$ whose fixed-word atypical-term indices have density zero has a normal base-$b$ concatenation; all-prefix interpolation follows from $D_n\gg n\log n$ and $\ell_{n+1}=O(\log n)$ | D | D (local sufficient criterion; [RQ-02](notes/RQ-02-counting.md)) | Copeland–Erdős concentration mechanism R07/R38; close generalization R25, Theorem 1.1 | ☐ |
| T37 | For each fixed $b\ge2$ and fixed word $w$ of length $k$, $\sum_{n\le X} I_w(n^2)=2b^{-k}X\log_bX+O_{b,k,w}(X)$; likewise for $n^2+n$ | D | D (source-based corollary; [RQ-03](notes/RQ-03-arithmetic-concatenation.md)) | R52, Theorem p. 272; digit-length normalization derived locally | ☐ |
| T38 | For coprime $b,c>1$, Bailey–Crandall’s exponent-gap hypotheses on increasing $m_k,n_k$ imply $\sum_{k\ge1}(c^{n_k}b^{m_k})^{-1}$ is normal in base $b$ | E | D (source-based reconstruction; [RQ-04](notes/RQ-04-series-criterion.md)) | R11, Theorem 4.8 and Corollary 4.9(i), pp. 535–536 | ☐ |

[The RQ-00 audit](notes/RQ-00-literature-audit.md) records theorem hypotheses, access levels, and the 29 November 2026 frontier search.

[The RQ-01 comparison](notes/RQ-01-proof-mechanisms.md) links the pointwise and metric proof reconstructions and records review status.

### Source audit supplement · R40

Piatetski-Shapiro (1957), Theorem 1, pp. 317–322. Both directions of the fixed-base interval-gauge criterion are reconstructed in the [equation-by-equation audit](notes/RQ-00-piatetski-shapiro-1957-proof-audit.md). The generic-point and general-base arguments are explicit local completions of the printed binary calculation. See the log for the targeted second check.

## Update protocol

Add new IDs instead of reusing existing ones. For an E/D entry, record exact source theorem number or proof note path and independent reviewer in the log. For open or candidate entries, record a precise statement and current blocker. Never change status O/C to E solely based on a numerical experiment, an AI-generated proof, or a preprint abstract.
