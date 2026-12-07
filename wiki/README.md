# Wiki guide and research status

[Project home](../README.md) · [Bibliography](../library/REFERENCES.md) · [Theorem ledger](../research/THEOREM-LEDGER.md) · [Research backlog](../research/AGENT-TODO.md) · [Continuation](../CONTINUE.md)

**Synchronized locally · 6 December 2026.** This wiki summarizes the current library and research records. It is an entry point to the evidence, not a replacement for exact theorem statements, source-access notes or declaration audits. No proof of normality of π in any integer base is claimed. External status pages were not refreshed for this documentation update.

## Evidence and verification

- **Verified here:** a named local Lean declaration with a saved pinned build and declaration-specific axiom audit. The proof note records its exact hypotheses and review scope; agreement between AI reviewers is not mathematical validation.
- **Source-checked / established literature:** the bibliography or source audit records the text or theorem passage inspected. Full text, abstract-only access and later-source attribution remain distinct. An established theorem can still await local proof reconstruction or formalization.
- **Local derivation / reconstruction:** a written proof or calculation, with its audit and limits. New to the project does not mean novel in the literature.
- **Externally reported:** a manuscript, platform or author reports a result; the report is not promoted to local proof verification.
- **Proposed / open / empirical:** an unproved candidate, a documented missing estimate, or finite data. Each retains its own acceptance gate.

The current [coverage matrix](../research/notes/LEAN-COVERAGE.md) records **52 Lean-verified ledger rows**, **three established or derived rows awaiting full formalization**, and **five open or candidate rows**. The pinned T06 root build passed 9,264 jobs and 109 public theorem axiom checks. [T06 verification](../research/notes/T06-source-map.md#7-december-2026--full-spectrum-theorem-verified)

T14 establishes failure of simple normality in base six for the specific Stoneham number α₂,₃. T13 verifies construction-base Stoneham normality. The broader exponent-gap criterion is verified as T38. The independent T10/T11 classical concatenation proofs do not reproduce the external Prove2Me proof source; RQ-15.03 remains open.

## Subject and source map

| Wiki page | Current research content and boundary | Main local records |
|---|---|---|
| [01 · Foundations](01-foundations.md) | Canonical digits, overlapping starts, fixed-word quantifiers, persistent disproof witnesses | [T43/T44 radix counts](../research/notes/RQ-14-radix-word-counts.md), [T46 compatibility](../research/notes/RQ-15-compatibility.md), FND-01–15 audits; R02/R83/R89 |
| [02 · Examples](02-examples.md) | Rational and sparse controls, finite-prefix impossibility, finite-power counterexamples, disputed claims | [RQ-00 source audit](../research/notes/RQ-00-literature-audit.md), [T35 proof](../research/notes/LEAN-03-long-and-prefix-interpolation.md); R43–R44/R60–R63 remain scoped reports |
| [03 · Borel](03-borel.md) | Modern probability and verified metric Fourier proofs; all-prefix interpolation | [RQ-01 reconstructions](../research/notes/RQ-01-proof-reconstructions.md), [T02 proof](../research/notes/LEAN-03-normality-core.md); R04/R31/R38 |
| [04 · Characterizations](04-characterizations.md) | Wall/Weyl, uniform hot spots, entropy, unbounded powers/lengths and one-sided criteria | [Core proofs](../research/notes/LEAN-03-normality-core.md), [T47](../research/notes/RQ-15-one-sided.md), [T49](../research/notes/RQ-15-prefix-marginals.md), [1957 gauge audit](../research/notes/RQ-00-piatetski-shapiro-1957-proof-audit.md); R33/R40/R49 |
| [05 · Structure](05-structure.md) | Base classes, rational affine maps, sparse edits and finite-prefix invariance | [T08 edit transfer](../research/notes/LEAN-03-edit-windows.md), [T05/T07](../research/notes/LEAN-03-normality-core.md), [T50](../research/notes/LEAN-prefix-and-radix.md); [T06 exact spectrum realization](../research/notes/T06-source-map.md) |
| [06 · Concatenation](06-concatenation.md) | Verified T36 and independent T10/T11; polynomial aggregate estimates retain separate scope | [RQ-02 criterion](../research/notes/RQ-02-counting.md), [RQ-03 arithmetic](../research/notes/RQ-03-arithmetic-concatenation.md), [T11/T10 proof](../research/notes/LEAN-03-classical-concatenation.md); R06–R08/R25/R38/R39/R52 |
| [07 · Series and Stoneham](07-arithmetic-series.md) | Verified base-six obstruction; restricted positive criteria; denominator and carry gaps; weighted-sum candidate | [Stoneham reconstruction](../research/notes/RQ-01-Stoneham.md), [RQ-04](../research/notes/RQ-04-series-criterion.md), [RQ-05](../research/notes/RQ-05-denominators.md), [RQ-12](../research/notes/RQ-12-candidate-theorem.md); R11–R12/R53/R74–R76 |
| [08 · Absolute constructions](08-absolute-constructions.md) | Checked time model and discrepancy constant; distinct constructions and unformalized source results | [RQ-00 exact statements](../research/notes/RQ-00-literature-audit.md); R15–R17/R20/R26 |
| [09 · Fourier](09-fourier.md) | Metric/pointwise separation, verified differencing and BBP residue reduction, endpoint gaps | [RQ-06](../research/notes/RQ-06-lacunary.md), [T53](../research/notes/RQ-14-FOU-05-weighted-differencing.md), [T48](../research/notes/RQ-14-bbp-weyl-reduction.md); R31/R36/R88 |
| [10 · Dynamics](10-dynamics.md) | Weak-limit invariance, rectangle invariance, finite attractors, conditional BBP implication | [RQ-07](../research/notes/RQ-07-perturbed-dynamics.md), [RQ-09](../research/notes/RQ-09-invariant-measures.md), [T54](../research/notes/RQ-14-RIG-02-rectangle-limits.md), [T55–T57](../research/notes/RQ-14-REC-02-finite-attractors.md); R70–R73 access levels differ |
| [11 · Diophantine](11-diophantine.md) | Zero runs, constrained endpoint approximants, published versus unaudited exponent claims | [RQ-08](../research/notes/RQ-08-simple-normality.md), [T51](../research/notes/LEAN-prefix-and-radix.md), [T60](../research/notes/RQ-14-HOT-01-endpoint-visits.md), [π exponent note](../research/notes/RQ-14-irrationality-exponent-of-pi.md); R79/R81 kept distinct |
| [12 · Information](12-information.md) | Verified fixed-length entropy; source-scoped finite-state compression and selection | [RQ-10](../research/notes/RQ-10-finite-state.md), [T17](../research/notes/LEAN-03-normality-core.md); R14/R21/R46–R47/R55/R66/R90 |
| [13 · Generalizations](13-generalizations.md) | Topology, Borel hierarchy, continued fractions and qualified sparse Cantor results | [RQ-00 source audit](../research/notes/RQ-00-literature-audit.md); R13/R19–R20/R42/R67; T21 and T25 verified; T24 hardness remains open |
| [14 · Experiments](14-experiments.md) | Reproducible seven-control suite, certified prefixes, complete-window convention and finite-data limits | [RQ-11](../research/notes/RQ-11-experiments.md), [generator](../research/experiments/rq11_exact.py), [results](../research/experiments/rq11-results-512.json); R29/R57–R59 |
| [15 · π](15-pi.md) | Verified reductions and conditional conclusions; explicit cancellation, endpoint and independent-base gaps | [RQ-13](../research/notes/RQ-13-pi-transfer.md), [RQ-14 roadmap](../research/notes/RQ-14-pi-normality-roadmap.md), [external audit](../research/notes/RQ-15-external-audit.md); R77–R87/R90 |
| [16 · Proof atlas](16-proof-atlas.md) | Mechanism/status synthesis and preserved counterexamples | [Failed approaches](../research/FAILED-APPROACHES.md), [coverage](../research/notes/LEAN-COVERAGE.md), [mechanism comparison](../research/notes/RQ-01-proof-mechanisms.md) |

## Access limits and next work

The bibliography retains outstanding access limits for Wall's original thesis (R32), Host's full theorem (R71), Johnson's original proof (R72), the unavailable exact Prove2Me repository (R86), and the unsnapshotted Stoneham two-sum manuscript (R74). R90 is an accessible related archive, source-checked without a build; it does not replace R86. The earlier failed external page retrievals and dates remain in the [RQ-15 audit](../research/notes/RQ-15-external-audit.md). No new retrieval attempt or source-access failure occurred during this synchronization.

Continue research through the existing [backlog](../research/AGENT-TODO.md), [RQ-14 tasks](../research/notes/RQ-14-parallel-todos.md) and [handoff](../CONTINUE.md). The draft queue records the three remaining rows. π-specific cancellation, uniform hot-spot bounds, endpoint-visit counts and independent-base transfers remain open. Keep $b$, the word length and the word or Fourier frequency fixed before the prefix limit; preserve every conditional premise and the scope of each source.
