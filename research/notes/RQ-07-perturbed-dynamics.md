# RQ-07 — Decaying perturbations of multiplication maps

**Status:** complete as an exact reduction and falsification of a decay-only claim. The recurrence is asymptotic to the pure multiplication orbit coded by a weighted forcing series. A nontrivial distribution conclusion still requires that encoded point to be normal; decay by itself is insufficient. No new normality theorem is claimed.

Lean verifies the exact circle identity, geometric tail bound, and equivalence of circle equidistribution (T26). See the [formal proof record](LEAN-03-perturbed-orbit.md).

## 1. Exact recurrence solution

Fix an integer base $b\ge2$, an initial state $y_0\in[0,1)$, and a real sequence $r(n)$. Consider the circle recurrence
\[
y_n=\{b y_{n-1}+r(n)\},\qquad n\ge1.
\]
If $r(n)\to0$, then $r$ is bounded and the series $\sum_{j\ge1}r(j)b^{-j}$ converges absolutely. Iterating the recurrence gives
\[
y_n=\left\{b^n y_0+\sum_{j=1}^n b^{n-j}r(j)\right\}.
\]
Define the encoded point
\[
x=y_0+\sum_{j\ge1}r(j)b^{-j}\pmod1,
\qquad
\tau_n=\sum_{j>n}r(j)b^{n-j}.
\]
Then the exact identity and error bound are
\[
y_n=\{b^n x-\tau_n\},\qquad
|\tau_n|\le\frac{\sup_{j>n}|r(j)|}{b-1}\longrightarrow0.
\]
The bound uses $\sum_{j>n}b^{n-j}=1/(b-1)$. It is uniform in the tail index and does not assume monotonicity of $r$.

## 2. Equidistribution transfer, and its limitation

The circle distance between $y_n$ and $\{b^n x\}$ is at most $|\tau_n|$, hence tends to zero. For every continuous function $f$ on the circle, uniform continuity gives
\[
\frac1N\sum_{n<N}\left(f(y_n)-f(\{b^n x\})\right)\longrightarrow0.
\]
Therefore $(y_n)$ is uniformly distributed modulo one if and only if $(\{b^n x\})$ is. By Weyl's criterion and the radix-cylinder characterization, this is equivalent to $x$ being normal in the fixed base $b$.

This is a precise transfer principle, but it is not a criterion on decay rates of $r(n)$ alone: the forcing sequence determines the point $x$ whose normality is in question. The recurrence does not create distribution independently of that arithmetic information. A perturbation tending to zero preserves an already equidistributed orbit; it cannot turn an arbitrary orbit into an equidistributed one merely by being small.

## 3. Controls and examples

### Exact rational control: $r(n)=b^{-n}$

Take $y_0=0$ and $r(n)=b^{-n}$. Then $r(n)\to0$ but
\[
x=\sum_{n\ge1}b^{-2n}=\frac{1}{b^2-1}\pmod1,
\]
which is rational. The pure multiplication orbit is periodic and not uniformly distributed; by the transfer result, neither is $(y_n)$. For $b=2$, one can also see the recurrence approach a two-point cycle: its even and odd subsequences tend to $1/3$ and $2/3$, respectively. This is an explicit counterexample to “decaying forcing implies equidistribution.”

### Sparse Liouville control

Set $r(n)=b^{-(n!-n)}$ and $y_0=0$. Then $r(n)\to0$ and
\[
x=\sum_{n\ge1}r(n)b^{-n}=\sum_{n\ge1}b^{-n!}=L_b.
\]
The factorial truncations show $L_b$ is Liouville, while its base-$b$ expansion has digit $1$ only at factorial positions and is not simply normal. The recurrence is asymptotic to this sparse, nonnormal orbit, not to a uniform one. This separates approximation strength from digit distribution.

### Exactly periodic forcing

If $r(n)$ is periodic and $r(n)\to0$, it must be zero from some index onward. The recurrence is then eventually the unforced map $y\mapsto\{by\}$. With a rational state at that point, its later orbit is periodic and not uniformly distributed. Nonzero periodic forcing is outside the decay hypothesis; periodicity should not be mixed with asymptotically vanishing forcing.

### Rational-function forcing

For $r(n)=1/n$ and $y_0=0$, the encoded point is
\[
x=\sum_{n\ge1}\frac{b^{-n}}n=-\log(1-b^{-1}).
\]
The reduction is exact, but this identity supplies no normality estimate for the logarithm. Smooth variation or decay of $1/n$ is not a substitute for the fixed-frequency Weyl bounds at this specific $x$. This example records a precise transfer target, not a distribution claim.

### A known normal encoded point

For $b=2$, let $r(n)=3^{-j}$ when $n=3^j$ and $r(n)=0$ otherwise. Then $r(n)\to0$ and
\[
x=\sum_{j\ge1}\frac{1}{3^j2^{3^j}}=\alpha_{2,3}.
\]
The Bailey–Crandall result and the audited RQ-01 proof establish that this $x$ is normal in base 2, so this recurrence is uniformly distributed modulo one. This is an example whose arithmetic input is already independently known; it does not turn decay alone into a theorem.

## 4. Candidate lemma and scope

**Derived lemma.** For each fixed $b\ge2$, if $r(n)\to0$ and $x=y_0+\sum_{j\ge1}r(j)b^{-j}\pmod1$, then the recurrence $y_n=\{by_{n-1}+r(n)\}$ is uniformly distributed modulo one exactly when $x$ is normal in base $b$.

The proof is the exact tail identity and vanishing perturbation in Sections 1–2. It provides a useful reduction for structured forcing families, including the Stoneham-coded example, and rules out a universal decay-only conclusion using the rational and sparse Liouville controls. It does not provide a new independently checkable class of normal encoded points. For rational-function forcing such as $r(n)=1/n$, the remaining problem is precisely the normality of its weighted series, which is open here.

## 5. Self-audit

- Absolute convergence follows from boundedness of a sequence tending to zero and geometric weights.
- The iterative formula holds on the circle; the difference $\tau_n$ is estimated before reduction modulo one, so wraparound causes no issue in the circle metric.
- The perturbation tends to zero, which is sufficient to preserve uniform distribution for continuous test functions. No claim is made that a non-UD orbit can be made UD by such perturbations.
- Rational and Liouville controls are fixed-base examples and are explicitly nonnormal; the $1/n$ example is left unresolved rather than assigned digit statistics.
- The Stoneham example uses the already checked R11 theorem/RQ-01 proof. No new source, reviewer, or novelty claim is asserted.

## References

- H. Weyl (1916), “Über die Gleichverteilung von Zahlen mod. Eins,” *Mathematische Annalen* 77, Satz 1, p. 315, R36.
- Bailey, D. H., & Crandall, R. E. (2002), “Random Generators and Normal Numbers,” *Experimental Mathematics* 11(4), Corollary 4.9(i), p. 536, R11.
- See also the local [RQ-01 Stoneham proof](RQ-01-Stoneham.md) and [RQ-06 lacunary analysis](RQ-06-lacunary.md) for the pointwise Weyl criterion and fixed-frequency estimates.
