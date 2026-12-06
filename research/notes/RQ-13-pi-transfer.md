# RQ-13 — Conditional transfer audit for $\pi$

[Home](../../README.md) · [$\pi$ and classical constants](../../wiki/15-pi.md) · [Backlog](../AGENT-TODO.md) · [Ledger](../THEOREM-LEDGER.md)

**Status: completed as a conditional transfer audit.** No unconditional normality result for $\pi$ is proved. The central hypothesis remains open.

## 1. Base-16 BBP formula and recurrence

Bailey–Borwein–Plouffe (1997), Theorem 1 and formula (1.2), gives the convergent identity
\[
\pi=\sum_{n=0}^{\infty}\frac1{16^n}\left(\frac4{8n+1}-\frac2{8n+4}-\frac1{8n+5}-\frac1{8n+6}\right).
\]
Bailey–Crandall (2001), §5, equation (7), rewrites the same constant in rational-polynomial form
\[
\pi=\sum_{n=0}^{\infty}\frac{47+151n+120n^2}{16^n(15+194n+712n^2+1024n^3+512n^4)}.
\]
Shifting the series index by one gives
\[
\pi=\sum_{n=1}^{\infty}\frac{r_n}{16^n},\qquad r_n=\frac{120n^2-89n+16}{512n^4-1024n^3+712n^2-206n+21}.
\]
This identity is checked algebraically by substituting $n-1$ into the preceding numerator and denominator and multiplying the numerator by 16.

With $x_0=0$, define $x_n=\{16x_{n-1}+r_n\}$. The denominator polynomial $q(n)=512n^4-1024n^3+712n^2-206n+21$ is positive for all positive integers. At $n=1$, $q(1)=15$. For $n\ge2$, write
\[
q(n)=512n^3(n-2)+(712n^2-206n+21).
\]
The first term is nonnegative, and the quadratic is positive for every real $n$ because its leading coefficient is positive and its discriminant is negative. Thus the forcing is nonsingular on positive integers. Its numerator and denominator have degrees 2 and 4, respectively, so $r_n\to0$ (indeed $r_n=O(n^{-2})$).

## 2. Bailey–Crandall Hypothesis A: exact conditional route

The 2001 paper states Hypothesis A for a rational-polynomial forcing $r_n=p(n)/q(n)$ with $p,q\in\mathbb Z[X]$, $0\le\deg p<\deg q$, and no positive-integer zeros of $q$. For each integer base $b\ge2$, starting from $x_0=0$, the recurrence $x_n=\{b x_{n-1}+r_n\}$ is hypothesized to have either a finite attractor or to be equidistributed in $[0,1)$. A finite attractor means that the iterates eventually stay arbitrarily close to some finite set of points (the paper defines the precise quantifiers in Definition 2.5).

For the $\pi$ forcing above, every algebraic side condition of Hypothesis A is verified: $b=16$; the polynomial coefficients are integers; the degrees satisfy $2<4$; and $q(n)\ne0$ for $n\ge1$. Bailey–Crandall's Theorem 3.1 relates finite-attractor behavior of this recurrence to rationality of the encoded series. Since $\pi$ is irrational, the recurrence cannot have a finite attractor. Therefore **if Hypothesis A holds for this instance**, $(x_n)$ is equidistributed.

The tail transfer is exact. Iterating the recurrence yields
\[
x_n=\left\{\sum_{j=1}^{n}16^{n-j}r_j\right\},\qquad \{16^n\pi\}=\{x_n+t_n\},\qquad t_n=\sum_{j=1}^{\infty}16^{-j}r_{n+j}.
\]
Because $r_n\to0$,
\[
|t_n|\le\frac1{15}\sup_{m>n}|r_m|\longrightarrow0.
\]
Thus the two circle sequences differ by a vanishing perturbation. Uniform continuity of every continuous test function (equivalently the standard stability theorem for uniform distribution under a vanishing perturbation) transfers equidistribution from $(x_n)$ to $\{16^n\pi\}$. By Wall's characterization, that orbit is equidistributed exactly when $\pi$ is normal in base 16. Hence the conditional implication is
\[
\text{Hypothesis A for this rational forcing}\quad\Longrightarrow\quad\pi\text{ normal in base }16.
\]

This transfer does **not** require each $x_n$ to produce the exact hexadecimal digit block of $\pi$. Bailey–Crandall call that stronger digit-by-digit agreement Conjecture 3.1; their finite computation is empirical. The convergence $t_n\to0$ suffices for equidistribution transfer but does not prevent a small perturbation from crossing a digit-cylinder boundary at individual indices.

Lean verifies the finite-attractor exclusion and the base-16 implication from the stated BBP dichotomy. [REC-02 and REC-04 proof record](RQ-14-REC-02-finite-attractors.md).

## 3. Base 16 and base 2

Normality in base $b$ is equivalent to normality in base $b^m$ for each fixed positive integer $m$ (Maxfield 1953, Theorem 3; Schmidt 1960, Theorem 1(A–B); local theorem-ledger entry T05). Taking $b=2,m=4$ gives
\[
\pi\text{ normal in base }16\quad\Longleftrightarrow\quad\pi\text{ normal in base }2.
\]
The easy direction groups four binary digits into one hexadecimal digit. The converse is the established base-power equivalence; it does not follow merely by grouping hexadecimal digits, since the binary digit boundaries inside each hexadecimal block also need control.

## 4. Hypothesis and candidate transfer table

| Proposed input | Status for $\pi$ | Consequence / limitation |
|---|---|---|
| BBP base-16 identity | Established; locally checked in R28 | Digit-extraction identity only; it gives no limiting word frequencies. |
| Rational-polynomial series representation | Established; BC (2001), §5, equation (7), locally checked in R30 | Index shift gives the exact recurrence forcing above. |
| $\deg p<\deg q$ and nonsingularity | Established by the degree and positivity calculations in §1 | Ensures $r_n\to0$ and the tail perturbation vanishes. |
| $\pi$ irrational | Established classical theorem (Lambert); used by BC Theorem 3.1 | Rules out the recurrence's finite-attractor alternative. |
| Hypothesis A dichotomy for this recurrence | **Unknown/open**; Hypothesis A is explicitly conjectural | This is the missing implication needed to obtain equidistribution. No proof is supplied here. |
| RQ-12 Stoneham two-sum theorem (external manuscript) | Inapplicable as stated | The BBP/rational-polynomial series is not a sum of two Stoneham constants; no representation or transfer lemma connects them. |
| RQ-12 proposed $r\ge3$ finite Stoneham sum | Inapplicable and itself open | Its denominator-survival question is unresolved and the family still does not match $\pi$'s forcing. |
| Base-16 normality to base-2 normality | Established (T05) | Would transfer the conditional conclusion between these dependent bases. |

## 5. Result, obstruction, and audit

The P3 result is precisely conditional: Bailey–Crandall's Hypothesis A instance for the displayed rational function implies $\pi$ normal in bases 16 and 2. The hypothesis itself is not established. The $r\ge3$ candidate from RQ-12 does not supply it. Neither BBP digit extraction, the irrationality of $\pi$, nor the large finite digit record fills this gap.

**Source audit:** the local full BBP paper was checked at Theorem 1/formula (1.2). The local full Bailey–Crandall (2001) paper was checked at Hypothesis A, Theorems 2.2, 2.6, 2.10 and 3.1, equation (3), and §5 equation (7), including its discussion that exact digit agreement in the $\pi$ recurrence is conjectural. The base-power equivalence is linked to the existing local reconstruction and primary sources. No new frontier claim is made.

**Self-audit:** the index shift reproduces exactly the recurrence numerator and denominator; $q(n)>0$ for every positive integer; the degree condition gives decay; the omitted tail is uniformly bounded by a geometric sum; and every inference to normality is explicitly conditional on Hypothesis A. No unconditional normality assertion for $\pi$ is made.

## References

Bailey–Borwein–Plouffe [R28]; Bailey–Crandall [R30]; Wall/Maxfield and base-power equivalence [R02, R10, R50]; see also [RQ-01 §2](RQ-01-proof-reconstructions.md) and [RQ-01 §3](RQ-01-proof-reconstructions.md).
