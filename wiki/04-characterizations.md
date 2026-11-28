# 04 · Equivalent characterizations and sufficient conditions

[Home](../README.md) · [Fourier methods](09-fourier.md) · [Dynamics](10-dynamics.md) · [Information](12-information.md)

**Established results; detailed local reconstructions are linked below.**

Let $T_b(x)=\{bx\}$ and $e(t)=\exp(2\pi i t)$. The symbol π in the complex exponential is the usual circle constant, not an assumption about its digits.

| ID | Condition | Relationship |
|---|---|---|
| E1 | Every block has limiting frequency $b^{-k}$ | Definition |
| E2 | Simple normality in every base $b^k$ | Equivalent |
| E3 | $\{b^nx\}$ uniformly distributed modulo 1 | Equivalent (Wall) |
| E4 | $N^{-1}\sum_{n<N}e(hb^nx)\to0$ for every nonzero integer h | Equivalent (Wall + Weyl) |
| E5 | Orbit empirical measures converge weakly to Lebesgue measure | Equivalent |
| E6 | Star discrepancy tends to zero | Equivalent |
| E7 | Fixed-length empirical block entropy tends to $k\log b$ for every k | Equivalent |
| E8 | Finite-state dimension equals 1 | Equivalent |
| S1 | A single constant C bounds all limiting upper block frequencies by $Cb^{-k}$ | Sufficient (Piatetski–Shapiro) |

## Wall: proof sketch

The word w representing integer m occurs at position n+1 exactly when $T_b^nx\in[m/b^k,(m+1)/b^k)$. Thus E1 is convergence of empirical masses on all radix intervals. Every interval can be squeezed between finite unions of such intervals with endpoint error at most $2b^{-k}$. First take $N\to\infty$ for fixed k, then $k\to\infty$. This proves E1⇔E3.

## Weyl: proof sketch

Uniform distribution implies convergence of averages of continuous periodic functions to their integrals by step approximation. Apply this to $e(ht)$, whose integral is zero for h≠0. Conversely, the exponential condition implies convergence for every trigonometric polynomial by linearity. Uniform approximation extends it to continuous periodic functions; upper and lower continuous approximations to interval indicators then prove uniform distribution.

## Piatetski–Shapiro criterion: proof sketch

Assume $\limsup_N C_w(N)/N\le Cb^{-k}$ for every word and length, with one finite C independent of k and w. Work on the compact one-sided digit shift, with empirical measures from its orbit. Every subsequential weak limit ν is shift-invariant (the telescoping difference is bounded by $2/N$ for bounded tests). Cylinder sets are clopen, so ν is dominated by C times the uniform Bernoulli measure on cylinders, and hence on all Borel sets. In particular ν is absolutely continuous relative to that ergodic Bernoulli measure. An invariant probability absolutely continuous with respect to an ergodic probability must equal it: integrate Birkhoff averages of bounded continuous functions with respect to ν, using invariance and absolute continuity. Thus every limit is uniform Bernoulli, proving normality.

The uniformity of C over all words is essential; a bound depending arbitrarily on k is not the criterion.

**Agent opportunity:** seek genuinely checkable sufficient conditions weaker in appearance than exact block frequencies, but avoid merely restating E3–E8.

Complete reconstructed proofs of Wall's theorem, Weyl's criterion, and the Piatetski–Shapiro criterion, including exact hypotheses, limitations, and review status, are in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#2-walls-equidistribution-characterization). The Wall theorem is Bugeaud (2012), Theorem 4.14; the Piatetski–Shapiro criterion is Theorem 4.6. The entropy argument is a local modern proof, not a reproduction of the cited source's combinatorial proof.

Sources: [R02, R03, R05, R14](../library/REFERENCES.md). E2 and E8 proof reconstruction are assigned in [agent tasks](../research/AGENT-TODO.md).
