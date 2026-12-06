# LEAN-03 — Invariance of weak orbit-measure limits

[Home](../../README.md) · [RQ-09](RQ-09-invariant-measures.md) · [Ledger](../THEOREM-LEDGER.md)

**Status (2 December 2026): T20 machine-checked.** The proof formalizes the telescoping argument in [RQ-09 §1](RQ-09-invariant-measures.md#1-the-single-map-fact) using Mathlib's weak topology on probability measures.

## Statement and proof

Let $T$ be a continuous self-map of a metric space with its Borel σ-algebra, and let $x$ be a point. For each positive length $m$, let $\mu_m$ place mass $1/m$ at each of the first $m$ orbit positions, counting repeated visits with multiplicity. If $\mu_{m_j}$ converges weakly to $\mu$ and $m_j\to\infty$, then $T_*\mu=\mu$. The Lean sequence is indexed by $N=m-1$ so every index represents a positive-length prefix.

For every bounded continuous real function $f$,

$$
\int f\,d(T_*\mu_m)-\int f\,d\mu_m
 =\frac{1}{m}\sum_{n<m}\bigl(f(T^{n+1}x)-f(T^n x)\bigr)
 =\frac{f(T^m x)-f(x)}m.
$$

The numerator is bounded by $2\|f\|_\infty$ in absolute value. The difference therefore tends to zero over all prefix lengths. Along the given sequence of lengths, the test integrals against $T_*\mu_{m_j}$ then converge to those against $\mu$. The continuous mapping theorem also gives weak convergence to $T_*\mu$. Mathlib's Hausdorff weak topology for probability measures on a metric Borel space gives equality of the limits.

The module proves the general statement as `measurePreserving_of_tendsto_empiricalOrbitMeasure` and the fixed-base circle case as `measurePreserving_circleMul_of_tendsto_empiricalOrbitMeasure`. Natural scalar multiplication on `UnitAddCircle` expresses $T_b$. See [`OrbitMeasures.lean`](../../lean/Normality/OrbitMeasures.lean).

## Self-audit

- The subsequence need only tend to infinity. The argument uses the given weak convergence and continuous $T$. The separate compactness argument for existence of a weakly convergent subsequence is outside the statement.
- The normalization is a true probability measure for every Lean index, including $N=0$; the measure then consists of the single point $x$. Repeated visits contribute once per index.
- A fixed point gives a Dirac measure, and $x=1/3$ in base 2 gives the uniform measure on its two-point cycle. Both are invariant, which checks that the conclusion permits non-Lebesgue limits. The theorem makes no genericity or normality assertion.

## Build record

`lake build Normality.OrbitMeasures` and the full root build succeeded with Lean 4.35.0 and Mathlib v4.35.0 (9,053 jobs for the full build). Lean's `#print axioms` reported only `propext`, `Classical.choice`, and `Quot.sound` for both invariance declarations.
