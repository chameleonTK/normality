# Proof record — RQ-15.04 one-sided word frequencies

[Home](../../README.md) · [Backlog](../AGENT-TODO.md)

- **ID/date/status:** RQ-15.04, 2 December 2026; elementary classical argument formalized locally; module build verified. New to this project; no literature novelty claim.
- **Source scope:** local RQ-01 frequency definitions and proof reconstructions were consulted first. R33/R34 concern the stronger uniform hot-spot criterion and are not claimed as the source of this finite-simplex lemma. The referenced external conversation suggested the elementary one-sided observation; no external proof is imported.
- **Definitions:** `occurrenceCount` counts every start `n < N`, even when its word window extends past `N`. Each `k` and word is fixed before taking `N → ∞`.
- **Assumptions:** fixed `b ≥ 2`; for every positive `k`, every `w : Fin k → Fin b`, and every `ε > 0`, eventually `b⁻ᵏ - ε ≤ occurrenceCount x w N / N`. The eventual threshold may depend on `b`, `k`, `w`, `ε` and the stream.
- **Conclusion:** `isNormalStream b x`. The module also proves the converse, hence an exact alternative interface to normality. No arithmetic verification of the hypothesis for π or any new constant is supplied.
- **Dependencies:** `Normality.Definitions`, Mathlib finite sums and filters; no external source imports or new axioms.

## Proof

For every start there is exactly one length-`k` word, so the sum of all word counts is exactly `N`, including `k = 0` and `N = 0`. When `N > 0`, dividing gives total mass one. The normalized sum is zero at `N = 0` under real division, so the normalized partition lemma explicitly assumes positive `N`.

The generic lemma treats a finite family `fᵢ(N)` and real targets `qᵢ` whose sums equal one, with the empirical sum equal to one eventually. It does not require positivity of the family. Suppose every coordinate eventually exceeds `qᵢ - δ` for each `δ > 0`. Fix one coordinate and a proposed upper threshold `a > qᵢ`. Let `m` be the finite family size and put `δ = (a - qᵢ)/(m+1)`. Synchronize the finitely many lower estimates at this fixed tolerance. Every shifted deviation `fⱼ(N)-qⱼ+δ` is then nonnegative and their sum is `mδ`. Therefore the selected coordinate satisfies `fᵢ(N)-qᵢ+δ ≤ mδ`, hence `fᵢ(N) < a`. The assumed lower estimates give every strict lower neighborhood bound. These two order bounds prove convergence.

For the words of a fixed length, the number of words is `b^k` and the constant targets `1/b^k` sum to one. Applying the generic lemma gives all fixed-word limits and therefore normality. The reverse direction is a direct consequence of convergence to each target.

This formalization uses an explicit eventual-tolerance statement rather than `liminf`. For bounded real frequencies this is the standard meaning of a lower-limit bound at the target, but no separate Mathlib `liminf` equivalence is claimed here. There is no simultaneous limit in `k,N`, no subsequence restriction and no uniform threshold across different lengths.

## Counterexample and boundary search

These are mathematical scope controls; no new computation of the named constants was needed.

- A rational or periodic stream missing some word fails that word's positive eventual lower bound. The base-two stream `010101…` has balanced single digits but fails at length two because `00` is absent. Thus testing `k = 1` is insufficient.
- An irrational stream with sparse nonzero digits and zero digit frequency one fails the lower bound for a nonzero digit. Irrationality does not supply the assumptions.
- Established normal streams, such as Champernowne in its construction base and Stoneham in its proved base, satisfy the estimates by their existing convergence theorem; this is the reverse implication, not a new normality proof.
- A finite frequency check is insufficient: the hypothesis is an eventual assertion for every positive tolerance and every fixed word.
- Counts partition starts exactly; no complete-window boundary term is hidden. Normalized total mass at `N = 0` is expressly excluded, while the count identity still covers it.
- The estimate synchronizes only finitely many words for one fixed `k`. Its threshold and the auxiliary tolerance depend on that length, as allowed.

## Review checklist

- [x] All fixed-base/fixed-word quantifiers and the positive-prefix normalization case are explicit.
- [x] The proof covers all sufficiently large prefixes, with no unproved interpolation.
- [x] The criterion is identified as an equivalent interface; independent analytic hypotheses remain necessary for any new target.
- [x] No originality, external proof reproduction or π normality claim is made.
- [x] Separate proof-checking source review and independent five-declaration axiom check completed without a defect; see [RQ-15 review](RQ-15-review.md). Successful module build and axiom evidence are recorded below.

## Build and axiom record

From `lean/`, the exact module-build command was:

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake build Normality.OneSided
```

It completed successfully on 2 December 2026: 9,048 jobs, module compilation 53 seconds, Lean 4.35.0 / Mathlib v4.35.0. The earlier root-directory launch failed because no default toolchain was selected; rerunning from the pinned `lean/` project fixed the invocation. Early draft simplification errors in the finite count partition were corrected by an explicit fiber-count/filter proof before this successful build.

All five public declarations are:

- `sum_occurrenceCount`
- `sum_wordFrequency`
- `tendsto_of_finite_lower_estimates`
- `isNormalStream_of_eventually_lower`
- `isNormalStream_iff_eventually_lower`

The axiom command imported `Normality.OneSided` and ran `#print axioms` on each declaration using:

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake env lean /private/tmp/rq15-one-sided-axioms.lean
```

It exited successfully. Every one of the five declarations reported exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx` or new axiom appeared. The audit input consists of the import and these five commands:

```lean
import Normality.OneSided
#print axioms Normality.sum_occurrenceCount
#print axioms Normality.sum_wordFrequency
#print axioms Normality.tendsto_of_finite_lower_estimates
#print axioms Normality.isNormalStream_of_eventually_lower
#print axioms Normality.isNormalStream_iff_eventually_lower
```

Root integration is complete: the pinned root build passed with 9,064 jobs. [Saved build](../checks/RQ-15-root-build.txt), [combined axiom script](../checks/RQ-15-axioms.lean), [combined outputs](../checks/RQ-15-axioms.txt), and [separate review](RQ-15-review.md) record the exact verification scope.
