# 04 · Equivalent characterizations and sufficient conditions

[Home](../README.md) · [Wiki guide](README.md) · [Fourier methods](09-fourier.md) · [Dynamics](10-dynamics.md) · [Information](12-information.md)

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

## Wall's theorem

The word w representing integer m occurs at position n+1 exactly when $T_b^nx\in[m/b^k,(m+1)/b^k)$. Thus E1 is convergence of empirical masses on all radix intervals. Every interval can be squeezed between finite unions of such intervals with endpoint error at most $2b^{-k}$. First take $N\to\infty$ for fixed k, then $k\to\infty$. This proves E1⇔E3.

Lean verifies both directions of the equivalence (T03), including the extension from grid cells to arbitrary half-open intervals. See the [Wall proof record](../research/notes/LEAN-03-wall-rational.md).

## Weyl: proof sketch

Uniform distribution implies convergence of averages of continuous periodic functions to their integrals by step approximation. Apply this to $e(ht)$, whose integral is zero for h≠0. Conversely, the exponential condition implies convergence for every trigonometric polynomial by linearity. Uniform approximation extends it to continuous periodic functions; upper and lower continuous approximations to interval indicators then prove uniform distribution. Weyl's Satz 1 and proof were checked in the supplied primary scan at printed p. 315.

Lean verifies both directions for real representatives and normalized Haar measure (T04). The interval-to-circle direction uses a fixed grid, and the circle-to-interval direction uses Portmanteau at arcs with Haar-null endpoints. See the [proof record](../research/notes/RQ-14-bbp-weyl-reduction.md).

Lean verifies both the uniform upper-frequency criterion (T09/T31) and the fixed-length empirical entropy equivalence (T17). The formal proof of the upper-frequency criterion uses circle Haar ergodicity. [Formal proofs](../research/notes/LEAN-03-normality-core.md)

## Piatetski–Shapiro criterion: proof sketch

Assume one finite constant C works for every fixed word w and every length k: $\limsup_N C_w(N)/N\le Cb^{-k}$. Fix a base b. For any subsequential weak limit ν of the empirical shift-orbit measures, cylinders are clopen, so ν([w])≤Cb^{-k}. The Shannon entropy of the k-coordinate distribution therefore satisfies $H_k\ge k\log b-\log C$. The limit measure is shift invariant; its entropy rate is at least log b and at most log b, hence equals the maximum. Equality forces each next digit to be conditionally uniform given its finite past, so ν is the uniform Bernoulli measure. Every subsequential limit is therefore the same, which gives convergence of all fixed-word frequencies. The detailed entropy argument and audit are in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#4-piatetskishapiro-pyatetskiishapiro-normality-criterion).

The single C must be independent of both k and w. In his 1951 primary paper, Piatetski–Shapiro's Theorem II (p. 52) states an interval version: a common constant bounds the limiting upper visit frequency in every interval by that constant times the interval length; taking base-b radix intervals yields the block condition above [R33]. For example, in base 2 the periodic sequence 010101… has frequency 1/2 for 0101, rather than 1/16; its ratios to the expected frequency grow with k, so no fixed C works. Bailey and Misiurewicz's strong hot spot theorem gives a stronger reformulation in terms of excess visits to shrinking cylinders (Theorem 1.1 and Theorems 3.4–3.5; see [R37](../library/REFERENCES.md)). Bugeaud (2012), Theorem 4.6, pp. 83–85, is a modern source for the fixed-word formulation. The [1957 proof audit](../research/notes/RQ-00-piatetski-shapiro-1957-proof-audit.md) gives the sharp interval-gauge criterion and its biased-digit counterexample.

## Unbounded powers, word lengths and one-sided frequencies

Long's criterion (T35; R49, Theorems 1–2) strengthens E2: simple normality in $b^m$ for an unbounded set of positive exponents $m$ is enough. Such digits sample aligned length-$m$ groups, so a proof must recover the other starting phases and control boundary-crossing words. Lean verifies that argument and a rational periodic counterexample for every finite prescribed set of powers. [Proof and checks](../research/notes/LEAN-03-long-and-prefix-interpolation.md)

For all-start word counts, the finite identity $C_w(N)=\sum_{v\in A_b^m}C_{wv}(N)$ yields a different criterion (T49): correct frequencies at an unbounded set of word lengths imply normality. The counts have the same starts, so there is no boundary correction. Choose a longer length before taking $N\to\infty$; this is not a joint limit. [Prefix marginal proof](../research/notes/RQ-15-prefix-marginals.md)

For each fixed length, the word frequencies sum to one when $N>0$. Consequently, eventual lower bounds $C_w(N)/N\ge b^{-k}-\varepsilon$ for every fixed word and every $\varepsilon>0$ force convergence to $b^{-k}$ (T47). Lean verifies this finite-partition argument. It is an equivalent frequency interface, not an independently proved arithmetic criterion for a new constant. It is distinct from the general constant-$C$ hot-spot theorem. [One-sided proof and scope](../research/notes/RQ-15-one-sided.md)

The exact pinned upstream normality definition is bridged to the local real predicate as T46, including canonical digits, overlapping starts, empty words and the base guard. [Compatibility record](../research/notes/RQ-15-compatibility.md)

**Agent opportunity:** seek independently checkable estimates that supply these hypotheses; an equivalent formulation alone does not prove a new normality result.

Complete reconstructed proofs of Wall's theorem, Weyl's criterion, and the Piatetski–Shapiro criterion, including exact hypotheses, limitations, and review status, are in [RQ-01 proof records](../research/notes/RQ-01-proof-reconstructions.md#2-walls-equidistribution-characterization). The Wall theorem is Bugeaud (2012), Theorem 4.14; the Piatetski–Shapiro criterion is Theorem 4.6. The entropy argument is a local modern proof, not a reproduction of the cited source's combinatorial proof.

Sources: [R02, R03, R05, R14, R33–R34, R36–R37, R48–R49, R83](../library/REFERENCES.md). E2 is covered by the verified T35 argument. E8 is source-surveyed in [RQ-10](../research/notes/RQ-10-finite-state.md); its full proof reconstruction and finite-state formalization (T18) remain pending.
