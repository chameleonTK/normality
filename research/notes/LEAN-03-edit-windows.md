# LEAN-03 — Normality under zero-density substitutions

[Home](../../README.md) · [Coverage matrix](LEAN-COVERAGE.md) · [RQ-10](RQ-10-finite-state.md) · [Ledger](../THEOREM-LEDGER.md)

**Status (2 December 2026): T08 verified for symbolic streams.** Szüsz and Volkmann (1994), §0.9, p. 401, state invariance under a broader zero-density edit relation. The local primary scan [R69](../../library/REFERENCES.md) was checked at that page. The formalization covers substitutions at fixed coordinates.

## Formal statement

In `Normality.EditBounds`, `changedStarts_card_le_mul_changedPositions_card` proves, for streams `x y : ℕ → Fin b`, a fixed word length `k`, and each prefix length `N`,

```lean
(changedStarts (k := k) x y N).card ≤
  k * (changedPositions x y (N + k)).card
```

Here `changedStarts` filters starts below `N` whose length-`k` windows meet a coordinate where the streams differ. `changedPositions x y (N+k)` counts changed coordinates below `N+k`, a safe finite prefix containing every coordinate read by those windows.

## Proof mechanism

For each affected start `n`, choose an offset `i : Fin k` witnessing a changed coordinate `n+i`. Map that start to the pair `(n+i,i)`. The first coordinate is an edited position below `N+k`; the second is one of the `k` offsets. The map is injective: equality of offsets and edited positions forces equality of starts. Thus the number of affected starts is at most the cardinality of the product of the edited-position set and `Fin k`.

This handles `k=0` as well: there are no witnessing offsets, so there are no affected starts.

## Fixed shifts and frequency transfer

Write $M(N)$ for the number of differing coordinates below $N$ and $C_x(N), C_y(N)$ for the counts of a fixed length-$k$ word among the first $N$ starts. Ordinary disagreement density zero means $M(N)/N\to0$. Lean proves equivalence to the eventual bound $M(N)\le\varepsilon N$ for every $\varepsilon>0$ in `hasDensityZero_iff_tendsto`.

For fixed $k$, apply the eventual bound with $\varepsilon/2$ at $N+k$. Once $N\ge k$ as well, the bound is at most $(\varepsilon/2)(N+k)\le\varepsilon N$. Hence $M(N+k)/N\to0$, as proved in `tendsto_changedPositions_shifted_density_zero`.

Use T41 in both directions and T42 to obtain

$$
\left|\frac{C_x(N)}N-\frac{C_y(N)}N\right|\le k\frac{M(N+k)}{N}\qquad(N\ge1).
$$

The right-hand side tends to zero, so the two frequencies converge to the same real limit whenever either converges. Applying this to every positive length and every word with limit $b^{-k}$ gives `isNormalStream_iff_of_densityZero_edits` in [`EditDensity.lean`](../../lean/Normality/EditDensity.lean).

## Self-audit

- The base, word length and word are fixed before taking the limit. The eventual threshold can depend on the edit set, the tolerance and $k$. The estimate holds for all $N\ge1$.
- The symbolic predicate uses overlapping windows whose starts are below $N$, including windows that continue beyond $N$. The cutoff $N+k$ covers each sampled coordinate. The empty word has unchanged counts, and Lean's division convention at $N=0$ has no effect on the limit. The statement applies to substitutions in aligned streams. Real-radix digit extraction and insertions or deletions require separate formalization.
- Editing the zero stream only at factorial positions leaves digit-one frequency zero and gives the sparse Liouville control. Finite edits preserve the limiting frequencies of a periodic rational or simply normal periodic stream. Sparse substitutions in the Champernowne and Stoneham streams preserve their known normality. Replacing every occurrence of a fixed digit in a normal stream changes a set of density $1/b$, outside the theorem's hypothesis.
- The argument assumes only a density condition on edited coordinates. It transfers the frequency limits without assuming normality of both streams. This is a local formal proof of an established invariance property.

## Build record

- **30 November 2026:** T42 module and full build succeeded (9,051 jobs). Source: [`EditBounds.lean`](../../lean/Normality/EditBounds.lean).
- **2 December 2026:** `Normality.EditDensity` and the full root build succeeded (9,052 jobs) with Lean 4.35.0 and Mathlib v4.35.0. Lean's `#print axioms` reported only `propext`, `Classical.choice`, and `Quot.sound` for the shifted limit, frequency transfer, and normality equivalence.
