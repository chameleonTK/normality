# 09 · Fourier analysis and discrepancy

[Home](../README.md) · [Wiki guide](README.md) · [Characterizations](04-characterizations.md)

**Established tools; derivations below.**

Write $S_N(h;x,b)=\sum_{n=0}^{N-1}e(hb^nx)$, where $e(t)=\exp(2\pi i t)$. By Weyl's criterion, normality is equivalent to $S_N=o(N)$ for every fixed nonzero integer h. A power-saving bound $O_{b,h,x}(N^{1-\delta})$ with δ>0 would suffice, but no power saving is required by the definition.

## Warm-up: irrational rotations

If θ is irrational, then $\sum_{n<N}e(hn\theta)=(1-e(hN\theta))/(1-e(h\theta))$. Its magnitude is bounded for fixed h≠0, so $\{n\theta\}$ is equidistributed. This argument does not work for $b^n\theta$: its phase increments are not constant.

## Lacunary frequencies: mean-square proof

For b≥2 and integer h≠0, orthogonality gives

$$\int_0^1 |S_N(h;x,b)|^2 dx=\sum_{m,n<N}\int_0^1 e(h(b^n-b^m)x)dx=N.$$

Thus the measure of $|S_N|>\varepsilon N$ is at most $1/(\varepsilon^2N)$. Along N=j², this is summable. Borel–Cantelli yields convergence to zero of normalized sums along squares for almost every x. For $j^2\le N<(j+1)^2$, the difference $|S_N-S_{j^2}|\le2j+1$, giving convergence along all N. Intersect over h, b and rational ε. This supplies another proof of Borel's theorem, still not pointwise for prescribed x.

## Weighted differencing

T53 verifies the finite van der Corput bound with weights $1-r/H$ and the full prefix endpoints. At lag $r$, the correlation is the Weyl sum at frequency $h(b^r-1)$ with $max(N-r,0)$ terms. Taking the prefix limit at fixed $H$ requires independent estimates for those correlations. [Proof and controls](../research/notes/RQ-14-FOU-05-weighted-differencing.md)

The local source R88, Lemma 16.8, assumes $1\le H\le N$; the verified extension handles empty overlaps as well. The order of limits is $N\to\infty$ at fixed $H$, followed by $H\to\infty$. All-prefix interpolation for bounded complex means is separately verified under successive sampled-cutoff ratios tending to one. [Interpolation proof](../research/notes/LEAN-03-long-and-prefix-interpolation.md#fou-04--arbitrary-prefixes)

## Discrepancy and Erdős–Turán

$$D_N^*=\sup_{0\le t\le1}\left|\frac1N\sum_{n<N}\mathbf1_{[0,t)}(T_b^nx)-t\right|.$$

Uniform distribution is equivalent to $D_N^*\to0$. A standard Erdős–Turán bound is

$$D_N^*\le C\left(\frac1{H+1}+\sum_{h=1}^H\frac{|S_N(h;x,b)|}{hN}\right)$$

with an absolute C and any positive integer H. First take N→∞ for fixed H; then H→∞. Aistleitner et al. constructed an absolutely normal number with discrepancy $O_b(N^{-1/2})$ (R16).

## Other useful tools

Van der Corput inequality reduces bounds to shifted correlations; for the exponential sequence, lag r gives phases $h(b^r-1)b^nx$. This is still a lacunary problem, not automatic cancellation. Fourier decay of a probability measure can produce metric results over the measure, but cannot be assumed for an atom at the desired x. For π, pointwise control rather than integral control is the central obstacle. The exact fixed-frequency correlation identity, finite-shift inequality, pointwise/metric distinction, and Davenport–Erdős–LeVeque summability condition are reconstructed in [RQ-06](../research/notes/RQ-06-lacunary.md). The correlation condition alone is equivalent in strength to Weyl cancellation; it helps only when its shifted sums have an independent estimate.

## Exact BBP phases and finite endpoint errors

T48 verifies that the signed rational BBP residue phase differs from $16^n\pi$ modulo one by a scaled tail at most $1/[15(n+1)^2]$. The normalized exponential means at those residues vanish for every fixed nonzero integer frequency exactly when $\pi$ is base-16 normal. This is an exact reduction; the cancellation estimate remains open. [BBP/Weyl proof](../research/notes/RQ-14-bbp-weyl-reduction.md)

For interval counts, a small phase error needs endpoint control. T58–T60 bound the finite count difference by visits to closed neighborhoods of the two endpoints, give exact BBP integer tests, and translate true-phase visits into congruence-constrained rational approximations. Shrinking the radii alone proves no $o(N)$ visit bound. [Endpoint proof and remaining estimates](../research/notes/RQ-14-HOT-01-endpoint-visits.md)

Sources: [R02, R05, R16, R19, R28, R31, R36, R88](../library/REFERENCES.md).
