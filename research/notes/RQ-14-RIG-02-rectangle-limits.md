# RQ-14 RIG-02 — Invariance of a weak rectangular limit

**Status and date.** Derived from the rectangular boundary estimate and the single-map weak-limit argument, 3 December 2026. See [RIG-01](LEAN-prefix-and-radix.md) and [T20](LEAN-03-orbit-measures.md).

## Statement and proof

Fix two integer bases $a,b\ge2$, let $T_a(y)=ay\bmod1$ and $T_b(y)=by\bmod1$, and fix a point $x\in\mathbb T$. Define
$$
\mu_{M,N}=\frac{1}{MN}\sum_{m<M}\sum_{n<N}\delta_{T_a^mT_b^n x}
\quad(M,N>0).
$$
If $M_j,N_j\to\infty$ and $\mu_{M_j,N_j}\to\mu$ weakly, then $(T_a)_*\mu=\mu=(T_b)_*\mu$.

For any bounded continuous real test $f$, applying $T_a$ to each sampled point shifts its first index by one. The difference in the two sums telescopes to the two boundary columns indexed by $m=M$ and $m=0$, so the absolute difference in integrals is bounded by $2\|f\|_\infty/M$. Commutativity gives the second shift under $T_b$ and the bound $2\|f\|_\infty/N$. Both bounds tend to zero along the given rectangles. Pushforward by each continuous map preserves weak convergence, and bounded continuous tests determine its limit. Hence each pushforward fixes $\mu$.

Lean proves the statement for a general array in a metric Borel space when both coordinate shifts come from continuous maps. The empirical measure uses parameters $M,N$ indexing side lengths $M+1,N+1$, so every rectangle has positive mass before normalization. In the circle specialization, the orbit is $(m,n)\mapsto a^m b^n x\bmod1$. No relative growth assumption on the sides enters the bound.

## Self-audit and separate hypotheses

- The proof assumes a weak limit. On the compact metric circle, compactness of its probability measures in the weak topology gives a subsequential limit along any sequence of rectangles with both sides tending to infinity. This compactness step is separate from the formalized implication.
- Joint ergodicity is the condition that each measurable set invariant modulo $\mu$ under both maps has measure zero or one. To use the positive-entropy rigidity theorem for multiplicatively independent bases, establish joint ergodicity of the limit (or justify a componentwise argument) and the relevant positive entropy. RIG-02 supplies the invariance hypothesis. See [RQ-09](RQ-09-invariant-measures.md) and R70–R73 for rigidity hypotheses and source access.
- At the rational point $0$, every empirical measure is $\delta_0$, which is jointly invariant and jointly ergodic with zero entropy. A mixture of two distinct common fixed-point measures, such as $\delta_0$ and $\delta_{1/2}$ for bases 3 and 5, is jointly invariant and fails joint ergodicity. The mixture tests the invariant-measure inference and is not claimed as a rectangular limit from the displayed rational points.
- Divergence of each side matters for its own invariance. With $a=2$, $b=3$, $x=1/2$ and a single first-coordinate index, the entire second-coordinate orbit is $1/2$. The limit $\delta_{1/2}$ is preserved by $T_3$ while $T_2$ sends it to $\delta_0$.
- In the indexed sampling rectangle, axis $n=0$ total weight $1/N$, and axis $m=0$ weight $1/M$. Identifying a rectangle limit with Haar therefore leaves the single-axis transfer as a separate RIG-03 obligation.

**Artifacts.** [Lean proof](../../lean/Normality/RectangleMeasures.lean) · [Build](../checks/RQ-14-FOU-05-RIG-02-root-build.txt) · [Axioms](../checks/RQ-14-FOU-05-RIG-02-axioms.txt)
