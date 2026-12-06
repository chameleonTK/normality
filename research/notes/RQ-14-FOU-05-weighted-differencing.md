# RQ-14 FOU-05 — Finite weighted differencing for radix Weyl sums

**Status and date.** Established inequality reconstructed and specialized locally, 3 December 2026. Montgomery and Vaughan, *Multiplicative Number Theory II*, ch. 16, Lemma 16.8 (printed p. 11, PDF p. 23 of the [local volume](../../library/Montgomery%20and%20Vaughan%20-%20Chapter%2016.pdf#page=23)) treat arbitrary complex terms when $1\le H\le N$. The local formulation permits every integer $H\ge1$ and $N\ge0$ by using empty sums at lags $r\ge N$. See [R88](../../library/REFERENCES.md).

## Statement

For a complex sequence $z$, write $S_N=\sum_{n<N}z_n$ and
$C_{N,r}=\sum_{n<\max(N-r,0)}z_{n+r}\overline{z_n}$. For every $H\ge1$,
$$
|S_N|^2\le \frac{N+H-1}{H}
\left(\sum_{n<N}|z_n|^2+
 2\sum_{r=1}^{H-1}\left(1-\frac rH\right)|C_{N,r}|\right).
$$
For $z_n=\exp(2\pi i h b^n x)$ with fixed integer base $b\ge2$, $h\in\mathbb Z$ and $x\in\mathbb R$, the diagonal is $N$. The lag-$r$ correlation is the Weyl sum with exactly $\max(N-r,0)$ terms and frequency $h(b^r-1)$.

## Proof

Set $M=N+H-1$. For $0\le j<H$, let $u_j(k)=z_{k-j}$ if $j\le k<j+N$ and $0$ otherwise. All its potentially nonzero terms lie in $0\le k<M$, including when $H>N$. The change of variables $n=k-j$ gives $\sum_{k<M}u_j(k)=S_N$, so the sum over $k$ of $w_k=\sum_{j<H}u_j(k)$ is $H S_N$.

By Cauchy–Schwarz, $H^2|S_N|^2\le M\sum_{k<M}|w_k|^2$. Expand the second moment as a double sum over ordered shifts. If $i\le j$, the common support can be parameterized as $k=j+n$ with $0\le n<N-(j-i)$. Thus $\sum_k u_i(k)\overline{u_j(k)}=C_{N,j-i}$. In the opposite order the real part is the same after interchanging $i$ and $j$. There are $H$ diagonal pairs and $2(H-r)$ ordered pairs at each distance $1\le r<H$. The diagonal equals $\sum_{n<N}|z_n|^2$. Bound each real part by the modulus and divide by $H^2$.

All radix phases have unit modulus. Subtracting the two real arguments in $z_{n+r}\overline{z_n}$ yields $h(b^r-1)b^n x$, which gives the specialization.

## Self-audit and controls

- For $H=1$ only the diagonal survives, giving the usual Cauchy–Schwarz bound. For $N=0$ every prefix and overlap is empty, including at $H=1$. For $H>N$ the additional lags vanish. For $N=1$, only the diagonal survives and the prefactor is exactly 1.
- If $x$ is an integer then all phases are 1. For $1\le H\le N$, the normalized upper bound tends to 1 at fixed $H$. Simply normal periodic streams exhibit a related obstruction. An eventually periodic radix orbit of period $p$ has correlation phases eventually 1 at lag $p$. If the nonzero positions of a sparse-zero stream have density zero, then for every fixed $L$, the starts with $L$ consecutive zeros have density one. At such starts, the radix fraction is at most $b^{-L}$. Neither control supplies vanishing correlations.
- Champernowne and a base in which the Stoneham constant is normal provide positive controls via independently known normality and Weyl's criterion. The bound applies to every prefix independently of these examples.
- At a fixed $h$ and fixed $H$, if each positive-lag correlation divided by $N$ tends to zero, the limsup of $|S_N/N|^2$ is at most $1/H$. Taking $H\to\infty$ after the all-prefix limit yields cancellation. Replacing the $N-r$ denominator of another normalized Weyl sum by $N$ only multiplies it by $(N-r)/N\to1$ for fixed lag. The Lean gate here concerns the finite inequality and exact phases. An independent estimate of the correlations at $\pi$ is still needed.

**Artifacts.** [Finite inequality](../../lean/Normality/VanDerCorput.lean) · [Radix specialization](../../lean/Normality/FourierLags.lean) · [Build](../checks/RQ-14-FOU-05-RIG-02-root-build.txt) · [Axioms](../checks/RQ-14-FOU-05-RIG-02-axioms.txt)
