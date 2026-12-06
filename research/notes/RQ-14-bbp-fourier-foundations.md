# RQ-14 — BBP identity and forced base-16 orbit

[Roadmap](RQ-14-pi-normality-roadmap.md) · [Conditional transfer](RQ-13-pi-transfer.md) · [T26](LEAN-03-perturbed-orbit.md)

## BBP identity

Let $r(j)=4/(8j+1)-2/(8j+4)-1/(8j+5)-1/(8j+6)$. Lean checks the rational-polynomial combination for all $j\ge0$. For every $s\ge0$, the terms $16^{-j} y^{8j+s}$ are dominated on $[0,1]$ by the summable majorant $16^{-j}$. Dominated integration gives
\[
\sum_{j\ge0}\frac{16^{-j}}{8j+s+1}
=\int_0^1\frac{y^s}{1-y^8/16}\,dy.
\]
The weighted combination for $s=0,3,4,5$ has numerator $4-2y^3-y^4-y^5$. Its canceled form is
\[
\frac{16(y-1)}{(y^2-2)(y^2-2y+2)}
=\frac{4y}{y^2-2}+\frac{8-4y}{y^2-2y+2}.
\]
The first quadratic is negative and the second positive throughout $[0,1]$. An antiderivative is
\[
2\log(2-y^2)-2\log(y^2-2y+2)+4\arctan(y-1).
\]
The log terms cancel at both endpoints. The arctangent difference is $\pi/4$, giving the integral $\pi$. The resulting theorem `hasSum_bbp_pi` in [`BBP.lean`](../../lean/Normality/BBP.lean) proves the series identity for `Real.pi`.

## Base-16 orbit and Fourier characters

The rational-polynomial expression gives $0\le r(j)\le1/j^2$ for $j\ge1$. Use the forcing $16r(n-1)$ at each new position $n\ge1$ and initial state zero. The encoded real sum is exactly the BBP series because the factor $16$ cancels one power of $16$ in the recurrence weights. T26 then proves that the forced orbit and the base-16 multiplication orbit of $\pi$ have vanishing circle distance and the same Haar equidistribution status. See [`BBPOrbit.lean`](../../lean/Normality/BBPOrbit.lean).

The independent FOU-01 proof in [`FourierCharacters.lean`](../../lean/Normality/FourierCharacters.lean) uses Mathlib's quotient-circle characters. Replacing a real input by its fractional part leaves each character unchanged, and multiplying two characters adds their integer frequencies.

## Self-audit and sources

- The uniform geometric majorant works at both endpoints, including $y=1$. The derivative and antiderivative evaluation use only denominators that are nonzero on the closed interval.
- The first term is $r(0)=47/15$ with weight $16^0$. The recurrence forcing at step $1$ is $16r(0)$, so its encoded contribution is $r(0)$. The value at step $0$ is unused.
- The orbit theorem transfers equidistribution if it holds. A proof of distribution of either orbit still requires a pointwise estimate or another independent input. The finite residue split and the circle-to-real interval bridge remain future steps.
- BBP (1997), Theorem 1 and its proof, and Bailey–Crandall (2001), §5, were checked locally. The Fourier statement uses Weyl (1916), Satz 1, and Mathlib. See [R28, R30, R36](../../library/REFERENCES.md).

The pinned root build passed with 9,061 jobs. The axiom audit reported only `propext`, `Classical.choice`, and `Quot.sound` for the BBP identity, coefficient bound, exact transfer and Fourier identities.
