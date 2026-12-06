# Proof record — RQ-15.02 upstream compatibility

[Home](../../README.md) · [External audit](RQ-15-external-audit.md) · [Lean source](../../lean/Normality/Compatibility.lean)

- **ID/date/status:** RQ-15.02, 2 December 2026; exact-source bridge verified by local builds and axiom audit. This is new-to-project infrastructure, not a new literature theorem.
- **Statement:** for each integer `b ≥ 2` and real `x`, `Normality.isNormalReal b x ↔ NormalNumber.IsNormalInBase b x`. The absolute-normality predicates are also equivalent.
- **Source:** Formal Conjectures, `FormalConjecturesForMathlib/NumberTheory/NormalNumber.lean`, revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53` ([raw source](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjecturesForMathlib/NumberTheory/NormalNumber.lean)). The complete 4,896-byte source is retained without changes in [`External/NormalNumber.lean`](../../lean/Normality/External/NormalNumber.lean), including its Apache-2.0 header and existing comments.
- **SHA-256:** `21cbf0d1322ce4c2e34a130fa71ee901344aa7df38ae748d7bbbaddf1a75a22e`.
- **Dependencies:** canonical local real digits, exact upstream definitions and its two elementary consequences, Mathlib. No `NormalityOfPi` conjecture file is imported. No Prove2Me theorem is imported.

## Definition comparison and proof

Both streams use the fractional part of the real, position zero for the first fractional digit, and the floor/mod convention, hence the terminating expansion at radix endpoints. Mathlib writes the multiplication in the opposite order; commutativity identifies the formulas for every real, including negative reals and integers. `radixDigits_val_eq_digitSeq` checks the digit equality.

Upstream words have type `Fin k → ℕ` and a proof that every digit is less than b. The local words have type `Fin k → Fin b`. Lifting a bounded word and taking natural values are inverse at the digit level. `occurrenceCount_eq_upstream` checks equality of the exact finite all-start counts for every N, including windows extending beyond the cutoff.

The local normality predicate includes a base guard and quantifies positive k. The upstream predicate has no base guard and quantifies all k. We therefore explicitly assume b ≥ 2; no equivalence for degenerate bases is claimed. For k = 0, `occurrenceCount_empty` gives count N. Its frequency is one for N > 0, so the empty-word limit follows; N = 0 is irrelevant to convergence at infinity. Positive lengths use the corresponding local/upstream limits. These arguments prove `isNormalReal_iff_upstream`. Quantifying the equivalence over b ≥ 2 proves `isAbsolutelyNormal_iff_upstream`.

## Controls and scope audit

- Leading-zero words and the empty word are retained; the latter is a genuine difference in the quantified definitions and is discharged separately.
- No ambiguity at terminating rationals: both definitions choose floor-based canonical digits. Rational nonnormality already checked as T01 is consistent with the bridge. Base-two 1/3 remains simply normal but not normal.
- Negative x uses `Int.fract x` in both definitions. Integers have the all-zero digit sequence, not a normal sequence.
- Sparse irrational, Champernowne and Stoneham controls are subject to exactly the same predicate under the bridge; no normality theorem about them is newly imported or reproved.
- Fixed b and each word precede the prefix limit. No base transfer or pointwise estimate for π follows.
- Compiling this source copy in the local toolchain proves a compatibility target for that exact file. It does not run the full upstream repository or its CI, and it does not certify a moving `main` revision.

## Verification record

From `lean/`:

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake build Normality.Compatibility
```

The upstream module itself compiled successfully under Lean 4.35.0 / Mathlib v4.35.0. An initial bridge draft failed to rewrite a dependent natural-word lift; the rewrite was made explicit. The corrected module build passed (9,050 jobs). The root build passed (9,064 jobs); all twelve new/vendor theorem axiom checks returned only `propext`, `Classical.choice`, `Quot.sound`. [Saved build output](../checks/RQ-15-root-build.txt), [axiom script](../checks/RQ-15-axioms.lean), [axiom output](../checks/RQ-15-axioms.txt). A separate proof-checking agent independently compiled both modules, reproduced all twelve axiom checks, and compared the archived and vendored sources byte for byte; see [review and limitations](RQ-15-review.md). The exact Mathlib revision is `56a005855ea17e0b0958f73ec801ae140b0a1679`.

## Review checklist

- [x] Exact digit formula, word bounds, count endpoints, empty word and base restriction inspected.
- [x] Complete source header and comments preserved.
- [x] No conjecture or platform-reported proof is a dependency.
- [x] Final module/root build and axiom audit recorded.
- [x] Separate proof-checker review recorded; agent agreement is not expert validation.

The remaining project blocker is an independent distribution estimate for π. External classical proof-source reproduction is a separate RQ-15.03 task.
