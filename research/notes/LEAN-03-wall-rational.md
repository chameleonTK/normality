# LEAN-03 — Wall's theorem and rational nonnormality

[Theorem ledger](../THEOREM-LEDGER.md) · [F1 word counts](RQ-14-radix-word-counts.md) · [Wall reconstruction](RQ-01-proof-reconstructions.md#2-walls-equidistribution-characterization)

## Wall's equivalence

Fix an integer base $b\ge2$ and a real $x$. Write $F_N(t)$ for the fraction of the first $N$ orbit values $\{b^n x\}$ strictly below $t$. At fixed level $k$, the orbit values below $a/b^k$ partition by the integer $\lfloor b^k\{b^n x\}\rfloor$. The partition has the cells indexed by $j<a$, including the empty partition when $a=0$ and the full grid when $a=b^k$. T44 and limits of finite sums give $F_N(a/b^k)\to a/b^k$ for each fixed endpoint if $x$ is normal.

For $t<1$, put $a=\lfloor b^k t\rfloor$. Choose $k$ so that $b^{-k}<\varepsilon/2$, then hold it fixed. Monotonicity bounds $F_N(t)$ between the two endpoint frequencies at $a/b^k$ and $(a+1)/b^k$. Both frequencies are eventually within $\varepsilon/2$ of their limits. Thus $F_N(t)\to t$ for every $t\in[0,1]$, including $t=1$ from the full grid. The frequency of $[u,v)$ is exactly $F_N(v)-F_N(u)$, with limit $v-u$. The converse evaluates the interval criterion on each radix cell and uses T44. The two directions compile as `isNormalReal_iff_isUniformlyDistributed_radixOrbit` in [`Wall.lean`](../../lean/Normality/Wall.lean).

## Rational orbits

For $a\in\mathbb Z$ and $q>0$, Mathlib's fractional-part identity gives
\[
\{b^n a/q\}=\frac{(b^n a)\bmod q}{q}.
\]
The next remainder is the previous remainder multiplied by $b$ and reduced modulo $q$. Multiplying the cell inequalities by $qb^k$ gives the exact integer test for orbit membership. Every orbit value misses $[1/(2q),1/q)$, which has positive length. A normal rational would therefore have both zero and positive limiting frequency in this interval, contrary to uniqueness of the limit. The argument applies to negative and integral rationals as well.

Separately, if the class of a real $y$ returns to itself under multiplication by $b^d$, then $(b^d-1)y$ is an integer. Since $b^d-1>0$, the circle point has a rational representative. These results are in [`RationalOrbits.lean`](../../lean/Normality/RationalOrbits.lean).

## Self-audit and sources

- The proof fixes $b$, the grid level and all cells before taking the prefix limit. The grid mesh controls a separate approximation of the target interval. The finite identities hold also at $N=0$.
- Strict comparison of the upper endpoints retains the half-open convention when the orbit lands exactly on a grid boundary. The dyadic rational $1/2$ in base 2 reaches zero after one step. The simply normal rational $1/3=0.010101\ldots_2$ misses the positive-length interval $[1/6,1/3)$. Lean checked both residue evaluations.
- Wall's theorem gives equivalence for each orbit, so sparse-zero examples must fail equidistribution and known normal examples such as Champernowne and Stoneham must satisfy it in their stated bases. No existence or normality claim about a particular irrational number is required by the proof.
- Sources are Maxfield (1953), Theorem 5 and its one-dimensional corollary, Bugeaud (2012), Theorem 4.14, and the local RQ-05 remainder analysis. The proofs use the local PDFs [R02 and R10](../../library/REFERENCES.md).

The pinned root build passed with 9,061 jobs. The axiom audit reported only `propext`, `Classical.choice`, and `Quot.sound` for the main and supporting declarations.
