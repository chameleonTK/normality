# RQ-15.05 — Same-start prefix marginalization

[Backlog](../AGENT-TODO.md) · [RQ-15 audit](RQ-15-external-audit.md) · [T47 partition](RQ-15-one-sided.md)

## Statement and proof

For a stream over a fixed alphabet of size $b$, every word $w$ of length $k$, suffix length $m$, and prefix cutoff $N$, the overlapping occurrence count satisfies

$$
C_w(N)=\sum_{v\in\{0,\ldots,b-1\}^m} C_{wv}(N).
$$

Each start of $w$ below $N$ has exactly one length-$m$ continuation in the infinite stream. Partition these starts by the continuation. The equality holds also for the empty suffix and the empty set of starts.

If $b\ge2$, take any set of lengths containing some $\ell\ge k$ for every $k$. Suppose all words of each positive length in this set have the expected frequency. For fixed $k>0$, choose such an $\ell=k+m$ before taking the prefix limit. The finite sum of the $b^m$ limiting frequencies equals $b^m b^{-(k+m)}=b^{-k}$. The converse restricts the usual normality predicate to the selected lengths. [PrefixMarginals.lean](../../lean/Normality/PrefixMarginals.lean)

## Self-audit

The longer-word counts use exactly the same starts as the shorter-word counts, including windows that continue beyond the prefix cutoff. This is a local finite derivation and applies to symbolic streams. Aligned digit frequencies in powers of a base have a different sampling rule and remain under T35. The example $0.010101\ldots_2$ has the correct length-one frequencies and lacks both $00$ and $11$. It shows why the set of lengths cannot be replaced by the singleton $\{1\}$. The result gives no independent frequency estimate at π.

Both declarations passed the integrated 9,069-job root build and the axiom audit, with only `propext`, `Classical.choice`, and `Quot.sound`. [Build](../checks/RQ-14-bbp-weyl-root-build.txt) · [Axiom outputs](../checks/RQ-14-bbp-weyl-axioms.txt)


## Verification checkpoint · 3 December 2026

The user-requested plan validation included the newly integrated T49 declarations. From `lean/`, using local Lean 4.35.0 / Mathlib v4.35.0 (Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`):

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake build
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake env lean ../research/checks/RQ-15-plan-validation-2026-12-03-axioms.lean
```

The [integrated root build](../checks/RQ-15-plan-validation-2026-12-03-integrated-build.txt) passed with 9,069 jobs. The [reusable script](../checks/RQ-15-plan-validation-2026-12-03-axioms.lean) and [fourteen outputs](../checks/RQ-15-plan-validation-2026-12-03-integrated-axioms.txt) include `occurrenceCount_eq_sum_extensions` and `isNormalStream_iff_cofinal_wordLengths`; both depend only on `propext`, `Classical.choice`, `Quot.sound`. The [separate plan-validation review](RQ-15-plan-validation-review.md) examines the proof scope and evidence. This is not expert validation or an independently established input for π.
