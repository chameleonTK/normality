# Theorem ledger

[Home](../README.md) · [References](../library/REFERENCES.md) · [Agent TODO](AGENT-TODO.md)

**Status key:** E = established in literature; D = local derivation written (not independently reviewed); S = sketch only; O = open in literature baseline; C = candidate. E does not mean that the original proof has been independently verified in this project. All independent review boxes are initially unchecked.

| ID | Statement (scope) | Status | Local proof | Source | Independent review |
|---|---|---|---|---|---|
| T01 | Rational numbers are not fully normal in any integer base | E | D | R02 | ☐ |
| T02 | Almost every real is absolutely normal | E | D (RQ-01 reconstruction; modern SLLN proof) | R04; note RQ-01 | ☐ |
| T03 | Base-b normality iff fractional parts of bⁿx are equidistributed | E | D (RQ-01 reconstruction) | R02, Theorem 4.14; R32 | ☐ |
| T04 | Weyl exponential criterion for uniform distribution | E | D (RQ-01 reconstruction) | R05; note RQ-01 | ☐ |
| T05 | Normality in multiplicatively dependent bases is equivalent | E | Not reconstructed | R02,R09 | ☐ |
| T06 | Normal sets of bases can be prescribed subject to multiplicative-dependence closure | E | Not reconstructed | R09 | ☐ |
| T07 | Rational affine transformations preserve base-b normality (nonzero multiplier) | E | Partial | R02 | ☐ |
| T08 | Zero-density digit substitutions preserve base-b normality | E | D | R02 | ☐ |
| T09 | Uniform upper block-frequency bound Cb⁻ᵏ implies normality | E | S | R02 | ☐ |
| T10 | Champernowne construction normal in its base | E | D (derived via T11; not original proof) | R06,R07; note RQ-01 | ☐ |
| T11 | Copeland–Erdős density criterion for increasing integer concatenations | E | D (fixed-block concentration and prefix interpolation reconstructed) | R07; note RQ-01 | ☐ |
| T12 | Polynomial concatenation normality under classical positive integer-valued hypotheses | E | S | R08 | ☐ |
| T13 | Stoneham α(b,c) normal in base b when gcd(b,c)=1 | E | S | R11 | ☐ |
| T14 | Stoneham α(2,3) not normal in base 6 | E | Not reconstructed | R12 | ☐ |
| T15 | Computable absolutely normal number in polynomial time | E | Not reconstructed | R15 | ☐ |
| T16 | Absolutely normal x with discrepancy O_b(N⁻¹/²) | E | Not reconstructed | R16 | ☐ |
| T17 | Normality iff maximal fixed-block limiting entropy | E | D | R14; derivation | ☐ |
| T18 | Normality iff finite-state incompressibility / finite-state dimension 1 | E | Not reconstructed | R14,R21 | ☐ |
| T19 | Finite-state prefix selection preserves normality if subsequence infinite | E | Not reconstructed | R14 | ☐ |
| T20 | Orbit limit measures invariant under T_b | E | D | R23; derivation | ☐ |
| T21 | Cantor-measure a.e. point normal in bases multiplicatively independent of 3 | E | Not reconstructed | R19 | ☐ |
| T22 | Absolutely normal Liouville numbers exist, including computable ones | E | Not reconstructed | R17 | ☐ |
| T23 | Irrational algebraic numbers have p(k)/k→∞ | E | Not reconstructed | R18 | ☐ |
| T24 | Absolutely normal set is Π⁰₃-complete | E | Not reconstructed | R13 | ☐ |
| T25 | Simultaneously absolutely normal and continued-fraction normal numbers exist | E | Not reconstructed | R20 | ☐ |
| T26 | Decaying series forcing gives circle-orbit asymptotic equivalence | E | D | R30 | ☐ |
| T27 | π normal in base 2 (equivalently base 16) | O | None | R02,R29,R30 | — |
| T28 | Every irrational algebraic real absolutely normal | O | None | R02,R18 | — |
| T29 | Bailey–Crandall Hypothesis A | O | None | R30 | — |
| T30 | Broader normality criterion for arithmetic series with variable denominators | C | None | RQ-04,RQ-12 | — |
| T31 | Piatetski–Shapiro hot-spot criterion: a single C with limsup C_w(N)/N ≤ Cb⁻ᵏ for every fixed word implies base-b normality | E | D (entropy reconstruction; review pending) | R02, Theorem 4.6; R33 | ☐ |
| T32 | For every finite-alphabet stream, word, and N, the number of occurrences starting below N is at most N | D | Lean-verified: [`occurrenceCount_le_starts`](../lean/Normality/Definitions.lean) | Finset filter-cardinality bound; local formalization | ☐ |

## Update protocol

Add new IDs instead of reusing existing ones. For an E/D entry, record exact source theorem number or proof note path and independent reviewer in the log. For open or candidate entries, record a precise statement and current blocker. Never change status O/C to E solely based on a numerical experiment, an AI-generated proof, or a preprint abstract.
