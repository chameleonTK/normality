# RQ-12 — Stoneham-type sums: literature result and next arithmetic gap

[Home](../../README.md) · [RQ-04 series criterion](RQ-04-series-criterion.md) · [RQ-05 denominators](RQ-05-denominators.md) · [RQ-06 lacunary sums](RQ-06-lacunary.md) · [Backlog](../AGENT-TODO.md)

**Status: completed as a literature-and-synthesis gate.** A recently posted, AI-authored GitHub manuscript claims the full two-sum theorem left open by Bailey and Borwein. A separate proof audit of its displayed text found no fatal gap. This project does not claim that theorem as its own, does not rely on the unverified formalization, and does not call the manuscript peer reviewed. The next finite-sum extension remains a candidate, not a result.

## 1. Candidate theorem surfaced by the literature search

For integers $b,c,d\ge2$ with $\gcd(b,c)=\gcd(b,d)=1$, define
\[
\alpha_{b,c}=\sum_{j\ge1}\frac1{c^j b^{c^j}}.
\]
The surfaced manuscript claims that $\alpha_{b,c}+\alpha_{b,d}$ is normal in base $b$, with no relation required between $c$ and $d$. This answers the question explicitly left open in Bailey–Borwein (2012), §§4 and 6. The source is an AI-authored repository preprint dated 9 September 2026 and indexed as aiXiv:2609.01712 on 16 September 2026 (R74). The full displayed LaTeX proof was accessible online; no local copy or Lean build was obtained in this task. A preprint and its own Lean-verification report are not peer review.

This is a literature finding, not a result derived by the present project. The special case $c=d$ is already immediate from individual Stoneham normality and rational affine invariance; the general pair is the nontrivial claim. Bailey–Crandall (2002) proves individual Stoneham and Korobov families, not this general additive theorem. Bailey–Borwein's separate theorem that certain sums remain nonnormal in other bases has different hypotheses and conclusion. Kano (1993) proves broad one-series Korobov-type constructions but does not by itself imply the arbitrary common-base two-sum statement. Vandehey (2019) supplies powerful fixed-prime-support bounds for incomplete exponential sums; the surfaced proof gives a self-contained elementary estimate adequate for its application.

## 2. Proof structure and separate text audit

The manuscript approximates $b^n(\alpha_{b,c}+\alpha_{b,d})$ by
\[
R_n=\sum_{c^j\le n}\frac{b^{n-c^j}}{c^j}+\sum_{d^j\le n}\frac{b^{n-d^j}}{d^j},
\qquad 0\le b^n x-R_n\le\frac{2}{(b-1)(n+1)}.
\]
It then proves three ingredients:

1. **Denominator survival.** The reduced denominator $q_n$ of $R_n$ satisfies $n^\eta\ll q_n\le n^2$ for some fixed $\eta>0$, and all its prime factors divide $cd$. The proof separates multiplicatively independent $c,d$ by distinct $p$-adic valuation slopes, and dependent powers $c=a^r,d=a^s$ by a positive periodic coefficient sequence, with a separate 2-adic argument when $a=2$.
2. **Fixed-support incomplete sums.** For fixed $b$ and finite prime set $P\nmid b$, the manuscript derives $|\sum_{t<L}e(Ab^t/q)|\ll_{b,P} Lq^{-1/72}$ for all sufficiently large $P$-smooth $q$, coprime numerator $A$, and every $L\ge q^{17/36}$. The derivation uses LTE to identify a translation-invariant subgroup of the multiplicative orbit, then two averaging/differencing steps. This is uniform in the incomplete length in its stated range.
3. **Every-prefix transfer.** On each dyadic shell $[N,2N)$, cuts at powers of $c$ and $d$ leave only boundedly many orbit pieces. Short pieces total $O(N^{17/18})$; long pieces use the character-sum estimate and denominator bounds. Replacing $R_n$ by $b^nx$ costs $O(1)$ per shell. Summing shells yields the fixed-frequency Weyl limit for every prefix endpoint, hence normality.

**Separate proof-audit outcome:** a second reviewer independently inspected the denominator cases, the two averaging steps, and the all-prefix transfer in the displayed manuscript. The reviewer found no fatal gap in the text and confirmed that short pieces and tail errors are handled. The reviewer did not inspect or build the Lean repository. This is an AI proof audit, not specialist validation or publication review. See the [RQ-12 audit entry in the log](../LOG.md).

## 3. P1 carry-forward disposition

- **RQ-04:** the arbitrary family $\sum_j u_j/(q_jb^{m_j})$ remains open. A two-summand Stoneham theorem does not cover arbitrary $q_j$, coefficients, or insertion schedules; the actual-cutoff tail/carry obligation remains.
- **RQ-05:** the old fixed $q=c^j$ estimate is not a theorem for arbitrary denominators. The surfaced result adds a specific useful class: reduced denominators from a two-Stoneham sum are smooth over the fixed prime set dividing $cd$, grow polynomially, and enter a fixed-support incomplete-sum estimate. This does not resolve arbitrary denominator families.
- **RQ-06:** this is a pointwise fixed-$x$ Weyl-sum result for this explicit series family, with all-prefix control. It does not turn metric mean-square estimates into pointwise bounds or give a general lacunary criterion.
- **RQ-07:** the unresolved test $r(n)=1/n$ is unaffected.
- **RQ-11:** the experiment is finite and reproducible but does not supply asymptotic estimates. Its modular-period and exact-orbit discrepancy coverage remains incomplete; no numerical pattern is used in the theorem assessment.

## 4. A remaining, narrowly stated candidate

For a **fixed finite** list $c_1,\ldots,c_r\ge2$ all coprime to a fixed $b\ge2$, and fixed positive integer weights $u_i$, consider
\[
X=\sum_{i=1}^r u_i\alpha_{b,c_i}.
\]
The two-summand manuscript covers $r=2,u_1=u_2=1$; the one-summand theorem covers $r=1,u_1=1$. Rational affine invariance handles a common integer multiple of one Stoneham constant. The literature checked here does not settle arbitrary $r\ge3$ with distinct parameters and weights.

The exact arithmetic bottleneck is the denominator-survival lemma for
\[
R_n=\sum_{i=1}^r u_i\sum_{c_i^j\le n}\frac{b^{n-c_i^j}}{c_i^j}.
\]
One would need either a proof that its reduced denominator grows like $n^\eta$ for all sufficiently large $n$, or explicit cancellation parameters showing that such a bound fails; then one must verify a fixed-prime-support incomplete-sum estimate and the all-prefix tail transfer. When several $c_i$ lie in the same multiplicative-dependence class, tied valuation slopes and weighted coefficient sums require particular care. Positivity alone is not yet a proof that the reduced denominators survive. This is a proposed future subproblem, not a theorem or a novelty claim.

## 5. Dependency map

\[
\text{explicit rational truncations}
\to\text{denominator growth}\to\text{fixed-support incomplete sums}
\to\text{fixed-frequency all-prefix Weyl cancellation}
\to\text{normality in the fixed base}.
\]
For the known two-sum manuscript, the external text supplies each arrow and the second reviewer found no fatal issue. For the $r\ge3$ candidate, the first arrow after truncation (denominator growth) is the present blocker; later estimates cannot be invoked until it is proved for that family.

## References and access

- Bailey–Crandall [R11], including the individual Stoneham and Korobov criteria.
- Bailey–Borwein [R12], §§4 and 6, the published open question and different-base nonnormality theorem.
- Kano (1993), Theorem 1; primary full text accessed online for RQ-12, exact class conditions checked.
- Vandehey [R76], primary arXiv full text; fixed-prime-support exponential-sum context.
- AI-authored manuscript [R74], full displayed LaTeX inspected online; repository commit pinned in bibliography. No local snapshot and no Lean build in this task.
