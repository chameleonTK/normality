# RQ-14 — Weyl's criterion and the BBP residue reduction

[Roadmap](RQ-14-pi-normality-roadmap.md) · [BBP identity](RQ-14-bbp-fourier-foundations.md) · [Theorem ledger](../THEOREM-LEDGER.md)

## Verified statements and sources

**T04, FOU-02–03, FOU-06–07.** For a sequence with representatives in $[0,1)$, frequency convergence for every half-open interval is equivalent to convergence to zero of the normalized character sums at every fixed nonzero integer frequency. The reconstruction uses Weyl (1916), Satz 1, p. 315, in the local primary scan R36, and Mathlib's separation, conjugation, and trigonometric density results for the circle.

**T48, BBP-04–05.** With $r(j)$ the BBP coefficient and $(s,c_s)$ taking the four values $(1,4),(4,-2),(5,-1),(6,-1)$, set

$$
R_n=\sum_{j=0}^{n}\sum_s c_s \frac{16^{n-j}\bmod(8j+s)}{8j+s},
\qquad
T_n=\sum_{j>n}16^{n-j}r(j).
$$

For every $n\ge0$, $\{16^n\pi\}=\{R_n+T_n\}$ and $|T_n|\le1/[15(n+1)^2]$. For a fixed $h\in\mathbb Z$, the difference between the two normalized character sums formed from $16^n\pi$ and $R_n$ is bounded in absolute value by $2\pi|h|N^{-1}\sum_{n<N}|T_n|$ for $N>0$. This bound tends to zero. In particular,

$$
\pi\text{ is normal in base }16
\quad\Longleftrightarrow\quad
\forall h\in\mathbb Z\setminus\{0\},\quad
\lim_{N\to\infty}\frac1N\sum_{n<N}e^{2\pi i hR_n}=0.
$$

The digits and the series use the local convention in T43–T45. The sources for the finite remainder reduction are Bailey–Borwein–Plouffe (1997), Theorem 1 and §3, local full text R28, and the verified series identity T45. See the [bibliography](../../library/REFERENCES.md).

## Proof

A weak limit on the circle gives convergence of empirical masses on an arc whose boundary has Haar measure zero. For a half-open interval of length less than one, its arc lies between the images of the open and closed intervals. The difference lies in the two endpoint classes. A real representative in $[0,1)$ is unique, which preserves membership even if the right endpoint is one. The whole interval $[0,1)$ has frequency one at every positive prefix length. Conversely, a continuous test is uniformly approximated by its left-endpoint values on a sufficiently fine finite grid. Hold the grid fixed while passing to the limit in its weighted cell masses. [CircleIntervals.lean](../../lean/Normality/CircleIntervals.lean)

The tests whose integrals converge form a closed linear subspace by the uniform Lipschitz bound on integration against probability measures. The Fourier span is dense, so convergence on characters implies weak convergence. Conversely, weak convergence tests each character directly. The zero mode has integral one and the other Haar integrals vanish by translation by half a period of the character. Reindexing from $N+1$ to $N$ preserves convergence as $N\to\infty$. [FourierLimits.lean](../../lean/Normality/FourierLimits.lean)

Split the BBP series at $j=n+1$. Euclidean division of every numerator $16^{n-j}$ in the finite part separates an integer from the signed remainder. For the tail the quadratic bound on $r(j)$ and the geometric weight give $|T_n|\le (n+1)^{-2}\sum_{k\ge1}16^{-k}=1/[15(n+1)^2]$. For each frequency, the unit complex exponential converts the real phase error into the bound $2\pi|h||T_n|$. Triangle inequality and Cesàro convergence give the stated bound on the averages. Compose with Wall and Weyl to obtain the equivalence for real normality. [BBPResidues.lean](../../lean/Normality/BBPResidues.lean) · [BBPFourier.lean](../../lean/Normality/BBPFourier.lean)

## Self-audit and remaining gap

- The arc proof preserves the half-open convention, including the representative zero and an arc ending at one. The full interval is handled separately. Grid resolution is fixed before the empirical limit. The mode $h=0$ is handled by total mass, and no estimate uniform in the nonzero frequency is used.
- For the rational periodic controls, the theorem is compatible with failure of cancellation at integer frequencies divisible by the denominator. Weyl's equivalence transfers to the established normal examples in their proved bases, including Champernowne and Stoneham. Local calculations at cutoff zero check the first sign and index convention for the remainder.
- The necessary and sufficient residue criterion concerns the joint signed phase. Bounding each of the four families separately would need an additional argument to control that phase. The independent fixed-frequency cancellation estimate at π remains open. [T58–T60](RQ-14-HOT-01-endpoint-visits.md) now verify the finite interval-count error. Its asymptotic use still requires a separate bound on the candidate endpoint counts. No transfer to base 10 is used.

## Verification

The integrated root build passed all 9,069 jobs under Lean 4.35.0 and Mathlib v4.35.0. The audit covered the Fourier density inputs and the public distribution and BBP results. Every output listed only `propext`, `Classical.choice`, and `Quot.sound`. The same audit compiled the exact check $R_0=-13/15$. [Build](../checks/RQ-14-bbp-weyl-root-build.txt) · [Audit script](../checks/RQ-14-bbp-weyl-axioms.lean) · [Outputs](../checks/RQ-14-bbp-weyl-axioms.txt)
