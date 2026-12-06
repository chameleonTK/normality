# Independent scope and proof review — RQ-15

[Backlog](../AGENT-TODO.md) · [Compatibility](../../lean/Normality/Compatibility.lean) · [One-sided criterion](RQ-15-one-sided.md)

- **Date/reviewer:** 2 December 2026, separate project proof-checking agent.
- **Scope:** inspect the new compatibility and one-sided statements and their arguments, the RQ-15/RQ-14 reconciliation, and the failed-approach registry. This is an AI-assisted scope/proof review; agent agreement is not expert validation. Machine-check claims below require actual command results.
- **Status:** review complete at the stated scope; independent source checks and all 12 declaration axiom checks passed. The saved pinned root build passed.

## Mathematical review

1. **Finite partition.** At each start `n < N`, exactly one function `Fin k → Fin b` is read from the stream. Summing its indicators over all words gives one, so the count sum is `N` for every `k,N`. This remains true for the empty word. Normalized total mass is one only when `N > 0`; at `N = 0`, real division gives zero. The module has the necessary positive-prefix hypothesis.
2. **One-sided bounds.** The generic finite-family argument is valid even without nonnegative coordinates: eventual lower estimates make the shifted deviations nonnegative. For a fixed coordinate and upper target `a > qᵢ`, a common tolerance `(a-qᵢ)/(m+1)` may be chosen because the coordinate family is finite. Its finitely many eventual bounds may be synchronized. The sum constraint then supplies a strict upper bound. The normality application fixes `b,k,w` before the prefix limit, allows the threshold to depend on these parameters, and never takes a joint length/prefix limit.
3. **What the criterion proves.** The criterion is an alternative interface equivalent to normality. It gives no arithmetic estimate for π. It is the exact-target (`C=1`) one-sided argument and does not establish the general hot-spot theorem with a single arbitrary constant `C`. The proof record states both limitations.
4. **Compatibility statement.** The proposed bridge identifies the natural values of canonical `Fin b` digits with the upstream floor/mod formula, then identifies finite all-start counts. The domain restriction `b ≥ 2` is explicit; dropping it would compare inequivalent degenerate-base conventions. The upstream `k=0` case must be discharged by the empty count and eventual identity `N/N=1`, while positive lengths use the local limits. The absolute bridge quantifies only `b ≥ 2`, so the base-restricted equivalence applies. Source identity, actual compilation and axiom checks are recorded separately below.

## Task and failure-registry review

- RQ-15.05 correctly concerns all-start frequencies for all words at each length in an unbounded set. Prefix marginalization at identical starts is its missing finite identity. This is distinct from BAS-07/T35, which concerns aligned base-power digits and needs alignment/boundary reasoning. The two obligations must not be identified merely because both mention unbounded lengths/powers.
- RQ-15.06 correctly distinguishes finite edits at unchanged indices from prefix deletion/shift invariance. T40 proves finite dependence, while T08 concerns zero-density substitutions. Neither mapping by itself constitutes a newly compiled shift theorem.
- Existing base dependence, Bailey–Crandall, Machin-formula limitations and weaker π targets remain mapped to their original RQ-14/LEAN-03 tasks. The parent RQ-15 remains open for external source reproduction and its additional unbounded-length criterion.
- The failure registry records invalid shortcuts with their exact scope. In particular, finite data cannot prove an infinite limit, simply normal need not mean normal, and Machin-family exclusion is not an exclusion of all decimal digit extraction. Platform proof labels and displayed placeholders are correctly treated as evidence requiring source inspection, not as local proofs.

## Verification evidence

Independent source checks were run from `lean/` with the local pinned executable path:

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake env lean Normality/OneSided.lean
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake env lean Normality/Compatibility.lean
```

Both completed with exit status 0 and no Lean diagnostics. The local shell emitted an unrelated RVM startup warning about `ps`; this did not prevent compilation. The independently observed vendored-file SHA-256 is `21cbf0d1322ce4c2e34a130fa71ee901344aa7df38ae748d7bbbaddf1a75a22e`. The source declares the Apache-2.0 license, exact floor/mod digits, all lengths including zero, bounded natural-valued words and no base guard inside `IsNormalInBase`.

No `sorry`, `admit` or added axiom token occurs in the three new source modules. This lexical scan is supplementary; declaration-specific axiom output remains the acceptance evidence. An independent `lake env lean --stdin` run importing `Normality.OneSided` and issuing `#print axioms` for its five public theorems completed with exit status 0. Each of `sum_occurrenceCount`, `sum_wordFrequency`, `tendsto_of_finite_lower_estimates`, `isNormalStream_of_eventually_lower` and `isNormalStream_iff_eventually_lower` depends only on `[propext, Classical.choice, Quot.sound]`. No `sorryAx` or additional axiom was reported.

The checked local configuration is Lean `v4.35.0` and Mathlib `v4.35.0`, manifest revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. A second independent `lake env lean --stdin` run imported `Normality.Compatibility` and printed axioms for its five public theorems and the two vendored implication proofs. It completed with exit status 0; all seven declarations use only `[propext, Classical.choice, Quot.sound]`. Thus all 12 new/imported public proof declarations were checked independently at declaration level.

The archived source [`NormalNumber-9097e2f9.lean`](../../library/external/RQ-15/NormalNumber-9097e2f9.lean) and the vendored file were compared as byte strings: both contain 4,896 bytes, are identical, and have the SHA-256 above. Their exact pinned source URL is recorded in the external audit. This confirms file identity with the separately saved source, not an audit of the entire upstream repository.

The parent session's [saved root build output](../checks/RQ-15-root-build.txt) reads `Build completed successfully (9064 jobs).` Its [12-declaration axiom record](../checks/RQ-15-axioms.txt) agrees with the independent results; the [reusable audit source](../checks/RQ-15-axioms.lean) names every checked declaration explicitly. The reviewer inspected these saved outputs after the independent module checks; no redundant root build was run.

## Findings and limits

No mathematical scope defect was found in the inspected arguments. A wording correction was requested in the one-sided control note: describe the Liouville-style example as having sparse **nonzero** digits to avoid confusion with sparse zeros. Exact file identity, every relevant public declaration's axiom dependencies and the successful pinned root build have now been checked at the scope recorded above. No claim about π normality, source reproduction of Prove2Me proofs, or end-to-end upstream CI is made by this review.
