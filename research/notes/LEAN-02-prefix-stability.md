# LEAN-02 — Finite-prefix stability of word counts

[Home](../../README.md) · [RQ-10](RQ-10-finite-state.md) · [Lean guide](../../lean/README.md) · [Ledger](../THEOREM-LEDGER.md)

**Status: machine-checked.** This is one finite combinatorial component of the RQ-10 sparse-edit argument. It does not formalize its asymptotic density hypothesis.

## Statement

In `Normality.PrefixStability`, the theorem
`occurrenceCount_eq_of_prefix_eq` states: for streams $x,y:\mathbb N\to\mathrm{Fin}(b)$, a word $w:\mathrm{Fin}(k)\to\mathrm{Fin}(b)$, and a number $N$ of allowed starting positions, if $x(m)=y(m)$ for every $m<N+k$, then the overlapping occurrence counts of $w$ in those first $N$ starts are equal.

Each counted occurrence starts at some $n<N$ and tests coordinates $n+i$ with $i<k$. Therefore $n+i<N+k$. Equality of the streams on this finite dependency prefix gives pointwise equivalence of the occurrence predicates; filtering the same `Finset.range N` then gives equal cardinalities.

The bound $N+k$ is a simple safe prefix bound, one digit larger than the tightest possible endpoint for $k>0$. It also handles $k=0$ under the project's definition.

## Formalization boundary

- File: `lean/Normality/PrefixStability.lean`.
- Imports: `Normality.Definitions`, which imports Mathlib.
- Root import: `lean/Normality.lean` imports this module.
- The statement concerns a fixed finite prefix only. It does not prove a bound proportional to the number of changed coordinates, density-zero edit preservation, or normality.
- The text argument in [RQ-10](RQ-10-finite-state.md) still contains the asymptotic step: for fixed $k$, the number of affected windows is at most $k$ times the number of edited positions up to the corresponding cutoff, and this is $o(N)$ when the edit set has density zero.

## Reproducible build

From `lean/`:

```sh
ELAN_HOME="$PWD/.elan-home" PATH="$PWD/.elan-home/bin:$PATH" lake build
```

Verified on 29 November 2026: Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; Mathlib v4.35.0, commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. The full root build completed successfully (9,050 jobs). The new source contains no `sorry`, `admit`, or user-declared axioms. No theorem about real expansions or normality is machine-checked by this file.
