# RQ-09 — Invariant measures and nonuniform orbit limits

[Home](../../README.md) · [Dynamics](../../wiki/10-dynamics.md) · [Ledger](../THEOREM-LEDGER.md) · [Log](../LOG.md)

**Status: completed at the scope gate.** This note identifies exactly what invariance and entropy do and do not provide. It does not produce a new criterion for a named constant.

## 1. The single-map fact

Fix a base $b\ge2$ and $x\in\mathbb T=\mathbb R/\mathbb Z$. Put $T_b(x)=bx\pmod1$ and
\[
\mu_N=\frac1N\sum_{n=0}^{N-1}\delta_{T_b^n x}.
\]
Compactness of the space of probability measures on $\mathbb T$ gives weakly convergent subsequences. For continuous $f$,
\[
\int(f\circ T_b-f)\,d\mu_N=\frac{f(T_b^N x)-f(x)}N\longrightarrow0.
\]
Thus every weak limit is $T_b$-invariant. The implication from weak convergence to invariance is machine-checked as T20. Wall's characterization identifies $b$-normality with convergence of the orbit measures to Lebesgue measure. Identifying the limit requires further information. See the [Lean proof record](LEAN-03-orbit-measures.md).

Invariance alone does not even imply positive entropy. The fixed point $0$ gives $\delta_0$. More strongly, let $\nu_p$ be the pushforward of the Bernoulli product measure on binary sequences with symbol probabilities $(p,1-p)$, where $0<p<1$ and $p\ne1/2$, under $(d_i)\mapsto\sum_{i\ge1}d_i2^{-i}$. The left shift preserves that product measure and intertwines with $T_2$ outside the null set of ambiguous binary expansions, so $\nu_p$ is $T_2$-invariant. Its entropy is $-p\log p-(1-p)\log(1-p)>0$ and is strictly less than $\log2$. By the strong law, $\nu_p$-almost every point has binary digit-one frequency $p$, hence is not normal. This explicitly rules out both “invariance implies Lebesgue” and “positive entropy for one map implies Lebesgue.”

## 2. Joint invariance and rigidity

The circle maps $T_p,T_q$ commute. Furstenberg's measure conjecture for multiplicatively independent integers (in particular 2 and 3) is that a probability measure invariant under both maps and ergodic for the joint semigroup action must be Lebesgue measure or an atomic measure on a finite rational orbit. The measure conjecture remains open in general; the topological statement about closed invariant sets is not the same assertion.

Rudolph's theorem gives a positive-entropy rigidity result. For relatively prime $p,q\ge2$, if $\mu$ is invariant under both $T_p,T_q$ and ergodic for the joint action they generate, then either $\mu$ is Lebesgue measure or both transformations have zero measure-theoretic entropy. Consequently, positive entropy for either map forces Lebesgue measure under these hypotheses. Johnson later removed the relative-primality restriction, replacing it with multiplicative independence. The key conditions are joint invariance, joint ergodicity, and positive entropy; entropy need only be positive for one map. This is not a classification of all jointly ergodic invariant measures, because the zero-entropy case remains.

Host's 1995 paper studies relations between entropy, conservativity under translations by $p$-adic rationals, and normality in bases coprime to $p$. The accessible primary abstract establishes that scope, but the full article was not available for line-by-line verification in this session. Accordingly, no stronger Host theorem is used in the conclusions here.

An empirical limit from a single orbit of $T_2$ is known invariant under $T_2$ only. No argument here supplies $T_3$-invariance, joint ergodicity, or positive entropy for any prescribed orbit such as that of $\pi$. Rudolph–Johnson therefore diagnoses a possible route but does not close it.

Rectangular averaging provides a different limit construction. T54 proves joint invariance for any given weak limit once both sides tend to infinity. Establishing the rigidity hypotheses and transferring from rectangles to a single axis remain separate tasks. [RIG-02 proof and controls](RQ-14-RIG-02-rectangle-limits.md)

## 3. A structured measure family

The fair middle-third Cantor measure is the pushforward of fair independent digits $D_i\in\{0,2\}$ under $\sum_iD_i3^{-i}$. Its entropy for $T_3$ is $\log2$, below the maximum $\log3$, and its support contains no ternary-normal point. Cassels proved that almost every point with respect to this measure is normal in every integer base multiplicatively independent of 3. This is a rigorous measure-specific positive result, not a claim about every Cantor-set point or a designated point. In particular, it demonstrates that low entropy and support restrictions in one base can coexist with normality in independent bases.

For this family the proof route is independently grounded in the product digit measure and the cited theorem; it does not require assuming that a chosen point is generic. By contrast, the mere existence of an invariant measure with a property does not imply that a particular number's empirical measures converge to it.

## 4. Maximum entropy and what it would buy

For a stationary process on $b$ symbols, entropy rate is at most $\log b$, with equality only for the uniform Bernoulli process. The RQ-01 maximum-entropy reconstruction therefore supplies a valid identification step: if every subsequential symbolic orbit measure has entropy rate $\log b$, every such limit is the uniform Bernoulli measure, and compactness yields normality. This is a sufficient route once maximal entropy is independently established. Merely proving entropy is positive, or even proving a positive lower bound, does not establish maximal entropy.

## 5. Disposition and audit

- **Established:** every weak limit of a single-base empirical orbit measure is invariant under that base map.
- **Counterexamples:** $\delta_0$ disproves uniqueness from invariance; biased Bernoulli digit measures disprove uniqueness from invariance plus positive entropy.
- **Established rigidity:** joint invariance and joint ergodicity plus positive entropy for one of a multiplicatively independent pair force Lebesgue measure, within the Rudolph–Johnson theorem's stated scope.
- **Open bridge:** no independent evidence gives these joint hypotheses for a named constant's orbit. The zero-entropy joint ×2,×3 case remains the central measure-conjecture obstruction.
- **Source access:** Rudolph (1990) full primary text; Cassels (1959) full primary text locally; Host (1995) primary abstract only. Johnson's extension was checked through the later published survey cited in the bibliography, not its original paper.
- **Self-audit:** the invariance identity is telescoping for continuous tests. Bernoulli invariance follows from shift invariance; the entropy and digit-frequency claims are exact product-measure facts. The Cantor conclusion is only almost everywhere with respect to the specified measure. No measure-theoretic result has been applied to $\pi$.

## References

Rudolph [R70], Host [R71], Cassels [R67], and the orbit-measure and entropy reconstructions in [RQ-01](RQ-01-proof-reconstructions.md).
